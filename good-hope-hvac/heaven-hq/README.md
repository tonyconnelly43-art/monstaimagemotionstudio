# Good Hope: A Day in Heaven HQ

`heaven-hq-16x9.mp4` (1920x1080) and `heaven-hq-9x16.mp4` (1080x1920), 30fps, 29.5s, -15.5 LUFS.

| Time | Shot | Source |
|---|---|---|
| 0–3.6s | Angel sipping coffee at his cloud desk | AI clip `clips/1-coffee.mp4` |
| 3.6–6.6s | Dashboard: one house goes red, "AC DOWN · 98°" | AI clip `clips/2-dashboard.mp4` |
| 6.6–9.0s | He leaps out of the chair | AI clip `clips/3-leaves-desk.mp4` (white flash out) |
| 9.0–17.0s | Dive through the cloud tunnel into the neighborhood | AI clip `clips/4-dive.mp4` (white flash in) |
| 17.0–22.0s | Fixing the unit, thumbs-up | AI clip `clips/5-fix.mp4` |
| 22.0–24.8s | Back on the dashboard: red card flips to green "72° ✓ COMFORT RESTORED", halo ping | code: `../src/kit.html?scene=restored` (built on the dashboard clip's last frame; red glow recoloured green in `assets/dash-last-green.png`) |
| 24.8–29.5s | End card: clouds part, logo, phone + website (no angel — he is the star of the clips) | code: `../src/kit.html?scene=endlogo` |

AI clips are 1280x720 24fps, upscaled to 1080p/30fps. Vertical version: each clip in a large frame over a blurred copy of itself; end card is native vertical.

Sound (`src/audio.py`, all synthesized): warm C–Am–F–G music bed at 100 bpm with light drums from the dive to the restore; dashboard blips, alarm, leap swish, dive whoosh + wind, landing thump, wrench ratchet, AC spin-up, thumbs-up ting, card flip + choir "ahh", halo shimmer. No voiceover yet; the music leaves room for one.

```
cd .. && SCENE=restored FORMAT=h node src/render.mjs heaven-hq/build/restored-h.mp4 30
SCENE=endlogo FORMAT=h node src/render.mjs heaven-hq/build/endlogo-h.mp4 30
SCENE=endlogo FORMAT=v node src/render.mjs heaven-hq/build/endlogo-v.mp4 30
cd heaven-hq && ./src/assemble.sh && python3 src/audio.py   # then mux (see git history / previous commands)
```
