# SQWAT · Plan de fases

> Documento para **autorizar el inicio del código**. Se lee solo, sin los demás documentos (aunque los referencia).
> Diseño cerrado el 27 oct 2026: 106 pantallas (100 UI + 6 artes) en `figma_import/`.

## Cómo trabajaremos
- **Nada de código hasta tu "adelante".** Cada fase empieza solo cuando apruebas este plan (o la fase concreta) y respondes a su "Decisión que necesito de ti".
- **Un APK al final de cada fase**, que instalas en tu Android para probar. Cada fase incluye una lista de qué probar en el teléfono.
- **Tareas pequeñas** (1–4 h cada una). Cada tarea dice qué aprenderás, para que el proyecto sirva también como portafolio y formación para el mercado laboral (Flutter, Riverpod, go_router, Drift/SQL, testing, CI).
- **Repositorio Git** desde el día 1. Cada tarea = un commit o PR pequeño con su test. CI compila y prueba en cada cambio.
- Al cerrar una fase: demo (APK + capturas), lista de lo que quedó fuera y ajuste del plan si hace falta.
- **Estimación** pensada para dedicación parcial (~10 h/semana) con apoyo del asistente. Son rangos orientativos, no compromisos.

## Resumen

| Fase | Objetivo | Funcionalidades | Esfuerzo | APK |
|---|---|---|---|---|
| 1 | MVP local: entrenar y registrar | F01, F02, F03 (núcleo), F04 (+ anterior/sugerencia, tipos de serie, RIR, descanso en bloqueo, PR al instante), F05 básica, F06 básico, F09 básico, F10, racha simple | 7–9 semanas (72–92 h) | `sqwat-0.1.0` |
| 2 | Constancia y orden | F03 completo (planificador), F08, F07, F09 completo (copia, tema), F16 notificaciones | 4–5 semanas (40–50 h) | `sqwat-0.2.0` |
| 3 | Entrenar mejor | F11 planes, F12 herramientas, F13 modo gimnasio, F05 fichas completas, cambiar ejercicio en sesión, progresión automática fuera de planes, series por músculo con mapa corporal, importar Strong/Hevy | 6–8 semanas (60–80 h) | `sqwat-0.3.0` |
| 4 | Compartir y recuperarse | F14 compartir, F15 recuperación, F16 widgets | 4–5 semanas (40–50 h) | `sqwat-0.4.0` |
| 5 | Pulido y publicación | rendimiento, accesibilidad, EN, Play Store | 2–3 semanas (20–30 h) | `sqwat-1.0.0` (AAB + APK) |

**Total estimado:** 23–30 semanas (232–302 h); antes 20–27 semanas (200–270 h). Cambio del 27 oct 2026 por el análisis de competencia (ADR-016, `08_analisis_competencia.md`).

---
## Fase 1 · MVP local
**Objetivo:** con la app instalada puedes completar onboarding, crear o usar una rutina, entrenar registrando series con descanso y ver tu progreso básico. Todo offline y persistente.
**Pantallas:** F01-01…06 · F02-01…05 · F03-01, 02, 03, 05, 06 (versión simple: asignar día), 08, 09, 10, 11, 14, 16 · F04-01…06 · F05-01, 02, 03, 04, 05…17 (3 fichas completas), 18, 19 · F06-01…05 · F09-01 (perfil, unidades, defaults) · F10-01…03.
**Tareas (en orden)**

