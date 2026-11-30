//---------------------------------------------------------------------------
/*
	TVP2 ( T Visual Presenter 2 )  A script authoring tool
	Copyright (C) 2000 W.Dee <dee@kikyou.info> and contributors

	See details of license at "license.txt"
*/
//---------------------------------------------------------------------------
// "System" class interface
//---------------------------------------------------------------------------
#include "tjsCommHead.h"

#include "tjsMessage.h"
#include "SystemIntf.h"
#include "SysInitIntf.h"
#include "SysInitImpl.h"
#include "MsgIntf.h"
#include "GraphicsLoaderIntf.h"
#include "EventIntf.h"
#include "LayerIntf.h"
#include "LayerBitmapIntf.h"
#include "Random.h"
#include "LicenseIntf.h"
#include "tjsArray.h"
#include "tjsDictionary.h"
#include "ThreadIntf.h"   // TVPGetTexUploadStats / TVPResetTexUploadStats
#ifdef TVP_USE_OPENGL
#include "GLTexture.h"    // texUploadUsePBO (転送経路の強制指定)
#endif
#include "ScriptMgnIntf.h"
#include "DebugIntf.h"
#ifdef KRKRZ_USE_REPL
#include "ScreenCapture.h"     // TVPRequestScreenCapture / TVPGetLastScreenCapture
#endif
#include "HotKeyIntf.h"        // TVPRegisterHotKey / TVPUnregisterHotKey
#include "CharacterSet.h"      // TVPUtf16ToUtf8 / TVPUtf8ToUtf16
#include "MsgLanguage.h"       // TVPGetEffectiveMessageLanguageTag (System.uiLanguage)
#include <cstdlib>             // getenv / setenv (System.readEnvValue)
#include <string>

#ifdef TVP_USE_OPENGL
extern int TVPGetOpenGLESVersion();
#else
int TVPGetOpenGLESVersion()
{
	return 0;
}
void* TVPGLGetProcAddress(const char * procname) 
{
	return nullptr;
}
#endif

#ifndef KRKRZ_VARIANT
#define KRKRZ_VARIANT WIN
#endif

#define STR(x) #x
#define XSTR(x) STR(x)

//---------------------------------------------------------------------------
// TVPGetBuildVariantName
//---------------------------------------------------------------------------
ttstr TVPGetBuildVariantName()
{
	#ifdef KRKRZ_VARIANT_OPTION
	static ttstr variant = ttstr(XSTR(KRKRZ_VARIANT) XSTR(KRKRZ_VARIANT_OPTION));
	#else
	static ttstr variant = ttstr(XSTR(KRKRZ_VARIANT));
	#endif
	return variant;
}

//---------------------------------------------------------------------------
// TVPFireOnApplicationActivateEvent
//---------------------------------------------------------------------------
void TVPFireOnApplicationActivateEvent(bool activate_or_deactivate)
{
	// get the script engine
	tTJS *engine = TVPGetScriptEngine();
	if(!engine)
		return; // the script engine had been shutdown

	// get System.onActivate or System.onDeactivate
	// and call it.
	iTJSDispatch2 * global = TVPGetScriptEngine()->GetGlobalNoAddRef();
	if(!global) return;

	tTJSVariant val;
	tTJSVariant val2;
	tTJSVariantClosure clo;
	tTJSVariantClosure func;

	try
	{
		tjs_error er;
		er = global->PropGet(TJS_MEMBERMUSTEXIST, TJS_W("System"), NULL, &val, global);
		if(TJS_FAILED(er)) return;

		if(val.Type() != tvtObject) return;

		clo = val.AsObjectClosureNoAddRef();

		if(clo.Object == NULL) return;

		clo.PropGet(TJS_MEMBERMUSTEXIST,
				activate_or_deactivate?
					TJS_W("onActivate"):
					TJS_W("onDeactivate"),
			NULL, &val2, NULL);

		if(val2.Type() != tvtObject) return;

		func = val2.AsObjectClosureNoAddRef();
	}
	catch(const eTJS &e)
	{
		// the system should not throw exceptions during retrieving the function
		TVPAddLog( TVPFormatMessage( TVPErrorInRetrievingSystemOnActivateOnDeactivate, e.GetMessage() ) );
		return;
	}

	if(func.Object != NULL) func.FuncCall(0, NULL, NULL, NULL, 0, NULL, NULL);
}
//---------------------------------------------------------------------------
void TVPFireOnApplicationTerminating()
{
	// get the script engine
	tTJS *engine = TVPGetScriptEngine();
	if(!engine)
		return; // the script engine had been shutdown

	// get System.onActivate or System.onDeactivate
	// and call it.
	iTJSDispatch2 * global = TVPGetScriptEngine()->GetGlobalNoAddRef();
	if(!global) return;

	tTJSVariant val;
	tTJSVariant val2;
	tTJSVariantClosure clo;
	tTJSVariantClosure func;

	try
	{
		tjs_error er;
		er = global->PropGet(TJS_MEMBERMUSTEXIST, TJS_W("System"), NULL, &val, global);
		if(TJS_FAILED(er)) return;

		if(val.Type() != tvtObject) return;

		clo = val.AsObjectClosureNoAddRef();

		if(clo.Object == NULL) return;

		clo.PropGet(TJS_MEMBERMUSTEXIST, TJS_W("onTerminating"), NULL, &val2, NULL);

		if(val2.Type() != tvtObject) return;

		func = val2.AsObjectClosureNoAddRef();
	}
	catch(const eTJS &e)
	{
		// the system should not throw exceptions during retrieving the function
		TVPAddLog( TVPFormatMessage( TVPErrorInRetrievingSystemOnActivateOnDeactivate, e.GetMessage() ) );
		return;
	}

	if(func.Object != NULL) func.FuncCall(0, NULL, NULL, NULL, 0, NULL, NULL);
}


