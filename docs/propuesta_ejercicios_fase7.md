# Propuesta de ejercicios · Fase 7 (auditoría, sin cambios de código)

Fecha: 3 nov 2026 · Base: commit `e4712ea` (0.6.1+8).

## 1. Dónde vive el catálogo

| Pieza | Ubicación | Notas |
|---|---|---|
| Datos fuente | `assets/seed/seed_v1.json` | `seedVersion: 3`, 60 ejercicios + 3 plantillas. Cada ejercicio: `id` (slug estable), `nameEs`, `nameEn`, `slug`, `type` (compuesto/aislado), `logType` (peso_reps/reps/tiempo), `equipment[]`, `difficulty`, `muscles[{muscle, role, pct}]`, `content{description, purpose, steps, benefits, mistakes, frames, breathing}`. |
| Tablas Drift | `lib/core/db/tables/exercise_tables.dart` | `exercises` (is_custom, is_favorite, content_version, deleted_at), `exercise_content` (1:1, ficha), `exercise_muscles` (N:M con rol y %). |
| Carga | `lib/core/db/seed/seed_loader.dart` | Idempotente: compara `seedVersion` con `app_meta.seed_version`; si es mayor, hace upsert en una transacción. |
| Upsert | `ExercisesDao.upsertSeedExercise` | `INSERT … ON CONFLICT DO UPDATE` **solo si is_custom = 0** y **sin tocar is_favorite**; reemplaza músculos y hace upsert de la ficha. |
| Vocabulario | `lib/core/l10n/labels.dart` (`DomainLabels`) | 13 músculos: pecho, hombros, biceps, triceps, abdomen, dorsales, trapecio, lumbar, gluteos, cuadriceps, isquios, aductores, pantorrillas. 10 equipos: barra, mancuerna, maquina, polea, peso_corporal, kettlebell, banco, rack, barra_fija, paralelas. Las etiquetas se traducen con `l.muscle()` y `l.equip()` (arb). |
| Muñeco | `lib/core/widgets/sq_body.dart` + `assets/body/body_front.svg` / `body_back.svg` | Mapa músculo → ids del SVG: pecho→pectoral, hombros→deltoide, abdomen→abdominal+oblicuo, pantorrillas→gemelo, aductores→cuadriceps (el SVG no tiene aductores), antebrazo se deriva de bíceps/tríceps. |
| Lesiones | `lib/features/injuries/domain/injury_rules.dart` | `exerciseZoneLoad` por id (carga alta/media en rodilla, hombro, lumbar, codo, muñeca, cadera, tobillo, cuello). Si un ejercicio no está en el mapa, usa el músculo principal (`_muscleZone`, carga media). |
| Ilustraciones | `assets/exercises/<id>/frame1..4.svg` | 60 carpetas, 4 fotogramas por ejercicio (demo F05-06), referenciados desde `content.frames`. |
| 1RM / PR | `tools_math.dart`, `pr_detector.dart`, `progression.dart` | Genéricos por `logType = peso_reps` (Epley/Brzycki). No dependen del id. |
| Traducciones | `nameEs` / `nameEn` en el JSON (no en el arb) | La ficha solo tiene ES (`descriptionEn` nullable). |
| Biblioteca | `library_view.dart` (`applyLibraryFilter`), `exercise_picker_sheet.dart` | Filtro por músculo y por **primer** equipo; búsqueda por `slug` sin acentos. |

**Cómo llega a usuarios existentes:** basta con subir `seedVersion` a 4 y añadir entradas al JSON. En el siguiente arranque, `SeedLoader.run()` inserta los nuevos y actualiza los del seed sin tocar favoritos, ejercicios personalizados, historial (`session_sets` referencia por id) ni rutinas. **No hace falta migración de esquema** salvo que se añadan columnas o músculos nuevos.

## 2. Catálogo actual (60)

**Por músculo principal:** glúteos 12 · cuádriceps 9 · pecho 9 · hombros 8 · dorsales 8 · tríceps 7 · isquios 5 · abdomen 5 · bíceps 4 · trapecio 3 · lumbar 2 · pantorrillas 2 · aductores 1.

