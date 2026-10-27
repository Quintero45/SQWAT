# 01 · PRD — Funcionalidades F01–F16

Prioridad: **MVP** (Fase 1, primer APK útil) · **v1.1** (Fases 2–3) · **Luego** (Fase 4+). Ver `06_plan_fases.md`.
Formato de criterios: *Dado / Cuando / Entonces* abreviado. Los códigos de pantalla corresponden a `figma_import/screens/`.

---
## F01 · Onboarding y perfil — MVP
**Propósito:** llegar a la pantalla Hoy en menos de 30 s con la información mínima para personalizar defaults.
**Pantallas:** F01-01 Splash · F01-02 Bienvenida · F01-03 Objetivo · F01-04 Tu nivel · F01-05 Nombre y unidades · F01-06 Permiso de notificaciones.
**Historias**
- Como usuario nuevo quiero empezar sin crear cuenta para entrenar hoy mismo.
- Como usuario quiero elegir objetivo y nivel para que la app me proponga una plantilla adecuada.
- Como usuario quiero poder saltar el onboarding y configurarlo después.
**Criterios de aceptación**
- Splash ≤ 1,5 s en dispositivo medio; ejecuta migraciones de BD antes de navegar.
- "Saltar" en Bienvenida lleva a Hoy con defaults (objetivo fuerza, nivel principiante, 3 días, kg).
- Objetivo y nivel: 1 toque cada uno y avanza solo (sin botón SIGUIENTE obligatorio).
- Nombre es opcional; unidades kg/lb por segmentado (defecto según locale: kg).
- Permiso de notificaciones: se pide el permiso del sistema solo tras tocar PERMITIR; OMITIR no vuelve a preguntar en 7 días.
- Al terminar se guarda `UserProfile` y `onboardingDone=true`; no se vuelve a mostrar.
**Defaults:** kg, 3 días/semana, preset notificaciones Normales, tema oscuro.
**Estados:** permiso denegado → toggle de notificaciones queda off con enlace a ajustes del sistema; error de migración → F10-01.

## F02 · Hoy — MVP
**Propósito:** responder "¿qué entreno hoy?" y empezar en 1 toque.
**Pantallas:** F02-01 Inicio · F02-02 Día de descanso · F02-03 Cargando · F02-04 Hoy sin rutina · F02-05 Hoy con rutina del día.
**Historias**
- Quiero ver la rutina de hoy y empezar con un toque.
- Quiero ver mi racha y mi último PR sin buscar.
- Si hoy es descanso, quiero saberlo y ver qué hacer para recuperar.
**Criterios**
- Si `WeekPlanDay` de hoy tiene rutina → F02-05 con EMPEZAR; 1 toque abre el logger (F04-01) con la sesión creada.
- Si es día de descanso planificado → F02-02; la racha no se rompe.
- Sin rutina asignada → F02-04 con "Elegir rutina" y "Entreno libre".
- Skeleton (F02-03) solo si la carga supera 300 ms.
- Acceso a Herramientas (F12) y al Modo gimnasio (F13) desde la tarjeta de hoy.
**Estados:** primer día sin datos → racha 0 y stats ocultas; sesión en curso sin terminar → tarjeta "Continuar entreno".

## F03 · Rutinas y planificador — MVP (F03-14…17 parcial)
**Propósito:** crear y organizar rutinas con el mínimo de toques y asignarlas a días.
**Pantallas:** F03-01 Vacío · F03-02 Lista · F03-03 Detalle · F03-04 Crear/editar (versión simple) · F03-05 Plantillas · F03-06 Planificador semanal · F03-07 Planificador vacío · F03-08 Constructor · F03-09 Selector de ejercicios · F03-10 Selector sin resultados · F03-11 Reordenar · F03-12 Ajustes avanzados · F03-13 Resumen · F03-14 Menú · F03-15 Copiar a días · F03-16 Eliminada con deshacer · F03-17 Confirmar eliminar en plan.
**Historias**
- Quiero crear una rutina en una sola pantalla eligiendo varios ejercicios a la vez.
- Quiero usar una plantilla (PPL, Full body, Upper/Lower) con 1 toque.
- Quiero asignar rutinas a días de la semana y copiar una a varios días.
- Quiero borrar sin diálogos molestos, pero poder deshacer.
**Criterios**
- Crear desde cero: FAB "Crear rápido" (1) → Añadir ejercicios (2) → marcar ejercicio (3) → AÑADIR N (4) → GUARDAR (5). Cada ejercicio extra +1.
- Cada ejercicio añadido llega con 3×10, 90 s, último peso usado (o vacío si nunca se hizo).
- El nombre de rutina se autogenera ("Rutina A", "Día de pierna" si dominan cuádriceps/glúteos) y es editable inline.
- Selector: búsqueda incremental, chips Recientes/Músculo, multi-selección; sin resultados → CREAR "texto" (crea ejercicio personalizado con 1 toque).
- Reordenar con long-press + arrastre; persiste `order`.
- Ajustes avanzados (rango de reps, descanso, superserie, notas) colapsados por defecto.
- Eliminar → soft delete + snackbar DESHACER 5 s; si la rutina pertenece a un plan activo → diálogo F03-17.
- Planificador: tocar un día → menú (asignar/descanso/duplicar/copiar); copiar a días mediante chips.
**Estados:** sin rutinas → F03-01/F03-07 con plantillas a 1 toque; plantilla ya usada → se crea copia "(2)".

