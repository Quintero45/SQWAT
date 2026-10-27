# 02 · Arquitectura técnica

**Stack:** Flutter 3.38 (Dart 3.x) · Android primero (minSdk 24, target último) · Riverpod 3 (+ riverpod_generator) · go_router · Drift (SQLite) · freezed/json_serializable · flutter_localizations + intl (ARB).
Servicios nativos: flutter_local_notifications, home_widget, share_plus, wakelock_plus, path_provider, image_picker, permission_handler.
Las versiones exactas se fijan en `pubspec.lock` al crear el proyecto (última estable compatible con Flutter 3.38).

## 1. Estructura de carpetas (feature-first)
```
lib/
  main.dart                 // bootstrap: ProviderScope, inicializa BD y servicios
  app/
    app.dart                // MaterialApp.router, tema, l10n
    router.dart             // go_router: rutas, ShellRoute de la barra inferior, deep links
    theme/                  // tokens → ThemeData + ThemeExtension (SqwatColors, SqwatType, SqwatSpace)
  core/
    db/                     // AppDatabase (Drift), tablas, DAOs, migraciones, seed
    services/               // notifications, widgets, share_image, timers, backup, haptics, wakelock
    utils/                  // fórmulas (1RM, discos), fechas, unidades
    errors/                 // AppFailure, Result, logger local
    widgets/                // componentes del sistema de diseño (Sq*)
  features/
    onboarding/ today/ routines/ planner/ workout/ library/ progress/ body/
    achievements/ settings/ plans/ tools/ gym_mode/ share/ recovery/ notifications/
      data/                 // repositorio concreto (usa DAOs), mappers
      domain/               // modelos freezed, casos de uso puros (sin Flutter)
      presentation/         // pantallas, widgets propios, providers/notifiers
l10n/ app_es.arb  app_en.arb
assets/ fonts/ exercises/ (seed JSON + ilustraciones SVG) 
test/ integration_test/
```
**Por qué:** feature-first escala mejor que capas globales (todo lo de una funcionalidad junto, borrar una feature = borrar una carpeta) y es el patrón más común en equipos Flutter. Separar `domain` puro permite tests unitarios rápidos sin Flutter.

## 2. Decisiones clave (con el porqué)

| Decisión | Alternativas | Por qué |
|---|---|---|
| **Riverpod** para estado e inyección | Bloc, Provider, GetX | Sin BuildContext para leer dependencias, testeable (overrides), seguro en compilación con generator; muy demandado en ofertas Flutter junto a Bloc. Aprender Riverpod enseña también DI y streams. |
| **go_router** | Navigator 2 a mano, auto_route | Paquete oficial del equipo Flutter; rutas declarativas, deep links (widgets/notificaciones abren rutas), ShellRoute para la barra inferior. |
| **Drift** (SQLite) | Isar, Hive, sqflite crudo | Datos relacionales (rutina→ejercicios→series), consultas de agregados (volumen, PR) en SQL, streams reactivos, migraciones tipadas y testeables en memoria. SQL es habilidad transferible a cualquier trabajo. Isar tiene mantenimiento incierto. |
| **Repositorios** entre UI y BD | Llamar DAOs desde la UI | Aísla la BD; permite añadir sync en la nube más tarde sin tocar pantallas; facilita fakes en tests. |
| **freezed** para modelos | clases a mano | Inmutabilidad, `copyWith`, igualdad y uniones (estados) sin código repetitivo. |
| **Local-only, sin cuenta** | Firebase | Requisito de producto (privacidad, offline, cero coste); el repositorio deja la puerta abierta. |
| **Ilustraciones SVG locales** para demos | Vídeo | Offline, peso pequeño, coherente con la marca. Vídeo opcional en el futuro. |
| **Render de imagen con widget fuera de pantalla** (RepaintBoundary → PNG) | Librería de imágenes, servidor | Reusa los mismos widgets/tema que la app; sin red. |

## 3. Capas y flujo de datos
`Widget → Notifier (Riverpod) → UseCase (opcional, si hay lógica) → Repository → DAO (Drift) → SQLite`.
Lecturas como `Stream` (Drift `watch()`) expuestas con `StreamProvider`, así la UI se actualiza sola al registrar una serie. Escrituras como métodos del Notifier que devuelven `Result<T, AppFailure>`.

## 4. Servicios

