<div align="center">
  <img src="assets/brand/sqwat_splash_1152.png" alt="Logo de SQWAT" width="220">

  <h1>SQWAT</h1>

  <p><strong>Baja hondo, sube fuerte</strong></p>

  <p>App de gimnasio y fitness para Android, 100 % offline y sin cuenta.<br>
  Registra tus series en segundos, bate tus récords y cuida tus lesiones.</p>

  <p>
    <img src="https://img.shields.io/badge/Flutter-3.38-02569B?logo=flutter&logoColor=white" alt="Flutter 3.38">
    <img src="https://img.shields.io/badge/Dart-%5E3.10-0175C2?logo=dart&logoColor=white" alt="Dart 3.10">
    <img src="https://img.shields.io/badge/Android-7.0%2B-3DDC84?logo=android&logoColor=white" alt="Android 7.0+">
    <img src="https://img.shields.io/badge/Estado-Riverpod%203-0553B1" alt="Riverpod 3">
    <img src="https://img.shields.io/badge/Navegaci%C3%B3n-go__router-7B61FF" alt="go_router">
    <img src="https://img.shields.io/badge/BD-Drift%20%2F%20SQLite-0F80CC?logo=sqlite&logoColor=white" alt="Drift / SQLite">
    <img src="https://img.shields.io/badge/Versi%C3%B3n-0.8.0%2B10-C6FF3D?labelColor=070B09" alt="Versión 0.8.0+10">
    <img src="https://img.shields.io/badge/Licencia-Propietaria-lightgrey" alt="Licencia propietaria">
  </p>
</div>

---

## Sobre SQWAT

SQWAT es el cuaderno de gimnasio que se usa con una mano y sin perder el ritmo. Funciona **sin internet y sin registro**: todos los datos se guardan en el teléfono y la copia de seguridad es un archivo que controlas tú.

La biblioteca incluye **364 ejercicios**, cada uno con su ficha técnica completa en español y su ilustración 3D en el estilo de la marca: un maniquí gris con el músculo trabajado resaltado en lima.

| | |
|---|---|
| **Plataforma** | Android 7.0 (API 24) o superior |
| **Versión** | 0.8.0 (build 10) |
| **applicationId** | `com.miller.sqwat` |
| **Idioma** | Español (textos en `l10n/app_es.arb`) |
| **Conexión** | No requiere internet; la versión release no pide el permiso `INTERNET` |

## Funcionalidades

- **Onboarding** personalizado: objetivo, nivel, días de entrenamiento y equipo.
- **Hoy**: el entrenamiento del día y el acceso rápido a empezar la sesión.
- **Registro de entrenos (logger)**: series con peso y repeticiones de la última vez precargados, tipos de serie (calentamiento, aproximación, fallo), RIR, superseries, notas y temporizador de descanso con cuenta atrás, también en la pantalla de bloqueo.
- **Modo gimnasio**: interfaz grande y legible para usar durante el entreno.
- **Rutinas, plantillas y planificador** semanal.
- **Planes de 8 semanas** con progresión.
- **Biblioteca de 364 ejercicios** con ficha completa: descripción, para qué sirve, pasos, beneficios, errores comunes, respiración, para quién es, ajustes, precauciones y variantes. Cada ejercicio tiene su ilustración animada por fundido entre cuadros.
- **Progreso y estadísticas**: récords personales al instante (peso máximo y 1RM estimado), gráficas por ejercicio, volumen semanal y mapa muscular.
- **Cuerpo y fotos** de progreso.
- **Logros y rachas**: la racha respeta los días de descanso y tiene un comodín al mes.
- **Perfil y lesiones**: marca los ejercicios que cargan una zona lesionada y propone alternativas.
- **Herramientas**: calculadora de 1RM, calculadora de discos, calentamiento y temporizador de descanso.
- **Recuperación y sueño**: registro de sueño, carga por músculo y semanas de descarga.
- **Compartir entrenos** en PNG (post 4:5 e historia 9:16) con más de 30 estilos, incluidos 24 PNG transparentes para pegar sobre tus fotos en Historias.
- **Widgets de Android**: racha, el entreno de hoy y la semana.
- **Notificaciones** locales: recordatorios, fin del descanso, racha y récords.
- **Copia de seguridad y restauración** en archivo `.sqwat`, e **importación de historial desde CSV** de Strong y Hevy.

