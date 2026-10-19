import shutil
src = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\isaac-ng.exe"
dst = r"C:\Users\27828\Desktop\woork\isaac-ng.exe"
shutil.copy2(src, dst)
print("copied")
