#!/usr/bin/env bash
# Places each voiceover line (assets/vo/1..8.mp3) at its moment -> build/vo.wav
set -euo pipefail
cd "$(dirname "$0")/.."
AT=(0 0.2 2.8 4.9 12.7 14.9 17.95 19.6 22.3)   # start time of line 1..8
IN=""; F=""; L=""
for i in 1 2 3 4 5 6 7 8; do ms=$(python3 -c "print(int(${AT[$i]}*1000))"); IN="$IN -i assets/vo/$i.mp3"; F="$F[$((i-1)):a]aresample=48000,adelay=$ms|$ms,apad[v$i];"; L="$L[v$i]"; done
ffmpeg -y -loglevel error $IN -filter_complex "${F}${L}amix=inputs=8:duration=longest:normalize=0,atrim=0:31[a]" -map "[a]" -ac 2 build/vo.wav
echo "vo placed"
