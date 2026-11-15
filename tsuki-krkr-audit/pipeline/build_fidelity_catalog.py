"""Whole-game source features, text integrity, exact resources and explicit device gates."""
from collections import Counter,defaultdict
import hashlib
import json
from pathlib import Path
import re
import sys

sys.path.insert(0,r'D:/Dev/TsukiAndroid/python-packages')
from fontTools.ttLib import TTFont
from convert_s3 import SRC,OUT,CMD_RE,decode_script,scenario_lines

ROOT=Path(__file__).resolve().parents[1]
DEST=ROOT/'build/fidelity'
BASELINE=ROOT/'workflow/visual-baseline-0.1.7.json'

def sha(p):
    with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()

def main():
    DEST.mkdir(parents=True,exist_ok=True)
    manifest=json.loads((ROOT/'build/all-events/events.json').read_text(encoding='utf-8'))
    groups=defaultdict(lambda:dict(count=0,statuses=Counter(),examples=[]))
    for unit in manifest['units']:
        for e in unit['events']:
            params=e['params'];selector={k:params[k] for k in ('motion','fade','move','texfilter') if k in params}
            signature=json.dumps([unit['driver'],e['name'],sorted(params),selector],ensure_ascii=False,sort_keys=True)
            g=groups[signature];g['count']+=1;g['statuses'][e['status']]+=1
            if len(g['examples'])<3:g['examples'].append(dict(source=unit['source'],line=e['line'],raw=e['raw'],templates=e['templates']))
    features=[]
    for key,g in sorted(groups.items(),key=lambda x:-x[1]['count']):
        driver,command,fields,selector=json.loads(key)
        features.append(dict(driver=driver,command=command,fields=fields,selector=selector,**g))
    raw_counts=Counter();source_hashes={}
    for p in sorted(SRC.rglob('*.s')):
        source_hashes[p.relative_to(ROOT).as_posix()]=sha(p)
        for line in scenario_lines(decode_script(p.read_bytes())):
            if m:=CMD_RE.match(line):raw_counts[m[2]+m[3]]+=1
    reader=json.loads((ROOT/'build/reader-units.json').read_text(encoding='utf-8'))
    errors=[];chars=set();voice_paths=set();hooks=0
    for key,units in reader.items():
        p=OUT/(key+'.ks')
        if not p.is_file():errors.append(dict(script=key,error='missing converted scenario'));continue
        script=p.read_text(encoding='utf-8')
        indices=[int(n) for file,n in re.findall(r'QReader\.unit\("([^"]+)", (\d+)\)',script) if file==key]
        hooks+=len(indices)
        if indices!=list(range(len(units))):errors.append(dict(script=key,error='reader index sequence differs from converted dialogue'))
        for i,e in enumerate(units):
            text=e['name']+e['text']
            if '\ufffd' in text:errors.append(dict(script=key,unit=i,error='replacement character in production text'))
            chars.update(c for c in re.sub(r'\[[^\]]*\]','',text) if ord(c)>=32)
            if e['voice']:voice_paths.add(e['voice'])
    missing_voice=[n for n in sorted(voice_paths) if not (ROOT/'runtime/run/data'/n).is_file()]
    include_targets=Counter(x['target'] for x in manifest['missing_includes'])
    font_path=Path(r'C:/Windows/Fonts/simhei.ttf')
    with TTFont(font_path) as font:cmap=set(font.getBestCmap())
    missing_chars=[dict(character=c,codepoint=f'U+{ord(c):04X}') for c in sorted(chars,key=ord) if ord(c) not in cmap]
    input_audit_path=Path(r'D:/Dev/TsukiAndroid/interaction-audit/result.json')
    input_audit=json.loads(input_audit_path.read_text(encoding='utf-8')) if input_audit_path.exists() else None
    baseline=json.loads(BASELINE.read_text(encoding='utf-8'))
    for file,h in baseline['delivered_artifact_hashes'].items():
        if sha(Path(file))!=h:raise RuntimeError('Accepted visual baseline artifact changed: '+file)
    report=dict(schema=1,scope='whole-source-inventory-not-full-runtime-coverage',
        source_files=len(source_hashes),source_hashes=source_hashes,source_command_counts=dict(raw_counts),
        caret_expanded_calls=sum(g['count'] for g in features),feature_groups=len(features),
        feature_status_counts=manifest['counts'],features=features,
        unresolved_includes=manifest['missing_includes'],
        unresolved_include_targets=dict(include_targets),
        reader=dict(files=len(reader),units=sum(map(len,reader.values())),hooks=hooks,integrity_errors=errors,
                    unique_characters=len(chars),default_font_source=str(font_path),default_font_sha256=sha(font_path),
                    missing_default_font_characters=missing_chars,exact_voice_files=len(voice_paths),missing_exact_voice_paths=missing_voice),
        input_audit=input_audit,baseline=baseline,
        device_gates=dict(visual='user_pass_0.1.7',log='user_fail_question_marks_0.1.7',
                          settings='user_fail_incomplete_controls_0.1.7',auto_voice_wait='user_fail_ON_cuts_voice_0.1.7'),
        whole_game_verified=False,android_functionality_verified=False,
        note='Feature groups share implementations. Source inventory, host checks, Android and whole-route coverage are separate; missing includes and partial commands remain failures/gaps.')
    (DEST/'catalog.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    lines=['# 全量脚本工作目录','','静态扫描，不代表全部分支已执行。按功能组实施和回归，禁止逐句人工修补。','',
        f"- 源脚本：{len(source_hashes)}；展开高层调用：{report['caret_expanded_calls']}；参数/驱动组合：{len(features)}。",
        f"- 阅读单元：{report['reader']['units']}；转换器索引：{hooks}；索引/替换字符错误：{len(errors)}。",
        f"- 待解析include引用：{len(manifest['missing_includes'])}（{len(include_targets)}种目标）；缺默认字形：{len(missing_chars)}；缺精确语音路径：{len(missing_voice)}。",
        '- 0.1.7画面获用户确认；Log/设置/Auto语音等待真机未通过。','',
        '| 驱动/指令 | 次数 | 字段 | 状态统计 |','| --- | --- | --- | --- |']
    for f in features[:160]:lines.append('| '+f['driver']+'/'+f['command']+' | '+str(f['count'])+' | '+','.join(f['fields'])+' | '+str(dict(f['statuses']))+' |')
    (DEST/'全量功能目录.md').write_text('\n'.join(lines)+'\n',encoding='utf-8')
    print(json.dumps(dict(source_files=len(source_hashes),caret_calls=report['caret_expanded_calls'],feature_groups=len(features),
        reader_units=report['reader']['units'],text_integrity_errors=len(errors),missing_includes=len(manifest['missing_includes']),
        missing_default_font_characters=len(missing_chars),missing_voice_paths=len(missing_voice),device_gates=report['device_gates']),ensure_ascii=False))
    if errors or missing_voice or missing_chars:raise SystemExit(1)

if __name__=='__main__':main()
