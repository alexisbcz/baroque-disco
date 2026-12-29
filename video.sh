#!/bin/zsh
# Turn a track into a 720p video: ./video.sh AUDIO "Title" "Subtitle" BG ACCENT
set -e
cd "${0:A:h}"
in=$1; title=$2; sub=$3; bg=$4; accent=$5; out=video/${in:t:r}.mp4
mkdir -p video; svg=$(mktemp -d)/c.svg
{
  echo "<svg xmlns='http://www.w3.org/2000/svg' width='1920' height='1080'><rect width='1920' height='1080' fill='$bg'/>"
  # Seven rotated ellipses, one per chord of the circle of fifths.
  for i in {0..6}; do echo "<ellipse cx='1380' cy='470' rx='380' ry='150' fill='none' stroke='$accent' stroke-width='2.5' opacity='0.75' transform='rotate($((i*180.0/7)) 1380 470)'/>"; done
  echo "<circle cx='1380' cy='470' r='26' fill='$accent'/>"
  echo "<text x='140' y='500' font-family='Geist Mono' font-weight='600' font-size='120' fill='#f6efe2'>$title</text>"
  echo "<text x='146' y='570' font-family='Geist Mono' font-size='32' fill='#f6efe2' opacity='0.8'>$sub</text>"
  echo "<text x='146' y='1010' font-family='Geist Mono' font-size='24' fill='#f6efe2' opacity='0.65'>AI-generated with ACE Music v1 Flash</text></svg>"
} > $svg
rsvg-convert $svg -o video/${in:t:r}.png
ffmpeg -v error -y -loop 1 -framerate 12 -i video/${in:t:r}.png -i $in -filter_complex \
  "[1:a]aformat=channel_layouts=mono,showwaves=s=1640x150:mode=cline:rate=12:draw=full:colors=$accent,format=rgba[w];[0:v][w]overlay=140:790:shortest=1,scale=1280:-2,format=yuv420p[v]" \
  -map '[v]' -map 1:a -c:v libx264 -preset veryfast -crf 30 -c:a aac -b:a 256k -movflags +faststart -shortest $out
ls -lh $out