| # | Tarea | Aprenderás |
|---|---|---|
| 1.1 | Crear proyecto Flutter 3.38, paquete `app.sqwat`, estructura feature-first, lints estrictos | Estructura profesional de un proyecto, análisis estático |
| 1.2 | Repositorio Git + GitHub Actions (analyze, test, build APK) | Git flow con PRs, CI/CD básico |
| 1.3 | Tema: tokens de `design_tokens.json` → ThemeExtension, fuentes Barlow/Manrope | Theming en Flutter, design tokens |
| 1.4 | Componentes base: SqButton, SqChip, SqStepper, SqNavBar, SqTopBar, SqSheet, SqEmptyState + goldens | Widgets reutilizables, golden tests |
| 1.5 | go_router con StatefulShellRoute (5 tabs) y guarda de onboarding | Navegación declarativa, deep links |
| 1.6 | Drift: AppDatabase, tablas núcleo, DAOs, test en memoria | SQL, ORM tipado, tests de BD |
| 1.7 | Seed: 40 ejercicios + 3 fichas completas + 3 plantillas desde JSON | Assets, carga idempotente, versionado de datos |
| 1.8 | Riverpod: providers de repositorios, ProviderScope con overrides en tests | Inyección de dependencias, estado reactivo |
| 1.9 | Onboarding F01 (guarda perfil y defaults) | Formularios sin formularios, persistencia |
| 1.10 | Biblioteca F05-01/02/03 + búsqueda sin acentos | Consultas con filtros, listas eficientes |
| 1.11 | Fichas Sentadilla/Banca/Peso muerto (tabs, demo, errores, mapa muscular) | CustomPainter/SVG, tabs, contenido estructurado |
| 1.12 | Constructor de rutina F03-08 + selector multi F03-09/10 + reordenar F03-11 | Estado complejo de pantalla, drag & drop |
| 1.13 | Lista/detalle de rutinas, plantillas 1 toque, borrar con DESHACER | Soft delete, snackbars, UX sin diálogos |
| 1.14 | Planificador simple F03-06 (asignar rutina/descanso por día) | Modelado semanal, consultas por fecha |
| 1.15 | Hoy F02 (estado según el día, EMPEZAR en 1 toque, continuar sesión) | Composición de streams, lógica de estado |
| 1.16 | Logger F04-01: ✓ en 1 toque, superserie, notas, guardado incremental | Escrituras incrementales, transacciones |
| 1.17 | **Sesión anterior en cada serie** + mejora sugerida prellenada (+2,5 kg o +1 rep si la vez anterior cumpliste las reps; si no, repetir) | Consultas "última sesión", reglas de dominio puras |
| 1.18 | **Tipos de serie** (calentamiento C · normal · al fallo F · drop D) con 1 toque sobre el número de serie; calentamiento fuera de volumen y PR | Enums persistidos, estado por fila |
| 1.19 | **RIR opcional** por serie (chips 0·1·2·3+, nunca obligatorio, oculto si no se usa) | UX opcional sin fricción, columnas nulas |
| 1.20 | Temporizador de descanso basado en `endsAt` + **notificación persistente con cuenta atrás visible en pantalla de bloqueo** (cronómetro nativo, acciones +15 s / SALTAR) + aviso de fin | Ciclo de vida, notificaciones ongoing, permisos Android 13/14 |
| 1.21 | **Detección automática de PR** al marcar ✓ (e1RM Epley, mejor kg, mejores reps a un peso) con feedback inmediato (vibración + chip PR en la fila) y resumen F04-02 | Lógica de dominio pura con tests unitarios |
| 1.22 | Progreso F06: gráficas, PRs, calendario, historial | Agregados SQL, gráficas |
| 1.23 | Racha simple en Hoy | Algoritmos sobre fechas, tests de borde |
| 1.24 | Ajustes básicos F09-01, errores globales F10 | Manejo de errores, Result/sealed classes |
| 1.25 | Test de integración: onboarding → crear rutina (5 toques) → entreno (anterior, tipo de serie, RIR) → PR | Tests end-to-end |
| 1.26 | Build release firmado del APK | Firmado Android, keystore |