//---------------------------------------------------------------------------
// TVPFireOnApplicationActivateEvent
//---------------------------------------------------------------------------
void TVPFireOnJoypadChange(int no, const tjs_char *name)
{
	// get the script engine
	tTJS *engine = TVPGetScriptEngine();
	if(!engine)
		return; // the script engine had been shutdown

	// get System.onActivate or System.onDeactivate
	// and call it.
	iTJSDispatch2 * global = TVPGetScriptEngine()->GetGlobalNoAddRef();
	if(!global) return;

	tTJSVariant val;
	tTJSVariant val2;
	tTJSVariantClosure clo;
	tTJSVariantClosure func;

	try
	{
		tjs_error er;
		er = global->PropGet(TJS_MEMBERMUSTEXIST, TJS_W("System"), NULL, &val, global);
		if(TJS_FAILED(er)) return;

		if(val.Type() != tvtObject) return;

		clo = val.AsObjectClosureNoAddRef();

		if(clo.Object == NULL) return;

		clo.PropGet(TJS_MEMBERMUSTEXIST, TJS_W("onJoypadChange"), NULL, &val2, NULL);

		if(val2.Type() != tvtObject) return;

		func = val2.AsObjectClosureNoAddRef();
	}

	catch(const eTJS &e)
	{
		// the system should not throw exceptions during retrieving the function
		// XXX メッセージ割当必要
		TVPAddLog( TVPFormatMessage( TJS_W("TVPErrorInRetrievingSystemOnActivateOnDeactivate"), e.GetMessage() ) );
		return;
	}

	if(func.Object != NULL) {
		tjs_int paramCount = 2;
		tTJSVariant* paramList[2];
		tTJSVariant param1 = (tjs_int)no;
		tTJSVariant param2 = name;
		paramList[0] = &param1;
		paramList[1] = &param2;
		func.FuncCall(0, NULL, NULL, NULL, paramCount, paramList, NULL);
	}
}
//---------------------------------------------------------------------------





//---------------------------------------------------------------------------
// 環境変数と URL エンコード (旧 systemEx プラグイン由来)
//
//   どちらも Win32 に依存する理由が無いので本体へ移した。
//   環境変数は CRT 経由で読み書きする (Windows では _wgetenv / _wputenv_s が
//   Win32 側の環境ブロックにも反映されるので、GetEnvironmentVariableW で
//   読んでも一致する)。
//---------------------------------------------------------------------------
namespace {

// 環境変数を読む。 未設定なら false。
static bool TVPGetEnvValue(const ttstr &name, ttstr &out)
{
	if(name.IsEmpty()) return false;
#ifdef _WIN32
	const wchar_t *v = ::_wgetenv(reinterpret_cast<const wchar_t *>(name.c_str()));
	if(!v) return false;
	out = ttstr(reinterpret_cast<const tjs_char *>(v));
	return true;
#elif defined(__ORBIS__) || defined(__PROSPERO__)
	// PlayStation には環境変数の概念が無い (SDK が getenv / setenv を宣言しない)
	return false;
#else
	std::string n;
	tjs_string ns(name.c_str());
	TVPUtf16ToUtf8(n, ns);
	const char *v = ::getenv(n.c_str());
	if(!v) return false;
	tjs_string ws;
	TVPUtf8ToUtf16(ws, std::string(v));
	out = ttstr(ws.c_str());
	return true;
#endif
}

// 環境変数を書く。 空文字列を渡すと消す。
static bool TVPSetEnvValue(const ttstr &name, const ttstr &value)
{
	if(name.IsEmpty()) return false;
#ifdef _WIN32
	return ::_wputenv_s(reinterpret_cast<const wchar_t *>(name.c_str()),
	                    reinterpret_cast<const wchar_t *>(value.c_str())) == 0;
#elif defined(__ORBIS__) || defined(__PROSPERO__)
	return false;
#else
	std::string n, v;
	tjs_string ns(name.c_str()), vs(value.c_str());
	TVPUtf16ToUtf8(n, ns);
	TVPUtf16ToUtf8(v, vs);
	if(v.empty()) return ::unsetenv(n.c_str()) == 0;
	return ::setenv(n.c_str(), v.c_str(), 1) == 0;
#endif
}

// "%NAME%" を展開する。 対応する変数が無ければ %NAME% のまま残す
// (ExpandEnvironmentStrings と同じ挙動)。 "%%" は "%" 1 個。
static ttstr TVPExpandEnvString(const ttstr &src)
{
	const tjs_char *p = src.c_str();
	tjs_string out;
	while(*p)
	{
		if(*p != TJS_W('%')) { out += *p++; continue; }
		const tjs_char *close = TJS_strchr(p + 1, TJS_W('%'));
		if(!close) { out += *p++; continue; }          // 閉じが無ければそのまま
		if(close == p + 1) { out += TJS_W('%'); p += 2; continue; }  // "%%"
		ttstr name(p + 1, (int)(close - p - 1));
		ttstr value;
		if(TVPGetEnvValue(name, value)) out += value.c_str();
		else { out += TJS_W('%'); out += name.c_str(); out += TJS_W('%'); }
		p = close + 1;
	}
	return ttstr(out.c_str());
}

// URL エンコードの非変換文字 (RFC 3986 の unreserved)
static inline bool TVPIsUrlUnreserved(char c)
{
	return (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') ||
	       (c >= '0' && c <= '9') ||
	       c == '-' || c == '_' || c == '.' || c == '~';
}


// 16 進 1 桁 -> 値。 16 進でなければ -1
static inline tjs_int TVPHexDigit(tjs_char c)
{
	if(c >= TJS_W('0') && c <= TJS_W('9')) return (tjs_int)(c - TJS_W('0'));
	if(c >= TJS_W('a') && c <= TJS_W('f')) return (tjs_int)(c - TJS_W('a')) + 10;
	if(c >= TJS_W('A') && c <= TJS_W('F')) return (tjs_int)(c - TJS_W('A')) + 10;
	return -1;
}

} // anonymous namespace

//---------------------------------------------------------------------------
// tTJSNC_System
//---------------------------------------------------------------------------
tjs_uint32 tTJSNC_System::ClassID = -1;
tTJSNC_System::tTJSNC_System() : inherited(TJS_W("System"))
{
	// registration of native members

	TJS_BEGIN_NATIVE_MEMBERS(System)
	TJS_DECL_EMPTY_FINALIZE_METHOD
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_CONSTRUCTOR_DECL_NO_INSTANCE(/*TJS class name*/System)
{
	return TJS_S_OK;
}
TJS_END_NATIVE_CONSTRUCTOR_DECL(/*TJS class name*/System)
//----------------------------------------------------------------------

//-- methods

//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/terminate)
{
	int code = numparams > 0 ? static_cast<int>(*param[0]) : 0;
	TVPTerminateAsync(code);

	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/terminate)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/exit)
{
	// this method does not return

	int code = numparams > 0 ? static_cast<int>(*param[0]) : 0;
	TVPTerminateSync(code);

	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/exit)
//---------------------------------------------------------------------------
// 長い処理の途中でウィンドウのメッセージだけを回す (無反応に見えないように)。
//   windowEx プラグインが提供していたものを本体へ移した。ツール類 (xp3pack など) が使う。
//   ⚠ 回している間 TVPEventDisabled が立つので、TJS のイベントは動かない
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/breathe)
{
	TVPBreathe();
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/breathe)
//---------------------------------------------------------------------------
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/addContinuousHandler)
{
	// add function to continus handler list

	if(numparams < 1) return TJS_E_BADPARAMCOUNT;

	tTJSVariantClosure clo = param[0]->AsObjectClosureNoAddRef();

	TVPAddContinuousHandler(clo);

	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/addContinuousHandler)
