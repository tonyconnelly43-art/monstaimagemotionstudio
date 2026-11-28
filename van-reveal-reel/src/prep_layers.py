"""Build-step layers for the wrap reveal. The final frame always shows the untouched
Apex image; these are temporary in-between layers only.
- wrap-mask.png: where the Apex van differs from the blank van (the painted area)
- color.png:     the Apex image heavily blurred inside that mask = just the colour blocks"""
from pathlib import Path
import numpy as np
from PIL import Image, ImageFilter
from scipy import ndimage
root = Path(__file__).resolve().parent.parent / 'assets'
A = np.array(Image.open(root / 'van-b-apex.webp').convert('RGBA')).astype(np.float32)
B = np.array(Image.open(root / 'van-blank.webp').convert('RGBA')).astype(np.float32)
d = np.abs(A[..., :3] - B[..., :3]).max(2)
m = ndimage.binary_closing(d > 30, iterations=4); m = ndimage.binary_fill_holes(m) & (A[..., 3] > 200)
m = ndimage.binary_opening(m, iterations=2)
mask = Image.fromarray((m * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.2))
mask.save(root / 'wrap-mask.png')
# colour-only layer: normalised blur of the Apex pixels inside the mask
mf = np.array(mask).astype(np.float32) / 255
num = ndimage.gaussian_filter(A[..., :3] * mf[..., None], (75, 75, 0)); den = ndimage.gaussian_filter(mf, 75)[..., None] + 1e-4
col = np.dstack([np.clip(num / den, 0, 255), mf * 255]).astype(np.uint8)
Image.fromarray(col).save(root / 'color.png')
print('mask coverage', round(float(m.mean()), 3))
