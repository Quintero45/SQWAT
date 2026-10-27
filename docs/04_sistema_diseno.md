# 04 · Sistema de diseño

Fuente: `design_tokens.json` y `figma_import/components/01…11`. En Flutter los tokens viven en `lib/app/theme/` como `ThemeExtension` (`SqwatColors`, `SqwatType`, `SqwatSpace`, `SqwatRadius`) — ningún color o tamaño "a mano" en pantallas.

## 1. Tokens
### Color (tema oscuro, defecto)

| Token semántico | Hex | Uso |
|---|---|---|
| bg/base | #070B09 | fondo de pantalla |
| bg/surface | #0C1410 | tarjetas |
| bg/elevated | #121D17 | sheets, inputs |
| bg/raised | #1A2920 | chips, filas activas |
| bg/brand | #0B2A1C | tarjetas de marca |
| border/subtle · strong | #24382C · #3A5444 | bordes 1 px |
| text/primary · secondary · muted | #F2F5EF · #A9B5AC · #6E7C72 | |
| text/on-accent | #070B09 | texto sobre Volt |
| accent/primary | #C6FF3D (Volt) | CTA, activo, músculo principal |
| accent/hover · pressed | #D6FF70 · #8DBF1A | estados |
| status/success | #4FB884 | |
| status/danger | #FF4D5E | errores, callouts "NO hagas" |
| ember | #FF6B3D | fatigado, descarga, aviso |
| sky | #5CE1E6 | datos secundarios (discos 10 kg, gráficas 2ª serie) |

Tema claro: `semantic.light` (bg #F2F5EF, acento Moss #0F4D30). Discos: 25 rojo #FF4D5E, 20 azul, 15 amarillo, 10 sky, 5 bone (convención IWF).

### Tipografía

| Token | Tamaño | Fuente | Uso |
|---|---|---|---|
| display/xl | 72 | Barlow Condensed 900 itálica, −2 % | números héroe (racha, temporizador) |
| display/l | 56 | idem | títulos grandes (SESIÓN COMPLETA) |
| display/m | 40 | idem | cabeceras de pantalla |
| title | 24 | Barlow 900 it. o Manrope 800 | títulos de tarjeta |
| body/l | 17 | Manrope 600 | texto principal |
| body/m | 15 | Manrope 400–600 | texto secundario |
| label | 13 | Manrope 700–800, MAYÚSCULAS + tracking | etiquetas, overlines |

Modo gimnasio usa valores fuera de escala (peso 64–96) definidos como `display/gym`. Display siempre en MAYÚSCULAS.

### Espaciado, radios, elevación
- Espaciado (px): 0 · 4 · 8 · 12 · 16 · 20 · **24 (margen lateral de pantalla)** · 32 · 40 · 56 · 80.
- Radios: sm 8 (chips) · md 12 (inputs, filas) · lg 16 (tarjetas) · xl 24 (sheets, botones grandes) · pill 999.
- Elevación: **sin sombras**; la profundidad se expresa con capas de color (base → surface → elevated → raised) y borde subtle. Sheets: scrim negro 60 %.

## 2. Catálogo de componentes (11 hojas)

| Hoja | Componente Figma | Variantes / estados | Widget Flutter |
|---|---|---|---|
| 01 Botones | Button | primary (Volt), secondary (raised), ghost, danger; tamaños L56/M48/S36; normal·pressed·disabled·loading; con icono | `SqButton` |
| | IconButton, FAB "Crear rápido" | normal·pressed; FAB extendido | `SqIconButton`, `SqFab` |
| 02 Inputs | Field, Search, Stepper | vacío·foco·lleno·error·disabled; stepper ±, mantener pulsado | `SqTextField`, `SqSearchField`, `SqStepper` |
| 03 Chips y tags | Chip (filtro/selección), Tag (PR, NUEVO, ACTIVO) | off·on·disabled | `SqChip`, `SqTag` |
| 04 Cards | WorkoutCard, StatCard, ExerciseRow, RoutineCard | normal·pressed·seleccionada·arrastrando | `SqWorkoutCard`, `SqStatCard`, `SqExerciseTile`, `SqRoutineCard` |
| 05 Set logger | SetRow | pendiente·activa·hecha·PR·calentamiento; "Anterior" | `SqSetRow` |
| 06 Nav y headers | NavBar (5 tabs), TopBar, BigHeader, StatusBar | tab activo (pill Volt) | `SqNavBar` (NavigationBar tematizado), `SqTopBar`, `SqBigHeader` |
| 07 Progreso y gráficos | LineChart, BarChart, Ring, ProgressBar, Heatmap | vacío (punteado)·con datos | `SqLineChart`, `SqBarChart` (fl_chart o CustomPainter), `SqRing`, `SqProgressBar`, `SqHeatmap` |
| 08 Toggles | Toggle, Checkbox, Radio, Segmented | on·off·disabled | `SqSwitch`, `SqCheck`, `SqRadio`, `SqSegmented` |
| 09 Sheets y modales | BottomSheet, Dialog, Toast, Snackbar con DESHACER | con asa; destructivo | `showSqSheet()`, `SqDialog`, `SqToast`, `SqUndoSnackbar` |
| 10 Estados vacíos | EmptyState (ilustración + texto + CTA) | por pantalla | `SqEmptyState` |
| 11 Iconos 24 | Icon set | trazo 2 px, 24×24 | `SqIcons` (SVG → fuente de iconos o `flutter_svg`) |

Específicos de pantalla: `BodyMap` (frente/espalda, regiones por músculo), `ExerciseFigure` (demo), `PlateBar` (barra con discos), `GymStepper`, `ShareArtboard`.
**Nota:** en Figma estas piezas existen como grupos SVG, **no como componentes Figma reales con variantes** (pendiente, ver 06).

## 3. Iconografía
Set propio 24×24, trazo 2 px, extremos redondeados, color `text/secondary` por defecto y Volt en activo. Incluye: hoy, entrenos, progreso, logros, perfil, más, cerrar, check, candado, compartir, luna, rayo, sol, mano, descargar, campana, ajustes, lupa, filtro, reloj, fuego, trofeo, peso. Logo W solo como marca, nunca como icono de acción.

## 4. Movimiento

| Caso | Duración | Curva |
|---|---|---|
| Pulsación de botón (escala 0,97) | 80 ms | easeOut |
| Cambio de tab / transición de pantalla | 220 ms | fade-through (Material) |
| Sheet entra/sale | 250 / 200 ms | emphasized decelerate / accelerate |
| Marcar serie hecha | 300 ms | check dibujado + vibración ligera |
| PR / logro | 600 ms | escala con rebote suave, una vez; sin confeti continuo |
| Anillo de descanso | lineal en tiempo real | — |

Reglas: nada se anima en bucle salvo el loader; respetar `MediaQuery.disableAnimations`; vibración (`HapticFeedback.lightImpact`) en serie hecha y fin de descanso.
