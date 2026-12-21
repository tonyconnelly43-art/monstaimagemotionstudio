#!/usr/bin/env bash
# Episode 1 (draft, no voiceover yet): Sam's intro, vertical 1080x1920 @30fps.
# Each 16:9 AI clip is shown as a large 608x720 crop (scaled to 1080x1280) over a blurred
# copy of itself; the neon opener is shown full-width. Captions carry the script until the VO lands.
set -e
cd "$(dirname "$0")/.."
mkdir -p build; rm -f build/cap_*.txt
F=assets/Anton.ttf

# caption helper: text, start, end, y
N=0
cap() { N=$((N+1)); local tf=build/cap_$RANDOM$N.txt; printf '%s' "$1" > $tf; echo "drawtext=fontfile=$F:textfile=$tf:fontsize=${5:-86}:fontcolor=${6:-white}:borderw=7:bordercolor=black@0.85:x=(w-text_w)/2:y=$4:enable='between(t,$2,$3)':alpha='min(1,(t-$2)/0.12)'"; }

# name | clip | in | dur | crop x start | crop x end | captions (comma-joined drawtext filters, may be empty)
seg() {
  local n=$1 clip=$2 in=$3 dur=$4 x0=$5 x1=$6 caps=$7
  local X="$x0+($x1-$x0)*t/$dur"
  local fg
  if [ "$x0" = full ]; then
    fg="scale=1080:608:flags=lanczos,unsharp=5:5:0.6[fg];[bg][fg]overlay=0:656"
  else
    fg="crop=608:720:'$X':0,scale=1080:1280:flags=lanczos,unsharp=5:5:0.6[fg];[bg][fg]overlay=0:300"
  fi
  local post="setsar=1"; [ -n "$caps" ] && post="$caps,setsar=1"
  ffmpeg -loglevel error -y -ss $in -t $dur -i clips/$clip -filter_complex \
    "[0:v]fps=30,split[a][b];[a]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=30:3,eq=brightness=-0.12[bg];[b]$fg,$post[v]" \
    -map "[v]" -c:v libx264 -crf 16 -preset medium -pix_fmt yuv420p -r 30 build/$n.mp4
}

seg s1 1-neon.mp4    1.0 2.0 full full ""
seg s2 2-wide.mp4    0.0 3.0 330 672 "$(cap "WHAT'S UP," 0.3 3.0 1320),$(cap "IT'S PIMP SAM." 0.8 3.0 1440 96 0xf6c445)"
seg s3 3-closeup.mp4 0.0 3.0 330 400 "$(cap 'MAYOR OF' 0.2 3.0 1320),$(cap 'MACKSVILLE.' 0.2 3.0 1440 96 0xf6c445),$(cap '(NOT THE MAYOR.)' 1.5 3.0 230 64)"
seg s4 4-medium.mp4  0.0 5.0 380 400 "$(cap 'RULE #1:' 0.1 2.4 1320),$(cap "NEVER LET 'EM SEE YOU SWEAT." 0.1 2.4 1440 74 0xf6c445),$(cap "THAT'S WHY THE COAT" 2.4 3.9 1320 80),$(cap "GOT FUR." 2.4 3.9 1440 96 0xf6c445),$(cap 'KEEPS THE SWEAT' 3.9 5.0 1320 80),$(cap 'HIDDEN.' 3.9 5.0 1440 96 0xf6c445)"
seg s5 5-cane.mp4    0.0 2.3 170 170 ""

# title sting: logo pops in over the blurred last frame of the cane shot
ffmpeg -loglevel error -y -sseof -0.1 -i build/s5.mp4 -frames:v 1 build/last.png
ffmpeg -loglevel error -y -loop 1 -t 3.0 -i build/last.png -loop 1 -t 3.0 -i assets/title-card-v3.png -filter_complex \
  "[0:v]fps=30,boxblur=30:3,eq=brightness=-0.25[bg];[1:v]fps=30,format=rgba,scale=w='1000*min(1.06,if(lt(t,0.25),t/0.25*1.06,1.06-0.06*min(1,(t-0.25)/0.15)))':h=-1:eval=frame[lg];[bg][lg]overlay=(W-w)/2:(H-h)/2-80:format=auto:enable='gte(t,0.02)',fade=t=out:st=2.5:d=0.5,setsar=1[v]" \
  -map "[v]" -c:v libx264 -crf 16 -preset medium -pix_fmt yuv420p -r 30 build/s6.mp4

printf "file 's1.mp4'\nfile 's2.mp4'\nfile 's3.mp4'\nfile 's4.mp4'\nfile 's5.mp4'\nfile 's6.mp4'\n" > build/list.txt
ffmpeg -loglevel error -y -f concat -safe 0 -i build/list.txt -c copy build/video.mp4
echo "video built: $(ffprobe -v error -show_entries format=duration -of csv=p=0 build/video.mp4)s"
