"""Music bed + sound effects for Heaven HQ (timings match src/assemble.sh) -> build/audio.wav.
Music: warm C-Am-F-G progression at 100 bpm (pad + plucked arpeggio), light drums join on the dive.
SFX: dashboard beeps, alarm, leap swish, superhero flying sound (assets/superhero-flying.mp3, 8.0–17.2s), landing, wrench clicks, AC spin-up,
thumbs-up ting, card flip + choir 'ahh', end-card halo shimmer."""
import wave, numpy as np
from pathlib import Path
SR, DUR = 48000, 29.47
N = int(SR * DUR); rng = np.random.default_rng(3)
mus, fx = np.zeros(N), np.zeros(N)
def tt(d): return np.arange(int(d * SR)) / SR
def add(buf, sig, at, g=1.0):
    i = int(at * SR); j = min(N, i + len(sig))
    if j > i: buf[i:j] += sig[:j - i] * g
def lp(x, k):
    y = np.empty_like(x); a = 0.0
    for i, v in enumerate(x): a += k * (v - a); y[i] = a
    return y
def note(f, d, kind='pad'):
    t = tt(d)
    if kind == 'pad':
        s = sum(np.sin(2 * np.pi * f * m * t + p) / m for m, p in [(1, 0), (2, 1), (3, 2)]) * (1 + 0.003 * np.sin(2 * np.pi * 5 * t))
        return s * np.clip(t / 0.5, 0, 1) * np.clip((d - t) / 0.6, 0, 1) * 0.12
    # plucked (karplus-strong)
    n = int(SR / f); buf = rng.standard_normal(n) * 0.5; out = np.zeros(len(t))
    for i in range(len(t)):
        out[i] = buf[i % n]; buf[i % n] = 0.5 * (buf[i % n] + buf[(i + 1) % n]) * 0.996
    return out * 0.5
BPM = 100; B = 60 / BPM; BAR = 4 * B
CH = [[261.6, 329.6, 392.0, 493.9], [220.0, 261.6, 329.6, 392.0], [174.6, 220.0, 261.6, 329.6], [196.0, 246.9, 293.7, 392.0]]
bar = 0; t0 = 0.0
while t0 < DUR:
    ch = CH[bar % 4]
    for f in ch[:3]: add(mus, note(f / 2, BAR + 0.6), t0)
    for i in range(8):                                        # eighth-note arpeggio
        f = ch[[0, 1, 2, 3, 2, 1, 2, 3][i]] * 2
        add(mus, note(f, 0.7, 'pluck'), t0 + i * B / 2, 0.16 if t0 > 8.5 else 0.11)
    if 9.0 <= t0 < 24.0:                                      # light drums from the dive to the restore
        for i in range(4):
            d = tt(0.35); add(mus, np.sin(2 * np.pi * np.cumsum(50 + 100 * np.exp(-d * 25)) / SR) * np.exp(-d * 9) * 0.5, t0 + i * B)
            h = tt(0.06); add(mus, np.diff(rng.standard_normal(len(h) + 1)) * np.exp(-h * 70) * 0.06, t0 + i * B + B / 2)
        for i in (1, 3):
            s = tt(0.2); add(mus, lp(rng.standard_normal(len(s)), 0.25) * np.exp(-s * 18) * 0.12, t0 + i * B)
    bar += 1; t0 += BAR
# --- SFX ---
def beep(f, d, g=0.25): t = tt(d); return np.sin(2 * np.pi * f * t) * np.clip(t / 0.005, 0, 1) * np.clip((d - t) / 0.02, 0, 1) * g
def whoosh(d, up=True):
    x = rng.standard_normal(int(d * SR)); y = np.zeros_like(x); a = 0.0; n = len(x)
    for i in range(n): k = 0.004 + 0.05 * (i / n if up else 1 - i / n); a += k * (x[i] - a); y[i] = a
    e = np.sin(np.pi * np.linspace(0, 1, n)) ** 1.5; return y * e * 4.5