## F04 · Entrenamiento activo — MVP
**Propósito:** registrar series rápido y descansar el tiempo justo.
**Pantallas:** F04-01 Logger · F04-02 Sesión completa + PR · F04-03 Temporizador de descanso · F04-04 Superserie · F04-05 Notas · F04-06 Confirmar terminar.
**Historias**
- Quiero marcar una serie como hecha con un toque usando el peso de la última vez.
- Quiero un temporizador que arranque solo y me avise al terminar aunque bloquee el móvil.
- Quiero ver al terminar duración, volumen, series y si hice PR.
- Quiero ver qué hice la última vez y que la app me proponga el siguiente paso sin pensar.
- Quiero marcar calentamientos y series al fallo y, si quiero, cuánto me quedó en reserva (RIR).
- Quiero cambiar un ejercicio si la máquina está ocupada (Fase 3).
**Criterios**
- Fila de serie muestra "Anterior: kg × reps (RIR)" de la última sesión de ese ejercicio y llega **prellenada con la mejora sugerida**: si la vez anterior completaste las reps objetivo en todas las series → +2,5 kg (compuestos) / +1 rep (aislados, hasta rep_max); si no → repetir. Se puede corregir con los steppers; ✓ registra `SetLog` y arranca descanso (`restSec` del ejercicio).
- **Tipo de serie:** tocar el número de serie alterna normal → C (calentamiento) → F (al fallo) → D (drop). Calentamiento no cuenta para volumen, PR ni sugerencia; drop se agrupa con la serie anterior sin descanso.
- **RIR opcional:** chips 0 · 1 · 2 · 3+ junto a la fila tras marcar ✓; nunca obligatorio; ocultable en Ajustes (por defecto visible y vacío).
- Steppers peso ±2,5 kg (±5 lb), reps ±1; mantener pulsado acelera.
- El descanso sigue con app en segundo plano: **notificación persistente con cuenta atrás visible en la pantalla de bloqueo** (cronómetro nativo de Android, acciones +15 s y SALTAR) y aviso de fin con sonido/vibración (F16 tipo `restEnd`).
- **PR automático al marcar ✓** (tipos: mejor e1RM Epley, mejor kg, más reps a un mismo peso; excluye calentamiento) → vibración corta + chip PR en la fila al instante, y lista en el resumen F04-02.
- Terminar con series pendientes → F04-06; sin pendientes termina directo.
- La sesión se guarda de forma incremental: si la app muere, al volver aparece "Continuar entreno".
- **Fase 3:** cambiar ejercicio en sesión (alternativas mismo músculo/equipo, conserva series hechas); progresión automática fuera de planes (desactivable por ejercicio).
**Estados:** sesión vacía (0 series) al terminar → se descarta sin guardar con snackbar; superserie A1/A2 alterna ejercicios y el descanso aplica tras A2.

## F05 · Biblioteca y detalle de ejercicios — MVP (básica) · v1.1 (contenido completo)
**Propósito:** encontrar ejercicios y aprender a hacerlos bien.
**Pantallas:** F05-01 Biblioteca · F05-02 Filtros · F05-03 Detalle (simple) · F05-04 Personalizado · F05-05…09 Sentadilla (Resumen, Demo, Técnica y errores, Músculos, Mi historial) · F05-10…13 Press de banca · F05-14…17 Peso muerto · F05-18 Plantilla genérica · F05-19 Agregar a rutina · F05-20 Demo sin conexión.
**Historias**
- Quiero buscar por nombre o músculo y filtrar por equipo.
- Quiero ver una demostración paso a paso, los errores comunes y los músculos que trabaja.
- Quiero añadir el ejercicio a una rutina desde la ficha en 2 toques.
**Criterios**
- Búsqueda insensible a acentos y mayúsculas ("press banca" encuentra "Press de banca").
- Tabs Resumen · Demo · Técnica · Músculos (· Historial si hay datos).
- Demo: secuencia de ilustraciones locales (offline). Si existe `videoUrl` y no hay red → F05-20 con versión ilustrada.
- Técnica: pasos numerados + "Lo que NO debes hacer" con fotogramas marcados en rojo.
- Músculos: mapa frontal/trasero con principales (Volt) y secundarios (Moss) y %.
- Personalizado: solo nombre obligatorio; resto opcional (F05-18 muestra plantilla vacía).
**MVP:** biblioteca con ~40 ejercicios básicos (nombre, músculos, equipo, tipo) + 3 fichas completas (sentadilla, banca, peso muerto). **v1.1:** fichas completas para el resto.
**Estados:** búsqueda sin resultados → crear personalizado; ejercicio sin demo → F05-18.

