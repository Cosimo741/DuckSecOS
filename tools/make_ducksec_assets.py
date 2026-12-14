#!/usr/bin/env python3
"""Generate DuckSecOS v0.2 branding assets (duck everywhere).

Draws the classic side-view rubber duck in a teal-ringed circle and
renders: 4 wallpaper variants, logo/icons at several sizes, SDDM
background, syslinux splash, avatar and a preview sheet.
"""
import math, os, random
from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = os.path.expanduser("~/workspace/ducksecos/ducksecos-profile/airootfs")
PREVIEW = os.path.expanduser("~/workspace/your_files/ducksecos/ducksecos-v02-preview.png")

def font(size, bold=True):
    paths = ["/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf" if bold
             else "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"]
    for p in paths:
        if os.path.exists(p):
            return ImageFont.truetype(p, size)
    return ImageFont.load_default()

def duck(size):
    """Classic rubber duck side view inside dark circle with teal ring."""
    S = size * 4
    img = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    m = S * 0.02
    d.ellipse([m, m, S - m, S - m], fill=(10, 18, 28, 255),
              outline=(240, 248, 255, 255), width=int(S * 0.012))
    r = S * 0.045
    d.ellipse([r, r, S - r, S - r], outline=(45, 212, 191, 255), width=int(S * 0.010))
    # body
    d.ellipse([S*0.20, S*0.55, S*0.86, S*0.82], fill=(248, 250, 252, 255))
    # tail up
    d.polygon([(S*0.74, S*0.60), (S*0.90, S*0.46), (S*0.86, S*0.68)],
              fill=(248, 250, 252, 255))
    # head
    d.ellipse([S*0.34, S*0.24, S*0.74, S*0.64], fill=(248, 250, 252, 255))
    # flat wide beak pointing left
    d.polygon([(S*0.16, S*0.47), (S*0.40, S*0.40), (S*0.42, S*0.52), (S*0.24, S*0.54)],
              fill=(245, 158, 11, 255))
    d.line([(S*0.18, S*0.505), (S*0.41, S*0.475)], fill=(180, 83, 9, 255), width=int(S*0.008))
    # eye with sparkle
    ex, ey, er = S*0.52, S*0.42, S*0.035
    d.ellipse([ex-er, ey-er, ex+er, ey+er], fill=(10, 18, 28, 255))
    d.ellipse([ex-er*0.35, ey-er*0.55, ex+er*0.25, ey+er*0.05], fill=(255,255,255,255))
    # wing
    d.arc([S*0.44, S*0.58, S*0.78, S*0.84], start=15, end=165,
          fill=(13, 148, 136, 255), width=int(S*0.014))
    return img.resize((size, size), Image.LANCZOS)

def gradient(w, h, stops):
    img = Image.new("RGB", (w, h))
    px = img.load()
    for y in range(h):
        for x in range(0, w, 4):
            t = (x / w * 0.65 + y / h * 0.35)
            for i in range(len(stops) - 1):
                if stops[i][0] <= t <= stops[i+1][0]:
                    f = (t - stops[i][0]) / max(stops[i+1][0] - stops[i][0], 1e-6)
                    c = tuple(int(stops[i][1][k] + (stops[i+1][1][k] - stops[i][1][k]) * f)
                              for k in range(3))
                    break
            else:
                c = stops[-1][1]
            for dx in range(4):
                if x + dx < w:
                    px[x+dx, y] = c
    return img

VARIANTS = [
    ("ducksecos-wallpaper.png", [(0,(8,25,35)),(.5,(17,58,66)),(1,(65,41,90))], (45,212,191)),
    ("ducksecos-wallpaper-2.png", [(0,(20,16,48)),(.5,(49,32,86)),(1,(13,84,92))], (167,139,250)),
    ("ducksecos-wallpaper-3.png", [(0,(6,32,42)),(.5,(10,74,84)),(1,(24,48,96))], (56,189,248)),
    ("ducksecos-wallpaper-4.png", [(0,(34,18,52)),(.5,(76,29,82)),(1,(12,64,70))], (244,114,182)),
]

