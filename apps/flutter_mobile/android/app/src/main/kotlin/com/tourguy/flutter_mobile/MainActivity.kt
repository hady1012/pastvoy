package com.tourguy.flutter_mobile

import android.content.ActivityNotFoundException
import android.content.Intent
import android.media.AudioAttributes
import android.media.MediaPlayer
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
import android.speech.tts.Voice
import java.io.File
import java.util.Locale
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var tts: TextToSpeech? = null
    private var ttsReady = false
    private val pending = mutableMapOf<String, MethodChannel.Result>()
    private var nextUtterance = 0

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        configureNarration(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "pastvoy/external_links",
        ).setMethodCallHandler { call, result ->
            if (call.method == "share") {
                share(call.argument<String>("text"), result)
                return@setMethodCallHandler
            }
            if (call.method != "openUrl") {
                result.notImplemented()
                return@setMethodCallHandler
            }
            val uri = call.argument<String>("url")?.let(Uri::parse)
            if (uri == null || uri.scheme != "https") {
                result.success(false)
                return@setMethodCallHandler
            }
            try {
                // Opens the YouTube app when installed (it plays 360° video
                // with drag and gyroscope control), otherwise the browser.
                startActivity(Intent(Intent.ACTION_VIEW, uri))
                result.success(true)
            } catch (error: ActivityNotFoundException) {
                result.success(false)
            }
        }
    }

    // Opens the phone's share sheet (WhatsApp, Messages, email...).
    private fun share(text: String?, result: MethodChannel.Result) {
        if (text.isNullOrBlank()) {
            result.success(false)
            return
        }
        val send = Intent(Intent.ACTION_SEND).apply {
            type = "text/plain"
            putExtra(Intent.EXTRA_TEXT, text)
        }
        try {
            startActivity(Intent.createChooser(send, null))
            result.success(true)
        } catch (error: ActivityNotFoundException) {
            result.success(false)
        }
    }

    // Spoken narration for the time-travel film, with the phone's own voice.
    // speak() answers "done" when the sentence has finished, or why it could
    // not be spoken: "missing_language" (no voice installed for it),
    // "unavailable" (no speech engine) or "stopped".
    private val waitingForEngine = mutableListOf<() -> Unit>()

    private fun configureNarration(flutterEngine: FlutterEngine) {
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "pastvoy/narration",
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "speak" -> whenEngineReady {
                    speak(
                        call.argument<String>("text") ?: "",
                        call.argument<String>("language") ?: "en",
                        (call.argument<Double>("rate") ?: 1.0).toFloat(),
                        result,
                    )
                }
                "playRecording" -> playRecording(
                    call.argument<ByteArray>("bytes"),
                    (call.argument<Double>("rate") ?: 1.0).toFloat(),
                    result,
                )
                "stop" -> {
                    tts?.stop()
                    finishAll("stopped")
                    stopRecording()
                    result.success(null)
                }
                "installVoice" -> {
                    try {
                        startActivity(
                            Intent(TextToSpeech.Engine.ACTION_INSTALL_TTS_DATA)
                                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
                        )
                        result.success(true)
                    } catch (error: ActivityNotFoundException) {
                        result.success(false)
                    }
                }
                else -> result.notImplemented()
            }
        }
        tts = TextToSpeech(this) { status ->
            ttsReady = status == TextToSpeech.SUCCESS
            tts?.setOnUtteranceProgressListener(object : UtteranceProgressListener() {
                override fun onStart(utteranceId: String?) {}
                override fun onDone(utteranceId: String?) = finish(utteranceId, "done")
                @Deprecated("Deprecated in Java")
                override fun onError(utteranceId: String?) = finish(utteranceId, "unavailable")
                override fun onStop(utteranceId: String?, interrupted: Boolean) =
                    finish(utteranceId, "stopped")
            })
            engineStarted = true
            val waiting = waitingForEngine.toList()
            waitingForEngine.clear()
            runOnUiThread { waiting.forEach { it() } }
        }
    }

    private var engineStarted = false

    /** The engine starts asynchronously; the first sentence waits for it. */
    private fun whenEngineReady(action: () -> Unit) {
        if (engineStarted) action() else waitingForEngine.add(action)
    }

    private fun localeFor(language: String): List<Locale> = when (language) {
        // Android has used both "he" and the older "iw" for Hebrew.
        "he" -> listOf(Locale("he", "IL"), Locale("iw", "IL"), Locale("he"), Locale("iw"))
        "ar" -> listOf(Locale("ar"), Locale("ar", "EG"), Locale("ar", "SA"))
        "fr" -> listOf(Locale.FRANCE, Locale.FRENCH)
        "es" -> listOf(Locale("es", "ES"), Locale("es", "US"), Locale("es"))
        "de" -> listOf(Locale.GERMANY, Locale.GERMAN)
        "it" -> listOf(Locale.ITALY, Locale.ITALIAN)
        "pt" -> listOf(Locale("pt", "BR"), Locale("pt", "PT"), Locale("pt"))
        else -> listOf(Locale.US, Locale.UK, Locale.ENGLISH)
    }

    private fun speak(
        text: String,
        language: String,
        rate: Float,
        result: MethodChannel.Result,
    ) {
        val engine = tts
        if (!ttsReady || engine == null || text.isBlank()) {
            result.success("unavailable")
            return
        }
        val locale = localeFor(language).firstOrNull { candidate ->
            engine.isLanguageAvailable(candidate) >= TextToSpeech.LANG_AVAILABLE
        }
        if (locale == null || engine.setLanguage(locale) < TextToSpeech.LANG_AVAILABLE) {
            result.success("missing_language")
            return
        }
        bestVoiceFor(engine, language)?.let { engine.voice = it }
        // Slightly slower and calmer than the default reads more naturally.
        engine.setSpeechRate(0.92f * rate.coerceIn(0.5f, 2f))
        engine.setPitch(1.0f)
        val id = "pastvoy-${nextUtterance++}"
        pending[id] = result
        engine.speak(text, TextToSpeech.QUEUE_FLUSH, Bundle(), id)
    }

    /**
     * The most natural installed voice for the language: Google's neural
     * voices report the highest quality, and online ("network") voices are
     * usually the most lifelike, so they win when the phone is online.
     */
    private fun bestVoiceFor(engine: TextToSpeech, language: String): Voice? {
        val codes = if (language == "he") setOf("he", "iw") else setOf(language)
        val voices = try {
            engine.voices
        } catch (error: Exception) {
            null
        } ?: return null
        return voices
            .filter { it.locale.language in codes }
            .filterNot {
                it.features.contains(TextToSpeech.Engine.KEY_FEATURE_NOT_INSTALLED)
            }
            .maxWithOrNull(
                compareBy<Voice>(
                    { it.quality },
                    { if (it.isNetworkConnectionRequired) 1 else 0 },
                    { -it.latency },
                ),
            )
    }

    private fun finish(utteranceId: String?, status: String) {
        runOnUiThread { pending.remove(utteranceId)?.success(status) }
    }

    private fun finishAll(status: String) {
        val waiting = pending.values.toList()
        pending.clear()
        waiting.forEach { it.success(status) }
    }

    // Bundled natural-voice recordings of the narration. playRecording()
    // answers "done" when the line has finished, "stopped" when stop() ended
    // it, or "unavailable" so the app falls back to the phone's voice.
    private var player: MediaPlayer? = null
    private var playerResult: MethodChannel.Result? = null

    private fun playRecording(bytes: ByteArray?, rate: Float, result: MethodChannel.Result) {
        stopRecording()
        if (bytes == null || bytes.isEmpty()) {
            result.success("unavailable")
            return
        }
        try {
            val file = File(cacheDir, "narration_line.ogg")
            file.writeBytes(bytes)
            val media = MediaPlayer()
            media.setAudioAttributes(
                AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_MEDIA)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
                    .build(),
            )
            media.setDataSource(file.absolutePath)
            media.setOnCompletionListener { endRecording("done") }
            media.setOnErrorListener { _, _, _ ->
                endRecording("unavailable")
                true
            }
            media.prepare()
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M && rate != 1f) {
                media.playbackParams = media.playbackParams.setSpeed(rate.coerceIn(0.5f, 2f))
            }
            player = media
            playerResult = result
            media.start()
        } catch (error: Exception) {
            player?.release()
            player = null
            playerResult = null
            result.success("unavailable")
        }
    }

    private fun endRecording(status: String) {
        val result = playerResult
        playerResult = null
        player?.release()
        player = null
        result?.success(status)
    }

    private fun stopRecording() {
        if (player == null) return
        try {
            player?.stop()
        } catch (error: IllegalStateException) {
            // Already stopped.
        }
        endRecording("stopped")
    }

    override fun onDestroy() {
        stopRecording()
        tts?.stop()
        tts?.shutdown()
        finishAll("stopped")
        super.onDestroy()
    }
}
