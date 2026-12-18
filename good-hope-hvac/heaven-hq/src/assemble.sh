#!/usr/bin/env bash
# Cuts the five AI clips + the code-built restored and end-card shots into
# build/video-h.mp4 (1920x1080) and build/video-v.mp4 (1080x1920), 30fps, silent.
set -euo pipefail
cd "$(dirname "$0")/.."
# name  source  in  out  fade_in_white  fade_out_white  vertical_crop_x(of 1280)
SEGS=(
  "1 clips/1-coffee.mp4       0 3.6 0    0    60"
  "2 clips/2-dashboard.mp4    0 3.0 0    0    160"
  "3 clips/3-leaves-desk.mp4  0 2.4 0    0.15 60"
  "4 clips/4-dive.mp4         0 8.0 0.25 0    160"
  "5 clips/5-fix.mp4          0 5.0 0    0    160"
  "6 build/restored-h.mp4     0 2.8 0    0.2  160"
)
H=""; V=""
for s in "${SEGS[@]}"; do
  read n src a b fi fo cx <<<"$s"; d=$(python3 -c "print($b-$a)")
  F="trim=$a:$b,setpts=PTS-STARTPTS,fps=30,scale=1280:720:flags=lanczos"
  [ "$fi" != "0" ] && F="$F,fade=t=in:d=$fi:color=white"
  [ "$fo" != "0" ] && F="$F,fade=t=out:st=$(python3 -c "print($d-$fo)"):d=$fo:color=white"
  ffmpeg -loglevel error -y -i "$src" -an -vf "$F,scale=1920:1080:flags=lanczos,unsharp=5:5:0.6" -c:v libx264 -crf 15 -preset medium -pix_fmt yuv420p build/seg$n-h.mp4
  ffmpeg -loglevel error -y -i "$src" -an -filter_complex "[0:v]$F,split[a][b];
    [a]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=30:3,eq=brightness=-0.08[bg];
    [b]crop=960:720:$cx:0,scale=1080:810:flags=lanczos,unsharp=5:5:0.5[fg];[bg][fg]overlay=0:520" -c:v libx264 -crf 15 -preset medium -pix_fmt yuv420p build/seg$n-v.mp4
  H="$H file 'seg$n-h.mp4'\n"; V="$V file 'seg$n-v.mp4'\n"
done
cp build/endcard-h.mp4 build/seg7-h.mp4; cp build/endcard-v.mp4 build/seg7-v.mp4
printf "$H file 'seg7-h.mp4'\n" > build/list-h.txt; printf "$V file 'seg7-v.mp4'\n" > build/list-v.txt
ffmpeg -loglevel error -y -f concat -safe 0 -i build/list-h.txt -c copy build/video-h.mp4
ffmpeg -loglevel error -y -f concat -safe 0 -i build/list-v.txt -c copy build/video-v.mp4
echo assembled
