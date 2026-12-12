"""Рисует значки vnxBIOLOGY и картинки для Google Play.

Знак — листок с прожилкой в кольце (как LogoMark в приложении), от зелени
листа к бирюзе, на глубоком лесном фоне.

Запуск из mobile/vnxbiology:  python tool/make_icons.py
Нужен Pillow. Шрифт берётся из assets/fonts/Manrope.ttf.
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parent.parent
RES = ROOT / "android/app/src/main/res"
STORE = ROOT / "store"
FONT = ROOT / "assets/fonts/Manrope.ttf"

NAVY_TOP = (12, 42, 39)
NAVY_BOTTOM = (3, 17, 15)
VIOLET = (127, 224, 138)
INDIGO = (46, 196, 182)
TEXT = (234, 247, 241)
DIM = (143, 181, 169)


def font(size, weight=800):
    f = ImageFont.truetype(str(FONT), size)
    try:
        f.set_variation_by_axes([weight])
    except OSError:
        pass
    return f


def vgradient(w, h, top, bottom):
    img = Image.new("RGB", (w, h), top)
    px = img.load()
    for y in range(h):
        t = y / max(1, h - 1)
        c = tuple(round(top[i] + (bottom[i] - top[i]) * t) for i in range(3))
        for x in range(w):
            px[x, y] = c
    return img


def glow(img, center, radius, color, alpha):
    layer = Image.new("RGBA", img.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    x, y = center
    d.ellipse((x - radius, y - radius, x + radius, y + radius), fill=color + (alpha,))
    layer = layer.filter(ImageFilter.GaussianBlur(radius * 0.45))
    img.alpha_composite(layer)


def _bezier(p0, p1, p2, n=64):
    return [
        (
            (1 - t) ** 2 * p0[0] + 2 * (1 - t) * t * p1[0] + t * t * p2[0],
            (1 - t) ** 2 * p0[1] + 2 * (1 - t) * t * p1[1] + t * t * p2[1],
        )
        for t in (i / n for i in range(n + 1))
    ]


def logo(size, monochrome=False):
    """Знак-листок на прозрачном фоне, size×size (рисуем вчетверо крупнее и
    уменьшаем, чтобы края были гладкими)."""
    k = 4
    side = size * k
    c = side / 2
    r = side / 2
    img = Image.new("RGBA", (side, side), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    line = max(2, round(side * 0.035))
    ring = (c - r * 0.92, c - r * 0.92, c + r * 0.92, c + r * 0.92)
    white = (255, 255, 255, 255)
    if monochrome:
        d.ellipse(ring, outline=white, width=line)
    else:
        d.ellipse(ring, fill=VIOLET + (36,), outline=VIOLET + (255,), width=line)
    # Листок с наклоном 30° вправо; прожилки целиком внутри листа, чтобы
    # знак не читался как перечёркнутый круг «запрещено».
    import math

    ang = math.radians(30)

    def rot(x, y):
        dx, dy = x - c, y - c
        return (
            c + dx * math.cos(ang) - dy * math.sin(ang),
            c + dx * math.sin(ang) + dy * math.cos(ang),
        )

    base = (c, c + r * 0.68)
    tip = (c, c - r * 0.68)
    leaf = _bezier(base, (c - r * 0.9, c + r * 0.04), tip) + _bezier(
        tip, (c + r * 0.9, c + r * 0.04), base
    )
    leaf = [rot(x, y) for x, y in leaf]
    mask = Image.new("L", (side, side), 0)
    ImageDraw.Draw(mask).polygon(leaf, fill=255)
    if monochrome:
        fill = Image.new("RGBA", (side, side), white)
    else:
        # Градиент сверху вниз: зелень листа к бирюзе.
        fill = vgradient(side, side, VIOLET, INDIGO).convert("RGBA")
    img.paste(fill, (0, 0), mask)
    vein = Image.new("L", (side, side), 0)
    vd = ImageDraw.Draw(vein)
    w_main = round(r * 0.055)
    w_side = round(r * 0.035)
    vd.line([rot(c, c + r * 0.56), rot(c, c - r * 0.46)], fill=255, width=w_main)
    for y0 in (0.24, -0.06):
        for sx in (-1, 1):
            vd.line(
                [rot(c, c + r * y0), rot(c + sx * r * 0.2, c + r * (y0 - 0.12))],
                fill=255,
                width=w_side,
            )
    if monochrome:
        alpha = img.getchannel("A")
        alpha.paste(0, mask=vein)
        img.putalpha(alpha)
    else:
        img.paste(Image.new("RGBA", (side, side), NAVY_BOTTOM + (255,)), (0, 0), vein)
    return img.resize((size, size), Image.LANCZOS)


def background(size):
    bg = vgradient(size, size, NAVY_TOP, NAVY_BOTTOM).convert("RGBA")
    glow(bg, (size * 0.25, size * 0.2), size * 0.45, VIOLET, 70)
    glow(bg, (size * 0.85, size * 0.8), size * 0.45, INDIGO, 60)
    return bg


def adaptive():
    # Передний план 108dp; безопасная зона — круг 66dp. Знак занимает 42%
    # холста: его углы (≈29.7% от центра) лежат внутри зоны (30.5%),
    # а скругление плиток даёт ещё запас.
    dens = {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}
    for name, k in dens.items():
        side = round(108 * k)
        for mono in (False, True):
            canvas = Image.new("RGBA", (side, side), (0, 0, 0, 0))
            mark = logo(round(side * 0.42), monochrome=mono)
            off = (side - mark.width) // 2
            canvas.alpha_composite(mark, (off, off))
            out = RES / f"drawable-{name}"
            out.mkdir(parents=True, exist_ok=True)
            suffix = "_monochrome" if mono else ""
            canvas.save(out / f"ic_launcher_foreground{suffix}.png")
        # Старые лаунчеры: квадрат со скруглением.
        legacy = round(48 * k)
        icon = background(legacy)
        mark = logo(round(legacy * 0.62))
        off = (legacy - mark.width) // 2
        icon.alpha_composite(mark, (off, off))
        mask = Image.new("L", (legacy, legacy), 0)
        ImageDraw.Draw(mask).rounded_rectangle((0, 0, legacy - 1, legacy - 1), legacy * 0.22, fill=255)
        rounded = Image.new("RGBA", (legacy, legacy), (0, 0, 0, 0))
        rounded.paste(icon, (0, 0), mask)
        (RES / f"mipmap-{name}").mkdir(parents=True, exist_ok=True)
        rounded.save(RES / f"mipmap-{name}/ic_launcher.png")

    anydpi = RES / "mipmap-anydpi-v26"
    anydpi.mkdir(parents=True, exist_ok=True)
    (anydpi / "ic_launcher.xml").write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
        '    <background android:drawable="@color/ic_launcher_background" />\n'
        '    <foreground android:drawable="@drawable/ic_launcher_foreground" />\n'
        '    <monochrome android:drawable="@drawable/ic_launcher_foreground_monochrome" />\n'
        '</adaptive-icon>\n',
        encoding="utf-8",
    )


def store():
    STORE.mkdir(exist_ok=True)
    # Значок для страницы приложения: 512×512, без прозрачности, Play сам
    # скругляет углы.
    icon = background(512)
    mark = logo(300)
    icon.alpha_composite(mark, (106, 106))
    icon.convert("RGB").save(STORE / "icon-512.png")

    # Обложка 1024×500.
    w, h = 1024, 500
    fg = vgradient(w, h, NAVY_TOP, NAVY_BOTTOM).convert("RGBA")
    glow(fg, (180, 90), 300, VIOLET, 70)
    glow(fg, (900, 420), 320, INDIGO, 60)
    mark = logo(220)
    fg.alpha_composite(mark, (110, (h - 220) // 2))
    d = ImageDraw.Draw(fg)
    x = 390
    d.text((x, 200), "vnx", font=font(96, 500), fill=DIM, anchor="ls")
    vnx_w = d.textlength("vnx", font=font(96, 500))
    d.text((x + vnx_w, 200), "BIOLOGY", font=font(96, 800), fill=VIOLET, anchor="ls")
    d.text((x, 270), "Викторина о живой природе", font=font(40, 700), fill=TEXT, anchor="ls")
    d.text((x, 325), "флора · фауна · человек · микромир", font=font(26, 600), fill=DIM, anchor="ls")
    fg.convert("RGB").save(STORE / "feature-1024x500.png")


def tv():
    """Баннер Android TV: 320×180 для лаунчера и 1280×720 для страницы в Play."""

    def banner(w, h):
        img = vgradient(w, h, NAVY_TOP, NAVY_BOTTOM).convert("RGBA")
        glow(img, (w * 0.2, h * 0.3), h * 0.9, VIOLET, 60)
        glow(img, (w * 0.9, h * 0.9), h * 0.9, INDIGO, 55)
        d = ImageDraw.Draw(img)
        mark = logo(round(h * 0.46))
        gap = round(h * 0.12)

        def text_w(size):
            return d.textlength("vnx", font=font(size, 500)) + d.textlength("BIOLOGY", font=font(size, 800))

        # Шрифт подбираем так, чтобы знак и надпись заняли 80% ширины.
        size = round(h * 0.3)
        while mark.width + gap + text_w(size) > w * 0.8 and size > 8:
            size -= 1
        total = mark.width + gap + text_w(size)
        x0 = round((w - total) / 2)
        img.alpha_composite(mark, (x0, (h - mark.height) // 2))
        tx = x0 + mark.width + gap
        ty = h // 2
        d.text((tx, ty), "vnx", font=font(size, 500), fill=DIM, anchor="lm")
        vnx_w = d.textlength("vnx", font=font(size, 500))
        d.text((tx + vnx_w, ty), "BIOLOGY", font=font(size, 800), fill=VIOLET, anchor="lm")
        return img.convert("RGB")

    out = RES / "drawable-xhdpi"
    out.mkdir(parents=True, exist_ok=True)
    banner(320, 180).save(out / "banner.png")
    banner(1280, 720).save(STORE / "tv-banner-1280x720.png")


def ios():
    """Значок iOS: один 1024×1024 без прозрачности, остальные размеры
    Xcode делает сам; углы скругляет система."""
    out = ROOT / "ios/Runner/Assets.xcassets/AppIcon.appiconset"
    for old in out.glob("*.png"):
        old.unlink()
    icon = background(1024)
    mark = logo(600)
    icon.alpha_composite(mark, (212, 212))
    icon.convert("RGB").save(out / "AppIcon-1024.png")
    (out / "Contents.json").write_text(
        '{\n'
        '  "images" : [\n'
        '    {\n'
        '      "filename" : "AppIcon-1024.png",\n'
        '      "idiom" : "universal",\n'
        '      "platform" : "ios",\n'
        '      "size" : "1024x1024"\n'
        '    }\n'
        '  ],\n'
        '  "info" : {\n'
        '    "author" : "xcode",\n'
        '    "version" : 1\n'
        '  }\n'
        '}\n',
        encoding="utf-8",
    )


if __name__ == "__main__":
    import sys

    # «tv» — только баннеры телевизора, остальные картинки не трогаем.
    if sys.argv[1:] == ["tv"]:
        tv()
    elif sys.argv[1:] == ["ios"]:
        ios()
    else:
        adaptive()
        store()
        tv()
        ios()
    print("готово")
