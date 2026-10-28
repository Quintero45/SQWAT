"""Genera los sonidos originales de SQWAT (WAV mono 22,05 kHz, 16 bit). Sin samples de terceros.

set_done: dos notas ascendentes · rest_done: triple pitido suave ·
tap: clic corto del CTA · pr: fanfarria corta (arpegio mayor + acorde). Todos con fundido para no "clicar".
"""
import math, struct, wave, os

SR = 22050
OUT = os.path.join(os.path.dirname(__file__), '..', 'assets', 'sounds')


def tone(freq, dur, vol=0.5, attack=0.005, release=0.06, harm=(1.0, 0.25, 0.08)):
    n = int(SR * dur); out = []
    for i in range(n):
        t = i / SR
        env = min(1, t / attack) * min(1, (dur - t) / release)
        s = sum(a * math.sin(2 * math.pi * freq * (k + 1) * t) for k, a in enumerate(harm))
        out.append(vol * env * s / sum(harm))
    return out


def silence(d): return [0.0] * int(SR * d)


def mix(*tracks):
    n = max(len(t) for t in tracks)
    return [sum(t[i] for t in tracks if i < len(t)) / len(tracks) * 1.6 for i in range(n)]


def save(name, samples):
    os.makedirs(OUT, exist_ok=True)
    with wave.open(f'{OUT}/{name}.wav', 'w') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR)
        w.writeframes(b''.join(struct.pack('<h', int(max(-1, min(1, s)) * 32000)) for s in samples))


save('set_done', tone(660, 0.07, 0.5) + tone(990, 0.14, 0.5))
save('rest_done', tone(880, 0.09) + silence(0.07) + tone(880, 0.09) + silence(0.07) + tone(1320, 0.22))
c, e, g, c2 = 523.25, 659.25, 783.99, 1046.5
save('pr', tone(c, 0.09) + tone(e, 0.09) + tone(g, 0.09) +
     mix(tone(c2, 0.5, release=0.35), tone(g, 0.5, release=0.35), tone(e, 0.5, release=0.35)))
save('tap', tone(1200, 0.035, 0.35, attack=0.002, release=0.025))  # CTA principal
for f in sorted(os.listdir(OUT)):
    print(f, os.path.getsize(f'{OUT}/{f}'), 'bytes')
