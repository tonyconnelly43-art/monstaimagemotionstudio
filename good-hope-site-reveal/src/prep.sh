#!/usr/bin/env bash
# Cuts the site screen recordings into the reveal segments (sped up, cropped to the site's
# content column, status-bar URL cropped off) and extracts 30fps JPEG frames for the canvas.
set -euo pipefail
cd "$(dirname "$0")/.."
seg() {  # name clip start dur speed
  mkdir -p build/f/$1; rm -f build/f/$1/*.jpg
  ffmpeg -loglevel error -y -ss $3 -t $4 -i clips/$2.mp4 -vf "setpts=PTS/$5,fps=30,crop=1440:874:229:0,scale=1000:-2" -q:v 3 build/f/$1/%04d.jpg
  echo "$1: $(ls build/f/$1 | wc -l) frames"
}
seg home    rec1 0.0  2.6 1.6
seg reviews rec1 5.4  4.2 2.6
seg services rec1 19.4 3.4 2.0
seg story   rec2 2.9  3.2 2.0
seg pages   rec3 10.8 3.6 2.2
seg booking rec1 23.3 2.4 1.6