//---------------------------------------------------------------------------
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/registerHotKey)
{
	// registerHotKey(key, mods, callback) : 最上位ホットキーの登録。
	// key は VK_*、 mods は ssShift/ssAlt/ssCtrl の組み合わせ。 一致した
	// キーはイベントポンプの入口で消費され、 フォーカス中のレイヤ /
	// テキスト入力 / Elements モーダルには渡らず、 押下時に
	// callback(key, shift) が呼ばれる。 callback が false を返すと消費せず
	// 通常の dispatch へ流す。 同一 (key, mods) への再登録は差し替え。
	if(numparams < 3) return TJS_E_BADPARAMCOUNT;

	tjs_uint key = (tjs_uint)(tjs_int)*param[0];
	tjs_uint32 mods = (tjs_uint32)(tjs_int)*param[1];
	tTJSVariantClosure clo = param[2]->AsObjectClosureNoAddRef();

	TVPRegisterHotKey(key, mods, clo);

	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/registerHotKey)
//---------------------------------------------------------------------------
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/unregisterHotKey)
{
	// unregisterHotKey(key, mods) : 登録解除。 戻り値 = 解除できたか。
	if(numparams < 2) return TJS_E_BADPARAMCOUNT;

	tjs_uint key = (tjs_uint)(tjs_int)*param[0];
	tjs_uint32 mods = (tjs_uint32)(tjs_int)*param[1];

	bool removed = TVPUnregisterHotKey(key, mods);
	if(result) *result = removed;

	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/unregisterHotKey)
//---------------------------------------------------------------------------
#ifdef KRKRZ_USE_REPL
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/captureScreen)
{
	// captureScreen(path [, x, y, w, h]) : 次フレームの present 直前に overlay 込みの
	// 実画面を読み戻して PNG 保存する要求を立てる。実際の保存は DrawDevice::Show()。
	// SDL の Agent.captureScreen と同等だが、Agent 非対応の WINVER でも使えるよう
	// REPL 有効時は System 側に用意する (テスト/検証用)。
	if(numparams < 1) return TJS_E_BADPARAMCOUNT;
	ttstr path = *param[0];
	tjs_int x = (numparams > 1) ? (tjs_int)*param[1] : 0;
	tjs_int y = (numparams > 2) ? (tjs_int)*param[2] : 0;
	tjs_int w = (numparams > 3) ? (tjs_int)*param[3] : 0;
	tjs_int h = (numparams > 4) ? (tjs_int)*param[4] : 0;
	TVPRequestScreenCapture(path, x, y, w, h);
	if(result) *result = path;
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/captureScreen)
//---------------------------------------------------------------------------
#endif // KRKRZ_USE_REPL
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/getLicenseList)
{
	// getLicenseList() : 本体内蔵 + プラグイン登録 + storage (licenses/*.txt) の
	// 全ライセンス一覧を %[name, group, source] の配列で返す。
	// ライセンス表示 UI (フォント選択画面等) を TJS 側で自由に組むための口。
	if(result)
	{
		std::vector<tTVPLicenseInfo> list;
		TVPGetLicenseList(list);
		iTJSDispatch2 *dsp = TJSCreateArrayObject();
		tTJSVariant tmp(dsp, dsp);
		*result = tmp;
		dsp->Release();
		for(tjs_uint i = 0; i < list.size(); i++)
		{
			iTJSDispatch2 *dic = TJSCreateDictionaryObject();
			tTJSVariant tv;
			tv = list[i].Name;   dic->PropSet(TJS_MEMBERENSURE, TJS_W("name"),   nullptr, &tv, dic);
			tv = list[i].Group;  dic->PropSet(TJS_MEMBERENSURE, TJS_W("group"),  nullptr, &tv, dic);
			tv = list[i].Source; dic->PropSet(TJS_MEMBERENSURE, TJS_W("source"), nullptr, &tv, dic);
			tmp = tTJSVariant(dic, dic);
			dic->Release();
			dsp->PropSetByNum(TJS_MEMBERENSURE, i, &tmp, dsp);
		}
	}
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/getLicenseList)
//---------------------------------------------------------------------------
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/getLicenseText)
{
	// getLicenseText(name) : 名前でライセンス文 (UTF-8 収録を文字列化) を返す。
	// 見つからなければ void
	if(numparams < 1) return TJS_E_BADPARAMCOUNT;
	ttstr name = *param[0];
	ttstr text;
	if(TVPGetLicenseText(name, text))
	{
		if(result) *result = text;
	}
	else
	{
		if(result) result->Clear();
	}
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/getLicenseText)
//---------------------------------------------------------------------------
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/removeContinuousHandler)
{
	// remove function from continuous handler list

	if(numparams < 1) return TJS_E_BADPARAMCOUNT;

	tTJSVariantClosure clo = param[0]->AsObjectClosureNoAddRef();

	TVPRemoveContinuousHandler(clo);

	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/removeContinuousHandler)