**Por equipo (un ejercicio puede tener varios):** mancuerna 20 · banco 17 · barra 16 · **máquina 6** · **polea 6** · peso corporal 5 · rack 4 · barra fija 3 · paralelas 1 · kettlebell 1.

**Por registro:** peso_reps 48 · reps 10 · tiempo 2. Los 60 tienen ficha completa y 4 fotogramas.

Máquinas actuales: prensa, extensión de cuádriceps, curl femoral, aductores, gemelos sentado, jalón. Poleas: aperturas, face pull, remo sentado, extensión de tríceps, crunch en polea, jalón.

## 3. Qué falta

- **Máquinas por grupo:** hack, péndulo, Smith, belt squat, curl femoral sentado/tumbado, abductores, glúteo en máquina, hip thrust en máquina, pec deck, press de pecho (plano/inclinado/declinado), dominadas y fondos asistidos, remo en máquina, pullover en máquina, press de hombro y elevación lateral en máquina, deltoide posterior en máquina, curl y tríceps en máquina, crunch en máquina, gemelos de pie, en prensa y en Smith.
- **Poleas:** cruces alto/bajo, jalón con varios agarres, pullover con brazos rectos, remo a un brazo, laterales/frontales/pájaros, cuerda, Bayesian, Pallof, leñador, pull-through, patada de glúteo.
- **Mancuernas y barra:** variantes de curl, aperturas, press declinado, sumo, hexagonal, piernas rígidas, Pendlay, barra T, foca, landmine, push press, JM press.
- **Calistenia:** variantes de flexiones, pistol, nórdico, sissy, hollow, dead bug, plancha lateral, pike, pino.
- **Cardio básico** (registro por tiempo): cinta, bici, elíptica, remo, escaladora, cuerda, bici de aire.
- **Rehabilitación y bajo impacto** útiles para el mapa de lesiones: bird dog, dead bug, rotación externa, banda, tibial, wall sit.

## 4. Propuesta: 151 ejercicios nuevos (60 → 211)

Músculos con los 13 ids del vocabulario (compatibles con el muñeco). "Zonas de lesión" alimenta `exerciseZoneLoad`: ＋ = carga alta y el resto media; "—" = sin carga relevante. Las notas "rehab/amigable" sirven como alternativas al sustituir.

**Reparto:** Piernas 44 · Espalda 22 · Pecho 20 · Brazos 19 · Hombros 17 · Core 14 · Cardio 9 · Cuerpo completo 6. **Por equipo principal:** máquina 48 · peso corporal 29 · polea 26 · mancuerna 23 · barra 17 · kettlebell 3 · otros 5.

### Piernas

