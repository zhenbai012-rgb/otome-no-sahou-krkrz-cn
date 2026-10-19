p = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\tools\ResourceExtractor\filelist.txt"
for i,line in enumerate(open(p,"r",encoding="utf-8",errors="ignore"),1):
    if "halo" in line.lower():
        print(i, line.strip())
