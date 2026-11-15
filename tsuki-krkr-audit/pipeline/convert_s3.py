# -*- coding: utf-8 -*-
"""
QLIE (.s) -> KiriKiri KAG (.ks) 转换器  v3

v3 相对 v2 补齐：
  - 变量层：\\gvar/\\svar/\\var 声明、\\cal 赋值、\\if 条件全部翻译到 TJS 命名空间 Q
  - 选项：^select / ^selectset1 / ^selectjmp -> [link] + 处理器标签（跳 select.ks）
  - 文件跳转：\\sub,@@!FilejumpName + \\jmp,ResultStr[0],_RouteFile -> [qfilejump]
  - 每个文件开头写入 [qself]，供流程表定位
"""
import os, re, json, sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from qlie_expr import translate, translate_assign
from qlie_templates import expand as expand_template,include_files,driver
from actor_contract import defaults as actor_defaults,exact_storage,tuple_name,name_style
from scene_contract import image_defaults

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
# 默认用汉化版中文剧本；QLIE_SRC=scenario_merged 可切回日文原版
_DEFAULT_SRC = "scenario_cn" if (ROOT / "scenario_cn").is_dir() else "scenario_merged"
SRC = ROOT / os.environ.get("QLIE_SRC", _DEFAULT_SRC)
OUT = ROOT / "krkr" / "scenario"
REPORT = ROOT / "convert_report.json"
EXTRACTED = ROOT / "extracted"

CMD_RE = re.compile(r"^(\s*)([\\^])([A-Za-z_][A-Za-z0-9_]*)\s*,?(.*)$")
LABEL_RE = re.compile(r"^\s*(@@|@)([^\s]*)")
INCLUDE_RE = re.compile(r"^\s*@@@\s*(.+?)\s*$")
BRACKET_RE = re.compile(r"\[([^\[\]]*)\]")
NAME_RE = re.compile(r"^【(.+)】$")
CHARA_RE = re.compile(r"^chara(\d+)$")
BG_RE = re.compile(r"^bg(\d+)$")
SE_RE = re.compile(r"^se(\d+)$")
VARJMP_RE = re.compile(r"^([A-Za-z_]\w*\[\d+\])\s*,\s*([A-Za-z_]\w*)$")

IMG_DIRS = ["data12", "data13", "data3", "data5", "data9", "data10", "data14", "data15"]
INCLUDE_DIRS = ["data12/include2", "data4/include", "data9/include", "data11/include"]
FLOWMAP = ROOT / "flowmap.json"
ASSET_INDEX = ROOT / "asset_index.json"


def load_assets():
    if not ASSET_INDEX.exists():
        return {}
    return json.loads(ASSET_INDEX.read_text(encoding="utf-8"))


from functools import lru_cache

PNG_MAGIC = bytes([137, 80, 78, 71, 13, 10, 26, 10])


@lru_cache(maxsize=None)
def asset_ok(rel):
    """资源是否真的可加载。

    解包产物里有 289 个 0 字节 PNG 与 3488 个 DPNG 容器；
    KAG3 加载它们会在 loadImages 抛异常并中断脚本。
    rel 形如 data2/画像/... 或 dpng_fixed/...，分别落在
    extracted/ 与项目根目录下。
    """
    if not rel:
        return False
    for base in (ROOT / "extracted", ROOT):
        q = base / rel
        if not q.is_file():
            continue
        try:
            if q.stat().st_size == 0:
                return False
            if q.suffix.lower() == ".png":
                return q.open("rb").read(8) == PNG_MAGIC
            return True
        except OSError:
            return False
    return False


def resolve(assets, kind, name):
    """把脚本里的引用解析成工程内真实路径。返回 (路径, 命中与否)。"""
    if not name:
        return name, False
    tbl = assets.get(kind) or {}
    key = str(name).replace("\\", "/").strip().lower()
    if kind == "img":
        hit = tbl.get(key) or tbl.get(key.split("/")[-1])
        if hit and asset_ok(hit):
            return hit, True
        return name, False
    if kind == "voice":
        k2 = key[3:] if key.startswith("ap_") else key
        hit = tbl.get(k2) or tbl.get(key)
        return (hit, True) if hit else (name, False)
    stem = key[:-4] if key.endswith(".ogg") else key
    hit = tbl.get(stem) or tbl.get(key)
    if hit:
        return hit, True
    # 汉化版把 Shift-JIS 资源名按 GBK 保存：未命中时反向还原再查一次。
    # 只在还原结果确实命中索引时才生效，不会误伤正常中文名。
    try:
        real = str(name).encode("gb18030").decode("cp932")
    except Exception:
        real = ""
    if real and real.lower() != key:
        k = real.lower().replace(chr(92), "/")
        k = k[:-4] if k.endswith(".ogg") else k
        h2 = tbl.get(k) or tbl.get(k.split("/")[-1])
        if h2:
            return h2, True
    return name, False


def decode_script(data):
    """中文剧本导出为 UTF-8，日文原本是 cp932；严格优先 UTF-8 再回退。"""
    for enc in ("utf-8-sig", "cp932"):
        try:
            return data.decode(enc)
        except UnicodeDecodeError:
            pass
    return data.decode("gb18030", errors="replace")


def build_asset_index():
    idx = {}
    for d in IMG_DIRS:
        base = EXTRACTED / d / "立ち絵"
        if not base.is_dir():
            continue
        for ch in os.listdir(base):
            p = base / ch
            if not p.is_dir():
                continue
            for f in os.listdir(p):
                if f.lower().endswith((".png", ".jpg")):
                    idx.setdefault((ch + "/" + f).lower(), f"{d}/立ち絵/{ch}/{f}")
    return idx


