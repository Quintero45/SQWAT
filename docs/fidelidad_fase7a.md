# Fidelidad · Fase 7A (0.7.0+9)

## Qué se pidió y qué se entregó
| Pedido | Estado |
|---|---|
| Biblioteca muy completa (350–450) | **364 ejercicios** (60 + 151 bloque A + 153 bloque B), seedVersion 3 → 4 |
| Ficha completa en español | Cada ejercicio: descripción, para qué sirve, 4 pasos, beneficios, 3 errores con "por qué" y corrección, respiración |
| 13 músculos existentes, % que suman 100 | Sí (test de catálogo) |
| Equipo y tipo de registro | Sí; equipos nuevos **cardio** y **banda** (chips con el estilo actual) |
| Zonas de lesión por ejercicio | Mapa `exerciseZoneLoad7a` con los 304 nuevos (los de rehabilitación sin carga) |
| Carga del seed sin fallar por choque de nombres | El ejercicio propio que choca recibe slug `… mio` (o `… mio 2`); conserva id, nombre, favoritos e historial |
| Nadie crea ejercicios | Quitado "CREAR …" de Biblioteca y del selector de rutina; los propios existentes se conservan |
| Filtro por equipo con todo el equipo | Ya funcionaba (`contains`); se añadió test |
| Sin ilustraciones nuevas | Demo muestra el muñeco con músculos cuando no hay fotogramas |
| Cardio | Sin récords ni 1RM, sin volumen (kg 0), peso 0,25 en recuperación |
| Estilo de Biblioteca | Sin rediseño |

## Reparto
Músculo principal: cuádriceps 59, hombros 46, dorsales 44, pecho 40, abdomen 33, glúteos 31, bíceps 29, tríceps 20, isquios 19, pantorrillas 17, trapecio 12, lumbar 8, aductores 6.
Equipo: máquina 76, peso corporal 74, mancuerna 65, barra 49, polea 48, banco 38, cardio 21, banda 19, kettlebell 13, barra fija 12, rack 10, paralelas 3.

## Desviaciones
- El filtro por equipo ya miraba todo el equipo; solo se añadió el test (la auditoría decía lo contrario).
- Fichas generadas por patrón de movimiento (plantillas revisadas), con descripción y propósito propios de cada ejercicio; textos más genéricos que las 60 fichas originales.
- 304 ejercicios sin fotogramas: Demo usa el muñeco (sin huecos ni errores).
- Equipos nuevos `cardio` y `banda`. Oblicuos → abdomen, antebrazo → bíceps (se mantienen 13 músculos).
- La importación CSV (Strong/Hevy) sigue creando un ejercicio propio solo si el nombre no existe, para no perder historial importado; no es creación desde la UI.
- Alternativas de cambio: desempate por equipo compartido (con 364 ejercicios había empates).
- Nombres en inglés del bloque B generados desde el id.