//---------------------------------------------------------------------------
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/toActualColor)
{
	// convert color codes to 0xRRGGBB format.

	if(numparams < 1) return TJS_E_BADPARAMCOUNT;

	if(result)
	{
		tjs_uint32 color = (tjs_int)(*param[0]);
		color = TVPToActualColor(color);
		*result = (tjs_int)color;
	}

	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/toActualColor)
//---------------------------------------------------------------------------
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/clearGraphicCache)
{
	// clear graphic cache
	TVPClearGraphicCache();

	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/clearGraphicCache)
//---------------------------------------------------------------------------
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/touchImages)
{
	// try to cache graphics

	if(numparams < 1) return TJS_E_BADPARAMCOUNT;

	std::vector<ttstr> storages;
	tTJSVariantClosure array = param[0]->AsObjectClosureNoAddRef();

	tjs_int count = 0;
	while(true)
	{
		tTJSVariant val;
		if(TJS_FAILED(array.Object->PropGetByNum(0, count, &val, array.ObjThis)))
			break;
		if(val.Type() == tvtVoid) break;
		storages.push_back(ttstr(val));
		count++;
	}

	tjs_int64 limit = 0;
	tjs_uint64 timeout = 0;

	if(numparams >= 2 && param[1]->Type() != tvtVoid) limit = (tjs_int64)*param[1];
	if(numparams >= 3 && param[2]->Type() != tvtVoid) timeout = (tjs_int64)*param[2];

	TVPTouchImages(storages, limit, timeout);

	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/touchImages)
//---------------------------------------------------------------------------
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/createUUID)
{
	// create UUID
	// return UUID string in form of "43abda37-c597-4646-a279-c27a1373af90"

	tjs_uint8 uuid[16];

	TVPGetRandomBits128(uuid);

	uuid[8] &= 0x3f;
	uuid[8] |= 0x80; // override clock_seq

	uuid[6] &= 0x0f;
	uuid[6] |= 0x40; // override version

	tjs_char buf[40];
	TJS_snprintf(buf, sizeof(buf)/sizeof(tjs_char),
TJS_W("%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x"),
		uuid[ 0], uuid[ 1], uuid[ 2], uuid[ 3],
		uuid[ 4], uuid[ 5], uuid[ 6], uuid[ 7],
		uuid[ 8], uuid[ 9], uuid[10], uuid[11],
		uuid[12], uuid[13], uuid[14], uuid[15]);

	if(result) *result = tTJSVariant(buf);

	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/createUUID)
//---------------------------------------------------------------------------
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/assignMessage)
{
	// assign system message

	if(numparams < 2) return TJS_E_BADPARAMCOUNT;

	ttstr id(*param[0]);
	ttstr msg(*param[1]);
	bool createnew = numparams > 2 && param[2]->operator bool();

	bool res = TJSAssignMessage(id.c_str(), msg.c_str(), createnew);

	if(result) *result = tTJSVariant((tjs_int)res);

	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/assignMessage)
//---------------------------------------------------------------------------
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/doCompact)
{
	// compact memory usage

	tjs_int level = TVP_COMPACT_LEVEL_MAX;

	if(numparams >= 1 && param[0]->Type() != tvtVoid)
		level = (tjs_int)*param[0];

	TVPDeliverCompactEvent(level);

	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/doCompact)
//----------------------------------------------------------------------

//--properties

