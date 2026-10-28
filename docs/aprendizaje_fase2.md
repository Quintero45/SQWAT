# Aprendizaje · Fase 2 (tareas 2.1–2.10)

Cada sección: **qué hicimos**, **por qué** y **qué mirar en el código**.

## 2.10 Esquema v4 y migraciones
- Drift `schemaVersion = 4`: tablas nuevas (logros, comodines, peso, medidas, fotos, prefs de notificación). `onUpgrade` migra v3→v4 **sin borrar nada**; un test abre una BD v3 real y comprueba que rutinas, plan, sesiones y ajustes siguen.
- Regla de oro: nunca cambies una columna existente; añade y migra.

## 2.1–2.2 Planificador y rutinas avanzadas
- Hojas (`showSqSheet`) sobre el **navegador raíz** para tapar la barra inferior.
- Superseries = un `supersetGroup` compartido; rangos de reps = `repMin/repMax`. El esquema ya lo tenía: la UI solo lo expone.

## 2.3–2.4 Logros y racha
- Catálogo de logros **en código** (lista constante) y estado en BD: añadir un logro = añadir una línea.
- Relleno silencioso al arrancar (no se celebran logros antiguos) y modal una sola vez por logro.
- La racha cuenta días planificados de descanso como "no rompen"; el comodín mensual se gasta solo.

## 2.5–2.6 Cuerpo y fotos
- Media móvil de 7 días: suaviza el ruido diario del peso. Mira `domain/`.
- Fotos en `getApplicationSupportDirectory()/photos`: privadas, no salen en la galería. La cámara se abre con un *intent* del sistema → sin permiso CAMERA.
- Disco lleno: se captura la excepción de escritura y se muestra F10-04 **sin perder la sesión**.

## 2.7 Notificaciones
- `planNotifications()` es una función **pura**: recibe ajustes + plan + fecha y devuelve la lista de avisos. Así se prueba sin teléfono.
- `timezone` + `TZDateTime` para programar en hora local; se reprograma al cambiar ajustes, al abrir y tras reiniciar (`RECEIVE_BOOT_COMPLETED`).
- POSPONER 1 H se procesa en segundo plano (callback top-level con `@pragma('vm:entry-point')`).

## 2.8 Copia y CSV
- `.sqwat` = JSON comprimido con gzip con todas las tablas + fotos en base64 + versión de esquema. `parse()` rechaza copias de una versión **más nueva**.
- `restore()` en **una transacción**: si algo falla, no se toca nada.
- Guardar/abrir con el **Storage Access Framework** (MethodChannel `sqwat/files` en `MainActivity.kt`): sin permisos y el usuario elige Drive.
- CSV con BOM y `;` para que Excel/Sheets en español lo abran bien.

## 2.9 Tema claro
- Mismo `SqwatColors` (ThemeExtension) con otra instancia `light`; `lerp` permite que MaterialApp **anime** el cambio.
- `themeMode: ThemeMode.system` cuando sigues al sistema.
- Preferencias en `app_meta` → viajan en la copia.

## Tests y goldens
- I/O real dentro de `testWidgets` → `tester.runAsync`.
- Goldens a 390 y 360: el de 360 cazó un desbordamiento real en la tarjeta de Hoy.
- Las capturas de Windows son la referencia (fuentes renderizadas allí).

# Checklist de Miller (prueba en el teléfono)

1. **Actualizar desde 0.1 sin perder datos:** con la 0.1 instalada y una sesión registrada, instala `sqwat-fase2-release.apk` encima (sin desinstalar). Abre: rutinas, plan, historial y ajustes siguen ahí.
2. **Recordatorio y POSPONER:** Perfil → Notificaciones → hora del recordatorio a 2 min vista en un día con rutina. Llega "Hoy toca …". Pulsa POSPONER 1 H: desaparece y vuelve 1 h después.
3. **Horas de silencio:** activa silencio que cubra la hora del recordatorio → no llega a esa hora (se mueve a las 07:00).
4. **Desbloquear un logro:** completa tu primera sesión (o la que falte) → aparece el modal del logro una sola vez; en Logros sale desbloqueado.
5. **Copia a Drive, borrar y restaurar:** Perfil → Copia de seguridad → CREAR COPIA AHORA → elige Google Drive. Ajustes de Android → SQWAT → Borrar datos. Abre, RESTAURAR COPIA → elige el archivo en Drive → todo vuelve (fotos incluidas).
6. **Fotos y medidas:** Progreso → Medidas corporales: registra peso y una medida; Fotos → "+" → cámara. Compara dos fotos.
7. **CSV:** Copia de seguridad → EXPORTAR CSV → guárdalo y ábrelo en Sheets/Excel: columnas en español, una fila por serie, acentos bien.
