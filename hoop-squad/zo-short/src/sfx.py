"""Clean (noise-free) SFX for the Zo short: caption/bubble pops, hero riser, swat impact."""
import numpy as np, wave
from pathlib import Path
SR = 48000; DUR = 9.2; out = np.zeros(int(DUR * SR))
def tt(d): return np.arange(int(d * SR)) / SR
def add(sig, at, g=1.0): i = int(at * SR); out[i:i + len(sig)] += sig[:len(out) - i] * g
def pop(f0=500, f1=1100, d=0.12):
    t = tt(d); return np.sin(2 * np.pi * np.cumsum(f0 + (f1 - f0) * t / d) / SR) * np.exp(-t * 30)
add(pop(400, 900), 0.12, 0.35)                     # caption slides in
for i in range(3): add(pop(700, 760, 0.06), 0.30 + i * 0.12, 0.18)   # caption lines tick in
add(pop(), 1.75, 0.45); add(pop(), 3.72, 0.45)       # speech bubbles
t = tt(0.9)                                          # hero freeze: rising shimmer
add(sum(np.sin(2 * np.pi * np.cumsum(f * (1 + 1.2 * t / 0.9)) / SR) for f in (330, 495, 660)) * np.clip(t / 0.1, 0, 1) * np.clip((0.9 - t) / 0.15, 0, 1) * 0.1, 6.25)
t = tt(0.06); add(np.sin(2 * np.pi * 1800 * t) * np.exp(-t * 80), 6.25, 0.3)   # freeze "ting"
t = tt(1.4)                                          # SWAT impact: sub drop + slap + ring
add(np.sin(2 * np.pi * np.cumsum(40 + 110 * np.exp(-t * 14)) / SR) * np.exp(-t * 3.2), 7.40, 0.95)
t2 = tt(0.12); add((np.sin(2 * np.pi * 260 * t2) + 0.6 * np.sin(2 * np.pi * 780 * t2) + 0.3 * np.sin(2 * np.pi * 2300 * t2)) * np.exp(-t2 * 45), 7.40, 0.6)
for i, f in enumerate((1318.5, 1975.5)): add(np.sin(2 * np.pi * f * tt(0.8)) * np.exp(-tt(0.8) * 5) * 0.12, 7.45 + i * 0.05)
pcm = (np.stack([out, out], 1) * 32767 * 0.8).clip(-32767, 32767).astype('<i2')
with wave.open(str(Path(__file__).resolve().parent.parent / 'build/sfx.wav'), 'wb') as w:
    w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR); w.writeframes(pcm.tobytes())
print('sfx written')
