#!/usr/bin/env bash
# Draft mix: the clips' own audio (Sam's voice from the AI clips), lined up with the cut, over the
# theme song with the lyrics removed (assets/theme-instrumental.mp3), kept low. Plus clean SFX.
set -e; cd "$(dirname "$0")/.."
python3 src/sfx.py
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 build/video.mp4)
# clip audio in the same order/trims as build.sh: neon 1.0-3.0, wide 0-3, close-up 0-3, medium 0-5, cane 0-2.3, title 3.0 silence
ffmpeg -loglevel error -y -i clips/1-neon.mp4 -i clips/2-wide.mp4 -i clips/3-closeup.mp4 -i clips/4-medium.mp4 -i clips/5-cane.mp4 -filter_complex \
 "[0:a]atrim=1.0:3.0,asetpts=PTS-STARTPTS,aformat=sample_rates=48000:channel_layouts=stereo[a0];\
  [1:a]atrim=0:3.0,asetpts=PTS-STARTPTS,aformat=sample_rates=48000:channel_layouts=stereo[a1];\
  [2:a]atrim=0:3.0,asetpts=PTS-STARTPTS,aformat=sample_rates=48000:channel_layouts=stereo[a2];\
  [3:a]atrim=0:5.0,asetpts=PTS-STARTPTS,aformat=sample_rates=48000:channel_layouts=stereo[a3];\
  [4:a]atrim=0:2.3,asetpts=PTS-STARTPTS,aformat=sample_rates=48000:channel_layouts=stereo[a4];\
  anullsrc=r=48000:cl=stereo,atrim=0:3.0333[a5];\
  [a0][a1][a2][a3][a4][a5]concat=n=6:v=0:a=1[c]" -map "[c]" build/clipaudio.wav
ffmpeg -loglevel error -y -i build/video.mp4 -ss 7 -i assets/theme-instrumental.mp3 -i build/sfx.wav -i build/clipaudio.wav -filter_complex \
 "[1:a]atrim=0:$D,asetpts=PTS-STARTPTS,volume=0.28,afade=t=in:d=0.3,afade=t=out:st=$(python3 -c "print($D-1.2)"):d=1.2[m];\
  [3:a]volume=1.6[v];[m][2:a][v]amix=inputs=3:normalize=0:duration=first,loudnorm=I=-15:TP=-1.5:LRA=11[a]" \
 -map 0:v -map "[a]" -c:v copy -c:a aac -b:a 256k -ar 48000 -movflags +faststart -shortest ep1-sam-intro-draft.mp4
echo mixed
