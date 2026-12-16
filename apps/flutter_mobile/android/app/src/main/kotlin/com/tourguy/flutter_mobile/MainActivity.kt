package com.tourguy.flutter_mobile

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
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
}
