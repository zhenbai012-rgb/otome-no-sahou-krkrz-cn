"""Lex KAG attributes and compile every unique generated expression in native TJS."""
import json,re,shutil,subprocess,uuid
from pathlib import Path
from full_payload import collect,thin_host,ROOT
from host_process import write_split_test_xp3,wait_engine
from portable_scripts import encode_unicode_scripts
from build_qlie_effect_assets import tjs
WORK=Path('D:/Dev/TsukiAndroid/full-expression-contract')
def expressions(files):
    unique={};sites=0
    for name,raw in files.items():
        if not name.startswith('scenario/') or not name.endswith('.ks'):continue
        text=raw.decode('utf16')
        for line_no,line in enumerate(text.splitlines(),1):
            m=re.match(r'^\[(eval|if|elsif) exp=([\'\"])',line)
            if not m:continue
            quote=m[2];at=m.end();chars=[]
            while at<len(line):
                ch=line[at];at+=1
                if ch=='`':
                    if at==len(line):raise ValueError((name,line_no,'trailing KAG escape'))
                    chars.append(line[at]);at+=1
                elif ch==quote:break
                else:chars.append(ch)
            if line[at:].strip()!=']':raise ValueError((name,line_no,'KAG attribute delimiter',line))
            exp=''.join(chars);unique.setdefault(exp,dict(file=name,line=line_no,tag=m[1],expression=exp));sites+=1
    return sites,list(unique.values())
def main():
    payload=collect();sites,rows=expressions(payload);files=thin_host(payload,prelude='global.TsukiSkipTitle=true;\n')
    first=files['scenario/first.ks'].decode('utf16').replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[s]');files['scenario/first.ks']=first.encode('utf8')
    files['system/full_expression_audit.tjs']=('global.FullExpressions='+tjs(rows)+';\n').encode('utf8')
    files['AfterInit.tjs']=r'''kag.visible=false;global.FXAudit=%[at:0,ready:false];
global.FXAudit.tick=function(){var q=global.FXAudit;if(typeof global.QMedia=="undefined")return;if(!q.ready){global.Scripts.execStorage("system/full_expression_audit.tjs");q.ready=true;}
for(var n=0;n<200 && q.at<global.FullExpressions.count;n++,q.at++){var r=global.FullExpressions[q.at];try{var compiled=global.Scripts.eval("(function(){"+r.expression+";})");}catch(e){global.Debug.message("EXPR_FAIL "+r.file+":"+r.line+" "+r.expression);global.System.exit();return;}}
if(q.at==global.FullExpressions.count){global.Debug.message("EXPR_PASS count="+q.at);global.System.exit();}};
global.FXAudit.timer=new Timer(global.FXAudit.tick,"");global.FXAudit.timer.interval=10;global.FXAudit.timer.enabled=true;
'''.encode('utf8');encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir();exe=run/'full-expression.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_split_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,180)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace');result=dict(ok='EXPR_PASS' in log and 'EXPR_FAIL' not in log,expression_sites=sites,unique_expressions=len(rows),run=str(run),syntax_only=True,host_audio_muted=True)
    (WORK/'result.json').write_text(json.dumps(result,indent=2),encoding='utf8');print(log[-1800:]);print(result);assert result['ok']
if __name__=='__main__':main()
