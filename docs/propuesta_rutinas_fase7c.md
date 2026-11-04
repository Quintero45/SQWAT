# Propuesta · Fase 7C — Planes y rutinas con la biblioteca de 364 ejercicios

> Solo propuesta, sin código. Antes de programar nada, hay que diseñar en Figma las pantallas nuevas (apartado 3).

## 0. Cómo funciona hoy (auditoría)
- **Plantillas de rutina** (`seed_v1.json → templates`): 3 plantillas fijas (Cuerpo completo 3 días, Torso/Pierna 4 días, PPL). Se copian a la BD (`routine_templates.payload_json`) y se ven en Entrenos › Plantillas.
- **Planes** (`lib/features/plans/domain/seed_plans.dart`): 3 planes en código (`fullbody_3`, `upper_lower_4`, `ppl_6`). Cada día es una lista fija de `PlanItem(exerciseId, sets, reps, restSec)`, con 8 semanas y descargas en las semanas 4 y 8. `PlanSeeder` los copia a `plans / plan_weeks / plan_sessions`.
- **EMPEZAR PLAN** (`PlanRepository.enroll`) convierte el plan en rutinas normales del usuario y escribe el planificador semanal. `PlanEngine` aplica la progresión lineal (+2,5 kg si completas todas las reps, −10 % en descarga) y solo modifica `routine_exercises.weight_kg`. Por eso Hoy, el registro de series y las notificaciones no necesitan saber nada de planes.
- **Lesiones (F18-06):** `exerciseIdsByPlan` + `exerciseZoneLoad` marcan cuánto carga un plan las zonas lesionadas y proponen `swaps` (ejercicio → alternativa) con `SwapRepository.alternatives`, que puntúa por solapamiento de músculos, tipo, tipo de registro y equipo.
- **Perfil:** ya guarda `goal` (fuerza · musculo · constancia · grasa), `level` (principiante · intermedio · avanzado) y `daysPerWeek`, que se preguntan en el onboarding. **No guarda el equipamiento disponible.** Las lesiones están en la tabla `injuries` (zona + gravedad).
- **Hoy (F02-01/F02-02):** lee el planificador semanal y la sesión activa. Muestra la tarjeta "entreno de hoy" o el día de descanso. No sabe de planes: solo ve rutinas.
- **Limitación actual:** los planes y plantillas solo usan unos 30 de los 60 ejercicios originales y son iguales para todos. No se adaptan al equipo ni al nivel, y las lesiones solo se ven *después* de elegir el plan.

## 1. Modelo de datos y reglas

### 1.1 Datos nuevos (mínimos)
| Dónde | Campo | Valores |
|---|---|---|
| `user_profile` (migración v8) | `equipment_profile` | `gym` · `mancuernas` · `casa` (por defecto `gym`) |
| Ejercicio (seed, sin cambiar el esquema: campo nuevo en el JSON, guardado en `exercise_content` o en una tabla `exercise_tags`) | `pattern` | sentadilla · bisagra · empuje_h · empuje_v · tiron_h · tiron_v · unilateral · curl_femoral · ext_cuadriceps · lateral · biceps · triceps · gemelo · core · gluteo · cardio · rehab |
| Ejercicio | `rank` | 1–3: preferencia dentro de su patrón (básico, variante, accesorio) |
| Plan seed | `goal`, `level`, `days`, `equipment`, `split`, `slots[]` | Ya no habrá listas fijas de ejercicios: cada día es una lista de **huecos** (patrón + papel principal/accesorio/aislado) |
| `plan_sessions.payload_json` | sin cambios | Al EMPEZAR se resuelven los huecos a `PlanItem`, que ya existe |

`goal` del perfil → objetivo del plan: `fuerza` → Fuerza; `musculo` → Hipertrofia; `grasa` y `constancia` → Pérdida de grasa / general.

### 1.2 Elección de cada ejercicio (resolver un hueco)
1. **Patrón:** solo los ejercicios con ese `pattern` (hoy se deduce del id; en 7C irá explícito en el seed).
2. **Músculo:** el músculo principal debe coincidir con el del hueco (p. ej. tirón vertical → dorsales).
3. **Equipo:** el `equipment` del ejercicio debe estar dentro del equipo del perfil.
   - `gym`: todo.
   - `mancuernas`: mancuerna, banco, peso corporal, banda.
   - `casa`: peso corporal, banda, barra fija.
   - Nunca nada que diga "máquina".
