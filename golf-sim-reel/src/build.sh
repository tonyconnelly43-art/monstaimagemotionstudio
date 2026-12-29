#!/bin/bash
# Golf simulator highlight reel, vertical 1080x1920. Cuts land on the beat of Overdrive (152 BPM).
set -e
cd "$(dirname "$0")/.."
mkdir -p build/seg
F=assets/Anton.ttf
B=0.39474              # one beat
enc="-c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -r 30 -an"
cap() { local tf=build/cap_$(printf "%s" "$1" | md5sum | cut -c1-10).txt; printf '%s' "$1" > $tf
  echo "drawtext=fontfile=$F:textfile=$tf:fontsize=${5:-96}:fontcolor=${6:-white}:borderw=7:bordercolor=black@0.85:x=(w-text_w)/2:y=$4:enable='between(t,$2,$3)':alpha='min(1,(t-$2)/0.1)'"; }
# frame: 800x720 crop of the bay (hitter + screen) over a blurred copy of the full frame
look="split[a][b];[a]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=30:2,eq=brightness=-0.15[bg];[b]crop=800:720:240:0,scale=1080:972:flags=lanczos,unsharp=5:5:0.5[fg];[bg][fg]overlay=0:474"
n=0; list=build/list.txt; : > $list
seg() {  # clip start srcdur speed outbeats caption...
  n=$((n+1)); local out=build/seg/$(printf %02d $n).mp4 dur=$(python3 -c "print(round($5*$B,4))")
  ffmpeg -loglevel error -y -ss $2 -t $3 -i clips/$1.mp4 -filter_complex \
   "[0:v]setpts=PTS/$4,fps=30,$look${6:+,$6},trim=0:$dur,setpts=PTS-STARTPTS,setsar=1[v]" -map "[v]" $enc $out
  echo "file 'seg/$(basename $out)'" >> $list; }
hit() {  # clip impact-time [caption filters]  -> 6 beats, impact 1.2s in
  seg $1 $(python3 -c "print(max(0,$2-1.2))") 2.5 1 6 "$3"; }
slow() { # clip impact-time [caption] -> 8 beats at half speed, impact ~0.9s source in
  seg $1 $(python3 -c "print(max(0,$2-0.9))") 1.7 0.5 8 "$3"; }

# intro: the rookie in slow motion with the title
seg 03-IMG_6867b 0 1.7 0.5 8 "$(cap 'SIMULATOR DAY' 0.15 3.2 300 150 0xf6c445),$(cap 'FATHER & SON' 0.45 3.2 1500 96)"
hit 01-IMG_6866 8.1  "$(cap 'THE ROOKIE' 0.1 2.37 300 120 0x7fe08a)"
hit 01-IMG_6866 89.5 "$(cap 'THE COACH' 0.1 2.37 300 120 0x9fd3ff)"
hit 04-IMG_6865a 2.4
hit 03-IMG_6867b 46.9
hit 02-IMG_6867 59.6
hit 05-IMG_6865b 7.9
hit 06-IMG_6865c 85.6
hit 04-IMG_6865a 85.9
slow 04-IMG_6865a 38.7 "$(cap 'SLOW IT DOWN' 0.1 3.16 300 120 0xf6c445)"
hit 01-IMG_6866 46.6
hit 06-IMG_6865c 23.0
hit 05-IMG_6865b 110.1
hit 03-IMG_6867b 144.0
hit 06-IMG_6865c 116.5
hit 06-IMG_6865c 39.4
# dad's best (Tony's pick, 280 yards): 10 beats at 0.6x, impact at 1.67s, then the ball flight
seg 07-dads-best 5.8 2.5 0.6 10 "$(cap "DAD'S BEST" 0.1 3.95 300 120 0xf6c445),$(cap '280 YARDS' 1.75 3.95 1480 150 0xf6c445)"
# outro: last swing, then the title card over it
seg 01-IMG_6866 $(python3 -c "print(122.1-1.2)") 3.4 1 8 "$(cap 'FATHER & SON' 0.9 3.2 1480 130 0xf6c445),$(cap 'SIMULATOR DAY' 1.1 3.2 1630 96),fade=t=out:st=2.7:d=0.45"
ffmpeg -loglevel error -y -f concat -safe 0 -i $list -c copy build/video.mp4
echo "video built: $(ffprobe -v error -show_entries format=duration -of csv=p=0 build/video.mp4)s"