**Tablas:** user_profile, settings, exercises, exercise_content, exercise_muscles, routines, routine_exercises, week_plan_days, templates, sessions, set_logs, personal_records.
**Tests:** unit (Epley, PR por tipo, sugerencia de mejora, tipos de serie excluidos de volumen, racha, defaults), BD en memoria (DAOs), widget (logger, constructor, selector), golden (componentes base), 1 integración end-to-end.
**APK:** `sqwat-0.1.0.apk`. **Prueba en tu teléfono:**
1. Onboarding completo y con "Saltar".
2. Crear una rutina de 3 ejercicios y contar toques (esperado 7).
3. Usar una plantilla.
4. Hacer un entreno real en el gimnasio: series, descanso con pantalla bloqueada (la cuenta atrás se ve en la pantalla de bloqueo y suena/vibra al acabar), terminar.
4b. En la segunda sesión: cada serie muestra la anterior y trae la mejora sugerida ya puesta; marcar una serie de calentamiento y una al fallo; poner RIR en una serie (y comprobar que no es obligatorio).
4c. Superar un peso: el PR aparece en la fila al marcar ✓, no solo al final.
5. Cerrar la app a mitad de entreno y volver ("Continuar").
6. Ver progreso y PR al día siguiente.
7. Modo avión todo el rato.
**Riesgos:** alcance grande para una primera fase (mitigación: si se pasa de 9 semanas, se mueven F06-04/05 y luego RIR (1.19) a la fase 2); notificación de descanso en Android 13/14 (permisos de notificación y alarmas exactas); rendimiento del logger con historial largo.
**Definición de hecho:** todas las tareas cerradas con test; CI verde; registrar una serie sigue costando 1 toque con anterior y sugerencia prellenadas; tipo de serie y RIR nunca bloquean el ✓; la cuenta atrás del descanso visible con el móvil bloqueado; PR avisado al marcar la serie; APK instalado y probado por ti sin bloqueos; 0 crashes en tu prueba en el gimnasio; los datos sobreviven a reiniciar el teléfono; textos en ARB (es).
**Decisión que necesito de ti:**
- (a) ¿Apruebas el alcance de la Fase 1 tal cual o mueves algo (p. ej. Progreso completo) a la Fase 2?
- (b) ¿Mínimo Android a soportar? Propuesta: Android 7.0 (API 24).
- (c) ¿Nombre del repositorio y si será público (portafolio) o privado?

---
## Fase 2 · Constancia y orden
**Objetivo:** que la app te ayude a volver: planificador completo, racha con logros, recordatorios y copia de seguridad.
**Pantallas:** F03-04, 07, 12, 13, 15, 17 · F08-01…03 · F07-01…03 · F09-02, 03, 04 · F10-04, 05 · F16-04 (y notificaciones F16-02/03 sin widgets).
**Tareas**

| # | Tarea | Aprenderás |
|---|---|---|
| 2.1 | Planificador completo: menú, duplicar, copiar a días, confirmar en plan | Operaciones por lotes, UX rápida |
| 2.2 | Ajustes avanzados y resumen de rutina | Formularios colapsables, cálculos derivados |
| 2.3 | Motor de logros (catálogo en código, evaluación al terminar sesión) + F08 | Reglas de negocio, patrón estrategia |
| 2.4 | Racha con descansos planificados y comodín mensual | Casos borde con fechas y zonas horarias |
| 2.5 | Peso corporal y medidas con gráfica | Reutilizar componentes, media móvil |
| 2.6 | Fotos de progreso en almacenamiento privado | Cámara, permisos, archivos |
| 2.7 | NotificationService: canales, presets, horas de silencio, acciones | Notificaciones avanzadas Android |
| 2.8 | Copia `.sqwat` exportar/importar + **exportar CSV** (sesiones y series con tipo y RIR); se mantiene en Fase 2 porque los datos solo viven en el teléfono | Serialización, zip, transacciones, versionado |
| 2.9 | Tema claro | Theming por modo |
| 2.10 | Migración de esquema v1→v2 con test | Migraciones seguras |

**Tablas:** achievements, streak_freezes, body_weights, measurements, progress_photos, notification_prefs (+ migración).
**Tests:** unit (racha, logros, presets, horas de silencio), migración v1→v2, backup ida y vuelta, widget (planificador).
**APK:** `sqwat-0.2.0.apk` (se instala encima de 0.1 **conservando tus datos**). **Prueba:**
1. Actualizar desde 0.1 sin perder historial.
2. Recibir el recordatorio a la hora fijada y probar POSPONER.
3. Horas de silencio.
4. Desbloquear un logro.
5. Exportar copia a Drive, borrar datos de la app e importar.
6. Fotos y medidas.
7. Exportar CSV y abrirlo en una hoja de cálculo (incluye tipo de serie y RIR).
**Riesgos:** fiabilidad de notificaciones programadas (optimización de batería del fabricante); restauraciones con versiones distintas.
**Definición de hecho:** actualización sin pérdida de datos; copia restaurada idéntica (test automatizado); notificaciones verificadas en tu teléfono durante una semana.
**Decisión que necesito de ti:** ¿qué logros quieres en el catálogo inicial (propuesta en 01_PRD F08)? ¿Hora por defecto del recordatorio (propuesta 18:30)?

