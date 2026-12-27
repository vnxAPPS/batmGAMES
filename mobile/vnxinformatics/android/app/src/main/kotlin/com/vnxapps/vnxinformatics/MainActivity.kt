package com.vnxapps.vnxinformatics

import android.app.UiModeManager
import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.net.Uri
import android.provider.MediaStore
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "vnxinformatics/device")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "isTv" -> result.success(isTv())
                    // vnxAIRconnect на телефоне: системная камера сама читает
                    // QR-код с телевизора. Разрешение на камеру не нужно —
                    // снимает другое приложение, не мы.
                    "openCamera" -> result.success(
                        launch(Intent(MediaStore.INTENT_ACTION_STILL_IMAGE_CAMERA))
                    )
                    // Пульт открывается в браузере телефона, и только по
                    // адресу домашней сети (проверяет код игры).
                    "openUrl" -> {
                        val url = call.argument<String>("url")
                        result.success(
                            url != null && url.startsWith("http://") &&
                                launch(
                                    Intent(Intent.ACTION_VIEW, Uri.parse(url))
                                        .addCategory(Intent.CATEGORY_BROWSABLE)
                                )
                        )
                    }
                    else -> result.notImplemented()
                }
            }
    }

    /// Телевизор: режим интерфейса «TV» или поддержка лаунчера Android TV.
    private fun isTv(): Boolean {
        val ui = getSystemService(Context.UI_MODE_SERVICE) as? UiModeManager
        if (ui?.currentModeType == Configuration.UI_MODE_TYPE_TELEVISION) return true
        return packageManager.hasSystemFeature(PackageManager.FEATURE_LEANBACK)
    }

    private fun launch(intent: Intent): Boolean = try {
        startActivity(intent)
        true
    } catch (e: ActivityNotFoundException) {
        false
    } catch (e: SecurityException) {
        false
    }
}
