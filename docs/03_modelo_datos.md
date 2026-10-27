# 03 · Modelo de datos (Drift / SQLite) — final

Consolida `data_model_draft.md`. Decisión: **Drift** (se descarta Isar, ver ADR-003).
Convenciones: tablas en plural snake_case; `id TEXT` UUID v4 (permite fusionar copias sin colisiones); fechas `INTEGER` epoch ms UTC (Drift `DateTimeColumn` con `storeDateTimeValuesAsText=false`); pesos siempre en **kg** `REAL`; borrado suave `deleted_at` donde hay DESHACER; `created_at`/`updated_at` en todas las tablas de usuario. Listas pequeñas como JSON `TEXT` con `TypeConverter`.

## 1. Tablas
### user_profile (1 fila)

| col | tipo | nota |
|---|---|---|
| id | TEXT PK | 'me' |
| name | TEXT NULL | |
| goal | TEXT | fuerza·musculo·constancia·grasa |
| level | TEXT | principiante·intermedio·avanzado |
| days_per_week | INT | 1–7, def 3 |
| units | TEXT | kg·lb, def kg |
| bodyweight_kg | REAL NULL | |
| onboarding_done | BOOL | |

### settings (1 fila)
default_sets INT=3 · default_reps INT=10 · default_rest_sec INT=90 · bar_kg REAL=20 · plates_json TEXT (`[{kg:25,count:2},…]`) · theme TEXT=dark · locale TEXT NULL · streak_freezes_month INT=1 · show_rir BOOL=1 · suggest_progression BOOL=1.

### exercises

| col | tipo | nota |
|---|---|---|
| id | TEXT PK | seed: slug estable (`squat_back`); custom: UUID |
| name_es, name_en | TEXT | |
| slug | TEXT UNIQUE | búsqueda normalizada (sin acentos) |
| type | TEXT | compuesto·aislado |
| log_type | TEXT | peso_reps·reps·tiempo |
| equipment_json | TEXT | lista enum |
| difficulty | INT | 1–5 |
| is_custom, is_favorite | BOOL | |
| content_version | INT | para actualizar seed sin pisar custom |
| deleted_at | INT NULL | |

Índices: `slug`, `is_favorite`.

### exercise_content (1:1 con exercises, solo seed o custom con contenido)
exercise_id TEXT PK FK · description_es/en · purpose_es/en · steps_json (lista de cues por idioma) · benefits_json · mistakes_json (`[{title, frame, highlight:[parte], callout}]`) · demo_frames_json (`[{asset, caption}]`) · video_url NULL.

### exercise_muscles (N:M)
exercise_id FK · muscle TEXT (pecho·hombros·biceps·triceps·abdomen·dorsales·trapecio·lumbar·gluteos·cuadriceps·isquios·aductores·pantorrillas) · role TEXT primary·secondary · pct INT. PK(exercise_id, muscle). Índice `muscle`.

### routines
id PK · name · color TEXT NULL · notes NULL · source_template_id NULL · created_at · updated_at · deleted_at NULL.

### routine_exercises
id PK · routine_id FK→routines (CASCADE) · exercise_id FK→exercises · position INT · sets INT=3 · reps INT=10 · rep_min/rep_max INT NULL · weight_kg REAL NULL (NULL = usar último) · rest_sec INT=90 · superset_group INT NULL · notes NULL · **auto_progress BOOL=1** (Fase 3). Índice `(routine_id, position)`.

### week_plan_days
weekday INT PK (1=lunes…7) · routine_id FK NULL · is_rest BOOL. (Un único planificador semanal; los planes escriben aquí.)

### templates (seed, solo lectura)
id PK · name_es/en · days_per_week · goal · payload_json (rutinas y ejercicios). Usar = copiar a `routines`.

### plans · plan_weeks · plan_sessions · plan_enrollments
- plans: id · name · weeks INT · days_per_week · progression_json (`{type:lineal|doble|porcentaje, increment_kg:2.5, condition:'all_reps', deload_pct:-10}`) · is_seed.
- plan_weeks: id · plan_id FK · idx INT · load_pct REAL · is_deload BOOL.
- plan_sessions: id · plan_week_id FK · weekday · routine_id FK.
- plan_enrollments: id · plan_id FK · start_date · current_week INT · active BOOL. Índice parcial único `active=1`.

### sessions
id PK · routine_id NULL FK · plan_session_id NULL FK · started_at · ended_at NULL (NULL = en curso) · notes NULL · volume_kg REAL (cacheado al terminar) · gym_mode BOOL. Índice `started_at`.

### set_logs
id PK · session_id FK (CASCADE) · exercise_id FK · set_index INT · kg REAL · reps INT · seconds INT NULL · rpe REAL NULL · **set_type TEXT=normal** (normal·warmup·failure·drop; sustituye a `is_warmup`) · **rir INT NULL** (0–3, 3 = 3+; opcional) · is_pr BOOL · **swapped_from_exercise_id TEXT NULL** (Fase 3) · e1rm REAL (Epley cacheado) · rest_taken_sec INT NULL · superset_group NULL · done_at INT.
Índices: `(exercise_id, done_at)` (anterior/PR/gráficas), `session_id`.

