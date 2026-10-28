package com.miller.sqwat

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.VibrationEffect
import android.os.Vibrator
import android.widget.RemoteViews
import androidx.core.app.NotificationCompat
import androidx.core.app.ServiceCompat
import androidx.core.content.ContextCompat

/**
 * Descanso entre series en notificación (F17-04) y pantalla de bloqueo (F17-05).
 *
 * - Servicio en primer plano: el proceso sigue vivo con el móvil bloqueado.
 * - Se repinta cada segundo (cuenta atrás + barra) con vistas propias (RemoteViews).
 * - Vibra a 3 s del final y al terminar.
 * - −15 S / +15 S / SALTAR funcionan sin abrir la app: el servicio ajusta su reloj
 *   y avisa a Dart (si está vivo) para que el temporizador de la app coincida.
 * - Segunda notificación silenciosa "en curso" con la sesión (F17-04 abajo).
 */
class RestService : Service() {
    companion object {
        const val CH_REST = "sqwat_rest_v3"
        const val CH_SESSION = "sqwat_session"
        const val ID_REST = 7
        const val ID_SESSION = 9
        const val ACTION_SHOW = "sqwat.rest.SHOW"
        const val ACTION_SUB = "sqwat.rest.SUB15"
        const val ACTION_ADD = "sqwat.rest.ADD15"
        const val ACTION_SKIP = "sqwat.rest.SKIP"

        /** Lo fija MainActivity: reenvía "sub15" / "add15" / "skip" a Dart. */
        var sink: ((String) -> Unit)? = null

        fun show(ctx: Context, a: Map<*, *>) {
            val i = Intent(ctx, RestService::class.java).setAction(ACTION_SHOW)
            i.putExtra("endsAt", (a["endsAt"] as Number).toLong())
            i.putExtra("total", (a["total"] as Number).toInt())
            for (k in listOf("exercise", "next", "nextKicker", "of", "sub", "add", "skip",
                "session", "header")) i.putExtra(k, a[k] as String? ?: "")
            ContextCompat.startForegroundService(ctx, i)
        }

        fun stop(ctx: Context) {
            ctx.stopService(Intent(ctx, RestService::class.java))
            val nm = ctx.getSystemService(NotificationManager::class.java)
            nm.cancel(ID_REST)
            nm.cancel(ID_SESSION)
        }
    }

