"""Скриншоты для страницы vnxMATH в Google Play: снимок экрана с эмулятора на
фоне в стиле приложения и подпись сверху, как принято в магазине.

Снимки берутся из артефакта screens-… прогона CI (эмулятор телефона,
1080×1920) на нужном языке. Подписи — только то, что игра действительно
умеет; на трёх языках страниц Play.

Запуск из mobile/vnxmath:
    python tool/make_store_screens.py <папка со снимками эмулятора> [ru|en|tr]
Результат — store/screenshots/<язык>/1-…png … 7-…png, 1080×1920.
"""
import sys
from pathlib import Path

from PIL import Image, ImageDraw

from make_icons import DIM, MINT, STORE, TEXT, background, font

W, H = 1080, 1920

# Снимок эмулятора (по концу имени: «…-home.png») → имя файла и подписи
# (заголовок, пояснение) по языкам.
SHOTS = [
    ("home", "1-home.png", {
        "ru": ("100 числовых загадок", "Найди закономерность и впиши ответ"),
        "en": ("100 number riddles", "Spot the pattern and type the answer"),
        "tr": ("100 sayı bilmecesi", "Kuralı bul ve cevabı yaz"),
    }),
    ("daily", "2-daily.png", {
        "ru": ("Загадка дня", "Новая каждый день — не прерывай серию"),
        "en": ("A riddle of the day", "A new one every day — keep your streak"),
        "tr": ("Günün bilmecesi", "Her gün yenisi — serini bozma"),
    }),
    ("level1", "3-task.png", {
        "ru": ("Задание в каждой загадке", "Понятно с первого взгляда"),
        "en": ("A clear task in every riddle", "You see what to do at a glance"),
        "tr": ("Her bilmecede açık bir görev", "Ne yapılacağı ilk bakışta belli"),
    }),
    ("level2", "4-kinds.png", {
        "ru": ("Пять видов головоломок", "Ряды, пирамиды, фигуры, таблицы, треугольники"),
        "en": ("Five kinds of puzzles", "Sequences, pyramids, shapes, grids, triangles"),
        "tr": ("Beş tür bulmaca", "Diziler, piramitler, şekiller, tablolar, üçgenler"),
    }),
    ("hint", "5-hint.png", {
        "ru": ("Подсказка, если застрял", "А если нужно — и сам ответ"),
        "en": ("A hint when you are stuck", "And the answer itself, if you need it"),
        "tr": ("Takılırsan ipucu", "Gerekirse cevabın kendisi de"),
    }),
    ("correct", "6-correct.png", {
        "ru": ("Объяснение после ответа", "Видно, почему ответ верный"),
        "en": ("An explanation after each answer", "See why the answer is right"),
        "tr": ("Her cevaptan sonra açıklama", "Cevabın neden doğru olduğunu gör"),
    }),
    ("levels", "7-levels.png", {
        "ru": ("Без рекламы и интернета", "Прогресс хранится на телефоне"),
        "en": ("No ads, works offline", "Your progress stays on your phone"),
        "tr": ("Reklam yok, internetsiz çalışır", "İlerlemen telefonunda kalır"),
    }),
]



def rounded(img, radius):
    mask = Image.new("L", img.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, img.width - 1, img.height - 1), radius, fill=255)
    out = Image.new("RGBA", img.size, (0, 0, 0, 0))
    out.paste(img, (0, 0), mask)
    return out


def fit_text(d, text, weight, size, max_w):
    while d.textlength(text, font=font(size, weight)) > max_w and size > 20:
        size -= 2
    return font(size, weight)


def compose(src, title, subtitle):
    canvas = background(H).crop(((H - W) // 2, 0, (H - W) // 2 + W, H))
    d = ImageDraw.Draw(canvas)
    f_title = fit_text(d, title, 800, 76, W - 120)
    f_sub = fit_text(d, subtitle, 600, 40, W - 120)
    d.text((W / 2, 150), title, font=f_title, fill=TEXT + (255,), anchor="mm")
    d.text((W / 2, 238), subtitle, font=f_sub, fill=DIM + (255,), anchor="mm")

    shot = Image.open(src).convert("RGB")
    target_h = 1500
    target_w = round(shot.width * target_h / shot.height)
    shot = rounded(shot.resize((target_w, target_h), Image.LANCZOS), 56)
    x = (W - target_w) // 2
    y = H - target_h - 90
    # Тонкая мятная рамка вокруг экрана.
    frame = Image.new("RGBA", canvas.size, (0, 0, 0, 0))
    ImageDraw.Draw(frame).rounded_rectangle(
        (x - 6, y - 6, x + target_w + 6, y + target_h + 6), 62, outline=MINT + (150,), width=4
    )
    canvas.alpha_composite(frame)
    canvas.alpha_composite(shot, (x, y))
    return canvas.convert("RGB")


if __name__ == "__main__":
    src_dir = Path(sys.argv[1])
    lang = sys.argv[2] if len(sys.argv) > 2 else "ru"
    out = STORE / "screenshots" / lang
    out.mkdir(parents=True, exist_ok=True)
    for old in out.glob("*.png"):
        old.unlink()
    for name, dst, captions in SHOTS:
        title, subtitle = captions[lang]
        # Номер снимка в прогоне CI меняется, когда добавляется шаг, поэтому
        # снимок ищется по концу имени.
        (src,) = sorted(src_dir.glob(f"[0-9][0-9]-{name}.png"))
        compose(src, title, subtitle).save(out / dst)
    print("готово:", lang, ", ".join(s[1] for s in SHOTS))
