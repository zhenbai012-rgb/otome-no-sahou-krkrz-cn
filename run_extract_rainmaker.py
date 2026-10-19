import sys
sys.argv = [
    "isaac_unpack.py",
    "extract",
    r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources\packed\afterbirthp.a",
    r"C:\Users\27828\Desktop\woork\isaac_rainmaker",
    "rainmaker",
    "--filelist",
    r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\tools\ResourceExtractor\filelist.txt",
]
import isaac_unpack
isaac_unpack.main()
