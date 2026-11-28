# The 2-Second Wrap Test — vertical reel

`wrap-test-reel.mp4`: 1080x1920, 30fps, 20s. Promotes the free Wrap Reality Check at monstamediaanddesign.com/wrap-tester.

| Time | Scene |
|---|---|
| 0–2s | Hook: "A DRIVER GIVES YOUR VAN" + giant "2" (shake, red hit, draining ring) + "SECONDS." |
| 2–6s | Van A (Larry) drives in · "Can you tell… WHO THEY ARE? / WHAT THEY DO?" |
| 6–9.3s | Test 1/3 2-Sec Glance (6.0), 2/3 Drive-By (7.15), 3/3 Dusk (8.3) |
| 9.3s | "NOPE." + red X |
| 10.0s | Red flash cut · Van B (Apex) drives in · "SAME TEST." |
| 13–16.3s | Same three tests at the same times/strength · NAME. MARK. MESSAGE. with green brackets |
| 16.3s | "STILL THERE." |
| 17–20s | End card: new Monsta lock-up (icon + mascot + wordmark, `assets/monsta-lockup.png`), "Does your van pass?", "Test your wrap free", URL, tagline |

**Fair test:** `makeTests()` builds all three effects for both vans with the same constants. Glance strength follows the sign rule of thumb of ~1" letter height per 10 ft: a ~20 ft van seen at ~100 ft is resolved so a 10" letter lands at the edge of legibility. Drive-by is a light 16 px motion blur; dusk is darker, flatter and softer. On Van B the "MESSAGE" bracket marks the snowflake/flame (heat + cool) imagery, not the small tagline, which doesn't survive the test either. Both van images are used unaltered and labeled "Concept".

**Safe zone:** key text stays between y 250 and 1520.

**VO:** timed to the script; text/captions are placed for it. Drop the recording in and re-mix:
```
node src/render.mjs build/video_only.mp4 30
VO=assets/vo.mp3 ./src/mix.sh      # music ducks to sit under the voice
```
If the read lands differently, adjust the `T` and `CAPTIONS` times at the top of `src/reel.html`.
