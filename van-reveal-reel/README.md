# Blank van to branded van: vertical reel

`van-reveal-reel.mp4`: 1080x1920, 30fps, 17s. For an organic Reel and a Facebook ad.

| Time | Scene |
|---|---|
| 0–3s | Plain white van, grey and flat, slow push-in · "THIS VAN / IS INVISIBLE." |
| 3–4.6s | "SAME VAN. / REAL BRAND." |
| 4.6–7.7s | Wrap builds: COLOR sweep (4.6), MARK (5.75), NAME (6.45), MESSAGE (7.15), each with a shake, flash and label |
| 8.0s | Red flash · "SAME VAN. / NOW THEY / REMEMBER YOU." · van drives off right (10.2) |
| 12–17s | End card (held 5s): Monsta lock-up (smaller icon + mascot, bigger wordmark; `src/make_lockup.py`), "Free 10-minute brand review", "Link in bio" |

The blank and Apex images share one template, so they line up pixel for pixel. The COLOR step uses a temporary layer (`assets/color.png`: the Apex colour fields blurred, built by `src/prep_layers.py`); MARK/NAME/MESSAGE wipe in the untouched Apex pixels; from 7.7s the Apex image is shown exactly as supplied. "CONCEPT" tag top-left (y 262). Key text between y 250 and 1520.

**VO (Lyan, ElevenLabs):** five clips in `assets/vo/`, placed by `src/mix_vo.sh`: line 1 at 0.15s, line 2 at 3.0s, "Color. Mark. Name. Message." split into single words landing on each build hit (4.6 / 5.75 / 6.45 / 7.15s), line 4 at 9.0s, line 5 at 12.6s. Music sits under the voice. Retime visuals via `T` and `CAPTIONS` in `src/reel.html`.

```
node src/render.mjs build/video_only.mp4 30
./src/mix_vo.sh
```
