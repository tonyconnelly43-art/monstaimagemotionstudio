# Golf simulator highlight reel

Vertical 1080x1920, 46s: `golf-sim-reel.mp4`. Music: Overdrive (cuts on the beat, 6 beats per swing). Original clip audio is not used.

- Impacts were found from the club-hit sound in each raw clip (`src/hits.py`), then picked by eye.
- 14 swings + 2 slow-motion replays ("DAD'S BEST" is clips/07-dads-best.mp4, captioned 280 yards per Tony), alternating son ("THE ROOKIE") and dad ("THE COACH").
- Each shot is an 800x720 crop of the bay over a blurred copy of the frame.
- Distances were not added: the simulator's numbers are visible but their labels are unreadable at this resolution.

Rebuild: `./src/build.sh && ./src/mix.sh`. To swap the song, change `assets/overdrive.mp3` in `src/mix.sh`.