| Servicio | Responsabilidad | Detalles |
|---|---|---|
| `NotificationService` | Programar y cancelar notificaciones locales, canales, acciones | Canales: `reminders`, `rest_timer` (alta prioridad), `streak`, `pr`, `weekly`. Respeta `NotificationPrefs` y horas de silencio. Acciones con payload → go_router. |
| `RestTimerService` | Descanso que sobrevive al fondo | Guarda `endsAt` (no cuenta segundos); al volver recalcula. Programa notificación al `endsAt`; si no hay permiso de alarmas exactas usa notificación con cronómetro. |
| `WidgetService` | Datos de widgets Android | home_widget: escribe JSON (racha, rutina de hoy, semana) y pide actualizar al terminar sesión, al cambiar plan y a medianoche (WorkManager). Layouts nativos en XML/Glance. |
| `ShareImageService` | Generar PNG 1080×1350/1920 | Widget de plantilla en `RepaintBoundary` fuera de pantalla, `toImage(pixelRatio)`, guarda en caché temporal, share_plus. |
| `BackupService` | Exportar/importar `.sqwat` | JSON versionado (schemaVersion) comprimido + fotos opcionales en zip. Importación en transacción. |
| `WakelockService`, `HapticsService` | Modo gimnasio | Encapsulan paquetes para poder simularlos en tests. |

## 5. Manejo de errores
- `AppFailure` (sealed): `DbFailure`, `StorageFull`, `PermissionDenied`, `InvalidBackup`, `Unexpected`.
- Repositorios capturan excepciones y devuelven `Result`; la UI decide: snackbar (recuperable) o F10-01 (no recuperable).
- `FlutterError.onError` y `PlatformDispatcher.onError` → logger local en archivo rotativo (sin enviar datos); exportable desde Ajustes para soporte.
- Escrituras críticas (sesión en curso) en transacción y de forma incremental por serie.

## 6. Internacionalización
- ARB `es` (base) y `en`. Todas las cadenas en ARB desde el día 1 (lint que prohíbe strings literales en `presentation/`).
- Números, fechas y unidades con `intl` según locale; kg/lb es ajuste de usuario, no del locale. Persistencia siempre en kg.
- Nombres de ejercicios seed con campo por idioma.

## 7. Accesibilidad
- Objetivos táctiles ≥ 48 dp (≥ 72 dp en modo gimnasio). Contraste: Volt sobre Ink y Bone sobre Ink cumplen AA; texto Ink sobre Volt para botones.
- `Semantics` en steppers ("Peso, 125 kilos, aumentar"), anillos y gráficas (resumen textual).
- Soportar escala de texto hasta 1,3 sin cortes (los titulares Barlow pueden escalar menos con `TextScaler.clamp`).
- No depender solo del color: PR lleva insignia; estados de recuperación llevan leyenda.
- Respetar "reducir animaciones" del sistema.

## 8. Rendimiento
- Objetivo: arranque en frío < 2 s en gama media; 60 fps en logger y listas.
- Listas con `ListView.builder`; gráficas con datos agregados en SQL (no en Dart).
- Índices en columnas de consulta frecuente (ver 03). Consultas pesadas (estadísticas) en isolate de Drift (`NativeDatabase.createInBackground`).
- Ilustraciones SVG precacheadas; fuentes empaquetadas (sin descargas).

## 9. Estrategia de testing

| Tipo | Qué | Herramienta |
|---|---|---|
| Unit | fórmulas (Epley, discos, calentamiento), racha, PR, progresión de planes, recuperación, presets de notificación | `test` |
| BD | DAOs y migraciones con BD en memoria; test de migración por cada versión de esquema | drift `NativeDatabase.memory()`, `drift_dev schema` |
| Widget | pantallas clave con providers sobrescritos (logger, constructor, selector) | `flutter_test` |
| Golden | componentes del sistema de diseño y artes de compartir (1080×1350) | `matchesGoldenFile` (alchemist opcional) |
| Integración | flujos: onboarding→Hoy; crear rutina en 5 toques; entreno completo con PR; backup/restore | `integration_test` en emulador |

Meta: lógica de dominio ≥ 80 % cobertura; cada bug corregido añade un test.

## 10. CI (idea)
GitHub Actions en cada PR: `flutter analyze` (very_good_analysis o lints estrictos) → `dart format --set-exit-if-changed` → `flutter test --coverage` (unit+widget+golden) → `build apk --release` como artefacto. Integración en emulador en `main` o nightly. Etiqueta `v*` → APK firmado adjunto a la release.
