package com.vnxapps.vnxmath

import android.app.UiModeManager
import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.net.Uri
import android.os.Bundle
import android.provider.MediaStore
import com.google.android.gms.games.PlayGames
import com.google.android.gms.games.PlayGamesSdk
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Play Games: вход сам при запуске. Где сервисов нет, вызовы ниже
        // просто вернут «нет» — игра от этого не зависит.
        try {
            PlayGamesSdk.initialize(applicationContext)
        } catch (e: Exception) {
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "vnxmath/games")
            .setMethodCallHandler { call, result -> games(call.method, call, result) }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "vnxmath/device")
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

    /// Достижения Play Games. Ошибки не выходят наружу: без входа или без
    /// сервисов Google метод отвечает false, и игра идёт дальше.
    private fun games(
        method: String,
        call: io.flutter.plugin.common.MethodCall,
        result: MethodChannel.Result,
    ) {
        try {
            when (method) {
                "signedIn" -> PlayGames.getGamesSignInClient(this).isAuthenticated
                    .addOnCompleteListener { t ->
                        result.success(t.isSuccessful && t.result?.isAuthenticated == true)
                    }
                "signIn" -> PlayGames.getGamesSignInClient(this).signIn()
                    .addOnCompleteListener { t ->
                        result.success(t.isSuccessful && t.result?.isAuthenticated == true)
                    }
                "unlock" -> {
                    val id = call.argument<String>("id")
                    if (id != null) PlayGames.getAchievementsClient(this).unlock(id)
                    result.success(id != null)
                }
                "setSteps" -> {
                    val id = call.argument<String>("id")
                    val steps = call.argument<Int>("steps")
                    if (id != null && steps != null && steps > 0) {
                        PlayGames.getAchievementsClient(this).setSteps(id, steps)
                    }
                    result.success(id != null && steps != null)
                }
                "show" -> PlayGames.getAchievementsClient(this).achievementsIntent
                    .addOnCompleteListener { t ->
                        val intent = if (t.isSuccessful) t.result else null
                        result.success(
                            intent != null && try {
                                startActivityForResult(intent, ACHIEVEMENTS_REQUEST)
                                true
                            } catch (e: ActivityNotFoundException) {
                                false
                            }
                        )
                    }
                else -> result.notImplemented()
            }
        } catch (e: Exception) {
            result.success(false)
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

    private companion object {
        const val ACHIEVEMENTS_REQUEST = 9003
    }
}
