# -*- coding: utf-8 -*-
"""
旧版调试 UI 生成器，仍含手绘控件、拼接与缩放近似，尚非原始数据的完整复刻。

2026-11-13：已证伪“中文 UI 无法解出”的旧结论。指定汉化 EXE 的完整素材
见 extracted_cn/；按原始命令导出的新资源清单见 build/source-config/manifest.json。
设置页须按该原始资源与容器动画返工，禁止将本文件的旧近似实现当作验收依据。

依据：
  extracted/data12/avg2/imoscripter_template_message.txt
    $full01  =mode:stack, file:WindowFrame_Full,   textarea:920:1000, pri:1100
    $window01=mode:cls,   file:WindowFrame_Window, textarea:920:300,  pri:1100
    $fontdef =fontsize:24:24
  extracted/data11/avg/window/layout_window.s
    NameText  /ts,0,0,400,50  /o,"[f,1][s,20,20][c,$FFFFFFFF]【名前】"
    SysButton[2..10] = QSave / QLoad / Return / Save / Load / Config / Skip / Auto / Log
    \\li,0 = 普通图   \\li,1 = 点亮图
  extracted/data11/avg/window/windowframe_window.b
    这是一个 abmp 容器，内含 11 层合法 PNG：
      1270x224 × 5   外框（花纹边 + 透明内部）
      1210x186 × 5   内层纸纹面板，偏移 (30,19) 正好填满外框内部
      300x50   × 1   发丝细边（尺寸与原框不一致，缩放规则未在解包文件中体现，
                     叠加会画错位置，故不采用）
  extracted/data0/system/etc/game.dat   ScreenWidth=1280 ScreenHeight=720

产物（runtime/run/data/）：
  image/msgfull.png      全屏模式框体 1280x720
  image/msgwindow.png    窗口模式框体 1280x300（真实花纹框，纵向九宫格拉伸）
  image/sys/<name>.png   9 个系统按钮的 3 帧横排（0 普通 / 1 按下 / 2 悬停）
  sound/sys_on*.wav      按钮音效
  scenario/ui_init.ks    UI 初始 position
  system/sysbuttons.ks   系统按钮条（KAG3 ButtonLayer，盖在消息层之上）

KAG3 的消息层盖在所有图形层之上，把按钮贴在层里会被框体挡住（「按钮跑到
对话框后面」的根因）。所以按钮不画进框体图，而是用 ButtonLayer 建在
fore.base 下、absolute 高于 message0 的独立层上，既能悬停/按下换图，
也不会被消息层遮住。
"""
import io
import shutil
import struct
from collections import OrderedDict
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "extracted" / "data11" / "avg" / "window"
MISC = ROOT / "extracted" / "data11" / "misc"
DATA = ROOT / "runtime" / "run" / "data"
DST = DATA / "image"
SND = DATA / "sound"
SYS = DATA / "system"

W, H = 1280, 720
FRAME_H = 300
FRAME_TOP = H - FRAME_H          # 420

WIN_W = 1270                     # 外框原始宽度
WIN_X = (W - WIN_W) // 2         # 5，两侧各 5px
WIN_SLICE_Y = 64                 # 纵向九宫格保留高度（花纹角不被拉伸）

PNG_MAGIC = b"\x89PNG\r\n\x1a\n"

# layout_window.s 的 SysButton[2..10]：文件名 + 点击动作
BTNS = [
    ("qsave",  "qsave01.png",  "qsave02.png",  "qsave"),
    ("qload",  "qload01.png",  "qload02.png",  "qload"),
    ("back",   "return01.png", "return02.png", "back"),
    ("save",   "save01.png",   "save02.png",   "save"),
    ("load",   "load01.png",   "load02.png",   "loadmenu"),
    ("config", "config01.png", "config02.png", "config"),
    ("skip",   "skip01.png",   "skip02.png",   "skip"),
    ("auto",   "auto01.png",   "auto02.png",   "auto"),
    ("log",    "log01.png",    "log02.png",    "log"),
]
BTN_STEP = 90                    # layout_window.s 里 \p 的 x 步长
BTN_LEFT = (W - (88 + 8 * BTN_STEP)) // 2   # 236，整排居中
BTN_TOP = 664                    # 框内按钮行上沿（frame 420..720，行高 27）

SE_FILES = ("sys_onmouse.wav", "sys_onclick.wav",
            "sys_onclick02.wav", "sys_oncancel.wav")


# ----------------------------------------------------------------- abmp 容器 --
def _png_stream_len(data, off):
    """按 PNG 块结构算出一个 PNG 流的总长度，异常返回 -1。"""
    if data[off:off + 8] != PNG_MAGIC:
        return -1
    p = off + 8
    while p + 8 <= len(data):
        ln = struct.unpack_from(">I", data, p)[0]
        typ = data[p + 4:p + 8]
        p += 12 + ln
        if typ == b"IEND":
            return p - off
        if ln > len(data):
            return -1
    return -1


def load_abmp(path):
    """读 abmp 容器，按出现顺序返回内嵌的合法 PNG。"""
    data = Path(path).read_bytes()
    out, pos = [], 0
    while True:
        i = data.find(PNG_MAGIC, pos)
        if i < 0:
            break
        ln = _png_stream_len(data, i)
        if ln > 0:
            out.append(Image.open(io.BytesIO(data[i:i + ln])).convert("RGBA"))
        pos = i + 8
    return out


def merge_layers(layers):
    """同尺寸的图层按序 alpha 叠加，返回 {size: Image}。"""
    groups = OrderedDict()
    for im in layers:
        groups.setdefault(im.size, []).append(im)
    merged = OrderedDict()
    for size, ims in groups.items():
        canvas = Image.new("RGBA", size, (0, 0, 0, 0))
        for im in ims:
            canvas.alpha_composite(im)
        merged[size] = canvas
    return merged


# ------------------------------------------------------------------- 九宫格 --
def stretch_v(src, W_, H_, iy):
    """纵向九宫格拉伸：上下 iy 像素原样保留，中段整体拉伸。

    竖直线条沿自身方向插值，不会糊；只有中间的平纹会被拉长。
    """
    iw, ih = src.size
    if ih - 2 * iy <= 0 or H_ - 2 * iy <= 0:
        return src.resize((W_, H_), Image.LANCZOS)
    out = Image.new("RGBA", (W_, H_), (0, 0, 0, 0))
    mh = H_ - 2 * iy
    out.alpha_composite(src.crop((0, 0, iw, iy)).resize((W_, iy), Image.LANCZOS), (0, 0))
    out.alpha_composite(src.crop((0, iy, iw, ih - iy)).resize((W_, mh), Image.LANCZOS), (0, iy))
    out.alpha_composite(src.crop((0, ih - iy, iw, ih)).resize((W_, iy), Image.LANCZOS), (0, iy + mh))
    return out


