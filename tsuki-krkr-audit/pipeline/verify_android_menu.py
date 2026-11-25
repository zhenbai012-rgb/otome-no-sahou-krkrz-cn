"""Exercise KAG's actual derived menu class in the existing TJS engine/XP3 reader."""
from host_process import wait_engine
import json
from pathlib import Path
import shutil
import subprocess

from host_process import write_test_xp3 as write_xp3

ROOT = Path(__file__).resolve().parents[1]
WORK = Path(r"D:\Dev\TsukiAndroid\tjs-menu-contract")


def main():
    WORK.mkdir(exist_ok=True)
    engine = WORK / "test-engine.exe"
    if not engine.exists():
        shutil.copy2(ROOT / "runtime/run/tvpwin32.exe", engine)
    script = '''
Debug.logLocation = System.exePath;
Debug.startLogToFile();
System.exceptionHandler = function(e) { Debug.message("MENU_CONTRACT_FAIL: " + e.message); System.exit(); return true; };
Scripts.execStorage("菜单校验.tjs");
Scripts.execStorage("Menus.tjs");
var root = new MenuItem(void);
var one = new KAGMenuItem(void, "one", 1, void, false);
var two = new KAGMenuItem(void, "two", 1, void, false);
root.add(one); root.add(two);
one.checked = true; two.checked = true;
if(one.checked || !two.checked || root.children.count != 2) throw "radio state mismatch";
one.enabled = false;
if(one.enabled) throw "enabled state mismatch";
root.remove(one);
if(root.children.count != 1 || one.parent !== void) throw "tree state mismatch";
Debug.message("MENU_CONTRACT_PASS");
System.exit();
'''
    write_xp3(WORK / "data.xp3", {
        "startup.tjs": script.encode("utf-8"),
        "菜单校验.tjs": (ROOT / "android/probe/kag_menu_state.tjs").read_bytes(),
        "Menus.tjs": (ROOT / "runtime/run/data/system/Menus.tjs").read_bytes(),
    })
    with (WORK / "stdout.txt").open("wb") as out:
        p = subprocess.Popen([str(engine)], cwd=WORK, stdout=out, stderr=subprocess.STDOUT,
                             creationflags=subprocess.CREATE_NO_WINDOW)
        try:
            wait_engine(p,12)
        except subprocess.TimeoutExpired:
            p.terminate()
            p.wait()
    output = (WORK / "stdout.txt").read_bytes().decode("cp932", errors="replace")
    ok = "MENU_CONTRACT_PASS" in output and "MENU_CONTRACT_FAIL" not in output and "exception occured" not in output
    report = {"ok": ok, "exit_code": p.returncode,
              "checks": ["XP3 index and UTF-16 Chinese filename read by the real engine",
                         "KAGMenuItem inheritance", "radio-group exclusivity",
                         "enabled property override", "menu tree removal"],
              "android_runtime_verified": False}
    (WORK / "result.json").write_text(json.dumps(report, indent=2), encoding="utf-8")
    print(json.dumps(report, indent=2))
    if not ok:
        print(output[-2500:])
        raise SystemExit(1)


if __name__ == "__main__":
    main()
