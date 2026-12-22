#!/usr/bin/env bash
# Render video, synthesize clean SFX, mix with "Punchier 808 Bass" from its drop (loud hook).
# Add a voiceover with: VO=assets/vo.mp3 ./src/make.sh
set -euo pipefail
cd "$(dirname "$0")/.."
[ "${SKIP_RENDER:-}" ] || node src/render.mjs build/video_only.mp4 30
python3 src/sfx.py
if [ -n "${VO:-}" ]; then IN="-i $VO"; VOF="[3:a]aresample=48000,volume=1.6,apad[vo];[mx][vo]amix=inputs=2:duration=first:normalize=0"; MV="'if(lt(t,25.9),0.38,0.85)':eval=frame"; else IN=""; VOF="[mx]anull"; MV=0.85; fi
ffmpeg -y -loglevel error -i build/video_only.mp4 -i assets/punchier-808-bass.mp3 -i build/sfx.wav $IN -filter_complex "
[1:a]aresample=48000,atrim=start=16.09:duration=31,asetpts=PTS-STARTPTS,volume=$MV,afade=t=out:st=29.8:d=1.2[mu];
[2:a]aresample=48000,volume=0.9[fx];[mu][fx]amix=inputs=2:duration=first:normalize=0[mx];
$VOF,loudnorm=I=-14:TP=-1.5[a]" -map 0:v -map "[a]" -c:v copy -c:a aac -b:a 256k -ar 48000 -movflags +faststart -t 31 good-hope-site-reveal.mp4
echo done
