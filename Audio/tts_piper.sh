#!/usr/bin/env bash
# تحويل نص لصوت باستخدام Piper (محلي، مجاني)
# الاستخدام: ./tts_piper.sh <voice-name> "النص" [out.wav]
set -euo pipefail

VOICE="${1:?usage: tts_piper.sh <voice-name> \"text\" [out.wav]}"
TEXT="${2:?usage: tts_piper.sh <voice-name> \"text\" [out.wav]}"
OUT="${3:-out.wav}"

# لو الصوت مش منزّل: python3 -m piper_tts.download_voices "$VOICE"
python3 -m piper_tts -m "$VOICE" -f "$OUT" --sentence-silence 0.35 -- "$TEXT"
echo "تم: $OUT"
