"""Pack the explicit chapter scope and original assets for an Android candidate.

Existing accepted chapters stay byte-identical. Only END_BOUNDARY is replaced
with the explicit candidate ending; source scenario files remain untouched.
"""
import hashlib
import argparse
import json
import os
from pathlib import Path
import re
import struct
import zlib

ROOT = Path(__file__).resolve().parents[1]
PC_DATA = ROOT / "runtime/run/data"
PROJECT = Path(r"D:\Dev\TsukiAndroid\probe")
CONTENT_SCOPE=json.loads((ROOT/'android/probe/content-scope.json').read_text(encoding='utf-8'))
CHAPTERS=CONTENT_SCOPE['chapters']
if not CHAPTERS or len(CHAPTERS)!=len(set(CHAPTERS)) or any(
        not n.startswith('scenario/') or not n.endswith('.ks') or '..' in n.split('/') or '\\' in n for n in CHAPTERS):
    raise RuntimeError('Invalid explicit Android content scope')
CHAPTER=CHAPTERS[0]
END_BOUNDARY=CONTENT_SCOPE['end_boundary']
if END_BOUNDARY in CHAPTERS or not END_BOUNDARY.startswith('scenario/') or '..' in END_BOUNDARY.split('/'):
    raise RuntimeError('Probe end boundary must be explicit and outside included chapters')

def reader_units_for_scope(chapters=None):
    all_units=json.loads((ROOT/'build/reader-units.json').read_text(encoding='utf-8'))
    keys=[n.removeprefix('scenario/').removesuffix('.ks') for n in (CHAPTERS if chapters is None else chapters)]
    if missing:=[key for key in keys if key not in all_units]:
        raise RuntimeError('Content scope has no reader metadata: '+repr(missing))
    return {key:all_units[key] for key in keys}

def scoped_reader_files(chapters=None):
    from build_qlie_effect_assets import tjs
    units=reader_units_for_scope(chapters)
    data=json.loads((ROOT/'build/reader-contract.json').read_text(encoding='utf-8'))['layout']
    data['scenes']={k:v for k,v in data['scenes'].items() if k in units}
    if any(not v['background'] for v in data['scenes'].values()):raise RuntimeError('Selected scene-menu background unresolved')
    def text_hash(text):
        h=0
        for c in text:h=(h*33+ord(c))&0x7fffffff
        return h
    data['expected_text_hashes']={k:[text_hash(e['text']) for e in entries] for k,entries in units.items()}
    result={'system/qlie_reader_data.tjs':('global.QReaderData='+tjs(data)+';\n').encode('utf-8')}
    if CONTENT_SCOPE.get('kind')=='full-content':
        counts={k:len(v) for k,v in units.items()};paths={}
        for key,entries in units.items():
            path='system/reader/'+hashlib.sha256(key.encode('utf8')).hexdigest()[:20]+'.tjs';paths[key]=path
            result[path]=('global.QReaderUnits['+tjs(key)+']='+tjs(entries)+';\n').encode('utf8')
        result['system/qlie_reader_units.tjs']=('global.QReaderUnits=%[];global.QReaderCounts='+tjs(counts)+';global.QReaderPaths='+tjs(paths)+';global.QReaderUnitCache=[];\n').encode('utf8')
    else:result['system/qlie_reader_units.tjs']=('global.QReaderUnits='+tjs(units)+';\n').encode('utf-8')
    return result

def chapter_resource_paths(chapter):
    references=set(re.findall(r'storage="([^"\n]+)"',chapter))
    references.update(re.findall(r'QReader\.playVoice\("([^"\n]+)"\)',chapter))
    references.update(re.findall(r'"(?:file|storage|rep[0-3])"\s*=>\s*"((?:data\d+|dpng_fixed)/[^"\n]+)"',chapter))
    return sorted(n for n in references if not n.endswith('.ks'))


def end_script():
    return "*MAIN\n[eval exp='global.QScenes.complete();global.QTitle.open(false);']\n[s]\n".encode('utf8')


def block(tag, data):
    return tag + struct.pack("<Q", len(data)) + data


