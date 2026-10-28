# Aprendizaje Fase 4

## Qué aprendiste
- **Compartir sin servidores:** la imagen se pinta en el teléfono (RepaintBoundary → PNG), se guarda en caché y se pasa a Instagram o WhatsApp con un FileProvider (`content://`). Nada sale del teléfono salvo lo que tú compartes.
- **Historias de Instagram:** se abren con el intent `com.instagram.share.ADD_TO_STORY`. Si falla, se usa un envío normal.
- **Guardar en Galería:** se usa MediaStore (Pictures/SQWAT), así que no hace falta permiso de almacenamiento.
- **Recuperación:** la fatiga de cada músculo baja de forma exponencial (τ ≈ 30 h), y dormir poco o tener poca energía la alarga. Es orientativo, no consejo médico.
- **Descarga:** se propone cuando llevas 3 semanas por encima de 1,15× tu base. Aplica −40 % de series durante 7 días y se puede deshacer.
- **Widgets:** Android no ejecuta Flutter en el inicio. La app deja un JSON (home_widget) y Kotlin pinta RemoteViews. A medianoche una alarma repinta con el día nuevo.
- **Deep links:** `sqwat://open?to=/ruta`. `/start/<rutina>` empieza el entreno directamente.
- **Descanso nativo:** un servicio en primer plano mantiene viva la cuenta atrás con el móvil bloqueado. Los botones hablan con el servicio, y este avisa a la app.

## Checklist para Miller (instala `sqwat-fase4-release.apk`)
1. [ ] Al terminar un entreno → Compartir → **Historias**: se abre Instagram Historias con la imagen 1080×1920.
2. [ ] Lo mismo con **WhatsApp**: se adjunta la imagen 1080×1350.
3. [ ] **Guardar**: la imagen aparece en Galería › SQWAT.
4. [ ] El interruptor de **peso**: viene encendido y, al apagarlo, desaparecen los kg del arte.
5. [ ] **Logro desbloqueado** → COMPARTIR abre el arte del logro y se puede enviar.
6. [ ] Añade los **3 widgets** (mantén pulsado el inicio › Widgets › SQWAT): Racha 2×2, Hoy 4×2 y Semana 4×4.
7. [ ] Toca **EMPEZAR** en el widget Hoy: se abre directamente el entreno de la rutina de hoy.
8. [ ] Termina un entreno: los widgets se actualizan (racha, día en volt, volumen). Al día siguiente, tras medianoche, "Hoy" cambia solo.
9. [ ] **Sueño**: Progreso › Recuperación › Sueño → elige horas y calidad → GUARDAR. La energía se registra con 1 toque.
10. [ ] **Mapa de recuperación**: los músculos que entrenaste ayer se ven en naranja o verde, y "Qué entrenar hoy" sugiere una rutina. Pulsa ▶ para empezarla.
11. [ ] En un día de descanso, Hoy muestra el plan de recuperación con VER RECUPERACIÓN.
12. [ ] Haz un **PR** y termina el entreno: llega la notificación "NUEVO PR". **COMPARTIR** abre el arte del entreno y VER abre los récords.
13. [ ] **Temporizador**: marca una serie y bloquea el móvil. La tarjeta muestra la cuenta atrás grande, DE 2:00, SIGUIENTE kg × reps, la barra y −15 S / +15 S / SALTAR. Los botones deben funcionar sin desbloquear, debe vibrar a 3 s del final y al terminar, y la app tiene que quedar sincronizada al volver.
14. [ ] Si ves la tarjeta del descanso en un fondo claro (tema claro del sistema), avísame.
