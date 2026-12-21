package com.tourguy.flutter_mobile

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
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

    // Spoken narration for the time-travel film, with the phone's own voice.
    // speak() answers true when the sentence has finished, false if it could
    // not be spoken (no voice for that language, or stopped).
    private fun configureNarration(flutterEngine: FlutterEngine) {
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "pastvoy/narration",
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "speak" -> speak(
                    call.argument<String>("text") ?: "",
                    call.argument<String>("language") ?: "en",
                    result,
                )
                "stop" -> {
                    tts?.stop()
                    finishAll(false)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
        tts = TextToSpeech(this) { status ->
            ttsReady = status == TextToSpeech.SUCCESS
            tts?.setOnUtteranceProgressListener(object : UtteranceProgressListener() {
                override fun onStart(utteranceId: String?) {}
                override fun onDone(utteranceId: String?) = finish(utteranceId, true)
                @Deprecated("Deprecated in Java")
                override fun onError(utteranceId: String?) = finish(utteranceId, false)
                override fun onStop(utteranceId: String?, interrupted: Boolean) =
                    finish(utteranceId, false)
            })
        }
    }

    private fun speak(text: String, language: String, result: MethodChannel.Result) {
        val engine = tts
        if (!ttsReady || engine == null || text.isBlank()) {
            result.success(false)
            return
        }
        val locale = Locale.forLanguageTag(if (language == "he") "iw" else language)
        val available = engine.setLanguage(locale)
        if (available == TextToSpeech.LANG_MISSING_DATA ||
            available == TextToSpeech.LANG_NOT_SUPPORTED
        ) {
            result.success(false)
            return
        }
        val id = "pastvoy-${nextUtterance++}"
        pending[id] = result
        engine.speak(text, TextToSpeech.QUEUE_FLUSH, Bundle(), id)
    }

    private fun finish(utteranceId: String?, done: Boolean) {
        runOnUiThread { pending.remove(utteranceId)?.success(done) }
    }

    private fun finishAll(done: Boolean) {
        val waiting = pending.values.toList()
        pending.clear()
        waiting.forEach { it.success(done) }
    }

    override fun onDestroy() {
        tts?.stop()
        tts?.shutdown()
        finishAll(false)
        super.onDestroy()
    }
}
