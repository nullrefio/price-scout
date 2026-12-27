package com.nullref.nullref_inflation

import android.content.ActivityNotFoundException
import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.hardware.ConsumerIrManager
import android.hardware.Sensor
import android.hardware.SensorManager
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import kotlin.concurrent.thread

class MainActivity : FlutterActivity() {
    // Opens the download page in the browser, for the update screen.
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "inflation/links")
            .setMethodCallHandler { call, result ->
                val url = call.arguments as? String
                if (call.method != "open" || url == null) {
                    result.notImplemented()
                } else {
                    try {
                        startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
                        result.success(true)
                    } catch (e: ActivityNotFoundException) {
                        result.success(false)
                    }
                }
            }
        // Saves a capture's photo to the gallery, for the Debugging setting.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "inflation/photos")
            .setMethodCallHandler { call, result ->
                val path = call.argument<String>("path")
                val name = call.argument<String>("name")
                if (call.method != "save" || path == null || name == null) {
                    result.notImplemented()
                } else {
                    thread {
                        val saved = savePhoto(File(path), name)
                        runOnUiThread { result.success(saved) }
                    }
                }
            }
        // What radios and sensors this phone has, for Debugging > Phone wireless report.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "inflation/wireless")
            .setMethodCallHandler { call, result ->
                if (call.method != "report") result.notImplemented() else result.success(wirelessReport())
            }
    }

    private fun wirelessReport(): String {
        val pm = packageManager
        val out = StringBuilder()
        out.appendLine("Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT})")
        out.appendLine("${Build.MANUFACTURER} ${Build.MODEL}")
        out.appendLine()
        out.appendLine("SYSTEM FEATURES")
        val features = listOf(
            "NFC" to "android.hardware.nfc",
            "NFC host card emulation" to "android.hardware.nfc.hce",
            "NFC HCE (type F)" to "android.hardware.nfc.hcef",
            "Bluetooth" to "android.hardware.bluetooth",
            "Bluetooth LE" to "android.hardware.bluetooth_le",
            "Ultra-wideband (UWB)" to "android.hardware.uwb",
            "Wi-Fi" to "android.hardware.wifi",
            "Wi-Fi Direct" to "android.hardware.wifi.direct",
            "Wi-Fi Aware" to "android.hardware.wifi.aware",
            "Wi-Fi RTT (ranging)" to "android.hardware.wifi.rtt",
            "Infrared (IR blaster)" to "android.hardware.consumerir",
            "Telephony" to "android.hardware.telephony",
            "GPS / location" to "android.hardware.location.gps",
            "Barometer" to "android.hardware.sensor.barometer",
            "Magnetometer" to "android.hardware.sensor.compass",
        )
        for ((label, feature) in features) {
            out.appendLine("${if (pm.hasSystemFeature(feature)) "yes" else "no "}  $label")
        }
        out.appendLine()
        val ir = getSystemService(Context.CONSUMER_IR_SERVICE) as? ConsumerIrManager
        out.appendLine("IR emitter present: ${ir?.hasIrEmitter() ?: false} (it can send, not receive)")
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            out.appendLine("Bluetooth LE audio: ${pm.hasSystemFeature("android.hardware.bluetooth_le.audio")}")
        }
        out.appendLine()
        val sm = getSystemService(Context.SENSOR_SERVICE) as SensorManager
        val sensors = sm.getSensorList(Sensor.TYPE_ALL)
        out.appendLine("SENSORS (${sensors.size})")
        for (s in sensors.sortedBy { it.stringType ?: "" }) {
            out.appendLine("${s.stringType ?: s.type}: ${s.name} (${s.vendor})")
        }
        return out.toString().trimEnd()
    }

    // Android 10 and later take a new picture without a storage permission. Older
    // versions would need one, which the app does not ask for.
    private fun savePhoto(photo: File, name: String): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) return false
        val values = ContentValues().apply {
            put(MediaStore.Images.Media.DISPLAY_NAME, name)
            put(MediaStore.Images.Media.MIME_TYPE, "image/jpeg")
            put(MediaStore.Images.Media.RELATIVE_PATH, "${Environment.DIRECTORY_PICTURES}/Price Scout")
            put(MediaStore.Images.Media.IS_PENDING, 1)
        }
        var uri: Uri? = null
        return try {
            uri = contentResolver.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, values)
                ?: return false
            contentResolver.openOutputStream(uri)!!.use { out ->
                photo.inputStream().use { it.copyTo(out) }
            }
            values.clear()
            values.put(MediaStore.Images.Media.IS_PENDING, 0)
            contentResolver.update(uri, values, null, null)
            true
        } catch (e: Exception) {
            uri?.let { contentResolver.delete(it, null, null) }
            false
        }
    }
}