4. **Nivel:** principiante → dificultad ≤ 2; intermedio y avanzado → ≤ 3, con −2 puntos a la dificultad 3 si no eres avanzado.
5. **Lesión:** con una lesión activa en la zona Z, se **excluyen** los ejercicios de carga alta (`_hi`) en Z y los de carga media (`_md`) pierden 2 puntos. Con gravedad "moderada" o "fuerte" se excluye también `_md`.
6. **Puntuación** (gana la mayor; en empate, el `rank` y después el nombre):
   - +3 si tiene fotogramas (los 60 con demo);
   - +1 si es compuesto en un hueco principal;
   - +4 si el objetivo es Fuerza, el hueco es principal y el ejercicio usa barra;
   - +1 si es máquina o polea en un hueco de aislamiento (hipertrofia/general);
   - −6 si ya salió en otro día del plan (da variedad entre el día A y el día A2).
7. **Series/reps por objetivo y papel:**

| Objetivo | Principal | Accesorio | Aislado | Cardio |
|---|---|---|---|---|
| Fuerza | 4×5, 180 s | 3×8, 120 s | 3×10, 75 s | — |
| Hipertrofia | 4×8, 120 s | 3×10, 90 s | 3×12, 60 s | — |
| Grasa / general | 3×10, 90 s | 3×12, 60 s | 2×15, 45 s | 10–20 min al final |

   Principiante: máximo 3 series. Ejercicios por tiempo: 30 s. La progresión sigue la regla actual (`PlanEngine`, +2,5 kg / +1 rep) y las descargas en las semanas 4 y 8.

8. **Cambio inteligente (pocos toques):** en cualquier ejercicio del plan, "CAMBIAR" muestra **3 alternativas** del mismo hueco, con el mismo resolvedor y excluyendo lo ya usado ese día. Un toque lo cambia solo hoy o en todo el plan (ya existe "solo hoy" en el registro de series; se añade "siempre"). Si se añade una lesión, se re-resuelven automáticamente los huecos afectados y se muestra el aviso F18-06 con DESHACER.

### 1.3 Plantillas de días (splits)
- **Cuerpo completo (A/B/C):** sentadilla · empuje_h · tirón_h · lateral · core / bisagra · empuje_v · tirón_v · unilateral · core / unilateral · empuje_h · tirón_h · curl_femoral · bíceps · tríceps
- **Torso/Pierna:** empuje_h · tirón_h · empuje_v · tirón_v · bíceps · tríceps / sentadilla · bisagra · unilateral · curl_femoral · gemelo · core
- **Empuje/Tirón/Pierna:** empuje_h · empuje_v · lateral · tríceps / tirón_v · tirón_h · lateral · bíceps / sentadilla · bisagra · curl_femoral · ext_cuadriceps · gemelo
- **Glúteo:** bisagra · glúteo · unilateral · curl_femoral · core / sentadilla · glúteo · ext_cuadriceps · gemelo · core
- Si hay más días que plantillas de día, se repite la rotación con variantes (A2, B2…), sacando ejercicios distintos gracias al −6.

## 2. Catálogo de 24 rutinas listas (generadas desde la biblioteca de 364)
Generadas con las reglas de 1.2 por `/workspace/p7c/gen.py`, usando los ids reales del seed v4. Formato: series×reps (o segundos). Cardio de 10–20 min al final de los planes de grasa/general.

### R01 · Inicio cuerpo completo 2 días
Objetivo: **Pérdida de grasa / general** · Nivel: **principiante** · Días: **2** · Equipo: **Gimnasio completo**

- **A:** Prensa de piernas 3×10; Press de banca con mancuernas 3×10; Remo con mancuerna 3×10; Face pull 2×15; Abdominales en polea 2×15; Bicicleta de aire 1×1200 s
- **B:** Peso muerto rumano con mancuernas 3×10; Press Arnold 3×10; Jalón al pecho 3×10; Zancadas con mancuernas 3×12; Abdominales (crunch) 2×15; Elíptica 1×1200 s

### R02 · Cuerpo completo 3 días
Objetivo: **Hipertrofia** · Nivel: **principiante** · Días: **3** · Equipo: **Gimnasio completo**

- **A:** Prensa de piernas 3×8; Press de banca con mancuernas 3×8; Remo con mancuerna 3×8; Face pull 3×12; Abdominales en polea 3×12
- **B:** Peso muerto rumano con mancuernas 3×8; Press Arnold 3×8; Jalón al pecho 3×8; Zancadas con mancuernas 3×10; Abdominales (crunch) 3×12
- **C:** Subida al cajón 3×10; Press inclinado con mancuernas 3×8; Remo invertido 3×8; Curl femoral 3×12; Curl de bíceps con barra 3×12; Extensión de tríceps en polea 3×12

