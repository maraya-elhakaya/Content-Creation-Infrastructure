#!/usr/bin/env bash
# ضبط مستوى الصوت للتعليق (-14 LUFS مناسب ليوتيوب)
# الاستخدام: ./normalize_audio.sh in.wav out.wav
set -euo pipefail

IN="${1:?usage: normalize_audio.sh in.wav out.wav}"
OUT="${2:?usage: normalize_audio.sh in.wav out.wav}"

ffmpeg -y -i "$IN" -af "loudnorm=I=-14:TP=-1.5:LRA=11" -ar 48000 -ac 1 "$OUT"
echo "تم: $OUT"
