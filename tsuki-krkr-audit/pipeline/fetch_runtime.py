# -*- coding: utf-8 -*-
"""
重新下载/装配运行环境（runtime/ 不在 git 里，换机器时用这个）。

依赖：Python 3.10+，py7zr（python -m pip install py7zr）
网络：GitHub 直连可能被阻断，脚本会自动试多个镜像。

    python pipeline/fetch_runtime.py
    python pipeline/stage_run.py
"""
import os, shutil, subprocess, sys, urllib.request, zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RT = ROOT / "runtime"
KRKRZ = "https://github.com/krkrz/krkrz/releases/download/1.4.0r2/krkrz_20171225r2.7z"
KAG3 = "https://github.com/krkrz/kag3/archive/refs/heads/master.zip"
MIRRORS = ["https://gh-proxy.com/", "https://ghfast.top/", "https://ghp.ci/",
           "https://mirror.ghproxy.com/", ""]
KRKRZ_SIZE = 4330388


def fetch(url, dest, expect_min=100000):
    for m in MIRRORS:
        full = m + url if m else url
        try:
            print(f"  尝试 {full[:90]}")
            req = urllib.request.Request(full, headers={"User-Agent": "Mozilla/5.0"})
            with urllib.request.urlopen(req, timeout=45) as r, open(dest, "wb") as f:
                shutil.copyfileobj(r, f)
            size = dest.stat().st_size
            if size >= expect_min:
                print(f"  成功：{size} 字节")
                return True
            print(f"  太小（{size}），换下一个")
        except Exception as e:
            print(f"  失败：{str(e)[:70]}")
    return False


def main():
    RT.mkdir(parents=True, exist_ok=True)
    tmp = RT / "_dl"
    tmp.mkdir(exist_ok=True)

    # 1) krkrz 引擎
    if (RT / "krkrz_20171225" / "tvpwin32.exe").exists():
        print("krkrz 已存在，跳过")
    else:
        print("下载 krkrz 1.4.0r2 ...")
        arc = tmp / "krkrz.7z"
        if not fetch(KRKRZ, arc, KRKRZ_SIZE - 100):
            print("krkrz 下载失败，可手动下载后放到", arc)
            return 1
        try:
            import py7zr
        except ImportError:
            print("安装 py7zr ...")
            subprocess.run([sys.executable, "-m", "pip", "install", "py7zr"], check=True)
            import py7zr
        with py7zr.SevenZipFile(arc, "r") as z:
            z.extractall(str(RT))
        print("已解压", RT / "krkrz_20171225")

    # 2) KAG3 模板
    if (RT / "kag3src" / "kag3-master" / "data" / "system" / "MainWindow.tjs").exists():
        print("KAG3 已存在，跳过")
    else:
        print("下载 KAG3 模板 ...")
        z = tmp / "kag3.zip"
        if not fetch(KAG3, z, 100000):
            print("KAG3 下载失败")
            return 1
        with zipfile.ZipFile(z) as f:
            f.extractall(str(RT / "kag3src"))
        print("已解压", RT / "kag3src" / "kag3-master" / "data")

    shutil.rmtree(tmp, ignore_errors=True)
    print("\n完成。接着运行：python pipeline/stage_run.py")
    return 0


if __name__ == "__main__":
    sys.exit(main())