    private val h = Handler(Looper.getMainLooper())
    private var endsAt = 0L
    private var total = 1
    private var warned = false
    private var started = false
    private val s = HashMap<String, String>()

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_SHOW -> {
                endsAt = intent.getLongExtra("endsAt", 0L)
                total = intent.getIntExtra("total", 60).coerceAtLeast(1)
                for (k in listOf("exercise", "next", "nextKicker", "of", "sub", "add", "skip",
                    "session", "header")) s[k] = intent.getStringExtra(k) ?: ""
                warned = remaining() <= 3
                ensureChannels()
                val n = build()
                if (!started) {
                    ServiceCompat.startForeground(
                        this, ID_REST, n,
                        if (Build.VERSION.SDK_INT >= 34)
                            ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE else 0,
                    )
                    started = true
                } else {
                    nm().notify(ID_REST, n)
                }
                session()
                h.removeCallbacksAndMessages(null)
                h.post(tick)
            }
            ACTION_SUB -> { shift(-15_000); sink?.invoke("sub15") }
            ACTION_ADD -> { shift(15_000); sink?.invoke("add15") }
            ACTION_SKIP -> { sink?.invoke("skip"); finish() }
            else -> if (!started) stopSelf()
        }
        return START_NOT_STICKY
    }

    private fun nm() = getSystemService(NotificationManager::class.java)

    private fun remaining(): Int =
        ((endsAt - System.currentTimeMillis() + 999) / 1000).toInt().coerceAtLeast(0)

    private fun shift(ms: Long) {
        if (!started) return
        val now = System.currentTimeMillis()
        endsAt = maxOf(now + 1000, endsAt + ms)
        if (ms > 0) total += 15
        warned = remaining() <= 3
        nm().notify(ID_REST, build())
    }

    private val tick = object : Runnable {
        override fun run() {
            val r = remaining()
            if (r <= 0) {
                vibrate(longArrayOf(0, 350, 120, 350))
                // La app pinta "¡A por la siguiente!"; aquí solo se cierra el servicio.
                h.postDelayed({ finish() }, 1200)
                return
            }
            if (r <= 3 && !warned) {
                warned = true
                vibrate(longArrayOf(0, 120))
            }
            nm().notify(ID_REST, build())
            h.postDelayed(this, 1000L - (System.currentTimeMillis() % 1000L).coerceAtMost(900))
        }
    }

    private fun finish() {
        h.removeCallbacksAndMessages(null)
        ServiceCompat.stopForeground(this, ServiceCompat.STOP_FOREGROUND_REMOVE)
        nm().cancel(ID_SESSION)
        started = false
        stopSelf()
    }

    @Suppress("DEPRECATION")
    private fun vibrate(p: LongArray) {
        val v = getSystemService(Context.VIBRATOR_SERVICE) as Vibrator? ?: return
        if (Build.VERSION.SDK_INT >= 26) v.vibrate(VibrationEffect.createWaveform(p, -1))
        else v.vibrate(p, -1)
    }

    private fun fmt(sec: Int) = "%d:%02d".format(sec / 60, sec % 60)

    private fun pi(action: String, code: Int): PendingIntent =
        PendingIntent.getService(
            this, code, Intent(this, RestService::class.java).setAction(action),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

    private fun open(): PendingIntent {
        val i = packageManager.getLaunchIntentForPackage(packageName)!!
            .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP)
        return PendingIntent.getActivity(this, 40, i,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
    }

    private fun views(layout: Int, big: Boolean): RemoteViews {
        val r = remaining()
        val v = RemoteViews(packageName, layout)
        v.setTextViewText(R.id.sq_count, fmt(r))
        v.setTextViewText(R.id.sq_ex, s["exercise"])
        v.setTextViewText(R.id.sq_next, s["next"])
        if (big) {
            v.setTextViewText(R.id.sq_of, s["of"]!!.ifEmpty { "DE ${fmt(total)}" })
            v.setTextViewText(R.id.sq_next_k, s["nextKicker"])
            v.setProgressBar(R.id.sq_bar, 1000, ((total - r) * 1000 / total).coerceIn(0, 1000), false)
            v.setTextViewText(R.id.sq_sub, s["sub"])
            v.setTextViewText(R.id.sq_add, s["add"])
            v.setTextViewText(R.id.sq_skip, s["skip"])
            v.setOnClickPendingIntent(R.id.sq_sub, pi(ACTION_SUB, 41))
            v.setOnClickPendingIntent(R.id.sq_add, pi(ACTION_ADD, 42))
            v.setOnClickPendingIntent(R.id.sq_skip, pi(ACTION_SKIP, 43))
        }
        return v
    }

    private fun build(): Notification =
        NotificationCompat.Builder(this, CH_REST)
            .setSmallIcon(R.drawable.ic_stat_sqwat)
            .setColor(0xFFC6FF3D.toInt())
            .setContentTitle(s["header"])
            .setContentText("${fmt(remaining())} · ${s["exercise"]}")
            .setSubText(s["header"])
            .setStyle(NotificationCompat.DecoratedCustomViewStyle())
            .setCustomContentView(views(R.layout.sq_rest_small, false))
            .setCustomBigContentView(views(R.layout.sq_rest_big, true))
            .setCustomHeadsUpContentView(views(R.layout.sq_rest_big, true))
            .setCategory(NotificationCompat.CATEGORY_STOPWATCH)
            .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            .setPriority(NotificationCompat.PRIORITY_HIGH)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setShowWhen(false)
            .setSilent(true)
            .setContentIntent(open())
            .setForegroundServiceBehavior(NotificationCompat.FOREGROUND_SERVICE_IMMEDIATE)
            .build()

    private fun session() {
        val text = s["session"] ?: ""
        if (text.isEmpty()) return
        val n = NotificationCompat.Builder(this, CH_SESSION)
            .setSmallIcon(R.drawable.ic_stat_sqwat)
            .setColor(0xFFC6FF3D.toInt())
            .setSubText("en curso")
            .setContentText(text)
            .setOngoing(true)
            .setSilent(true)
            .setShowWhen(false)
            .setContentIntent(open())
            .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            .build()
        nm().notify(ID_SESSION, n)
    }

    private fun ensureChannels() {
        if (Build.VERSION.SDK_INT < 26) return
        val m = nm()
        if (m.getNotificationChannel(CH_REST) == null) {
            m.createNotificationChannel(
                NotificationChannel(CH_REST, "Descanso entre series", NotificationManager.IMPORTANCE_HIGH)
                    .apply {
                        description = "Cuenta atrás con −15 s, +15 s y SALTAR, también bloqueado"
                        setSound(null, null)
                        enableVibration(false)
                        lockscreenVisibility = Notification.VISIBILITY_PUBLIC
                    },
            )
        }
        if (m.getNotificationChannel(CH_SESSION) == null) {
            m.createNotificationChannel(
                NotificationChannel(CH_SESSION, "Entreno en curso", NotificationManager.IMPORTANCE_LOW)
                    .apply { setSound(null, null) },
            )
        }
    }

    override fun onDestroy() {
        h.removeCallbacksAndMessages(null)
        super.onDestroy()
    }
}
