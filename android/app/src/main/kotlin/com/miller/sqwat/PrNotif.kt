package com.miller.sqwat

import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.Context
import android.os.Build
import android.widget.RemoteViews
import androidx.core.app.NotificationCompat

/** F16-03: "NUEVO PR · SENTADILLA 125 × 5" con COMPARTIR (arte del entreno) y VER (récords). */
object PrNotif {
    private const val CH = "sqwat_pr"
    private const val ID = 11

    fun show(ctx: Context, a: Map<*, *>) {
        val nm = ctx.getSystemService(NotificationManager::class.java)
        if (Build.VERSION.SDK_INT >= 26 && nm.getNotificationChannel(CH) == null) {
            nm.createNotificationChannel(
                NotificationChannel(CH, ctx.getString(R.string.pr_channel), NotificationManager.IMPORTANCE_DEFAULT)
                    .apply { description = ctx.getString(R.string.pr_channel_desc) },
            )
        }
        val headline = a["headline"] as String? ?: ""
        val session = a["session"] as String? ?: ""
        val share = SqWidgets.link(ctx, "/compartir/entreno/$session", 70)
        val view = SqWidgets.link(ctx, "/progreso/prs", 71)
        val v = RemoteViews(ctx.packageName, R.layout.sq_pr)
        v.setTextViewText(R.id.sq_pr_k, a["kicker"] as String? ?: "NUEVO PR")
        v.setTextViewText(R.id.sq_pr, headline)
        v.setTextViewText(R.id.sq_pr_share, a["share"] as String? ?: "COMPARTIR")
        v.setTextViewText(R.id.sq_pr_view, a["view"] as String? ?: "VER")
        v.setOnClickPendingIntent(R.id.sq_pr_share, share)
        v.setOnClickPendingIntent(R.id.sq_pr_view, view)
        val n = NotificationCompat.Builder(ctx, CH)
            .setSmallIcon(R.drawable.ic_stat_sqwat)
            .setColor(0xFFC6FF3D.toInt())
            .setContentTitle(a["kicker"] as String? ?: "NUEVO PR")
            .setContentText(headline)
            .setStyle(NotificationCompat.DecoratedCustomViewStyle())
            .setCustomContentView(v)
            .setCustomBigContentView(v)
            .setContentIntent(view)
            .setAutoCancel(true)
            .addAction(0, a["share"] as String? ?: "COMPARTIR", share)
            .build()
        nm.notify(ID, n)
    }
}