## F06 · Progreso — MVP (básico)
**Propósito:** ver si progreso.
**Pantallas:** F06-01 Progreso · F06-02 Vacío PRs · F06-03 Lista de PRs · F06-04 Calendario/heatmap · F06-05 Historial.
**Historias:** ver mejor serie por ejercicio en el tiempo; ver PRs; ver qué días entrené; revisar sesiones pasadas.
**Criterios**
- Segmentado Semana/Mes/Año; gráfica de línea de mejor serie (1RM estimado) por ejercicio elegido.
- Volumen semanal (kg) y sesiones; constancia = sesiones hechas / planificadas.
- Historial ordenado por fecha, toque → detalle de sesión (solo lectura, editable en v1.1).
- **Fase 3:** series por músculo de la semana con mapa corporal (también resumido en Hoy); importar historial de Strong/Hevy (CSV) desde Ajustes › Copia.
**Estados:** < 2 sesiones → F06-02 con mensaje motivador; ejercicio sin datos → gráfica vacía punteada.

## F07 · Medidas corporales — v1.1
**Pantallas:** F07-01 Peso corporal · F07-02 Medidas · F07-03 Fotos de progreso.
**Historias:** registrar peso en 2 toques; registrar medidas (cintura, pecho, brazo, muslo…); comparar fotos.
**Criterios:** stepper con último valor; gráfica con media móvil 7 días; fotos guardadas en almacenamiento privado de la app (no galería); comparar 2 fotos lado a lado.
**Estados:** sin espacio → F10-04; sin fotos → vacío con CTA cámara; permiso de cámara denegado → explicación + ajustes.

## F08 · Logros y racha — v1.1 (racha en MVP)
**Pantallas:** F08-01 Logros · F08-02 Detalle de racha · F08-03 Logro desbloqueado.
**Historias:** ver mi racha; desbloquear insignias; no perder la racha por descansos planificados.
**Criterios**
- Racha = días consecutivos cumpliendo el plan (día de entreno con sesión o día de descanso planificado). 1 comodín al mes.
- Logros evaluados al terminar sesión; el modal F08-03 aparece una vez por logro.
- Catálogo inicial (ej.): Primera sesión, Racha 7/30/100, Club 100 kg en un básico, 10/50/100 sesiones, Primer PR.
**MVP:** contador de racha en Hoy. **v1.1:** pantallas de logros.

## F09 · Ajustes — MVP (perfil, unidades, defaults, backup) · v1.1 (tema)
**Pantallas:** F09-01 Perfil y ajustes · F09-02 Tema · F09-03 Copia y restaurar · F09-04 Notificaciones (entrada a F16-04).
**Criterios**
- Defaults editables: series, reps, descanso, barra, inventario de discos.
- Exportar copia `.sqwat` (JSON comprimido) vía hoja del sistema; importar con validación de versión → F10-05.
- Exportar CSV de sesiones.
**Estados:** archivo inválido → error con motivo; versión de copia más nueva que la app → bloquear e indicar actualizar.

## F10 · Estados globales — MVP
**Pantallas:** F10-01 Error · F10-02 Confirmar borrar · F10-03 Toasts y snackbar · F10-04 Sin almacenamiento · F10-05 Restaurando.
**Criterios:** todo error no recuperable muestra F10-01 con REINTENTAR y VOLVER A INICIO y registra el error localmente; snackbar con DESHACER 5 s; toasts de éxito 2 s; sin espacio detectado antes de escribir fotos/backup.

## F11 · Planes — v1.1
**Pantallas:** F11-01 Lista de planes · F11-02 Detalle de plan · F11-03 Plan activo.
**Historias:** seguir un programa de varias semanas que suba el peso por mí.
**Criterios:** EMPEZAR PLAN en 2 toques; progresión activada por defecto (lineal +2,5 kg si se completan todas las reps); semana de descarga −10 %; el plan asigna rutinas al planificador; solo un plan activo.
**Estados:** sesión de plan saltada → se reprograma o se marca saltada (no retrocede semana); abandonar plan → snackbar DESHACER.