## Ilustraciones de los ejercicios

<div align="center">
  <img src="docs/imagenes/ilustraciones_ejercicios.jpg" alt="Muestra de las ilustraciones 3D de ejercicios de SQWAT" width="900">
  <p><em>Muestra de las ilustraciones 3D: inicio y final de cada movimiento, con el músculo trabajado en lima.</em></p>
</div>

Las ilustraciones están en `assets/exercises/illus/` con el nombre `<id_del_ejercicio>_<n>.webp` (720×900). `_1` es el inicio del movimiento, `_2` el final y `_3` (opcional) un cuadro extra. Las posturas estáticas, como la plancha, tienen un solo cuadro.

### Regenerar el mapa de ilustraciones

Si reemplazas imágenes con el mismo nombre, no hay que tocar código. Si cambia la **cantidad** de cuadros de algún ejercicio, regenera el mapa:

```powershell
python tool\gen_illustrations.py
```

El script reescribe `lib/features/library/data/exercise_illustrations.g.dart` y falla (código de salida 1) si algún ejercicio del seed se queda sin imagen. Luego verifica:

```powershell
flutter analyze
flutter test test/features/library
```

El detalle está en [`docs/refresh_ilustraciones.md`](docs/refresh_ilustraciones.md).

## Arquitectura

Organización **feature-first**: cada funcionalidad tiene su carpeta con sus capas `data/`, `domain/` y `presentation/`.

```
Widget → Notifier (Riverpod) → Repository → DAO (Drift) → SQLite
```

Las lecturas se exponen como `Stream` (Drift `watch()`) con `StreamProvider`, así que la interfaz se actualiza sola al registrar una serie.

```
sqwat/
├── lib/
│   ├── main.dart                 # Arranque: ProviderScope, BD y servicios
│   ├── app/                      # App, router (go_router), shell y tema (tokens → ThemeExtension)
│   ├── core/                     # BD (Drift: tablas, DAOs, migraciones, seed), servicios, widgets Sq*, utilidades
│   ├── features/<feature>/       # onboarding, today, routines, planner, workout, gym, library, progress,
│   │                             # body, achievements, streak, profile, injuries, plans, tools, recovery,
│   │                             # share, backup, notifications, widgets…
│   └── l10n/gen/                 # Localizaciones generadas desde l10n/app_es.arb
├── l10n/app_es.arb               # Todos los textos de la app
├── assets/
│   ├── brand/                    # Logo, icono y splash
│   ├── exercises/illus/          # Ilustraciones 3D de los ejercicios (WebP)
│   ├── fonts/                    # Barlow Condensed y Manrope (empaquetadas, sin red)
│   └── seed/seed_v1.json         # Biblioteca de 364 ejercicios y 3 plantillas (seed v6)
├── android/                      # Proyecto Android (Gradle Kotlin DSL)
├── test/                         # Tests unitarios, de widgets, de BD y goldens
├── tool/                         # gen_illustrations.py, make_launcher_icon.py, make_sounds.py…
├── drift_schemas/                # Esquemas de la BD para probar migraciones
├── docs/                         # Producto, arquitectura, modelo de datos, diseño, fases y publicación
└── .github/workflows/            # CI (analyze, format, test, build APK debug)
```

Documentación de referencia:

