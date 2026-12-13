#!/usr/bin/env python3
"""يبني فيديو من فولدر صور + ملف صوت واحد.

الاستخدام:
    python slideshow_from_images.py images/ voice.wav -o episode.mp4
    python slideshow_from_images.py images/ voice.wav -o episode.mp4 --seconds 6

لو --seconds مش متحدد، مدة كل صورة = مدة الصوت ÷ عدد الصور.
محتاج MoviePy 2:  pip install "moviepy>=2"
"""
import argparse
import glob
import os

from moviepy import AudioFileClip, ImageClip, concatenate_videoclips

EXTS = (".png", ".jpg", ".jpeg", ".webp")


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("images", help="فولدر الصور")
    p.add_argument("audio", help="ملف الصوت (التعليق)")
    p.add_argument("-o", "--out", default="video.mp4")
    p.add_argument("--seconds", type=float, default=None, help="مدة كل صورة بالثواني")
    p.add_argument("--fps", type=int, default=30)
    p.add_argument("--size", default="1920x1080")
    a = p.parse_args()

    files = sorted(f for f in glob.glob(os.path.join(a.images, "*")) if f.lower().endswith(EXTS))
    if not files:
        raise SystemExit("مفيش صور في الفولدر: " + a.images)

    audio = AudioFileClip(a.audio)
    per = a.seconds if a.seconds else audio.duration / len(files)
    w, h = (int(x) for x in a.size.lower().split("x"))

    clips = []
    for f in files:
        clip = ImageClip(f).with_duration(per)
        clip = clip.resized(height=h)
        if clip.w > w:
            clip = clip.resized(width=w)
        clips.append(clip)

    video = concatenate_videoclips(clips, method="compose").with_audio(audio)
    video.write_videofile(a.out, fps=a.fps, codec="libx264", audio_codec="aac")
    print("تم:", a.out)


if __name__ == "__main__":
    main()
