package com.example.urbex

import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterActivity() {
  private val channel = "com.example.urbex/updater"

  override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
    super.configureFlutterEngine(flutterEngine)

    MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channel)
      .setMethodCallHandler { call, result ->
        if (call.method == "installApk") {
          val path = call.argument<String>("path")
          if (path.isNullOrEmpty()) {
            result.error("NO_PATH", "Missing apk path", null)
            return@setMethodCallHandler
          }
          installApk(path, result)
        } else {
          result.notImplemented()
        }
      }
  }

  private fun installApk(path: String, result: MethodChannel.Result) {
    val file = File(path)
    if (!file.exists()) {
      result.error("NO_FILE", "APK not found", null)
      return
    }

    // Android 8+ requires user approval to install unknown apps.
    // This is enforced by the OS; the app cannot bypass it.
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O && !packageManager.canRequestPackageInstalls()) {
      val intent = Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES)
        .setData(Uri.parse("package:$packageName"))
        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
      startActivity(intent)
      result.error("PERMISSION", "Missing REQUEST_INSTALL_PACKAGES permission", null)
      return
    }

    val uri = FileProvider.getUriForFile(this, "${'$'}packageName.fileprovider", file)
    val intent = Intent(Intent.ACTION_VIEW).apply {
      setDataAndType(uri, "application/vnd.android.package-archive")
      addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
      addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
    }
    startActivity(intent)
    result.success(true)
  }
}
