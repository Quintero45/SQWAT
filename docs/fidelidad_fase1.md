# Informe de fidelidad Figma → app (Fase 1)

Comparación lado a lado a 390×844 (izquierda Figma, derecha app; `python3 sbs.py`).

| Pantalla | Estado | Diferencias que quedan |
|---|---|---|
| F01-02 Bienvenida, F01-03 Objetivo | Fiel | — |
| F02-01 Hoy | Fiel en estructura (saludo, fecha, racha, tarjeta HOY moss en diagonal, stats) | Con día sin rutina asignada muestra "ENTRENO LIBRE" |
| F02-02 Descanso | Fiel | — |
| F03-01/02/05/06/08 Rutinas, plantillas, semana, constructor | Tokens y componentes Figma | Sin UI de superserie en el constructor |
| F05-01 Biblioteca, F05-05 Ficha | Fiel | Mapa muscular con barras (no ilustración) |
| F17-01 Logger | Fiel: kicker, título, tabla C/N/F/D, anterior, CTA "SERIE HECHA · kg × reps" | Iconos de estrella/papelera sustituidos |
| F17-07 Resumen con récord | Fiel: polígono V, marca, tarjeta PR, 3 stats, racha | — |
| F06-01 Progreso | Fiel + récords, calendario, historial (1.22) | — |
| F08-01 Logros | Fiel (destacado + hexágonos) | — |
| F09-01 Perfil | Fiel + Sonidos / Vibración | Iconos sonido/vibración sustituidos (rayo/mano) |

**Assets que faltan en el Figma exportado** (por pantalla + elemento):
- F17-01: icono estrella/favorito, icono papelera (borrar serie), icono editar, icono "más opciones".
- F09-01: icono sonido, icono vibración.
- F10-01: pantalla de error global (no exportada).
- F03-08: estado/control de superserie en el constructor.
