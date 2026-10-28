# Aprendizaje · Fase 1 · Bloque A (tareas 1.1–1.8)

Cada sección: **qué hicimos**, **por qué** y **qué mirar en el código**.

## 1.1 Estructura profesional y lints estrictos
- **Feature-first:** `lib/features/<feature>/{data,application,presentation}`. Todo lo de una funcionalidad vive junto; borrar una feature = borrar una carpeta.
- **Lints estrictos** (`analysis_options.yaml`): `strict-casts/inference/raw-types` prohíben el `dynamic` escondido. El analizador es tu primer revisor: `flutter analyze` debe salir limpio siempre.
- `minSdk = 24` (Android 7.0) en `android/app/build.gradle.kts`.
- **Git:** un commit por tarea con mensaje claro (`git log --oneline`). El workflow de CI (`.github/workflows/ci.yml`) está listo para cuando conectes GitHub (tarea 1.2, aplazada).

## 1.3 Tema desde design tokens
- `sqwat_tokens.dart` = paleta, espaciado, radios, movimiento. `SqwatColors` y `SqwatType` son **ThemeExtension**: colores y textos propios dentro del `ThemeData`.
- En una pantalla: `context.sq.accent`, `context.sqType.displayL`. **Nunca** un `Color(0xFF...)` suelto en pantallas.
- Fuentes **empaquetadas** en `assets/fonts` (Barlow Condensed 900 itálica + Manrope 400–800): la app no necesita internet. Licencia OFL incluida.

## 1.4 Componentes base + goldens
- `SqButton`, `SqChip`, `SqStepper`, `SqNavBar`, `SqTopBar`, `SqSheet`/`showSqSheet`, `SqEmptyState` en `lib/core/widgets/`.
- Patrón **widget controlado**: el stepper no guarda el valor, lo recibe y avisa con `onChanged`.
- **Golden test** = foto de referencia del widget (`test/core/widgets/goldens/*.png`). Si cambias el diseño a propósito: `flutter test --update-goldens --tags golden`. `test/flutter_test_config.dart` carga las fuentes reales para que las fotos se parezcan a la app.

## 1.5 Navegación (go_router)
- `lib/app/router.dart`: `StatefulShellRoute.indexedStack` con 5 pestañas (Hoy, Entrenos, Progreso, Logros, Perfil). Cada pestaña conserva su estado.
- **Guarda** (`redirect`): si `onboardingDone == false` → `/bienvenida`. `refreshListenable` re-evalúa la guarda cuando cambia.

## 1.6 Base de datos (Drift / SQLite)
- Tablas en `lib/core/db/tables/`, DAOs en `daos/`, `AppDatabase` en `app_database.dart`.
- Drift **genera código** (`*.g.dart`): tras cambiar tablas ejecuta `dart run build_runner build --force-jit`.
- `onCreate` crea las filas únicas (perfil, ajustes, 7 días). `PRAGMA foreign_keys = ON` activa las claves foráneas.
- Transacciones: `insertRoutineWithItems` guarda todo o nada (hay un test que lo prueba).
- Tests con **BD en memoria** (`test/helpers/test_db.dart`). En Windows usa `winsqlite3.dll` del sistema.

## 1.7 Seed de datos
- `assets/seed/seed_v1.json`: 40 ejercicios, fichas completas de sentadilla, press de banca y peso muerto, 3 plantillas.
- **Idempotente + versionado**: `SeedLoader` compara `seedVersion` con `app_meta.seed_version`. Re-aplicar no duplica y **no pisa favoritos** ni ejercicios personalizados.

## 1.8 Riverpod (inyección de dependencias)
- `databaseProvider` se **sobrescribe** en `main.dart` con la BD real; en tests, con una en memoria o con repositorios falsos (`test/app/router_test.dart`).
- Flujo: `Widget → Provider/Notifier → Repository → DAO → SQLite`. Las lecturas son `Stream` → la UI se actualiza sola.
- Ojo Riverpod 3: un provider sin oyentes se **pausa**; en tests usa `container.listen(...)`.

## Desviaciones respecto al plan
- Paquete `com.miller.sqwat` (el plan decía `app.sqwat`).
- Tabla extra `app_meta` (clave/valor) para guardar la versión del seed.
- Sin `freezed`/`riverpod_generator` todavía: providers escritos a mano para que veas qué hace la magia. Se pueden añadir más adelante.
- `drift 2.31` (la 2.35 no es compatible con `drift_dev` en este Flutter); `sqlite3_flutter_libs 0.5.x` (la 0.6 "eol" ya no empaqueta SQLite).
- CI aún sin GitHub (1.2 aplazada). En CI los goldens se excluyen (los píxeles cambian entre Windows y Linux).

## Bloque B (tareas 1.9–1.14)

