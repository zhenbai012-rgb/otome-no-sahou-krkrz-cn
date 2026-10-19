import sys
sys.argv = [
    "isaac_unpack.py",
    "list",
    r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources\packed\afterbirthp.a",
    "--filelist",
    r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\tools\ResourceExtractor\filelist.txt",
]
import isaac_unpack
isaac_unpack.main()
