# Fidelidad Fase 5: Perfil, ayuda, estilos para compartir y pulido (0.5.0+6)

Referencia: filas Figma F18 (perfil y lesiones), F19 (tutorial y ayudas) y F20 (estilos para compartir). Goldens a 390×844 en el PC; artes F20 a 1080×1350 (poster 360×450 ×3).

| Pantalla | Estado | Notas |
|---|---|---|
| "Volumen" → "Kilos movidos" | Hecho | Todos los textos (Hoy, estadísticas, compartir, avisos). La descarga dice "−40 % series". |
| F18-01 perfil rápido (onboarding) | Fiel | Edad, altura, peso y días/semana; todo opcional. Barra de progreso de 4 tramos. |
| F18-03..07 lesiones | Fiel | Zona en el mapa, intensidad, notas. Se respeta el perfil actual que le gusta a Miller: solo se añadió la sección "Mi cuerpo". |
| Ficha de ejercicio con lesión | Fiel | Insignia "Carga <zona>" y bloque de alternativas arriba del resumen. |
| Planes adaptados | Añadido | Chip "Para mi <zona>", etiquetas "1 cambio / n cambios / Adaptado". Al empezar un plan se aplican los cambios. |
| F19-01 tutorial | Fiel | Tras el onboarding (también con SALTAR) y repetible desde Perfil. En pantallas pequeñas el arte se encoge. |
| F19-06 ayudas (i) | Fiel | Kilos movidos, 1RM, racha y recuperación. |
| F20-01..06 estilos con fondo | Fiel | Mínimal, Mapa de calor, Estadísticas (Volt), Línea de series, Tarjeta PR (Moss), Mi semana. |
| F20-05 tarjeta PR | Cambio | Muestra **"1RM estimado"** (Epley) en lugar de "Antes": la app no guarda el valor del PR anterior. |
| F20-07 elegir estilo | Fiel | TRANSPARENTE / CON FONDO, damero, carrusel, Mostrar peso y Volt/Bone. 1 toque desde Compartir ("Más estilos"). |
| F20-08 calendario sobre Ink | Fiel | |
| F20-09 calendario sobre Volt | Cambio | Regla de Miller **"nunca días verdes sobre fondo verde"**: días cumplidos en Ink con número Volt; el resto, solo borde Ink. El Figma usaba verde claro para los no cumplidos. Lo comprueba un test. |
| F20-10..17 PNG transparentes | Fiel | Alfa real (test: esquinas con alfa 0). Tinta Volt o Bone. |
| F20-14 racha | Cambio | La racha se cuenta en **días** ("DÍAS DE RACHA"), igual que en la app, no en semanas. |
| "Mostrar peso" | Fiel | Sin peso: series, repeticiones o entrenos en lugar de kilos, en los 14 estilos. |
| Widget de racha a medianoche | Hecho | El widget elige la racha del día (Dart deja la de hoy…+7): un día fallado la rompe sin abrir la app. |
| Aviso de PR | Hecho | Sale en el momento de la serie récord (antes, al terminar), solo si "Récords" está activo en Notificaciones. |
| Textos de notificaciones | Hecho | En l10n (Dart) y en `strings.xml` (Kotlin). |
