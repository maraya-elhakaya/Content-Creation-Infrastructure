# Visuals — الصور والمرئيات

المرحلة الثالثة: صور المشاهد. كل مشهد في السكريبت بيطلع له صورة واحدة على الأقل.

## الأدوات

### ComfyUI — https://github.com/Comfy-Org/ComfyUI (GPL-3.0)
توليد الصور محلياً بمسارات عمل مرئية. هو الأساس عندنا.
- الإضافات والموديلات بتتدارك من ComfyUI-Manager: https://github.com/Comfy-Org/ComfyUI-Manager (GPL-3.0)
- قاعدة ثابتة: نفس الستايل في كل صور الحلقة، ومقاس واحد 1920x1080.

### rembg — https://github.com/danielgatis/rembg (MIT)
إزالة الخلفية.
```bash
pip install "rembg[cli]"
rembg i input.png output.png        # صورة واحدة
rembg p in_folder out_folder        # فولدر كامل
```
سكريبت جاهز: [`remove_bg.sh`](remove_bg.sh)

### Upscayl — https://github.com/upscayl/upscayl (AGPL-3.0)
برنامج بواجهة لتكبير الصور وتحسين وضوحها (x2 / x4). مناسب قبل المونتاج لو الصور صغيرة.

## قواعد جودة سريعة

- صورة واحدة كل ٥–٨ ثواني كافية للسرد الهادئ.
- تجنب الأيدي والوجوه القريبة لو الموديل بيلخبط فيها.
- مشهد ليلي = إضاءة ليلية في الوصف، وإلا هتطلع صور نهار.
- راجع كل صورة قبل ما تدخل المونتاج، مش بعد التصدير.
