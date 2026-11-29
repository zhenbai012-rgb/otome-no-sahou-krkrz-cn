; ============================================================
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
global.SourceSaveVisual=%["save" => %["slots" => [[210, 70], [210, 190], [210, 310], [210, 430], [210, 550], [650, 70], [650, 190], [650, 310], [650, 430], [650, 550]], "pages" => [[510, 40], [555, 40], [600, 40], [645, 40], [690, 40], [735, 40], [780, 40], [825, 40], [870, 40], [915, 40]], "previous" => [465, 40], "next" => [960, 40], "caption" => [0, 20]], "load" => %["slots" => [[210, 70], [210, 190], [210, 310], [210, 430], [210, 550], [650, 70], [650, 190], [650, 310], [650, 430], [650, 550]], "pages" => [[510, 40], [555, 40], [600, 40], [645, 40], [690, 40], [735, 40], [780, 40], [825, 40], [870, 40], [915, 40]], "previous" => [465, 40], "next" => [1050, 40], "caption" => [0, 20]], "page_anchor" => [50, 50], "page_offset" => [0, 0], "thumbnail_offset" => [15, 15], "text_offset" => [190, 12], "caption_offsets" => %["save" => [200, 0], "load" => [200, 0], "delete" => [15, 0], "copysrc" => [0, 0], "copydest" => [45, 0]], "text" => %["size" => 16, "pitch" => [0, 7], "indent" => 60, "narrow_width" => 11, "color" => 16777215, "style" => 1, "antialias" => 2, "style_color" => 16777215]];
global.SourceSave=%["prompts" => %["overwrite" => "覆盖数据吗？", "delete" => "删除数据吗？", "load" => "要读取进度吗？", "copy_overwrite" => "覆盖数据吗？", "copied" => "数据已复制。"], "copy_notice_ms" => 1000, "captions" => ["save", "load", "delete", "copysrc", "copydest"], "page_keys" => %["save" => "SavePageIndex", "load" => "LoadPageIndex"]];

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
