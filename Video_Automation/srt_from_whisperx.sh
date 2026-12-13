#!/usr/bin/env bash
# تفريغ ملف صوتي وطلع SRT بتوقيت لكل كلمة
# الاستخدام: ./srt_from_whisperx.sh voice.wav [language] [model]
set -euo pipefail

AUDIO="${1:?usage: srt_from_whisperx.sh voice.wav [language] [model]}"
LANG_CODE="${2:-ar}"
MODEL="${3:-small}"
DIR="$(cd "$(dirname "$AUDIO")" && pwd)"

# محتاج: pip install whisperx
whisperx "$AUDIO" --model "$MODEL" --language "$LANG_CODE" --output_dir "$DIR"
echo "شوف ملفات الترجمة جنب الصوت في: $DIR"
