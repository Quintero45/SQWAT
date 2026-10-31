package com.miller.sqwat

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.RectF
import android.net.Uri
import android.widget.RemoteViews
import org.json.JSONObject
import java.util.Calendar

/**
 * Widgets de inicio (F16-01): racha 2×2, hoy 4×2 y semana 4×4.
 *
 * - Dart guarda un JSON en "HomeWidgetPreferences/sq_widget" (home_widget) tras cada cambio
 *   (al terminar un entreno, por ejemplo) y pide repintar.
 * - A medianoche una alarma repinta: el "hoy" y el día marcado se calculan aquí con la
 *   fecha actual, así el widget no se queda en el día anterior aunque la app no se abra.
 * - Los toques abren la app con deep links sqwat://open?to=/ruta (EMPEZAR → /start/<rutina>).
 */
object SqWidgets {
    const val ACTION_MIDNIGHT = "com.miller.sqwat.WIDGETS_MIDNIGHT"

    fun data(ctx: Context): JSONObject? {
        val raw = ctx.getSharedPreferences("HomeWidgetPreferences", Context.MODE_PRIVATE)
            .getString("sq_widget", null) ?: return null
        return try { JSONObject(raw) } catch (_: Exception) { null }
    }

    fun link(ctx: Context, to: String, code: Int): PendingIntent {
        val i = Intent(Intent.ACTION_VIEW, Uri.parse("sqwat://open?to=" + Uri.encode(to)))
            .setClass(ctx, MainActivity::class.java)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)
        return PendingIntent.getActivity(ctx, code, i,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
    }

