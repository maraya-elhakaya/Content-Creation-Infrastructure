# قالب كامل: من الفكرة لفيديو جاهز

الهدف: حلقة واحدة كاملة بالأوامر، من غير خطوات ضايعة.

## ٠) قبل ما تبدأ
```bash
python --version          # 3.10+
ffmpeg -version
pip install "moviepy>=2" faster-whisper whisperx piper-tts "rembg[cli]"
```

## ١) الفكرة والسكريبت (Scripts)
```bash
ollama run <model-name>
# اسأله: اعمل ٣ زوايا لموضوع (...) في ١٠ سطور لكل زاوية
```
اتفق على زاوية واحدة، بعدين اطلب السكريبت مقسوم مشاهد مرقمة، وكل مشهد مكتوب جنبه وصف الصورة المطلوبة.

المخرجات:
- `script.md` — السكريبت النهائي
- `scenes.txt` — سطر لكل مشهد: رقم + وصف الصورة

## ٢) الصوت (Audio)
```bash
./Audio/tts_piper.sh <voice-name> "$(cat script.md)" Audio/voice_raw.wav
./Audio/normalize_audio.sh Audio/voice_raw.wav Audio/voice_final.wav
```
المخرجات: `voice_final.wav` بمستوى صوت ثابت.

## ٣) الصور (Visuals)
- ولّد صورة لكل سطر في `scenes.txt` من ComfyUI بنفس الستايل ومقاس 1920x1080.
- سمّي الصور بالأرقام بالترتيب: `001.png`, `002.png`, ...
```bash
./Visuals/remove_bg.sh images_raw/ images/     # لو محتاج خلفية شفافة
```
المخرجات: فولدر `images/` مرتب.

## ٤) الفيديو (Video_Automation)
```bash
python Video_Automation/slideshow_from_images.py images/ Audio/voice_final.wav -o episode_raw.mp4
./Video_Automation/srt_from_whisperx.sh Audio/voice_final.wav
./Video_Automation/burn_subtitles.sh episode_raw.mp4 Audio/voice_final.srt episode_final.mp4
```

## ٥) مراجعة قبل النشر
- شوف الفيديو كامل مرة واحدة من غير ما توقف.
- راجع الترجمة: أسماء الأعلام والأرقام.
- اتأكد إن أول ١٥ ثانية فيها الوعد الأساسي للحلقة.
- الملف النهائي: `episode_final.mp4` جاهز للرفع.
