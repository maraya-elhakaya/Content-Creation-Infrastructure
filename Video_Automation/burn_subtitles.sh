#!/usr/bin/env bash
# حرق ترجمة SRT على الفيديو (بتدعم العربي)
# الاستخدام: ./burn_subtitles.sh video.mp4 subs.srt out.mp4
set -euo pipefail

VIDEO="${1:?usage: burn_subtitles.sh video.mp4 subs.srt out.mp4}"
SRT="${2:?usage: burn_subtitles.sh video.mp4 subs.srt out.mp4}"
OUT="${3:?usage: burn_subtitles.sh video.mp4 subs.srt out.mp4}"

STYLE="FontName=Arial,FontSize=22,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=0,MarginV=40"
ffmpeg -y -i "$VIDEO" -vf "subtitles=${SRT}:force_style='${STYLE}'" -c:v libx264 -crf 20 -c:a copy "$OUT"
echo "تم: $OUT"
