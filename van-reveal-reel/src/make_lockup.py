"""End-card lock-up: icon + mascot leaning on it (smaller), wordmark below (bigger)."""
from pathlib import Path
from PIL import Image, ImageFilter
A = Path(__file__).resolve().parent.parent / 'assets'
def trim(n):
    im = Image.open(A / f'{n}.webp').convert('RGBA'); return im.crop(im.getchannel('A').point(lambda v: 255 if v > 20 else 0).getbbox())
icon, word, m = trim('monsta-icon'), trim('monsta-wordmark'), trim('mascot')
a = m.getchannel('A').filter(ImageFilter.MaxFilter(15)).filter(ImageFilter.GaussianBlur(1))
k = Image.new('RGBA', m.size, (255, 255, 255, 0)); k.putalpha(a); k.alpha_composite(m)
ih = 560; iw = int(icon.width * ih / icon.height); icon = icon.resize((iw, ih), Image.LANCZOS)
mh = int(ih * 1.24); mw = int(k.width * mh / k.height); k = k.resize((mw, mh), Image.LANCZOS)
grp = iw + int(mw * 0.62)
ww = int(grp * 1.45); wh = int(word.height * ww / word.width); word = word.resize((ww, wh), Image.LANCZOS)
cw = max(grp, ww) + 40; ch = mh + 30 + wh + 20
c = Image.new('RGBA', (cw, ch), (0, 0, 0, 0)); x0 = (cw - grp) // 2
c.alpha_composite(icon, (x0, mh - ih - 25)); c.alpha_composite(k, (x0 + iw - int(mw * 0.38), 0))
c.alpha_composite(word, ((cw - ww) // 2, mh + 30))
c.save(A / 'monsta-lockup.png'); print(c.size)
