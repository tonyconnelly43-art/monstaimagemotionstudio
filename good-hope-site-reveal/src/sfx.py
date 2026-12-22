"""Clean tonal sound effects (no noise): pops on each slam, a low hit on the big moments."""
import numpy as np, soundfile as sf
SR = 48000; D = 29.0; out = np.zeros(int(SR * D))
def add(t, sig): i = int(t * SR); out[i:i + len(sig)] += sig[:len(out) - i]
def tt(d): return np.arange(int(d * SR)) / SR
def pop(f=900, g=0.25): x = tt(0.09); return g * np.sin(2 * np.pi * f * x * (1 - x * 3)) * np.exp(-x * 45)
def hit(g=0.7): x = tt(0.6); return g * np.sin(2 * np.pi * (90 * np.exp(-x * 4) + 40) * x) * np.exp(-x * 6)
def ding(f=1320, g=0.18): x = tt(0.8); return g * (np.sin(2 * np.pi * f * x) + 0.4 * np.sin(2 * np.pi * f * 2 * x)) * np.exp(-x * 5)
for t in [0.1, 0.45, 0.8]: add(t, pop(700))
add(2.8, hit()); add(3.6, ding(1180))
for i in range(6): add(3.6 + i * 1.5, pop(1000 + i * 60, 0.2))
for t in [12.65, 14.8, 17.45, 19.45]: add(t, hit(0.5))
for i in range(4): add(14.95 + i * 0.18 + 0.75, ding(1400 + i * 120, 0.1))
add(18.1, ding(1500, 0.15))
for t in [21.65, 22.0, 22.35, 22.5]: add(t, pop(800, 0.22))
add(24.0, hit(0.6)); add(24.5, ding(1320))
sf.write('build/sfx.wav', np.clip(out, -1, 1), SR); print('sfx written')
