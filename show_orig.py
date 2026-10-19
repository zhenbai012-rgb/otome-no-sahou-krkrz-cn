import numpy as np
from PIL import Image
import os

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx\backdrop\13_the burning basement.png"
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"
os.makedirs(OUT, exist_ok=True)
im = Image.open(ORIG).convert("RGBA")
# composite over magenta so alpha reads clearly
bg = Image.new("RGBA", im.size, (255, 0, 255, 255))
bg.alpha_composite(im)
bg.convert("RGB").resize((im.width * 2, im.height * 2), Image.NEAREST).save(os.path.join(OUT, "orig_backdrop_2x.png"))

# also the aligned
im2 = Image.open(r"C:\Users\27828\Desktop\woork\pyramid_aligned\native\temple_walls_and_floor.png").convert("RGBA")
bg2 = Image.new("RGBA", im2.size, (255, 0, 255, 255))
bg2.alpha_composite(im2)
bg2.convert("RGB").resize((im2.width * 2, im2.height * 2), Image.NEAREST).save(os.path.join(OUT, "aligned_backdrop_2x.png"))
print("ok", im.size)