**Qué hay:** onboarding F01 guardado en una transacción (objetivo, nivel, días, nombre, unidades,
peso) que además fija series/reps/descanso por defecto; biblioteca con búsqueda sin tildes y
filtros; fichas de Sentadilla, Banca y Peso muerto (Resumen · Técnica y errores · Músculos);
constructor de rutinas en una sola pantalla con selector múltiple y arrastrar para reordenar;
lista y detalle de rutinas, plantillas en 1 toque, borrar con DESHACER (5 s) y confirmación si la
rutina está en la semana (F03-17); planificador semanal simple (F03-06).

**Aprenderás aquí:**
- *Borrador inmutable* (`RoutineDraft`, `OnboardingDraft`): la pantalla edita una copia en memoria y
  solo al guardar se escribe en la BD. Se testea sin widgets.
- *Tests de widgets con Drift*: el reloj de `testWidgets` es falso; `settle()` usa `runAsync` para que
  SQLite responda, y la BD de test usa `closeStreamsSynchronously`.
- *Splash de router*: mientras se lee el perfil la app espera en `/` (pantalla Ink). Antes montaba la
  barra inferior y la quitaba al ir a onboarding, lo que daba "Duplicate GlobalKey".
- *Migración v1 → v2* con `drift_dev schema dump/generate` y `SchemaVerifier`.

**Pendiente / desviaciones:** ilustraciones de demo y mapa muscular dibujado (ahora barras con %);
notificaciones F01-06 → tarea 1.20; botón "Empezar" del detalle de rutina → 1.16.

## Fidelidad, icono, movimiento y sonido

- Pantallas rehechas contra los PNG de Figma a 390×844: Hoy F02-01/02, logger F17-01 (F04-01),
  resumen F17-07, Progreso F06-01, Logros F08-01, Perfil F09-01. Capturas en `test/screens/goldens`
  (`SQWAT_SHOTS=1 flutter test test/screens --update-goldens`), ver `docs/fidelidad_fase1.md`.
- Icono adaptativo (fondo volt + símbolo ink + capa monocromo para Android 13 "iconos temáticos"),
  etiqueta "SQWAT", splash nativo Ink (Android 12+ incluido) e icono de notificación `ic_stat_sqwat`.
  Se regeneran con `dart run flutter_launcher_icons` y `dart run flutter_native_splash:create`.
- Movimiento: `SqStagger`, `SqEnter`, `SqCountUp`, confeti de PR. Todo respeta "reducir movimiento".
- Sonidos generados por script (`tool/`) + hápticos; se desactivan en Perfil (Sonidos / Vibración).

## Bloque C (1.15–1.21) y cierre de fase (1.22–1.26)

**Qué hay:** Hoy con EMPEZAR / CONTINUAR; logger con ✓ en 1 toque, anterior + sugerencia (+2,5 kg o
+1 rep), tipos de serie C/N/F/D tocando el número, RIR opcional, notas, cambiar ejercicio, borrar
serie con DESHACER; descanso basado en `endsAt` con notificación persistente (cronómetro nativo,
+15 s / SALTAR) en un servicio en primer plano; PR al marcar la serie (vibración, sonido, confeti) y
resumen. Progreso con récords, calendario del mes e historial. Errores globales (F10). Test de
integración del flujo entero. Firma release con `android/key.properties`.

**Aprenderás aquí:**
- *Temporizador por `endsAt`*: se guarda la hora de fin, no un contador; si Android mata la app, al
  volver se recalcula lo que queda. La notificación usa `chronometerCountDown`.
- *Permisos Android 13+* (`POST_NOTIFICATIONS`) y *servicio en primer plano* tipo `specialUse`
  (Android 14 exige declarar el tipo y el motivo en el manifiesto).
- *Desugaring* (`desugar_jdk_libs`): las notificaciones usan APIs de Java 8 de fechas en Android 7.
- *`sealed class Result`*: el `switch` obliga a tratar éxito y error.
- *Gotcha de tests*: con la app montada, `runAsync` + una transacción Drift puede colgarse; prepara
  los datos **antes** de `pumpWidget`.

**Firma release (1.26):** crea el keystore una vez (fuera del repo) con
`keytool -genkey -v -keystore %USERPROFILE%\sqwat-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias sqwat`
y un `android/key.properties` (ignorado por git) con `storeFile`, `storePassword`, `keyAlias`,
`keyPassword`. Sin ese archivo el release se firma con la clave debug (instalable, no publicable).
**Guarda una copia del .jks**: sin él no podrás actualizar la app firmada.

**Pendiente / desviaciones:** UI para crear superseries en el constructor (el logger ya las
muestra); exportar CSV / copia local → fase 2; la pantalla de error F10 no venía en el Figma
exportado (se diseñó con los tokens).