| id | Nombre | Principal | Secundarios | Equipo | Tipo | Registro | Zonas de lesión (＋ = carga alta) |
|---|---|---|---|---|---|---|---|
| `hack_squat` | Sentadilla hack (máquina) | cuadriceps | gluteos, aductores | máquina | compuesto | peso_reps | rodilla＋ |
| `pendulum_squat` | Sentadilla péndulo | cuadriceps | gluteos | máquina | compuesto | peso_reps | rodilla＋ |
| `smith_squat` | Sentadilla en Smith | cuadriceps | gluteos, aductores | máquina, rack | compuesto | peso_reps | rodilla＋, lumbar |
| `leg_press_single` | Prensa a una pierna | cuadriceps | gluteos | máquina | compuesto | peso_reps | rodilla |
| `leg_press_high_feet` | Prensa pies altos (glúteo) | gluteos | isquios, cuadriceps | máquina | compuesto | peso_reps | rodilla, lumbar |
| `leg_press_horizontal` | Prensa horizontal sentado | cuadriceps | gluteos | máquina | compuesto | peso_reps | rodilla |
| `v_squat` | Sentadilla en V (máquina) | cuadriceps | gluteos | máquina | compuesto | peso_reps | rodilla＋ |
| `belt_squat` | Sentadilla con cinturón (belt squat) | cuadriceps | gluteos | máquina | compuesto | peso_reps | rodilla＋ (alternativa sin lumbar) |
| `leg_extension_single` | Extensión de cuádriceps a una pierna | cuadriceps | — | máquina | aislado | peso_reps | rodilla＋ |
| `leg_curl_seated` | Curl femoral sentado | isquios | pantorrillas | máquina | aislado | peso_reps | rodilla |
| `leg_curl_lying` | Curl femoral tumbado | isquios | pantorrillas | máquina | aislado | peso_reps | rodilla |
| `leg_curl_standing` | Curl femoral de pie a una pierna | isquios | — | máquina | aislado | peso_reps | rodilla |
| `nordic_curl` | Curl nórdico | isquios | gluteos | peso corporal | aislado | reps | rodilla＋ |
| `hip_abduction` | Abductores en máquina | gluteos | — | máquina | aislado | peso_reps | cadera |
| `hip_adduction_cable` | Aducción en polea | aductores | — | polea | aislado | peso_reps | cadera |
| `glute_kickback_machine` | Patada de glúteo en máquina | gluteos | isquios | máquina | aislado | peso_reps | lumbar |
| `glute_kickback_cable` | Patada de glúteo en polea | gluteos | isquios | polea | aislado | peso_reps | lumbar |
| `hip_thrust_machine` | Hip thrust en máquina | gluteos | isquios | máquina | compuesto | peso_reps | — |
| `hip_thrust_smith` | Hip thrust en Smith | gluteos | isquios | máquina, banco | compuesto | peso_reps | — |
| `glute_bridge_single` | Puente de glúteo a una pierna | gluteos | isquios | peso corporal | aislado | reps | — |
| `cable_pull_through` | Pull-through en polea | gluteos | isquios, lumbar | polea | compuesto | peso_reps | lumbar |
| `reverse_hyper` | Hiperextensión inversa | gluteos | lumbar, isquios | máquina | aislado | peso_reps | lumbar |
| `back_extension_45` | Extensión lumbar a 45° (glúteo) | gluteos | lumbar, isquios | banco | aislado | peso_reps | lumbar |
| `sumo_deadlift` | Peso muerto sumo | gluteos | aductores, cuadriceps, lumbar | barra | compuesto | peso_reps | lumbar＋, cadera |
| `trap_bar_deadlift` | Peso muerto con barra hexagonal | cuadriceps | gluteos, lumbar, trapecio | barra | compuesto | peso_reps | lumbar, rodilla |
| `stiff_leg_deadlift` | Peso muerto piernas rígidas | isquios | gluteos, lumbar | barra | compuesto | peso_reps | lumbar＋ |
| `single_leg_rdl_db` | Peso muerto rumano a una pierna | isquios | gluteos | mancuerna | compuesto | peso_reps | lumbar, tobillo |
| `sumo_squat_db` | Sentadilla sumo con mancuerna | aductores | cuadriceps, gluteos | mancuerna | compuesto | peso_reps | rodilla, cadera |
| `reverse_lunge` | Zancada hacia atrás | cuadriceps | gluteos | mancuerna | compuesto | peso_reps | rodilla |
| `lateral_lunge` | Zancada lateral | aductores | cuadriceps, gluteos | mancuerna | compuesto | peso_reps | rodilla, cadera |
| `curtsy_lunge` | Zancada cruzada | gluteos | cuadriceps, aductores | mancuerna | compuesto | peso_reps | rodilla＋ |
| `box_squat` | Sentadilla al cajón | cuadriceps | gluteos | barra, rack | compuesto | peso_reps | rodilla, lumbar |
| `pause_squat` | Sentadilla con pausa | cuadriceps | gluteos | barra, rack | compuesto | peso_reps | rodilla＋, lumbar |
| `zercher_squat` | Sentadilla Zercher | cuadriceps | gluteos, abdomen | barra, rack | compuesto | peso_reps | rodilla, lumbar |
| `bodyweight_squat` | Sentadilla sin peso | cuadriceps | gluteos | peso corporal | compuesto | reps | rodilla |
| `jump_squat` | Sentadilla con salto | cuadriceps | gluteos, pantorrillas | peso corporal | compuesto | reps | rodilla＋, tobillo |
| `pistol_squat` | Sentadilla pistol | cuadriceps | gluteos | peso corporal | compuesto | reps | rodilla＋ |
| `wall_sit` | Sentadilla en pared (isométrica) | cuadriceps | gluteos | peso corporal | aislado | tiempo | rodilla |
| `sissy_squat` | Sentadilla sissy | cuadriceps | — | peso corporal | aislado | reps | rodilla＋ |
| `calf_raise_leg_press` | Gemelos en prensa | pantorrillas | — | máquina | aislado | peso_reps | tobillo |
| `calf_raise_machine` | Gemelos de pie en máquina | pantorrillas | — | máquina | aislado | peso_reps | tobillo |
| `calf_raise_smith` | Gemelos en Smith | pantorrillas | — | máquina | aislado | peso_reps | tobillo |
| `calf_raise_single_db` | Gemelo a una pierna con mancuerna | pantorrillas | — | mancuerna | aislado | peso_reps | tobillo |
| `tibialis_raise` | Elevación de tibial | pantorrillas | — | peso corporal | aislado | reps | tobillo |

