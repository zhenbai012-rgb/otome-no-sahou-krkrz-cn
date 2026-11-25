"""Index original sentence units, expanded templates and fidelity gaps.

This is a source inventory, not a claim that every listed command is executed
in every branch or that a partial renderer is equivalent to the native engine.
"""
from collections import Counter
import argparse
import csv
import hashlib
import json
from pathlib import Path
import re
from convert_s3 import (CMD_RE,decode_script,scenario_lines,split_params,INCLUDE_DIRS,
                        load_assets,resolve,SRC)
from qlie_templates import expand,include_files,driver

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/prologue-events'

def kind(name):
    if re.fullmatch(r'bg\d+|ef\d+',name) or name in ('effect','textani'):return 'image'
    if re.fullmatch(r'chara\d+',name):return 'chara8e'
    return {'music01':'music'}.get(name,'sound' if re.fullmatch(r'se\d+',name) else name)

def coverage(name,params,assets):
    if name=='bg01':
        unknown=set(params)-{'file','show','clear','x','y','ax','ay','scalex','scaley','align','alignx','aligny','time','move','movepow','alpha','texfilter'}
        if 'file' in params and params['file'].lower()!='none' and not resolve(assets,'img',params['file'])[1]:
            return 'deferred','背景资源或动画容器未接入'
        if unknown:return 'partial','原对象仍有未实现字段：'+','.join(sorted(unknown))
        return 'implemented_subset','二维位置、缩放、锚点、支持的缓动和保留状态已接入；不代表其余对象效果完成'
    if re.fullmatch('bg[234]',name):
        if params.get('file','').lower()=='effect/フラッシュ':return 'implemented_subset','原闪光 ABLayer18 已接入；0.1.3 用户确认时机与形状'
        return 'partial','叠加图层仅部分适配，原容器/优先级/运动仍须继续解析'
    if name in ('effect','ef01','ef02','textani'):
        if params.get('motion','def')!='def':return 'deferred','通用原动画轨道、事件或值银行未播放；不能按动作名猜参数'
        return 'partial','原效果对象初始化/清除；通用播放器未完成'
    if name=='sentence':
        mode=params.get('fade','').split(':')[0]
        if mode=='anime':
            from transition_contract import resolve_anime,animations
            canonical=resolve_anime(params['fade'].split(':')[2]);record=animations()[0][canonical]
            if record['supported']:return 'implemented_subset','原捕获位图分片/裁剪/位置/缩放/alpha轨道与fdi时钟已接入；未覆盖其他容器类型'
            return 'deferred','原动画尚未支持：'+','.join(record['unimplemented'])
        if mode=='mosaic':return 'deferred','原 mosaic 转场尚未实现'
        return 'partial','数字 rule/overlap/cut、原事件表自动换图渐变及autowait已接入；点击/跳过语义和并发规则转场仍待核对'
    if name=='message':return 'partial','文本堆叠与 trans:cls 已修复；show:false 不清屏；完整界面显隐/字体/框体仍待实现'
    if re.fullmatch(r'chara\d+',name):
        supported={'clear','show','hide','base','file0','file1','file2','file3','file4','file5','file6',
                   'x','y','ax','ay','scalex','scaley','align','alignx','aligny','time','move','movepow',
                   'mulcolor','addcolor','alpha','texfilter','pri','addpri'}
        remaining=set(params)-supported
        if remaining:return 'partial','人物二维状态、原底部锚点及颜色时间线已接入；仍待处理：'+','.join(sorted(remaining))
        return 'implemented_subset','原 Chara8e 二维位置/尺度/锚点、原乘加色和时间线；精确资源或动画仍须按实际调用核对'
    if name=='face':return 'deferred','原表情小窗仍为空兼容实现'
    if name=='camera':return 'partial','仅部分相机指令映射；原发生器、周期和变换仍未完整还原'
    if re.fullmatch(r'se\d+',name) or name=='music01':return 'partial','资源已接入，原音量/延迟/循环/淡化及等待语义须继续核对'
    if name=='include':return 'expanded','递归记录实际 include 文件；不把调用点省略为已完成'
    return 'review','此命令保留原始数据，尚需单独核对'

