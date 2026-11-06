"""Regenera lib/features/library/data/exercise_illustrations.g.dart a partir de
los .webp en assets/exercises/illus/ (<id>_<n>.webp, n = 1..3) y valida que
cada ejercicio del seed tenga al menos un cuadro.

Uso:  python tool/gen_illustrations.py
"""
import json, pathlib, re, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
ILLUS = ROOT / 'assets' / 'exercises' / 'illus'
OUT = ROOT / 'lib' / 'features' / 'library' / 'data' / 'exercise_illustrations.g.dart'
seed = json.loads((ROOT / 'assets' / 'seed' / 'seed_v1.json').read_text(encoding='utf-8'))
ids = [e['id'] for e in seed['exercises']]

frames = {}
for f in ILLUS.glob('*.webp'):
    m = re.fullmatch(r'(.+)_([123])\.webp', f.name)
    if not m:
        print('Ignorado (nombre no valido):', f.name)
        continue
    frames.setdefault(m[1], []).append(int(m[2]))

missing = [i for i in ids if i not in frames]
extra = sorted(set(frames) - set(ids))
lines = [
    '// GENERADO por tool/gen_illustrations.py - no editar a mano.',
    '// Cuadros disponibles por ejercicio en assets/exercises/illus/<id>_<n>.webp.',
    '',
    'const Map<String, List<int>> kExerciseIllustrationFrames = {',
]
for i in ids:
    if i in frames:
        lines.append(f"  '{i}': [{', '.join(map(str, sorted(frames[i])))}],")
lines.append('};\n')
OUT.write_text('\n'.join(lines), encoding='utf-8', newline='\n')
print(f'{len(ids) - len(missing)}/{len(ids)} ejercicios con imagen; escrito {OUT.relative_to(ROOT)}')
if extra:
    print('Archivos sin ejercicio en el seed:', extra)
if missing:
    print('SIN imagen:', missing)
    sys.exit(1)
