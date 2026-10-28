# Informe de fidelidad Figma → app (Fase 3 · "Entrenar mejor")

Referencia: `figma_import/screens/11_planes`, `12_herramientas`, `13_modo_gimnasio`, `17_mejoras_entrenamiento`.
Goldens en `test/screens/goldens/` (F11, F12, F13 y F17 a 360×800; resto a 390×844 y 360). Capturas de Windows = referencia.
Regenerar: `SQWAT_SHOTS=1 flutter test test/screens --update-goldens`.

| Pantalla | Commit | Estado | Diferencias que quedan |
|---|---|---|---|
| F11-01/02/03 Planes (3.1–3.2) | 7b106ee | Fiel | Planes semilla de Miller (no Fuerza/Hipertrofia/Novato/Peaking de Figma); subtítulo "{d} días · +2,5 kg/semana". Las sesiones del plan se convierten en rutinas reales al EMPEZAR y escriben Mi semana; abandonar restaura la semana anterior con DESHACER (sin control en Figma). Semana por calendario desde el lunes; las saltadas no se repiten. Descarga S4/S8 −10 %. Barras de carga relativas (no kg). Acceso: fila "Planes" al final de Mi semana (Figma no define acceso). Entrenos abre en Mi semana. |
| F12-01…04 Herramientas (3.3) | 35fffb5 | Fiel | Ruta bajo /hoy/herramientas (Figma resalta Perfil). Entradas: Hoy (tarjeta), Perfil (fila) y menú del logger. 1RM: Epley por defecto, Brzycki opcional; % redondeado a 0,5 (Figma 117 para 80 %; calculado 116,5). Discos: primero sin 15 kg (100 kg → 25+10+5 como Figma); el 15 solo si así no sale exacto. Editor de inventario y temporizador libre sin pantalla Figma. |
| F13-01…06 Modo gimnasio, bloqueo y discos (3.4–3.5) | b225004 | Fiel | Botón ☀ en la barra del logger; mismo controlador (entrar/salir no pierde nada). Pantalla siempre encendida SOLO dentro del modo (canal `sqwat/screen`). Sin pregunta RIR en modo gym. Pitido 3-2-1 apagado por defecto (como Figma). Bloqueo táctil automático tras HECHO o con el candado; mantener 1 s para desbloquear; "atrás" bloqueado. Zurdo: "+" a la izquierda (F13-06). F13-04 solo con equipo "barra" y peso > barra. Datos de goldens: serie 1 de 4 a 100 kg (Figma: serie 3 a 125 con "Anterior"). |
| F17-08 Cambiar ejercicio (3.7) | 61f017d | Fiel | Pastilla "Cambiar" abre la hoja; el título abre el selector completo. Hasta 4 alternativas (mismo músculo principal, tipo y forma de registro), la 1.ª con MEJOR. "Solo hoy" no toca la rutina; "Siempre" la cambia. Series hechas quedan con el ejercicio original. Estado "sin alternativas" propio (no en Figma). |
| F17-11/12 Progresión automática (3.8) | 8835502 | Fiel | Tarjeta solo antes de la 1.ª serie. CTA del logger sigue "SERIE HECHA · …" (Figma: "EMPEZAR · 82,5 × 8"). Sin brillo diagonal en la tarjeta. Las sesiones de plan no reciben sugerencia (manda el plan). F09-01 Perfil gana la fila "Progresión automática". |
| F17-09/10 Series por músculo (3.9) | b382c4a | Fiel | 1 serie de trabajo = 1 serie por músculo PRINCIPAL; calentamiento no cuenta. "Dorsales" donde Figma dice "Espalda". Hoy mantiene la tarjeta de racha arriba (Figma no la tiene) e inserta la tarjeta de músculos bajo "Hoy"; el aviso dice siempre "suma 3 series". Progreso gana la entrada "Series por músculo" (bajo el pliegue en F06-01). |
| F17-13/14/15 Importar (3.10) | eaddccd | Fiel | Una página con 3 pasos. Las cifras del golden salen de un CSV sintético (214 entrenos, 10 ejercicios, 7 enlazados), no de los 61/58 de Figma. "Revisar" lista los no enlazados pero no permite re-enlazarlos a mano. "récords" = récords de e1RM y peso máx. del lote. Botón REVISAR con el estilo de botón secundario de la app. |
| F05 Biblioteca: 20 ejercicios nuevos (3.6) | 446b1e5 | Fiel | 60 fichas completas (pasos, respiración, 3 errores, 4 fotogramas, mapa). F05-01 muestra "60 ejercicios". |
| Goldens regenerados | 837502d | — | F02-01 (tarjeta Herramientas + músculos), F12-03 (solver de discos), F05-13/F17 (mapas corporales precargados), F03-06/13/17 y F08-02 (fecha real, ver huecos). F06-01 no cambia en la captura: la nueva entrada queda bajo el pliegue. |

Ya entregadas en Fase 2 y sin cambios: F17-01…07 (sesión anterior, tipo de serie, RIR, descanso en notificación/bloqueo, aviso y resumen de récord). La fidelidad del descanso y las notificaciones no se tocó en esta fase.

## Huecos que quedan (para decidir)
- **F17-16 Respaldo y datos** (rediseño de la pantalla de copia) no estaba en el alcance: la fila "Importar de Strong o Hevy" se añadió a la pantalla de copia actual (F09-03 regenerado).
- **Importar:** sin re-enlace manual de ejercicios no reconocidos (se crean como propios). Deshacer un lote existe en el código (`CsvImporter.undo`) pero no tiene botón en la UI.
- **Fechas reales en goldens:** algunas capturas sin fecha fija (F02-01, F03-06, F03-13/17, F08-02) usan el reloj real, así que cambian de un día para otro. No afecta a `flutter test` normal (las capturas solo corren con `SQWAT_SHOTS`), pero conviene fijar `now` en todas.
- **Planes:** contenido de Miller, no el de Figma; barras de carga sin kg.
- **Progresión:** el texto del CTA de Figma ("EMPEZAR") no se adopta para no tener dos CTAs distintos en el logger.
- **Series por músculo:** "Dorsales" vs "Espalda"; el aviso siempre propone 3 series.
- Seed v3 vive en `assets/seed/seed_v1.json` (se mantiene el nombre del archivo; la versión va dentro).