### R03 · Fuerza base 3 días
Objetivo: **Fuerza** · Nivel: **principiante** · Días: **3** · Equipo: **Gimnasio completo**

- **A:** Zancada con barra 3×5; Press declinado con barra 3×5; Remo invertido 3×5; Face pull 3×10; Abdominales en polea 3×10
- **B:** Hip thrust 3×5; Press tras nuca (solo con buena movilidad) 3×5; Jalón al pecho 3×5; Zancadas con mancuernas 3×8; Abdominales (crunch) 3×10
- **C:** Subida al cajón 3×8; Press en el suelo con barra 3×5; Remo Meadows 3×5; Curl femoral 3×10; Curl de bíceps con barra 3×10; Extensión de tríceps sobre la cabeza 3×10

### R04 · Torso/Pierna 4 días
Objetivo: **Hipertrofia** · Nivel: **intermedio** · Días: **4** · Equipo: **Gimnasio completo**

- **Torso:** Press de banca con mancuernas 4×8; Remo con mancuerna 4×8; Press Arnold 4×8; Jalón al pecho 4×8; Curl de bíceps con barra 3×12; Extensión de tríceps en polea 3×12
- **Pierna:** Prensa de piernas 4×8; Peso muerto rumano con mancuernas 4×8; Zancadas con mancuernas 3×10; Curl femoral 3×12; Elevación de talones sentado 3×12; Abdominales en polea 3×12
- **Torso 2:** Press inclinado con mancuernas 4×8; Remo invertido 4×8; Press de hombros con mancuernas 4×8; Dominadas supinas 4×8; Curl martillo 3×12; Extensión de tríceps sobre la cabeza 3×12
- **Pierna 2:** Sentadilla goblet 4×8; Hip thrust 4×8; Subida al cajón 3×10; Curl femoral tumbado 3×12; Elevación de talones de pie 3×12; Abdominales (crunch) 3×12

### R05 · Fuerza Torso/Pierna 4 días
Objetivo: **Fuerza** · Nivel: **intermedio** · Días: **4** · Equipo: **Gimnasio completo**

- **Torso:** Press de banca 4×5; Remo invertido 4×5; Press militar 4×5; Jalón al pecho 4×5; Curl de bíceps con barra 3×10; Extensión de tríceps sobre la cabeza 3×10
- **Pierna:** Sentadilla trasera 4×5; Hip thrust 4×5; Zancadas con mancuernas 3×8; Curl femoral 3×10; Elevación de talones sentado 3×10; Abdominales en polea 3×10
- **Torso 2:** Press inclinado con barra 4×5; Remo con barra 4×5; Press tras nuca (solo con buena movilidad) 4×5; Dominadas supinas 4×5; Curl martillo 3×10; Press francés 3×10
- **Pierna 2:** Zancada con barra 4×5; Peso muerto rumano 4×5; Subida al cajón 3×8; Curl femoral en fitball 3×10; Elevación de talones de pie 3×10; Abdominales (crunch) 3×10

### R06 · Empuje/Tirón/Pierna 3 días
Objetivo: **Hipertrofia** · Nivel: **intermedio** · Días: **3** · Equipo: **Gimnasio completo**

- **Empuje:** Press de banca con mancuernas 4×8; Press Arnold 4×8; Face pull 3×12; Extensión de tríceps en polea 3×12
- **Tirón:** Jalón al pecho 4×8; Remo con mancuerna 4×8; Elevaciones laterales 3×12; Curl de bíceps con barra 3×12
- **Pierna:** Prensa de piernas 4×8; Peso muerto rumano con mancuernas 4×8; Curl femoral 3×12; Extensión de cuádriceps 3×12; Elevación de talones sentado 3×12

### R07 · Empuje/Tirón/Pierna 6 días
Objetivo: **Hipertrofia** · Nivel: **avanzado** · Días: **6** · Equipo: **Gimnasio completo**

