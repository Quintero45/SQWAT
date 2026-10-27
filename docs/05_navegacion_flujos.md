# 05 · Navegación y flujos

## 1. Barra inferior (StatefulShellRoute, conserva el estado por tab)

| Tab | Ruta raíz | Pantalla |
|---|---|---|
| Hoy | `/hoy` | F02-05 / F02-01 / F02-02 / F02-04 según el día |
| Entrenos | `/entrenos` | F03-06 Mi semana (planificador) |
| Progreso | `/progreso` | F06-01 |
| Logros | `/logros` | F08-01 |
| Perfil | `/perfil` | F09-01 |

Pantallas sin barra (pantalla completa): onboarding, logger, modo gimnasio, compartir, sheets.

## 2. Mapa de rutas (go_router)
```
/splash                                  F01-01
/onboarding/{bienvenida|objetivo|nivel|nombre|notificaciones}   F01-02…06
/hoy                                     F02-01/02/04/05
/hoy/herramientas                        F12-01  (/1rm F12-02 · /discos F12-03 · /calentamiento F12-04)
/entrenos                                F03-06 (vacío F03-07)
/entrenos/rutinas                        F03-02 (vacío F03-01)
/entrenos/rutinas/nueva                  F03-08 Constructor  (sheet selector F03-09/10, F03-12)
/entrenos/rutinas/:id                    F03-03  (/editar F03-08 · /resumen F03-13)
/entrenos/plantillas                     F03-05
/entrenos/planes                         F11-01  (/:id F11-02 · /activo F11-03)
/biblioteca                              F05-01 (filtros sheet F05-02)
/biblioteca/nuevo                        F05-04
/biblioteca/:exId?tab=resumen|demo|tecnica|musculos|historial   F05-05…18, F05-03
/entreno/:sessionId                      F04-01 (superserie F04-04, notas F04-05, terminar F04-06)
/entreno/:sessionId/descanso             F04-03
/entreno/:sessionId/gym                  F13-01/06 (descanso F13-02, bloqueo F13-03, discos F13-04, ajustes F13-05)
/entreno/:sessionId/resumen              F04-02
/compartir/sesion/:sessionId             F14-01 (opciones F14-02, hoja F14-03)
/compartir/logro/:achId                  F14-04
/compartir/racha                         F14-05
/progreso/prs | /calendario | /historial | /historial/:sessionId     F06-03…05
/progreso/cuerpo/{peso|medidas|fotos}    F07-01…03
/progreso/recuperacion                   F15-01 (sueño F15-02, descarga F15-03, vacío F15-04)
/logros/racha                            F08-02  (modal F08-03 sobre cualquier ruta)
/perfil/tema | /copia | /notificaciones  F09-02, F09-03 (F10-05), F16-04
/error                                   F10-01
```
Deep links (widgets y notificaciones): `sqwat://entreno/hoy` (crea sesión y abre logger), `sqwat://hoy`, `sqwat://logros/racha`, `sqwat://compartir/sesion/:id`.
Guardas: si `onboarding_done=false` → `/onboarding`; si hay sesión en curso → banner "Continuar" en Hoy.

## 3. Flujos clave con conteo de toques

| # | Flujo | Toques | Detalle |
|---|---|---|---|
| 1 | Empezar el entreno de hoy | **1** | Hoy · EMPEZAR → logger (desde widget 4×2: 1) |
| 2 | Registrar una serie | **1** | ✓ con peso/reps prellenados (modo gimnasio: HECHO) |
| 3 | Crear rutina desde cero | **5 + 1 por ejercicio extra** | FAB Crear rápido (1) → Añadir ejercicios (2) → marcar (3) → AÑADIR N (4) → GUARDAR (5) |
| 4 | Rutina desde plantilla | **1–2** | Planificador vacío: plantilla (1); desde Plantillas: plantilla → USAR (2) |
| 5 | Asignar rutina a un día | 2 | día → rutina |
| 6 | Copiar rutina a otros días | 3 + 1 por día | menú → Copiar a días → chips → LISTO |
| 7 | Borrar rutina | 2 | menú → Eliminar (snackbar DESHACER, sin diálogo) |
| 8 | Añadir ejercicio a rutina desde la ficha | 2 | + → rutina |
| 9 | Empezar un plan | 2 | plan → EMPEZAR PLAN |
| 10 | Compartir entreno | 2 | COMPARTIR → destino |
| 11 | Check-in de sueño/energía | 1 | chip en el hub de recuperación |
| 12 | Cambiar preset de notificaciones | 1 | Pocas / Normales / Todas |
| 13 | Terminar entreno | 1–2 | Terminar (+ confirmar solo si hay series pendientes) |

Flujos completos de pantalla a pantalla: `../prototype/FLOWS.md` (1–26).