def write_xp3(destination, files):
    """Unencrypted XP3 v1 with raw segments and a compressed index."""
    entries = []
    with destination.open("wb") as out:
        out.write(b"XP3\r\n \n\x1a\x8bg\x01" + b"\0" * 8)
        for name, content in sorted(files.items()):
            offset = out.tell()
            out.write(content)
            encoded = name.encode("utf-16-le")
            info = struct.pack("<IQQH", 0, len(content), len(content), len(encoded) // 2) + encoded
            segment = struct.pack("<IQQQ", 0, offset, len(content), len(content))
            checksum = struct.pack("<I", zlib.adler32(content) & 0xffffffff)
            entries.append(block(b"File", block(b"info", info) + block(b"segm", segment)
                                 + block(b"adlr", checksum)))
        index_offset = out.tell()
        index = b"".join(entries)
        packed = zlib.compress(index, 9)
        out.write(struct.pack("<BQQ", 1, len(packed), len(index)) + packed)
        out.seek(11)
        out.write(struct.pack("<Q", index_offset))


def main(require_host_checks=False):
    if require_host_checks:
        from fidelity_workflow import editable_inputs
        receipt_path=PROJECT/'host-verified-inputs.json'
        if not receipt_path.exists():raise RuntimeError('Run fidelity_workflow.py host or candidate before packaging')
        receipt=json.loads(receipt_path.read_text(encoding='utf-8'))
        if not receipt.get('ok') or receipt['inputs']!=editable_inputs():raise RuntimeError('Host-verified source inputs are stale')
    for name in ['qlie_faces.ks','qlie_reader.ks','qlie_save_state.ks','qlie_transitions.ks','qlie_choice.ks','qlie_scene_menu.ks','qlie_images.ks','qlie_actors.ks','qlie_effects.ks']:
        if (ROOT/'krkr/system'/name).read_bytes()!=(PC_DATA/'system'/name).read_bytes():
            raise RuntimeError('Runtime module is stale; run stage_run.py: '+name)
    for chapter in CHAPTERS:
        if (ROOT/'krkr'/chapter).read_bytes()!=(PC_DATA/chapter).read_bytes():
            raise RuntimeError('Runtime scenario is stale: '+chapter)
    if (ROOT/'krkr/system/source_config.ks').read_bytes()!=(PC_DATA/'system/config.ks').read_bytes():
        raise RuntimeError('Runtime settings are stale')
    files = {}
    for folder in ("system", "image", "rule", "others", "sound"):
        path = PC_DATA / folder
        if not path.is_dir():
            continue
        for base, dirs, names in os.walk(path, followlinks=False):
            dirs[:] = [d for d in dirs if not (Path(base) / d).is_junction()]
            for name in names:
                p = Path(base) / name
                # Retired handmade config drawings are not used by the new
                # renderer. Keep their source history, omit them from APK.
                if folder == "image" and name.startswith("cfg_"):continue
                files[p.relative_to(PC_DATA).as_posix()] = p.read_bytes()
    for relative in (*CHAPTERS, "scenario/ui_init.ks"):
        files[relative] = (PC_DATA / relative).read_bytes()
    # The host stages all-story reader data; package only this content scope.
    files.update(scoped_reader_files())
    startup = (PC_DATA / "startup.tjs").read_text(encoding="utf-8")
    startup = startup.replace('Plugins.link("KAGParser.dll");', 'Plugins.link("KAGParserEx.dll");')
    startup = startup.replace('Plugins.link("menu.dll");',
                              'Scripts.execStorage("system/android_menu_state.tjs");')
    files["system/android_menu_state.tjs"] = (ROOT / "android/probe/kag_menu_state.tjs").read_bytes()
    main_window = files["system/MainWindow.tjs"].decode("utf-8")
    main_window = main_window.replace('class KAGWindow extends Window\n{',
                                      'class KAGWindow extends Window\n{\n    var menu;')
    main_window = main_window.replace('super.Window();', 'super.Window();\n        menu = new MenuItem(this);', 1)
    if 'var menu;' not in main_window:
        raise RuntimeError("KAGWindow menu compatibility patch did not match")
    files["system/MainWindow.tjs"] = main_window.encode("utf-8")
    startup = ('// Android compatibility probe; PC baseline is unchanged.\n'
               'global.TsukiTouchInput=true;\nSystem.drawThreadNum=4;\n'
               'Debug.logLocation = System.dataPath;\nDebug.startLogToFile();\n'
               'Debug.message("TSUKI_FONT lazy fonts.json");\n' + startup)
    files["startup.tjs"] = startup.encode("utf-8")
    files["fonts/simhei.ttf"] = Path(r"C:\Windows\Fonts\simhei.ttf").read_bytes()
    files["fonts/simsun.ttc"]=Path(r'C:\Windows\Fonts\simsun.ttc').read_bytes()
    files["fonts/msyh.ttc"]=Path(r'C:\Windows\Fonts\msyh.ttc').read_bytes()
    files["fonts.json"] = json.dumps({"fonts": [{"file": "fonts/simhei.ttf", "family": "SimHei"}]},
                                      ensure_ascii=False).encode("utf-8")
    files['fonts.json']=json.dumps({'fonts':[{'file':'fonts/'+f,'family':n} for f,n in [('simhei.ttf','SimHei'),('simsun.ttc','SimSun'),('msyh.ttc','Microsoft YaHei')]]},ensure_ascii=False).encode('utf-8')
    first = (PC_DATA / "scenario/first.ks").read_text(encoding="utf-8")
    first = first.replace('[loadplugin module="wuvorbis.dll"]',
                          '; Android engine contains the Vorbis decoder natively.')
    first = first.replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]',
                          '[if exp="System.getArgument(\'-tsuki-checks\')==\'1\'"]\n'
                          '[jump storage="scenario/android_checks.ks" target="*MAIN"]\n[endif]\n'
                          f'[call storage="{CHAPTER}" target="*MAIN"]')
    files["scenario/first.ks"] = first.encode("utf-8")
    files["scenario/android_checks.ks"] = (ROOT / "android/probe/android_checks.ks").read_bytes()
    files["scenario/reader_diagnostics.ks"]=(ROOT/'android/probe/reader_diagnostics.ks').read_bytes()
    files["scenario/log_scroll_diagnostics.ks"]=(ROOT/'android/probe/log_scroll_diagnostics.ks').read_bytes()
    files["video/op1.ogv"] = Path(r"D:\Game\近月少女的礼仪\近月少女的礼仪\GameData\movie\op1.ogv").read_bytes()
    files[END_BOUNDARY] = end_script()

    missing = []
    # Literal KAG storage arguments cover this chapter's graphics, voices,
    # effects and music. System assets are already included above.
    chapter = '\n'.join(files[p].decode("utf-8") for p in CHAPTERS)
    for relative in chapter_resource_paths(chapter):
        p = PC_DATA / relative
        if not p.is_file():missing.append(relative)
        else:files[relative] = p.read_bytes()
    # UI voice-preview samples, when referenced by literal path.
    for content in tuple(files.values()):
        if len(content) > 500_000:
            continue
        try:
            text = content.decode("utf-8")
        except UnicodeDecodeError:
            continue
        for relative in re.findall(r'["\']((?:data\d+|dpng_fixed)/[^"\'\n]+\.(?:ogg|png|jpg))["\']', text):
            p = PC_DATA / relative
            if p.is_file():
                files[relative] = p.read_bytes()
    if missing:
        raise RuntimeError("Chapter assets unresolved: " + json.dumps(missing, ensure_ascii=False))
    from portable_scripts import encode_unicode_scripts
    encoded_scripts=encode_unicode_scripts(files)
    # A full build must implement every original scene; the probe scope is
    # deliberately explicit and does not silently substitute missing resources.
    app_config=json.loads((ROOT/'android/probe/app-config.json').read_text(encoding='utf-8'))
    manifest = {
        "version":app_config['versionName'],"versionCode":app_config['versionCode'],
        "game_id": "tsukiotome-cn", "kind": "compatibility-probe", "schema": 1,
        "chapter": CHAPTER, "chapters": CHAPTERS, "engine_api_target": 36,
        "pc_reference": "近月少女的礼仪_v1.0.exe", "quality": "Original source assets; embedded logo decoded to frames at its original frame rate; other OGG bytes retained",
        "generated_script_encoding":"UTF-16LE with BOM; Unicode codepoints preserved", "encoded_script_files":encoded_scripts,
        "known_limits": ["Only chapters declared in content-scope.json are included", "Current PC port behavior is not fully equivalent",
                         "Quality/interlace and full unlock/font/frame flows remain incomplete",
                         "Source Log, Auto, character voices and most settings are connected; full font/frame dialog options and some UI animation remain incomplete",
                         "Interface designs/system voices support their initial default only; complete unlock flows remain unfinished",
                         "Native choice hover/enter animation, scene-menu fades/summary and all original save-history integration remain partial",
                         "Scene auto-save writes slot101; its original load-list presentation is not yet implemented",
                         "BG1-4 share retained transforms; ABMP per-key generators and some 3D/ordered effects remain incomplete",
                         "Original OP is included as a separate, unverified codec test",
                         "Android runtime/device verification pending"],
        "files": {name: {"bytes": len(data), "sha256": hashlib.sha256(data).hexdigest()}
                  for name, data in sorted(files.items())}}
    files["android-probe-manifest.json"] = json.dumps(manifest, ensure_ascii=False, indent=2).encode("utf-8")
    (PROJECT/'probe-content-manifest.json').write_bytes(files["android-probe-manifest.json"])
    archive = PROJECT / "archive/data.xp3"
    archive.parent.mkdir(parents=True, exist_ok=True)
    write_xp3(archive, files)
    with archive.open("rb") as f:
        archive_hash = hashlib.file_digest(f, "sha256").hexdigest()
    report = {"file": str(archive), "bytes": archive.stat().st_size, "file_count": len(files),
              "sha256": archive_hash,
              "missing_assets": missing, "probe_scope": CHAPTERS, "end_boundary":END_BOUNDARY,"android_run_verified": False}
    (PROJECT / "probe-assets.json").write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps(report, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    parser=argparse.ArgumentParser();parser.add_argument('--require-host-checks',action='store_true')
    main(parser.parse_args().require_host_checks)