- **Empuje:** Press de banca 4×8; Press Arnold 4×8; Face pull 3×12; Extensión de tríceps en polea 3×12
- **Tirón:** Dominadas supinas 4×8; Remo con barra 4×8; Elevaciones laterales 3×12; Curl de bíceps con barra 3×12
- **Pierna:** Prensa de piernas 4×8; Peso muerto rumano 4×8; Curl femoral 3×12; Extensión de cuádriceps 3×12; Elevación de talones sentado 3×12
- **Empuje 2:** Press de banca con mancuernas 4×8; Press militar 4×8; Pájaros (deltoide posterior) 3×12; Extensión de tríceps sobre la cabeza 3×12
- **Tirón 2:** Jalón al pecho 4×8; Remo con mancuerna 4×8; Elevación lateral en polea 3×12; Curl martillo 3×12
- **Pierna 2:** Zancadas con mancuernas 4×8; Peso muerto rumano con mancuernas 4×8; Curl femoral tumbado 3×12; Extensión de cuádriceps a una pierna 3×12; Elevación de talones de pie 3×12

### R08 · Fuerza avanzada 4 días
Objetivo: **Fuerza** · Nivel: **avanzado** · Días: **4** · Equipo: **Gimnasio completo**

- **Torso:** Press de banca 4×5; Remo con barra 4×5; Press militar 4×5; Dominadas supinas 4×5; Curl de bíceps con barra 3×10; Extensión de tríceps sobre la cabeza 3×10
- **Pierna:** Sentadilla trasera 4×5; Peso muerto rumano 4×5; Zancadas con mancuernas 3×8; Curl femoral 3×10; Elevación de talones sentado 3×10; Rueda abdominal 3×10
- **Torso 2:** Press inclinado con barra 4×5; Remo invertido 4×5; Press tras nuca (solo con buena movilidad) 4×5; Jalón al pecho 4×5; Curl martillo 3×10; Press francés 3×10
- **Pierna 2:** Zancada con barra 4×5; Buenos días 4×5; Sentadilla búlgara 3×8; Curl femoral en fitball 3×10; Elevación de talones de pie 3×10; Abdominales en polea 3×10

### R09 · Glúteo y pierna 3 días
Objetivo: **Hipertrofia** · Nivel: **intermedio** · Días: **3** · Equipo: **Gimnasio completo**

- **Glúteo/isquios:** Peso muerto rumano con mancuernas 4×8; Puente de glúteos 3×10; Zancadas con mancuernas 3×10; Curl femoral 3×12; Abdominales en polea 3×12
- **Cuádriceps/glúteo:** Prensa de piernas 4×8; Hip thrust 3×10; Extensión de cuádriceps 3×12; Elevación de talones sentado 3×12; Abdominales (crunch) 3×12
- **Glúteo/isquios 2:** Swing con kettlebell 4×8; Abducción de cadera en polea 3×10; Subida al cajón 3×10; Curl femoral tumbado 3×12; Plancha 3×30 s

### R10 · Quema y tonifica 3 días
Objetivo: **Pérdida de grasa / general** · Nivel: **principiante** · Días: **3** · Equipo: **Gimnasio completo**

- **A:** Prensa de piernas 3×10; Press de banca con mancuernas 3×10; Remo con mancuerna 3×10; Face pull 2×15; Abdominales en polea 2×15; Bicicleta de aire 1×1200 s
- **B:** Peso muerto rumano con mancuernas 3×10; Press Arnold 3×10; Jalón al pecho 3×10; Zancadas con mancuernas 3×12; Abdominales (crunch) 2×15; Elíptica 1×1200 s
- **C:** Subida al cajón 3×12; Press inclinado con mancuernas 3×10; Remo invertido 3×10; Curl femoral 2×15; Curl de bíceps con barra 2×15; Extensión de tríceps en polea 2×15; Bicicleta reclinada 1×1200 s

### R11 · Quema y tonifica 4 días
Objetivo: **Pérdida de grasa / general** · Nivel: **intermedio** · Días: **4** · Equipo: **Gimnasio completo**

- **Torso:** Press de banca con mancuernas 3×10; Remo con mancuerna 3×10; Press Arnold 3×10; Jalón al pecho 3×10; Curl de bíceps con barra 2×15; Extensión de tríceps en polea 2×15; Bicicleta de aire 1×1200 s
- **Pierna:** Prensa de piernas 3×10; Peso muerto rumano con mancuernas 3×10; Zancadas con mancuernas 3×12; Curl femoral 2×15; Elevación de talones sentado 2×15; Abdominales en polea 2×15; Elíptica 1×1200 s
- **Torso 2:** Press inclinado con mancuernas 3×10; Remo invertido 3×10; Press de hombros con mancuernas 3×10; Dominadas supinas 3×10; Curl martillo 2×15; Extensión de tríceps sobre la cabeza 2×15; Bicicleta reclinada 1×1200 s
- **Pierna 2:** Sentadilla goblet 3×10; Hip thrust 3×10; Subida al cajón 3×12; Curl femoral tumbado 2×15; Elevación de talones de pie 2×15; Abdominales (crunch) 2×15; Remo ergómetro 1×1200 s

