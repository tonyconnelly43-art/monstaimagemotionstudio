#!/bin/bash
# Music only (no original clip audio). Overdrive from its first beat, fade at the end.
set -e
cd "$(dirname "$0")/.."
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 build/video.mp4)
ffmpeg -loglevel error -y -i build/video.mp4 -ss 0.07 -i assets/overdrive.mp3 -filter_complex \
 "[1:a]atrim=0:$D,afade=t=out:st=$(python3 -c "print($D-1.6)"):d=1.6,loudnorm=I=-14:TP=-1.5:LRA=11[a]" \
 -map 0:v -map "[a]" -c:v copy -c:a aac -b:a 192k -shortest golf-sim-reel.mp4
echo mixed