### Pecho

| id | Nombre | Principal | Secundarios | Equipo | Tipo | Registro | Zonas de lesión (＋ = carga alta) |
|---|---|---|---|---|---|---|---|
| `chest_press_machine` | Press de pecho en máquina | pecho | triceps, hombros | máquina | compuesto | peso_reps | hombro |
| `incline_chest_press_machine` | Press inclinado en máquina | pecho | hombros, triceps | máquina | compuesto | peso_reps | hombro |
| `decline_chest_press_machine` | Press declinado en máquina | pecho | triceps | máquina | compuesto | peso_reps | hombro |
| `pec_deck` | Pec deck (contractor) | pecho | hombros | máquina | aislado | peso_reps | hombro＋ |
| `smith_bench_press` | Press de banca en Smith | pecho | triceps, hombros | máquina, banco | compuesto | peso_reps | hombro, muñeca |
| `smith_incline_press` | Press inclinado en Smith | pecho | hombros, triceps | máquina, banco | compuesto | peso_reps | hombro |
| `decline_bench_press` | Press declinado con barra | pecho | triceps | barra, banco | compuesto | peso_reps | hombro |
| `decline_press_db` | Press declinado con mancuernas | pecho | triceps | mancuerna, banco | compuesto | peso_reps | hombro |
| `chest_fly_db` | Aperturas con mancuernas | pecho | hombros | mancuerna, banco | aislado | peso_reps | hombro＋ |
| `incline_fly_db` | Aperturas inclinadas con mancuernas | pecho | hombros | mancuerna, banco | aislado | peso_reps | hombro＋ |
| `cable_crossover_low` | Cruce de poleas de abajo arriba | pecho | hombros | polea | aislado | peso_reps | hombro |
| `cable_crossover_high` | Cruce de poleas de arriba abajo | pecho | hombros | polea | aislado | peso_reps | hombro |
| `cable_press_single` | Press en polea a un brazo | pecho | triceps, abdomen | polea | compuesto | peso_reps | hombro |
| `squeeze_press_db` | Press squeeze con mancuernas | pecho | triceps | mancuerna, banco | compuesto | peso_reps | — |
| `incline_push_up` | Flexiones inclinadas (manos elevadas) | pecho | triceps | peso corporal | compuesto | reps | muñeca |
| `decline_push_up` | Flexiones declinadas (pies elevados) | pecho | hombros, triceps | peso corporal | compuesto | reps | muñeca, hombro |
| `knee_push_up` | Flexiones de rodillas | pecho | triceps | peso corporal | compuesto | reps | muñeca |
| `diamond_push_up` | Flexiones diamante | triceps | pecho | peso corporal | compuesto | reps | muñeca＋, codo |
| `dips_chest` | Fondos inclinados (pecho) | pecho | triceps, hombros | paralelas | compuesto | reps | hombro＋ |
| `assisted_dip` | Fondos asistidos en máquina | pecho | triceps | máquina | compuesto | peso_reps | hombro |

### Espalda

