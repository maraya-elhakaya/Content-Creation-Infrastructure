#!/usr/bin/env bash
# إزالة خلفية كل الصور في فولدر باستخدام rembg
# الاستخدام: ./remove_bg.sh in_folder out_folder
set -euo pipefail

IN="${1:?usage: remove_bg.sh in_folder out_folder}"
OUT="${2:?usage: remove_bg.sh in_folder out_folder}"

mkdir -p "$OUT"
rembg p "$IN" "$OUT"
echo "تم: $OUT"
