#!/usr/bin/env bash
# Sam Says #8 "keep your circle small" (+ Rolex reaction) — vertical 1080x1920 @30fps.
# Open: Ep 1 neon sign + "SAM SAYS…" | the line: new medium (vertical, full screen) + close-up
# (16:9, shown as a 608x720 crop over a blurred copy) | Ep 1 cane tap | logo + follow outro.
set -e
cd "$(dirname "$0")/.."
mkdir -p build; rm -f build/cap_*.txt
F=assets/Anton.ttf
N=0
cap() { local tf=build/cap_$(printf "%s" "$1" | md5sum | cut -c1-10).txt; printf '%s' "$1" > $tf; echo "drawtext=fontfile=$F:textfile=$tf:fontsize=${5:-86}:fontcolor=${6:-white}:borderw=7:bordercolor=black@0.85:x=(w-text_w)/2:y=$4:enable='between(t,$2,$3)':alpha='min(1,(t-$2)/0.12)'"; }
enc="-c:v libx264 -crf 16 -preset medium -pix_fmt yuv420p -r 30"
BG="scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=30:3,eq=brightness=-0.12"

# 1. open: neon sign full width + SAM SAYS…
ffmpeg -loglevel error -y -ss 1.0 -t 1.6 -i clips/0-neon.mp4 -filter_complex \
 "[0:v]fps=30,split[a][b];[a]$BG[bg];[b]scale=1080:608:flags=lanczos[fg];[bg][fg]overlay=0:656,$(cap 'SAM SAYS…' 0.15 1.6 430 170 0xf6c445),setsar=1[v]" -map "[v]" $enc build/s1.mp4
# 2. the setup: 16:9 wide push-in; a 608x720 crop pans to follow Sam (x 672 -> 350 by 1.5s) over a blurred copy
ffmpeg -loglevel error -y -t 4.0 -i clips/1-medium.mp4 -filter_complex \
 "[0:v]fps=30,split[a][b];[a]$BG[bg];[b]crop=608:720:'if(lt(t,1.1),672,if(lt(t,1.6),672-644*(t-1.1),350))':0,scale=1080:1280:flags=lanczos,unsharp=5:5:0.6[fg];[bg][fg]overlay=0:300,$(cap 'KEEP YOUR' 1.25 4.0 1320 92),$(cap 'CIRCLE SMALL.' 1.25 4.0 1430 110 0xf6c445),setsar=1[v]" -map "[v]" $enc build/s2.mp4
# 3. the punchline: close-up, crop on his face
ffmpeg -loglevel error -y -t 4.0 -i clips/2-closeup.mp4 -filter_complex \
 "[0:v]fps=30,split[a][b];[a]$BG[bg];[b]crop=608:720:190:0,scale=1080:1280:flags=lanczos,unsharp=5:5:0.6[fg];[bg][fg]overlay=0:300,$(cap "THAT'S LESS" 0.9 2.1 1320 92),$(cap 'MOTHERF***ERS' 0.9 2.1 1430 110 0xf6c445),$(cap 'TO BUY' 2.1 4.0 1320 92),$(cap 'CHRISTMAS GIFTS FOR.' 2.1 4.0 1430 100 0xf6c445),setsar=1[v]" -map "[v]" $enc build/s3.mp4
# 3b. Rolex reacts (clip 0.3-3.3s): crop on the dog, quick push-in as his eyes pop (~0.65s in)
ffmpeg -loglevel error -y -ss 0.3 -t 3.0 -i clips/2b-rolex.mp4 -filter_complex \
 "[0:v]fps=30,split[a][b];[a]$BG[bg];[b]crop=608:720:326:0,scale=w='1080*(1+0.12*min(1,max(0,(t-0.62)/0.12)))':h='1280*(1+0.12*min(1,max(0,(t-0.62)/0.12)))':eval=frame:flags=lanczos,crop=1080:1280:'(iw-1080)/2':'(ih-1280)*0.35',unsharp=5:5:0.6[fg];[bg][fg]overlay=0:300,setsar=1[v]" -map "[v]" $enc build/s3b.mp4
# 4. cane tap (from Ep 1)
ffmpeg -loglevel error -y -t 2.3 -i clips/3-cane.mp4 -filter_complex \
 "[0:v]fps=30,split[a][b];[a]$BG[bg];[b]crop=608:720:170:0,scale=1080:1280:flags=lanczos,unsharp=5:5:0.6[fg];[bg][fg]overlay=0:300,setsar=1[v]" -map "[v]" $enc build/s4.mp4
# 5. outro: show logo pops in over the blurred last cane frame + follow line
ffmpeg -loglevel error -y -sseof -0.1 -i build/s4.mp4 -frames:v 1 build/last.png
ffmpeg -loglevel error -y -loop 1 -t 3.0 -i build/last.png -loop 1 -t 3.0 -i assets/title-card-v3.png -filter_complex \
 "[0:v]fps=30,boxblur=30:3,eq=brightness=-0.25[bg];[1:v]fps=30,format=rgba,scale=w='960*min(1.06,if(lt(t,0.25),t/0.25*1.06,1.06-0.06*min(1,(t-0.25)/0.15)))':h=-1:eval=frame[lg];[bg][lg]overlay=(W-w)/2:(H-h)/2-170:format=auto,$(cap 'FOLLOW FOR MORE' 0.5 3.0 1290 80),$(cap 'SAM SAYS' 0.65 3.0 1390 120 0xf6c445),fade=t=out:st=2.5:d=0.5,setsar=1[v]" -map "[v]" $enc build/s5.mp4

printf "file 's1.mp4'\nfile 's2.mp4'\nfile 's3.mp4'\nfile 's3b.mp4'\nfile 's4.mp4'\nfile 's5.mp4'\n" > build/list.txt
ffmpeg -loglevel error -y -f concat -safe 0 -i build/list.txt -c copy build/video.mp4
echo "video built: $(ffprobe -v error -show_entries format=duration -of csv=p=0 build/video.mp4)s"
