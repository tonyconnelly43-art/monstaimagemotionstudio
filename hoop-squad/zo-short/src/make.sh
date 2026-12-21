#!/usr/bin/env bash
# Render the Zo short (vertical) and mix: "Punchier 808 Bass" placed so its drop (16.09s) hits the swat (7.40s), plus clean SFX.
set -e; cd "$(dirname "$0")/.."
node src/render.mjs build/video.mp4 30
python3 src/sfx.py
ffmpeg -loglevel error -y -i build/video.mp4 -ss 8.69 -i assets/audio/punchier-808-bass.mp3 -i build/sfx.wav -filter_complex \
 "[1:a]atrim=0:9.2,asetpts=PTS-STARTPTS,aresample=48000,volume=0.55,afade=t=in:d=0.2,afade=t=out:st=8.5:d=0.7[m];[m][2:a]amix=inputs=2:normalize=0:duration=first,loudnorm=I=-14:TP=-1.5:LRA=11[a]" \
 -map 0:v -map "[a]" -c:v copy -c:a aac -b:a 256k -movflags +faststart -shortest zo-short-draft.mp4
echo done