### R12 · Mancuernas cuerpo completo 3 días
Objetivo: **Hipertrofia** · Nivel: **principiante** · Días: **3** · Equipo: **Mancuernas**

- **A:** Zancadas con mancuernas 3×8; Press de banca con mancuernas 3×8; Remo con mancuerna 3×8; Elevaciones laterales 3×12; Abdominales (crunch) 3×12
- **B:** Peso muerto rumano con mancuernas 3×8; Press Arnold 3×8; Jalón con banda 3×8; Subida al cajón 3×10; Plancha 3×30 s
- **C:** Zancadas caminando 3×10; Press inclinado con mancuernas 3×8; Remo australiano pies elevados 3×8; Curl femoral en fitball 3×12; Curl martillo 3×12; Extensión de tríceps sobre la cabeza 3×12

### R13 · Mancuernas Torso/Pierna 4 días
Objetivo: **Hipertrofia** · Nivel: **intermedio** · Días: **4** · Equipo: **Mancuernas**

- **Torso:** Press de banca con mancuernas 4×8; Remo con mancuerna 4×8; Press Arnold 4×8; Jalón con banda 4×8; Curl martillo 3×12; Extensión de tríceps sobre la cabeza 3×12
- **Pierna:** Zancadas con mancuernas 4×8; Peso muerto rumano con mancuernas 4×8; Subida al cajón 3×10; Curl femoral en fitball 3×12; Elevación de talones sin peso 3×12; Abdominales (crunch) 3×12
- **Torso 2:** Press inclinado con mancuernas 4×8; Remo australiano pies elevados 4×8; Press de hombros con mancuernas 4×8; Jalón con banda 4×8; Curl con banda 3×12; Patada de tríceps 3×12
- **Pierna 2:** Sentadilla goblet 4×8; Puente de glúteos 4×8; Zancadas caminando 3×10; Curl femoral con banda 3×12; Gemelo a una pierna con mancuerna 3×12; Plancha 3×30 s

### R14 · Mancuernas fuerza 3 días
Objetivo: **Fuerza** · Nivel: **intermedio** · Días: **3** · Equipo: **Mancuernas**

- **A:** Zancadas con mancuernas 4×5; Press de banca con mancuernas 4×5; Remo con mancuerna 4×5; Elevaciones laterales 3×10; Abdominales (crunch) 3×10
- **B:** Peso muerto rumano con mancuernas 4×5; Press Arnold 4×5; Jalón con banda 4×5; Subida al cajón 3×8; Plancha 3×30 s
- **C:** Zancadas caminando 3×8; Press inclinado con mancuernas 4×5; Remo australiano pies elevados 4×5; Curl femoral en fitball 3×10; Curl martillo 3×10; Extensión de tríceps sobre la cabeza 3×10

### R15 · Mancuernas quema grasa 3 días
Objetivo: **Pérdida de grasa / general** · Nivel: **principiante** · Días: **3** · Equipo: **Mancuernas**

- **A:** Zancadas con mancuernas 3×10; Press de banca con mancuernas 3×10; Remo con mancuerna 3×10; Elevaciones laterales 2×15; Abdominales (crunch) 2×15; Cuerdas de batalla 1×1200 s
- **B:** Peso muerto rumano con mancuernas 3×10; Press Arnold 3×10; Jalón con banda 3×10; Subida al cajón 3×12; Plancha 2×30 s; Rodillas altas 1×1200 s
- **C:** Zancadas caminando 3×12; Press inclinado con mancuernas 3×10; Remo australiano pies elevados 3×10; Curl femoral en fitball 2×15; Curl martillo 2×15; Extensión de tríceps sobre la cabeza 2×15; Saltar la cuerda 1×1200 s

### R16 · Casa sin equipo 3 días
Objetivo: **Pérdida de grasa / general** · Nivel: **principiante** · Días: **3** · Equipo: **Casa**

