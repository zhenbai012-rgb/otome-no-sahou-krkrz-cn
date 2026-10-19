from PIL import Image
import os
base = r"C:\Users\27828\Desktop\woork\halo_extract\resources\gfx"
for name in ["static_halo.png","static_halo_prerendered.png"]:
    im = Image.open(os.path.join(base,name))
    print(name, im.size, im.mode)
    im = im.convert("RGBA")
    w,h=im.size
    for p in [(0,0),(w//2,h//2),(w//2,0),(w//4,h//2),(w//2,h//4),(3*w//8,h//2),(w//2,3*h//8)]:
        print(p, im.getpixel(p))
    alphas = im.getchannel("A")
    print("alpha extrema", alphas.getextrema())