## F12 · Herramientas — v1.1
**Pantallas:** F12-01 Hub · F12-02 1RM · F12-03 Discos · F12-04 Calentamiento.
**Criterios:** 1RM con Epley (y Brzycki como alternativa) + tabla 95–70 %; discos: algoritmo voraz por lado según inventario y barra (20/15/10 kg), avisa si no es exacto; calentamiento: 5 series con % y kg redondeado al disco disponible.
**Estados:** peso menor que la barra → aviso; inventario insuficiente → muestra el más cercano.

## F13 · Modo gimnasio — v1.1
**Pantallas:** F13-01 Serie activa · F13-02 Descanso · F13-03 Bloqueo táctil · F13-04 Sugerencia de discos · F13-05 Ajustes del modo · F13-06 Serie activa zurdo.
**Historias:** usar la app con el móvil en el soporte, con manos sudadas y a distancia.
**Criterios**
- Pantalla siempre encendida mientras el modo está activo (wakelock), se libera al salir.
- Objetivos táctiles ≥ 72 dp; botón HECHO ≥ 120 dp de alto; vibración al marcar y al terminar descanso.
- Bloqueo táctil: overlay que ignora toques; desbloquear manteniendo 1 s. Bloqueo automático tras HECHO si está activado.
- Mano izquierda espeja los steppers (F13-06).
- Comparte datos y sesión con el logger F04 (mismo estado, distinta presentación).
**Defaults:** pantalla on, vibración on, sonido off, bloqueo automático on, mano derecha.

## F14 · Compartir como imagen — v1.1
**Pantallas:** F14-01 Elegir plantilla · F14-02 Opciones · F14-03 Hoja de compartir · F14-04 Compartir logro · F14-05 Compartir racha · Artes F14-10…15.
**Criterios**
- Plantillas: Póster, Datos, Mínimo, Racha (+ Logro). Formatos post 1080×1350 y historia 1080×1920.
- Opciones: mostrar peso (on), insignia PR (on si hubo PR), fondo Volt/Ink.
- La imagen se genera localmente en < 1 s y se comparte por la hoja del sistema (Instagram, WhatsApp, X, Guardar…). Sin permisos de galería para compartir; "Guardar" usa MediaStore.
- 2 toques desde Sesión completa.
**Estados:** fallo de render → toast y reintento; sin apps destino → solo Guardar.

## F15 · Descanso y recuperación — Luego
**Pantallas:** F15-01 Hub · F15-02 Registro de sueño · F15-03 Sugerencia de descarga · F15-04 Vacío.
**Criterios**
- Estado por músculo (fresco/recuperando/fatigado) derivado de volumen de las últimas 72 h por músculo (ponderado por rol primario/secundario) y ajustado por sueño.
- Check-in sueño y energía de 1 toque; registro detallado prellenado con la media.
- "Qué entrenar hoy" propone la rutina cuyos músculos estén más frescos.
- Descarga sugerida tras 3 semanas con carga alta (volumen > media de 4 semanas +15 %); APLICAR reduce el volumen 40 % esa semana.
- Vacío hasta 2 sesiones registradas.
**Aviso:** orientativo, no consejo médico (texto en la pantalla).

## F16 · Widgets y notificaciones — v1.1 (recordatorio y fin de descanso en MVP)
**Pantallas:** F16-01 Widgets en inicio · F16-02 Pantalla de bloqueo · F16-03 Notificaciones expandidas · F16-04 Ajustes de notificaciones.
**Criterios**
- Widgets Android: 2×2 racha, 4×2 hoy + EMPEZAR (deep link al logger), 4×4 semana + volumen. Se actualizan al terminar sesión y a medianoche.
- Tipos: recordatorio de entreno, fin de descanso, racha en riesgo, PR logrado, resumen semanal, recuperación. Acciones: EMPEZAR, POSPONER 1 H, SALTAR, +15 s, COMPARTIR, VER RESUMEN.
- Presets: Pocas (recordatorio + fin de descanso), Normales (4 de 6), Todas. Cambiar un toggle pasa a "Personalizado".
- Horas de silencio (defecto 22:30–07:00) silencian todo salvo fin de descanso con sesión activa.
- Agrupadas por app en la bandeja.
**Estados:** permiso denegado (Android 13+) → banner con enlace a ajustes; alarmas exactas no permitidas → fin de descanso usa temporizador en primer plano.