- **A:** Sentadilla con banda 3×10; Flexiones 3×10; Remo australiano pies elevados 3×10; Elevación lateral con banda 2×15; Abdominales (crunch) 2×15; Cuerdas de batalla 1×1200 s
- **B:** Puente de glúteos 3×10; Flexiones pike 3×10; Jalón con banda 3×10; Plancha 2×30 s; Rodillas altas 1×1200 s
- **C:** Flexiones arquero 3×10; Remo con banda 3×10; Curl femoral en fitball 2×15; Curl con banda 2×15; Extensión de tríceps con banda 2×15; Saltar la cuerda 1×1200 s

### R17 · Casa calistenia 4 días
Objetivo: **Hipertrofia** · Nivel: **intermedio** · Días: **4** · Equipo: **Casa**

- **Torso:** Flexiones 4×8; Remo australiano pies elevados 4×8; Flexiones pike 4×8; Dominadas supinas 4×8; Curl con banda 3×12; Extensión de tríceps con banda 3×12
- **Pierna:** Sentadilla con banda 4×8; Puente de glúteos 4×8; Curl femoral en fitball 3×12; Elevación de talones sin peso 3×12; Abdominales (crunch) 3×12
- **Torso 2:** Flexiones arquero 4×8; Remo con banda 4×8; Flexiones pica 4×8; Jalón con banda 4×8; Curl con banda 3×12; Flexiones diamante 3×12
- **Pierna 2:** Sentadilla sin peso 4×8; Puente de glúteo con banda 4×8; Curl femoral con banda 3×12; Bajada excéntrica de gemelo 3×12; Plancha 3×30 s

### R18 · Casa glúteo 3 días
Objetivo: **Pérdida de grasa / general** · Nivel: **principiante** · Días: **3** · Equipo: **Casa**

- **Glúteo/isquios:** Puente de glúteos 3×10; Puente de glúteo con banda 3×12; Curl femoral en fitball 2×15; Abdominales (crunch) 2×15; Cuerdas de batalla 1×1200 s
- **Cuádriceps/glúteo:** Sentadilla con banda 3×10; Caminata lateral con banda 3×30 s; Extensión terminal de rodilla con banda 2×15; Elevación de talones sin peso 2×15; Plancha 2×30 s; Rodillas altas 1×1200 s
- **Glúteo/isquios 2:** Puente de glúteo a una pierna 3×10; Almeja 3×12; Curl femoral con banda 2×15; Pallof con banda 2×15; Saltar la cuerda 1×1200 s

### R19 · Rodilla cuidada 3 días
Objetivo: **Hipertrofia** · Nivel: **principiante** · Días: **3** · Equipo: **Gimnasio completo** · Lesión: **rodilla**

- **A:** Prensa de piernas 3×8; Press de banca con mancuernas 3×8; Remo con mancuerna 3×8; Face pull 3×12; Abdominales en polea 3×12
- **B:** Peso muerto rumano con mancuernas 3×8; Press Arnold 3×8; Jalón al pecho 3×8; Zancada goblet con kettlebell 3×10; Abdominales (crunch) 3×12
- **C:** Zancada hacia atrás 3×10; Press inclinado con mancuernas 3×8; Remo invertido 3×8; Curl femoral 3×12; Curl de bíceps con barra 3×12; Extensión de tríceps en polea 3×12

### R20 · Rodilla cuidada Torso/Pierna 4 días
Objetivo: **Hipertrofia** · Nivel: **intermedio** · Días: **4** · Equipo: **Gimnasio completo** · Lesión: **rodilla**

- **Torso:** Press de banca con mancuernas 4×8; Remo con mancuerna 4×8; Press Arnold 4×8; Jalón al pecho 4×8; Curl de bíceps con barra 3×12; Extensión de tríceps en polea 3×12
- **Pierna:** Prensa de piernas 4×8; Peso muerto rumano con mancuernas 4×8; Zancada goblet con kettlebell 3×10; Curl femoral 3×12; Elevación de talones sentado 3×12; Abdominales en polea 3×12
- **Torso 2:** Press inclinado con mancuernas 4×8; Remo invertido 4×8; Press de hombros con mancuernas 4×8; Dominadas supinas 4×8; Curl martillo 3×12; Extensión de tríceps sobre la cabeza 3×12
- **Pierna 2:** Sentadilla española 4×8; Hip thrust 4×8; Zancada hacia atrás 3×10; Curl femoral de pie unilateral 3×12; Elevación de talones de pie 3×12; Abdominales (crunch) 3×12

### R21 · Hombro cuidado 3 días
Objetivo: **Hipertrofia** · Nivel: **principiante** · Días: **3** · Equipo: **Gimnasio completo** · Lesión: **hombro**