def build_include_index(flavor='avg'):
    return {key:path.read_bytes() for key,path in include_files(flavor).items()}


def split_params(rest):
    kv, flags, pos = {}, [], []
    if not rest:
        return kv, flags, pos
    for part in rest.split(","):
        part = part.strip()
        if not part:
            continue
        if part.startswith("$"):
            flags.append(part[1:])
        elif ":" in part:
            k, v = part.split(":", 1)
            kv[k.strip()] = v.strip()
        else:
            pos.append(part)
    return kv, flags, pos


def esc(v):
    return str(v).replace("\\", "\\\\").replace('"', '\\"')


# page 名里不能出现的字符：会破坏标签语法或把 KAG 的属性解析带偏
PAGE_BAD_RE = re.compile(r'[\\\[\]"\'\r\n\t]')
PAGE_TAG_RE = re.compile(r"\[[^\]]*\]")


def page_label(text, n=14):
    """把一页正文压成 KAG3 的 page 名。

    KAG3 的 [p page="..."] 有两个作用：一是存档/履历里的页名（存档槽位要
    显示它，对应原版槽位里的「テキスト」行），二是把这一页登记成可回退点，
    没有 page 属性时「巻き戻し(Back)」永远不可用。所以每页都要给。
    只留正文，去掉行内标签与引号方括号，超长截断。
    """
    s = PAGE_TAG_RE.sub("", text or "")
    s = PAGE_BAD_RE.sub("", s).strip()
    return s[:n]


EVAL_RE = re.compile(r'^\[eval exp="(.*)"\]$')


def fix_eval_quotes(line):
    """[eval exp="…\"…"] 里的转义引号在 KAG 不可靠，改用单引号定界。"""
    m = EVAL_RE.match(line.strip())
    if not m:
        return line
    expr = m.group(1)
    if '\\"' not in expr:
        return line
    expr = expr.replace('\\"', '"')
    return "[eval exp='" + expr + "']"


EVAL_RE = re.compile(r'^\[eval exp="(.*)"\]$')


def fix_eval_quotes(line):
    """[eval exp="…\"…"] 里的转义引号在 KAG 不可靠，改用单引号定界。"""
    m = EVAL_RE.match(line.strip())
    if not m:
        return line
    expr = m.group(1)
    if '\\"' not in expr:
        return line
    expr = expr.replace('\\"', '"')
    return "[eval exp='" + expr + "']"


def convert_text(line):
    def repl(m):
        body = m.group(1)
        if body == "n":
            # QLIE text-object return code, not a click/page delimiter.
            return "[r]"
        if body.startswith("rb,"):
            rest = body[3:]
            if "," in rest:
                base, ruby = rest.split(",", 1)
                return f'[ruby text="{esc(ruby)}"]{base}'
        return m.group(0)

    # GyoutouSpaceCut=0 in the original setting.txt: keep U+3000 indentation.
    return BRACKET_RE.sub(repl, line.strip(" \t"))


def scenario_lines(text):
    """Recover QLIE sentence boundaries, including legacy Windows exports.

    export_cn_scenario.py used to write existing CRLF with newline translation,
    producing CRCRLF. splitlines() alone treats that as an extra blank line
    between every command, speaker and dialogue line.
    """
    text = re.sub(r"\r+\n", "\n", text).replace("\r", "\n")
    return text.split("\n")


@lru_cache(maxsize=None)
def sentence_params(rest,flavor='avg'):
    """Expand original sentence constants instead of discarding $fadefast etc."""
    rest,_=expand_template('sentence',rest,flavor)
    p=split_params(rest)[0]
    if p.get('fade','').startswith('anime:'):
        from transition_contract import resolve_anime
        f=p['fade'].split(':');f[2]=resolve_anime(f[2]);p['fade']=':'.join(f)
    return p