| id | Nombre | Principal | Secundarios | Equipo | Tipo | Registro | Zonas de lesión (＋ = carga alta) |
|---|---|---|---|---|---|---|---|
| `assisted_pull_up` | Dominadas asistidas en máquina | dorsales | biceps | máquina | compuesto | peso_reps | hombro, codo |
| `lat_pulldown_close` | Jalón agarre cerrado (triángulo) | dorsales | biceps | polea | compuesto | peso_reps | hombro |
| `lat_pulldown_wide` | Jalón agarre ancho | dorsales | biceps, trapecio | polea | compuesto | peso_reps | hombro |
| `lat_pulldown_underhand` | Jalón supino | dorsales | biceps | polea | compuesto | peso_reps | codo |
| `lat_pulldown_single` | Jalón a un brazo | dorsales | biceps | polea | compuesto | peso_reps | hombro |
| `straight_arm_pulldown` | Pullover en polea (brazos rectos) | dorsales | triceps | polea | aislado | peso_reps | hombro |
| `machine_row` | Remo en máquina (pecho apoyado) | dorsales | trapecio, biceps | máquina | compuesto | peso_reps | — (sin lumbar) |
| `hammer_row_high` | Remo alto en máquina | trapecio | dorsales, hombros | máquina | compuesto | peso_reps | hombro |
| `t_bar_row` | Remo en barra T | dorsales | trapecio, biceps, lumbar | barra | compuesto | peso_reps | lumbar＋ |
| `chest_supported_row_db` | Remo con mancuernas en banco inclinado | dorsales | trapecio, biceps | mancuerna, banco | compuesto | peso_reps | — |
| `pendlay_row` | Remo Pendlay | dorsales | trapecio, lumbar | barra | compuesto | peso_reps | lumbar＋ |
| `seal_row` | Remo foca | dorsales | trapecio, biceps | barra, banco | compuesto | peso_reps | — |
| `cable_row_single` | Remo en polea a un brazo | dorsales | biceps | polea | compuesto | peso_reps | — |
| `cable_row_wide` | Remo en polea agarre ancho | trapecio | dorsales, hombros | polea | compuesto | peso_reps | — |
| `pull_over_machine` | Pullover en máquina | dorsales | pecho | máquina | aislado | peso_reps | hombro＋ |
| `rack_pull` | Peso muerto desde rack | lumbar | trapecio, gluteos, dorsales | barra, rack | compuesto | peso_reps | lumbar |
| `shrug_db` | Encogimientos con mancuernas | trapecio | — | mancuerna | aislado | peso_reps | cuello |
| `shrug_machine` | Encogimientos en máquina/Smith | trapecio | — | máquina | aislado | peso_reps | cuello |
| `superman` | Superman | lumbar | gluteos | peso corporal | aislado | reps | lumbar |
| `bird_dog` | Bird dog | lumbar | abdomen, gluteos | peso corporal | aislado | reps | — (rehab lumbar) |
| `dead_hang` | Colgarse en barra | dorsales | — | barra fija | aislado | tiempo | hombro |
| `scapular_pull_up` | Retracción escapular en barra | trapecio | dorsales | barra fija | aislado | reps | hombro |

### Hombros

