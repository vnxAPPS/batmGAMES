"""Рисует значки vnxLOGIC и картинки для Google Play.

Знак — ромб ◇ (как LogoMark в приложении): фиолетовый контур, внутри
закрашенный ромб и точка, на тёмно-синем фоне.

Запуск из mobile/vnxlogic:  python tool/make_icons.py
Нужен Pillow. Шрифт берётся из assets/fonts/Manrope.ttf.
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parent.parent
RES = ROOT / "android/app/src/main/res"
STORE = ROOT / "store"
FONT = ROOT / "assets/fonts/Manrope.ttf"

NAVY_TOP = (17, 26, 61)
NAVY_BOTTOM = (5, 10, 28)
VIOLET = (169, 139, 255)
INDIGO = (110, 139, 255)
TEXT = (234, 241, 255)
DIM = (141, 155, 192)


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


def _diamond(side, scale, fill=None, outline=None, width=0, round_frac=0.16):
    """Ромб: квадрат со скруглёнными углами, повёрнутый на 45°."""
    sq = round(side * scale / 1.4142)
    tile = Image.new("RGBA", (side, side), (0, 0, 0, 0))
    off = (side - sq) // 2
    ImageDraw.Draw(tile).rounded_rectangle(
        (off, off, off + sq, off + sq), radius=sq * round_frac, fill=fill, outline=outline, width=width
    )
    return tile.rotate(45, resample=Image.BICUBIC)


def logo(size, monochrome=False):
    """Знак ◇ на прозрачном фоне, size×size (рисуем вчетверо крупнее и
    уменьшаем, чтобы края были гладкими)."""
    k = 4
    side = size * k
    img = Image.new("RGBA", (side, side), (0, 0, 0, 0))
    line = max(2, round(side * 0.035))
    if monochrome:
        img.alpha_composite(_diamond(side, 0.94, outline=(255, 255, 255, 255), width=line))
        img.alpha_composite(_diamond(side, 0.5, fill=(255, 255, 255, 255), round_frac=0.12))
        hole = Image.new("L", (side, side), 0)
        r = side * 0.05
        ImageDraw.Draw(hole).ellipse((side / 2 - r, side / 2 - r, side / 2 + r, side / 2 + r), fill=255)
        alpha = img.getchannel("A")
        alpha.paste(0, mask=hole)
        img.putalpha(alpha)
    else:
        img.alpha_composite(_diamond(side, 0.94, fill=VIOLET + (36,), outline=VIOLET + (255,), width=line))
        img.alpha_composite(_diamond(side, 0.5, fill=VIOLET + (255,), round_frac=0.12))
        d = ImageDraw.Draw(img)
        r = side * 0.05
        d.ellipse((side / 2 - r, side / 2 - r, side / 2 + r, side / 2 + r), fill=NAVY_BOTTOM + (255,))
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
    features()


# Обложка 1024×500 на каждый язык страницы в Play: английская — основная
# (её видят все страны без своего перевода), русская и турецкая — для
# переводов страницы.
FEATURE_TEXT = {
    "en": ("Logic built on four laws", "textbook · syllogisms · knights and knaves"),
    "ru": ("Логика на четырёх законах", "учебник · силлогизмы · рыцари и лжецы"),
    "tr": ("Dört ilkeye dayalı mantık", "ders kitabı · kıyaslar · şövalyeler ve yalancılar"),
}


def features():
    STORE.mkdir(exist_ok=True)
    for lang, (title, line) in FEATURE_TEXT.items():
        name = "feature-1024x500.png" if lang == "en" else f"feature-1024x500-{lang}.png"
        feature(title, line).save(STORE / name)


def feature(title, line):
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
    d.text((x + vnx_w, 200), "LOGIC", font=font(96, 800), fill=VIOLET, anchor="ls")
    # Строки не длиннее правого поля: шрифт уменьшается, пока не влезет.
    def fit(text, size, weight):
        while d.textlength(text, font=font(size, weight)) > w - x - 40:
            size -= 1
        return font(size, weight)

    d.text((x, 270), title, font=fit(title, 40, 700), fill=TEXT, anchor="ls")
    d.text((x, 325), line, font=fit(line, 26, 600), fill=DIM, anchor="ls")
    return fg.convert("RGB")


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
            return d.textlength("vnx", font=font(size, 500)) + d.textlength("LOGIC", font=font(size, 800))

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
        d.text((tx + vnx_w, ty), "LOGIC", font=font(size, 800), fill=VIOLET, anchor="lm")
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

    # «tv» — только баннеры телевизора, «features» — только обложки Play,
    # остальные картинки не трогаем.
    if sys.argv[1:] == ["tv"]:
        tv()
    elif sys.argv[1:] == ["features"]:
        features()
    elif sys.argv[1:] == ["ios"]:
        ios()
    else:
        adaptive()
        store()
        tv()
        ios()
    print("готово")
