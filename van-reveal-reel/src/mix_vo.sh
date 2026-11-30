#!/usr/bin/env bash
# Music bed + the 5 VO clips placed on their cues. Clip 3 is split into its four words,
# each landing on its build hit (Color 5.3, Mark 6.3, Name 7.0, Message 7.7).
# Line 5: "bio" was read louder and higher than the rest: src/calm_bio.py lowers its pitch 2 semitones
# and it is turned down ~3 dB here.
set -euo pipefail
cd "$(dirname "$0")/.."
V=assets/vo
C3=$V/3-color-mark-name-message.mp3
vo() { echo "aresample=48000,highpass=f=80,acompressor=threshold=-20dB:ratio=3:attack=5:release=120:makeup=2,volume=1.5"; }
ffmpeg -y -loglevel error -i build/video_only.mp4 -i assets/punchier-808-bass.mp3 \
  -i $V/1-invisible.mp3 -i $V/2-same-van.mp3 -i $C3 -i $C3 -i $C3 -i $C3 -i $V/4-remember.mp3 -i $V/5-brand-review-bio-calmer.wav -filter_complex "
[1:a]aresample=48000,atrim=start=16.09:duration=17,asetpts=PTS-STARTPTS,volume=0.42,afade=t=out:st=16.2:d=0.8[mu];
[2:a]$(vo),adelay=150|150,apad[a1];
[3:a]$(vo),adelay=3000|3000,apad[a2];
[4:a]atrim=0.08:0.43,asetpts=PTS-STARTPTS,$(vo),afade=t=out:st=0.3:d=0.05,adelay=5255|5255,apad[w1];
[5:a]atrim=0.69:1.11,asetpts=PTS-STARTPTS,$(vo),afade=t=out:st=0.37:d=0.05,adelay=6260|6260,apad[w2];
[6:a]atrim=1.29:1.76,asetpts=PTS-STARTPTS,$(vo),afade=t=out:st=0.42:d=0.05,adelay=6960|6960,apad[w3];
[7:a]atrim=1.89:2.52,asetpts=PTS-STARTPTS,$(vo),adelay=7660|7660,apad[w4];
[8:a]$(vo),adelay=9300|9300,apad[a4];
[9:a]volume='if(lt(t,1.78),1,if(lt(t,1.84),1-0.3*(t-1.78)/0.06,0.7))':eval=frame,$(vo),adelay=12600|12600,apad[a5];
[mu][a1][a2][w1][w2][w3][w4][a4][a5]amix=inputs=9:duration=first:normalize=0,alimiter=limit=0.9:level=false[a]" \
 -map 0:v -map "[a]" -c:v copy -c:a aac -b:a 256k -ar 48000 -movflags +faststart -t 17 van-reveal-reel.mp4
echo "wrote van-reveal-reel.mp4"
