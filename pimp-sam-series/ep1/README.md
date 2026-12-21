# Pimp Sam, Episode 1: Sam's intro (draft)

`ep1-sam-intro-draft.mp4`: 18.3s, vertical 1080x1920 @30fps. Captions carry the script; no voiceover yet.

| Time | Shot (clips/) | Caption |
|---|---|---|
| 0–2s | 1-neon (1.0–3.0s) | — |
| 2–5s | 2-wide, crop pans toward Sam | WHAT'S UP, IT'S PIMP SAM. |
| 5–8s | 3-closeup | MAYOR OF MACKSVILLE. / (NOT THE MAYOR.) |
| 8–13s | 4-medium | RULE #1: NEVER LET 'EM SEE YOU SWEAT. / THAT'S WHY THE COAT GOT FUR. / KEEPS THE SWEAT HIDDEN. |
| 13–15.3s | 5-cane (tap at ~14.96s) | — |
| 15.3–18.3s | title card pop over blurred last frame | — |

Rebuild: `./src/build.sh && ./src/mix.sh`. Audio: the clips' own voice audio, over `assets/theme-instrumental.mp3` (lyrics removed with UVR-MDX-NET-Inst_HQ_3 via audio-separator) at low level, plus noise-free SFX from `src/sfx.py`.
To add the VO: add it as another input in `src/mix.sh`, duck the theme under it, and retime the captions in `src/build.sh` to the read.