# --------------------------------------------------------------- 消息窗框体 --
def build_window_frame():
    """外框 + 内层纸纹面板合成出真实消息窗，再纵向拉伸到 1280x300。"""
    merged = merge_layers(load_abmp(SRC / "windowframe_window.b"))
    if len(merged) < 2:
        raise RuntimeError("windowframe_window.b 里没找到外框/内板两组图层")
    order = sorted(merged, key=lambda s: s[0] * s[1], reverse=True)
    outer = merged[order[0]]
    inner = merged[order[1]]
    ow, oh = outer.size
    iw, ih = inner.size
    win = outer.copy()
    win.alpha_composite(inner, ((ow - iw) // 2, (oh - ih) // 2))
    art = stretch_v(win, WIN_W, FRAME_H, WIN_SLICE_Y)
    canvas = Image.new("RGBA", (W, FRAME_H), (0, 0, 0, 0))
    canvas.alpha_composite(art, (WIN_X, 0))
    out = DST / "msgwindow.png"
    canvas.save(out)
    print("  框体图层 %d 组：外框 %dx%d + 内板 %dx%d"
          % (len(merged), ow, oh, iw, ih))
    return out


def build_msgfull():
    """Original image slot + ABLayer alpha + *MesAlpha/default WindowAlpha."""
    from scene_contract import full_frame
    contract,raw=full_frame()
    im = Image.open(io.BytesIO(raw)).convert("RGBA")
    assert im.size == (W, H), f"尺寸异常 {im.size}"
    im.save(DST/'msgfull_native.png')
    im.putalpha(im.getchannel('A').point(lambda a:a*contract['effective_tint_alpha']//255))
    out = DST / "msgfull.png"
    im.save(out)
    return out


def build_button_strips():
    """9 个按钮各做一条 3 帧横排：0 普通 / 1 按下 / 2 悬停。

    ButtonLayer 按 width = imageWidth \\ 3 切帧，所以必须严格 3 等分。
    原版 \\li 只有两态（普通 / 点亮），按下与悬停共用点亮图。

    文件名 sys_<name>.png 平铺在 image/ 下：Kirikiri 的
    Storages.addAutoPath 只对「不含路径分隔符」的名字生效，写成
    sys/qsave.png 会去 data/sys/ 找，直接报「不能打开文件」。
    """
    d = DST
    d.mkdir(parents=True, exist_ok=True)
    n = 0
    for name, normal, lit, _act in BTNS:
        pn, pl = SRC / normal, SRC / lit
        if not (pn.exists() and pl.exists()):
            print("    [skip] 缺图", normal, lit)
            continue
        a = Image.open(pn).convert("RGBA")
        b = Image.open(pl).convert("RGBA")
        if a.size != b.size:
            b = b.resize(a.size, Image.LANCZOS)
        strip = Image.new("RGBA", (a.width * 3, a.height), (0, 0, 0, 0))
        strip.alpha_composite(a, (0, 0))
        strip.alpha_composite(b, (a.width, 0))
        strip.alpha_composite(b, (a.width * 2, 0))
        strip.save(d / ("sys_" + name + ".png"))
        if name=='auto':
            active=Image.new('RGBA',strip.size)
            for i in range(3):active.alpha_composite(b,(a.width*i,0))
            active.save(d/'sys_auto_active.png')
        n += 1
    return n


def copy_sys_se():
    SND.mkdir(parents=True, exist_ok=True)
    n = 0
    for f in SE_FILES:
        p = MISC / f
        if p.exists():
            shutil.copy2(p, SND / f)
            n += 1
    return n


def copy_icons():
    n = 0
    for name in ("click.png", "close01.png", "close02.png",
                 "volumedisp__1.png", "volumedisp__2.png"):
        p = SRC / name
        if p.exists():
            shutil.copy2(p, DST / name.lower())
            n += 1
    from qlie_templates import virtual_file
    for source, target in (("script/view/ViewZoom_n.png", "view_zoom.png"),
                           ("script/view/ViewBack_n.png", "view_back.png")):
        p = virtual_file(source)
        if p is not None:
            shutil.copy2(p, DST / target)
            n += 1
    return n


def build_sysaux_hit():
    """Transparent 3-frame strip: ButtonLayer supplies hit/hover/press only."""
    out = DST / "sysaux_hit.png"
    Image.new("RGBA", (36 * 3, 36), (0, 0, 0, 0)).save(out)
    return out


def build_flash():
    """闪白层（原版 フラッシュ*.png 全为 0 字节，用同尺寸白层等价还原）。"""
    im = Image.new("RGBA", (W, H), (255, 255, 255, 210))
    out = DST / "flash.png"
    im.save(out)
    return out


# ----------------------------------------------------------------- UI 脚本 --
def build_ui_init():
    """启动默认窗口模式；剧本里的 ^message,$full01 会切到全屏模式。"""
    lines = [
        "; 原版 UI 皮肤 —— 按 imoscripter_template_message.txt 的两种模式切换",
        "; $window01 = mode:cls   / WindowFrame_Window / textarea 920x300",
        "; $full01   = mode:stack / WindowFrame_Full   / textarea 920x1000",
        '[position layer=message0 page=fore frame="msgwindow" '
        'left=0 top=420 width=1280 height=300 '
        'marginl=175 margint=44 marginr=175 marginb=60 visible=true]',
        "; CursorImage/Click.b is created by QMesWait; no static [glyph].",
        "[return]",
    ]
    p = DATA / "scenario" / "ui_init.ks"
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return p


TJS_HEAD = """; ============================================================
; 系统按钮条 —— 由 pipeline/build_ui_assets.py 生成，请勿手改
;
; 依据 extracted/data11/avg/window/layout_window.s 的 SysButton[2..10]
;   \\li,0 = 普通图  \\li,1 = 点亮图（原版只有两态，按下与悬停共用点亮图）
; 图形 sys/<name>.png 为 3 帧横排：0 普通 / 1 按下 / 2 悬停，
; ButtonLayer 自动按 width = imageWidth \\ 3 切帧。
;
; 为什么不用 [button]：KAG3 的 [button] 是消息层的子对象，[cm] 清层会把
; 它一起销毁，每翻一页都要重建 9 个；而且消息层会盖住图形层。
; 这里直接用 ButtonLayer 建在 fore.base 下，absolute 高于 message0，
; 一次创建、常驻、可悬停换图。
; ============================================================

[iscript]

global.SysButtons = %%[];

global.SysButtons.LIST = [
%s
];

global.SysButtons.LEFT    = %d;
global.SysButtons.TOP     = %d;
global.SysButtons.WIDTH   = %d;
global.SysButtons.HEIGHT  = %d;
global.SysButtons.STEP    = %d;
global.SysButtons.ORIGINS = [ [%d,%d], [%d,%d] ]; // source full / window layouts
global.SysButtons.setLayout = function(mode)
{
	var p=global.SysButtons.ORIGINS[mode=="full"?0:1];
	global.SysButtons.LEFT=p[0];global.SysButtons.TOP=p[1];
	if(global.SysButtons.auxLayout)global.SysButtons.auxLayout(mode);
};
global.SysButtons.visibleFlag = true;
global.SysButtons.QUICK   = 100;       // 快速存档槽位：100 个正常格之外的 data100
global.SysButtons.ZORDER  = 1900000;   // 高于 message0(1000000)，低于消息履历(2000000)
global.SysButtons.SEBUF   = 5;         // 界面音专用缓冲，避开语音(0)与剧本 SE(1..3)

global.SysButtons.layers  = [];
global.SysButtons.inited  = false;

class SysButtonLayer extends ButtonLayer
{
	var act, spec, animOwner, containerKey, replacements, baseX, baseY, auxClickUntil, auxStateStart, auxMotionName, auxAlpha, auxTarget, auxFrom, auxStart, auxTime;

	function SysButtonLayer(win, par, action)
	{
		super.ButtonLayer(win, par);
		act = action;
	}

	function onExecute(x, y, button, shift)
	{
		if(button == global.mbLeft) global.SysButtons.exec(this.act, this);
	}

	function onMouseEnter()
	{
		super.onMouseEnter(...);
		global.SysButtons.se("sys_onmouse.wav");
	}

	function onMouseDown()
	{
		super.onMouseDown(...);
		global.SysButtons.se("sys_onclick02.wav");
	}
}

global.SysButtonLayer = SysButtonLayer;

global.SysButtons.se = function(name)
{
	try { global.kag.se[global.SysButtons.SEBUF].play(%%[storage: name]); } catch(e) { }
};

global.SysButtons.dbg = function(msg)
{
	// 只在调试构建里看得到（dm 走 stdout），正式运行无副作用
	try { dm("SysButtons: " + msg); } catch(e) { }
};

global.SysButtons.hit = function(x, y)
{
	for(var i=0;i<global.SysButtons.layers.count;i++) {
		var l=global.SysButtons.layers[i];
		if(l.visible && x>=l.left && x<l.left+l.width && y>=l.top && y<l.top+l.height)return true;
	}
	if(global.SysButtons.auxHit && global.SysButtons.auxHit(x,y))return true;
	return false;
};

global.SysButtons.exec = function(act, source)
{
	global.SysButtons.se("sys_onclick.wav");
	if(act.indexOf("aux:") == 0) { global.SysButtons.execAux(act.substr(4), source); return; }

	if(act == "qsave")
	{
		try { global.SL.saveSlot(global.SysButtons.QUICK,true); }
		catch(e) { global.SysButtons.dbg("qsave 失败: " + e.message); }
		return;
	}
	if(act == "qload")
	{
		try { global.SL.loadSlot(global.SysButtons.QUICK); }
		catch(e) { global.SysButtons.dbg("qload 失败: " + e.message); }
		return;
	}
	if(act == "back")
	{
		if(global.kag.goBackMenuItem !== void) global.kag.goBackMenuItem.click();
		return;
	}
	if(act == "save")
	{
		// 原版 layout_window.s 的 Save 按钮绑的是 @@!Save —— 打开存档画面
		global.SL.open("save");
		return;
	}
	if(act == "loadmenu")
	{
		// 原版 layout_window.s 的 Load 按钮绑的是 @@!Load —— 打开读档画面
		global.SL.open("load");
		return;
	}
	if(act == "skip")
	{
		global.QReader.toggleButtonSkip();
		return;
	}
	if(act == "auto")
	{
		global.QReader.toggleAuto();
		return;
	}
	if(act == "log")
	{
		global.QReader.logOpen();
		return;
	}
	if(act == "config")
	{
		// 原版 layout_window.s 的 Config 按钮绑 @@!Config —— 打开配置画面
		if(global.CFG !== void) global.CFG.open();
		else global.SysButtons.cycleSpeed();   // 兜底：CFG 没加载时至少不是死键
		return;
	}
};

// 三档速度直接取 MainWindow.tjs 的 chSpeeds = %%[ fast:10, normal:30, slow:50 ]，
// 不自造数值：这样 setUserSpeed() 算出来的 chSpeed 和存档里的 userChSpeed
// 都落在引擎认识的档位上。
global.SysButtons.SPEEDS     = [10, 30, 50];
global.SysButtons.SPEEDNAMES = ["快", "普通", "慢"];
global.SysButtons.speedIdx   = 1;      // 与默认 userChSpeed = 30(普通) 对齐

global.SysButtons.cycleSpeed = function()
{
	global.SysButtons.speedIdx = (global.SysButtons.speedIdx + 1) %% global.SysButtons.SPEEDS.count;
	var v = global.SysButtons.SPEEDS[global.SysButtons.speedIdx];
	// 必须写 userChSpeed 后再调 setUserSpeed()。
	// setUserSpeed() 在每次翻页/存读档时都会被调用（MainWindow.tjs
	// 2416 / 2499 / 2608），只改 chSpeed 会被它按 userChSpeed 覆写回去；
	// 而 userChSpeed 会随书签存进 scflags.userChSpeed，重启后仍生效。
	try
	{
		global.kag.userChSpeed = v;
		global.kag.setUserSpeed();
	}
	catch(e) { global.SysButtons.dbg("setUserSpeed 失败: " + e.message); }
	global.SysButtons.toast("文字速度 " + global.SysButtons.SPEEDNAMES[global.SysButtons.speedIdx]);
};

global.SysButtons.notice = null;
global.SysButtons.timer  = null;

global.SysButtons.toast = function(text)
{
	try
	{
		if(global.SysButtons.notice === null)
		{
			var l = new global.Layer(global.kag, global.kag.fore.base);
			l.absolute = global.SysButtons.ZORDER + 100;
			l.setSize(240, 38);
			l.font.height = 20;
			l.font.face = "SimHei";
			l.visible = false;
			global.SysButtons.notice = l;
		}
		var l = global.SysButtons.notice;
		l.face = global.dfAlpha;
		l.colorRect(0, 0, 240, 38, 0xC0000000);   // 半透明黑底
		l.drawText(14, 9, text, 0xffffffff, 255);
		l.setPos(520, 596);
		l.visible = true;
		if(global.SysButtons.timer === null)
		{
			global.SysButtons.timer = new global.Timer(function()
			{
				if(global.SysButtons.notice !== null) global.SysButtons.notice.visible = false;
			}, '');
		}
		global.SysButtons.timer.interval = 1300;
		global.SysButtons.timer.enabled = false;
		global.SysButtons.timer.enabled = true;
	}
	catch(e) { }
};

global.SysButtons.init = function()
{
	if(global.SysButtons.inited) return;
	global.SysButtons.inited = true;

	var i, it, b;
	for(i = 0; i < global.SysButtons.LIST.count; ++i)
	{
		it = global.SysButtons.LIST[i];
		b = new global.SysButtonLayer(global.kag, global.kag.fore.base, it.act);
		b.loadImages("sys_" + it.name + ".png");
		b.setPos(global.SysButtons.LEFT + i * global.SysButtons.STEP, global.SysButtons.TOP);
		b.absolute = global.SysButtons.ZORDER + i;
		b.visible = true;
		global.SysButtons.layers.push(b);
		global.SysButtons.dbg("btn " + it.name + " size=" + b.width + "x" + b.height
			+ " pos=" + b.left + "," + b.top + " abs=" + b.absolute
			+ " visible=" + b.visible + " enabled=" + b.enabled
			+ " hitType=" + b.hitType + " parent=" + (b.parent !== null));
	}

	// 点在按钮条上时不触发「翻页」，否则一次点击既执行功能又推进正文
	try
	{
		global.kag.leftClickHook.push(function()
		{
			var pl = global.kag.primaryLayer;
			if(pl === void) return false;
			return global.SysButtons.hit(pl.cursorX, pl.cursorY);
		});
	}
	catch(e) { global.SysButtons.dbg("leftClickHook 注册失败: " + e.message); }
};

global.SysButtons.setVisible = function(b)
{
	// 存档画面打开时整条按钮要收起来：它比画面层低，虽然被挡住，
	// 但层的命中测试不看遮挡关系，不收起来会误触 QSave 之类。
	var i;
	global.SysButtons.visibleFlag = b;
	for(i = 0; i < global.SysButtons.layers.count; ++i)
	{
		try { global.SysButtons.layers[i].visible = b; } catch(e) { }
	}
	if(global.SysButtons.auxVisible)global.SysButtons.auxVisible(b);
};

global.SysButtons.init();

[endscript]

[return]
"""


def _sys_aux_data():
    """Original SysButton[0,1,11..13] layout position, container and slots."""
    from source_ui_assets import objects, values
    wanted = (0, 1, 11, 12, 13)
    result = {}
    cursor = {}
    for flavor in ('avg', 'avg2'):
        for mode in ('window', 'full'):
            rows = objects(f'{flavor}/window/layout_{mode}.s')
            result[(flavor, mode)] = []
            for idx in wanted:
                o = next(x for x in rows if x['name'] == f'SysButton[{idx}]')
                p = values(o, 'p')[-1]
                slots = [''] * 3
                for slot, filename in values(o, 'li'):
                    # Missing loose PNGs (Voice/Title) keep the container's
                    # original embedded member; do not invent a replacement.
                    from qlie_templates import virtual_file
                    if virtual_file(flavor + '/window/' + filename) is not None:
                        slots[int(slot)] = filename
                while slots and slots[-1] == '':
                    slots.pop()
                us = values(o, 'us')
                result[(flavor, mode)].append(dict(
                    id=idx, x=int(p[0]), y=int(p[1]),
                    container='avg/window/' + values(o, 'l')[-1][0].lower(),
                    group=us[0][0] if us else '',
                    callback=us[0][1].lstrip('@!') if us and len(us[0]) > 1 else '',
                    slots=slots))
            c = next(x for x in rows if x['name'] == 'CursorImage')
            cp = values(c, 'p')[-1]
            cursor[(flavor, mode)] = [int(cp[0]), int(cp[1])]
    for mode in ('window', 'full'):
        assert result[('avg', mode)] == result[('avg2', mode)], ('AVG/AVG2 SysButton layout differs', mode)
        assert cursor[('avg', mode)] == cursor[('avg2', mode)], ('AVG/AVG2 CursorImage differs', mode)
    return result, cursor


def build_sysaux_tjs():
    aux, cursor = _sys_aux_data()

    def entries(mode):
        return ',\n'.join(
            '\t%%[ id: %d, x: %d, y: %d, container: "%s", group: "%s", callback: "%s", slots: [%s] ]'
            % (o['id'], o['x'], o['y'], o['container'], o['group'], o['callback'],
               ','.join('"%s"' % s for s in o['slots'])) for o in aux[('avg', mode)])

    template = '''

// ---- Original auxiliary SysButton[0,1,11..13] and wait cursor ------------
global.SysButtons.AUX = [
@WINDOW_ENTRIES@
];
global.SysButtons.AUX_ORIGINS = %[
	window: [ @WINDOW_ORIGINS@ ],
	full:   [ @FULL_ORIGINS@ ]
];
global.QMesWaitData = %[
	positions: %[ window: [@CURSOR_WINDOW@], full: [@CURSOR_FULL@] ],
	anchor: [70,70], size: [32,33], priority: 1550
];
global.SysButtons.auxLayers = [];

global.SysButtons.execAux = function(callback, source)
{
	if(typeof global.QReader == "undefined") return;
	if(global.QReader.modal != "" || global.System.getTickCount() < global.QReader.inputUntil) return;
	if(source !== void) source.auxClickUntil = global.System.getTickCount() + 260;
	global.SysButtons.se("sys_onclick.wav");
	if(typeof global.QSystem != "undefined") global.QSystem.dispatch(callback);
	else global.SysButtons.dbg("QSystem missing for " + callback);
};

global.SysButtons.setupExtras = function()
{
	for(var i = 0; i < global.SysButtons.AUX.count; ++i)
	{
		var o = global.SysButtons.AUX[i];
		var b = new global.SysButtonLayer(global.kag, global.kag.fore.base, "aux:" + o.callback);
		b.loadImages("sysaux_hit.png");
		b.spec = o; b.baseX = o.x; b.baseY = o.y; b.auxClickUntil = 0; b.auxStateStart = global.System.getTickCount(); b.auxMotionName = "";
		b.containerKey = global.QABMPData.aliases[o.container];
		if(b.containerKey === void) throw "Original SysButton container missing: " + o.container;
		b.animOwner = %[live: true, project: false, priority: 950000 + 1550 + o.id];
		b.replacements = %[];
		for(var j = 0; j < o.slots.count; ++j)
		{
			var name = o.slots[j];
			if(name == "") continue;
			var storage = global.QABMPData.window_replacements[name.toLowerCase()];
			if(storage !== void) b.replacements[j] = storage;
		}
		b.absolute = 950000 + 1550 + o.id;
		b.visible = false;
		b.setPos(o.x - 18, o.y - 18);
		global.SysButtons.auxLayers.push(b);
	}
	global.SysButtons.auxLayout("window");
};

global.SysButtons.auxLayout = function(mode)
{
	var rows = global.SysButtons.AUX_ORIGINS[mode == "full" ? "full" : "window"];
	for(var i = 0; i < global.SysButtons.auxLayers.count; ++i)
	{
		var l = global.SysButtons.auxLayers[i], p = rows[i];
		l.baseX = p[0]; l.baseY = p[1];
		l.setPos(p[0] - 18, p[1] - 18);
	}
};

global.SysButtons.auxVisible = function(b)
{
	if(b)
	{
		var now = global.System.getTickCount();
		global.SysButtons.refreshAux(now, typeof global.QReader != "undefined" ? global.QReader.toolbarOffset(now) : 0);
		return;
	}
	for(var i = 0; i < global.SysButtons.auxLayers.count; ++i)
	{
		var l = global.SysButtons.auxLayers[i];
		l.visible = false; if(l.animOwner.root !== void) l.animOwner.root.visible = false;
	}
};

global.SysButtons.auxHit = function(x, y)
{
	for(var i = 0; i < global.SysButtons.auxLayers.count; ++i)
	{
		var l = global.SysButtons.auxLayers[i];
		if(l.visible && l.enabled && x >= l.left && x < l.left + l.width && y >= l.top && y < l.top + l.height) return true;
	}
	return false;
};

global.SysButtons.refreshAux = function(now)
{
	if(typeof global.QReader == "undefined") return;
	var q = global.QReader;
	var show = global.SysButtons.visibleFlag && q.sourceMessageShow && !global.kag.messageLayerHiding &&
	           q.frameMode=="window" && q.modal == "" && !(typeof global.CFG != "undefined" && global.CFG.isOpen) &&
	           !(typeof global.SL != "undefined" && global.SL.isOpen) &&
	           !(typeof global.QTransitions != "undefined" && global.QTransitions.locked());
	var fadeTime=250;
	if(typeof global.QReaderData!="undefined")fadeTime=global.QReaderData.interface_hide.time;
	if(!(+q.setting("SysEffectSpeed")))fadeTime=0;
	var hideTarget=(typeof q.toolbar!="undefined" && q.toolbar.to!=0);
	for(var i=0;i<global.SysButtons.auxLayers.count;++i)
	{
		var l=global.SysButtons.auxLayers[i];
		var target=show && !hideTarget ? 255 : 0;
		if(l.auxAlpha===void){l.auxAlpha=target;l.auxTarget=target;l.auxFrom=target;l.auxStart=now;l.auxTime=fadeTime;}
		if(target!=l.auxTarget){
			l.auxFrom=l.auxAlpha;l.auxTarget=target;l.auxStart=now;l.auxTime=fadeTime;
			global.SysButtons.dbg("aux fade slot="+i+" from="+l.auxFrom+" to="+target+" ms="+fadeTime);
		}
		else if(l.auxTime>0 && now-l.auxStart>=l.auxTime)l.auxAlpha=l.auxTarget;
		else if(l.auxTime>0){var fp=global.Math.min(1,global.Math.max(0,(now-l.auxStart)/l.auxTime));l.auxAlpha=int(l.auxFrom+(l.auxTarget-l.auxFrom)*fp);}
		else l.auxAlpha=l.auxTarget;
		var on=show && l.auxAlpha>0;
		if(hideTarget && fadeTime==0)on=false;
		if(q.frameMode!="window"){on=false;l.auxAlpha=0;l.auxTarget=0;}
		l.visible=on;l.enabled=on && now>=q.inputUntil;
		if(!on){
			l.Butt_mouseOn=false;l.Butt_mouseDown=false;l.auxClickUntil=0;
			if(l.animOwner.root!==void){l.animOwner.root.visible=false;l.animOwner.root.opacity=0;}
			continue;
		}
		if(l.animOwner.root!==void)l.animOwner.root.opacity=255;
		// i<2 || i>10: aux buttons only change colour alpha, never position.
		l.setPos(l.baseX-18,l.baseY-18);
		var motion="*OffMouse";
		if(!l.enabled)motion="*Disable";
		else if(l.auxClickUntil>now)motion="*OnClick";
		else if(l.Butt_mouseDown)motion="*OnMouseDown";
		else if(l.Butt_mouseOn)motion="*OnMouse";
		if(l.auxMotionName!=motion){l.auxMotionName=motion;l.auxStateStart=now;}
		var bundle=global.QABMP.data(l.containerKey),mi=-1;
		for(var j=0;j<bundle.motions.count;++j)if(bundle.motions[j].name==motion){mi=j;break;}
		if(mi<0)for(var j=0;j<bundle.motions.count;++j)if(bundle.motions[j].name=="*OffMouse"){mi=j;break;}
		l.animOwner.matrix=global.QABMP.pose(l.baseX,l.baseY,0,1,1,1,0,0,0,0,0);
		global.QABMP.render(l.animOwner,l.containerKey,now-l.auxStateStart,void,[],l.replacements,mi,[255,255,255,l.auxAlpha]);
	}
};
global.SysButtons.auxTick = function(now, dy) { global.SysButtons.refreshAux(now, dy); };

'''
    template = template.replace('@WINDOW_ENTRIES@', entries('window'))
    template = template.replace('@WINDOW_ORIGINS@', ', '.join('[%d,%d]' % (o['x'], o['y']) for o in aux[('avg', 'window')]))
    template = template.replace('@FULL_ORIGINS@', ', '.join('[%d,%d]' % (o['x'], o['y']) for o in aux[('avg', 'full')]))
    template = template.replace('@CURSOR_WINDOW@', '%d,%d' % tuple(cursor[('avg', 'window')]))
    template = template.replace('@CURSOR_FULL@', '%d,%d' % tuple(cursor[('avg', 'full')]))
    return template


def build_sysbuttons_ks():
    # 注意：TJS2 的字典字面量里 => 形式要求键是字符串字面量，
    # 裸标识符键只能用 name: value 这种冒号形式（KAG3 源码里的写法）。
    items = ",\n".join(
        '\t%%[ name: "%s", act: "%s" ]' % (name, act)
        for name, _n, _l, act in BTNS
    )
    strip = SRC / BTNS[0][1]
    with Image.open(strip) as im:
        bw, bh = im.size
    from source_ui_assets import objects,values
    from qlie_templates import virtual_file
    from qlie_animation import parse_animation
    positions=[]
    for layout in ['full','window']:
        rows=objects('avg/window/layout_'+layout+'.s')
        positions.append([list(map(int,values(next(o for o in rows if o['name']==f'SysButton[{i}]'),'p')[-1][:2])) for i in range(2,11)])
    a=parse_animation(virtual_file('avg/window/button_l.b').read_bytes())
    k=next(t['frames'][0] for t in a['motions'][0]['layers'] if t['enabled'] and t['channel']==0 and t['frames'][0][1]==4)
    origins=[(int(p[0][0]+k[33]-bw*k[28]/100),int(p[0][1]+k[34]-bh*k[29]/100)) for p in positions]
    left,top=origins[1]
    step=positions[0][1][0]-positions[0][0][0]
    assert all(p[0]==row[0][0]+i*step and p[1]==row[0][1] for row in positions for i,p in enumerate(row))
    text = TJS_HEAD % (items, left, top, bw, bh, step, *origins[0], *origins[1])
    p = SYS / "sysbuttons.ks"
    SYS.mkdir(parents=True, exist_ok=True)
    p.write_text(text, encoding="utf-8")
    # Auxiliary buttons are a pure TJS data/runtime include, loaded by
    # qlie_reader.ks after sysbuttons.ks has exported SysButtonLayer.
    aux = build_sysaux_tjs()
    (SYS / "qlie_sysaux_data.tjs").write_text(aux + "\nglobal.SysButtons.setupExtras();\n", encoding="utf-8")
    return p


# ============================================================ 存档/读档界面 ==
# 依据 extracted/data11/script/saveload/ 的全部原版素材与脚本：
#   layout_save.s / layout_load.s  —— 坐标（槽位、页码、底部按钮）
#   common.s                       —— 槽位文字组成与缩略图索引
#   main_save.s / main_load.s      —— 分页、页数、存读切换
# 槽位框 Save_Data.b = [435x120 普通, 435x120 点亮, 160x90 空图, 300x50, 38x14]
# 页码 Button_Page.b = [40x40 第1页普通, 40x40 第1页点亮]，第 2..10 页是
#   Page0201.png..Page1002.png 散图（Page0101/0102 就是 Button_Page.b 的两帧，
#   所以解包里“缺” page0101.png 并不是丢文件）。
SLSRC = ROOT / "extracted" / "data11" / "script" / "saveload"
CFGSRC = ROOT / "extracted" / "data11" / "script" / "config"

def _strip3(a, b):
    """把「普通图 / 点亮图」拼成 ButtonLayer 认的 3 帧横排。"""
    s = Image.new("RGBA", (a.width * 3, a.height), (0, 0, 0, 0))
    s.alpha_composite(a, (0, 0))
    s.alpha_composite(b, (a.width, 0))
    s.alpha_composite(b, (a.width * 2, 0))
    return s


def build_saveload_assets():
    import fix_dpng

    from qlie_templates import virtual_file
    def original(name):return virtual_file("script/saveload/"+name)
    made = 0

    def put(im, name):
        nonlocal made
        im.save(DST / name)
        made += 1

    # Keep original RGBA, including the intended translucency, labels and rules.
    for mode in ("save", "load"):
        blob=fix_dpng.convert(original(mode+"_back.png").read_bytes())
        put(Image.open(io.BytesIO(blob)).convert("RGBA"),"sl_"+mode+"_back.png")
        slot=load_abmp(original(mode+"_data.b"))
        put(slot[0],"sl_"+mode+"_slot.png")
        put(slot[1],"sl_"+mode+"_slot_on.png")
        if mode=="save":
            s_normal=slot[0]
            put(_strip3(slot[0],slot[1]),"sl_slot3.png")
            put(slot[0],"sl_slot.png")
            put(slot[1],"sl_slot_on.png")
            put(slot[2],"sl_nodata.png")

    # 槽位点击层：435x120 × 3 帧，全幅 alpha=1 的白。
    # 为什么不用槽位框本身接点击：框有圆角、右上缺口，htMask 只认像素，
    # 边缘附近的点击会漏；而且框下面还压着文字层，谁先命中和 z 序缠在一起。
    # 单独铺一层 alpha=1 的白：整块矩形必定命中，0.4% 的白肉眼看不出来。
    # 注意不能用 opacity 去压——opacity 会乘进 alpha，乘完是 0，htMask 就不认了。
    hit_w, hit_h = s_normal.size
    hit_f = Image.new("RGBA", (hit_w, hit_h), (255, 255, 255, 1))
    put(_strip3(hit_f, hit_f.copy()), "sl_hit.png")

    # 页码：第 1 页用 Button_Page.b 的两帧，第 2..10 页用散图
    pb = load_abmp(original("button_page.b"))
    put(_strip3(pb[0], pb[1]), "sl_pg1.png")
    put(pb[1], "sl_pgon1.png")                   # 当前页高亮用点亮帧
    for i in range(2, 11):
        a = Image.open(original("page%02d01.png" % i)).convert("RGBA")
        b = Image.open(original("page%02d02.png" % i)).convert("RGBA")
        put(_strip3(a, b), "sl_pg%d.png" % i)
        put(b, "sl_pgon%d.png" % i)

    put(_strip3(Image.open(original("pageprev01.png")).convert("RGBA"),
                Image.open(original("pageprev02.png")).convert("RGBA")), "sl_prev.png")
    put(_strip3(Image.open(original("pagenext01.png")).convert("RGBA"),
                Image.open(original("pagenext02.png")).convert("RGBA")), "sl_next.png")

    # 底部系统按钮：Button_Sys.b 底座 + Sys_*.png 文字层
    # 注意尺寸：load/save 的标签是 132x31，与 Button_Sys.b 完全一致，可以叠；
    # copy/delete 的标签是 136x27，本身就是完整按钮图（解包里没有对应底座），
    # 直接单独用，硬叠会因为尺寸不同而抛错。
    bsys = load_abmp(original("button_sys.b"))

    def sys_btn(name, i):
        lab = Image.open(original("sys_%s%02d.png" % (name, i))).convert("RGBA")
        if lab.size == bsys[i - 1].size:
            return Image.alpha_composite(bsys[i - 1], lab)
        return lab

    for name in ("load", "save", "copy", "delete"):
        put(_strip3(sys_btn(name, 1), sys_btn(name, 2)), "sl_btn_%s.png" % name)

    # 確認メッセージ：解包里同样没有 Sys_Dialog01/02.png，
    # 原版会回落到 button_dialog.b 的底座（166x27，字烘在底图上）。
    bdlg = load_abmp(original("button_dialog.b"))
    put(_strip3(bdlg[0], bdlg[1]), "sl_btn_dialog.png")

    # Cancel：data7 / data11 两套 saveload 目录全树搜过，都没有 Sys_Cancel01/02.png。
    # 原版 layout_save.s 里写的是 \li,0,"Sys_Cancel01.png"，文件不存在时按钮回落到
    # 底座 Button_Sys.b —— 而那个底座上烘死的是「戻る」（它同时是 QSave 页的返回键）。
    # 一比一复刻以原版实际显示为准，不再自绘「Cancel」。
    put(_strip3(bsys[0], bsys[1]), "sl_btn_cancel.png")

    # F1..F5 快捷键提示：layout_save.s 的 ShortCutImage，\p,160,100，23x506 竖排
    put(Image.open(original("save_shotcut.png")).convert("RGBA"), "sl_shotcut.png")

    # 标题：「Save」「Load」（cation.b 前两帧，实测 76x35 / 85x37）
    cap = load_abmp(original("cation.b"))
    put(cap[0], "sl_cap_save.png")
    put(cap[1], "sl_cap_load.png")
    # 第 3 帧是删除模式的提示条「▽削除するデータを選んでください」（405x30）
    put(cap[2], "sl_cap_del.png")
    put(cap[3], "sl_cap_copysrc.png")
    put(cap[4], "sl_cap_copydest.png")
    return made


SL_TJS = r'''; ============================================================
; 存档 / 读档画面 —— 由 pipeline/build_ui_assets.py 生成，请勿手改
;
; 布局来源（原样抄录，不自行归纳）：
;   extracted/data11/script/saveload/layout_save.s
;     Back            \p,0,0            1280x720 底图
;     DataButton[0..9] Save_Data.b 435x120
;                     \p,210|650, 70/190/310/430/550
;     PageButton[0..9] Button_Page.b 40x40  \p,510+45*i,40
;     PageButton[12]   上一页 \p,465,40     PageButton[13] 下一页 \p,960,40
;     SysButton  Copy 280 / Delete 430 / Dialog 600 / Change 870 / Cancel 1020
;                     全部 y=690
;   common.s  槽位图 = \li,2 缩略图（160x90），文字 4 行
;   main_save.s  PageCount 分页，Data = 页*10+格
;
; 为什么自己搭而不用 KAG3 的菜单：菜单是文字条，和原版 1280x720 的存档画面
; 完全不是一回事；存档槽位也远超 numBookMarks 的默认 10 个。
; ============================================================

[iscript]

global.SL = %[];
// @SOURCE_SAVE_CONTRACT@

global.SL.Z           = 2100000;   // 高于 message0(1000000) 与按钮条(1900000)
global.SL.PER_PAGE    = 10;
global.SL.PAGE_COUNT  = 10;        // 10 页 × 10 格 = 100 个存档位
global.SL.SLOT_X      = [210, 650];
global.SL.SLOT_Y      = [70, 190, 310, 430, 550];
global.SL.PAGE_LEFT   = 510;
global.SL.PAGE_STEP   = 45;
global.SL.PAGE_Y      = 40;
global.SL.PREV_X      = 465;
global.SL.NEXT_X      = 960;
global.SL.SYS_Y       = 690;
global.SL.THUMB_X     = global.SourceSaveVisual.thumbnail_offset[0];
global.SL.THUMB_Y     = global.SourceSaveVisual.thumbnail_offset[1];
global.SL.THUMB_W     = 160;
global.SL.THUMB_H     = 90;
global.SL.TEXT_X      = global.SourceSaveVisual.text_offset[0];
global.SL.TEXT_Y      = global.SourceSaveVisual.text_offset[1];
global.SL.TEXT_W      = 300; // Original \ts,0,0,300,100
global.SL.SEBUF       = 5;

// 以下坐标全部抄自 layout_save.s 的 \p,x,y,pri，不要按截图微调
global.SL.CAP_X       = 0;      // Caption      \p,0,20,500
global.SL.CAP_Y       = 20;
global.SL.SHOT_X      = 160;    // ShortCutImage \p,160,100,100（F1..F5 竖排）
global.SL.SHOT_Y      = 100;
global.SL.COPY_X      = 280;    // SysButton[2] Copy    \p,280,690
global.SL.DEL_X       = 430;    // SysButton[3] Delete  \p,430,690
global.SL.DLG_X       = 600;    // SysButton[4] Dialog  \p,600,690
global.SL.CHANGE_X    = 870;    // SysButton[1] Change  \p,870,690
global.SL.CANCEL_X    = 1020;   // SysButton[0] Cancel  \p,1020,690
global.SL.LINE_H      = 25;     // 槽位四行间距：美术里 Title 顶 17 / Date 顶 67，差 50 = 2 行

global.SL.isOpen  = false;
global.SL.confirm = global.sf.sourceSaveConfirm===void?true:!!global.sf.sourceSaveConfirm;
global.SL.delMode = false;         // データ削除 的选中模式
global.SL.opMode = "";
global.SL.copySource = -1;
global.SL.copyDest = -1;
global.SL.pending = false;
global.SL.mode    = "save";
global.SL.page    = 0;
global.SL.built   = false;
global.SL.layers  = [];
global.SL.buttons = [];
global.SL.slots   = [];
global.SL.pages   = [];
global.SL.hls     = [];
global.SL.snap    = null;
global.SL.toastL  = null;
global.SL.timer   = null;

global.SL.dbg = function(msg)
{
	// 只在调试构建里看得到（dm 走 stdout），正式运行无副作用
	try { dm("SL: " + msg); } catch(e) { }
};

global.SL.se = function(name)
{
	try { global.kag.se[global.SL.SEBUF].play(%[storage: name]); } catch(e) { }
};

class SLButton extends ButtonLayer
{
	var act;
	var arg;

	function SLButton(win, par, action, argument)
	{
		super.ButtonLayer(win, par);
		act = action;
		arg = argument;
	}

	function onExecute(x, y, button, shift)
	{
		if(button == global.mbLeft) global.SL.onButton(this.act, this.arg);
	}
	function drawState(s) {
		var checked=(act=="dialog" && global.SL.confirm) || (act=="delete" && global.SL.opMode=="delete") || (act=="copy" && global.SL.opMode.indexOf("copy")==0);
		super.drawState(checked?1:s);
	}

	function onMouseEnter()
	{
		super.onMouseEnter(...);
		global.SL.se("sys_onmouse.wav");
		if(act == "slot") global.SL.hoverSlot(arg, true);
	}

	function onMouseLeave()
	{
		super.onMouseLeave(...);
		if(act == "slot") global.SL.hoverSlot(arg, false);
	}

	function onMouseDown()
	{
		super.onMouseDown(...);
		global.SL.se("sys_onclick02.wav");
	}
}

// ---------------------------------------------------------------- 构建 --

global.SL.newLayer = function(z)
{
	var l = new global.Layer(global.kag, global.kag.fore.base);
	l.absolute = global.SL.Z + z;
	l.visible = false;
	global.SL.layers.push(l);
	return l;
};

global.SL.fit = function(l)
{
	// 普通 Layer 的 loadImages 只换图，不改可见区域（ButtonLayer / GraphicLayer
	// 才有覆写）。不 setSize 的话层还是 0x0，图一张都看不见 ——
	// 这是「底图不挡正文、标题只剩两个字母」的根因。
	try
	{
		if(l.imageWidth > 0 && l.imageHeight > 0)
			l.setSize(l.imageWidth, l.imageHeight);
	}
	catch(e) { global.SL.dbg("fit: " + e.message); }
};

global.SL.newButton = function(z, act, arg)
{
	var b = new global.SLButton(global.kag, global.kag.fore.base, act, arg);
	b.absolute = global.SL.Z + z;
	b.visible = false;
	// 不要动 hitType：ButtonLayer 默认 htMask 就够了。实测给存档按钮设
	// htProvince 会让整组按钮全部不响应（连原本好用的 Cancel 也点不动）。
	global.SL.layers.push(b);
	global.SL.buttons.push(b);
	return b;
};

// Native coordinates locate the ABMP anchor, not its bitmap's upper left.
global.SL.placePage=function(l,p){var a=global.SourceSaveVisual.page_anchor,o=global.SourceSaveVisual.page_offset;l.setPos(int(p[0]+o[0]-l.width*a[0]/100),int(p[1]+o[1]-l.height*a[1]/100));};
// common.s F7: white, bold, AA=2, 16-pixel cells, pitch 7; rows 2/4 use x-size 11.
// KAG drawText expects 24-bit RGB; QLIE's ARGB FF prefix is not a KAG color.
global.SL.drawMeta=function(tx,rows){
 var f=global.SourceSaveVisual.text,factor=1<<f.antialias;
 var hi=new global.Layer(global.kag,global.kag.fore.base);hi.visible=false;hi.setImageSize(tx.width*factor,f.size*factor);hi.setSize(tx.width*factor,f.size*factor);hi.face=global.dfAlpha;
 hi.font.face=global.CFG.fontFace();hi.font.height=f.size*factor;hi.font.bold=(f.style&1)!=0;
 for(var r=0;r<4;r++){
  hi.fillRect(0,0,hi.width,hi.height,0);var x=0,s=rows[r];
  for(var i=0;i<s.length;i++){var ch=s.charAt(i),code=#ch;hi.drawText(int(x*factor),0,ch,f.color,255,false);x+=f.size*((code<0x80 || (code>=0xff61 && code<=0xff9f))?0.5:1);}
  var indent=(r==0 || r==2)?f.indent:0,width=(r==1 || r==3)?int(tx.width*f.narrow_width/f.size):tx.width;
  tx.stretchCopy(indent,f.pitch[1]+r*(f.size+f.pitch[1]),width,f.size,hi,0,0,hi.width,hi.height,global.stAreaAvg);
 }
 invalidate hi;
 tx.holdAlpha=true;tx.face=global.dfMain;tx.fillRect(0,0,tx.width,tx.height,f.color);tx.holdAlpha=false;tx.face=global.dfAlpha;
};

global.SL.build = function()
{
	if(global.SL.built) return true;

	var i, b, l, sx, sy, th, tx, bon;

	// 底图
	global.SL.back = global.SL.newLayer(0);
	global.SL.back.loadImages("sl_save_back.png");
	global.SL.fit(global.SL.back);
	global.SL.back.setPos(0, 0);

	// 标题（Save / Load）—— layout_save.s: Caption \p,0,20,500
	global.SL.cap = global.SL.newLayer(20);
	global.SL.cap.setPos(global.SL.CAP_X, global.SL.CAP_Y);

	// F1..F5 快捷键提示 —— layout_save.s: ShortCutImage \p,160,100,100
	global.SL.shot = global.SL.newLayer(30);
	global.SL.shot.loadImages("sl_shotcut.png");
	global.SL.fit(global.SL.shot);
	global.SL.shot.setPos(global.SL.SHOT_X, global.SL.SHOT_Y);

	// 10 个槽位：框 / 缩略图 / 文字，三层一组
	// 框只做视觉：位置 435x120 的 ButtonLayer 实测拿不到点击
	// （几何、hitType、enabled 全对，菜单层就是不派发；小尺寸按钮正常），
	// 所以槽位点击交给 leftClickHook 按矩形判区，见下方 hitSlot。
	for(i = 0; i < global.SL.PER_PAGE; ++i)
	{
		sx = global.SourceSaveVisual.save.slots[i][0];
		sy = global.SourceSaveVisual.save.slots[i][1];

		b = global.SL.newLayer(100 + i);
		b.loadImages("sl_slot.png");
		global.SL.fit(b);
		b.setPos(sx, sy);

		// 悬停点亮帧：原版 save_data.b 的第 2 帧（\li,1）。单独一层靠 visible
		// 切换，不用每次 loadImages 重新读盘。
		bon = global.SL.newLayer(150 + i);
		bon.loadImages("sl_slot_on.png");
		global.SL.fit(bon);
		bon.setPos(sx, sy);

		th = global.SL.newLayer(200 + i);
		th.setSize(global.SL.THUMB_W, global.SL.THUMB_H);
		th.setPos(sx + global.SL.THUMB_X, sy + global.SL.THUMB_Y);

		tx = global.SL.newLayer(300 + i);
		tx.setSize(global.SL.TEXT_W, 100);
		tx.face = global.dfAlpha;          // 不设 face 画不出字
		tx.setPos(sx + global.SL.TEXT_X, sy + global.SL.TEXT_Y);
		tx.font.face = "SimHei";

		global.SL.slots.push(%[ frame: b, on: bon, thumb: th, text: tx ]);

		// 点击层：放在最上面（z 350+i），用全幅 alpha=1 的白图接管点击。
		// 为什么不直接把点击给框体层：槽位框有圆角、右上缺口，htMask 只认
		// 像素，边缘附近的点击会漏；而且框下面还压着文字层，命中顺序和 z 序
		// 缠在一起不好推理。点击层在最上面就没有这些问题。
		// 千万别用 opacity 去压透明度：opacity 会乘进 alpha，乘完变 0，
		// htMask 就不认了，层也就点不动了。透明度靠图本身的 alpha=1 给。
		var hit = global.SL.newButton(350 + i, "slot", i);
		hit.loadImages("sl_hit.png");
		hit.setPos(sx, sy);
		global.SL.slots[i].hit=hit;
	}

	// 页码：上一页 / 1..10 / 下一页
	b = global.SL.newButton(400, "prev", -1);
	b.loadImages("sl_prev.png");
	global.SL.placePage(b, global.SourceSaveVisual.save.previous);

	for(i = 0; i < global.SL.PAGE_COUNT; ++i)
	{
		b = global.SL.newButton(401 + i, "page", i);
		b.loadImages("sl_pg" + (i + 1) + ".png");
		global.SL.placePage(b, global.SourceSaveVisual.save.pages[i]);
		global.SL.pages.push(b);

		// 当前页高亮：单独一层放点亮图，盖在同位置的普通图之上
		l = global.SL.newLayer(430 + i);
		l.loadImages("sl_pgon" + (i + 1) + ".png");
		global.SL.fit(l);
		global.SL.placePage(l, global.SourceSaveVisual.save.pages[i]);
		global.SL.hls.push(l);
	}

	b = global.SL.newButton(420, "next", 1);
	b.loadImages("sl_next.png");
	global.SL.placePage(b, global.SourceSaveVisual.save.next);

	// 底部 5 键 —— 顺序与坐标全抄 layout_save.s 的 SysButton[0..4]
	//   Copy 280 / Delete 430 / Dialog 600 / Change 870 / Cancel 1020，y=690
	b = global.SL.newButton(460, "copy", 0);
	b.loadImages("sl_btn_copy.png");
	b.setPos(global.SL.COPY_X, global.SL.SYS_Y);

	b = global.SL.newButton(461, "delete", 0);
	b.loadImages("sl_btn_delete.png");
	b.setPos(global.SL.DEL_X, global.SL.SYS_Y);

	b = global.SL.newButton(462, "dialog", 0);
	b.loadImages("sl_btn_dialog.png");
	b.setPos(global.SL.DLG_X, global.SL.SYS_Y);

	global.SL.chg = global.SL.newButton(463, "change", 0);
	global.SL.chg.loadImages("sl_btn_load.png");
	global.SL.chg.setPos(global.SL.CHANGE_X, global.SL.SYS_Y);

	b = global.SL.newButton(464, "cancel", 0);
	b.loadImages("sl_btn_cancel.png");
	b.setPos(global.SL.CANCEL_X, global.SL.SYS_Y);

	global.SL.built = true;
	return true;
};

// ---------------------------------------------------------------- 刷新 --

// 缩略图位换图；文件不存在（旧档没抓图）时退回原版 LOGO 占位图
global.SL.thumbTo = function(s, file)
{
	try { s.thumb.loadImages(file); s.thumb.setSize(global.SL.THUMB_W,global.SL.THUMB_H); s.thumb.visible = true; s.thumbFile=file; }
	catch(e)
	{
		global.SL.dbg("loadThumb path="+file+" error="+e.message);
		try { s.thumb.loadImages("sl_nodata.png"); s.thumb.visible = true; s.thumbFile="sl_nodata.png"; }
		catch(e2) { s.thumb.visible = false; }
	}
};

// 槽位悬停点亮：单独一层切 visible，不重新读盘
global.SL.hoverSlot = function(i, on)
{
	try
	{
		if(i < 0 || i >= global.SL.slots.count) return;
		var s=global.SL.slots[i];
        if(!global.SL.isOpen){s.on.visible=false;s.frame.visible=false;return;}
        if(on && !s.hit.enabled)return;
		var n=global.SL.page*global.SL.PER_PAGE+i;
		var active=on || n==global.SL.copySource || n==global.SL.copyDest;
		global.SL.slots[i].on.visible=active;global.SL.slots[i].frame.visible=!active;
	}
	catch(e) { }
};

// KAG3 的 bookMarkDates 形如 "2026/11/12 15:33"。
// 原版 common.s 的 \fmt 产出 "%.4d.%.2d/%.2d %.2d:%.2d.%.2d"（年.月/日 时:分.秒）。
// 书签里没有秒，所以只做到分钟，不补假的 ".00"。
global.SL.fmtDate = function(d)
{
	if(d === void || d == "") return "";
	var a = d.split(" ");
	var ymd = a[0].split("/");
	if(ymd.count < 3) return d;
	var out = ymd[0] + "." + ymd[1] + "/" + ymd[2];
	if(a.count > 1)
	{
		var hm = a[1].split(":");
		if(hm.count > 1) out = out + " " + hm[0] + ":" + hm[1];
	}
	return out;
};

// KAG3 一个存档位只持久化一个字符串（currentPageName），所以存盘时把
// 「路线｜场景名｜台词预览」一起塞进去，读回来再拆。
global.SL.SEP = "｜";

global.SL.splitMeta = function(nm)
{
	// 返回 [路线, 场景名, 预览]
	if(nm === void || nm == "") return ["", "", ""];
	var p = nm.split(global.SL.SEP);
	if(p.count >= 3) return [p[0], p[1], p[2]];
	if(p.count == 2) return [p[0], p[1], ""];
	return ["", nm, ""];                 // 旧存档：只存了场景名
};

// 台词预览：原版槽位第 4 行放的是当前这一句。
// KAG3 的 HistoryLayer.lastLine 本来最合适，但本项目 Config 里历史记录是关的
// （实测 dataPos 恒为 0，取不到），于是退回 [p page="..."] 的页名 ——
// 转换器用 page_label() 把正文压成前 14 个字，正好就是这一句的开头。
global.SL.preview = function()
{
	var s = "";
	if(typeof global.QReader!="undefined" && global.QReader.current!==void)s=global.QReader.plain(global.QReader.current.text);
	if(s=="")try { s = global.kag.historyLayer.lastLine; } catch(e) { }
	if(s === void || s == "")
	{
		try { s = global.kag.currentPageName; } catch(e) { }
	}
	if(s === void || s === null) return "";
	s = s.split("\n")[0];
	if(s.length > 14) s = s.substring(0, 14);
	return s;
};

// 当前剧本属于哪条线：curStorage 形如 "scenario/本編/c00_01a.ks" → "本編"
global.SL.currentRoute = function()
{
	var st = "";
	try { st = global.kag.conductor.curStorage; } catch(e) { return ""; }
	if(st === void || st === null) return "";
	var p = st.split("/");
	if(p.count >= 2) return p[1];
	return "";
};

global.SL.refresh = function()
{
	if(!global.SL.built) return;

	var i, n, d, nm, s, tx, rt;

	var caption=global.SL.opMode=="delete"?"del":(global.SL.opMode==""?global.SL.mode:global.SL.opMode);
	global.SL.cap.loadImages("sl_cap_"+caption+".png");
	global.SL.fit(global.SL.cap);
    var co=global.SourceSaveVisual.caption_offsets[caption=="del"?"delete":caption],cp=global.SourceSaveVisual[global.SL.mode].caption;
    global.SL.cap.setPos(cp[0]+co[0],cp[1]+co[1]);
    for(var bi=0;bi<global.SL.buttons.count;bi++){var b=global.SL.buttons[bi];if(b.act=="prev" || b.act=="next")global.SL.placePage(b,global.SourceSaveVisual[global.SL.mode][b.act=="prev"?"previous":"next"]);}
	global.SL.back.loadImages("sl_" + global.SL.mode + "_back.png");
	global.SL.fit(global.SL.back);
	global.SL.chg.loadImages(global.SL.mode == "save" ? "sl_btn_load.png"
	                                                : "sl_btn_save.png");

	for(i = 0; i < global.SL.PAGE_COUNT; ++i)
	{
		if(global.SL.hls !== void && i < global.SL.hls.count)
			global.SL.hls[i].visible = (i == global.SL.page);
	}

	for(i = 0; i < global.SL.PER_PAGE; ++i)
	{
		s  = global.SL.slots[i];
		n  = global.SL.page * global.SL.PER_PAGE + i;
		d  = "";
		nm = "";
		try { d  = global.kag.bookMarkDates[n]; } catch(e) { }
		try { nm = global.kag.bookMarkNames[n]; } catch(e) { }
		if(d  === void) d  = "";
		if(nm === void) nm = "";
		var locked=(d=="") && (global.SL.mode=="load" || global.SL.opMode=="delete" || global.SL.opMode=="copysrc");
		if(global.SL.opMode=="copydest")locked=false;
		s.hit.enabled=!locked;
		s.on.visible=(n==global.SL.copySource || n==global.SL.copyDest);
		s.frame.loadImages("sl_"+global.SL.mode+"_slot.png");global.SL.fit(s.frame);
		s.on.loadImages("sl_"+global.SL.mode+"_slot_on.png");global.SL.fit(s.on);
		s.frame.visible=!s.on.visible;

		tx = s.text;
		tx.face = global.dfAlpha;
		tx.fillRect(0, 0, global.SL.TEXT_W, 100, 0, 0);   // 清空

		if(d == "")
		{
			// 空位：原版 common.s 走的是 \li,2,"NoData.png" 分支 ——
			// 缩略图位放游戏 LOGO（save_data.b 第 3 帧就是那张 160x90 图），
			// 一个字都不写。旧版画的「－ 空 －」是自造的，原版没有。
			global.SL.thumbTo(s, "sl_nodata.png");
		}
		else
		{
			// 槽位四行的分行规则抄自 common.s：
			//   line1 路线名（缩进） line2 场景名 line3 日期时间（缩进） line4 预览文本
			// 原版没有「No.N」这种序号，那是移植时自加的。
			rt = global.SL.splitMeta(nm);
            global.SL.drawMeta(tx,[rt[0],rt[1],global.SL.fmtDate(d),rt[2]]);
			global.SL.loadThumb(s,n);
		}
		tx.visible = true;
	}
	for(i=0;i<global.SL.buttons.count;i++)global.SL.buttons[i].update();
};

// ---------------------------------------------------------------- 交互 --

global.SL.toast = function(text)
{
	try
	{
		if(global.SL.toastL === null)
		{
			var l = new global.Layer(global.kag, global.kag.fore.base);
			l.absolute = global.SL.Z + 900;
			l.setSize(280, 40);
			l.font.height = 20;
			l.font.face = "SimHei";
			l.visible = false;
			global.SL.toastL = l;
		}
		var t = global.SL.toastL;
		t.face = global.dfAlpha;
		t.colorRect(0, 0, 280, 40, 0xC0000000);
		t.drawText(16, 10, text, 0xffffffff, 255);
		t.setPos(500, 620);
		t.visible = true;
		if(global.SL.timer === null)
		{
			global.SL.timer = new global.Timer(function()
			{
				if(global.SL.toastL !== null) global.SL.toastL.visible = false;
			}, '');
		}
		global.SL.timer.interval = 1200;
		global.SL.timer.enabled = false;
		global.SL.timer.enabled = true;
	}
	catch(e) { }
};

global.SL.setVisible = function(b)
{
	var i;
	for(i = 0; i < global.SL.layers.count; ++i)
	{
		try { global.SL.layers[i].visible = b; } catch(e) { }
	}
	if(b && global.SL.hls !== void)
	{
		for(i = 0; i < global.SL.PAGE_COUNT; ++i)
			if(i < global.SL.hls.count) global.SL.hls[i].visible = (i == global.SL.page);
	}
	// 悬停点亮帧是逐槽位单独控制的：整组 setVisible 会把它一起点亮，
	// 结果每个槽位都顶着「点亮」外观（实机验证时踩到，表现为全屏金边）。
	if(b && global.SL.slots !== void)
	{
		for(i = 0; i < global.SL.slots.count; ++i)
			try { global.SL.slots[i].on.visible = false; } catch(e) { }
	}
	if(!b && global.SL.toastL !== null) global.SL.toastL.visible = false;
};

global.SL.hitSlot = function(x, y)
{
	// 画布坐标落在哪个槽位上；-1 = 没点中。
	// 槽位矩形直接来自 layout_save.s：435x120，两列五行的左上角坐标。
	var i, sx, sy;
	if(!global.SL.isOpen) return -1;
	for(i = 0; i < global.SL.PER_PAGE; ++i)
	{
		sx = global.SourceSaveVisual.save.slots[i][0];
		sy = global.SourceSaveVisual.save.slots[i][1];
		if(x >= sx && x < sx + 435 && y >= sy && y < sy + 120) return i;
	}
	return -1;
};

// QSlots is loaded from system/qslots.tjs.

global.SL.has = function(n) {
 global.QSlots.ensure();
 return n>=0 && n<=101 && global.QSlots.has(n);
};
global.SL.resetMode = function() {global.SL.opMode="";global.SL.delMode=false;global.SL.copySource=-1;global.SL.copyDest=-1;};
global.SL.pageKey=function(mode){return global.SourceSave.page_keys[mode];};
global.SL.lastPage=function(mode){var n=+global.sf[global.SL.pageKey(mode)];return int(global.Math.max(0,global.Math.min(global.SL.PAGE_COUNT-1,int(n))));};
global.SL.rememberPage=function(){global.sf[global.SL.pageKey(global.SL.mode)]=global.SL.page;global.kag.saveSystemVariables();};
global.SL.clearCaches = function() {try{global.Storages.clearStorageCaches();}catch(e){}global.System.clearGraphicCache();};
global.SL.lastError = "";
global.SL.opSeq = 0;
global.SL.diag = function(op,stage,detail) {
 global.Debug.message("SAVE_OP_DIAG op="+op+" stage="+stage+" "+detail);
};
global.SL.noteError = function(stage,e) {
 var msg=stage+": "+(e===void?"unknown":(e.message===void?e:e.message));
 if(global.SL.lastError=="")global.SL.lastError=msg;
 global.SL.dbg(msg);
};
global.SL.removeFile = function(file) {
 if(!global.Storages.isExistentStorage(file))return true;
 var ok=global.Storages.deleteFile(file);
 global.SL.diag(global.SL.opSeq,"deleteFile","path="+file+" ret="+ok+" type="+(typeof ok)+" existsAfter="+int(global.Storages.isExistentStorage(file)));
 if(!ok && global.Storages.isExistentStorage(file))throw new global.Exception("deleteFile: "+file);
 return true;
};
global.SL.copyFile = function(from,to) {
 var srcExists=global.Storages.isExistentStorage(from);
 global.SL.diag(global.SL.opSeq,"copyFile","from="+from+" to="+to+" srcExists="+int(srcExists)+" dstExistsBefore="+int(global.Storages.isExistentStorage(to)));
 if(!srcExists)throw new global.Exception("copyFile source missing: "+from);
 var ok=global.Storages.copyFile(from,to,false);
 global.SL.diag(global.SL.opSeq,"copyFileResult","ret="+ok+" type="+(typeof ok)+" dstExistsAfter="+int(global.Storages.isExistentStorage(to)));
 if(!ok || !global.Storages.isExistentStorage(to))throw new global.Exception("copyFile failed: "+from+" -> "+to);
 return true;
};
global.SL.copySlot = function(from,to) {
 global.QSlots.ensure();
 if(!global.QSlots.has(from) || to<0 || to>=102)return false;
 if(from==to)return true;
 var rid=global.QSlots.index.slots[("" + from)],r=global.QSlots.resolve(from);
 if(!global.QSlots.commit(to,rid,r))throw new global.Exception("slot copy index commit failed");
 global.SL.diag(++global.SL.opSeq,"copyDone","from="+from+" to="+to+" record="+rid+" (no file copy)");
 return true;
};
global.SL.deleteSlot = function(n) {
 global.QSlots.ensure();
 if(!global.QSlots.has(n))return false;
 if(!global.QSlots.erase(n))throw new global.Exception("slot erase index commit failed");
 global.SL.diag(++global.SL.opSeq,"softDeleteDone","slot="+n+" (no file delete)");
 return true;
};
global.SL.cancelPending = function() {
 global.SL.pending=false;global.SL.pendingOp=void;
 if(global.SL.opMode=="copydest"){global.SL.resetMode();global.SL.opMode="copysrc";}
 global.SL.refresh();
};
global.SL.executePending = function() {
 var op=global.SL.pendingOp;global.SL.pending=false;global.SL.pendingOp=void;
 try {
  if(op.kind=="save") {
   if(!global.SL.saveSlot(op.n))throw new global.Exception("bookmark write failed");
   if(!global.SL.lastThumbSaved){global.SL.toast("存档已保存，缩略图写入失败");global.SL.refresh();return;}
   global.SL.refresh();global.SL.close();return; // main_save.s Func_Save -> FreeInterface -> return to story
  }
  if(op.kind=="load") {if(typeof global.QTransitions!="undefined")global.QTransitions.prepareLoad();global.SL.close(false);if(!global.SL.loadSlot(op.n))throw new global.Exception("bookmark load failed");return;}
  if(op.kind=="delete")global.SL.deleteSlot(op.n);
  if(op.kind=="copy") {global.SL.copySlot(op.from,op.n);global.SL.resetMode();global.SL.opMode="copysrc";if(global.SL.confirm)global.QReader.notice(global.SourceSave.prompts.copied,global.SourceSave.copy_notice_ms);}
 } catch(e) {global.SL.dbg(op.kind+": "+global.SL.lastError+" / "+e.message);global.SL.toast("操作失败，请查看诊断日志");if(op.kind=="copy"){global.SL.resetMode();global.SL.opMode="copysrc";}}
 if(global.SL.isOpen)global.SL.refresh();
};
global.SL.request = function(kind,n,from=-1) {
 var prompt="";global.SL.pending=true;global.SL.pendingOp=%[kind:kind,n:n,from:from];
 if(global.SL.confirm) {
  if(kind=="save" && global.SL.has(n))prompt=global.SourceSave.prompts.overwrite;
  if(kind=="copy" && global.SL.has(n))prompt=global.SourceSave.prompts.copy_overwrite;
  if(kind=="load")prompt=global.SourceSave.prompts.load;
  if(kind=="delete")prompt=global.SourceSave.prompts.delete;
 }
 if(prompt!="")global.QReader.confirm(prompt,global.SL.executePending,global.SL.cancelPending);
 else global.SL.executePending();
};
global.SL.onButton = function(act, arg)
{
 if(global.SL.pending || global.QReader.modal=="dialog")return;
 global.SL.dbg("onButton "+act+" arg="+arg);global.SL.se("sys_onclick.wav");
 if(act=="cancel") {
  if(global.SL.opMode!=""){global.SL.resetMode();global.SL.refresh();return;}
  global.SL.close();return;
 }
 if(act=="dialog") {global.SL.confirm=!global.SL.confirm;global.sf.sourceSaveConfirm=global.SL.confirm;global.kag.saveSystemVariables();global.SL.refresh();return;}
 if(act=="delete" || act=="copy") {
  global.SL.resetMode();global.SL.opMode=act=="delete"?"delete":"copysrc";global.SL.delMode=act=="delete";global.SL.refresh();return;
 }
 if(act=="change") {global.SL.rememberPage();global.SL.mode=global.SL.mode=="save"?"load":"save";global.SL.page=global.SL.lastPage(global.SL.mode);global.SL.resetMode();global.SL.refresh();return;}
 if(act=="page") {global.SL.page=arg;global.SL.rememberPage();global.SL.refresh();return;}
 if(act=="prev" || act=="next") {global.SL.page=(global.SL.page+arg+global.SL.PAGE_COUNT)%global.SL.PAGE_COUNT;global.SL.rememberPage();global.SL.refresh();return;}
 if(act=="slot") {
  var n=global.SL.page*global.SL.PER_PAGE+arg,has=global.SL.has(n);
  if(global.SL.opMode=="copysrc") {if(!has)return;global.SL.copySource=n;global.SL.opMode="copydest";global.SL.refresh();return;}
  if(global.SL.opMode=="copydest") {global.SL.copyDest=n;global.SL.refresh();global.SL.request("copy",n,global.SL.copySource);return;}
  if(global.SL.opMode=="delete") {if(has)global.SL.request("delete",n);return;}
  if(global.SL.mode=="load" && !has)return;
  global.SL.request(global.SL.mode,n);
 }
};

// ---------------------------------------------------------------- 抓图 --

global.SL.thumbFile = function(n) {
 var r=global.QSlots.resolve(n);
 return r!==void?r.thumb:global.kag.saveDataLocation+"/tsuki-sl"+n+".bmp";
};
global.SL.loadSlot = function(n) { global.QSlots.ensure(); return global.QSlots.has(n) && global.QSlots.loadSlot(n); };
global.SL.loadThumb = function(s,n) {
 var r=global.QSlots.resolve(n),file=r!==void?r.thumb:global.SL.thumbFile(n),legacy=global.kag.saveDataLocation+"/sl"+n+".bmp";
 if(!global.Storages.isExistentStorage(file) && global.Storages.isExistentStorage(legacy))file=legacy;
 var rid=r===void?"":r.id;
 if(s.thumbRecord!==rid){s.thumbRecord=rid;try{global.Storages.clearStorageCaches();}catch(e){}global.System.clearGraphicCache();}
 global.SL.thumbTo(s,file);
};
global.SL.pad2 = function(n) {return n<10?"0"+n:""+n;};
global.SL.bookDate = function(ms) {
 if(ms===void || ms===null || ms<=0)throw new global.Exception("invalid bookmark storeTime");
 if(typeof global.Date=="undefined")throw new global.Exception("global.Date missing");
 var d=new global.Date();d.setTime(ms);
 if(typeof d.getYear=="undefined" || typeof d.getMonth=="undefined" || typeof d.getDate=="undefined" || typeof d.getHours=="undefined" || typeof d.getMinutes=="undefined")throw new global.Exception("Date interface unavailable");
 return d.getYear()+"/"+global.SL.pad2(d.getMonth()+1)+"/"+global.SL.pad2(d.getDate())+" "+global.SL.pad2(d.getHours())+":"+global.SL.pad2(d.getMinutes());
};
global.SL.saveSlot = function(n, capture=false)
{
 global.SL.lastThumbSaved=false;global.SL.lastError="";global.QSlots.ensure();
 // Preflight the date interface before either bookmark or thumbnail is written.
 if(typeof global.Date=="undefined")throw new global.Exception("global.Date missing");
 global.SL.bookDate(1);
 var pos=global.QSlots.alloc();if(pos<0)throw new global.Exception("record pool full: no free slot");
 var data=global.QSlots.recordPath(pos),thumb=global.QSlots.thumbPath(pos),rid="r"+pos+"_"+global.QSlots.index.seq+"_"+global.System.getTickCount();
 if(capture)global.SL.capture();
 var previous=global.kag.currentPageName,sn=typeof global.SceneName=="undefined"?"":global.SceneName,preview=global.SL.preview(),ok=false,oldThumb=global.kag.saveThumbnail;
 if(sn===void || sn===null)sn="";
 try {
  global.kag.currentPageName=global.SL.currentRoute()+global.SL.SEP+sn+global.SL.SEP+preview;
  global.kag.storeFlags();global.kag.saveThumbnail=false;
  ok=global.kag.saveBookMarkToFile(data,true);
  global.kag.saveThumbnail=oldThumb;
  if(!ok)throw new global.Exception("saveBookMarkToFile failed");
  if(!global.Storages.isExistentStorage(data))throw new global.Exception("record file missing after write");
  var time=+global.kag.pcflags.storeTime;
  if(time<=0)throw new global.Exception("bookmark storeTime missing");
  var dateText=global.SL.bookDate(time);
  var tok=global.SL.writeThumbFile(thumb);global.SL.lastThumbSaved=tok;
  if(!tok)throw new global.Exception("record thumbnail failed");
  var meta=%[id:rid,pos:pos,data:data,thumb:thumb,name:global.kag.currentPageName,date:dateText,time:time,chapter:sn,route:global.SL.currentRoute(),text:preview];
  if(!global.QSlots.commit(n,rid,meta))throw new global.Exception("slot index commit failed");
  global.SL.diag(0,"recordSaved","slot="+n+" rid="+rid+" data="+data+" thumb="+thumb+" name="+meta.name);
 } catch(e) {global.kag.saveThumbnail=oldThumb;global.kag.currentPageName=previous;global.SL.lastError=""+e;global.SL.diag(0,"recordSaveError","slot="+n+" rid="+rid+" "+e);throw e;}
 global.kag.currentPageName=previous;return true;
};
global.SL.capture = function()
{
 if(global.SL.snap!==null){invalidate global.SL.snap;global.SL.snap=null;}
 var full=void,small=void;
 try {
  // Original SaveThumPriority=999 excludes message/UI objects at 1000+.
  // Share the scene-only capture path used by original scene transitions.
  full=global.QFx.snapshot();
  small=new global.Layer(global.kag,global.kag.fore.base);small.visible=false;
  small.setImageSize(global.SL.THUMB_W,global.SL.THUMB_H);small.face=global.dfAlpha;
  small.stretchCopy(0,0,global.SL.THUMB_W,global.SL.THUMB_H,full,0,0,global.kag.scWidth,global.kag.scHeight,global.stLinear);
  global.SL.snap=small;small=void;
 } catch(e) {global.SL.dbg("capture: "+e.message);}
 if(full!==void)invalidate full;if(small!==void)invalidate small;
};
global.SL.writeThumb = function(n) { return global.SL.writeThumbFile(global.SL.thumbFile(n)); };
global.SL.writeThumbFile = function(file)
{
 if(global.SL.snap===null)return false;
 var check=void,ok=false;
 try {
  global.SL.snap.saveLayerImage(file,"bmp24");
  // Older desktop validation cores lack this API; pixel readback below still
  // rejects stale/invalid data. Android's pinned core implements both calls.
  try {global.Storages.clearStorageCaches();}catch(cacheError){global.SL.dbg("storage cache reset unavailable: "+cacheError.message);}
  global.System.clearGraphicCache();
  check=new global.Layer(global.kag,global.kag.fore.base);check.visible=false;check.loadImages(file);
  if(check.imageWidth!=global.SL.THUMB_W || check.imageHeight!=global.SL.THUMB_H)throw new global.Exception("thumbnail dimensions");
  for(var y=0;y<global.SL.THUMB_H;y++)for(var x=0;x<global.SL.THUMB_W;x++)
   if((check.getMainPixel(x,y)&0xffffff)!=(global.SL.snap.getMainPixel(x,y)&0xffffff))throw new global.Exception("thumbnail pixels");
  ok=true;global.SL.dbg("thumbnail path="+file+" decoded=1 pixels=verified");
 } catch(e) {global.SL.dbg("writeThumb: "+e.message);}
 if(check!==void)invalidate check;return ok;
};

// ---------------------------------------------------------------- 开关 --

global.SL.storageSelfTest = function() {
 var dir=global.kag.saveDataLocation,stamp=global.System.getTickCount();
 var a=dir+"/tsuki_storage_test_"+stamp+"_a.bmp",b=dir+"/tsuki_storage_test_"+stamp+"_b.bmp";
 global.SL.diag(0,"storageSelfTestStart","saveData="+dir+" a="+a);
 try{
  var l=global.QABMP.layer(2,2);l.fillRect(0,0,2,2,0xff123456);l.saveLayerImage(a,"bmp32");invalidate l;
  var e1=global.Storages.isExistentStorage(a);
  var c=global.Storages.copyFile(a,b,false),e2=global.Storages.isExistentStorage(b);
  var d1=global.Storages.deleteFile(a),e3=global.Storages.isExistentStorage(a);
  var d2=global.Storages.deleteFile(b),e4=global.Storages.isExistentStorage(b);
  global.SL.diag(0,"storageSelfTestResult","writeExists="+int(e1)+" copyRet="+c+" copyExists="+int(e2)+" deleteA="+d1+" aAfter="+int(e3)+" deleteB="+d2+" bAfter="+int(e4));
 }catch(e){global.SL.diag(0,"storageSelfTestError",""+e);}
};
global.SL.failOpen = function(prevModal, prevVisible)
{
 try{global.SL.setVisible(false);}catch(e){}
 if(global.SL.snap!==null){invalidate global.SL.snap;global.SL.snap=null;}
 global.SL.isOpen=false;global.SL.pending=false;global.SL.resetMode();
 var title=typeof global.QTitle!="undefined" && global.QTitle.active;
 global.QReader.modal=title?"title":prevModal;
 try{global.SysButtons.setVisible(title?false:prevVisible);}catch(e){}
 global.SL.dbg("open failed; restored modal="+global.QReader.modal);
};
global.SL.open = function(mode)
{
	// 这两条 dbg 是刻意保留的（每次开画面两行日志）：
	// 15:49 那次回归的现象是「点 Save 毫无反应、控制台 0 异常」，而当时只
	// 在函数末尾打一条日志，一旦中途抛错就一行都不留，无法区分「没被调用」
	// 和「进去了但中途死了」。留头尾两条，以后一眼能判定。
	global.SL.dbg("open enter mode=" + mode + " isOpen=" + global.SL.isOpen + " built=" + global.SL.built);
	if(global.SL.isOpen) { global.SL.dbg("open abort: already open"); return false; }
	// Original saveload main_save/main_load CreateInterface calls
	// SystemVoice_Play "save"/"load" at this point; "save" is empty in the
	// original table and therefore silent, "load" plays the selected role.
	if(typeof global.QSysVoice!="undefined")global.QSysVoice.play(mode=="save"?"save":"load");
	var prevModal=global.QReader.modal,prevVisible=global.SysButtons.visibleFlag;
	if(typeof global.QSlots=="undefined" || typeof global.QSlots.ready=="undefined" || !global.QSlots.ready()){
		global.QBoot.error+="save-open:index-not-ready;";
		global.SL.failOpen(prevModal,prevVisible);
		global.QReader.notice("存档索引未加载，无法打开存读档。",1500);
		return false;
	}
	try{global.QSlots.ensure();}catch(e){global.QBoot.error+="save-open:"+e+";";global.SL.failOpen(prevModal,prevVisible);global.QReader.notice("存档索引读取失败，无法打开存读档。",1500);return false;}

	// 读档会重建 fore/back 的层，我们挂在 fore.base 下的层可能一起失效；
	// 每次打开前确认一次，失效就整组重建。
	if(global.SL.built)
	{
		var alive = false;
		try { alive = (global.SL.back.parent !== null); } catch(e) { alive = false; }
		if(!alive)
		{
			global.SL.built  = false;
			global.SL.layers = [];
			global.SL.buttons = [];
			global.SL.slots  = [];
			global.SL.pages  = [];
			global.SL.hls    = [];
		}
	}

	if(!global.SL.build()){global.SL.failOpen(prevModal,prevVisible);return false;}
	try{

	global.SL.mode = mode;
	global.SL.page = global.SL.lastPage(mode);
	global.SL.resetMode();global.SL.pending=false;

	// 抖动着开存档画面会连画面一起抖，先停
	try { if(global.kag.quaking) global.kag.stopQuake(); } catch(e) { }

	global.SL.capture();                    // 必须在显示之前
	try { global.SysButtons.setVisible(false); } catch(e) { }

	global.SL.refresh();
	global.SL.isOpen = true;
	global.SL.setVisible(true);
	global.SL.dbg("open done mode=" + mode + " layers=" + global.SL.layers.count);
	}catch(e){global.QBoot.error+="save-open:"+e+";";global.Debug.message("SL_OPEN_FAIL "+e);global.SL.failOpen(prevModal,prevVisible);throw e;}
};

global.SL.close = function()
{
	global.SL.rememberPage();
	global.SL.isOpen = false;
	global.SL.setVisible(false);
	try { global.SysButtons.setVisible(true); } catch(e) { }
};

// 画面开着时吃掉所有点击，否则一次点击既操作界面又推进正文
try
{
	global.kag.leftClickHook.push(function()
	{
		if(!global.SL.isOpen) return false;
		if(global.QReader.modal=="dialog" || global.SL.pending)return true;
		var pl = global.kag.primaryLayer;
		if(pl === void) return true;
		var i = global.SL.hitSlot(pl.cursorX, pl.cursorY);
		global.SL.dbg("click " + pl.cursorX + "," + pl.cursorY + " -> slot " + i);
		if(i >= 0) global.SL.onButton("slot", i);
		return true;
	});
}
catch(e) { global.SL.dbg("leftClickHook 注册失败: " + e.message); }

[endscript]

[return]
'''


def build_saveload_ks():
    p = SYS / "saveload.ks"
    (SYS / "qslots.tjs").write_text((Path(__file__).resolve().parent / "qslots_runtime.tjs").read_text(encoding="utf-8"), encoding="utf-8")
    (SYS / "qslots_ops.tjs").write_text((Path(__file__).resolve().parent / "qslots_ops_runtime.tjs").read_text(encoding="utf-8"), encoding="utf-8")
    SYS.mkdir(parents=True, exist_ok=True)
    from save_contract import build
    from build_qlie_effect_assets import tjs
    contract=build()
    from save_visual_contract import build as visual
    contract_text="global.SourceSaveVisual="+tjs(visual())+";\n"
    text=SL_TJS.replace("// @SOURCE_SAVE_CONTRACT@",contract_text+"global.SourceSave="+tjs(contract)+";")
    p.write_text(text, encoding="utf-8", newline="\n")
    return p


# ============================================================ 配置画面 ==
CFG_PAGES = ["basic", "text", "sound", "voice", "term"]


def _cfg_parse(rel):
    import parse_ui_layout as P
    return P.parse_file(ROOT / "extracted" / rel)


def _cfg_page_buttons(page):
    """从 layout_<page>.s 取按钮表：图像名 / 位置 / 动作 / 动作参数。"""
    out = []
    for o in _cfg_parse("data11/script/config/layout_%s.s" % page):
        if not o["name"].startswith("Button["):
            continue
        fr = o.get("frames") or {}
        if "0" not in fr:
            continue
        px = o.get("pos") or [0, 0]
        out.append({"img": fr["0"], "on": fr.get("1", fr["0"]),
                    "x": px[0], "y": px[1],
                    "act": (o.get("action") or "").replace("@@!", ""),
                    "val": o.get("arg", 0)})
    return out


def _cfg_defaults():
    """default.txt 是原版的初始值表（KEY=VALUE 一行一条）。"""
    d = {}
    p = CFGSRC / "default.txt"
    if p.exists():
        for ln in p.read_text(encoding="cp932", errors="replace").splitlines():
            ln = ln.strip()
            if not ln or ln.startswith(";") or "=" not in ln:
                continue
            k, v = ln.split("=", 1)
            d[k.strip()] = v.strip()
    return d


def _cfg_label_strip():
    """Basic_Frame.png 是 8 帧竖排的「标签条」，按顺序纵向拼接即得整列标题。

    实测拼好后每个标题正好落在按钮行上（画面モード y=155 / 画質 225 /
    システムアニメーション 295 …），所以不需要额外偏移表。
    """
    fr = load_abmp(CFGSRC / "basic_frame.png")
    W = max(f.width for f in fr)
    out = Image.new("RGBA", (W, sum(f.height for f in fr)), (0, 0, 0, 0))
    y = 0
    for f in fr:
        out.alpha_composite(f, (0, y))
        y += f.height
    return out


def _cfg_pick(name):
    p = CFGSRC / name
    return Image.open(p).convert("RGBA") if p.exists() else None


# 中文界面元素（照 2026-11-12 用户截图抄的文案，不是自己翻的）
CFG_TAB_TEXT  = ["画面设定", "文字设定", "音量设定", "语音设定", "用语辞典"]
CFG_SYS_TEXT  = ["返回标题", "退出游戏", "恢复默认", "返回"]
CFG_BTN_TEXT  = ["全屏", "窗口", "ON", "OFF", "ON", "OFF", "ON", "OFF",
                 "已读", "全部", "ON", "OFF", "ON", "OFF", "ON", "OFF",
                 "ON", "OFF", "ON", "OFF", "ON", "OFF", "高画质", "低画质"]
# 标签行：y 是行中心，与按钮行中心一致
CFG_LABEL_L = [(168, "画面模式"), (238, "画质设定"), (308, "系统信息"),
               (353, "游戏信息"), (439, "显示场景跳过"), (483, "跳过")]
CFG_LABEL_R = [(168, "自动保存：场景"), (243, "改变已选选项的颜色"),
               (288, "选择后解除快进"), (368, "自动移动光标"),
               (418, "自动隐藏光标"), (468, "自动隐藏系统按钮")]
# 底板矩形（x0,y0,x1,y1），按截图里两组面板的分组
CFG_BAND_L = [(28, 145, 700, 192), (28, 215, 700, 262), (28, 285, 700, 377),
              (28, 416, 700, 507)]
CFG_BAND_R = [(706, 145, 1274, 192), (706, 218, 1274, 264), (706, 267, 1274, 313),
              (706, 345, 1274, 392), (706, 395, 1274, 442), (706, 445, 1274, 492)]

# 文字页 / 音量页（layout_text.s / layout_sound.s 的滑块坐标）
# 每项：(行中心 y, 标签, 滑块 x, 滑块 y, 最小值, 最大值)
CFG_TEXT_ROWS = [(313, "文字速度", 270, 305, 1, 20),
                 (438, "自动播放速度", 270, 430, 0, 100),
                 (568, "窗口透明度", 890, 560, 0, 255)]
CFG_TEXT_BAND = [(30, 285, 640, 345), (30, 410, 640, 470), (660, 540, 1270, 600)]

CFG_SOUND_ROWS = [(168, "主音量", 240, 160, 0, 100),
                  (273, "BGM音量", 240, 265, 0, 100),
                  (348, "效果音量", 240, 340, 0, 100),
                  (423, "语音音量", 240, 415, 0, 100),
                  (498, "系统音量", 240, 490, 0, 100),
                  (573, "动画音量", 240, 565, 0, 100)]
CFG_SOUND_BAND = [(28, 140, 660, 200), (28, 245, 660, 305), (28, 320, 660, 380),
                  (28, 395, 660, 455), (28, 470, 660, 530), (28, 545, 660, 605)]

CFG_TRACK_W = 299    # hscroll_bar.b 的轨道宽度
CFG_TRACK_H = 17

# 配色（从截图采样：板体紫、描边金、标签米白）
C_BAND_T  = (128, 104, 130)
C_BAND_B  = (104, 84, 110)
C_GOLD    = (216, 178, 98)
C_BAND_LN = (196, 160, 92)
C_LABEL   = (245, 238, 228)
C_BTN_N_T = (140, 112, 152)
C_BTN_N_B = (108, 84, 122)
C_BTN_S_T = (96, 70, 106)
C_BTN_S_B = (72, 50, 80)
C_TXT_N   = (255, 255, 255)
C_TXT_S   = (255, 222, 128)


def _cfg_font(size):
    from PIL import ImageFont
    for name in ("msyhbd.ttc", "simhei.ttf", "msyh.ttc"):
        p = Path("C:/Windows/Fonts") / name
        if p.exists():
            try:
                return ImageFont.truetype(str(p), size)
            except OSError:
                pass
    return ImageFont.load_default()


def _vgrad(size, top, bot):
    from PIL import ImageDraw
    w, h = size
    im = Image.new("RGBA", size)
    d = ImageDraw.Draw(im)
    for y in range(h):
        t = y / max(1, h - 1)
        d.line([(0, y), (w, y)],
               fill=(int(top[0] + (bot[0] - top[0]) * t),
                     int(top[1] + (bot[1] - top[1]) * t),
                     int(top[2] + (bot[2] - top[2]) * t), 255))
    return im


def _plate(w, h, sel, ss=3):
    """六角板（左右削角），与原版按钮同形。ss = 超采样倍数。"""
    from PIL import ImageDraw
    W, H = w * ss, h * ss
    im = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    cut = int(9 * ss)
    pts = [(0, H // 2), (cut, 0), (W - cut, 0), (W - 1, H // 2),
           (W - cut, H - 1), (cut, H - 1)]
    body = _vgrad((W, H), C_BTN_S_T if sel else C_BTN_N_T,
                  C_BTN_S_B if sel else C_BTN_N_B)
    mask = Image.new("L", (W, H), 0)
    ImageDraw.Draw(mask).polygon(pts, fill=255)
    im.paste(body, (0, 0), mask)
    d.line(pts + [pts[0]], fill=C_GOLD + (255,), width=max(3, ss + 1))
    return im.resize((w, h), Image.LANCZOS)


_BAND_PATCH = None


def _band_patch():
    """从原版 basic_frame.png 里取一块干净的紫色底板纹理（自带纸纹与金线）。

    用户指出「紫色背景不是纯色块」——确实，原版是带纸纹的紫底 + 米色分隔条。
    这里直接裁原图的一块无字区域来平铺，不再用自调渐变色。
    """
    global _BAND_PATCH
    if _BAND_PATCH is None:
        fr = load_abmp(CFGSRC / "basic_frame.png")
        # frame 3 的 x 280..520 是整条横带里没有文字的一段
        _BAND_PATCH = fr[3].crop((300, 8, 500, 24)).convert("RGBA")
    return _BAND_PATCH


def _band(w, h, ss=3):
    from PIL import ImageDraw
    W, H = w * ss, h * ss
    patch = _band_patch().resize((200 * ss // 2, 16 * ss // 2), Image.LANCZOS)
    body = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    px, py = patch.width, patch.height
    for ty in range(0, H, py):
        for tx in range(0, W, px):
            body.alpha_composite(patch, (tx, ty))
    mask = Image.new("L", (W, H), 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, W - 1, H - 1], radius=8 * ss, fill=255)
    im = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    im.paste(body, (0, 0), mask)
    ImageDraw.Draw(im).rounded_rectangle([0, 0, W - 1, H - 1], radius=8 * ss,
                                         outline=C_BAND_LN + (255,), width=max(2, ss))
    return im.resize((w, h), Image.LANCZOS)



def _cfg_voice_cards():
    """解析 layout_voice.s 得到 17 张角色卡：卡图 / 静音键 / 试听键 / 音量条位置。"""
    import re
    t = (CFGSRC / "layout_voice.s").read_bytes().decode("cp932", errors="replace")
    cards = {}
    for m in re.finditer(r"\\scp,(CImage|MButton|TButton|VScroll)\[(\d+)\](.*?)(?=\\scp,|\Z)",
                         t, re.S):
        kind, idx, blk = m.group(1), int(m.group(2)), m.group(3)
        pos = re.search(r"\\p,(\d+),(\d+)", blk)
        if not pos:
            continue
        c = cards.setdefault(idx, {})
        c[kind.lower()] = (int(pos.group(1)), int(pos.group(2)))
        if kind == "CImage":
            img = re.search(r'\\l,"([^"]+)"', blk)
            if img:
                c["img"] = img.group(1)
        # 名字直接从卡图文件名取：Voice_ルナ01.png -> ルナ
        # （\us 的第二个参数解析容易串行，文件名更可靠）
    out = []
    for i in sorted(cards):
        c = cards[i]
        if "img" not in c or "cimage" not in c:
            continue
        img = c["img"]
        c["name"] = img[len("Voice_"):-len("01.png")]
        out.append(c)
    return out


def build_config_assets():
    """旧手绘设置页，仅保留用于追溯已交付的兼容性小样。

    此前“中文 UI 图无法解出”是错误结论。中文原图已从同一 EXE 完整解出；
    本函数的 _plate/_band/文字重绘均列为返工，不能视为原数据复刻。
    """
    from PIL import ImageDraw
    made = 0

    def out(im, name):
        nonlocal made
        im.save(DST / name)
        made += 1

    # 压暗层：原版是「当前画面透出来再压暗」，不是不透明底图
    veil = Image.new("RGBA", (1280, 720), (0, 0, 0, 150))
    out(veil, "cfg_veil.png")

    # 面板层：底板 + 中文标签 + 4 个系统键
    panel = Image.new("RGBA", (1280, 720), (0, 0, 0, 0))
    for (x0, y0, x1, y1) in CFG_BAND_L + CFG_BAND_R:
        bd = _band(x1 - x0, y1 - y0)
        panel.alpha_composite(bd, (x0, y0))
    d = ImageDraw.Draw(panel)
    f_lab = _cfg_font(21)
    for cy, txt in CFG_LABEL_L:
        d.text((52, cy), txt, font=f_lab, fill=C_LABEL + (255,), anchor="lm")
    for cy, txt in CFG_LABEL_R:
        d.text((687, cy), txt, font=f_lab, fill=C_LABEL + (255,), anchor="lm")
    f_sys = _cfg_font(15)
    for i, txt in enumerate(CFG_SYS_TEXT):
        pl = _plate(132, 31, False)
        x = (430, 580, 730, 880)[i]
        panel.alpha_composite(pl, (x, 670))
        d.text((x + 66, 685), txt, font=f_sys, fill=C_TXT_N + (255,), anchor="mm")
    out(panel, "cfg_panel.png")

    # 页签（普通 / 当前页）
    f_tab = _cfg_font(14)
    for i, txt in enumerate(CFG_TAB_TEXT):
        for on in (0, 1):
            pl = _plate(130, 26, bool(on))
            dd = ImageDraw.Draw(pl)
            dd.text((65, 13), txt, font=f_tab,
                    fill=(C_TXT_S if on else C_TXT_N) + (255,), anchor="mm")
            out(_strip3(pl, pl), "cfg_tab_%s%s.png" % (CFG_PAGES[i], "_on" if on else ""))

    # 24 个选项按钮（普通 / 选中）
    f_btn = _cfg_font(15)
    for i, txt in enumerate(CFG_BTN_TEXT):
        for on in (0, 1):
            pl = _plate(136, 27, bool(on))
            dd = ImageDraw.Draw(pl)
            dd.text((68, 13), txt, font=f_btn,
                    fill=(C_TXT_S if on else C_TXT_N) + (255,), anchor="mm")
            out(_strip3(pl, pl), "cfg_btn_%02d%s.png" % (i, "_on" if on else ""))
    # ---------------- 文字页 / 音量页：底板 + 中文标签 + 轨道 ----------------
    f_lab2 = _cfg_font(20)
    f_sys2 = _cfg_font(15)

    def page_panel(rows, bands):
        img = Image.new("RGBA", (1280, 720), (0, 0, 0, 0))
        for (x0, y0, x1, y1) in bands:
            img.alpha_composite(_band(x1 - x0, y1 - y0), (x0, y0))
        dd = ImageDraw.Draw(img)
        for (ry, txt, sx, sy, _mn, _mx) in rows:
            lx = 52
            for (bx0, by0, _bx1, by1) in bands:
                if by0 <= ry <= by1:
                    lx = bx0 + 22
                    break
            dd.text((lx, ry), txt, font=f_lab2, fill=C_LABEL + (255,), anchor="lm")
        for i, txt in enumerate(CFG_SYS_TEXT):
            pl = _plate(132, 31, False)
            x = (430, 580, 730, 880)[i]
            img.alpha_composite(pl, (x, 670))
            dd.text((x + 66, 685), txt, font=f_sys2, fill=C_TXT_N + (255,), anchor="mm")
        return img

    out(page_panel(CFG_TEXT_ROWS, CFG_TEXT_BAND), "cfg_panel_text.png")
    out(page_panel(CFG_SOUND_ROWS, CFG_SOUND_BAND), "cfg_panel_sound.png")

    track = Image.new("RGBA", (CFG_TRACK_W, CFG_TRACK_H), (0, 0, 0, 0))
    ImageDraw.Draw(track).rounded_rectangle(
        [0, 0, CFG_TRACK_W - 1, CFG_TRACK_H - 1], radius=7,
        fill=(64, 46, 70, 255), outline=C_BAND_LN + (255,), width=1)
    out(_strip3(track, track.copy()), "cfg_track.png")

    # 21 档预渲染轨道：进度条与滑块头直接画在图里。
    # 为什么不在运行时画：普通 Layer 会挡住下面按钮的点击，
    # 而 alpha=1 的透明命中层在 htMask 下又判不出命中。把状态烘进按钮图最稳。
    knob_im = _plate(22, CFG_TRACK_H, True)
    for k in range(21):
        t2 = track.copy()
        dd2 = ImageDraw.Draw(t2)
        fw = int((CFG_TRACK_W - 6) * k / 20.0)
        if fw > 2:
            dd2.rectangle([2, 2, 2 + fw, CFG_TRACK_H - 3], fill=(224, 186, 104, 255))
        t2.alpha_composite(knob_im, (max(0, min(CFG_TRACK_W - 22, fw - 8)), 0))
        out(_strip3(t2, t2.copy()), "cfg_trk_%02d.png" % k)

    # ---------------- 语音页：17 张角色卡 + 静音/试听/音量 ----------------
    cards = _cfg_voice_cards()
    for i, c in enumerate(cards):
        a = _cfg_pick(c["img"])
        b = _cfg_pick(c["img"].replace("01.png", "02.png"))
        if a: out(a, "cfg_card_%02d.png" % i)
        if b: out(b, "cfg_card_%02d_off.png" % i)

    bm = load_abmp(CFGSRC / "button_voicemute.b")
    out(_strip3(bm[0], bm[1]), "cfg_mute.png")
    bt = load_abmp(CFGSRC / "button_voicetest.b")
    out(_strip3(bt[0], bt[1]), "cfg_test.png")

    # 语音页音量条：150x11，21 档预渲染（同主页滑块的做法）
    VW, VH = 150, 11
    for k in range(21):
        t2 = Image.new("RGBA", (VW, VH), (0, 0, 0, 0))
        d2 = ImageDraw.Draw(t2)
        d2.rounded_rectangle([0, 0, VW - 1, VH - 1], radius=5,
                             fill=(64, 46, 70, 255), outline=C_BAND_LN + (255,), width=1)
        fw = int((VW - 4) * k / 20.0)
        if fw > 1:
            d2.rectangle([2, 2, 2 + fw, VH - 3], fill=(224, 186, 104, 255))
        d2.rectangle([max(1, min(VW - 4, fw)), 0, min(VW - 2, fw + 3), VH - 1],
                     fill=(232, 204, 140, 255))
        out(_strip3(t2, t2.copy()), "cfg_vtrk_%02d.png" % k)

    vimg = Image.new("RGBA", (1280, 720), (0, 0, 0, 0))
    dv = ImageDraw.Draw(vimg)
    for i, txt in enumerate(CFG_SYS_TEXT):
        pl = _plate(132, 31, False)
        x = (430, 580, 730, 880)[i]
        vimg.alpha_composite(pl, (x, 670))
        dv.text((x + 66, 685), txt, font=f_sys2, fill=C_TXT_N + (255,), anchor="mm")
    out(vimg, "cfg_panel_voice.png")

    hit = Image.new("RGBA", (132, 31), (255, 255, 255, 1))
    out(_strip3(hit, hit.copy()), "cfg_hit.png")
    return made


def build_config_ks():
    rows = _cfg_page_buttons("basic")
    tab = []
    for i, r in enumerate(rows):
        tab.append('\t%%[ img: "cfg_btn_%02d.png", on: "cfg_btn_%02d_on.png",'
                   ' x: %d, y: %d, act: "%s", val: %d ]'
                   % (i, i, r["x"], r["y"], r["act"], r["val"]))
    table = ",\n".join(tab)

    d = _cfg_defaults()
    kv = []
    for k in ("Screen", "Quality", "EffectSpeed", "SysEffectSpeed", "SceneSkipMenu",
              "SkipMode", "AutoSaveScene", "SelectedColor", "KeepSkip",
              "CursorAutoMove", "CursorHideTime", "InterfaceHide",
              "TextSpeed", "WindowAlpha",
              "MasterVolume", "BGMVolume", "SEVolume", "VoiceVolume",
              "SysSEVolume", "MovieVolume"):
        v = d.get(k, "0")
        try:
            v = int(v)
        except ValueError:
            v = 0
        kv.append('\t"%s" => %d' % (k, v))
    # 自动播放速度在 default.txt 里叫 AutoTextWait，界面上的动作名是 AutoSpeed
    kv.append('\t"AutoSpeed" => %d' % int(d.get("AutoTextWait", "40") or 40))
    for i in range(len(_cfg_voice_cards())):
        kv.append('\t"vvol%d" => 100' % i)
    vals = ",\n".join(kv)

    sl = []
    for page, rows in ((1, CFG_TEXT_ROWS), (2, CFG_SOUND_ROWS)):
        for (ry, txt, sx, sy, mn, mx) in rows:
            act = {1: ("TextSpeed", "AutoSpeed", "WindowAlpha"),
                   2: ("MasterVolume", "BGMVolume", "SEVolume",
                       "VoiceVolume", "SysSEVolume", "MovieVolume")}[page][len(sl) % 3 if page == 1 else (len(sl) - 3)]
            sl.append('\t%%[ page: %d, act: "%s", x: %d, y: %d, w: %d, min: %d, max: %d ]'
                      % (page, act, sx, sy, CFG_TRACK_W, mn, mx))
    vc = _cfg_voice_cards()

    def _fallback(c, dx):
        return c.get("vscroll") if dx == 100 else None

    for i, c in enumerate(vc):
        if "vscroll" not in c or c["name"] == "その他":
            continue          # 最后一张「その他」的卡图里已经画好了全体静音面板
        sv = c["vscroll"]
        sl.append('\t%%[ page: 3, kind: "v", act: "vvol%d", x: %d, y: %d, w: 150, min: 0, max: 100 ]'
                  % (i, sv[0], sv[1]))
    sliders = ",\n".join(sl)

    vo = []
    for i, c in enumerate(vc):
        ctl = 1 if ("mbutton" in c and "tbutton" in c and c["name"] != "その他") else 0
        mx, my = c.get("mbutton") or (0, 0)
        tx, ty = c.get("tbutton") or (0, 0)
        vo.append('\t%%[ name: "%s", card: "cfg_card_%02d.png", cardOff: "cfg_card_%02d_off.png",'
                  ' x: %d, y: %d, mx: %d, my: %d, tx: %d, ty: %d, ctl: %d ]'
                  % (c["name"], i, i, c["cimage"][0], c["cimage"][1], mx, my, tx, ty, ctl))
    voice = ",\n".join(vo)

    tpl = (CFG_TJS.replace("@@TABLE@@", table)
                  .replace("@@VALS@@", vals)
                  .replace("@@SLIDERS@@", sliders)
                  .replace("@@VOICE@@", voice))
    p = SYS / "config.ks"
    SYS.mkdir(parents=True, exist_ok=True)
    p.write_text(tpl, encoding="utf-8")
    return p


CFG_TJS = r'''; ============================================================
; 配置画面 —— 由 pipeline/build_ui_assets.py 生成，请勿手改
;
; 布局与素材全部来自 extracted/data11/script/config/：
;   layout_common.s  底图 (0,0) / 5 个页签 (600/740/880/1020/1160, y=60)
;                    4 个系统键 (430/580/730/880, y=670)
;   layout_basic.s   24 个二选一按钮（12 组设置），坐标见 CFG.TABLE
;   Basic_Frame.png  8 帧竖排的标签条，按序拼接后标题正好落在按钮行上
;   default.txt      初始值（Screen / EffectSpeed / … 一行一条）
; ============================================================

[iscript]

global.CFG = %[];

global.CFG.Z      = 2200000;   // 高于存档画面(2100000)：从存档里开配置也要压住
global.CFG.TAB_X  = [600, 740, 880, 1020, 1160];
global.CFG.TAB_Y  = 60;
global.CFG.SYS_X  = [430, 580, 730, 880];
global.CFG.SYS_Y  = 670;
global.CFG.PAGES  = ["basic", "text", "sound", "voice", "term"];
global.CFG.PAGECN = ["画面设定", "文字设定", "音量设定", "语音设定", "用语辞典"];
global.CFG.SYSACT = ["reset", "quit", "pageinit", "cancel"];
global.CFG.SYSIMG = ["title", "quit", "reset", "cancel"];

global.CFG.page   = 0;
global.CFG.isOpen = false;
global.CFG.built  = false;
global.CFG.layers = [];
global.CFG.tabs   = [];
global.CFG.btns   = [];
global.CFG.sliders = [];
global.CFG.panels  = [];
global.CFG.vcards  = [];
global.CFG.vmute   = [];
global.CFG.dragAct = "";

global.CFG.vals = %[
@@VALS@@
];

global.CFG.TABLE = [
@@TABLE@@
];

// 滑块：page 1=文字页 2=音量页 3=语音页；(x,y) 是轨道左上角，w 是轨道宽
// kind: "" 用 cfg_trk_XX.png（299 宽），"v" 用 cfg_vtrk_XX.png（150 宽）
global.CFG.SLIDERS = [
@@SLIDERS@@
];

// 语音页的 17 张角色卡
global.CFG.VOICE = [
@@VOICE@@
];

// iscript 上下文里没有 Math（实测 gpd "Math" 直接抛异常）。
// 只做整数除法：先取余再除，结果一定是整数，不会留 15.0000000002 这种尾巴。
global.CFG.div = function(a, b)
{
	if(b == 0) return 0;
	return (a - (a % b)) / b;
};

global.CFG.dbg = function(msg)
{
	try { dm("CFG: " + msg); } catch(e) { }
};

global.CFG.se = function(name)
{
	try { global.kag.se[5].play(%[storage: name]); } catch(e) { }
};

class CFGSlider extends ButtonLayer
{
	var act;

	function CFGSlider(win, par, a)
	{
		super.ButtonLayer(win, par);
		act = a;
	}

	function onMouseDown(x, y, button, shift)
	{
		if(button == global.mbLeft)
		{
			global.CFG.dragAct = act;
			global.CFG.setFromX(act, x);
		}
	}

	function onMouseMove(x, y, button, shift)
	{
		if(global.CFG.dragAct == act) global.CFG.setFromX(act, x);
	}

	function onMouseUp(x, y, button, shift)
	{
		global.CFG.dragAct = "";
	}
}

class CFGButton extends ButtonLayer
{
	var act;
	var val;

	function CFGButton(win, par, action, argument)
	{
		super.ButtonLayer(win, par);
		act = action;
		val = argument;
	}

	function onExecute(x, y, button, shift)
	{
		if(button == global.mbLeft) global.CFG.onButton(this.act, this.val);
	}

	function onMouseEnter()
	{
		super.onMouseEnter(...);
		global.CFG.se("sys_onmouse.wav");
	}

	function onMouseDown()
	{
		super.onMouseDown(...);
		global.CFG.se("sys_onclick02.wav");
	}
}

global.CFG.newLayer = function(z)
{
	var l = new global.Layer(global.kag, global.kag.fore.base);
	l.absolute = global.CFG.Z + z;
	l.visible = false;
	global.CFG.layers.push(l);
	return l;
};

global.CFG.fit = function(l)
{
	try
	{
		if(l.imageWidth > 0 && l.imageHeight > 0) l.setSize(l.imageWidth, l.imageHeight);
	}
	catch(e) { }
};

global.CFG.newButton = function(z, act, val)
{
	var b = new global.CFGButton(global.kag, global.kag.fore.base, act, val);
	b.absolute = global.CFG.Z + z;
	b.visible = false;
	global.CFG.layers.push(b);
	return b;
};

global.CFG.build = function()
{
	if(global.CFG.built) return true;

	var i, t, a, b, pnl;

	// 压暗层：原版配置页是「当前画面透出来再压暗」，不是不透明底图
	global.CFG.back = global.CFG.newLayer(0);
	global.CFG.back.loadImages("cfg_veil.png");
	global.CFG.fit(global.CFG.back);
	global.CFG.back.setPos(0, 0);

	// 三张页面底板：基本页 / 文字页 / 音量页（底板+中文标签+系统键都烘在里面）
	var pns = ["cfg_panel.png", "cfg_panel_text.png", "cfg_panel_sound.png",
	           "cfg_panel_voice.png"];
	for(i = 0; i < pns.count; ++i)
	{
		pnl = global.CFG.newLayer(10 + i);
		pnl.loadImages(pns[i]);
		global.CFG.fit(pnl);
		pnl.setPos(0, 0);
		global.CFG.panels.push(pnl);
	}

	// 页签：普通态 / 点亮态各一层，靠 visible 切，避免每次 refresh 重新读盘
	for(i = 0; i < 5; ++i)
	{
		a = global.CFG.newButton(100 + i, "page", i);
		a.loadImages("cfg_tab_" + global.CFG.PAGES[i] + ".png");
		a.setPos(global.CFG.TAB_X[i], global.CFG.TAB_Y);

		b = global.CFG.newButton(150 + i, "page", i);
		b.loadImages("cfg_tab_" + global.CFG.PAGES[i] + "_on.png");
		b.setPos(global.CFG.TAB_X[i], global.CFG.TAB_Y);

		global.CFG.tabs.push(%[ n: a, on: b ]);
	}

	// 系统键的图案与中文已烘在 cfg_panel.png 里，这里只铺透明命中层
	for(i = 0; i < 4; ++i)
	{
		a = global.CFG.newButton(200 + i, global.CFG.SYSACT[i], 0);
		a.loadImages("cfg_hit.png");
		a.setPos(global.CFG.SYS_X[i], global.CFG.SYS_Y);
		a.hitType = 0;
	}

	for(i = 0; i < global.CFG.TABLE.count; ++i)
	{
		t = global.CFG.TABLE[i];

		a = global.CFG.newButton(300 + i, t.act, t.val);
		a.loadImages(t.img);
		a.setPos(t.x, t.y);

		b = global.CFG.newButton(400 + i, t.act, t.val);
		b.loadImages(t.on);
		b.setPos(t.x, t.y);

		global.CFG.btns.push(%[ n: a, on: b, act: t.act, val: t.val ]);
	}

	// 滑块：填充 / 滑块头 / 数值 / 命中层（命中层最上，避免被自己的视觉层挡住点击）
	for(i = 0; i < global.CFG.SLIDERS.count; ++i)
	{
		t = global.CFG.SLIDERS[i];

		var tx2 = global.CFG.newLayer(1500 + i);
		tx2.setSize(64, 22);
		tx2.face = global.dfAlpha;
		tx2.font.face = "SimHei";

		var h = new global.CFGSlider(global.kag, global.kag.fore.base, t.act);
		h.absolute = global.CFG.Z + 1400 + i;
		h.visible = false;
		// 轨道图本身就是按钮（不透明图才能被 htMask 命中；alpha=1 的透明层判不出）
		h.loadImages("cfg_track.png");
		h.setPos(t.x, t.y);
		global.CFG.layers.push(h);

		global.CFG.sliders.push(%[ act: t.act, page: t.page, txt: tx2, hit: h ]);
	}

	// 语音页：17 张角色卡（卡图 / 静音 / 试听）
	for(i = 0; i < global.CFG.VOICE.count; ++i)
	{
		t = global.CFG.VOICE[i];
		global.CFG.vmute[i] = 0;

		var cd = global.CFG.newLayer(1000 + i);
		cd.loadImages(t.card);
		global.CFG.fit(cd);
		cd.setPos(t.x, t.y);

		var mo = null, te = null;
		if(t.ctl)
		{
			mo = global.CFG.newButton(1100 + i, "vmute", i);
			mo.loadImages("cfg_mute.png");
			mo.setPos(t.mx, t.my);

			te = global.CFG.newButton(1200 + i, "vtest", i);
			te.loadImages("cfg_test.png");
			te.setPos(t.tx, t.ty);
		}

		global.CFG.vcards.push(%[ card: cd, mute: mo, test: te, i: i ]);
	}

	global.CFG.msg = global.CFG.newLayer(600);
	global.CFG.msg.setSize(560, 40);
	global.CFG.msg.face = global.dfAlpha;
	global.CFG.msg.font.height = 22;
	global.CFG.msg.font.face = "SimHei";
	global.CFG.msg.setPos(360, 330);

	global.CFG.built = true;
	return true;
};

global.CFG.refresh = function()
{
	if(!global.CFG.built) return;

	var i, it, sel, cur = global.CFG.page;

	for(i = 0; i < 5; ++i)
	{
		global.CFG.tabs[i].n.visible  = (i != cur);
		global.CFG.tabs[i].on.visible = (i == cur);
	}

	for(i = 0; i < global.CFG.btns.count; ++i)
	{
		it = global.CFG.btns[i];
		if(cur != 0)
		{
			it.n.visible = false;
			it.on.visible = false;
			continue;
		}
		sel = false;
		if(global.CFG.vals[it.act] !== void) sel = (global.CFG.vals[it.act] == it.val);
		it.n.visible  = !sel;
		it.on.visible = sel;
	}

	for(i = 0; i < global.CFG.panels.count; ++i)
		global.CFG.panels[i].visible = (i == cur) || (cur == 4 && i == 3);
		// 用语辞典页没有自己的底板，借用只含系统键的语音页面板，否则那页没有返回键

	for(i = 0; i < global.CFG.sliders.count; ++i)
	{
		var sl = global.CFG.sliders[i];
		var on = (sl.page == cur);
		sl.txt.visible = on;
		sl.hit.visible = on;
		if(on) global.CFG.syncSlider(sl.act);
	}

	var v3 = (cur == 3);
	for(i = 0; i < global.CFG.vcards.count; ++i)
	{
		var vc = global.CFG.vcards[i];
		vc.card.visible = v3;
		if(vc.mute !== null) { vc.mute.visible = v3; vc.test.visible = v3; }
		if(v3)
		{
			var cfgv = global.CFG.VOICE[i];
			vc.card.loadImages(global.CFG.vmute[i] ? cfgv.cardOff : cfgv.card);
		}
	}

	// 用语辞典页还没做：只保留页签与系统键。
	// 之前试过画「尚未移植」提示，但 colorRect 之后 drawText 画不上字
	// （dfAlpha 层上重设 face 也不行），宁可不画，别留个灰块。
	global.CFG.msg.visible = false;
};


global.CFG.sliderOf = function(act)
{
	var i;
	for(i = 0; i < global.CFG.SLIDERS.count; ++i)
		if(global.CFG.SLIDERS[i].act == act) return global.CFG.SLIDERS[i];
	return null;
};

global.CFG.setFromX = function(act, lx)
{
	var it = global.CFG.sliderOf(act);
	if(it === null) return;
	var rx = lx;
	if(rx < 0) rx = 0;
	if(rx > it.w) rx = it.w;
	var span = it.max - it.min;
	global.CFG.vals[act] = it.min + global.CFG.div(rx * span, it.w);
	global.CFG.syncSlider(act);
};

global.CFG.syncSlider = function(act)
{
	var it = global.CFG.sliderOf(act);
	if(it === null) return;

	var v = global.CFG.vals[act];
	if(v === void) v = it.min;
	if(v < it.min) v = it.min;
	if(v > it.max) v = it.max;

	var i, sl;
	for(i = 0; i < global.CFG.sliders.count; ++i)
		if(global.CFG.sliders[i].act == act) { sl = global.CFG.sliders[i]; break; }
	if(sl === void) return;

	// 进度条与滑块头都烘在 21 档预渲染图里，这里按档位换图
	var span2 = (it.max == it.min) ? 1 : (it.max - it.min);
	var step = global.CFG.div((v - it.min) * 20, span2);
	if(step < 0) step = 0;
	if(step > 20) step = 20;
	var pfx = (it.kind === "v") ? "cfg_vtrk_" : "cfg_trk_";
	sl.hit.loadImages(pfx + (step < 10 ? "0" : "") + step + ".png");
	if(it.kind === "v") return;          // 语音卡太窄，不画数值

	sl.txt.face = global.dfAlpha;
	sl.txt.fillRect(0, 0, 64, 22, 0, 0);
	sl.txt.face = global.dfAlpha;
	sl.txt.font.height = 17;
	sl.txt.drawText(0, 0, "" + v, 0xfff2e4c8, 255);
	sl.txt.setPos(it.x + it.w + 14, it.y - 3);
};

global.CFG.onButton = function(act, val)
{
	global.CFG.dbg("onButton " + act + " val=" + val);
	global.CFG.se("sys_onclick.wav");

	if(act == "cancel")
	{
		if(global.SL !== void && global.SL.isOpen && global.SL.delMode)
		{
			global.SL.delMode = false;
			global.SL.refresh();
			return;
		}
		global.CFG.close();
		return;
	}

	if(act == "page") { global.CFG.page = val; global.CFG.refresh(); return; }

	if(act == "vmute")
	{
		global.CFG.vmute[val] = global.CFG.vmute[val] ? 0 : 1;
		global.CFG.refresh();
		return;
	}
	if(act == "vtest") { global.CFG.toast("试听：尚未接通"); return; }

	if(act == "reset")    { global.CFG.toast("恢复默认：尚未接通"); return; }
	if(act == "quit")     { global.CFG.toast("退出游戏：尚未接通"); return; }
	if(act == "pageinit") { global.CFG.toast("本页恢复默认：尚未接通"); return; }

	global.CFG.vals[act] = val;
	global.CFG.refresh();
	global.CFG.toast(act + " = " + val);
};

global.CFG.toastL = null;
global.CFG.timer  = null;

global.CFG.toast = function(text)
{
	try
	{
		if(global.CFG.toastL === null)
		{
			var l = new global.Layer(global.kag, global.kag.fore.base);
			l.absolute = global.CFG.Z + 900;
			l.setSize(320, 40);
			l.font.height = 20;
			l.font.face = "SimHei";
			l.visible = false;
			global.CFG.toastL = l;
		}
		var t = global.CFG.toastL;
		t.face = global.dfAlpha;
		t.colorRect(0, 0, 320, 40, 0xC0000000);
		t.drawText(14, 10, text, 0xffffffff, 255);
		t.setPos(480, 620);
		t.visible = true;
		if(global.CFG.timer === null)
		{
			global.CFG.timer = new global.Timer(function()
			{
				if(global.CFG.toastL !== null) global.CFG.toastL.visible = false;
			}, '');
		}
		global.CFG.timer.interval = 1200;
		global.CFG.timer.enabled = false;
		global.CFG.timer.enabled = true;
	}
	catch(e) { }
};

global.CFG.setVisible = function(b)
{
	var i;
	for(i = 0; i < global.CFG.layers.count; ++i)
		try { global.CFG.layers[i].visible = b; } catch(e) { }
	if(!b && global.CFG.toastL !== null) global.CFG.toastL.visible = false;
};

global.CFG.open = function()
{
	if(global.CFG.isOpen) return;

	if(global.CFG.built)
	{
		var alive = false;
		try { alive = (global.CFG.back.parent !== null); } catch(e) { alive = false; }
		if(!alive)
		{
			global.CFG.built  = false;
			global.CFG.layers = [];
			global.CFG.tabs   = [];
			global.CFG.btns   = [];
			global.CFG.sliders = [];
			global.CFG.panels  = [];
			global.CFG.vcards  = [];
			global.CFG.vmute   = [];
		}
	}

	if(!global.CFG.build()) return;

	global.CFG.page = 0;
	global.CFG.dbg("open enter");
	try { global.SysButtons.setVisible(false); } catch(e) { }
	global.CFG.isOpen = true;
	global.CFG.setVisible(true);
	global.CFG.refresh();
	global.CFG.dbg("open done layers=" + global.CFG.layers.count);
};

global.CFG.close = function()
{
	global.CFG.isOpen = false;
	global.CFG.setVisible(false);
	try { global.SysButtons.setVisible(true); } catch(e) { }
};

// 开着时吃掉所有点击，否则一次点击既点按钮又推进正文
try
{
	global.kag.leftClickHook.push(function()
	{
		if(!global.CFG.isOpen) return false;
		return true;
	});
}
catch(e) { global.CFG.dbg("leftClickHook 注册失败: " + e.message); }

[endscript]

[return]
'''


def main():
    DST.mkdir(parents=True, exist_ok=True)
    f = build_msgfull()
    w = build_window_frame()
    n = build_button_strips()
    se = copy_sys_se()
    ic = copy_icons()
    fl = build_flash()
    ah = build_sysaux_hit()
    ui = build_ui_init()
    sb = build_sysbuttons_ks()
    sl = build_saveload_assets()
    sk = build_saveload_ks()
    # The legacy hand-painted config generator above is no longer used.
    from build_source_config_runtime import build as build_original_config
    ca, ck = build_original_config()
    print(f"全屏框   : {f}  {Image.open(f).size}")
    print(f"窗口框   : {w}  {Image.open(w).size}")
    print(f"按钮条   : {n} 个 -> {DST}/sys_*.png  （每条 3 帧横排，帧宽 88）")
    print(f"按钮音   : {se} 个 -> {SND}")
    print(f"闪白层   : {fl}  {Image.open(fl).size}")
    print(f"独立图标 : {ic} 个")
    print(f"UI 脚本  : {ui}")
    print(f"按钮条脚本: {sb}")
    print(f"存档界面 : {sl} 张 -> {DST}/sl_*.png")
    print(f"存档脚本 : {sk}")
    print(f"配置界面 : {ca} 张原始位图 -> {DST}/qcfg/")
    print(f"配置脚本 : {ck}")


if __name__ == "__main__":
    main()
