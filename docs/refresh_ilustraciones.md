# Refrescar ilustraciones de ejercicios (Fase 7B)

Las ilustraciones viven en `assets/exercises/illus/` con el nombre
`<id_del_ejercicio>_<n>.webp` (n = 1, 2 o 3; 720x900, WebP <= 45 KB).
`_1` es el inicio del movimiento, `_2` el final y `_3` (opcional) un cuadro extra.
La app las anima en bucle `_1 -> _2 (-> _3)` con fundido (widget `ExerciseMotion`)
y usa `_1` como miniatura en la biblioteca (`ExerciseThumb`).

## Reemplazar imagenes corregidas (mismos nombres)

1. Copia los `.webp` nuevos encima de los existentes en `assets/exercises/illus/`
   (mismo nombre = reemplazo directo; no hay que tocar codigo).
2. Si cambio la CANTIDAD de cuadros de un ejercicio (agregaste `_2`/`_3` o
   borraste alguno), regenera el mapa:
   ```powershell
   python tool\gen_illustrations.py
   ```
   Esto reescribe `lib/features/library/data/exercise_illustrations.g.dart` y
   falla (exit 1) si algun ejercicio del seed se queda sin imagen.
   Correrlo siempre es seguro.
3. Verifica:
   ```powershell
   flutter analyze
   flutter test test/features/library
   $env:SQWAT_SHOTS='1'; flutter test test/screens/screens_test.dart --plain-name F05
   ```
   Si F05-01 / F05-06 / F05-11 fallan solo por las imagenes nuevas, actualiza esos goldens:
   `flutter test test/screens/screens_test.dart --update-goldens --plain-name "F05-01 biblioteca"` (igual con "F05-06 ficha" y "F05-11 ficha").
4. Commit local (sin push) y compila el APK.

## Notas
- Los cuadros sueltos `wide_pushup` y `glute_bridge_single` solo tienen `_2`; el mapa lo
  refleja (`[2]`). Si llega un `_1`, basta copiarlo y regenerar el mapa.
- Los SVG viejos (`assets/exercises/<id>/frameN.svg`) se conservan solo para las
  tarjetas de errores comunes de la pestana Tecnica.
