#!/usr/bin/env bash
# Music bed ("Punchier 808 Bass" from its bass drop at 16.09s, so the hook is loud from frame 1),
# ducked to sit under a voiceover. Add the VO with: VO=assets/vo.mp3 ./src/mix.sh
set -euo pipefail
cd "$(dirname "$0")/.."
if [ -n "${VO:-}" ]; then IN="-i $VO"; VOF="[2:a]aresample=48000,volume=1.6,apad[vo];[mu][vo]amix=inputs=2:duration=first:normalize=0"; MV=0.45; else IN=""; VOF="[mu]anull"; MV=0.9; fi
ffmpeg -y -loglevel error -i build/video_only.mp4 -i assets/punchier-808-bass.mp3 $IN -filter_complex "
[1:a]aresample=48000,atrim=start=16.09:duration=17,asetpts=PTS-STARTPTS,volume=$MV,afade=t=out:st=16.2:d=0.8[mu];
$VOF,alimiter=limit=0.9:level=false[a]" -map 0:v -map "[a]" -c:v copy -c:a aac -b:a 256k -ar 48000 -movflags +faststart -t 17 van-reveal-reel.mp4
echo "wrote van-reveal-reel.mp4"
