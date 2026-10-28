package com.miller.sqwat

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.ComponentName
import android.content.ContentValues
import android.content.Intent
import android.media.MediaScannerConnection
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import androidx.core.content.FileProvider
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File

/** FileProvider propio (no choca con el de share_plus en el manifest). */
class SqFileProvider : FileProvider()

/**
 * Canal "sqwat/share" (tarea 4.3): Historias de Instagram, WhatsApp, X, Instagram y
 * guardar en la galería. Devuelve "ok", "saved", "missing" (app no instalada) o "error".
 */
object ShareHandler {
    private const val IG = "com.instagram.android"

    fun handle(act: Activity, call: MethodCall, result: MethodChannel.Result) {
        if (call.method != "send") { result.notImplemented(); return }
        val file = File(call.argument<String>("path")!!)
        val name = call.argument<String>("name") ?: file.name
        val target = call.argument<String>("target")
        try {
            if (target == "save") {
                result.success(if (saveToGallery(act, file, name)) "saved" else "error")
                return
            }
            val uri = FileProvider.getUriForFile(act, act.packageName + ".sqshare", file)
            val ok = when (target) {
                "stories" -> stories(act, uri)
                "instagram" -> send(act, uri, IG)
                "whatsapp" -> send(act, uri, "com.whatsapp") || send(act, uri, "com.whatsapp.w4b")
                "x" -> send(act, uri, "com.twitter.android")
                else -> false
            }
            result.success(if (ok) "ok" else "missing")
        } catch (e: Exception) {
            result.success("error")
        }
    }

    /** Historias: pantalla de historia de Instagram; si cambia, su hoja propia (Feed/Historias). */
    private fun stories(act: Activity, uri: Uri): Boolean {
        act.grantUriPermission(IG, uri, Intent.FLAG_GRANT_READ_URI_PERMISSION)
        val direct = Intent("com.instagram.share.ADD_TO_STORY").apply {
            setDataAndType(uri, "image/png")
            setPackage(IG)
            putExtra("interactive_asset_uri", uri)
            putExtra("source_application", act.packageName)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        val handler = Intent(Intent.ACTION_SEND).apply {
            component = ComponentName(IG, "com.instagram.share.handleractivity.StoryShareHandlerActivity")
            type = "image/png"
            putExtra(Intent.EXTRA_STREAM, uri)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        return start(act, direct) || start(act, handler) || send(act, uri, IG)
    }

    private fun send(act: Activity, uri: Uri, pkg: String): Boolean = start(
        act,
        Intent(Intent.ACTION_SEND).apply {
            type = "image/png"
            setPackage(pkg)
            putExtra(Intent.EXTRA_STREAM, uri)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        },
    )

    private fun start(act: Activity, i: Intent): Boolean = try {
        act.startActivity(i); true
    } catch (e: ActivityNotFoundException) {
        false
    } catch (e: SecurityException) {
        false
    }

    /** MediaStore (Android 10+): Imágenes/SQWAT, sin pedir permisos. */
    private fun saveToGallery(act: Activity, file: File, name: String): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val r = act.contentResolver
            val v = ContentValues().apply {
                put(MediaStore.Images.Media.DISPLAY_NAME, name)
                put(MediaStore.Images.Media.MIME_TYPE, "image/png")
                put(MediaStore.Images.Media.RELATIVE_PATH, Environment.DIRECTORY_PICTURES + "/SQWAT")
                put(MediaStore.Images.Media.IS_PENDING, 1)
            }
            val uri = r.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, v) ?: return false
            r.openOutputStream(uri)!!.use { out -> file.inputStream().use { it.copyTo(out) } }
            v.clear(); v.put(MediaStore.Images.Media.IS_PENDING, 0)
            r.update(uri, v, null, null)
            return true
        }
        // Android 7–9: carpeta de imágenes de la app + escaneo para que la galería la vea.
        val dir = File(act.getExternalFilesDir(Environment.DIRECTORY_PICTURES), "SQWAT").apply { mkdirs() }
        val dst = File(dir, name)
        file.copyTo(dst, overwrite = true)
        MediaScannerConnection.scanFile(act, arrayOf(dst.absolutePath), arrayOf("image/png"), null)
        return true
    }
}
