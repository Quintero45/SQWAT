# Aprendizaje Fase 6

## Qué aprendiste
- **El SVG es la fuente de verdad del muñeco:** `assets/body/body_front.svg` y `body_back.svg` tienen un `<path id>` por músculo y un `<circle id="zona_…">` por zona.
  - Dart solo cambia colores (texto → texto) con `recolorBody`.
  - `SqBody` coloca áreas táctiles de 48 dp encima de los puntos.
  - Un mismo muñeco sirve para Recuperación, Músculos trabajados, Lesiones y los artes F22.
- **RemoteViews (widgets de Android)** solo admite algunas vistas (`TextView`, `ImageView`, `LinearLayout`…). Un simple `<View>` rompe todo el widget. Por eso hay una prueba que revisa el XML.
- **Goldens que fallan "a veces":** casi siempre es el tiempo real. La receta es regenerar y comparar justo después: lo que cambia sin tocar código no es determinista.
- **Orden estable:** `ORDER BY updated_at` con fechas en segundos empata. Hay que añadir siempre un desempate (nombre).
- **Recordar la última elección:** el último estilo se guarda en `app_meta` (`share.style`). No hizo falta una migración y no se pierden datos.
- **Racha por semanas:** es una función pura (`weekStreak`) probada con un mapa de días, sin base de datos.

## Checklist para Miller (instala `sqwat-fase6-release.apk` sobre la 0.5; no desinstales)
1. [ ] Tus datos siguen ahí: rutinas, historial, racha, peso y lesiones.
2. [ ] Logros: los títulos largos ocupan 2 líneas sin cortarse; la W asoma detrás.
3. [ ] Comparte un logro: el arte coincide con F21-02 y la fecha está arriba a la derecha.
4. [ ] Perfil: el **encabezado sigue igual**. Las filas Mi cuerpo y Lesiones son horizontales y dicen si están completas.
5. [ ] Recuperación sin datos: el muñeco oscuro muestra "ENTRENA N VECES" y la tarjeta para empezar abre tu primera rutina.
6. [ ] Recuperación con datos:
   - colores Listo/Medio/Cansado en el muñeco nuevo;
   - toca una calidad de sueño (1 toque);
   - el enlace de horas abre la hoja de sueño;
   - marca tu energía.
7. [ ] Ficha de un ejercicio y Músculos de hoy: el muñeco gris con lo trabajado en Volt.
8. [ ] Lesiones: toca la rodilla en el muñeco: se marca con un halo verde y TalkBack dice su nombre.
9. [ ] Widget Hoy: quítalo y vuelve a ponerlo. **Carga** y muestra tu sesión, o tu primera rutina si no tienes plan.
10. [ ] Termina un entreno › Compartir › Más estilos › TRANSPARENTE: recorre los **24 estilos nuevos** (después de los 9 de siempre). Las frases son las del diseño y los números son los tuyos.
11. [ ] Apaga **Mostrar peso**: en Reloj, Lista, PR grande y Minimal desaparecen los kilos.
12. [ ] Elige "Racha compacta", cierra y vuelve a Compartir: **se abre ese estilo**.
13. [ ] Tinta Bone en "Racha compacta": las casillas hechas son Bone con letra negra (nunca verde sobre verde).
14. [ ] Pega un PNG sobre una foto en Historias: no tiene fondo.

## Pendientes
- Ningún golden inestable conocido al cerrar la fase (2 corridas seguidas en verde). Si alguno vuelve a fallar a veces, buscar primero `DateTime.now` en la pantalla.

## Fase 6.1 · La marca tiene UNA sola fuente de verdad
- **Qué pasó:** varias plantillas dibujaban su propia W como un trazo fino (`_W22` en los 24 F22, `_Wm` en F20-10, `_ArtW` en el arte de logro F21-02, `_CroppedW` en la tarjeta de Logros F21-01) y otra copia del polígono (`_Logo`) vivía en la pantalla de compartir negra. El Figma usaba un trazo como marcador y lo copiamos tal cual: **no era nuestra W**.
- **Arreglo:** `lib/core/brand/sqwat_mark.dart` es la única fuente: `SqwatMark` (polígono del símbolo oficial, relleno, sin trazos, tamaño y color por parámetro) y `SqwatLockup` (W + "SQWAT" en Barlow Condensed 900 itálica, mismas proporciones que la pantalla de compartir negra). `SqMark` delega en `SqwatMark`.
- **Candado:** `test/core/sqwat_mark_test.dart` comprueba que el polígono es el de `logo_mark.svg`, que ningún otro `CustomPainter` dibuja una W y que las plantillas transparentes solo usan `SqwatMark`.
- **Lección:** la identidad nunca se redibuja a mano desde una maqueta; si el diseño trae un marcador, se sustituye por el componente de marca.
