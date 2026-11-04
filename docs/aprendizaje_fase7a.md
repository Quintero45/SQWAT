# Aprendizaje · Fase 7A

- **Seed versionado:** `SeedLoader` compara `seedVersion` (4) con `app_meta.seed_version` y hace upsert en una transacción. Subir la versión basta para que los usuarios reciban los ejercicios nuevos sin perder favoritos.
- **Choque de `UNIQUE(slug)`:** antes de cada upsert, `_freeSlug` busca otra fila con el mismo slug y le pone uno libre. Así la transacción nunca aborta y el ejercicio propio conserva su id (y por tanto su historial).
- **Generar contenido con plantillas:** 304 fichas salen de patrones de movimiento (sentadilla, remo, curl, cardio, rehab…). Los tests de catálogo vigilan lo que una plantilla podría romper: ids/slugs/nombres únicos, % = 100, `highlight` como lista.
- **Un test de widget encontró un bug real:** la plantilla de rehab tenía `highlight` como texto y la pestaña Técnica fallaba con un cast. Por eso el catálogo ahora comprueba el tipo.
- **Cardio como equipo:** marcar `cardio` en `equipment` permite tratarlo distinto (sin PR/1RM/volumen, 0,25 en recuperación) sin cambiar el esquema de la BD.

## Checklist de pruebas para Miller
1. Instala el APK encima de la versión anterior (no desinstales). Abre la app: tus rutinas, historial y favoritos siguen ahí.
2. Biblioteca: arriba debe decir **364 ejercicios**.
3. Busca "hack", "péndulo", "polea", "banda", "kettlebell", "cinta": aparecen resultados.
4. Filtra por equipo **Banco** y por **Cardio** y **Banda elástica**: los chips se ven igual que los demás.
5. Busca algo que no existe ("zzz"): sale "Nada con ese nombre" y **no** aparece botón CREAR.
6. En una rutina, "Añadir ejercicio": tampoco aparece CREAR.
7. Abre "Sentadilla hack (máquina)": Resumen, Demo (muñeco con músculos marcados), Técnica y Músculos sin errores.
8. Abre "Correr en cinta" y regístralo en un entreno: no salta récord ni 1RM; el volumen del resumen no sube.
9. Abre "Contracción isométrica de cuádriceps" (rehabilitación): ficha completa y sin errores.
10. Con una lesión de rodilla activa, en un ejercicio nuevo de pierna (p. ej. Sentadilla péndulo) aparece el aviso de carga.
11. Si tenías un ejercicio propio, sigue en la biblioteca con su historial.
12. Revisa que ningún día verde salga sobre fondo verde y que el encabezado del Perfil no cambió.