//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(versionString)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) *result = TVPGetVersionString();
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(versionString)
//----------------------------------------------------------------------
// REPL (-repl / -replfile / -replweb) で駆動されているか (読み取り専用)。
//   TVPReplActive をそのまま返す。 REPL 無効ビルドでは常に偽。
TJS_BEGIN_NATIVE_PROP_DECL(replActive)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) *result = (tjs_int)(TVPReplActive ? 1 : 0);
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(replActive)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(versionInformation)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) *result = TVPGetVersionInformation();
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(versionInformation)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(eventDisabled)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) *result = TVPGetSystemEventDisabledState();
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_BEGIN_NATIVE_PROP_SETTER
	{
		TVPSetSystemEventDisabledState(param->operator bool());
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(eventDisabled)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(graphicCacheLimit)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) *result = (tjs_int)TVPGetGraphicCacheLimit();
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_BEGIN_NATIVE_PROP_SETTER
	{
		TVPSetGraphicCacheLimit((tjs_int)*param);
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(graphicCacheLimit)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(platformName)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) *result = TVPGetPlatformName();
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(platformName)
//----------------------------------------------------------------------
// 正規化したプラットフォームタグ ("windows"/"switch"/"switch2"/"ps5"/...)。
// platformName が SDL の生文字列 ("Nintendo Switch" 等。空白入り・表記ゆれあり)
// なのに対し、こちらは小文字・空白無しなので比較やファイル名に使える。
// リソース内の config_<tag>.cf もこのタグで選択される。
TJS_BEGIN_NATIVE_PROP_DECL(platformTag)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) *result = TVPGetPlatformTag();
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(platformTag)
//----------------------------------------------------------------------
// 本体 (OS / ハード) の表示言語。 BCP-47 の言語タグ ("ja" / "en-US" /
// "zh-Hant" / "zh-Hans" ...)。 取得できない環境では空文字。
//
// ゲーム側の既定言語をハードの設定に合わせるための口。 言語そのものの
// 選択・保存はゲーム側の責務で、 ここでは「本体が何語設定か」だけを返す。
// 地域まで要らなければ '-' より前を見ればよい。
//
// ★ 旧 getLangName プラグイン (System.getCurrentUILangName) の置き換え。
//    プラグイン版は Win が英語の言語名 ("Japanese")、 NX がコード
//    ("ja"/"cn"/"tw") と戻り値が不揃いで、 PS5 は実装が無く "ja" 固定
//    だった。 こちらは全機種 BCP-47 で統一している。
TJS_BEGIN_NATIVE_PROP_DECL(systemLanguage)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) *result = TVPGetSystemLanguage();
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(systemLanguage)
//----------------------------------------------------------------------
// 実効表示言語。 systemLanguage は OS の設定そのものだが、 こちらは
// エンジン自身のメッセージ資材の選択と同じ規則 (-language= → OS 言語) で
// 決まった値を返す。 ゲーム / デモ側の多言語化で判定を二重に持たないための口。
TJS_BEGIN_NATIVE_PROP_DECL(uiLanguage)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) *result = ttstr(TVPGetEffectiveMessageLanguageTag().c_str());
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(uiLanguage)
//----------------------------------------------------------------------
// uiLanguage を丸めた言語コードの候補 (優先順の配列)。 メッセージ資材の
// suffix ("-en" / "-chs" / "-cht" / "" = 日本語) から先頭の '-' を除き、
// 基底 ("") を "ja" として返す。 末尾は常に "ja"。 例: ["cht","chs","en","ja"]
TJS_BEGIN_NATIVE_PROP_DECL(uiLanguageCandidates)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) {
			iTJSDispatch2 *dsp = TJSCreateArrayObject();
			tTJSVariant tmp(dsp, dsp);
			*result = tmp;
			dsp->Release();
			tjs_int n = 0;
			for (const std::string &sfx : TVPGetMessageResourceSuffixes()) {
				std::string code = sfx.empty() ? std::string("ja")
				                 : (sfx[0] == '-' ? sfx.substr(1) : sfx);
				tTJSVariant v = ttstr(code.c_str());
				dsp->PropSetByNum(TJS_MEMBERENSURE, n++, &v, dsp);
			}
		}
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(uiLanguageCandidates)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(osName)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) *result = TVPGetOSName();
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(osName)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(buildVariantName)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) *result = TVPGetBuildVariantName();
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(buildVariantName)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(exitOnWindowClose)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) *result = TVPTerminateOnWindowClose;
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_BEGIN_NATIVE_PROP_SETTER
	{
		TVPTerminateOnWindowClose = 0!=(tjs_int)*param;
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(exitOnWindowClose)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(drawThreadNum)
{
        TJS_BEGIN_NATIVE_PROP_GETTER
          {
            if (result) *result = TVPDrawThreadNum;
            return TJS_S_OK;
          }
        TJS_END_NATIVE_PROP_GETTER
        TJS_BEGIN_NATIVE_PROP_SETTER
          {
            TVPDrawThreadNum = (tjs_int)*param;
            return TJS_S_OK;
          }
	TJS_END_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(drawThreadNum)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(processorNum)
{
        TJS_BEGIN_NATIVE_PROP_GETTER
          {
            if (result) *result = TVPGetProcessorNum();
            return TJS_S_OK;
          }
        TJS_END_NATIVE_PROP_GETTER
	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(processorNum)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(exeBits)
{
        TJS_BEGIN_NATIVE_PROP_GETTER
          {
            // 実行ファイル自体のビット数なのでポインタ幅で判定する (TJS_64BIT_OS は
            // MSVC では x64 でしか立たず、arm64 版では 64 にならない)
            if (result) *result = (tjs_int)(sizeof(void*) * 8);
            return TJS_S_OK;
          }
        TJS_END_NATIVE_PROP_GETTER
	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(exeBits)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(osBits)
{
        TJS_BEGIN_NATIVE_PROP_GETTER
          {
          	if (result) *result = TVPGetOSBits();
            return TJS_S_OK;
          }
        TJS_END_NATIVE_PROP_GETTER
	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(osBits)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(exitOnNoWindowStartup)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) *result = TVPTerminateOnNoWindowStartup;
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER
	TJS_BEGIN_NATIVE_PROP_SETTER
	{
		TVPTerminateOnNoWindowStartup = 0!=(tjs_int)*param;
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(exitOnNoWindowStartup)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(isWindows) {
	TJS_BEGIN_NATIVE_PROP_GETTER {
#ifdef __WINVER__
		if (result) *result = (tjs_int)1;
#else
		if (result) *result = (tjs_int)0;
#endif
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER
	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(isWindows)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(isGeneric) {
	TJS_BEGIN_NATIVE_PROP_GETTER {
#ifdef __GENERIC__
		if (result) *result = (tjs_int)1;
#else
		if (result) *result = (tjs_int)0;
#endif
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER
	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(isGeneric)
//----------------------------------------------------------------------
#ifdef TVP_USE_OPENGL
TJS_BEGIN_NATIVE_PROP_DECL(openGLESVersion) {
	TJS_BEGIN_NATIVE_PROP_GETTER {
		if (result) *result = (tjs_int)TVPGetOpenGLESVersion();
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER
	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(openGLESVersion)
#endif
//----------------------------------------------------------------------
// renderStats プロパティ (static・読取専用):
//   画面バッファ → GPU テクスチャの転送コスト。 常時計測 (ビルドオプション不要)
//   なので、 実機で 「転送が詰まっていないか」 をそのまま確認できる。
//   すべて累積値なので **2 回読んで差分を取り、 経過実時間との比**で見る。
//   Dialog.renderStats (overlay 側) と同じ使い方。
TJS_BEGIN_NATIVE_PROP_DECL(renderStats)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) {
			TVPTexUploadStats s;
			TVPGetTexUploadStats(s);
			TVPRenderStatsSnapshot rs;
			TVPGetRenderStats(rs);
			iTJSDispatch2 * dic = TJSCreateDictionaryObject();
			auto put = [dic](const tjs_char * name, tjs_uint64 v) {
				tjs_int64 sv = (tjs_int64)v;
				tTJSVariant tmp(sv);
				dic->PropSet(TJS_MEMBERENSURE, name, NULL, &tmp, dic);
			};
			auto puts = [dic](const tjs_char * name, const tjs_char * v) {
				tTJSVariant tmp(v);
				dic->PropSet(TJS_MEMBERENSURE, name, NULL, &tmp, dic);
			};
			// R008-compatible always-on transfer counters (µs / calls / bytes).
			put(TJS_W("texUploadUs"),    s.upload_ns / 1000);
			put(TJS_W("texUploads"),     s.upload_count);
			put(TJS_W("texUploadBytes"), s.upload_bytes);
			put(TJS_W("frames"),         s.frame_count);
			put(TJS_W("uploadSupported"), 1);
			puts(TJS_W("schema"), TJS_W("R010-render-stats-1"));
			put(TJS_W("version"), 1);
			puts(TJS_W("unit"), TJS_W("ns"));
#ifdef KRKRZ_DRAW_STATS
			// R010: the same 17 detailed counters already collected in
			// TVPRenderStatsSnapshot, exposed cumulatively in nanoseconds.
			put(TJS_W("supported"), 1);
			put(TJS_W("texUpdateNs"),       rs.tex_update_ns);
			put(TJS_W("texRenderNs"),       rs.tex_render_ns);
			put(TJS_W("texBytes"),          rs.tex_bytes);
			put(TJS_W("texRects"),          rs.tex_rect_count);
			put(TJS_W("texRenderFrames"),   rs.frame_count);
			put(TJS_W("showClearNs"),       rs.show_clear_ns);
			put(TJS_W("showTexNs"),         rs.show_tex_ns);
			put(TJS_W("showOverlayNs"),     rs.show_overlay_ns);
			put(TJS_W("showPresentNs"),     rs.show_present_ns);
			put(TJS_W("frameUpdateNs"),     rs.frame_update_ns);
			put(TJS_W("frameShowNs"),       rs.frame_show_ns);
			put(TJS_W("frameDispatchNs"),   rs.frame_dispatch_ns);
			put(TJS_W("layerCmpWns"),       rs.layer_complete_window_ns);
			put(TJS_W("layerCmpNs"),        rs.layer_complete_ns);
			put(TJS_W("layerDrawNs"),       rs.layer_draw_ns);
			put(TJS_W("layerBefNs"),        rs.layer_before_completion_ns);
			put(TJS_W("layerAftNs"),        rs.layer_after_completion_ns);
			put(TJS_W("snapshotTickMs"),    rs.snapshot_tick_ms);
#else
			// Do not report zeroes as if the detailed counters were free: the
			// consumer must treat supported=0 as "not measured".
			put(TJS_W("supported"), 0);
#endif
			*result = tTJSVariant(dic, dic);
			dic->Release();
		}
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER
	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(renderStats)
//----------------------------------------------------------------------
// renderStatsReset メソッド: renderStats のカウンタを 0 に戻す (計測区間の開始)。
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/renderStatsReset)
{
	TVPResetTexUploadStats();
	TVPResetRenderStats();
	if (result) *result = 1;
	return TJS_S_OK;
}
TJS_END_NATIVE_METHOD_DECL(/*func. name*/renderStatsReset)
//----------------------------------------------------------------------
// getProfilerTick(): relative monotonic ns since the first call (int64 exact in
// a TJS double for ~104 days). Only differences are meaningful.
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/getProfilerTick)
{
	if (result) *result = (tjs_int64)TVPGetProfilerTickNs();
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/getProfilerTick)
//----------------------------------------------------------------------
// R010 diagnostic-only QLIE probe control. With KRKRZ_QLIE_PROBE undefined the
// methods report -1/0 and the stats property reports supported=0; zeroes are
// never reported as a valid measurement.
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/qlieProbeBegin)
{
#ifdef KRKRZ_QLIE_PROBE
	if (result) *result = (tjs_int64)TVPQLieProbeBegin();
#else
	if (result) *result = (tjs_int64)-1;
#endif
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/qlieProbeBegin)
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/qlieProbeEnd)
{
#ifdef KRKRZ_QLIE_PROBE
	if (result) *result = (tjs_int64)TVPQLieProbeEnd();
#else
	if (result) *result = (tjs_int64)-1;
#endif
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/qlieProbeEnd)
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/qlieProbeEmitEnter)
{
#ifdef KRKRZ_QLIE_PROBE
	TVPQLieProbeEmitEnter();
	if (result) *result = 1;
#else
	if (result) *result = 0;
#endif
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/qlieProbeEmitEnter)
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/qlieProbeEmitLeave)
{
#ifdef KRKRZ_QLIE_PROBE
	TVPQLieProbeEmitLeave();
	if (result) *result = 1;
#else
	if (result) *result = 0;
#endif
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/qlieProbeEmitLeave)
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/qlieProbeQuadEnter)
{
#ifdef KRKRZ_QLIE_PROBE
	TVPQLieProbeQuadEnter();
	if (result) *result = 1;
#else
	if (result) *result = 0;
#endif
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/qlieProbeQuadEnter)
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/qlieProbeQuadLeave)
{
#ifdef KRKRZ_QLIE_PROBE
	TVPQLieProbeQuadLeave();
	if (result) *result = 1;
#else
	if (result) *result = 0;
#endif
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/qlieProbeQuadLeave)
//----------------------------------------------------------------------
TJS_BEGIN_NATIVE_PROP_DECL(qlieProbeStats)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) {
			iTJSDispatch2 * dic = TJSCreateDictionaryObject();
			auto put = [dic](const tjs_char * name, tjs_uint64 v) {
				tjs_int64 sv = (tjs_int64)v;
				tTJSVariant tmp(sv);
				dic->PropSet(TJS_MEMBERENSURE, name, NULL, &tmp, dic);
			};
			auto puts = [dic](const tjs_char * name, const tjs_char * v) {
				tTJSVariant tmp(v);
				dic->PropSet(TJS_MEMBERENSURE, name, NULL, &tmp, dic);
			};
			puts(TJS_W("schema"), TJS_W("R010-qlie-raster-1"));
			put(TJS_W("version"), 1);
			puts(TJS_W("unit"), TJS_W("ns"));
#ifdef KRKRZ_QLIE_PROBE
			tsuki::QLieRasterSnapshot q = tsuki::QLieProbe::instance().snapshot();
			put(TJS_W("supported"), 1);
			put(TJS_W("quadNs"),     q.op[tsuki::qroQuad].ns);
			put(TJS_W("quadCalls"),  q.op[tsuki::qroQuad].calls);
			put(TJS_W("quadPixels"), q.op[tsuki::qroQuad].pixels);
			put(TJS_W("affineNs"),     q.op[tsuki::qroAffine].ns);
			put(TJS_W("affineCalls"),  q.op[tsuki::qroAffine].calls);
			put(TJS_W("affinePixels"), q.op[tsuki::qroAffine].pixels);
			put(TJS_W("fillNs"),     q.op[tsuki::qroFill].ns);
			put(TJS_W("fillCalls"),  q.op[tsuki::qroFill].calls);
			put(TJS_W("fillPixels"), q.op[tsuki::qroFill].pixels);
			put(TJS_W("resizeNs"),     q.op[tsuki::qroResize].ns);
			put(TJS_W("resizeCalls"),  q.op[tsuki::qroResize].calls);
			put(TJS_W("resizePixels"), q.op[tsuki::qroResize].pixels);
			put(TJS_W("copyNs"),     q.op[tsuki::qroCopy].ns);
			put(TJS_W("copyCalls"),  q.op[tsuki::qroCopy].calls);
			put(TJS_W("copyPixels"), q.op[tsuki::qroCopy].pixels);
			put(TJS_W("gammaNs"),     q.op[tsuki::qroGamma].ns);
			put(TJS_W("gammaCalls"),  q.op[tsuki::qroGamma].calls);
			put(TJS_W("gammaPixels"), q.op[tsuki::qroGamma].pixels);
			put(TJS_W("clockPairNs"),      q.clock_pair_ns);
			put(TJS_W("clockPairTotalNs"), q.clock_pair_total_ns);
			put(TJS_W("clockPairLoops"),   q.clock_pair_loops);
			put(TJS_W("beginCount"),     q.interval_begin_count);
			put(TJS_W("endCount"),       q.interval_end_count);
			put(TJS_W("depth"),          (tjs_uint64)(tjs_int64)q.depth);
			put(TJS_W("enabled"),        (tjs_uint64)(tjs_int64)q.enabled);
			put(TJS_W("ownerThread"),    (tjs_uint64)(tjs_int64)q.owner_current_thread);
			put(TJS_W("intervalErrors"), q.interval_errors);
			put(TJS_W("nestedSkips"),    q.nested_skips);
			put(TJS_W("outsideCalls"),   q.outside_calls);
			put(TJS_W("threadMismatch"), q.thread_mismatch);
			put(TJS_W("emitOpNs"),       q.emit_op_ns);
			put(TJS_W("quadOpNs"),       q.quad_op_ns);
			put(TJS_W("outsideOpNs"),    q.outside_op_ns);
			put(TJS_W("emitEnterCount"), q.emit_enter_count);
			put(TJS_W("emitLeaveCount"), q.emit_leave_count);
			put(TJS_W("emitDepthErrors"), q.emit_depth_errors);
			put(TJS_W("emitDepth"),      (tjs_uint64)(tjs_int64)tsuki::QLieProbe::instance().emit_depth());
			put(TJS_W("quadDepth"),      (tjs_uint64)(tjs_int64)tsuki::QLieProbe::instance().quad_depth());
#else
			put(TJS_W("supported"), 0);
#endif
			*result = tTJSVariant(dic, dic);
			dic->Release();
		}
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER
	TJS_DENY_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(qlieProbeStats)
//----------------------------------------------------------------------
#ifdef TVP_USE_OPENGL
// texUploadUsePBO プロパティ (static): 画面転送に PBO を使うかの強制指定。
//   void (既定) = 用途ごとの既定 (本画面 = PBO / overlay = 直接転送)
//   true / false = 両方まとめて強制する
// 実機のように環境変数を渡せない環境で転送経路を A/B するための口。
TJS_BEGIN_NATIVE_PROP_DECL(texUploadUsePBO)
{
	TJS_BEGIN_NATIVE_PROP_GETTER
	{
		if (result) {
			const int o = GLTexture::GetUploadOverride();
			if (o < 0) result->Clear();          // void = 既定のまま
			else       *result = (tjs_int)o;
		}
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_GETTER

	TJS_BEGIN_NATIVE_PROP_SETTER
	{
		if (param->Type() == tvtVoid) GLTexture::SetUploadOverride(-1);
		else                          GLTexture::SetUploadOverride((tjs_int)*param ? 1 : 0);
		return TJS_S_OK;
	}
	TJS_END_NATIVE_PROP_SETTER
}
TJS_END_NATIVE_STATIC_PROP_DECL(texUploadUsePBO)
#endif
//----------------------------------------------------------------------
//----------------------------------------------------------------------
// 以下 旧 systemEx プラグイン由来。 Win32 依存の無いものだけを本体へ置いてある
// (レジストリ / DPI / DLL 検索パス / OS バージョン / 既知フォルダ /
//  メッセージポンプ / 多重起動ロックはプラグイン側に残る)。
//----------------------------------------------------------------------
// System.getAboutString() : -about で出るのと同じ版情報
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/getAboutString)
{
	if(result) *result = TVPGetAboutString();
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/getAboutString )
//----------------------------------------------------------------------
// System.readEnvValue(name) : 未設定なら void
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/readEnvValue)
{
	if(numparams < 1) return TJS_E_BADPARAMCOUNT;
	if(param[0]->Type() != tvtString) return TJS_E_INVALIDPARAM;

	if(result)
	{
		ttstr value;
		if(TVPGetEnvValue(ttstr(*param[0]), value)) *result = value;
		else result->Clear();
	}
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/readEnvValue )
//----------------------------------------------------------------------
// System.writeEnvValue(name, value) : 以前の値を返す (未設定なら void)。
//   value が空文字列なら消す。
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/writeEnvValue)
{
	if(numparams < 2) return TJS_E_BADPARAMCOUNT;
	if(param[0]->Type() != tvtString) return TJS_E_INVALIDPARAM;

	ttstr name(*param[0]);
	if(result)
	{
		ttstr prev;
		if(TVPGetEnvValue(name, prev)) *result = prev;
		else result->Clear();
	}
	TVPSetEnvValue(name, ttstr(*param[1]));
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/writeEnvValue )
//----------------------------------------------------------------------
// System.expandEnvString(str) : "%NAME%" を展開する。
//   対応する変数が無ければ %NAME% のまま残る。 "%%" は "%" 1 個。
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/expandEnvString)
{
	if(numparams < 1) return TJS_E_BADPARAMCOUNT;
	if(result) *result = TVPExpandEnvString(ttstr(*param[0]));
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/expandEnvString )
//----------------------------------------------------------------------
// System.urlencode(str [, utf8 = true]) : RFC 3986 の unreserved 以外を %XX に
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/urlencode)
{
	if(numparams < 1) return TJS_E_BADPARAMCOUNT;
	if(!result) return TJS_S_OK;

	bool utf8 = !(numparams > 1 && (tjs_int)*param[1] == 0);
	ttstr str(*param[0]);

	std::string src;
	if(utf8)
	{
		tjs_string ws(str.c_str());
		TVPUtf16ToUtf8(src, ws);
	}
	else
	{
		tjs_int len = str.GetNarrowStrLen();
		src.resize((size_t)len);
		if(len) str.ToNarrowStr(&src[0], len + 1);
	}

	static const char *HEX = "0123456789ABCDEF";
	tjs_string out;
	for(size_t i = 0; i < src.size(); i++)
	{
		char c = src[i];
		if(TVPIsUrlUnreserved(c)) out += (tjs_char)(tjs_uint8)c;
		else
		{
			out += TJS_W('%');
			out += (tjs_char)HEX[((tjs_uint8)c >> 4) & 0x0f];
			out += (tjs_char)HEX[ (tjs_uint8)c       & 0x0f];
		}
	}
	*result = ttstr(out.c_str());
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/urlencode )
//----------------------------------------------------------------------
// System.urldecode(str [, utf8 = true]) : %XX を戻す
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/urldecode)
{
	if(numparams < 1) return TJS_E_BADPARAMCOUNT;
	if(!result) return TJS_S_OK;

	bool utf8 = !(numparams > 1 && (tjs_int)*param[1] == 0);
	ttstr str(*param[0]);
	tjs_int len = (tjs_int)str.GetLen();
	const tjs_char *s = str.c_str();

	std::string out;
	for(tjs_int i = 0; i < len; i++)
	{
		tjs_int ch = (tjs_int)s[i];
		if(ch > 0xff) return TJS_E_INVALIDPARAM;
		if(ch == '%')
		{
			if(i + 2 >= len) return TJS_E_INVALIDPARAM;
			tjs_int hi = TVPHexDigit(s[i + 1]), lo = TVPHexDigit(s[i + 2]);
			if(hi < 0 || lo < 0) return TJS_E_INVALIDPARAM;
			out += (char)((hi << 4) | lo);
			i += 2;
		}
		else out += (char)ch;
	}

	if(utf8)
	{
		tjs_string ws;
		TVPUtf8ToUtf16(ws, out);
		*result = ttstr(ws.c_str());
	}
	else *result = ttstr(out.c_str());
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/urldecode )
//----------------------------------------------------------------------
//----------------------------------------------------------------------
// System.createAppLock(lockname) : 多重起動の抑止。
//   既に同じ lockname のプロセスが動いていれば 0、取れたら 1。
//   WINVER は名前付き Mutex、generic は Application 実装へ委譲する
//   (SDL3 はテンポラリ領域のロックファイルを OS の排他ロックで掴む)。
TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/createAppLock)
{
	if(numparams < 1) return TJS_E_BADPARAMCOUNT;
	if(!result) return TJS_S_OK;

	*result = (tjs_int)TVPCreateAppLock(ttstr(*param[0]));
	return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(/*func. name*/createAppLock )
//----------------------------------------------------------------------
	TJS_END_NATIVE_MEMBERS


	// register default "exceptionHandler" member
	tTJSVariant val((iTJSDispatch2*)NULL, (iTJSDispatch2*)NULL);
	PropSet(TJS_MEMBERENSURE, TJS_W("exceptionHandler"), NULL, &val, this);

	// and onActivate, onDeactivate
	PropSet(TJS_MEMBERENSURE, TJS_W("onActivate"), NULL, &val, this);
	PropSet(TJS_MEMBERENSURE, TJS_W("onDeactivate"), NULL, &val, this);
	PropSet(TJS_MEMBERENSURE, TJS_W("onJoypadChange"), NULL, &val, this);
}
//---------------------------------------------------------------------------
tTJSNativeInstance * tTJSNC_System::CreateNativeInstance()
{
	// this class cannot create an instance
	TVPThrowExceptionMessage(TVPCannotCreateInstance);

	return NULL;
}
//---------------------------------------------------------------------------