- **A:** Prensa de piernas 3×8; Press de banca con mancuernas 3×8; Remo con mancuerna 3×8; Face pull 3×12; Abdominales en polea 3×12
- **B:** Peso muerto rumano con mancuernas 3×8; Cargada y press con kettlebell 3×8; Jalón al pecho 3×8; Zancadas con mancuernas 3×10; Abdominales (crunch) 3×12
- **C:** Subida al cajón 3×10; Press inclinado con mancuernas 3×8; Remo invertido 3×8; Curl femoral 3×12; Curl de bíceps con barra 3×12; Extensión de tríceps en polea 3×12

### R22 · Hombro cuidado 4 días
Objetivo: **Pérdida de grasa / general** · Nivel: **intermedio** · Días: **4** · Equipo: **Gimnasio completo** · Lesión: **hombro**

- **Torso:** Press de banca con mancuernas 3×10; Remo con mancuerna 3×10; Cargada y press con kettlebell 3×10; Jalón al pecho 3×10; Curl de bíceps con barra 2×15; Extensión de tríceps en polea 2×15; Bicicleta de aire 1×1200 s
- **Pierna:** Prensa de piernas 3×10; Peso muerto rumano con mancuernas 3×10; Zancadas con mancuernas 3×12; Curl femoral 2×15; Elevación de talones sentado 2×15; Abdominales en polea 2×15; Elíptica 1×1200 s
- **Torso 2:** Press inclinado con mancuernas 3×10; Remo invertido 3×10; Press landmine 3×10; Jalón supino 3×10; Curl martillo 2×15; Press francés 2×15; Bicicleta reclinada 1×1200 s
- **Pierna 2:** Sentadilla goblet 3×10; Hip thrust 3×10; Subida al cajón 3×12; Curl femoral tumbado 2×15; Elevación de talones de pie 2×15; Abdominales (crunch) 2×15; Remo ergómetro 1×1200 s

### R23 · Espalda baja cuidada 3 días
Objetivo: **Hipertrofia** · Nivel: **principiante** · Días: **3** · Equipo: **Gimnasio completo** · Lesión: **lumbar**

- **A:** Zancadas con mancuernas 3×8; Press de banca con mancuernas 3×8; Remo con mancuerna 3×8; Face pull 3×12; Abdominales en polea 3×12
- **B:** Hip thrust 3×8; Press Arnold 3×8; Jalón al pecho 3×8; Subida al cajón 3×10; Abdominales (crunch) 3×12
- **C:** Zancadas caminando 3×10; Press inclinado con mancuernas 3×8; Remo invertido 3×8; Curl femoral 3×12; Curl de bíceps con barra 3×12; Extensión de tríceps en polea 3×12

### R24 · Espalda baja cuidada en casa 3 días
Objetivo: **Pérdida de grasa / general** · Nivel: **principiante** · Días: **3** · Equipo: **Casa** · Lesión: **lumbar**

- **A:** Sentadilla con banda 3×10; Flexiones 3×10; Remo australiano pies elevados 3×10; Elevación lateral con banda 2×15; Abdominales (crunch) 2×15; Cuerdas de batalla 1×1200 s
- **B:** Puente de glúteos 3×10; Flexiones pike 3×10; Jalón con banda 3×10; Plancha 2×30 s; Rodillas altas 1×1200 s
- **C:** Flexiones arquero 3×10; Remo con banda 3×10; Curl femoral en fitball 2×15; Curl con banda 2×15; Extensión de tríceps con banda 2×15; Saltar la cuerda 1×1200 s

### Revisión manual pendiente (lo que mostró el generador)
- **Rodilla:** salen zancadas y subidas al cajón, que tienen carga media en rodilla. Propuesta: con lesión de rodilla, excluir también `_md` en los huecos de pierna (quedarían prensa, sentadilla española, curl femoral, hip thrust).
- **Hombro:** sale el press con kettlebell o el landmine en empuje vertical. Propuesta: con lesión de hombro, quitar el hueco de empuje vertical y poner otro lateral o un face pull.
- **Casa principiante:** aparecen flexiones arquero (avanzadas). Revisar la dificultad de 6–8 ejercicios de calistenia en el seed.
- **Dato a corregir:** "Dominada asistida en máquina" está marcada como barra fija en el seed (debe ser máquina).
- En fuerza con gimnasio, sentadilla trasera, peso muerto y press de banca deberían ser fijos (rank 1), no depender de la puntuación.