---
## Fase 3 · Entrenar mejor
**Objetivo:** programas que progresan solos, calculadoras y un modo para usar el móvil en el soporte.
**Pantallas:** F11-01…03 · F12-01…04 · F13-01…06 · F05 fichas completas adicionales.
**Tareas**

| # | Tarea | Aprenderás |
|---|---|---|
| 3.1 | Modelo de planes + 2–3 planes seed | Modelado de dominio complejo |
| 3.2 | Motor de progresión (lineal, descarga) y escritura al planificador | Lógica pura testeable, TDD |
| 3.3 | Herramientas: 1RM, discos (voraz por lado), calentamiento | Algoritmos, redondeos, tests paramétricos |
| 3.4 | Modo gimnasio: layout grande, zurdo, wakelock, vibración | Diseño adaptable, APIs de plataforma |
| 3.5 | Bloqueo táctil y sugerencia de discos dentro del modo | Gestos (long-press), overlays |
| 3.6 | Lote de 10–20 fichas completas de ejercicios (contenido + ilustraciones) | Pipeline de contenido, assets |
| 3.7 | **Cambiar ejercicio a mitad de sesión** (máquina ocupada): sugiere alternativas del mismo músculo y equipo; conserva las series ya hechas | Consultas por similitud, edición de sesión en curso |
| 3.8 | **Progresión automática fuera de planes**: al cumplir las reps objetivo en todas las series, la rutina sube peso/reps sola (reutiliza el motor de 3.2; desactivable por ejercicio) | Reutilizar dominio, reglas configurables con defaults |
| 3.9 | **Series por músculo con mapa corporal** (semana actual, colores por volumen; en Hoy y Progreso) | CustomPainter/SVG interactivo, agregados por músculo |
| 3.10 | **Importar historial de Strong y Hevy (CSV)**: mapeo de ejercicios por nombre con revisión manual de los no reconocidos | Parsing CSV robusto, mapeo difuso, importaciones transaccionales |

**Tablas:** plans, plan_weeks, plan_sessions, plan_enrollments, gym_mode_settings, import_jobs (+ contenido en exercise_content; `auto_progress` en routine_exercises; `swapped_from_exercise_id` en set_logs).
**Tests:** unit (progresión, progresión fuera de planes, discos, calentamiento, series por músculo), import con CSV reales de Strong y Hevy, widget (modo gimnasio en ambas manos), golden (pantalla gym).
**APK:** `sqwat-0.3.0.apk`. **Prueba:** cambiar un ejercicio con la máquina ocupada; ver cómo la rutina sube sola tras cumplir las reps; revisar el mapa corporal de la semana; importar un CSV exportado de Strong o Hevy; empezar un plan y entrenar 2 semanas viendo cómo sube el peso; usar el modo gimnasio en el soporte con la pantalla siempre encendida; bloqueo táctil en el bolsillo; comprobar los discos sugeridos en la barra real.
**Riesgos:** reglas de progresión discutibles (mitigación: conservadoras y editables); consumo de batería con pantalla encendida; tiempo de producir contenido de ejercicios.
**Definición de hecho:** plan de 8 semanas simulado en tests sin errores; cambiar ejercicio en sesión en ≤2 toques; tu historial de Strong/Hevy importado sin duplicados; mapa corporal coincide con las series registradas; modo gimnasio usado en un entreno real completo; batería razonable (sin cifra objetivo hasta medir).
**Decisión que necesito de ti:** ¿qué planes seed incluir (propuesta: Full body 3 días, Upper/Lower 4 días, PPL 6 días)? ¿Qué 20 ejercicios priorizar para fichas completas?

---
## Fase 4 · Compartir y recuperarse
**Objetivo:** presumir de tus entrenos y saber cuándo apretar o descansar; la app en tu pantalla de inicio.
**Pantallas:** F14-01…05 + artes F14-10…15 · F15-01…04 · F16-01…03 (widgets y notificaciones con acciones completas) · F02-02 conectado a recuperación.
**Tareas**