for i, f in enumerate([880, 1175, 988]): add(fx, beep(f, 0.07, 0.12), 3.75 + i * 0.12)            # dashboard UI blips
for i in range(5): add(fx, beep(784, 0.14) + 0, 4.75 + i * 0.36); add(fx, beep(622, 0.14), 4.93 + i * 0.36)   # alarm
add(fx, whoosh(0.45), 7.45, 0.3)                                                                   # leap out of chair
# into the dive / wind / burst out: the supplied superhero flying sound (assets/superhero-flying.mp3)
import subprocess
_raw = subprocess.run(['ffmpeg', '-loglevel', 'error', '-i', str(Path(__file__).resolve().parent.parent / 'assets/superhero-flying.mp3'), '-ac', '1', '-ar', str(SR), '-f', 's16le', '-'], capture_output=True, check=True).stdout
fly = np.frombuffer(_raw, np.int16).astype(float) / 32768
fly = fly[:int(9.2 * SR)]; ft = np.arange(len(fly)) / SR
fly *= np.clip(ft / 0.3, 0, 1) * np.clip((9.2 - ft) / 0.8, 0, 1)
add(fx, fly / np.abs(fly).max(), 8.0, 0.5)
for f, at in [(1568, 13.1), (2093, 13.22)]: add(fx, beep(f, 0.6, 0.08) * np.exp(-tt(0.6) * 5), at)
d = tt(0.5); add(fx, np.sin(2 * np.pi * np.cumsum(60 + 80 * np.exp(-d * 20)) / SR) * np.exp(-d * 9) * 0.6, 16.9)  # landing
for at in (17.25, 17.55, 17.85, 18.15):                                                              # wrench ratchet
    c = tt(0.05); add(fx, (lp(rng.standard_normal(len(c)), 0.3) * np.exp(-c * 300) + np.sin(2 * np.pi * 3200 * c) * np.exp(-c * 200) * 0.5) * 0.5, at)
h = tt(3.5); hum = (np.sin(2 * np.pi * 60 * h) * 0.5 + lp(rng.standard_normal(len(h)), 0.03) * 1.2) * np.clip(h / 0.8, 0, 1) * np.clip((3.5 - h) / 0.5, 0, 1)
add(fx, hum, 18.8, 0.18)                                                                            # AC spins up
t = tt(1.2); add(fx, (np.sin(2 * np.pi * 2637 * t) + 0.5 * np.sin(2 * np.pi * 3951 * t)) * np.exp(-t * 4) * 0.12, 19.65)   # thumbs-up ting
add(fx, whoosh(0.3), 22.3, 0.35)                                                                    # card flip
c = tt(2.2)                                                                                          # choir "ahh": formant-ish chord
choir = sum(np.sin(2 * np.pi * f * c) * (1 + 0.3 * np.sin(2 * np.pi * 730 / f * c)) for f in [523.3, 659.3, 784.0, 1046.5])
add(fx, choir * np.clip(c / 0.15, 0, 1) * np.exp(-c * 1.2) * 0.06, 22.55)
for i, f in enumerate([1318.5, 1568, 2093]): add(fx, beep(f, 0.8, 0.07) * np.exp(-tt(0.8) * 4), 22.6 + i * 0.07)
add(fx, whoosh(0.5), 24.6, 0.35)                                                                    # into end card
for i, f in enumerate([1046.5, 1318.5, 1568, 2093, 2637]): add(fx, beep(f, 1.0, 0.05) * np.exp(-tt(1.0) * 3), 25.85 + i * 0.06)   # halo shimmer
mus *= np.clip((DUR - np.arange(N) / SR) / 1.2, 0, 1); mus *= np.clip((np.arange(N) / SR) / 0.4, 0, 1)
out = mus * 0.75 + fx
out = out / np.abs(out).max() * 0.85
pcm = (np.stack([out, out], 1) * 32767).astype('<i2')
with wave.open(str(Path(__file__).resolve().parent.parent / 'build/audio.wav'), 'wb') as wv:
    wv.setnchannels(2); wv.setsampwidth(2); wv.setframerate(SR); wv.writeframes(pcm.tobytes())
print('audio written')