## 3. Flujo UX (mínimo de toques)
**Entrada:** botón "ARMAR MI PLAN" en Entrenos › Planes y en Hoy cuando no hay plan activo.

1. **Una sola pantalla de resumen (F11-10 nueva):** "Tu plan" con 4 chips ya rellenados desde el perfil:
   - Objetivo (del onboarding);
   - Nivel (del onboarding);
   - Días/semana (del onboarding, 2–6);
   - Equipo (nuevo; por defecto **Gimnasio completo**).

   Las lesiones activas se muestran como etiqueta ("Cuidando: rodilla") sin preguntar.
   - Tocar un chip abre una hoja corta de 3–5 opciones; cada cambio es un toque y regenera la vista previa al momento.
2. **Vista previa:** la semana tipo (días con nombre y 4–6 ejercicios cada uno), con el botón **EMPEZAR PLAN**.
   - Camino feliz: **2 toques** (ARMAR → EMPEZAR).
   - Cambiar algo: +2 toques (chip → opción).
3. **Cambiar un ejercicio:** en la vista previa o en el detalle del día, "⇄" abre 3 alternativas, que se eligen con 1 toque.
4. **Alternativa:** pestaña "Catálogo" con las 24 rutinas, filtradas por los mismos 4 chips. Las que no encajan con tus lesiones se marcan, como ya hace F18-06.
5. **Hoy:** sin cambios de diseño. Muestra la sesión del plan, como ahora. Si el plan cambió algún ejercicio por una lesión nueva, aparece un aviso de una línea con DESHACER.
6. **Onboarding:** se añade **una sola pregunta**, "¿Dónde entrenas?" (Gimnasio / Mancuernas / Casa), después de los días. Al terminar, se ofrece el plan generado con un toque.

**Por defecto:** gimnasio, 3 días, nivel y objetivo del perfil. Descanso entre series según el objetivo. 8 semanas con descargas en 4 y 8. Nada de formularios largos: nunca más de una decisión por pantalla.

## 4. Riesgos
- **Migración de BD (v7 → v8):**
  - Añadir `equipment_profile` es seguro (columna con valor por defecto).
  - Los planes ya inscritos se mantienen como están (no se re-resuelven).
  - Hay que probarlo con un test de migración, como en 7A.
- **Seed v5:** añadir `pattern` y `rank` a 364 ejercicios. Un error de etiquetado produce rutinas raras; se mitiga con tests de catálogo (todo hueco de cada split debe tener ≥ 3 candidatos con cada equipo y lesión).
- **Fidelidad a Figma:**
  - F11-10 (Tu plan), la hoja de chips, la hoja de 3 alternativas y la pregunta del onboarding **no existen en Figma**. Hay que diseñarlas antes de programar.
  - Usar los componentes actuales: chips, SqCard, SqButton.
  - Respetar "nunca días verdes sobre fondo verde" y no cambiar el encabezado del Perfil.
- **Calidad de rutinas:** una puntuación automática puede elegir combinaciones poco naturales. Se mitiga fijando `rank 1` en los básicos y con una revisión manual de Miller sobre las 24 rutinas.
- **Rendimiento:** resolver un plan son unos 30 huecos × 364 ejercicios en memoria, menos de 10 ms. Sin riesgo.
- **Goldens:** cambiarán F11-* y el onboarding; habrá que regenerarlos.
- **Lesiones:** son reglas de carga, no consejo médico. Se mantiene el aviso actual de consultar a un profesional.

## 5. Esfuerzo estimado
| Subfase | Contenido | Esfuerzo |
|---|---|---|
| 7C.0 | Diseño Figma: F11-10, hojas de chips y de alternativas, pregunta de onboarding | 1–2 días (Miller/diseño) |
| 7C.1 | Seed v5: `pattern`/`rank` en 364 ejercicios + tests de cobertura de huecos | 1 día |
| 7C.2 | Resolvedor puro en Dart (`PlanBuilder`) + tests TDD (equipo, nivel, lesión, variedad) | 1 día |
| 7C.3 | Migración v8 (`equipment_profile`) + pregunta en el onboarding + test de migración | 0,5 día |
| 7C.4 | Pantalla "Tu plan", vista previa, EMPEZAR con el `enroll` actual, cambio con 3 alternativas | 1,5–2 días |
| 7C.5 | Catálogo de 24 planes (sustituye a los 3 actuales sin perder inscripciones) + goldens + APK | 1 día |
| **Total** | | **≈ 5–7 días de desarrollo + diseño** |
