#!/bin/zsh
# Turn a track into a 720p video: ./video.sh AUDIO "Title" "Subtitle" SCENE
# Scenes (drawn in cover.html): clock neon moon lagoon
# Set CHROME to use another Chrome or Chromium.
set -e
cd "${0:A:h}"
in=$1; title=$2; sub=$3; scene=$4; name=${in:t:r}; out=video/$name.mp4
typeset -A inks=(clock b8400a neon 7a2fc0 moon a8182f lagoon 0c6b66)
ink=${inks[$scene]:?unknown scene: $scene}
chrome=${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}
uri() { jq -rn --arg v "$1" '$v|@uri' }
mkdir -p video
"$chrome" --headless --user-data-dir="$(mktemp -d)" --hide-scrollbars --window-size=1280,720 \
  --virtual-time-budget=5000 --screenshot="$PWD/video/$name.png" \
  "file://$PWD/cover.html?title=$(uri "$title")&sub=$(uri "$sub")&scene=$scene" 2>/dev/null
# The waveform is drawn 64 pixels wide, then stretched into 64 bars.
ffmpeg -v error -y -loop 1 -framerate 12 -i video/$name.png -i $in -filter_complex \
  "[1:a]aformat=channel_layouts=mono,showwaves=s=64x120:mode=cline:rate=12:draw=full:scale=sqrt:colors=0x$ink,format=rgba,scale=512:120:flags=neighbor[w];[0:v][w]overlay=96:452:shortest=1,split[a][b];[b]crop=512:120:96:452,drawgrid=w=8:h=0:t=3:c=white[g];[a][g]overlay=96:452,format=yuv420p[v]" \
  -map '[v]' -map 1:a -c:v libx264 -preset veryfast -crf 24 -c:a aac -b:a 256k -movflags +faststart -shortest $out
ls -lh $out
