"""Clean (noise-free) cane tap and title hit for Sam Says #7 (open whoosh-free pop at 0.15)."""
import numpy as np, wave
from pathlib import Path
SR = 48000; DUR = 15.0; out = np.zeros(int(DUR * SR))
def add(sig, at, g=1.0): i = int(at * SR); out[i:i + len(sig)] += sig[:len(out) - i] * g
def tt(d): return np.arange(int(d * SR)) / SR
t = tt(0.25)   # cane tap: wooden knock (two damped tones + a short click)
tap = (np.sin(2*np.pi*190*t)*np.exp(-t*38) + 0.6*np.sin(2*np.pi*520*t)*np.exp(-t*70) + 0.4*np.sin(2*np.pi*1900*t)*np.exp(-t*300))
add(tap, 11.56, 0.9)
t = tt(1.2)    # title hit: soft sub drop + bright chime
add(np.sin(2*np.pi*np.cumsum(45 + 70*np.exp(-t*9))/SR)*np.exp(-t*3.5), 11.93, 0.8)
for i, f in enumerate([1318.5, 1760, 2637]): add(np.sin(2*np.pi*f*t)*np.exp(-t*4)*0.12, 11.96 + i*0.05)
t = tt(0.5)   # SAM SAYS pop: short bright two-note chime
add((np.sin(2*np.pi*880*t)+0.6*np.sin(2*np.pi*1320*t))*np.exp(-t*9)*0.25, 0.15)
# cash register over the B-word (medium clip 1.32s -> 1.6 + 1.32): drawer clacks + bell 'ching' (tonal, no noise)
reg = 2.92
for k, f in enumerate([2400, 3100]):
    x = tt(0.05); add(np.sin(2*np.pi*f*x)*np.exp(-x*160)*0.35, reg + k*0.045)
x = tt(0.9)
bell = sum(a*np.sin(2*np.pi*f*x)*np.exp(-x*d) for f, a, d in [(2637, 0.5, 4.5), (3951, 0.35, 6), (5274, 0.2, 9), (6890, 0.12, 12)])
add(bell*0.5, reg + 0.1)
x = tt(0.12); add(np.sin(2*np.pi*140*x)*np.exp(-x*40)*0.4, reg + 0.1)   # drawer thunk
pcm = (np.stack([out, out], 1) * 32767 * 0.9).clip(-32767, 32767).astype('<i2')
with wave.open(str(Path(__file__).resolve().parent.parent / 'build/sfx.wav'), 'wb') as w:
    w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR); w.writeframes(pcm.tobytes())
print('sfx written')
