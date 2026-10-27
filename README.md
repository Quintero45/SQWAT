# SQWAT

App de gym y fitness (Flutter, Android, 100 % offline). *Baja hondo, sube fuerte.*

## Comandos
```powershell
flutter pub get
dart run build_runner build --force-jit   # regenera el código de Drift (*.g.dart)
flutter analyze
flutter test                              # incluye goldens (generados en Windows)
flutter test --update-goldens --tags golden   # tras un cambio visual intencional
flutter build apk --debug
```

## Estructura
- `lib/app/` — app, router (go_router) y tema (tokens → ThemeExtension).
- `lib/core/` — BD (Drift: tablas, DAOs, seed), widgets del sistema de diseño (`Sq*`), utilidades.
- `lib/features/<feature>/` — `data/` (repositorios), `application/` (estado), `presentation/` (pantallas).
- `l10n/app_es.arb` — todos los textos.
- `assets/seed/seed_v1.json` — biblioteca de 40 ejercicios + 3 plantillas.
- `docs/` — producto, arquitectura, modelo de datos, diseño, plan de fases y `aprendizaje_fase1.md`.
