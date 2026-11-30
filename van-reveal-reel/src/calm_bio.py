"""Lowers the pitch of "bio" (1.80-2.27s in VO line 5) by 2 semitones with short crossfades,
so it no longer jumps above the rest of the read (peak ~309 Hz -> ~276 Hz).
Writes assets/vo/5-brand-review-bio-calmer.wav, used by src/mix_vo.sh."""
import librosa, numpy as np, soundfile as sf
from pathlib import Path
V = Path(__file__).resolve().parent.parent / 'assets/vo'
y, sr = librosa.load(V / '5-brand-review.mp3', sr=44100)
a, b = int(1.80 * sr), int(2.27 * sr); seg = y[a:b]
sh = librosa.effects.pitch_shift(seg, sr=sr, n_steps=-2.0)
f = int(0.03 * sr); w = np.ones(len(seg)); w[:f] = np.linspace(0, 1, f); w[-f:] = np.linspace(1, 0, f)
y[a:b] = seg * (1 - w) + sh * w
sf.write(V / '5-brand-review-bio-calmer.wav', y, sr)
