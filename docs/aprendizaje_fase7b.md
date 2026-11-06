# Aprendizaje · Fase 7B

## Conceptos para el mercado laboral
1. **Migraciones Drift y datos existentes.** El esquema 8 agrega extrasJson sin borrar tablas. Una migración cambia la estructura; seedVersion 5 actualiza el contenido mediante carga versionada. Son dos versiones independientes. Los tests deben conservar historial, favoritos y datos propios, no solo probar una instalación vacía.
2. **Pipeline de assets.** Nombres estables `<id>_<n>.webp`, compresión WebP y mapa Dart generado desde archivos reales. El script falla si algún ejercicio pierde todas sus imágenes. Comparar SHA256 detecta archivos omitidos o transferidos incorrectamente. Los 712 assets ocupan unos 6,74 MiB, no cientos de MB.
3. **Animaciones implícitas y crossfade.** AnimatedSwitcher funde widgets con claves diferentes. Un Timer avanza el índice y AnimatedContainer actualiza los indicadores. AnimationController controla un leve zoom/deriva. No se generan poses intermedias: se superponen imágenes, por eso la consistencia entre cuadros importa.
4. **Ciclo de vida.** Cancelar Timer y disponer AnimationController evita fugas y callbacks después de desmontar. Al cambiar ejercicio se reinicia el índice; pruebas verifican bucle, pausa y retorno al inicio.
5. **Precache y memoria.** precacheImage decodifica la próxima pose antes de mostrarla; cacheWidth limita la decodificación de miniaturas. Archivo pequeño y memoria decodificada no son lo mismo: una imagen comprimida puede ocupar varios MB en RAM.
6. **Accesibilidad.** Reducir movimiento debe detener el ciclo; no basta con acelerar la animación. La acción de pausa y sus etiquetas ayudan, pero los lectores de pantalla y preferencias reales aún requieren revisión manual en Android.
7. **Golden tests.** Una captura es un contrato visual, no una verdad automática. Ante una diferencia hay que mirar la imagen anterior, la nueva y el diff, identificar contenido esperado versus bug, y regenerar solo los casos justificados. Un test verde después de actualizar sin revisar no prueba fidelidad.
8. **Entrega reproducible.** Separar análisis estático, tests unitarios/widget, capturas y smoke test de APK. Compilar release arm64 verifica el empaquetado; no demuestra por sí solo una instalación o navegación correcta en un teléfono.

## Checklist manual para Miller
1. Instalar encima del APK anterior, sin desinstalar, y comprobar rutinas, favoritos e historial.
2. Abrir Biblioteca: 364 ejercicios, búsqueda y filtros, miniaturas sin huecos.
3. Abrir sentadilla y press: comprobar poses, fundido, indicadores y toque para pausar/reanudar.
4. Abrir un isométrico: imagen única, sin inventar movimiento articular.
5. Activar reducir movimiento en Android: imagen fija.
6. Revisar una ficha nueva de máquina, una de banda y una de rehabilitación: ajustes, destinatarios, precauciones y variantes propias.
7. Revisar avisos de lesión: son orientación, no diagnóstico ni autorización médica.
8. Comprobar navegación de las pantallas que ya gustaban; no se rediseñaron.

## Ejercicio profesional sugerido
Explicar en una entrevista la diferencia entre versión de app, versión de esquema y versión de seed; cómo probar una migración con datos previos; y por qué un crossfade no equivale a una animación biomecánica. Mostrar el script de generación y un test de reduce motion como ejemplos pequeños y concretos.
