; ============================================================
; 系统按钮条 —— 由 pipeline/build_ui_assets.py 生成，请勿手改
;
; 依据 extracted/data11/avg/window/layout_window.s 的 SysButton[2..10]
;   \li,0 = 普通图  \li,1 = 点亮图（原版只有两态，按下与悬停共用点亮图）
; 图形 sys/<name>.png 为 3 帧横排：0 普通 / 1 按下 / 2 悬停，
; ButtonLayer 自动按 width = imageWidth \ 3 切帧。
;
; 为什么不用 [button]：KAG3 的 [button] 是消息层的子对象，[cm] 清层会把
; 它一起销毁，每翻一页都要重建 9 个；而且消息层会盖住图形层。
; 这里直接用 ButtonLayer 建在 fore.base 下，absolute 高于 message0，
; 一次创建、常驻、可悬停换图。
; ============================================================

[iscript]

global.SysButtons = %[];

global.SysButtons.LIST = [
	%[ name: "qsave", act: "qsave" ],
	%[ name: "qload", act: "qload" ],
	%[ name: "back", act: "back" ],
	%[ name: "save", act: "save" ],
	%[ name: "load", act: "loadmenu" ],
	%[ name: "config", act: "config" ],
	%[ name: "skip", act: "skip" ],
	%[ name: "auto", act: "auto" ],
	%[ name: "log", act: "log" ]
];

global.SysButtons.LEFT    = 406;
global.SysButtons.TOP     = 689;
global.SysButtons.WIDTH   = 88;
global.SysButtons.HEIGHT  = 27;
global.SysButtons.STEP    = 90;
global.SysButtons.ORIGINS = [ [246,676], [406,689] ]; // source full / window layouts
global.SysButtons.setLayout = function(mode)
{
	// r055: the row follows the *visible* text box instead of QReader's internal
	// frame mode.  QReader.frameMode starts as "window"; the prologue script
	// (scenario/本編/c00_01a.ks) calls setFrame("window") at line 22 and only
	// switches to setFrame("full") at line 52, ~1.5 s later (after the shutter
	// wait).  Nothing is visible in that gap (sourceMessageShow=false), so the
	// raw mode put the bar at the "window" origin 406,689 for ~1.5 s and then
	// made it jump to 246,676 - the "first appears under the text box, then
	// snaps left" the user reported.  Deriving the origin from what is actually
	// on screen removes that frame entirely.
	if(typeof global.QReader != "undefined")
		mode = (global.QReader.frameMode == "window" && global.QReader.sourceMessageShow) ? "window" : "full";
	var p=global.SysButtons.ORIGINS[mode=="full"?0:1];
	global.SysButtons.LEFT=p[0];global.SysButtons.TOP=p[1];
	var sig=mode+"@"+global.SysButtons.LEFT+","+global.SysButtons.TOP;
	if(global.SysButtons.lastLayoutSig != sig)
	{
		global.SysButtons.lastLayoutSig = sig;
		try {
			global.Debug.message("SYSBTN_LAYOUT mode=" + mode
				+ " left=" + global.SysButtons.LEFT + " top=" + global.SysButtons.TOP
				+ " frameMode=" + (typeof global.QReader == "undefined" ? "-" : global.QReader.frameMode)
				+ " msg=" + (typeof global.QReader == "undefined" ? -1 : int(global.QReader.sourceMessageShow))
				+ " visible=" + int(global.SysButtons.visibleFlag));
		} catch(e) { }
	}
	if(global.SysButtons.auxLayout)global.SysButtons.auxLayout(mode);
};

// r055: position the bar *before* it becomes visible, so the first frame the
// player sees can never use a stale origin left over from the title screen.
global.SysButtons.relayout = function()
{
	var mode = "full", dy = 0;
	try { if(typeof global.QReader != "undefined") mode = global.QReader.frameMode; } catch(e) { mode = "full"; }
	global.SysButtons.setLayout(mode);
	try {
		if(typeof global.QReader != "undefined" && global.QReader.toolbarOffset)
			dy = global.QReader.toolbarOffset(global.System.getTickCount());
	} catch(e) { dy = 0; }
	for(var i = 0; i < global.SysButtons.layers.count; ++i)
		global.SysButtons.layers[i].setPos(global.SysButtons.LEFT + i * global.SysButtons.STEP, int(global.SysButtons.TOP + dy));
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
	try { global.kag.se[global.SysButtons.SEBUF].play(%[storage: name]); } catch(e) { }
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

// 三档速度直接取 MainWindow.tjs 的 chSpeeds = %[ fast:10, normal:30, slow:50 ]，
// 不自造数值：这样 setUserSpeed() 算出来的 chSpeed 和存档里的 userChSpeed
// 都落在引擎认识的档位上。
global.SysButtons.SPEEDS     = [10, 30, 50];
global.SysButtons.SPEEDNAMES = ["快", "普通", "慢"];
global.SysButtons.speedIdx   = 1;      // 与默认 userChSpeed = 30(普通) 对齐

global.SysButtons.cycleSpeed = function()
{
	global.SysButtons.speedIdx = (global.SysButtons.speedIdx + 1) % global.SysButtons.SPEEDS.count;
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
	if(b && global.SysButtons.inited)global.SysButtons.relayout();   // r055: 先定位再显示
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