| Documento | Contenido |
|---|---|
| [`docs/01_PRD_funcionalidades.md`](docs/01_PRD_funcionalidades.md) | Producto y funcionalidades |
| [`docs/02_arquitectura.md`](docs/02_arquitectura.md) | Arquitectura y decisiones técnicas |
| [`docs/03_modelo_datos.md`](docs/03_modelo_datos.md) | Modelo de datos |
| [`docs/04_sistema_diseno.md`](docs/04_sistema_diseno.md) | Sistema de diseño |
| [`docs/05_navegacion_flujos.md`](docs/05_navegacion_flujos.md) | Navegación y flujos |
| [`docs/06_plan_fases.md`](docs/06_plan_fases.md) | Plan de fases |
| [`docs/refresh_ilustraciones.md`](docs/refresh_ilustraciones.md) | Cómo actualizar las ilustraciones |
| [`docs/publicacion/`](docs/publicacion) | Checklist de Google Play, ficha de la tienda, llave de firma y política de privacidad |

## Requisitos

- [Flutter](https://docs.flutter.dev/get-started/install) **3.38** (canal stable) con **Dart 3.10** o superior (`sdk: ^3.10.7`).
- Android Studio o las herramientas de línea de comandos de Android, con el SDK de Android.
- JDK 17.
- Un teléfono o emulador Android 7.0+ con depuración USB.
- Python 3, solo para regenerar el mapa de ilustraciones.

## Puesta en marcha

```powershell
flutter pub get
dart run build_runner build --force-jit   # regenera el código de Drift (*.g.dart)
flutter run                               # en un dispositivo o emulador Android
```

## Pruebas y análisis

```powershell
flutter analyze
dart format --output=none --set-exit-if-changed lib test
flutter test                              # incluye goldens (generados en Windows)
flutter test --exclude-tags golden        # sin goldens (así corre el CI en Linux)
flutter test --update-goldens --tags golden   # tras un cambio visual intencional
```

- `test/features/library/fichas_completas_test.dart` comprueba que los 364 ejercicios tengan su ficha completa.
- Los goldens se generan en Windows; en Linux se excluyen porque los píxeles cambian entre sistemas.

## Compilar

```powershell
flutter build apk --debug                 # APK de prueba
flutter build apk --release               # APK release
flutter build appbundle --release         # AAB para Google Play → build/app/outputs/bundle/release/app-release.aab
```

**Firma:** si no existe `android/key.properties`, las compilaciones release se firman con la llave **debug**: sirven para instalar en el teléfono, pero Google Play no las acepta. Para publicar hay que crear la llave de subida; los pasos están en [`docs/publicacion/guia_llave_firma.md`](docs/publicacion/guia_llave_firma.md). `android/key.properties`, `*.jks` y `*.keystore` están en `.gitignore` y no deben subirse al repositorio.

## Integración continua

El flujo [`.github/workflows/ci.yml`](.github/workflows/ci.yml) queda listo para GitHub: en cada push a `main` y en cada pull request ejecuta `flutter pub get`, regenera el código de Drift, `flutter analyze`, revisa el formato, corre los tests sin goldens y compila el APK debug, que queda disponible como artefacto.

## Hoja de ruta

- [ ] **Publicación en Google Play**: llave de subida, AAB, cuenta de desarrollador, política de privacidad en una URL pública, recursos gráficos de la ficha y prueba cerrada ([`docs/publicacion/checklist_play.md`](docs/publicacion/checklist_play.md)).
- [ ] **Versión en inglés**.
- [ ] **Revisión de accesibilidad** (lectores de pantalla, tamaño de texto, reducir movimiento).
- [ ] **Rutinas adaptadas (fase 7C)**: planes y rutinas que se adaptan a objetivo, nivel, equipo y lesiones usando la biblioteca de 364 ejercicios ([`docs/propuesta_rutinas_fase7c.md`](docs/propuesta_rutinas_fase7c.md)).
- [ ] **Revisión de las fichas de ejercicios por un entrenador certificado**.

## Créditos

Desarrollado por **Miller Quintero**.

## Licencia

**Todos los derechos reservados © 2026 Miller Quintero.**

Este software es propietario. No se permite copiarlo, modificarlo, distribuirlo ni usarlo sin autorización expresa por escrito de su titular.
