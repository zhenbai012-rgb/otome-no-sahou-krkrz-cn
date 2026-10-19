"""Visualise the installed fallbacks vs the vanilla extracted files, and read the driver contract."""
import json
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
RES = MOD / "resources/gfx/nephthys/temple_v1"
AUDIT = Path.home() / ".codex/isaac-environment-audit-20261019/resources/gfx"
OUT = Path(r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview")

man = json.loads((RES / "binding-manifest.json").read_text(encoding="utf-8"))
print("driver_contract:")
print(json.dumps(man["native_grid_sprites"]["driver_contract"], ensure_ascii=False, indent=2)[:2000])

pairs = [("door fallback", RES / "native_door_fallback.png", AUDIT / "grid/door_01_normaldoor.png"),
         ("rock fallback", RES / "native_rock_fallback.png", AUDIT / "grid/rocks_basement.png")]

font = ImageFont.truetype("C:/Windows/Fonts/consola.ttf", 18)
SC = 2
rows = []
for tag, inst, ref in pairs:
    a = Image.open(inst).convert("RGBA")
    b = Image.open(ref).convert("RGBA")
    rows.append((tag, a.resize((a.width * SC, a.height * SC), Image.NEAREST),
                 b.resize((b.width * SC, b.height * SC), Image.NEAREST)))

W = max(a.width + b.width for _, a, b in rows) + 60
H = sum(max(a.height, b.height) for _, a, b in rows) + 40 * len(rows) + 20
sheet = Image.new("RGB", (W, H), (26, 26, 30))
d = ImageDraw.Draw(sheet)
y = 10
for tag, a, b in rows:
    d.text((10, y), "%s   LEFT = installed in mod      RIGHT = vanilla game file" % tag,
           fill=(255, 255, 120), font=font)
    y += 30
    sheet.paste(a.convert("RGB"), (10, y))
    sheet.paste(b.convert("RGB"), (30 + a.width, y))
    y += max(a.height, b.height) + 12
sheet.save(OUT / "fallback_vs_vanilla.png")
print("saved", sheet.size)
