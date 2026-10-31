# Aprendizaje Fase 5

## Qué aprendiste
- **Datos de salud solo locales:** perfil y lesiones viven en SQLite (schema v7) en el teléfono. Las reglas (`injury_rules.dart`) son funciones puras: "este ejercicio carga la rodilla" → alternativa. Se prueban sin interfaz.
- **Planes adaptados:** los cambios se aplican al **empezar** el plan reescribiendo las sesiones de ese plan, para que el progreso siga cuadrando. Ojo: es permanente para ese plan; si la lesión se cura, vuelve a empezar el plan para recuperar los ejercicios originales.
- **Tutorial:** un flujo de pasos (`TutorialFlow`) con su propio estado; se lanza al final del onboarding y se puede repetir desde Perfil.
- **PNG transparente de verdad:** pintar fuera de pantalla con `RepaintBoundary.toImage` conserva el canal alfa si **no** se pinta fondo. El damero de la vista previa es solo una guía y no sale en la imagen.
- **Un sistema de coordenadas:** los estilos se dibujan en 360×450 (las coordenadas del Figma) dentro de un `FittedBox` y salen a 1080×1350. El texto se coloca por su **línea base**, como en el SVG.
- **Contraste:** sobre Volt nunca se pinta verde; los días cumplidos son Ink con número Volt.
- **1RM estimado (Epley):** kg × (1 + reps/30). Se usa en la tarjeta PR porque no hay histórico del PR anterior.
- **Racha en días:** el arte usa la misma racha que la app (días, con descansos y comodín).
- **Widget a medianoche:** Kotlin no puede calcular la racha (no tiene el historial). Dart deja la racha prevista para hoy…+7 días si no entrenas, y el widget elige la del día.
- **Aviso de PR al instante:** se lanza al marcar la serie récord y se consulta el interruptor "Récords" antes.
- **Publicación:** Play exige AAB, una llave de subida (no creada) y la ficha de seguridad de datos. Ver `docs/publicacion/`.

## Decisiones anotadas
- Tarjeta PR (F20-05): 1RM estimado en lugar de "Antes".
- Racha en el arte: días, no semanas.
- F20-09: días no cumplidos solo con borde (nada de verde sobre verde).
- Las preferencias de color y "Mostrar peso" se recuerdan; el estilo elegido no (vuelve al primero del modo).
- La APK sigue firmada con la llave **debug**.

## Checklist para Miller (instala `sqwat-fase5-release.apk`)
1. [ ] Instalación limpia: el onboarding pide el perfil rápido (puedes saltarlo), objetivo, nivel, lesiones, nombre y avisos, y al final aparece el **tutorial**.
2. [ ] Perfil › Mi cuerpo: cambia edad, altura o peso y guarda. El perfil se ve igual que antes salvo esa sección.
3. [ ] Perfil › Lesiones: añade "rodilla" con intensidad media. Abre "Sentadilla": aparece la insignia "Carga rodilla" y las alternativas.
4. [ ] Planes: pulsa "Para mi rodilla". Empieza un plan con "n cambios": sale el aviso y las sesiones ya traen las alternativas.
5. [ ] Toca las (i) de Kilos movidos (Hoy), 1RM (Herramientas), Racha y Recuperación: cada una explica el dato.
6. [ ] Perfil › Ver tutorial: se repite.
7. [ ] Termina un entreno › Compartir › **Más estilos**. Modo TRANSPARENTE: comparte "Stat" a Historias y ponlo sobre una foto: **sin fondo**.
8. [ ] Cambia la tinta a **Bone** y apaga **Mostrar peso**: la vista previa cambia; cierra y vuelve: se recuerda.
9. [ ] CON FONDO › Calendario › color Volt: los días entrenados son negros con número verde y **ningún día es verde sobre verde**.
10. [ ] Revisa los 14 estilos en el carrusel: nada se corta ni se solapa con tus nombres de rutina reales.
11. [ ] Marca una serie récord: la notificación "NUEVO PR" llega **en ese momento**, sin terminar el entreno.
12. [ ] Notificaciones › apaga **Récords** y haz otro PR: no llega aviso.
13. [ ] Widget de racha: déjalo en el inicio y no entrenes en un día de entreno planificado. Al pasar la medianoche siguiente la racha baja sin abrir la app.
14. [ ] Lector de pantalla (TalkBack) en Elegir estilo: lee "Stat", "Métricas"… y los botones de color, no todo el texto del arte.
15. [ ] Revisa `docs/publicacion/`: ficha, política de privacidad y guía de la llave. **Decide tú** cuándo crear la llave; no se ha creado nada.
