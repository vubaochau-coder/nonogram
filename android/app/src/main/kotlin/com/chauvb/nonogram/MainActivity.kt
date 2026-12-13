package com.chauvb.nonogram

import android.annotation.SuppressLint
import android.media.AudioManager
import android.os.Bundle
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.security.MessageDigest

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Volume keys set the media volume, which game sounds play on, even
        // between sounds (otherwise some phones change the ringer volume).
        volumeControlStream = AudioManager.STREAM_MUSIC
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.chauvb.nonogram/ads_debug")
            .setMethodCallHandler { call, result ->
                if (call.method == "testDeviceHashedId") {
                    result.success(testDeviceHashedId())
                } else {
                    result.notImplemented()
                }
            }
    }

    // The ID the Google Mobile Ads and UMP SDKs log for "add this device as a
    // test device": MD5 of ANDROID_ID, upper-case hex. ANDROID_ID depends on
    // the app signing key, so a Firebase build and a Play build differ.
    @SuppressLint("HardwareIds")
    private fun testDeviceHashedId(): String? {
        val androidId = Settings.Secure.getString(contentResolver, Settings.Secure.ANDROID_ID)
            ?: return null
        val digest = MessageDigest.getInstance("MD5").digest(androidId.toByteArray())
        return digest.joinToString("") { "%02X".format(it) }
    }
}
