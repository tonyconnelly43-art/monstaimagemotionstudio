#!/usr/bin/env bash
# Draft mix: theme song (from 7s in, so the big hit lands early) + clean SFX. Voiceover gets added here later.
set -e; cd "$(dirname "$0")/.."
python3 src/sfx.py
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 build/video.mp4)
ffmpeg -loglevel error -y -i build/video.mp4 -ss 7 -i assets/theme.mp3 -i build/sfx.wav -filter_complex \
 "[1:a]atrim=0:$D,asetpts=PTS-STARTPTS,volume=0.75,afade=t=in:d=0.3,afade=t=out:st=$(python3 -c "print($D-1.2)"):d=1.2[m];[m][2:a]amix=inputs=2:normalize=0:duration=first,loudnorm=I=-15:TP=-1.5:LRA=9[a]" \
 -map 0:v -map "[a]" -c:v copy -c:a aac -b:a 256k -ar 48000 -movflags +faststart -shortest ep1-sam-intro-draft.mp4
echo mixed
