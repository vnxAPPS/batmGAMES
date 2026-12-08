"""Скриншоты для страницы vnxMATH в Google Play: снимок экрана с эмулятора на
фоне в стиле приложения и подпись сверху, как принято в магазине.

Снимки берутся из артефакта screens-… прогона CI (эмулятор телефона,
1080×1920). Подписи — только то, что игра действительно умеет.

Запуск из mobile/vnxmath:
    python tool/make_store_screens.py <папка со снимками эмулятора>
Результат — store/screenshots/1-…png … 6-…png, 1080×1920.
"""
import sys
from pathlib import Path

from PIL import Image, ImageDraw

from make_icons import DIM, MINT, STORE, TEXT, background, font

W, H = 1080, 1920
OUT = STORE / "screenshots"

# Снимок эмулятора → заголовок, пояснение.
SHOTS = [
    ("01-home.png", "1-home.png", "60 числовых загадок", "Найди закономерность и впиши ответ"),
    ("02-level1.png", "2-task.png", "Задание в каждой загадке", "Понятно с первого взгляда"),
    ("05-level2.png", "3-kinds.png", "Пять видов головоломок", "Ряды, пирамиды, фигуры, таблицы, треугольники"),
    ("06-hint.png", "4-hint.png", "Подсказка, если застрял", "А если нужно — и сам ответ"),
    ("04-correct.png", "5-correct.png", "Объяснение после ответа", "Видно, почему ответ верный"),
    ("07-levels.png", "6-levels.png", "Без рекламы и интернета", "Прогресс хранится на телефоне"),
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
    OUT.mkdir(parents=True, exist_ok=True)
    for old in OUT.glob("*.png"):
        old.unlink()
    for src, dst, title, subtitle in SHOTS:
        compose(src_dir / src, title, subtitle).save(OUT / dst)
    print("готово:", ", ".join(s[1] for s in SHOTS))