| id | Nombre | Principal | Secundarios | Equipo | Tipo | Registro | Zonas de lesión (＋ = carga alta) |
|---|---|---|---|---|---|---|---|
| `shoulder_press_machine` | Press de hombro en máquina | hombros | triceps | máquina | compuesto | peso_reps | hombro＋ |
| `smith_shoulder_press` | Press de hombro en Smith | hombros | triceps | máquina, banco | compuesto | peso_reps | hombro＋ |
| `seated_db_press` | Press de hombros sentado con mancuernas | hombros | triceps | mancuerna, banco | compuesto | peso_reps | hombro＋ |
| `push_press` | Push press | hombros | triceps, cuadriceps | barra, rack | compuesto | peso_reps | hombro＋, lumbar |
| `landmine_press` | Press landmine | hombros | pecho, triceps | barra | compuesto | peso_reps | hombro (amigable) |
| `lateral_raise_cable` | Elevación lateral en polea | hombros | — | polea | aislado | peso_reps | hombro |
| `lateral_raise_machine` | Elevación lateral en máquina | hombros | — | máquina | aislado | peso_reps | hombro |
| `rear_delt_machine` | Deltoide posterior en pec deck invertido | hombros | trapecio | máquina | aislado | peso_reps | — |
| `rear_delt_cable` | Pájaros en polea cruzada | hombros | trapecio | polea | aislado | peso_reps | — |
| `front_raise_cable` | Elevación frontal en polea | hombros | — | polea | aislado | peso_reps | hombro |
| `front_raise_plate` | Elevación frontal con disco | hombros | — | barra | aislado | peso_reps | hombro |
| `upright_row_cable` | Remo al mentón en polea | hombros | trapecio | polea | compuesto | peso_reps | hombro＋ |
| `cuban_press` | Press cubano | hombros | trapecio | mancuerna | aislado | peso_reps | hombro＋ |
| `external_rotation_cable` | Rotación externa en polea | hombros | — | polea | aislado | peso_reps | — (rehab hombro) |
| `band_pull_apart` | Separación de banda | hombros | trapecio | peso corporal | aislado | reps | — (rehab hombro) |
| `pike_push_up` | Flexiones pike | hombros | triceps | peso corporal | compuesto | reps | hombro＋, muñeca |
| `handstand_push_up` | Flexiones en pino | hombros | triceps | peso corporal | compuesto | reps | hombro＋, muñeca＋ |

### Brazos

| id | Nombre | Principal | Secundarios | Equipo | Tipo | Registro | Zonas de lesión (＋ = carga alta) |
|---|---|---|---|---|---|---|---|
| `biceps_curl_db` | Curl de bíceps con mancuernas | biceps | — | mancuerna | aislado | peso_reps | codo |
| `incline_curl_db` | Curl inclinado con mancuernas | biceps | — | mancuerna, banco | aislado | peso_reps | hombro, codo |
| `concentration_curl` | Curl concentrado | biceps | — | mancuerna | aislado | peso_reps | codo |
| `ez_bar_curl` | Curl con barra Z | biceps | — | barra | aislado | peso_reps | muñeca (amigable) |
| `cable_curl` | Curl en polea | biceps | — | polea | aislado | peso_reps | codo |
| `bayesian_curl` | Curl bayesiano en polea | biceps | — | polea | aislado | peso_reps | hombro |
| `machine_curl` | Curl en máquina | biceps | — | máquina | aislado | peso_reps | codo |
| `spider_curl` | Curl araña | biceps | — | mancuerna, banco | aislado | peso_reps | codo |
| `reverse_curl` | Curl invertido | biceps | — | barra | aislado | peso_reps | muñeca, codo |
| `cable_hammer_curl` | Curl martillo con cuerda | biceps | — | polea | aislado | peso_reps | codo |
| `zottman_curl` | Curl Zottman | biceps | — | mancuerna | aislado | peso_reps | muñeca |
| `wrist_curl` | Curl de muñeca | biceps | — | mancuerna | aislado | peso_reps | muñeca＋ |
| `triceps_pushdown_rope` | Extensión de tríceps con cuerda | triceps | — | polea | aislado | peso_reps | codo |
| `triceps_pushdown_single` | Extensión de tríceps a un brazo en polea | triceps | — | polea | aislado | peso_reps | codo |
| `overhead_cable_extension` | Extensión de tríceps sobre la cabeza en polea | triceps | — | polea | aislado | peso_reps | codo＋, hombro |
| `triceps_extension_machine` | Extensión de tríceps en máquina | triceps | — | máquina | aislado | peso_reps | codo |
| `dip_machine` | Fondos en máquina (tríceps) | triceps | pecho | máquina | compuesto | peso_reps | hombro |
| `jm_press` | Press JM | triceps | pecho | barra, banco | compuesto | peso_reps | codo＋ |
| `skull_crusher_db` | Press francés con mancuernas | triceps | — | mancuerna, banco | aislado | peso_reps | codo＋ |

### Core

