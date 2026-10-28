# Aprendizaje · Fase 3 "Entrenar mejor" (tareas 3.1–3.10)

Cada sección: **qué hicimos**, **por qué** y **qué mirar en el código**.

## 3.1–3.2 Planes con progresión
- Un plan = semanas → sesiones. Al EMPEZAR, la sesión del plan se convierte en una rutina real: el logger no necesita saber nada de planes.
- La progresión semanal se decide **al cerrar la semana** (todas las series y reps al peso base → +incremento). La descarga (−10 %) se aplica al prellenar, no se guarda en la rutina.
- Mira `features/plans/domain/` (funciones puras) y `plan_repository.dart`.

## 3.3 Herramientas
- 1RM: Epley `kg × (1 + reps/30)` y Brzycki. Discos: algoritmo voraz con inventario; primero prueba sin 15 kg para que salga como Figma.
- El calentamiento se inyecta como series "C" en la sesión abierta mediante un provider (`pendingWarmupProvider`).

## 3.4–3.5 Modo gimnasio
- `FLAG_KEEP_SCREEN_ON` por un `MethodChannel` (`sqwat/screen`) solo mientras la pantalla está montada: se enciende en `initState`, se apaga en `dispose`.
- Bloqueo táctil: una capa que absorbe toques + `PopScope(canPop: false)`; mantener 1 s con un `Timer` (el anillo solo es visual).
- Modo zurdo = espejo del layout, no otra pantalla.

## 3.7 Cambiar ejercicio
- Alternativas por **solapamiento de músculo principal** + tipo + forma de registro. "Solo hoy" vive en `app_meta`; "Siempre" edita la rutina. `swapped_from_exercise_id` deja rastro en el historial.

## 3.8 Progresión automática
- `AutoProgression.suggest()` es **pura**: recibe las 2 últimas sesiones y devuelve sugerencia (subir, mantener o descarga). Se prueba sin BD.
- Paso según grupo (superior 2,5 · inferior 5 · mancuernas 2), configurable en F17-12. La decisión (aceptar/ignorar) se guarda por sesión para no preguntar dos veces.

## 3.9 Series por músculo
- SQL con `customSelect(...).watch()`: la tarjeta de Hoy y la pantalla se actualizan solas al registrar una serie.
- El mapa corporal es un SVG que se **recolorea** cambiando `fill` por id de músculo; se cachea el texto del SVG (`BodyMap.preload/cached`) para pintar sin parpadeo y para que los goldens no dependan del orden de los tests.

## 3.10 Importar Strong/Hevy/CSV
- Lector CSV propio (RFC 4180): comillas, `""`, saltos dentro de comillas, `,` o `;`, BOM.
- **Detección por cabeceras** con un diccionario de sinónimos → "Otro CSV" funciona casi siempre.
- **Enlazado de ejercicios**: alias de nombres típicos + nombre EN/ES + regla "Bench Press (Dumbbell)" → "Dumbbell bench press". Lo que no se reconoce se crea como ejercicio propio.
- Todo en **una transacción** con `import_job_id`: no duplica (misma hora de inicio se salta) y se puede deshacer por lote. Después se **reconstruyen los récords** desde las series (`rebuildRecords`).
- RPE → RIR: `10 − RPE`, máximo "3+".
- El selector del sistema (SAF) devuelve ahora también el nombre del archivo (`openNamed` en `MainActivity.kt`).

## 3.6 Seed v3
- Subir `seedVersion` re-aplica el seed con **upsert**: llegan los 20 nuevos y no se pisan favoritos ni ejercicios propios. Un test simula a un usuario con v2 que actualiza.

## Tests y goldens
- E/S real (BD, assets) dentro de `testWidgets` → `tester.runAsync`; con la UI viva, intercalar `runAsync(delay)` + `pump` hasta que aparezca la clave esperada.
- Goldens de Fase 3 a 360 dp; las capturas de Windows son la referencia.

# Checklist de Miller (prueba en el teléfono)

Instala `sqwat-fase3-release.apk` **encima** de la 0.2 (sin desinstalar): tus rutinas, historial y ajustes deben seguir ahí. Versión 0.3.0 (4).

1. **Cambiar ejercicio con máquina ocupada:** empieza una rutina, en un ejercicio pulsa "Cambiar" → elige la alternativa MEJOR → "Solo hoy". Registra una serie. Al terminar, la rutina sigue con el ejercicio original. Repite con "Siempre" y comprueba que la rutina cambió.
2. **Progresión automática:** haz dos veces la misma rutina completando todas las reps. La 2.ª vez, antes de la primera serie, sale la tarjeta "+2,5 kg" (o +5 en pierna). ACEPTAR → la rutina guarda el peso nuevo. Perfil → Progresión automática: cambia a "RIR ≥ 2" y los pasos.
3. **Series por músculo (semana):** tras 2–3 sesiones, en Hoy aparece "Series por músculo · semana"; tócala → mapa y barras; cambia a "Semana pasada". Si un músculo grande va bajo (<5), sale el aviso naranja.
4. **Importar CSV:** exporta desde Strong (Perfil > Ajustes > Exportar datos) o Hevy y pásalo al móvil/Drive. Perfil → Copia de seguridad → Importar de Strong o Hevy → ELEGIR ARCHIVO. Revisa la vista previa (entrenos, ejercicios, columnas) → IMPORTAR → "Importado". En Progreso y Récords aparecen tus datos antiguos. Importa el mismo archivo otra vez: no debe duplicar.
5. **Plan 2 semanas:** Entrenos → Planes → elige uno → EMPEZAR. Semana 1: completa todas las sesiones con todas las reps. Semana 2: el peso de la sesión sube el incremento del plan; si fallas reps, se mantiene. (Semana 4/8 = descarga −10 %.)
6. **Modo gimnasio en el soporte:** en el logger pulsa ☀. Deja el móvil en el soporte del gimnasio 5 min sin tocarlo: la pantalla **no se apaga**. Sal del modo: la pantalla vuelve a apagarse normal. En ajustes del modo activa **zurdo**: el "+" pasa a la izquierda.
7. **Bloqueo táctil:** tras HECHO se bloquea; toca la pantalla (no pasa nada) y "atrás" no sale. Mantén pulsado 1 s el candado para desbloquear.
8. **Sugerencia de discos:** en modo gimnasio con un ejercicio de barra a 100 kg, la tarjeta de discos dice 25 + 10 + 5 por lado (barra 20). Herramientas → Discos con otros pesos y barra de 15/10.
9. **Ejercicios nuevos:** Biblioteca dice "60 ejercicios"; busca "dominadas supinas" o "press Arnold" → ficha con Demo, Técnica y Músculos.
