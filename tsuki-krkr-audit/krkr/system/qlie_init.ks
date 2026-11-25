; ============================================================
; QLIE 变量层运行时
; 转换器把所有变量访问改成 Q.xxx，这个文件负责建立 Q。
;
; 注意：TJS2 的函数体内，裸标识符先按 this 解析。
; Q.init() 的 this 就是 Q，所以函数里写 Q.x 会变成 Q.Q.x -> void。
; 因此所有辅助函数都改为把表当第一个参数传入，函数体内只用参数名。
; ============================================================

[iscript]

global.QPerf=%[start:global.System.getTickCount(),marks:%[]];
global.QPerf.mark=function(name){
 var ms=global.System.getTickCount()-global.QPerf.start;
 global.QPerf.marks[name]=ms;
 global.Debug.message("QLIE_PERF "+name+"="+ms);
};
global.Q = %[
	"_list"        => "",
	"_lastCopy"    => "",
	"ResultInt"    => 0,
	"ResultStr"    => %[],
	"ResultBtnInt" => %[],
	"ResultBtnStr" => %[]
];

Q.declare = function(t, scope, typ, names) {
	var list = names.split(",");
	var i, j, nm, size, lb, rb, ch, clean, raw;
	for (i = 0; i < list.length; ++i) {
		raw = list[i];
		if (raw === "") continue;
		nm = raw;
		size = 0;
		lb = nm.indexOf("[");
		if (lb >= 0) {
			rb = nm.indexOf("]");
			size = (nm.substring(lb + 1, rb) - 0);
			nm = nm.substring(0, lb);
		}
		clean = "";
		for (j = 0; j < nm.length; ++j) {
			ch = nm.charAt(j);
			if (ch != "#") clean = clean + ch;
		}
		nm = clean;
		if (size > 0) {
			if (t[nm] === void) {
				t[nm] = new Array(size);
				for (j = 0; j < size; ++j) t[nm][j] = 0;
			}
		} else if (t[nm] === void) {
			if (typ === "str")       t[nm] = "";
			else if (typ === "list") t[nm] = [];
			else                     t[nm] = 0;
		}
		if (typ === "list") t._list = nm;
	}
};

Q.push = function(t, v) {
	if (t._list === "") return;
	if (t[t._list] === void || t[t._list].push === void) t[t._list] = [];
	t[t._list].push(v);
};

Q.copy = function(t, dest, src) {
	t._lastCopy = dest + " <- " + src;
};

if(typeof global.QPerf!="undefined")global.QPerf.mark("init_loaded");
[endscript]

[return]