class Converter:
    def __init__(self, assets, includes, flow=None, selidx=None, res=None):
        # 立绘索引是独立扫 extracted/ 建的，同样要换成可加载的 DPNG 副本
        dpmap_path = ROOT / "dpng_map.json"
        if dpmap_path.exists():
            dpmap = json.loads(dpmap_path.read_text(encoding="utf-8"))
            assets = {k: dpmap.get(v, v) for k, v in assets.items()}
        # 立绘索引是独立扫 extracted/ 建的，同样要换成可加载的 DPNG 副本
        dpmap_path = ROOT / "dpng_map.json"
        if dpmap_path.exists():
            dpmap = json.loads(dpmap_path.read_text(encoding="utf-8"))
            assets = {k: dpmap.get(v, v) for k, v in assets.items()}
        self.assets = assets
        self.includes = includes
        self.flow = {k.lower(): v for k, v in (flow or {}).items()}
        self.selidx = selidx or {}
        self.res = res or {}
        self.unresolved = {}
        self.res = res or {}
        self.unresolved = {}
        self.selfname = ""
        self.pending_filejump = False
        self.shadow = {}
        self.last_storage = {}
        self.unknown = {}
        self.counts = {}
        self.missing = []
        self.actor_missing = []
        self.reader_units={}
        # imoscripter_template_message.txt: $full01=mode:stack / $window01=mode:cls
        self.msg_mode = "window"
        self.flavor = 'avg'

    def set_msg_mode(self, mode, out):
        """按模板切换消息层框体与清屏模式（KAG3 [position].frame 支持换框体图）。"""
        if mode == self.msg_mode:
            return
        self.msg_mode = mode
        out.append("[cm]")
        self.text_page_start=len(self.reader_units.get(self.selfname,[]))
        if mode == "full":
            out.append('[position layer=message0 page=fore frame="" opacity=0 '
                       'left=0 top=0 width=1280 height=720 '
                       'marginl=180 margint=48 marginr=180 marginb=60 visible=true]')
            out.append('[eval exp=\'global.QReader.setFrame("full")\']')
        else:
            out.append('[position layer=message0 page=fore frame="msgwindow" '
                       'left=0 top=420 width=1280 height=300 '
                       'marginl=180 margint=44 marginr=180 marginb=60 visible=true]')
            out.append('[eval exp=\'global.QReader.setFrame("window")\']')
        self.bump("msgmode_" + mode)

    def bump(self, k, n=1):
        self.counts[k] = self.counts.get(k, 0) + n

    def format_speaker(self, speaker):
        if not speaker:return ''
        if self.msg_mode=='full':
            style=name_style(self.flavor)
            if style['rgb'] is not None:
                space='　' if style['indent'] else ''
                return f'[font color=0x{style["rgb"]:06x}]{space}【{speaker}】[font color=0x{style["body_rgb"]:06x}][r]'
        return f'[font size=20 color=0xffffff]【{speaker}】[resetfont][r]'

    def miss(self, kind, name):
        k = f"{kind}:{name}"
        self.unresolved[k] = self.unresolved.get(k, 0) + 1

    def note_unknown(self, name, raw):
        e = self.unknown.setdefault(name, {"n": 0, "sample": raw[:160]})
        e["n"] += 1

    # ---------------- 镜头 ----------------
    def emit_camera(self, kv, out):
        """camera → 原生 [quake] / [stopquake]。

        语义来自 extracted 的 imoscripter_template_camera.txt：
            $quake = gmode1:random, gtarget1:position, gtime1:500,
                     gcycle1:100, gx1:15, gy1:15
            $reset = pri1:-1, pri2:900, zoomx:100, zoomy:100, time:0
        即 camera 只做两件事：让基线层来回抖（gtarget=position）、推拉镜头
        （zoomx/zoomy）。KAG3 的 quake 抖的正好是 fore.base / back.base
        （MainWindow.tjs: setBaseLayerPos），跟原版同一个受力对象。

        这是相机对象的部分适配。背景自身的 $zoom_near、scalex、time
        走 QImages 状态和仿射绘制；不能用相机指令计数推断是否存在推拉。
        """
        if kv.get("clear") == "def" or kv.get("gmode1") == "none":
            out.append("[stopquake]")
            self.bump("camera_clear")
            return

        if kv.get("gtarget1") == "position" or "gx1" in kv or "gy1" in kv:
            def num(k, d=0):
                v = kv.get(k, "")
                try:
                    return int(float(v))
                except (TypeError, ValueError):
                    return d
            hx, vy = num("gx1"), num("gy1")
            gt = str(kv.get("gtime1", "")).strip()
            if gt in ("", "infinity", "0"):
                # gtime1=infinity → 抖到下一次 clear 为止；KAG3 省略 time 即无限
                out.append(f"[quake hmax={hx} vmax={vy}]")
                self.bump("camera_quake_loop")
            else:
                out.append(f"[quake time={num('gtime1')} timemode=ms "
                           f"hmax={hx} vmax={vy}]")
                self.bump("camera_quake")
            return

        if any(k in kv for k in ("zoomx", "zoomy", "ax", "ay", "az", "rotz")):
            self.bump("camera_zoom")
            return

        self.bump("camera_noop")

    # ---------------- 立绘 / 背景 ----------------
    def emit_chara(self, layer, kv, flags, out):
        st=self.shadow.setdefault(layer,dict(actor_defaults(self.flavor)))
        if kv.get('clear')=='def':st.clear();st.update(actor_defaults(self.flavor))
        st.update(kv);props=dict(kv)
        if any('file'+str(i) in kv for i in range(7)) or kv.get('clear')=='def':
            name=tuple_name(st)
            storage=exact_storage(name) if name else ''
            if storage is None:
                self.missing.append(name)
                self.actor_missing.append(dict(script=self.selfname,layer=layer,name=name,params=kv))
                self.bump('actor_exact_resource_deferred');storage=''
            props['storage']=storage
        from build_qlie_effect_assets import tjs
        out.append("[eval exp='global.QActors.update(%d, %s, %s)']" % (layer,tjs(props),json.dumps(self.flavor)))
        self.bump('actor_source_object')
        return props

    def emit_bg(self, layer, kv, flags, out):
        # KAG3 没有 [bg]；背景 = base 层(layer=0) 的 back 页
        # bg02~04 用 11~13 号层，避免和立绘 1~10 冲突
        kag_layer = "base" if layer == 1 else layer + 9
        page = "fore"
        if str(kv.get("file", "")).replace("\\", "/").lower() == "effect/フラッシュ":
            out.append('[eval exp="global.QFx.playFlash()"]')
            self.bump("bg_source_animation")
            return
        # bg01 is drawn into the base bitmap. Its children (text/UI/sprites)
        # are not scaled. Position-only commands retain the loaded source.
        if layer == 1:
            props=dict(kv)
            if 'file' in props and props['file'].lower()!='none':
                img,ok=resolve(self.res,'img',props['file'])
                if not ok:
                    self.miss('img',props['file']);self.bump('bg_missing')
                    out.append('; QLIE_BG_DEFERRED '+json.dumps(props,ensure_ascii=False))
                    return
                props['file']=img
            from build_qlie_effect_assets import tjs
            out.append("[eval exp='global.QImages.update(%d, %s)']" % (layer,tjs(props)))
            self.bump('bg_source_object')
            return props
        hide = (kv.get("clear") == "def"
                or kv.get("show", "").lower() == "false"
                or not kv.get("file") or str(kv.get("file")).lower() == "none")
        if hide:
            out.append(f'[layopt layer={kag_layer} page={page} visible=false]')
            self.bump("bg_hide")
            return
        img, ok = resolve(self.res, "img", kv["file"])
        if not ok:
            # 不输出 [image]：KAG3 加载不存在的文件会抛异常中断脚本
            self.miss("img", kv["file"])
            out.append(f'[layopt layer={kag_layer} page={page} visible=false]')
            self.bump("bg_missing")
            return
        out.append(f'[layopt layer={kag_layer} page={page} visible=true]')
        attrs = [f'layer={kag_layer}', f'page={page}', f'storage="{esc(img)}"']
        if "x" in kv or "y" in kv:
            px = kv.get("x", 0)
            py = kv.get("y", 0)
            out.append(f'[layopt layer={kag_layer} page={page} left={px} top={py}]')
        if "alpha" in kv:
            attrs.append(f'opacity={kv["alpha"]}')
        out.append("[image " + " ".join(attrs) + "]")
        self.bump("bg")

    # ---------------- 主转换 ----------------
    def convert_lines(self, text, out, selfname, depth=0):
        if depth==0:
            self.selfname=selfname
            self.text_page_start=0
        block_open = False
        pending = []
        speaker_prefix = ""
        graphics=[]
        graphic_events=[]
        sentence_commands=[]
        voices=[]
        unit_voice=""
        state = {"last": None}
        sel = {"n": 0, "counts": []}

        def emit_cm():
            if state["last"] != "[cm]":
                out.append("[cm]")
                self.text_page_start=len(self.reader_units.get(selfname,[]))
                state["last"] = "[cm]"

        def flush():
            nonlocal block_open, speaker_prefix, unit_voice
            if graphics or sentence_commands:
                from build_qlie_effect_assets import tjs
                # Native pending tables refresh each object once per sentence,
                # in image-then-Chara8e order. Merge incremental fields first.
                jobs={}
                for e in graphic_events:
                    if e['kind']=='actor' or (e['id']==1 and e.get('render',True)):
                        job=jobs.setdefault((e['kind'],e['id']),dict(kind=e['kind'],id=e['id'],props={}))
                        if e['props'].get('clear')=='def':
                            job['props'].clear()
                            job['props'].update(actor_defaults(self.flavor) if e['kind']=='actor' else image_defaults(self.flavor))
                        job['props'].update(e['props'])
                # Original EventSentenceRefresh prepares music/sound before
                # image/chara refresh. Loading audio after starting p4's clock
                # loses the beginning of a short movement on the first play.
                out.append("[eval exp='global.QFx.prepareUnit(%s, %s, %s)']" %
                           (json.dumps(self.flavor),tjs(graphic_events),tjs(sentence_commands)))
                images=[];actors=[]
                for key in sorted(jobs,key=lambda k:(k[0]=='actor',k[1])):
                    job=jobs[key]
                    if job['kind']=='actor':
                        actors.append("[eval exp='global.QActors.update(%d, %s, %s)']" % (job['id'],tjs(job['props']),json.dumps(self.flavor)))
                    else:images.append("[eval exp='global.QImages.update(%d, %s)']" % (job['id'],tjs(job['props'])))
                out.extend(images)
                out.extend(l for l in graphics if 'global.QActors.update(' not in l and 'global.QImages.update(' not in l)
                out.extend(actors)
                # Native voice playback follows image/chara refresh, while
                # music and SE refresh precede it (custom.s:252..269).
                out.extend(voices);voices.clear()
                out.append('[eval exp="global.QFx.endUnit()"]')
                out.extend(['[if exp="global.QFx.unitWait>0"]','[wait time=&global.QFx.unitWait canskip=false]','[endif]'])
                graphics.clear();graphic_events.clear();sentence_commands.clear()
            out.extend(voices);voices.clear()
            if not pending:
                speaker_prefix = ""
                unit_voice=""
                return
            # Imo_FormatModeMulti inserts ReturnCode=[n] between source lines.
            buf = self.format_speaker(speaker_prefix) + "[r]".join(pending)
            records=self.reader_units.setdefault(selfname,[])
            record=dict(name=speaker_prefix,text="[r]".join(pending),voice=unit_voice,mode=self.msg_mode,
                        display=buf,pageStart=self.text_page_start)
            unit_number=len(records);records.append(record)
            out.append("[eval exp='global.QReader.unit(%s, %d)']" % (json.dumps(selfname,ensure_ascii=False),unit_number))
            pending.clear()
            speaker_prefix = ""
            unit_voice=""
            block_open = True
            if self.msg_mode == "full":
                # Imo_Message_Disp adds another return in mode:stack. With
                # an explicit trailing [n], this leaves one blank line.
                out.append(buf)
                out.append('*__tsuki_read_'+str(unit_number))
                out.append('[eval exp="global.QReader.arm()"]')
                out.append("[l]")
                out.append('[eval exp="global.QReader.after()"]')
                out.append("[r]")
                state["last"] = "[l]"
            else:
                emit_cm()
                record['pageStart']=unit_number
                out.append(buf)
                out.append('*__tsuki_read_'+str(unit_number))
                out.append('[eval exp="global.QReader.arm()"]')
                lbl = page_label(buf)
                out.append('[p page="%s"]' % lbl if lbl else "[p]")
                out.append('[eval exp="global.QReader.after()"]')
                state["last"] = "[p]"

        for raw_line in scenario_lines(text):
            s = raw_line.strip()
            if not s:
                # QLIE's rep.nt triggers Imo_Format_Sentence at a blank line.
                # Commands in the same block apply before its text is shown,
                # even when written after that text (e.g. trans:cls).
                flush()
                continue

            inc = INCLUDE_RE.match(s)
            if inc:
                flush()
                out.append("; engine include skipped: " + inc.group(1).replace("\\", "/"))
                self.bump("engine_include_skipped")
                continue

            lab = LABEL_RE.match(s)
            if lab:
                flush()
                name = lab.group(2).strip().strip('"')
                if name:
                    out.append("")
                    out.append("*" + name)
                self.bump("label")
                continue

            m = CMD_RE.match(raw_line)
            if not m:
                if s.startswith("％"):
                    vn = s[1:].strip()
                    vp, vok = resolve(self.res, "voice", vn)
                    if not vok:
                        self.miss("voice", vn)
                        self.bump("voice_missing")
                    else:
                        unit_voice=vp
                        voices.append("[eval exp='global.QReader.playVoice(%s)']" % json.dumps(vp,ensure_ascii=False))
                        self.bump("voice")
                    continue
                nm = NAME_RE.match(s)
                if nm:
                    # 原版是【角色ID＠显示名】，名字框只显示 ＠ 后面的部分。
                    # 例【スタンレー＠フランス語の声】->【法语的声音】（刚出场不知其名）；
                    # 自报姓名后剧本改用不带 ＠ 的【スタンレー】。
                    # QLIE_KEEP_FULL_NAME=1 可保留完整【A＠B】。
                    speaker = nm.group(1).strip()
                    if "＠" in speaker and not os.environ.get("QLIE_KEEP_FULL_NAME"):
                        speaker = speaker.split("＠", 1)[1].strip()
                        self.bump("speaker_display_name")
                    block_open = False
                    speaker_prefix = speaker
                    self.bump("speaker")
                    continue
                t = convert_text(raw_line)
                if t:
                    pending.append(t)
                continue

            sig, name, rest = m.group(2), m.group(3), m.group(4).strip()
            if sig == "\\":
                # Low-level control flow must not jump past pending dialogue.
                flush()
            kv, flags, pos = split_params(rest)
            if sig == '^' and BG_RE.match(name):
                expanded,_=expand_template('image',rest,self.flavor)
                kv,flags,pos=split_params(expanded)
            if sig == '^' and CHARA_RE.match(name):
                expanded,_=expand_template('chara8e',rest,self.flavor)
                kv,flags,pos=split_params(expanded)

            cm, bgm, sem = CHARA_RE.match(name), BG_RE.match(name), SE_RE.match(name)

            if sig == "^" and cm:
                props=self.emit_chara(int(cm.group(1)), kv, flags, graphics)
                graphic_events.append(dict(kind='actor',id=int(cm.group(1)),props=props))
            elif sig == "^" and bgm:
                props=self.emit_bg(int(bgm.group(1)), kv, flags, graphics)
                graphic_events.append(dict(kind='image',id=int(bgm.group(1)),props=props or dict(kv),render=props is not None))
            elif sig == "^" and sem:
                ch = int(sem.group(1))
                f = kv.get("file") or (pos[0] if pos else "")
                if f and f.lower() != "none":
                    aud, ok = resolve(self.res, "se", f)
                    if not ok:
                        # 不输出 [playse]：KAG3 加载不存在的音频会抛异常中断脚本
                        self.miss("se", f)
                        self.bump("se_missing")
                    else:
                        attrs = [f'storage="{esc(aud)}"', f'buf="{ch}"']
                        for k in ("vol", "loop", "time", "delay", "pan", "voltype", "seek"):
                            if k in kv:
                                attrs.append(f'{k}="{esc(kv[k])}"')
                        out.append("[playse " + " ".join(attrs) + "]")
                        self.bump("se")
                else:
                    out.append(f'[stopse buf="{ch}"]')
                    self.bump("se_stop")
            elif name == "sentence":
                sentence_commands.append(sentence_params(rest,self.flavor))
                self.bump("sentence")
            elif name == "message":
                # ^message,$full01 / $window01 是模板里的模式切换指令
                if "$full" in rest.lower():
                    self.set_msg_mode("full", out)
                elif "$window" in rest.lower():
                    self.set_msg_mode("window", out)
                # Imo_Message_Refresh_Before forces show=true when this unit
                # has text. show:false hides interface objects; it is not cc.
                if kv.get("clear") == "def" or kv.get("trans") == "cls":
                    out.append("[cm]")
                    self.text_page_start=len(self.reader_units.get(selfname,[]))
                    state["last"] = "[cm]"
                    block_open = False
                if "fontsize" in kv:
                    out.append(f'[font size="{esc(kv["fontsize"])}"]')
                if kv.get("show", "").lower() == "true":
                    out.append("[msgshow]")
                self.bump("message")
            elif name == "layout":
                # ^layout,"full" 与 ^message,$full01 成对出现，同为全屏模式
                if "full" in rest.lower():
                    self.set_msg_mode("full", out)
                elif "window" in rest.lower() or "normal" in rest.lower():
                    self.set_msg_mode("window", out)
                self.bump("layout")
            elif name == "face":
                if kv.get("clear") == "def" or kv.get("show", "").lower() == "false":
                    out.append("[facehide]")
                    self.bump("face_hide")
                elif kv:
                    attrs = [f'{k}="{esc(v)}"' for k, v in kv.items()]
                    out.append("[faceimg " + " ".join(attrs) + "]")
                    self.bump("face")
                else:
                    self.bump("face_noop")
            elif name == "music01":
                f = kv.get("file")
                if f and f.lower() != "none":
                    aud, ok = resolve(self.res, "music", f)
                    if not ok:
                        self.miss("music", f)
                        self.bump("bgm_missing")
                    else:
                        attrs = [f'storage="{esc(aud)}"']
                        for k in ("vol", "loop", "time", "pan", "voltype"):
                            if k in kv:
                                attrs.append(f'{k}="{esc(kv[k])}"')
                        out.append("[playbgm " + " ".join(attrs) + "]")
                        self.bump("bgm")
                else:
                    out.append("[stopbgm]")
                    self.bump("bgm_stop")
            elif name in ("effect", "ef01", "ef02", "textani"):
                if not kv and not pos:
                    self.bump("fx_noop")
                else:
                    # 直接输出 KAG3 原生标签，不经 [fx] 宏展开。
                    # 宏里 [if exp="mp.xxx==..."] 实测条件恒真（voice 宏也
                    # 曾因参数替换失败而绕过），会把所有特效分支一次全触发。
                    mo = kv.get("motion", "")
                    lines = []
                    if (mo == "def" or kv.get("clear") == "def"
                            or str(kv.get("file", "")).lower() == "none"
                            or kv.get("show", "").lower() == "false"):
                        lines.append("[freeimage layer=15 page=fore]")
                        lines.append("[layopt layer=15 page=fore visible=false]")
                        self.bump("fx_clear")
                    if mo and mo != "def":
                        # effect01.b motion names do not define timing or
                        # amplitude. Retain the original request for the
                        # general animation player, never invent a quake.
                        lines.append("[eval exp='global.QFx.deferEffect(%s)']" % json.dumps(rest,ensure_ascii=False))
                        self.bump("fx_source_deferred")
                    out.extend(lines)
                    self.bump("fx")
            elif name == "camera":
                # 转换期直接出 [quake]/[stopquake]，不走 [camera] 宏：
                # 宏里靠 [if exp="mp.xxx==..."] 分支实测条件恒真，会把所有
                # 抖动档位一次全触发（voice / fx 都踩过这个坑）。
                self.emit_camera(kv, out)

            elif name == "select":
                sel["n"] += 1
                n = sel["n"]
                from build_qlie_effect_assets import tjs
                out.append("[eval exp='global.QChoice.open(%s, %d, %s, %s)']" % (json.dumps(selfname,ensure_ascii=False),n,tjs([v.strip('"') for v in pos]),json.dumps(self.flavor)))
                out.append("[s]")
                sel["counts"].append((n, len(pos)))
                self.bump("select")
            elif name == "selectset1":
                self.bump("selectset")
            elif name == "selectjmp":
                n = sel["counts"][-1][0] if sel["counts"] else 1
                out.append(f"*Qseldone_{n}")
                self.bump("selectjmp")

            elif name == "checkpoint":
                out.append('[savepoint arg="' + esc(",".join(pos)) + '"]')
                out.append("[eval exp='global.QScenes.checkpoint(%s, %d)']" % (json.dumps(selfname,ensure_ascii=False),int(pos[0]) if pos and pos[0].isdigit() else 0))
                self.bump("checkpoint")
            elif name == "savescene":
                out.append('[scenetitle arg="' + esc("|".join(pos)) + '"]')
                # 章名单独放进全局变量：存档槽位要显示它（对应原版槽位里的
                # 「シーン名」）。[scenetitle] 是空宏，宏里读 mp.xxx 实测拿不到
                # 值，所以用 [eval] 直接赋字面量，绕开宏参数。
                title = (pos[0] if pos else "").replace('"', "").replace("\\", "").strip()
                if title:
                    out.append("[eval exp='global.SceneName = \"%s\"']" % title)
                self.bump("savescene")
            elif name == "include":
                target = pos[0] if pos else rest
                body = self.includes.get(target.lower())
                if body is not None and depth < 4:
                    self.convert_lines(decode_script(body), out, selfname, depth + 1)
                    block_open = False
                    self.bump("include_inline")
                else:
                    out.append(f'[qlie tag="include" arg="{esc(target)}"]')
                    self.bump("include_missing")
            elif name in ("savefilter", "format", "layout", "Filedmon", "branch1", "branchjmp"):
                out.append(f'[qlie tag="{name}" arg="{esc(",".join(pos) or rest)}"]')
                self.bump("qlie_passthrough")

            elif sig == "\\" and name in ("gvar", "svar", "var"):
                if len(pos) >= 2:
                    scope = "g" if name == "gvar" else "l"
                    out.append(f'[eval exp="Q.declare(Q, \\"{scope}\\", \\"{esc(pos[0])}\\", \\"{esc(",".join(pos[1:]))}\\")"]')
                    self.bump("qdecl")
                else:
                    out.append(f'[qlie tag="{name}" raw="{esc(rest)}"]')
                    self.bump("qdecl_bad")

            elif sig == "\\" and name == "cal":
                got = translate_assign(rest)
                if got:
                    out.append(f'[eval exp="{esc(got[1])}"]')
                    self.bump("qset")
                else:
                    out.append(f'[qlie tag="cal" raw="{esc(rest)}"]')
                    self.note_unknown("cal", raw_line.strip())

            elif sig == "\\" and name == "scp":
                raw = rest
                if "\t" in raw:
                    dest, src = raw.split("\t", 1)
                else:
                    parts = raw.split(",", 1)
                    dest, src = (parts[0], parts[1] if len(parts) > 1 else "")
                out.append(f'[eval exp="Q.copy(Q, \\"{esc(dest.strip())}\\", \\"{esc(src.strip())}\\")"]')
                self.bump("qscp")

            elif sig == "\\" and name == "a":
                out.append(f'[eval exp="Q.push(Q, {esc(translate(pos[0]) if pos else chr(34)+chr(34))})"]')
                self.bump("qpush")

            elif sig == "\\" and name == "ans":
                out.append(f'[eval exp="Q.ResultStr[0] = {esc(pos[0] if pos else chr(34)+chr(34))}"]')
                self.bump("qans")

            elif sig == "\\" and name == "if":
                cond = ",".join(pos)
                cond = re.sub(r"\\then\s*$", "", cond).strip().strip(",")
                out.append(f'[if exp="{esc(translate(cond))}"]')
                self.bump("if")
            elif sig == "\\" and name == "else":
                out.append("[else]")
                self.bump("else")
            elif sig == "\\" and name == "end":
                out.append("[endif]")
                self.bump("end")
            elif sig == "\\" and name == "ret":
                out.append("[return]")
                self.bump("ret")

            elif sig == "\\" and name in ("sub", "jmp"):
                target = pos[0] if pos else ""
                extra = pos[1:]
                fname = (extra[0] if extra else "").strip().strip('"')
                if name == "sub" and target == "@@!FilejumpName":
                    self.pending_filejump = True
                    self.bump("qfilejump")
                elif name=="sub" and target=="@@!SceneSkipjudge":
                    out.append("[eval exp='global.QScenes.judge(%s)']" % json.dumps(selfname,ensure_ascii=False))
                    self.bump('source_scene_judge')
                elif name=="sub" and target=="@@!SceneSkipMenu":
                    out.append('[qscene file="%s"]' % selfname)
                    self.bump('source_scene_start')
                elif target == "@@!SelectReturn":
                    out.append("[return]")
                    self.bump("select_return")
                elif target.startswith("@@!"):
                    out.append(f'[qlie tag="sys{name}" name="{esc(target[3:])}"]')
                    self.bump("syscall")
                elif target.startswith("@@"):
                    lbl = target[2:]
                    if fname and fname not in ("self", ""):
                        if re.match(r"^_[A-Za-z]\w*$", fname):
                            # 变量里存的是流程文件名；主線一律落到 select.ks
                            st = "scenario/select.ks"
                        else:
                            st = to_storage(fname) if fname.lower().endswith(".s") else fname
                        # @@TOP 是 QLIE 的"文件入口"约定，剧本文件的实际入口标签是 MAIN
                        tgt = "MAIN" if lbl.upper() in ("TOP",) else lbl
                        out.append(f'[{"call" if name == "sub" else "jump"} target="*{esc(tgt)}" storage="{esc(st)}"]')
                        self.bump("jump_to_file_" + ("start" if tgt == "MAIN" else "label"))
                    else:
                        out.append(f'[{"call" if name == "sub" else "jump"} target="*{esc(lbl)}"]')
                    self.bump(name)
                else:
                    vm = VARJMP_RE.match(",".join(pos))
                    nxt = self.flow.get(self.selfname.lower())
                    if name == "jmp" and self.pending_filejump and nxt:
                        self.pending_filejump = False
                        out.append(f'[jump storage="{esc(to_storage(nxt))}" target="*MAIN"]')
                        self.bump("qjump_static")
                    elif name == "jmp" and vm:
                        out.append(f'[qjump from="{esc(vm.group(1))}" root="{esc(vm.group(2))}"]')
                        self.bump("qjump")
                    else:
                        out.append(f'[qlie tag="{name}" raw="{esc(",".join(pos))}"]')
                        self.bump("jmp_dynamic")

            elif name == "env":
                # 中文版独有的环境层清屏指令；引擎侧无对应层，静默跳过
                out.append(f'[qop name="env" arg="{esc(rest)}"]')
                self.bump("qop")
            elif sig == "\\" and name in (
                    "t", "pm", "v", "s", "p", "l", "i", "vexs", "for", "wait",
                    "clk", "case", "del", "init", "vtn", "draw", "svar",
                    "brk", "e", "file4", "env"):
                out.append(f'[qop name="{esc(name)}" arg="{esc(rest)}"]')
                self.bump("qop")
            elif name == "env":
                # 中文版独有的环境层清屏指令；引擎侧无对应层，静默跳过
                out.append(f'[qop name="env" arg="{esc(rest)}"]')
                self.bump("qop")
            elif sig == "\\" and name in (
                    "t", "pm", "v", "s", "p", "l", "i", "vexs", "for", "wait",
                    "clk", "case", "del", "init", "vtn", "draw", "svar",
                    "brk", "e", "file4", "env"):
                out.append(f'[qop name="{esc(name)}" arg="{esc(rest)}"]')
                self.bump("qop")
            elif name == "file4":
                # 原脚本笔误：^file4:1_,file5:09 应为 ^charaNN,file4:...
                out.append(f'[qop name="file4" arg="{esc(rest)}"]')
                self.bump("qop")
            elif name == "file4":
                # 原脚本笔误：^file4:1_,file5:09 应为 ^charaNN,file4:...
                out.append(f'[qop name="file4" arg="{esc(rest)}"]')
                self.bump("qop")
            else:
                out.append(f'[qlie tag="{esc(name)}" raw="{esc(rest)}"]')
                self.note_unknown(name, raw_line.strip())

        flush()

        stem = Path(selfname).stem.upper()
        for n, cnt in sel["counts"]:
            for i in range(cnt):
                out.append("")
                out.append(f"*Qsel{n}_{i}")
                key = f"{stem}_SEL1_{i}"
                st = self.selidx.get(key) or self.selidx.get(key.upper()) or "scenario/select.ks"
                out.append(f'[call storage="{esc(st)}" target="*{esc(stem)}_sel1_{i}"]')
                out.append(f'[jump target="*Qseldone_{n}"]')
                self.bump("select_handler")

    def balance(self, out):
        depth = 0
        fixed = []
        dropped = closed = 0
        for ln in out:
            t = ln.strip()
            if t == "[if" or t.startswith("[if "):
                depth += 1
            elif t == "[endif]":
                if depth == 0:
                    dropped += 1
                    continue
                depth -= 1
            fixed.append(ln)
        while depth > 0:
            fixed.append("[endif]")
            depth -= 1
            closed += 1
        if dropped or closed:
            self.bump("balance_dropped_endif", dropped)
            self.bump("balance_autoclosed_if", closed)
        return fixed

    def convert_file(self, src, dst):
        rel = dst.relative_to(OUT).with_suffix("")
        selfname = str(rel).replace("\\", "/")
        text = decode_script(src.read_bytes())
        self.flavor=driver(text)
        self.includes=build_include_index(self.flavor)
        self.selfname = selfname
        self.text_page_start=0
        self.pending_filejump = False
        self.msg_mode = "window"   # 每个 .ks 独立重置，避免模式串味
        # Compilation order is not the game's route order. A missing file
        # tuple must never borrow a sprite from a different compiled script.
        self.shadow = {}
        self.last_storage = {}
        out = []
        self.convert_lines(text, out, selfname)
        out = [fix_eval_quotes(ln) for ln in out]
        out = [fix_eval_quotes(ln) for ln in out]
        out = self.balance(out)
        dst.parent.mkdir(parents=True, exist_ok=True)
        dst.write_text("\n".join(out) + "\n", encoding="utf-8")

    def run(self):
        files = sorted(SRC.rglob("*.s"))
        print(f"源 {SRC.name} | 待转换 {len(files)} 个脚本", flush=True)
        for i, p in enumerate(files, 1):
            r = p.relative_to(SRC)
            dst = OUT / r.parent / (r.stem.lower() + ".ks")
            self.convert_file(p, dst)
            if i % 60 == 0:
                print(f"  {i}/{len(files)}", flush=True)

        rep = {
            "files": len(files),
            "tag_counts": dict(sorted(self.counts.items(), key=lambda x: -x[1])),
            "unknown_commands": dict(sorted(self.unknown.items(), key=lambda x: -x[1]["n"])),
            "unresolved_resources": dict(sorted(self.unresolved.items(),
                                                key=lambda x: -x[1])[:40]),
            "unresolved_count": sum(self.unresolved.values()),
            "unresolved_resources": dict(sorted(self.unresolved.items(),
                                                key=lambda x: -x[1])[:40]),
            "unresolved_count": sum(self.unresolved.values()),
            "missing_assets_total": len(self.missing),
            "missing_assets_sample": self.missing[:30],
            "actor_exact_resource_deferrals": self.actor_missing,
        }
        REPORT.write_text(json.dumps(rep, ensure_ascii=False, indent=1), encoding="utf-8")
        (ROOT/'build/reader-units.json').write_text(json.dumps(self.reader_units,ensure_ascii=False,separators=(',',':')),encoding='utf-8')
        print("\n=== 标签产出 ===")
        for k, v in rep["tag_counts"].items():
            print(f"  {k:18} {v}")
        if self.unknown:
            print("\n=== 仍未映射 ===")
            for k, v in list(rep["unknown_commands"].items())[:16]:
                print(f"  {k:12} {v['n']:5}   {v['sample'][:66]}")
        print(f"\n立绘资源缺失: {len(self.missing)}")


