#!/usr/bin/env bash
# Sam's voice from the clips (the B-word muted; Tony's cash register sound, ../assets/cash-register.mp3, covers it), lined up with the cut, over the theme instrumental (low) + clean SFX.
set -e; cd "$(dirname "$0")/.."
python3 src/sfx.py
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 build/video.mp4)
ffmpeg -loglevel error -y -i clips/1-medium.mp4 -i clips/2-closeup.mp4 -i clips/3-cane.mp4 -i clips/2b-rolex.mp4 -filter_complex \
 "anullsrc=r=48000:cl=stereo,atrim=0:1.6[a0];\
  [0:a]atrim=0:4.0,asetpts=PTS-STARTPTS,aformat=sample_rates=48000:channel_layouts=stereo[a1];\
  [1:a]atrim=0:4.0,asetpts=PTS-STARTPTS,aformat=sample_rates=48000:channel_layouts=stereo,volume='if(between(t,1.42,2.06),0,1)':eval=frame,afade=t=out:st=3.75:d=0.25[a2];[3:a]atrim=0.3:3.3,asetpts=PTS-STARTPTS,aformat=sample_rates=48000:channel_layouts=stereo,volume=0.7[a2b];\
  [2:a]atrim=0:2.3,asetpts=PTS-STARTPTS,aformat=sample_rates=48000:channel_layouts=stereo[a3];\
  anullsrc=r=48000:cl=stereo,atrim=0:3.0[a4];[a0][a1][a2][a2b][a3][a4]concat=n=6:v=0:a=1[c]" -map "[c]" build/clipaudio.wav
ffmpeg -loglevel error -y -i build/video.mp4 -ss 7 -i assets/theme-instrumental.mp3 -i build/sfx.wav -i build/clipaudio.wav -i ../assets/cash-register.mp3 -filter_complex \
 "[1:a]atrim=0:$D,asetpts=PTS-STARTPTS,volume='if(lt(t,1.6),0.6,if(lt(t,12.6),0.26,0.6))':eval=frame,afade=t=in:d=0.2,afade=t=out:st=$(python3 -c "print($D-1.0)"):d=1.0[m];\
  [4:a]aresample=48000,aformat=channel_layouts=stereo,atrim=0:1.3,afade=t=out:st=0.9:d=0.4,volume=0.9,adelay=6970|6970,apad[reg];[3:a]volume=1.7[v];[m][2:a][v][reg]amix=inputs=4:normalize=0:duration=first,loudnorm=I=-14:TP=-1.5:LRA=11[a]" \
 -map 0:v -map "[a]" -c:v copy -c:a aac -b:a 256k -ar 48000 -movflags +faststart -shortest sam-says-08.mp4
echo mixed
