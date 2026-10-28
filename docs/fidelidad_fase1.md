# Informe de fidelidad Figma → app (Fase 1)

Comparación lado a lado a 390×844 (izquierda Figma, derecha app; `python3 sbs.py`).

| Pantalla | Estado | Diferencias que quedan |
|---|---|---|
| F01-01 Splash | Fiel (polígonos, W y textos sacados del SVG; animación ~1,2 s en cada arranque) | Splash nativo: fondo Ink + W (como la parte de arriba de F01-01); Android 12+ no permite las diagonales Volt en el splash del sistema |
| F01-02 Bienvenida, F01-03 Objetivo | Fiel (F01-02 = paso 0 del onboarding) | — |
| F02-01 Hoy | Fiel en estructura (saludo, fecha, racha, tarjeta HOY moss en diagonal, stats) | Con día sin rutina asignada muestra "ENTRENO LIBRE" |
| F02-02 Descanso | Fiel | — |
| F03-01/02/05/06/08 Rutinas, plantillas, semana, constructor | Tokens y componentes Figma | Sin UI de superserie en el constructor |
| F05-01 Biblioteca | Fiel | — |
| F05-05…08 / 10…13 Ficha (Resumen, Demo, Técnica, Músculos) | Fiel: pestañas en píldora, demo 4 fotogramas con play/bucle/velocidad, pasos numerados, tarjetas rojas de errores, mapa frente/espalda + % | Tarjetas de error usan el fotograma 3 atenuado (no hay ilustración por error en el contenido); sin fila "Variantes" ni pestaña "Mi historial" (F05-09); "Erectores" de Figma = "Lumbar" en datos; etiquetas rectas, no paralelogramo; "+" de la barra superior sigue siendo favorito (★) |
| F17-04/05 Notificación de descanso | Lo que permite Android sin vistas propias: fondo Volt (colorized), icono grande W, cuenta atrás en título y cronómetro, barra de progreso, −15 s/+15 s/SALTAR | Tipografía, layout y "DESCANSO 01:19" gigante de Figma no son posibles con notificaciones estándar; ColorOS puede ignorar colorized/bloquear hasta que el usuario permita notificaciones |
| F17-01 Logger | Fiel: kicker, título, tabla C/N/F/D, anterior, CTA "SERIE HECHA · kg × reps" | Iconos de estrella/papelera sustituidos |
| F17-07 Resumen con récord | Fiel: polígono V, marca, tarjeta PR, 3 stats, racha; verificado a 360 dp (golden F17-07_360) | COMPARTIR = "Próximamente" (fase posterior) |
| F06-01 Progreso | Fiel + récords, calendario, historial (1.22) | — |
| F08-01 Logros | Fiel (destacado + hexágonos) | — |
| F09-01 Perfil | Fiel + Sonidos / Vibración + Probar sonido / Probar vibración | Iconos sonido/vibración sustituidos (rayo/mano) |

**Assets que faltan en el Figma exportado** (por pantalla + elemento):
- F17-01: icono estrella/favorito, icono papelera (borrar serie), icono editar, icono "más opciones".
- F09-01: icono sonido, icono vibración.
- F10-01: pantalla de error global (no exportada).
- F03-08: estado/control de superserie en el constructor.

**Icono de la app**: W Volt sobre Ink, capa monocroma y PNG heredados (antes Ink sobre Ink = invisible en ColorOS).