| id | Nombre | Principal | Secundarios | Equipo | Tipo | Registro | Zonas de lesión (＋ = carga alta) |
|---|---|---|---|---|---|---|---|
| `side_plank` | Plancha lateral | abdomen | gluteos | peso corporal | aislado | tiempo | hombro |
| `dead_bug` | Dead bug | abdomen | — | peso corporal | aislado | reps | — (rehab lumbar) |
| `hollow_hold` | Hollow hold | abdomen | — | peso corporal | aislado | tiempo | lumbar |
| `russian_twist` | Giro ruso | abdomen | — | peso corporal | aislado | reps | lumbar＋ |
| `bicycle_crunch` | Crunch bicicleta | abdomen | — | peso corporal | aislado | reps | cuello |
| `reverse_crunch` | Crunch inverso | abdomen | — | peso corporal | aislado | reps | lumbar |
| `leg_raise_lying` | Elevación de piernas tumbado | abdomen | — | peso corporal | aislado | reps | lumbar＋ |
| `knee_raise_captain` | Elevación de rodillas en silla romana | abdomen | — | paralelas | aislado | reps | hombro |
| `ab_crunch_machine` | Crunch en máquina | abdomen | — | máquina | aislado | peso_reps | lumbar |
| `pallof_press` | Press Pallof | abdomen | — | polea | aislado | peso_reps | — (anti-rotación) |
| `cable_woodchop` | Leñador en polea | abdomen | hombros | polea | aislado | peso_reps | lumbar |
| `mountain_climber` | Escaladores | abdomen | hombros, cuadriceps | peso corporal | compuesto | tiempo | muñeca |
| `v_up` | V-ups | abdomen | — | peso corporal | aislado | reps | lumbar＋ |
| `suitcase_carry` | Paseo de maleta | abdomen | trapecio | mancuerna | compuesto | tiempo | lumbar |

### Cuerpo completo

| id | Nombre | Principal | Secundarios | Equipo | Tipo | Registro | Zonas de lesión (＋ = carga alta) |
|---|---|---|---|---|---|---|---|
| `burpee` | Burpees | cuadriceps | pecho, abdomen | peso corporal | compuesto | reps | rodilla, muñeca, hombro |
| `thruster_db` | Thruster con mancuernas | cuadriceps | hombros, gluteos | mancuerna | compuesto | peso_reps | rodilla, hombro |
| `clean_and_press_kb` | Cargada y press con kettlebell | hombros | gluteos, cuadriceps | kettlebell | compuesto | peso_reps | hombro, lumbar |
| `goblet_lunge_kb` | Zancada goblet con kettlebell | cuadriceps | gluteos | kettlebell | compuesto | peso_reps | rodilla |
| `turkish_get_up` | Levantamiento turco | hombros | abdomen, gluteos | kettlebell | compuesto | reps | hombro＋ |
| `sled_push` | Empuje de trineo | cuadriceps | gluteos, pantorrillas | máquina | compuesto | tiempo | rodilla |

### Cardio

| id | Nombre | Principal | Secundarios | Equipo | Tipo | Registro | Zonas de lesión (＋ = carga alta) |
|---|---|---|---|---|---|---|---|
| `treadmill_walk` | Caminadora / cinta | cuadriceps | pantorrillas, gluteos | máquina | compuesto | tiempo | rodilla, tobillo |
| `treadmill_run` | Correr en cinta | cuadriceps | pantorrillas, gluteos | máquina | compuesto | tiempo | rodilla＋, tobillo＋ |
| `stationary_bike` | Bicicleta estática | cuadriceps | gluteos | máquina | compuesto | tiempo | — (amigable rodilla) |
| `elliptical` | Elíptica | cuadriceps | gluteos | máquina | compuesto | tiempo | — (bajo impacto) |
| `rowing_machine` | Remo ergómetro | dorsales | cuadriceps, gluteos | máquina | compuesto | tiempo | lumbar |
| `stair_climber` | Escaladora | gluteos | cuadriceps, pantorrillas | máquina | compuesto | tiempo | rodilla |
| `jump_rope` | Saltar la cuerda | pantorrillas | cuadriceps | peso corporal | compuesto | tiempo | tobillo＋, rodilla |
| `jumping_jacks` | Jumping jacks | pantorrillas | hombros | peso corporal | compuesto | tiempo | tobillo |
| `assault_bike` | Bicicleta de aire | cuadriceps | hombros | máquina | compuesto | tiempo | — |