### personal_records (derivable; cache para rendimiento)
id PK · exercise_id FK · kind TEXT (e1rm·max_kg·reps_at_kg) · value REAL · kg REAL NULL (para reps_at_kg) · set_log_id FK · achieved_at. Único `(exercise_id, kind, kg)`. Se actualiza en la misma transacción que el `SetLog` (feedback al instante) y se puede reconstruir desde set_logs (excluye `set_type=warmup`).
Sugerencia de la serie siguiente: **calculada** (no se guarda) desde la última sesión del ejercicio por `(exercise_id, done_at)`.

### body_weights · measurements · progress_photos
- body_weights: id · date (INT día) UNIQUE · kg.
- measurements: id · date · part TEXT · cm REAL. Índice `(part, date)`.
- progress_photos: id · date · file_path (almacenamiento privado) · pose TEXT NULL.

### achievements
id TEXT PK (catálogo en código) · unlocked_at INT NULL · seen BOOL. Racha: **derivada** de sessions + week_plan_days; `streak_freezes` (month TEXT, used INT).

### Etapa 4
- gym_mode_settings (1 fila): keep_screen_on=1 · haptics=1 · sound=0 · auto_lock=1 · hand TEXT=right.
- share_prefs (1 fila): template TEXT=poster · format TEXT=post4x5 · show_weight=1 · background TEXT=volt · pr_badge=1.
- sleep_logs: id · date UNIQUE · hours REAL · quality INT 1–4 · bed_time INT NULL · wake_time INT NULL.
- energy_checkins: id · date UNIQUE · level INT 1–5.
- notification_prefs (1 fila): preset TEXT (few·normal·all·custom)=normal · types_json · reminder_days_json · reminder_time TEXT '18:30' · quiet_start '22:30' · quiet_end '07:00'.
- widget_configs: widget_id INT PK (id de Android) · kind TEXT (streak2x2·today4x2·week4x4).
- **No persistidos (calculados):** RecoveryState por músculo, WeeklyLoad, racha, constancia.

## 2. Relaciones (resumen)
```
routines 1─N routine_exercises N─1 exercises 1─1 exercise_content
exercises 1─N exercise_muscles
week_plan_days N─1 routines          plans 1─N plan_weeks 1─N plan_sessions N─1 routines
sessions 1─N set_logs N─1 exercises  sessions N─1 routines / plan_sessions
personal_records N─1 exercises
```
FK con `PRAGMA foreign_keys = ON`. Borrar ejercicio usado en historial = borrado suave (nunca CASCADE sobre set_logs).

## 3. Seed de la biblioteca
- Fuente: `assets/exercises/exercises.json` + `assets/exercises/illustrations/*.svg`, versionado (`seedVersion`).
- Campos por ejercicio: id/slug, nombres es/en, tipo, equipo, dificultad, log_type, **descripción** (qué es), **para qué sirve**, **pasos** (3–6 cues), **demostración** (3–4 fotogramas SVG con pie), **errores comunes** (2–4, con parte resaltada en rojo y etiqueta corta), **beneficios** (2–4), **músculos** (principal/secundario + %).
- Fase 1: ~40 ejercicios con datos básicos (nombre, músculos, equipo) + 3 fichas completas (sentadilla trasera, press de banca, peso muerto) ya diseñadas en F05-05…17. Fases siguientes: fichas completas por lotes de 10, priorizando los ejercicios de las plantillas.
- Carga: en el primer arranque y cuando `seedVersion` sube; `INSERT … ON CONFLICT(id) DO UPDATE` solo en filas `is_custom=0` (no toca favoritos ni personalizados).
- Plantillas y planes seed en el mismo mecanismo.

## 4. Migraciones
- `schemaVersion` entero en `AppDatabase`; `MigrationStrategy.onUpgrade` con pasos `from1To2…` generados con `drift_dev make-migrations` (step-by-step).
- Esquemas exportados a `drift_schemas/` en cada versión y test automático de migración de cada versión a la actual.
- Regla: nunca borrar columnas en el mismo release que dejan de usarse; añadir columnas con default.
- Antes de migrar, copia automática del archivo `.sqlite` (se conserva la última).

## 5. Backup / export
- **Exportar copia:** `sqwat_backup_YYYYMMDD.sqwat` = zip con `data.json` (`{format:1, schemaVersion, exportedAt, tables:{…}}`) y fotos opcionales. Se comparte por la hoja del sistema (Drive, correo, archivos).
- **Importar:** validar formato y versión → BD temporal → migrar si es antigua → reemplazo en transacción (F10-05). Si falla, la BD actual queda intacta.
- **CSV (Fase 2):** sesiones y series (`fecha, rutina, ejercicio, serie, tipo, kg, reps, rir, rpe`) para hojas de cálculo.
- **Importar Strong/Hevy (Fase 3):** CSV → tabla `import_jobs` (id · source TEXT strong·hevy · file_name · created_at · status · mapping_json) → sesiones y series marcadas con el `import_job_id`, deshacer por lote; ejercicios no reconocidos se mapean a mano o se crean como personalizados.
- Recordatorio opcional de copia mensual (notificación tipo resumen).
