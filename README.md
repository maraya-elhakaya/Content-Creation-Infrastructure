# البنية التحتية لصناعة المحتوى — Content Creation Infrastructure

مكتبة أدوات **مجانية ومفتوحة المصدر** بتغطي دورة صناعة المحتوى كاملة: من الفكرة والسكريبت، للصوت والتعليق، للصور، لحد الفيديو النهائي الجاهز للنشر.

اتجمعت لمشروع قناة **مرايا الحكايا**، وكلها أدوات شغالة ومستمرة على GitHub، ورخصها مفتوحة (MIT / Apache-2.0 / GPL). مفيش أداة مدفوعة ولا اشتراك، ومفيش أي مفاتيح أو أسرار في المستودع.

---

## السلسلة كاملة (٤ مراحل)

| المرحلة | المجلد | المدخلات | المخرجات |
|---|---|---|---|
| ١. الفكرة والسكريبت | `Scripts` | موضوع / بحث | نص السكريبت النهائي |
| ٢. الصوت | `Audio` | نص السكريبت | تعليق WAV نضيف بمستوى صوت ثابت + ملف SRT |
| ٣. الصور | `Visuals` | مشاهد السكريبت | صور 1080p بخلفية شفافة أو كاملة |
| ٤. الفيديو | `Video_Automation` | صور + صوت + SRT | MP4 نهائي بترجمة محروقة |

الملف الجاهز اللي بيربط الأربع مراحل: [`templates/workflow_script_to_video.md`](templates/workflow_script_to_video.md)

---

## ١. Scripts — الفكرة والبحث والسكريبت

| الأداة | الوظيفة | الرخصة | الرابط |
|---|---|---|---|
| Ollama | تشغيل موديلات لغوية كبيرة محلياً (كتابة، تلخيص، إعادة صياغة) | MIT | https://github.com/ollama/ollama |
| llama.cpp | نفس الفكرة بشكل أخف وأسرع، مناسب للأجهزة المتوسطة | MIT | https://github.com/ggml-org/llama.cpp |
| SearXNG | محرك بحث خاص يجمع نتائج من مصادر كثيرة للبحث والتحقق | AGPL-3.0 | https://github.com/searxng/searxng |

## ٢. Audio — التعليق الصوتي والصوت

| الأداة | الوظيفة | الرخصة | الرابط |
|---|---|---|---|
| piper1-gpl (Piper) | تعليق صوتي محلي سريع من نص، فيه أصوات عربية | GPL-3.0 | https://github.com/OHF-Voice/piper1-gpl |
| sherpa-onnx | تحويل نص لكلام وتحويل كلام لنص، متعدد اللغات | Apache-2.0 | https://github.com/k2-fsa/sherpa-onnx |
| Whisper (OpenAI) | تحويل الكلام لنص (تفريغ) | MIT | https://github.com/openai/whisper |
| faster-whisper | نفس Whisper لكن أسرع وأخف | MIT | https://github.com/SYSTRAN/faster-whisper |
| WhisperX | تفريغ بتوقيت لكل كلمة + فصل المتحدثين (أساس الترجمة الدقيقة) | BSD-2-Clause | https://github.com/m-bain/whisperX |
| DeepFilterNet | تنضيف الصوت وإزالة الضوضاء | MIT / Apache-2.0 | https://github.com/Rikorose/DeepFilterNet |

## ٣. Visuals — الصور والمرئيات

| الأداة | الوظيفة | الرخصة | الرابط |
|---|---|---|---|
| ComfyUI | توليد الصور محلياً بمسارات عمل مرئية (اللي بنشتغل عليه) | GPL-3.0 | https://github.com/Comfy-Org/ComfyUI |
| ComfyUI-Manager | إدارة الإضافات والموديلات جوه ComfyUI | GPL-3.0 | https://github.com/Comfy-Org/ComfyUI-Manager |
| rembg | إزالة خلفية الصور بجودة عالية وبأمر واحد | MIT | https://github.com/danielgatis/rembg |
| Upscayl | تكبير الصور وتحسين وضوحها (برنامج بواجهة) | AGPL-3.0 | https://github.com/upscayl/upscayl |

## ٤. Video_Automation — المونتاج وإنتاج الفيديو

| الأداة | الوظيفة | الرخصة | الرابط |
|---|---|---|---|
| FFmpeg | محرك الصوت والفيديو الأساسي: قص، دمج، ترجمة، ضغط | LGPL-2.1+ / GPL-2+ | https://github.com/FFmpeg/FFmpeg |
| MoviePy | مونتاج برمجي بالبايثون (صور + صوت + مؤثرات) | MIT | https://github.com/Zulko/moviepy |
| auto-editor | قص الصمت والفواصل تلقائياً | Unlicense | https://github.com/WyattBlue/auto-editor |
| LosslessCut | قص سريع بدون إعادة ترميز (واجهة) | GPL-2.0 | https://github.com/mifi/lossless-cut |
| HandBrake | تصدير وضغط نهائي بأحجام مناسبة | GPL-2.0 | https://github.com/HandBrake/HandBrake |
| SubtitleEdit | تحرير وضبط ملفات الترجمة (واجهة) | MIT | https://github.com/SubtitleEdit/subtitleedit |
| yt-dlp | تنزيل مواد مرجعية للبحث والدراسة | Unlicense | https://github.com/yt-dlp/yt-dlp |
| LibreTranslate | ترجمة آلية محلية بدون إنترنت | AGPL-3.0 | https://github.com/LibreTranslate/LibreTranslate |
| argos-translate | مكتبة الترجمة اللي بيشتغل عليها LibreTranslate | MIT | https://github.com/argosopentech/argos-translate |

---

## التثبيت السريع (ويندوز أو لينكس)

```bash
# ١) بايثون ٣.١٠ أو أحدث
python --version

# ٢) FFmpeg (لازم يكون في PATH)
#    ويندوز: winget install Gyan.FFmpeg
#    لينكس:  sudo apt install ffmpeg

# ٣) أدوات البايثون
pip install "moviepy>=2" faster-whisper whisperx piper-tts "rembg[cli]"

# ٤) Ollama
#    نزّله من https://ollama.com/download بعدين:
ollama pull <model-name>
```

## قواعد المستودع

- كل أداة هنا مفتوحة المصدر ورخصتها مذكورة فوق.
- مفيش اشتراكات ولا نسخ مدفوعة.
- مفيش مفاتيح API ولا كلمات سر جوه أي ملف. أي مفتاح بيتحفظ خارج المستودع.
- لو أداة اتوقفت أو اتأرشفت، بتتشال وتتبدل ببديل شغال.
