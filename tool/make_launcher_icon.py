"""Genera el icono del launcher Android: W en Volt sobre Ink.

Adaptativo (108dp, logo de 44dp dentro de la zona segura de 66dp) + monocromo +
PNG heredados cuadrado/redondo de 48dp. Uso: python3 tool/make_launcher_icon.py
"""
from PIL import Image, ImageDraw

VOLT = (198, 255, 61, 255)
INK = (7, 11, 9, 255)
R = 'android/app/src/main/res'
src = Image.open('assets/brand/sqwat_adaptive_foreground_1024.png').convert('RGBA')
A = src.split()[3].crop(src.split()[3].getbbox())


def logo(px):
    w, h = A.size
    s = px / max(w, h)
    return A.resize((round(w * s), round(h * s)), Image.LANCZOS)


def tinted(mask, col):
    layer = Image.new('RGBA', mask.size, col)
    layer.putalpha(mask)
    return layer


for d, k in dict(mdpi=1, hdpi=1.5, xhdpi=2, xxhdpi=3, xxxhdpi=4).items():
    fg = round(108 * k)
    L = logo(round(44 * k))
    for name, col in [('ic_launcher_foreground', VOLT), ('ic_launcher_monochrome', (255,) * 4)]:
        im = Image.new('RGBA', (fg, fg), (0, 0, 0, 0))
        im.alpha_composite(tinted(L, col), ((fg - L.width) // 2, (fg - L.height) // 2))
        im.save(f'{R}/drawable-{d}/{name}.png')
    s = round(48 * k)
    L2 = logo(round(30 * k))
    for name, rnd in [('ic_launcher', False), ('ic_launcher_round', True)]:
        base = Image.new('RGBA', (s, s), (0, 0, 0, 0))
        m = Image.new('L', (s, s), 0)
        dr = ImageDraw.Draw(m)
        if rnd:
            dr.ellipse((0, 0, s - 1, s - 1), fill=255)
        else:
            dr.rounded_rectangle((0, 0, s - 1, s - 1), radius=round(10 * k), fill=255)
        base.paste(Image.new('RGBA', (s, s), INK), (0, 0), m)
        base.alpha_composite(tinted(L2, VOLT), ((s - L2.width) // 2, (s - L2.height) // 2))
        base.save(f'{R}/mipmap-{d}/{name}.png')
