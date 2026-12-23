"""Clean (noise-free) cane tap and title hit for Sam Says #4 (open whoosh-free pop at 0.15)."""
import numpy as np, wave
from pathlib import Path
SR = 48000; DUR = 14.8; out = np.zeros(int(DUR * SR))
def add(sig, at, g=1.0): i = int(at * SR); out[i:i + len(sig)] += sig[:len(out) - i] * g
def tt(d): return np.arange(int(d * SR)) / SR
t = tt(0.25)   # cane tap: wooden knock (two damped tones + a short click)
tap = (np.sin(2*np.pi*190*t)*np.exp(-t*38) + 0.6*np.sin(2*np.pi*520*t)*np.exp(-t*70) + 0.4*np.sin(2*np.pi*1900*t)*np.exp(-t*300))
add(tap, 11.36, 0.9)
t = tt(1.2)    # title hit: soft sub drop + bright chime
add(np.sin(2*np.pi*np.cumsum(45 + 70*np.exp(-t*9))/SR)*np.exp(-t*3.5), 11.73, 0.8)
for i, f in enumerate([1318.5, 1760, 2637]): add(np.sin(2*np.pi*f*t)*np.exp(-t*4)*0.12, 11.76 + i*0.05)
t = tt(0.5)   # SAM SAYS pop: short bright two-note chime
add((np.sin(2*np.pi*880*t)+0.6*np.sin(2*np.pi*1320*t))*np.exp(-t*9)*0.25, 0.15)
pcm = (np.stack([out, out], 1) * 32767 * 0.9).clip(-32767, 32767).astype('<i2')
with wave.open(str(Path(__file__).resolve().parent.parent / 'build/sfx.wav'), 'wb') as w:
    w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR); w.writeframes(pcm.tobytes())
print('sfx written')