| # | Tarea | Aprenderás |
|---|---|---|
| 4.1 | ShareImageService: render offscreen a PNG 1080×1350/1920 | Rendering, RepaintBoundary, imágenes |
| 4.2 | 5 plantillas de arte + opciones + goldens | Composición visual, golden tests |
| 4.3 | Compartir/Guardar (share_plus, MediaStore) | Intents de Android |
| 4.4 | Registro de sueño y energía | CRUD rápido, UX de 1 toque |
| 4.5 | Cálculo de recuperación por músculo y "qué entrenar hoy" | Modelos heurísticos, consultas por ventana de tiempo |
| 4.6 | Sugerencia de descarga y aplicarla al plan | Integración entre features |
| 4.7 | Widgets Android 2×2, 4×2, 4×4 con home_widget + deep links | Código nativo Android (Kotlin/Glance), WorkManager |
| 4.8 | Acciones de notificación completas (SALTAR, +15 s, COMPARTIR) | Background handlers |

**Tablas:** share_prefs, sleep_logs, energy_checkins, widget_configs.
**Tests:** golden de cada arte en ambos formatos, unit de recuperación y descarga, integración compartir.
**APK:** `sqwat-0.4.0.apk`. **Prueba:** compartir un entreno a Instagram Historias y WhatsApp; añadir los 3 widgets y empezar un entreno desde el widget; registrar sueño una semana y ver el mapa; recibir notificación de PR y compartir desde ella.
**Riesgos:** widgets requieren código nativo (curva de aprendizaje); calidad del texto en imágenes renderizadas; la heurística de recuperación es orientativa (texto de aviso).
**Definición de hecho:** imágenes idénticas a los artes de diseño (golden); widgets se actualizan tras entrenar y a medianoche; ningún dato sale del teléfono salvo lo que tú compartes.
**Decisión que necesito de ti:** ¿qué redes priorizar en la hoja de compartir? ¿Mostrar el peso por defecto en las imágenes (propuesta: sí)?

---
## Fase 5 · Pulido y publicación
**Objetivo:** versión 1.0 lista para Google Play.
**Tareas:** inglés completo (ARB en) · auditoría de accesibilidad (TalkBack, escala de texto) · perfilado de rendimiento (arranque, logger con 1 año de datos sintéticos) · icono adaptativo y splash nativo · política de privacidad (sin recogida de datos) · ficha de Play Store y capturas desde los diseños · AAB firmado · prueba cerrada en Play Console.
**Aprenderás:** publicación en Play Store, perfilado con DevTools, accesibilidad real.
**APK/AAB:** `sqwat-1.0.0`. **Prueba:** app en inglés, TalkBack en el logger, instalación desde la prueba cerrada.
**Riesgos:** requisitos de Play Console (verificación de cuenta de desarrollador y prueba cerrada con testers antes de producción para cuentas nuevas personales); conflicto de marca (ver Pendientes).
**Definición de hecho:** sin errores en pre-launch report; app aprobada en prueba cerrada.
**Decisión que necesito de ti:** cuenta de desarrollador de Google Play (personal u organización) y nombre final de publicación.

---
## Pendientes (fuera de las fases, decidir antes de publicar)
1. **Marca SQWAT:** verificar registro de marca (Colombia SIC y, si aplica, EUIPO/USPTO clase 9 y 41), dominio (`sqwat.app`, `.com`, `.co`) y handles (@sqwat en Instagram, TikTok, X). Riesgo: al ser una deformación de *squat* (palabra descriptiva en fitness), la marca es más débil y puede ser difícil de defender u oponerse a terceros; puede requerir registrarse como marca mixta (logo W + nombre). **No está comprobado aún.**
2. **Figma:** los componentes son grupos SVG importados, no componentes Figma con variantes ni estilos/variables. Pendiente convertirlos si se va a iterar el diseño o trabajar con más personas. La página "Pantallas v1" se reimporta desde `figma_import/rows/`.
3. **Contenido:** más ejercicios con demostración (objetivo: todas las fichas de los ejercicios usados en plantillas y planes) y **programas guiados** (planes con explicación semana a semana). Requiere un proceso para producir ilustraciones y textos revisados.
4. **Vídeo de demostración:** opcional; hoy se resuelve con ilustraciones locales.
5. **Backlog (después de la Fase 5, desde el análisis de competencia):** superseries avanzadas y circuitos, Health Connect, Wear OS, notas por serie.
6. **Sincronización en la nube / cuenta:** fuera de alcance; la arquitectura de repositorios lo permite más adelante.
7. **Revisión de contenido técnico** (técnica, recuperación) por un entrenador certificado antes de publicar.
