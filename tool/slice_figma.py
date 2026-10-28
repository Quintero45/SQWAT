"""Recorta iconos y gráficos de los SVG exportados de Figma (texto ya en contornos).

Uso: python3 tool/slice_figma.py  (lee /workspace/brand/sqwat/figma_import)
Los iconos salen a assets/icons/<nombre>.svg con trazo blanco (se recolorean en Flutter).
"""
import glob, os, re, sys

SRC = sys.argv[1] if len(sys.argv) > 1 else '/workspace/brand/sqwat/figma_import'
OUT = os.path.join(os.path.dirname(__file__), '..', 'assets', 'icons')


def group_body(s, start):
    depth, j = 1, start
    while depth:
        a, b = s.find('<g', j), s.find('</g>', j)
        if a != -1 and a < b:
            depth, j = depth + 1, a + 2
        else:
            depth, j = depth - 1, b + 4
    return s[start:j - 4]


def main():
    os.makedirs(OUT, exist_ok=True)
    seen = {}
    files = [f'{SRC}/components/11_iconos_24.svg'] + sorted(glob.glob(f'{SRC}/screens/**/*.svg', recursive=True))
    for f in files:
        s = open(f, encoding='utf-8').read()
        for m in re.finditer(r'<g id="Icon/([a-z\-]+)(?: \d+)?" transform="[^"]*">', s):
            name = m.group(1)
            if name in seen:
                continue
            body = group_body(s, m.end())
            body = re.sub(r'(stroke|fill)="#(?!none)[0-9A-Fa-f]{6}"', r'\1="#FFFFFF"', body)
            seen[name] = f
            with open(f'{OUT}/{name}.svg', 'w', encoding='utf-8') as o:
                o.write('<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" '
                        f'viewBox="0 0 24 24">{body}</svg>')
    for n, f in sorted(seen.items()):
        print(f'{n:14s} <- {os.path.relpath(f, SRC)}')




def element_at(s, start):
    """Devuelve el elemento completo (con hijos si es <g>) que empieza en `start`."""
    tag = re.match(r'<(\w+)', s[start:]).group(1)
    if tag == 'g':
        gt = s.find('>', start) + 1
        return s[start:gt] + group_body(s, gt) + '</g>'
    return s[start:s.find('>', start) + 1]


def slice_graphics():
    """Gráficos sueltos (no iconos): fondo de bienvenida, mapas musculares, asa de arrastre."""
    out = os.path.join(os.path.dirname(__file__), '..', 'assets', 'figma')
    os.makedirs(out, exist_ok=True)
    scr = f'{SRC}/screens'

    def write(name, vb, body):
        with open(f'{out}/{name}.svg', 'w', encoding='utf-8') as o:
            w, h = vb.split()[2:]
            o.write(f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="{vb}">{body}</svg>')
        print(f'{name:22s} viewBox={vb}')

    # F01-02: banda Volt + wordmark sangrado + símbolo.
    s = open(f'{scr}/01_onboarding/F01-02 Bienvenida.svg', encoding='utf-8').read()
    a = s.find('<polygon points="0,420 390,330')
    b = s.find('<g id="Logo/Symbol 2"')
    write('welcome_hero', '0 330 390 370', s[a:b] + element_at(s, b))

    # F05-08/13/17: mapa muscular frontal y trasero con músculos resaltados.
    for code, name in [('F05-08 Sentadilla', 'squat_back'), ('F05-13 Press de banca', 'bench_press'),
                       ('F05-17 Peso muerto', 'deadlift')]:
        s = open(f'{scr}/05_biblioteca/{code} Musculos.svg', encoding='utf-8').read()
        f = element_at(s, re.search(r'<g id="BodyMap/front[^"]*"', s).start())
        k = element_at(s, re.search(r'<g id="BodyMap/back[^"]*"', s).start())
        r = re.search(r'<g id="BodyMaps[^"]*"><rect x="([\d.]+)" y="([\d.]+)" width="([\d.]+)" height="([\d.]+)"', s)
        vb = ' '.join(r.groups())
        write(f'body_{name}', vb, f + k)
        if name == 'squat_back':  # base neutra: todo en ink-500
            base = re.sub(r'(fill|stroke)="#(?:C6FF3D|B6FF00|8DBF1A|4FB884|0F4D30)"', r'\1="#3A5444"', f + k)
            write('body_base', vb, base)

    # F03-08: asa de arrastre (3 barras).
    s = open(f'{scr}/03_rutinas/F03-08 Constructor de rutina.svg', encoding='utf-8').read()
    write('drag_handle', '36 262 16 25', element_at(s, s.find('<g id="Handle"')))


if __name__ == '__main__':
    main()
    slice_graphics()


def bbox_of(body, w=390, h=844, pad=0):
    """Caja envolvente real (renderizando con cairosvg) para recortar el viewBox."""
    import io
    import cairosvg
    from PIL import Image
    svg = f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">{body}</svg>'
    png = cairosvg.svg2png(bytestring=svg.encode(), scale=2)
    box = Image.open(io.BytesIO(png)).getbbox()
    x0, y0, x1, y1 = [v / 2 for v in box]
    return f'{x0 - pad:.1f} {y0 - pad:.1f} {x1 - x0 + 2 * pad:.1f} {y1 - y0 + 2 * pad:.1f}'


def slice_auto():
    out = os.path.join(os.path.dirname(__file__), '..', 'assets', 'figma')
    scr = f'{SRC}/screens'
    jobs = [
        ('01_onboarding/F01-06 Permiso de notificaciones', 'Illustration/Notif', 'ill_notifications'),
        ('02_hoy/F02-02 Dia de descanso', 'Illustration/Rest', 'ill_rest_day'),
        ('03_rutinas/F03-01 Vacio rutinas', 'Illustration', 'ill_empty_workouts'),
        ('06_progreso/F06-02 Vacio PRs', 'Illustration 2', 'ill_empty_prs'),
        ('10_estados/F10-01 Error', 'Illustration/Error', 'ill_error'),
        ('10_estados/F10-04 Sin almacenamiento', 'Illustration/Storage', 'ill_storage'),
        ('05_biblioteca/F05-06 Sentadilla Demostracion', 'Demo/Stage', 'demo_squat_back'),
        ('05_biblioteca/F05-11 Press de banca Demostracion', 'Demo/Stage 2', 'demo_bench_press'),
        ('05_biblioteca/F05-15 Peso muerto Demostracion', 'Demo/Stage 3', 'demo_deadlift'),
        ('01_onboarding/F01-02 Bienvenida', 'Logo/Symbol 2', 'logo_mark'),
    ]
    for f, gid, name in jobs:
        s = open(f'{scr}/{f}.svg', encoding='utf-8').read()
        i = s.find(f'<g id="{gid}"')
        if i < 0:
            print('FALTA', f, gid); continue
        body = element_at(s, i)
        vb = bbox_of(body)
        if name == 'logo_mark':  # recolorable desde Flutter
            body = body.replace('fill="#070B09"', 'fill="#FFFFFF"')
        w, h = vb.split()[2:]
        with open(f'{out}/{name}.svg', 'w', encoding='utf-8') as o:
            o.write(f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="{vb}">{body}</svg>')
        print(f'{name:22s} viewBox={vb}')


if __name__ == '__main__':
    slice_auto()
