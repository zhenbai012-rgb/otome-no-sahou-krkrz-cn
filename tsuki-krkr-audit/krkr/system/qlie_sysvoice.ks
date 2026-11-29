; R018 production system voice: original Misc/misc_SysVoice.s semantics on snd[15].
;
; Original program (decoded CP932):
;   SystemVoice_Play -> snd[15] init, SystemVoice_Load(event[, role]),
;                       empty result returns silently, else snd[15] load / vtn 1 /
;                       volume 255 / play.
;   SystemVoice_Stop -> snd[15] volume 0 over 250 ms.
;   SystemVoice_Load -> SystemVoiceList.txt, empty template "", #SystemVoice or
;                       the explicit role, random from randomlist avoiding the
;                       previous index, name_<role> mapping, "%s_SP0n" format,
;                       "ボイス\\<value>.ogg", existence check.
;
; This port keeps the same table order and silence rules. The original program
; relied on a case-insensitive Windows volume; the merged Android archive is
; lower-case (data7/ボイス/lun_sp03.ogg), so the generated data records the exact
; storage identities. Event voices *_sp02..*_sp07 are carried by the R018 patch
; because the delivered v34 data.xp3 only contains the four *_sp01 logo clips.
[iscript]
// R023 hardening: never let a missing/invalid data table abort startup.
// If it cannot load, system voice silently disables (the game still runs).
try{
	Scripts.execStorage("system/qlie_sysvoice_data.tjs");
}catch(e){
	global.QSysVoiceData=%[events:%[],names:%[],randomlist:[],storage_prefix:"",extension:"",stop_ms:250];
	if(typeof global.Debug!="undefined" && global.Debug.message)
		global.Debug.message("QSYSVOICE data unavailable: "+e);
}

// R026: the patch startup runs before TsukiScriptArchive exists on Android;
// mount the 24 event OGGs from the patch archive here as a safe fallback.
try {
	if (typeof global.TsukiScriptArchive != "undefined") {
		Storages.addAutoPath(global.TsukiScriptArchive + "data7/");
		Storages.addAutoPath(global.TsukiScriptArchive + "data7/ボイス/");
	} else {
		var _svBase = Storages.extractStoragePath(System.exePath + "patch.xp3") + "data7/";
		Storages.addAutoPath(_svBase);
		Storages.addAutoPath(_svBase + "ボイス/");
	}
} catch (e) {
	if (typeof global.Debug != "undefined" && global.Debug.message)
		global.Debug.message("QSYSVOICE autopath failed: " + e);
}

global.QSysVoice=%[last:%[event:"",name:"",code:"",path:"",reason:""],lastPlayed:void,traces:[]];

global.QSysVoice.trace = function (text) {
	var t = global.QSysVoice.traces;
	t.push(text);
	if (t.count > 200) t.shift();
	if (typeof global.Debug!="undefined" && global.Debug.message)
		global.Debug.message("QSYSVOICE " + text);
};

// One canonical value: the existing config store CFG.vals/sf.sourceConfig.
// global.Q.SystemVoice is the original #SystemVoice mirror; route programs write
// it, and adoptRoute() keeps the canonical value in sync instead of letting the
// two copies diverge.
global.QSysVoice.selected = function () {
	var canon = "none";
	if (typeof global.CFG != "undefined" && global.CFG.vals !== void &&
		global.CFG.vals.SystemVoice !== void)
		canon = "" + global.CFG.vals.SystemVoice;
	var route = "";
	if (typeof global.Q != "undefined" && global.Q.SystemVoice !== void)
		route = "" + global.Q.SystemVoice;
	if (route == "" && typeof global.sf != "undefined" && global.sf.routeValues !== void &&
		global.sf.routeValues.SystemVoice !== void)
		route = "" + global.sf.routeValues.SystemVoice;
	// A cleared route writes #SystemVoice; prefer it when the config was never
	// explicitly changed (default "none").
	if ((canon == "" || canon == "none") && route != "" && route != "none")
		return route;
	return canon == "" ? "none" : canon;
};

global.QSysVoice.unlocked = function (code) {
	// Original config/main.s uses \vexs (variable existence), not its value:
	// a declared 0 is unlocked.
	if (typeof global.Q != "undefined" && global.Q["SystemVoiceEnable_" + code] !== void) return true;
	if (typeof global.sf != "undefined" && global.sf.routeValues !== void &&
		global.sf.routeValues["SystemVoiceEnable_" + code] !== void) return true;
	return false;
};

global.QSysVoice.allUnlocked = function () {
	var codes = ["LUN", "MIN", "UFJ", "MIZ"];
	for (var i = 0; i < codes.count; i++)
		if (!global.QSysVoice.unlocked(codes[i])) return false;
	return true;
};

global.QSysVoice.persist = function () {
	if (typeof global.CFG == "undefined" || global.CFG.vals === void) return false;
	if (typeof global.CFG.persist != "undefined") global.CFG.persist();
	return true;
};

global.QSysVoice.setSelected = function (value) {
	if (typeof global.CFG == "undefined" || global.CFG.vals === void) return false;
	value = "" + value;
	global.CFG.vals.SystemVoice = value;
	if (typeof global.Q != "undefined") global.Q.SystemVoice = value;
	// Keep the original route #SystemVoice store identical; it is the same value,
	// not a second independent setting.
	if (typeof global.sf != "undefined" && global.sf.routeValues !== void) global.sf.routeValues.SystemVoice = value;
	global.QSysVoice.persist();
	global.QSysVoice.trace("select name=" + value);
	return true;
};