    fun refreshAll(ctx: Context) {
        val m = AppWidgetManager.getInstance(ctx)
        for (c in listOf(StreakWidget::class.java, TodayWidget::class.java, WeekWidget::class.java)) {
            val ids = m.getAppWidgetIds(ComponentName(ctx, c))
            if (ids.isEmpty()) continue
            ctx.sendBroadcast(Intent(ctx, c).setAction(AppWidgetManager.ACTION_APPWIDGET_UPDATE)
                .putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, ids))
        }
        scheduleMidnight(ctx)
    }

    fun scheduleMidnight(ctx: Context) {
        val am = ctx.getSystemService(AlarmManager::class.java) ?: return
        val c = Calendar.getInstance().apply {
            add(Calendar.DAY_OF_YEAR, 1)
            set(Calendar.HOUR_OF_DAY, 0); set(Calendar.MINUTE, 0); set(Calendar.SECOND, 5)
        }
        val pi = PendingIntent.getBroadcast(ctx, 77,
            Intent(ctx, StreakWidget::class.java).setAction(ACTION_MIDNIGHT),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
        // Inexacta a propósito: no pide el permiso de alarmas exactas; llega en minutos.
        am.setAndAllowWhileIdle(AlarmManager.RTC, c.timeInMillis, pi)
    }

    /** Lunes = 1 … domingo = 7. */
    fun weekday(): Int = (Calendar.getInstance().get(Calendar.DAY_OF_WEEK) + 5) % 7 + 1

    fun ymd(c: Calendar = Calendar.getInstance()) =
        "%04d-%02d-%02d".format(c.get(Calendar.YEAR), c.get(Calendar.MONTH) + 1, c.get(Calendar.DAY_OF_MONTH))

    /** Lunes de esta semana en yyyy-mm-dd. */
    fun monday(): String {
        val c = Calendar.getInstance()
        c.add(Calendar.DAY_OF_YEAR, -(weekday() - 1))
        return ymd(c)
    }

    fun streak(ctx: Context): RemoteViews {
        val v = RemoteViews(ctx.packageName, R.layout.sq_w_streak)
        val d = data(ctx)
        // Racha del día de HOY (Dart deja hoy…+7): a medianoche un día fallado la rompe.
        val by = d?.optJSONObject("streakBy")
        val n = when {
            by != null && by.has(ymd()) -> by.optInt(ymd())
            by != null && by.length() > 0 -> 0 // más de 7 días sin abrir la app
            else -> d?.optInt("streak") ?: 0
        }
        v.setTextViewText(R.id.w_days, n.toString())
        v.setOnClickPendingIntent(R.id.w_root, link(ctx, "/logros/racha", 60))
        return v
    }

    fun today(ctx: Context): RemoteViews {
        val v = RemoteViews(ctx.packageName, R.layout.sq_w_today)
        val d = data(ctx)
        val wd = weekday()
        // Igual que la pantalla Hoy: sin fila de plan para hoy → primera rutina (fallback).
        val day = d?.optJSONArray("plan")?.let { a ->
            (0 until a.length()).map { a.getJSONObject(it) }.firstOrNull { it.optInt("wd") == wd }
        } ?: d?.optJSONObject("fallback")
        val active = d?.optString("active").orEmpty()
        when {
            active.isNotEmpty() -> {
                v.setTextViewText(R.id.w_title, d!!.optString("activeName"))
                v.setTextViewText(R.id.w_meta, d.optString("activeMeta"))
                v.setTextViewText(R.id.w_cta, d.optString("continue", "CONTINUAR"))
                v.setOnClickPendingIntent(R.id.w_start, link(ctx, "/entreno/$active", 61))
            }
            day != null && day.optBoolean("rest") -> {
                v.setTextViewText(R.id.w_title, ctx.getString(R.string.w_rest))
                v.setTextViewText(R.id.w_meta, ctx.getString(R.string.w_rest_meta))
                v.setTextViewText(R.id.w_cta, ctx.getString(R.string.w_rest_cta))
                v.setOnClickPendingIntent(R.id.w_start, link(ctx, "/progreso/recuperacion", 61))
            }
            day != null && day.optString("id").isNotEmpty() -> {
                v.setTextViewText(R.id.w_title, day.optString("name"))
                v.setTextViewText(R.id.w_meta, day.optString("meta"))
                v.setTextViewText(R.id.w_cta, ctx.getString(R.string.w_start))
                v.setOnClickPendingIntent(R.id.w_start, link(ctx, "/start/" + day.optString("id"), 61))
            }
            else -> {
                v.setTextViewText(R.id.w_title, ctx.getString(R.string.w_free))
                v.setTextViewText(R.id.w_meta, ctx.getString(R.string.w_free_meta))
                v.setTextViewText(R.id.w_cta, ctx.getString(R.string.w_start))
                v.setOnClickPendingIntent(R.id.w_start, link(ctx, "/entrenos", 61))
            }
        }
        v.setOnClickPendingIntent(R.id.w_root, link(ctx, "/hoy", 62))
        return v
    }

    private val dayIds = intArrayOf(R.id.w_d0, R.id.w_d1, R.id.w_d2, R.id.w_d3, R.id.w_d4, R.id.w_d5, R.id.w_d6)

    fun week(ctx: Context): RemoteViews {
        val v = RemoteViews(ctx.packageName, R.layout.sq_w_week)
        val d = data(ctx)
        val fresh = d?.optString("monday") == monday()
        val trained = HashSet<Int>()
        if (fresh) d!!.optJSONArray("trained")?.let { a -> for (i in 0 until a.length()) trained.add(a.getInt(i)) }
        val rest = HashSet<Int>()
        d?.optJSONArray("plan")?.let { a ->
            for (i in 0 until a.length()) a.getJSONObject(i).let { if (it.optBoolean("rest")) rest.add(it.optInt("wd")) }
        }
        val wd = weekday()
        val cal = Calendar.getInstance().apply { minimalDaysInFirstWeek = 4; firstDayOfWeek = Calendar.MONDAY }
        v.setTextViewText(R.id.w_week, ctx.getString(R.string.w_week, cal.get(Calendar.WEEK_OF_YEAR)))
        v.setTextViewText(R.id.w_ratio, "${trained.size}/${d?.optInt("target", 4) ?: 4}")
        for (i in 0 until 7) {
            val day = i + 1
            val (bg, fg) = when {
                trained.contains(day) -> R.drawable.sq_w_chipdone to 0xFF0A110D.toInt()
                day == wd -> R.drawable.sq_w_today_chip to 0xFFF2F5F0.toInt()
                rest.contains(day) || day > wd -> R.drawable.sq_w_chiprest to 0xFF5E7466.toInt()
                else -> R.drawable.sq_w_chip to 0xFF8FA597.toInt()
            }
            v.setInt(dayIds[i], "setBackgroundResource", bg)
            v.setTextColor(dayIds[i], fg)
        }
        val vol = DoubleArray(7)
        if (fresh) d!!.optJSONArray("daily")?.let { a -> for (i in 0 until minOf(7, a.length())) vol[i] = a.getDouble(i) }
        v.setImageViewBitmap(R.id.w_bars, bars(vol, wd))
        v.setTextViewText(R.id.w_vol,
            if (fresh && vol.any { it > 0 }) d!!.optString("volText") else ctx.getString(R.string.w_vol_empty))
        v.setOnClickPendingIntent(R.id.w_root, link(ctx, "/progreso", 63))
        return v
    }

    /** 7 barras (L…D) como en el Figma: volt el día con más volumen, verde apagado el resto. */
    private fun bars(vol: DoubleArray, wd: Int): Bitmap {
        val w = 700; val h = 220
        val b = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        val c = Canvas(b)
        val p = Paint(Paint.ANTI_ALIAS_FLAG)
        val max = vol.maxOrNull()?.takeIf { it > 0 } ?: 1.0
        val best = vol.indices.maxByOrNull { vol[it] } ?: -1
        val slot = w / 7f
        for (i in 0 until 7) {
            if (vol[i] <= 0) continue
            val bh = (h * 0.25f + h * 0.75f * (vol[i] / max).toFloat()).coerceAtMost(h.toFloat())
            p.color = if (i == best) 0xFFC6FF3D.toInt() else 0xFF2E4436.toInt()
            val x = i * slot + slot * 0.22f
            c.drawRoundRect(RectF(x, h - bh, x + slot * 0.56f, h.toFloat()), 14f, 14f, p)
        }
        return b
    }
}

abstract class SqWidgetBase : AppWidgetProvider() {
    abstract fun views(ctx: Context): RemoteViews

    override fun onUpdate(ctx: Context, m: AppWidgetManager, ids: IntArray) {
        val v = views(ctx)
        for (id in ids) m.updateAppWidget(id, v)
        SqWidgets.scheduleMidnight(ctx)
    }

    override fun onReceive(ctx: Context, intent: Intent) {
        if (intent.action == SqWidgets.ACTION_MIDNIGHT || intent.action == Intent.ACTION_DATE_CHANGED) {
            SqWidgets.refreshAll(ctx)
            return
        }
        super.onReceive(ctx, intent)
    }
}

class StreakWidget : SqWidgetBase() { override fun views(ctx: Context) = SqWidgets.streak(ctx) }
class TodayWidget : SqWidgetBase() { override fun views(ctx: Context) = SqWidgets.today(ctx) }
class WeekWidget : SqWidgetBase() { override fun views(ctx: Context) = SqWidgets.week(ctx) }
