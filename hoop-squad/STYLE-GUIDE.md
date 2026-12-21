# Hoop Squad: game-action style guide ("limited animation")

Built from a frame-by-frame study of a 31-second reference clip (a TV soccer cartoon). This guide copies the **technique only**. No characters, art or story from the reference are used.

## What the reference actually does

- **Short shots:** most last 1–2.5 seconds, with a cut roughly every 1.5 seconds. No shot shows a whole play; a play is told in 4–6 quick shots.
- **One or two movers per shot.** Everyone else is a held pose, often frozen mid-stride. The crowd is a static texture that never moves.
- **The ball does the work.** It's often huge in the foreground with strong foreshortening, it flies on clean arcs, and it carries the sense of speed.
- **The signature effect is the speed-line background.** For the biggest moments (the shot, the strike, a player's "power" moment), the stadium disappears and the character or ball sits in front of a flat background of horizontal streaking color lines (cool blue for shots, green when charging). The character barely moves, and the streaking lines give the speed.
- **Shot types it rotates through:**
  1. **Extreme low angle or foreground:** a shoe, leg or ball fills the front of the frame while the action happens behind it.
  2. **Reaction close-up:** one face, a held expression (determined, smirk, shocked), with a slow push-in or a tiny head turn.
  3. **Wide action:** small figures, one clean motion (a kick, dive or leap), with the background still.
  4. **Speed-line "hero" shot:** a character or ball over streaking lines.
  5. **Behind-the-net or rim view:** the ball hitting the net from the goal's side.
  6. **Celebration wide:** one player running at the camera with arms out, teammates trotting behind.
  7. **Establishing aerial** of the arena, nearly still, used between moments.
- **Camera:** mostly locked off. Moves are quick pushes, whip pans or a short tilt to follow the ball. A fast darken or fade sometimes bridges shots.
- **Contact moments get a flash:** a white impact flare where foot meets ball, and motion smears on the ball.

## Rules for our prompts

1. **One shot per generation, one main action per shot.** Name the one or two characters who move. Say outright that everyone else holds still.
2. **Say "the crowd and background stay still."**
3. **Make the ball the star:** give its path (arc or straight line), its speed and its effect (motion blur, a streak trail, backspin).
4. **Keep the camera simple:** locked-off, or one move (a quick push-in, or a tilt to follow the ball).
5. **Generate about 5 seconds and keep only the best 1–2 seconds in the edit.**
6. **Make speed-line shots in the edit, not the AI tool.** Send a clean image of the character or ball, and I composite it over animated speed lines in code. They'll be perfectly consistent and won't warp.

## Prompt template

> Animate this image in a limited-animation cartoon sports style. Keep the art style, characters, faces, uniforms, numbers and all text exactly as shown.
> ONLY [character] moves: [one clear action]. Everyone else holds their pose like a still frame. The crowd and background stay completely still.
> The basketball [path: flies in a smooth arc / zips in a straight line] with [motion blur / a light streak trail / backspin].
> Camera: [locked off / one quick push-in / a short tilt following the ball]. Snappy, punchy timing.
> Avoid: other players moving, morphing, extra limbs or fingers, a second ball, changing text or numbers, flickering.

## Scene A: the pass (Rec Center image) as a shot list

| # | Shot | Who moves | Source | Length |
|---|---|---|---|---|
| A1 | Wide: #15 snaps a chest pass, ball zips right | #15 (arms), the ball | the image | 1.0s |
| A2 | Close-up: #1's hands catch the ball, a small impact flash | #1's hands | a crop of #1 | 0.7s |
| A3 | Reaction close-up: #1 eyes the basket, slight smirk | #1's face | a crop of #1's face | 1.2s |
| A4 | Defender #5 steps a beat late | #5 only | a crop of #5 | 0.8s |

## Scene B: the clutch shot (scoreboard 00.3 image) as a shot list

| # | Shot | Who moves | Source | Length |
|---|---|---|---|---|
| B1 | Close-up: the scoreboard reads 00.3 (held, slight push) | nothing; the camera pushes in | a crop of the scoreboard | 0.8s |
| B2 | Speed-line hero: #1 at the top of the jump, follow-through | #1 holds; streaks move | a cutout of #1 + code-built lines | 1.2s |
| B3 | Wide: the ball arcs toward the hoop, #23 reaches | the ball, #23's arm | the image | 1.5s |
| B4 | Rim view: ball drops through, net snaps (slow motion) | the ball, the net | a crop of the hoop | 1.0s |
| B5 | Crowd erupts, signs shake | the crowd (the one time it moves) | a crop of the crowd | 1.2s |
| B6 | Celebration: #1 lands, arms out | #1 only | the image | 1.5s |