## 5. Esfuerzo y riesgos

| Tema | Riesgo | Mitigación / esfuerzo |
|---|---|---|
| Migración de datos | **Bajo.** Solo datos (seedVersion 3→4) sin esquema nuevo. El upsert respeta favoritos y personalizados. | Prueba: BD v3 con favoritos, ejercicio personalizado e historial → arrancar con seed 4 → nada se pierde y hay 211 ejercicios. |
| Choque de slug | Un ejercicio **personalizado** con el mismo `slug` que uno nuevo rompe `UNIQUE(slug)` y aborta la transacción del seed. | Antes del upsert: si existe un personalizado con ese slug, renombrar el slug del personalizado (`…-mio`) o saltar el seed de ese id. **Es imprescindible.** |
| Ilustraciones | 151 × 4 fotogramas SVG = **604 SVG**. Es el mayor costo. | Fase A: ficha sin fotogramas (`frames: []`) y la vista muestra el muñeco con los músculos (ya existe). Fase B: fotogramas por lotes, empezando por las máquinas. Se reutilizan poses (p. ej. todos los curls de polea). |
| Fichas (texto) | 151 fichas ES (descripción, pasos, errores, respiración). | Se generan en lotes de 25 y se revisan; la ficha es opcional (`content` nullable), pero el detalle debe tolerar que falte. |
| Inglés | `nameEn` obligatorio; la ficha EN no existe hoy. | Solo el nombre EN. |
| Equipo | El filtro solo mira `equipment.first`; "máquina + banco" sale solo en máquina. | Filtrar por `contains` (cambio de 1 línea + test). Opcional: nuevos equipos `smith`, `banda`, `cardio` (requieren arb y labels). |
| Músculos | Faltan antebrazo y oblicuos como músculos de datos (el muñeco los tiene). | Mantener los 13 (oblicuos → abdomen, antebrazo → bíceps). Añadir más implicaría cambios en labels, arb, mapas de recuperación y series por músculo: **no recomendado ahora**. |
| Cardio | `logType: tiempo`: no suma volumen ni 1RM; la recuperación muscular podría contar cardio como carga. | Excluir `tiempo` del 1RM (ya ocurre) y dar a cardio un `pct` bajo para que no ensucie la recuperación. Opcional: distancia/calorías (requiere columna nueva, otra fase). |
| 1RM / PR | Sin riesgo para `peso_reps`. En máquinas el peso no es comparable entre gimnasios. | Aceptado; el PR es por ejercicio. |
| Planes / rutinas | Las plantillas y planes referencian ids existentes; no se tocan. Los 211 aparecen en el selector. | Opcional: actualizar plantillas para usar máquinas. Sustitución por lesión: mejores alternativas con las entradas "rehab/amigable". |
| Lesiones | Sin entrada en `exerciseZoneLoad`, cae al músculo principal. | Añadir las 151 entradas de la tabla (columna de zonas). |
| Biblioteca / rendimiento | Pasar de 60 a 211 elementos en la lista; el picker carga todos los músculos. | La lista ya es perezosa; medir en un gama media. |
| Goldens / tests | Las capturas de Biblioteca y Hoy cambian (conteos, orden). | Regenerar goldens; test del seed (conteo, ids únicos, músculos válidos, slugs únicos). |

**Estimación:** datos + loader con protección de slug + filtro + lesiones + tests ≈ 1–2 sesiones. Fichas de texto ≈ 2 sesiones. Ilustraciones (604 SVG) ≈ varias sesiones o en una fase aparte.

**Recomendación:** hacer la Fase 7A con los 151 datos, músculos, lesiones, nombres ES/EN, fichas cortas y sin fotogramas (muñeco como demo). En la 7B, añadir fotogramas a las 48 máquinas primero.
