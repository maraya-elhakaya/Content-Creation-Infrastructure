# Audio — التعليق الصوتي وتحسين الصوت

المرحلة الثانية: من نص السكريبت لتعليق نضيف + ملف ترجمة.

## الأدوات

### Piper — https://github.com/OHF-Voice/piper1-gpl (GPL-3.0)
تعليق محلي سريع، فيه أصوات عربية.
```bash
pip install piper-tts
python3 -m piper_tts.download_voices              # اعرض الأصوات، دوّر على اللي بيبدأ بـ ar_JO
python3 -m piper_tts.download_voices <voice-name>
python3 -m piper_tts -m <voice-name> -f out.wav -- "النص هنا"
```
سكريبت جاهز: [`tts_piper.sh`](tts_piper.sh)

### sherpa-onnx — https://github.com/k2-fsa/sherpa-onnx (Apache-2.0)
نفس الفكرة مع دعم لغات وأصوات أكتر، وأدوات تفريغ كلام كمان.

### Whisper / faster-whisper / WhisperX — تفريغ الكلام
- https://github.com/openai/whisper (MIT)
- https://github.com/SYSTRAN/faster-whisper (MIT)
- https://github.com/m-bain/whisperX (BSD-2-Clause) ← ده اللي بندي توقيت لكل كلمة وبيطلع SRT
سكريبت جاهز: [`../Video_Automation/srt_from_whisperx.sh`](../Video_Automation/srt_from_whisperx.sh)

### DeepFilterNet — https://github.com/Rikorose/DeepFilterNet (MIT / Apache-2.0)
إزالة ضوضاء الخلفية من أي تسجيل صوتي.

## ضبط مستوى الصوت
مستوى يوتيوب المناسب للتعليق حوالي **-14 LUFS**، وبنسويه بـ FFmpeg مباشرة.
سكريبت جاهز: [`normalize_audio.sh`](normalize_audio.sh)

## خط الشغل

```bash
# ١) نص → WAV
./tts_piper.sh <voice-name> "نص السكريبت" voice_raw.wav
# ٢) تنضيف وضبط المستوى
./normalize_audio.sh voice_raw.wav voice_final.wav
# ٣) تفريغ + SRT
../Video_Automation/srt_from_whisperx.sh voice_final.wav
```