// Called from the real route program after \cal,#SystemVoice="..." so the
// original route-driven setting becomes the same canonical value.
global.QSysVoice.adoptRoute = function (value) {
	if (typeof global.CFG == "undefined" || global.CFG.vals === void) return;
	value = "" + value;
	if (typeof global.Q != "undefined") global.Q.SystemVoice = value;
	if (global.QSysVoice.selected() != value) {
		global.CFG.vals.SystemVoice = value;
		global.QSysVoice.persist();
		global.QSysVoice.trace("route name=" + value);
	}
};

global.QSysVoice.resolve = function (event, override) {
	var d = global.QSysVoiceData;
	var r = %[event: event, name: "", code: "", path: "", reason: ""];
	var template = d.events[event];
	if (template === void || template == "") {
		r.reason = "empty_event";
		return r;
	}

	var name = (override === void || override == "") ? global.QSysVoice.selected() : override;
	r.name = name;
	if (name == "random") {
		var list = d.randomlist, count = list.count;
		var previous = (typeof global.sf == "undefined" || global.sf.SystemVoiceRandomNo === void)
			? 0 : int(global.sf.SystemVoiceRandomNo);
		var pick = 0;
		// Original loop repeats until the index differs from the previous one.
		// Bound retries for a broken/fixed RNG; preserve the original
		// non-repetition rule even if all retries return the previous index.
		for (var guard = 0; guard < 64; guard++) {
			pick = int(global.Math.random() * 0xFFFF) % count;
			if (pick != previous || count <= 1) break;
		}
		if (count > 1 && pick == previous) pick = (previous + 1) % count;
		name = list[pick];
		if (typeof global.sf != "undefined") global.sf.SystemVoiceRandomNo = pick;
		if (typeof global.kag != "undefined" && typeof global.kag.saveSystemVariables != "undefined") global.kag.saveSystemVariables();
		global.QSysVoice.trace("random pick=" + pick + " name=" + name);
	}
	r.name = name;

	var code = d.names[name];
	if (code === void || code == "") {
		r.reason = "none";
		return r;
	}
	r.code = code;
	var base = template.replace(/%s/, "" + code);
	r.path = d.storage_prefix + base.toLowerCase() + d.extension;
	try {
		if (!global.Storages.isExistentStorage(r.path)) {
			r.reason = "missing";
			return r;
		}
	} catch (e) {
		r.reason = "storage_error";
		r.error = "" + e;
		return r;
	}
	r.reason = "ok";
	return r;
};

// Original \scp,snd[15] \i starts by resetting the channel, before the table can
// return an empty event. Stop first so an empty save/title event is silent.
global.QSysVoice.play = function (event, override) {
	var buffer = (typeof global.kag != "undefined" && global.kag.se) ? global.kag.se[15] : void;
	if (buffer === void) return %[event: event, name: "", code: "", path: "", reason: "no_audio"];
	try { buffer.stop(); } catch (e) {}
	var r = global.QSysVoice.resolve(event, override);
	global.QSysVoice.last = r;
	if (r.reason != "ok") {
		global.QSysVoice.trace("silent event=" + event + " name=" + r.name +
			" reason=" + r.reason);
		return r;
	}
	try {
		// Original \v,255 is the full local volume. gvolume remains the existing
		// VoiceVolume x MasterVolume x mute value installed by CFG.apply; 255 is
		// not a percentage API value. Explicit 100 also resets SESoundBuffer's
		// currentVolume after a previous fade-to-zero.
		buffer.setOptions(%[volume: 100]);
		buffer.play(%[storage: r.path, loop: false]);
		global.QSysVoice.lastPlayed = %[
			event: event, name: r.name, code: r.code, path: r.path,
			started: global.System.getTickCount()
		];
		global.QSysVoice.trace("play event=" + event + " name=" + r.name +
			" path=" + r.path + " status=" + buffer.status);
	} catch (e) {
		r.reason = "play_error";
		r.error = "" + e;
		global.QSysVoice.trace("play_error event=" + event + " " + e);
	}
	return r;
};

// Generic SystemVoice_Stop. Config close keeps its original 200 ms path in
// CFG.close; this helper is the 250 ms original Stop.
global.QSysVoice.stop = function (ms) {
	if (ms === void) ms = +global.QSysVoiceData.stop_ms;
	var buffer = (typeof global.kag != "undefined" && global.kag.se) ? global.kag.se[15] : void;
	if (buffer === void) return;
	try {
		if (ms <= 0) buffer.stop();
		else if (buffer.status == "play" || buffer.paused)
			buffer.fade(%[time: ms, volume: 0]);
		else
			buffer.stop();
	} catch (e) {
		global.QSysVoice.trace("stop_error " + e);
	}
	global.QSysVoice.trace("stop ms=" + ms);
};

// Test/diagnostic view of the table; not used by production entry points.
global.QSysVoice.events = ["maker", "maker2", "softtitle", "start", "load", "save",
	"config", "quit", "title", "album", "music", "memory_h", "memory_ed", "try",
	"continue"];
global.QSysVoice.matrix = function () {
	var out = [], d = global.QSysVoiceData;
	for (var i = 0; i < global.QSysVoice.events.count; i++) {
		var name = global.QSysVoice.events[i];
		var r = global.QSysVoice.resolve(name, "LUN");
		out.push(%[event: name, template: d.events[name], reason: r.reason, path: r.path]);
	}
	return out;
};
[endscript]
[return]
