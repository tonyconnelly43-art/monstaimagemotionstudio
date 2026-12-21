# Hoop Squad: "Zo" short (draft, up to the block)

`zo-short-draft.mp4`: 9.2s, vertical 1080x1920 @30fps, built in the limited-animation style from `../STYLE-GUIDE.md`.

| Time | Shot | Effects |
|---|---|---|
| 0–1.3s | Scoreboard clip as a comic panel | "REC CENTER. 3RD QUARTER. TIED GAME." caption box slides in |
| 1.3–3.4s | Defensive stance (16:9 clip as a panel) | "NOT IN MY HOUSE." bubble pops |
| 3.4–5.7s | Guarding close-up (full screen) | "YOU'RE NOT GETTING PAST ME." bubble |
| 5.7–6.25s | Block clip: the reach | — |
| 6.25–7.15s | Hero freeze: Zo cutout over purple speed lines | flash in, shimmer riser |
| 7.15–9.2s | Block clip: the swat (impact at 7.40s), hold, fade | white flash, shake, "SWAT!" slam with starburst; the 808 drop hits on the swat |

Block clip is used only up to 1.65s (after ~1.75s the generator changes her jersey lettering).
Rebuild: extract frames (see `src/make.sh` notes in chat history: `build/f/s1..s4` at 30fps), then `./src/make.sh`.
The hero cutout `assets/zo-hero-cutout.png` was made with rembg (isnet-anime) and hand-cleaned. The basketball is redrawn in code in the hero freeze and over the block clip from its frame 19 on (the generated ball had her hand melted into it), following a hand-tracked path (`BALL` in `src/short.html`).