def wallpaper(stops, accent, label=None):
    w, h = 1920, 1080
    img = gradient(w, h, stops).convert("RGBA")
    glow = Image.new("RGBA", (w, h), (0,0,0,0))
    gd = ImageDraw.Draw(glow)
    gd.ellipse([w*0.62, -h*0.35, w*1.25, h*0.55], fill=accent + (70,))
    gd.ellipse([-w*0.25, h*0.55, w*0.35, h*1.3], fill=(99,102,241,55))
    img = Image.alpha_composite(img, glow.filter(ImageFilter.GaussianBlur(160)))
    d = ImageDraw.Draw(img)
    random.seed(42)
    for _ in range(140):  # bubbles / particles
        x, y, r = random.uniform(0,w), random.uniform(0,h), random.uniform(1.5,5)
        d.ellipse([x-r,y-r,x+r,y+r], fill=(255,255,255,random.randint(25,90)))
    for i in range(5):  # soft waves bottom
        yy = h*0.86 + i*26
        pts = [(x, yy + math.sin(x/240 + i)*14) for x in range(0, w+40, 40)]
        d.line(pts, fill=accent + (36,), width=3)
    dk = duck(340)
    img.alpha_composite(dk, (w-430, 70))
    d = ImageDraw.Draw(img)
    d.text((w-260, 445), "DuckSecOS", font=font(64), fill=(255,255,255,255), anchor="ma")
    d.text((w-260, 525), "made by DuckSec", font=font(30, False),
           fill=(165,243,252,255), anchor="ma")
    if label:
        d.text((70, h-110), label, font=font(34), fill=(255,255,255,200))
    return img.convert("RGB")

def save(img, *parts):
    path = os.path.join(ROOT, *parts)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    img.save(path, format="PNG")
    print(path, img.size)

def main():
    labels = ["1 · Daily", "2 · Lab", "3 · Code", "4 · Chill"]
    walls = []
    for (name, stops, accent), label in zip(VARIANTS, labels):
        img = wallpaper(stops, accent, label)
        walls.append(img)
        save(img, "usr/share/backgrounds/ducksecos", name)
        save(img, "usr/share/wallpapers/DuckSecOS/contents/images", name)
    # animated wallpaper plugin fallback image
    save(walls[0], "usr/share/plasma/wallpapers/org.ducksec.wallpaper/contents/images",
         "fallback.png")
    logo = duck(512)
    save(logo, "usr/share/pixmaps/ducksecos.png")
    save(logo, "usr/share/plasma/wallpapers/org.ducksec.wallpaper/contents/images", "duck.png")
    save(logo, "usr/share/sddm/themes/ducksecos", "duck.png")
    save(walls[0], "usr/share/sddm/themes/ducksecos", "background.png")
    for s in (16, 22, 24, 32, 48, 64, 128, 256, 512):
        save(duck(s), f"usr/share/icons/hicolor/{s}x{s}/apps", "ducksecos.png")
    save(duck(256), "etc/skel", ".face.icon")
    save(duck(256), "home/duck", ".face.icon")
    save(duck(256), "var/lib/AccountsService/icons", "duck")
    # syslinux splash (640x480 png)
    splash = walls[0].resize((640, 480))
    save(splash, "usr/share/ducksecos", "syslinux-splash.png")
    # preview sheet 2x2 + login mock strip
    sheet = Image.new("RGB", (1280, 800), (10, 18, 28))
    for i, img in enumerate(walls):
        sheet.paste(img.resize((640, 360)), ((i % 2) * 640, (i // 2) * 360))
    sheet.paste(duck(80).convert("RGB"), (600, 720))
    os.makedirs(os.path.dirname(PREVIEW), exist_ok=True)
    sheet.save(PREVIEW)
    print(PREVIEW, sheet.size)

if __name__ == "__main__":
    main()
