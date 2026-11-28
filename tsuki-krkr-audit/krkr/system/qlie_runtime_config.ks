; ============================================================
; Production runtime config (strict, startup only)
; File: <exePath>/tsuki-runtime.cfg
; Keys: shutter_planned=false|true, title_gpu=false|true
; Missing/invalid/unknown/duplicate => both flags false.
; ============================================================

[iscript]

global.TsukiTitleGpu = false;
global.TsukiRuntimeConfig = %[
	applied: false,
	accepted: false,
	title_gpu: false,
	shutter_planned: false,
	source: "default",
	path: "",
	warnings: []
];

global.TsukiRuntimeConfig.apply = function () {
	var cfg = global.TsukiRuntimeConfig;
	cfg.applied = false;
	cfg.accepted = false;
	cfg.title_gpu = false;
	cfg.shutter_planned = false;
	cfg.source = "default";
	cfg.path = "";
	cfg.warnings = [];
	global.TsukiTitleGpu = false;
	if (typeof global.QABMP != "undefined" && global.QABMP.setPlannedEnabled !== void)
		global.QABMP.setPlannedEnabled(false);

	var path = "";
	try { path = "" + global.System.exePath + "tsuki-runtime.cfg"; }
	catch (e) { cfg.warnings.push("exePath_unavailable"); return false; }
	cfg.path = path;

	var lines = [];
	try { lines.load(path); }
	catch (e) {
		cfg.source = "default_absent";
		global.Debug.message("TSR_CFG planned=0 title_gpu=0 source=default_absent path=" + path);
		return false;
	}
	if (lines.count > 64) {
		cfg.warnings.push("line_limit");
		cfg.source = "rejected_limit";
		global.Debug.message("TSR_CFG planned=0 title_gpu=0 source=rejected_limit path=" + path);
		return false;
	}

	var title = false, planned = false;
	var sawTitle = false, sawPlanned = false;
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
		if (key != "shutter_planned" && key != "title_gpu") {
			cfg.warnings.push("unknown_key_" + i);
			cfg.source = "rejected_key";
			return false;
		}
		if ((key == "shutter_planned" && sawPlanned) ||
			(key == "title_gpu" && sawTitle)) {
			cfg.warnings.push("duplicate_key_" + i);
			cfg.source = "rejected_duplicate";
			return false;
		}
		if (value != "true" && value != "false") {
			cfg.warnings.push("invalid_value_" + i);
			cfg.source = "rejected_value";
			return false;
		}
		var b = value == "true";
		if (key == "title_gpu") { title = b; sawTitle = true; }
		else { planned = b; sawPlanned = true; }
	}

	// Apply only after the complete file was accepted.
	// Keep the R013 acceptance contract: applied means planned enabled.
	cfg.applied = planned;
	cfg.accepted = true;
	cfg.title_gpu = title;
	cfg.shutter_planned = planned;
	cfg.source = (sawTitle || sawPlanned) ? "file" : "default_empty";
	if (typeof global.QABMP != "undefined" && global.QABMP.setPlannedEnabled !== void)
		global.QABMP.setPlannedEnabled(planned);
	global.TsukiTitleGpu = title;
	global.Debug.message("TSR_CFG planned=" + int(planned) + " title_gpu=" + int(title) +
		" source=" + cfg.source + " path=" + path + " warnings=" + cfg.warnings.count);
	return true;
};

global.TsukiRuntimeConfig.apply();

[endscript]

[return]