def build_select_index():
    """扫描 select*.s，记录每个标签在哪个文件里，供选项处理器定位。"""
    idx = {}
    for f in sorted(SRC.glob("select*.s")):
        body = f.read_bytes().decode("cp932", errors="replace")
        for m in re.finditer(r"^@@([A-Za-z0-9_]+)\s*$", body, re.M):
            key = m.group(1).upper()
            idx.setdefault(key, "scenario/" + f.stem + ".ks")
    return idx


def load_flow():
    if not FLOWMAP.exists():
        return {}
    return json.loads(FLOWMAP.read_text(encoding="utf-8")).get("flat", {})


def to_storage(path):
    """把 'Scenario\\本編\\C00_01A.s' 之类规整成 scenario/本編/C00_01A.ks"""
    p = path.strip().strip('"').replace("\\", "/")
    low = p.lower()
    for pref in ("scenario/", "script/", "avg2/", "avg/"):
        i = low.find(pref)
        if i >= 0:
            p = p[i + len(pref):]
            break
    if p.lower().endswith(".s"):
        p = p[:-2]
    if not p.lower().endswith(".ks"):
        p = p + ".ks"
    parts = p.split("/")
    stem = parts[-1][:-3]
    parts[-1] = stem.lower() + ".ks"
    return "scenario/" + "/".join(parts)


def load_flow():
    if not FLOWMAP.exists():
        return {}
    return json.loads(FLOWMAP.read_text(encoding="utf-8")).get("flat", {})


def to_storage(path):
    """把 Scenario/本編/C00_01A.s 之类规整成 scenario/本編/C00_01A.ks"""
    p = path.strip().strip('"').replace("\\", "/")
    low = p.lower()
    for pref in ("scenario/", "script/", "avg2/", "avg/"):
        i = low.find(pref)
        if i >= 0:
            p = p[i + len(pref):]
            break
    if p.lower().endswith(".s"):
        p = p[:-2]
    if not p.lower().endswith(".ks"):
        p = p + ".ks"
    parts = p.split("/")
    stem = parts[-1][:-3]
    parts[-1] = stem.lower() + ".ks"
    return "scenario/" + "/".join(parts)


def main():
    assets = build_asset_index()
    includes = build_include_index()
    print(f"立绘索引 {len(assets)} 条；include {len(includes)} 个")
    Converter(assets, includes, load_flow(), build_select_index(), load_assets()).run()


if __name__ == "__main__":
    main()
