# Video_Automation — المونتاج وإنتاج الفيديو

المرحلة الرابعة: صور + تعليق + ترجمة → ملف MP4 نهائي.

## الأدوات

| الأداة | الوظيفة | الرخصة | الرابط |
|---|---|---|---|
| FFmpeg | المحرك الأساسي: دمج، قص، ترجمة، ضغط | LGPL-2.1+ / GPL-2+ | https://github.com/FFmpeg/FFmpeg |
| MoviePy | مونتاج برمجي بالبايثون | MIT | https://github.com/Zulko/moviepy |
| auto-editor | قص الصمت تلقائياً | Unlicense | https://github.com/WyattBlue/auto-editor |
| LosslessCut | قص سريع بدون إعادة ترميز | GPL-2.0 | https://github.com/mifi/lossless-cut |
| HandBrake | تصدير نهائي وضغط | GPL-2.0 | https://github.com/HandBrake/HandBrake |
| SubtitleEdit | تحرير ملفات SRT | MIT | https://github.com/SubtitleEdit/subtitleedit |
| yt-dlp | تنزيل مواد مرجعية | Unlicense | https://github.com/yt-dlp/yt-dlp |

## السكريبتات الجاهزة

| الملف | بيعمل إيه |
|---|---|
| `slideshow_from_images.py` | يبني فيديو من فولدر صور + ملف صوت، ويقسم الوقت بالتساوي |
| `burn_subtitles.sh` | يحرق الترجمة العربية على الفيديو |
| `srt_from_whisperx.sh` | يطلع SRT بتوقيت دقيق من ملف الصوت |

## أوامر سريعة

```bash
# فيديو من صور + تعليق
python slideshow_from_images.py images/ voice_final.wav -o episode.mp4

# ترجمة من الصوت
./srt_from_whisperx.sh voice_final.wav

# حرق الترجمة
./burn_subtitles.sh episode.mp4 episode.srt final.mp4
```

## إعدادات تصدير مناسبة ليوتيوب

- المقاس 1920x1080، 30 إطار/ثانية.
- H.264 + AAC، والصوت 48kHz.
- ارفع الماستر بجودة عالية، ويوتيوب هو اللي هيضغط.
