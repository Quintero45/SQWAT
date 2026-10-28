package com.miller.sqwat

import android.app.Activity
import android.content.Intent
import android.provider.OpenableColumns
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Canal "sqwat/files": guardar y abrir archivos con el selector del sistema (SAF).
 * Así el usuario elige Descargas, Google Drive u otra app sin permisos de almacenamiento.
 */
class MainActivity : FlutterActivity() {
    private var pending: MethodChannel.Result? = null
    private var pendingBytes: ByteArray? = null
    private var named = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Canal "sqwat/screen": pantalla siempre encendida SOLO en modo gimnasio (F13-05).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "sqwat/screen").setMethodCallHandler { call, result ->
            if (call.method == "keepOn") {
                if (call.argument<Boolean>("on") == true) {
                    window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                } else {
                    window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                }
                result.success(null)
            } else result.notImplemented()
        }
        // Canal "sqwat/share": enviar la imagen a una app concreta o guardarla (F14-03).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "sqwat/share").setMethodCallHandler { call, result ->
            ShareHandler.handle(this, call, result)
        }
        // Canal "sqwat/link": deep links de widgets y notificaciones (sqwat://open?to=/ruta).
        link = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "sqwat/link").apply {
            setMethodCallHandler { call, result ->
                when (call.method) {
                    "initial" -> { result.success(pendingLink); pendingLink = null }
                    "refreshWidgets" -> { SqWidgets.refreshAll(this@MainActivity); result.success(true) }
                    else -> result.notImplemented()
                }
            }
        }
        pendingLink = linkOf(intent)
        // Canal "sqwat/rest": descanso nativo fiel a F17-04/05 (RestService).
        val rest = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "sqwat/rest")
        RestService.sink = { a -> runOnUiThread { rest.invokeMethod("action", a) } }
        rest.setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "show" -> { RestService.show(this, call.arguments as Map<*, *>); result.success(true) }
                    "stop" -> { RestService.stop(this); result.success(true) }
                    "pr" -> { PrNotif.show(this, call.arguments as Map<*, *>); result.success(true) }
                    else -> result.notImplemented()
                }
            } catch (e: Exception) {
                result.error("rest", e.message, null)
            }
        }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "sqwat/files").setMethodCallHandler { call, result ->
            if (pending != null) {
                result.error("busy", "Selector ya abierto", null); return@setMethodCallHandler
            }
            when (call.method) {
                "save" -> {
                    pending = result
                    pendingBytes = call.argument<ByteArray>("bytes")
                    val i = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                        addCategory(Intent.CATEGORY_OPENABLE)
                        type = call.argument<String>("mime") ?: "application/octet-stream"
                        putExtra(Intent.EXTRA_TITLE, call.argument<String>("name"))
                    }
                    startActivityForResult(i, REQ_SAVE)
                }
                "open", "openNamed" -> {
                    pending = result
                    named = call.method == "openNamed"
                    val i = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                        addCategory(Intent.CATEGORY_OPENABLE)
                        type = "*/*"
                    }
                    startActivityForResult(i, REQ_OPEN)
                }
                else -> result.notImplemented()
            }
        }
    }

    private var link: MethodChannel? = null
    private var pendingLink: String? = null

    private fun linkOf(i: Intent?): String? {
        val u = i?.data ?: return null
        if (u.scheme != "sqwat") return null
        return u.getQueryParameter("to")
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        val to = linkOf(intent) ?: return
        val ch = link
        if (ch != null) ch.invokeMethod("open", to) else pendingLink = to
    }

    override fun onDestroy() {
        RestService.sink = null
        super.onDestroy()
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != REQ_SAVE && requestCode != REQ_OPEN) return
        val r = pending ?: return
        pending = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) { r.success(null); pendingBytes = null; return }
        try {
            if (requestCode == REQ_SAVE) {
                contentResolver.openOutputStream(uri, "wt")!!.use { it.write(pendingBytes) }
                r.success(true)
            } else {
                val bytes = contentResolver.openInputStream(uri)!!.use { it.readBytes() }
                if (named) {
                    var name = uri.lastPathSegment ?: "archivo.csv"
                    contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { c ->
                        if (c.moveToFirst() && !c.isNull(0)) name = c.getString(0)
                    }
                    r.success(mapOf("name" to name, "bytes" to bytes))
                } else r.success(bytes)
            }
        } catch (e: Exception) {
            r.error("io", e.message, null)
        } finally { pendingBytes = null; named = false }
    }

    companion object { const val REQ_SAVE = 41; const val REQ_OPEN = 42 }
}