def main():
    global OUT
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--scope',choices=['prologue','all','expansion'],default='prologue')
    args=parser.parse_args()
    if args.scope=='all':OUT=ROOT/'build/all-events'
    if args.scope=='expansion':OUT=ROOT/'build/expansion-events'
    OUT.mkdir(parents=True,exist_ok=True)
    assets=load_assets();units=[];sources={};missing_includes=[]
    def read(path,parent=None,depth=0,flavor=None):
        if depth>8:raise ValueError('Include recursion exceeded')
        sources[path.relative_to(ROOT).as_posix()]=hashlib.sha256(path.read_bytes()).hexdigest()
        text=decode_script(path.read_bytes());flavor=flavor or driver(text);includes=include_files(flavor)
        lines=scenario_lines(text);block=[]
        def flush():
            if not block:return
            events=[];texts=[];children=[]
            for n,line in block:
                m=CMD_RE.match(line)
                if m and m[2]=='^':
                    name,rest=m[3],m[4];expanded,refs=expand(kind(name),rest,flavor)
                    params,flags,pos=split_params(expanded)
                    status,note=coverage(name,params,assets)
                    event=dict(line=n,name=name,raw=line,expanded=expanded,params=params,
                               templates=refs,status=status,note=note)
                    events.append(event)
                    if name=='include':
                        target=pos[0] if pos else rest
                        from cleanup_contract import canonical
                        original=canonical(target)
                        if original is not None:target=original
                        if target.lower() in includes:children.append((includes[target.lower()],n))
                        else:missing_includes.append(dict(source=str(path.relative_to(ROOT)),line=n,target=target))
                elif not line.strip().startswith(('\\','@',';','％')):texts.append(line)
            if events or texts:
                unit=dict(id=len(units)+1,source=path.relative_to(ROOT).as_posix(),begin=block[0][0],
                          end=block[-1][0],text='\n'.join(texts),events=events,parent=parent,driver=flavor)
                units.append(unit)
                for child,n in children:read(child,dict(unit=unit['id'],source=unit['source'],line=n),depth+1,flavor)
            block.clear()
        for n,line in enumerate(lines,1):
            if line.strip():block.append((n,line))
            else:flush()
        flush()
    entries=sorted(SRC.rglob('*.s')) if args.scope=='all' else [ROOT/f'scenario_cn/本編/c00_01{p}.s' for p in 'abc']
    if args.scope=='expansion':
        scope=json.loads((ROOT/'android/probe/content-scope.json').read_text(encoding='utf8'))
        entries=[SRC/n.removeprefix('scenario/').replace('.ks','.s') for n in scope['added_chapters']]
    for path in entries:read(path)
    counts=Counter(e['status'] for u in units for e in u['events'])
    report=dict(schema=1,scope=args.scope,entry_files=len(entries),basis='Original Chinese script + recursively expanded original include/template definitions',
                note='Static call inventory. Branch execution, timing equivalence and Android device validation are separate.',
                sources=sources,counts=dict(counts),missing_includes=missing_includes,units=units,full_fidelity_verified=False,
                runtime_hook_contract='build/scene-contract.json',
                runtime_hook_note='Imo_EventHook_Image/Chara8e + Imo_ApplyFadeEvent select source-table priority when no explicit sentence parameters; resource preparation precedes a common p4 clock. These implicit fades are not additional caret calls in the count.')
    (OUT/'events.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    with (OUT/'events.tsv').open('w',encoding='utf-8-sig',newline='') as f:
        w=csv.writer(f,delimiter='\t');w.writerow(['unit','source','line','text','command','expanded','status','note'])
        for u in units:
            for e in u['events']:w.writerow([u['id'],u['source'],e['line'],u['text'],e['raw'],e['expanded'],e['status'],e['note']])
    index=['# 序章原代码事件索引','','按原中文脚本和 include 展开，截图不参与判断。每行对应一个原始调用；详细参数和模板定义来源见 events.json。此静态清单不证明所有分支都执行或已完整还原。','',
           '| 显示单元 | 原文件:行 | 同单元文字（节选） | 展开后的原指令 | 实现状态 |','| --- | --- | --- | --- | --- |']
    pending=['# 序章仍待实现或核对的原调用','','以下调用均从原文件提取，未以截图是否看得见为筛选标准。空宏、计数成功、无异常均不构成还原证明。','']
    for u in units:
        for e in u['events']:
            text=u['text'].replace('|','／').replace('\n',' ')[:42]
            expanded=(e['name']+','+e['expanded']).replace('|','／')
            index.append(f"| {u['id']} | {u['source']}:{e['line']} | {text} | {expanded} | {e['status']} |")
            if e['status'] in ('deferred','partial','review'):
                pending.append(f"- {u['source']}:{e['line']} · 单元 {u['id']} · `{e['name']},{e['expanded']}`：{e['note']}")
    (OUT/'事件索引.md').write_text('\n'.join(index)+'\n',encoding='utf-8')
    (OUT/'未完成调用.md').write_text('\n'.join(pending)+'\n',encoding='utf-8')
    print(json.dumps(dict(scope=args.scope,files=len(entries),units=len(units),events=sum(counts.values()),statuses=dict(counts),missing_includes=len(missing_includes)),ensure_ascii=False))

if __name__=='__main__':main()
