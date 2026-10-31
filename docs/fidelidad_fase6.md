# Fidelidad Fase 6 (F21 / F22)

Fuente: `brand/sqwat/fase6_figma/` (F21-01…10, F22-01…24, `body_front.svg`, `body_back.svg`) y Figma `2NZ83gQA6IYWeHjEituPLc`.

| Diseño | Pantalla / arte | Estado | Notas |
|---|---|---|---|
| F21-01 | Logros | ✅ | Título ajustado a 2 líneas en 214 px y W recortada detrás. |
| F21-02 | Arte de logro compartido | ✅ | Jerarquía: medallón, título, descripción y fecha dd·mm·aa arriba a la derecha. Sin solapes. |
| F21-03/04 | Perfil: filas Mi cuerpo y Lesiones | ✅ | Filas horizontales en estado completo e incompleto. **El encabezado del Perfil no se tocó.** |
| F21-05/06/07 | Recuperación (vacío y con datos) | ✅ | Mapa de 290 px, leyenda Listo/Medio/Cansado, tarjeta de plan, "¿CÓMO DORMISTE?" con 4 opciones y energía en 5 segmentos. |
| F21-08 | Músculos trabajados | ✅ | Muñeco anatómico nuevo en gris; lo trabajado va en Volt y lo secundario en #4FB884. |
| F21-09 | Mapa de lesiones | ✅ | Zonas tocables de 48 dp sobre los puntos del SVG; la zona elegida tiene un halo Volt. |
| F21-10 | Widget Hoy | ✅ | Ver la causa raíz más abajo. |
| F22-01…24 | 24 estilos PNG transparentes | ✅ | Coordenadas 360×450 del Figma. Frases ES/EN exactamente como en el diseño. |

## Desviaciones (decididas)
- **Recuperación:** la descarga, la carga semanal y el aviso siguen debajo del pliegue (no aparecen en F21-06), para no perder funciones.
- **Recuperación:** las horas de sueño se abren con el enlace junto a "¿CÓMO DORMISTE?". Elegir una opción guarda la calidad en 1 toque.
- **Muñecos:**
  - el antebrazo sigue a bíceps (frente) y tríceps (espalda);
  - los aductores colorean los cuádriceps porque el SVG no tiene aductores.
- **F22-01/02/18 (tiempo):** la app guarda la duración en minutos, así que se muestra "58 MIN" o "1:04" en lugar de "58:12".
- **F22 con "Mostrar peso" apagado:**
  - los kilos pasan a series o entrenos;
  - el PR se muestra en repeticiones ("5 REPS");
  - en la lista desaparece la columna de kg.
- **F22-06/20 (semanas de racha):** cuentan las semanas seguidas que cumplieron tu meta de días. La semana actual suma si ya la cumpliste y no rompe la racha si aún no.
- **F22-08/21 (PR):** usan el PR de la sesión; si no hubo, la serie más pesada.
  - "ANTES" es tu mejor peso anterior en ese ejercicio.
  - Si no había un peso anterior, solo se muestra el nombre del ejercicio.
- **F22-13…17 (Día de…):** cada estilo resalta los músculos del diseño. F22-18 resalta los músculos reales de la sesión.
- **Tinta Bone:** en los F22 el Volt pasa a Bone. Las casillas de la racha usan Ink sobre Bone, así que nunca hay verde sobre verde.

## Widget Hoy: causa raíz
- El layout usaba `<View>` como separador. **RemoteViews no admite `View`**, así que el launcher mostraba "No se puede cargar el widget".
- Se cambió por un elemento permitido.
- Además, sin plan semanal el widget decía "libre". Ahora sigue la misma regla que la pantalla Hoy: muestra la primera rutina.

## Goldens crónicos (desde Fase 5)
- **F03-02:** las dos rutinas se crean en el mismo segundo y `updated_at` se guarda en segundos. Si la creación cruzaba un segundo, el orden A/B cambiaba.
  - Arreglo en la app: desempate por nombre.
  - Arreglo en el test: misma fecha para las dos rutinas.
- **F17-01:** la sesión del test empezaba con el reloj real, así que el cronómetro marcaba 0:00 o 0:01. Ahora usa el reloj fijo de la captura (también `RestTimer.clock`).
- **F17-01/08/11 (6.8c):** el cronómetro del logger leía `RestTimer.clock` con el reloj real; en la PC el test no tenía el reloj fijo sincronizado. Arreglado y verificado: suite completa 385/385 y capturas 117/117 en verde.

## Fase 6.1 · Marca
- **Desviación decidida:** en los F22 el Figma tenía "SQWAT" a la izquierda de una W de trazo. Ahora va el isotipo oficial seguido de "SQWAT", igual que la pantalla de compartir negra; termina en el mismo borde derecho (o centrado donde el diseño lo centraba).
- Las plantillas F20 que solo llevan el texto "SQWAT" se dejaron así (wordmark sin isotipo, como el diseño).
