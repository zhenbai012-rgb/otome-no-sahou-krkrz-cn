; ============================================================
; 生产运行配置（窄范围）
;
; 真实启动链：startup.tjs -> system/Initialize.tjs -> AfterInit.tjs
;            -> scenario/first.ks -> 本文件（qlie_abmp.ks 之后）
;
; 只读取一个位于游戏根目录（System.exePath）的文本配置：
;     tsuki-runtime.cfg
;
; 语法：
;     # 注释
;     shutter_planned=false
;
; 严格规则：
;   - 只识别白名单键 shutter_planned；
;   - 值只接受精确的小写 true / false（不做大小写折叠、不执行任何表达式）；
;   - 文件缺失、未知键、非法值、读取失败一律回落到 false；
;   - 文件最大读取行数有界，超限即视为非法；
;   - 不读写存档，不改变随机表/时钟/owner，仅在启动时调用一次生产 setter。
;
; 该文件是“正常游戏”的配置入口；一次自动验收请求是另一个独立文件，
; 两者互不覆盖，普通启动不会因为测试请求而自动跑测试。
; ============================================================

[iscript]

global.TsukiRuntimeConfig = %[
	applied: false,
	source: "default",
	path: "",
	value: "false",
	warnings: []
];

global.TsukiRuntimeConfig.apply = function () {
	var cfg = global.TsukiRuntimeConfig;
	cfg.applied = false;
	cfg.source = "default";
	cfg.path = "";
	cfg.value = "false";
	cfg.warnings = [];
	// Reject/absent paths must also turn off a previously enabled runtime flag.
	if (typeof global.QABMP != "undefined" && global.QABMP.setPlannedEnabled !== void)
		global.QABMP.setPlannedEnabled(false);

	var path = "";
	try {
		path = "" + global.System.exePath + "tsuki-runtime.cfg";
	} catch (e) {
		cfg.warnings.push("exePath_unavailable");
		return false;
	}
	cfg.path = path;

	var lines = [];
	try {
		lines.load(path);
	} catch (e) {
		// 文件不存在是正常默认值，不是错误。
		cfg.source = "default_absent";
		global.Debug.message("TSR_CFG planned=0 source=default_absent path=" + path);
		return false;
	}

	if (lines.count > 64) {
		cfg.warnings.push("line_limit");
		cfg.source = "rejected_limit";
		global.Debug.message("TSR_CFG planned=0 source=rejected_limit path=" + path);
		return false;
	}

	var applied = false;
	var sawValue = false;
	var i, raw, line, eq, key, value;
	for (i = 0; i < lines.count; i++) {
		raw = "" + lines[i];
		line = raw.replace(/^[ \t\r\n]+|[ \t\r\n]+$/g, "");
		if (line == "") continue;
		if (line.charAt(0) == "#" || line.charAt(0) == ";") continue;
		eq = line.indexOf("=");
		if (eq < 0) {
			cfg.warnings.push("malformed_line_" + i);
			cfg.source = "rejected_line";
			return false;
		}
		key = line.substring(0, eq).replace(/^[ \t]+|[ \t]+$/g, "");
		value = line.substring(eq + 1).replace(/^[ \t]+|[ \t]+$/g, "");
		if (key != "shutter_planned") {
			cfg.warnings.push("unknown_key_" + i);
			cfg.source = "rejected_key";
			return false;
		}
		if (sawValue) {
			// 重复键按非法处理：显式拒绝，不做“后者覆盖前者”。
			cfg.warnings.push("duplicate_key_" + i);
			cfg.source = "rejected_duplicate";
			global.Debug.message("TSR_CFG planned=0 source=rejected_duplicate path=" + path);
			return false;
		}
		sawValue = true;
		if (value == "true") {
			applied = true;
		} else if (value == "false") {
			applied = false;
		} else {
			cfg.warnings.push("invalid_value_" + i);
			cfg.source = "rejected_value";
			global.Debug.message("TSR_CFG planned=0 source=rejected_value path=" + path);
			return false;
		}
	}

	cfg.applied = applied;
	cfg.value = applied ? "true" : "false";
	cfg.source = sawValue ? "file" : "default_empty";

	// 唯一生产入口：与主机/R012 验收相同的 setter。
	if (typeof global.QABMP != "undefined" && global.QABMP.setPlannedEnabled !== void) {
		global.QABMP.setPlannedEnabled(applied);
	} else {
		cfg.warnings.push("setter_missing");
		cfg.applied = false;
		cfg.value = "false";
		cfg.source = "rejected_no_setter";
		global.Debug.message("TSR_CFG planned=0 source=rejected_no_setter path=" + path);
		return false;
	}

	global.Debug.message("TSR_CFG planned=" + int(applied) + " source=" + cfg.source +
		" path=" + path + " warnings=" + cfg.warnings.count);
	return applied;
};

global.TsukiRuntimeConfig.apply();


// R024: per-device visible save folder (written by the launcher).
try {
	var _tsrSavePath = "" + global.System.exePath + "tsuki-save-dir.tjs";
	if (global.Storages.isExistentStorage(_tsrSavePath))
		global.Scripts.execStorage(_tsrSavePath);
	if (typeof global.TsukiSaveDir != "undefined" && global.TsukiSaveDir != "")
		global.kag.saveDataLocation = global.TsukiSaveDir;
} catch (e) {
	global.Debug.message("TSR_SAVE_DIR_FAIL " + e);
}
[endscript]

[return]
