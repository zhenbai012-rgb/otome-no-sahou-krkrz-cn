import hashlib,json,re,sys,zipfile
from pathlib import Path
from PIL import Image
import numpy as np
AUDIT=Path(r"D:/Projects/tsuki-otome/tsuki-krkr-audit")
WORK=AUDIT/"r018-work"
OUT=WORK/"evidence"
OUT.mkdir(exist_ok=True)
def sha(p):return hashlib.file_digest(open(p,'rb'),'sha256').hexdigest()
def log(case):return (WORK/"run"/case/"stdout.txt").read_bytes().decode('cp932',errors='replace')
def results(case):
    out={}
    for line in log(case).splitlines():
        m=re.search(r'R018RESULT ([^=]+)=(.*)$',line)
        if m:out[m.group(1)]=m.group(2)
    return out
# system voice
matrix=results('sysvoice2')
persist=results('sysvoice_read')
negative=results('sysvoice-neg')
passes=[k for k in matrix if k.startswith('PASS_')]
fails=[k for k in matrix if k.startswith('FAIL_')]
matrix_lines={k:v for k,v in matrix.items() if k.startswith('matrix_') or k.startswith('role_') or k.startswith('random_') or k in ('cfgclose_samples','stop250_samples','late_fade','real_config_open_voice')}
# title cadence
def cadence(case):
    logtxt=log(case)
    csv=[l.split('tick_csv=',1)[1].strip() for l in logtxt.splitlines() if 'tick_csv=' in l][0]
    ts=[int(x) for x in csv.split(',') if x]
    gaps=[ts[i]-ts[i-1] for i in range(1,len(ts))]
    s=sorted(gaps)
    def pct(p):return s[min(len(s)-1,int(len(s)*p))]
    return dict(ticks=len(ts),duration_ms=ts[-1]-ts[0],mean_hz=(len(ts)-1)*1000/(ts[-1]-ts[0]),
                p50_ms=pct(.5),p95_ms=pct(.95),max_ms=max(gaps),min_ms=min(gaps),gaps=gaps,timestamps=ts,
                interval=float([l.split('interval=',1)[1] for l in logtxt.splitlines() if 'R018RESULT interval=' in l][0]))
new=cadence('title-new');old=cadence('title-old')
(WORK/"evidence"/"title_tick_intervals.csv").write_text(
    "sequence,new_ms,old_ms\n"+ "\n".join(f"{i},{new['gaps'][i] if i<len(new['gaps']) else ''},{old['gaps'][i] if i<len(old['gaps']) else ''}" for i in range(max(len(new['gaps']),len(old['gaps'])))),
    encoding="utf8")
# RGBA
def load(c,t):return np.array(Image.open(WORK/"run"/c/f"px_{t}.bmp").convert('RGBA'))
rgba={}
for t in ['0','500','1500','3500','5200','6000']:
    a=load('seed-new',t);b=load('seed-old',t);d=np.abs(a.astype(int)-b.astype(int))
    rgba[t]=dict(diff_pixels=int((d.sum(axis=2)>0).sum()),max_channel=int(d.max()),
                 new_sha=hashlib.sha256(a.tobytes()).hexdigest(),old_sha=hashlib.sha256(b.tobytes()).hexdigest(),
                 size=[int(a.shape[1]),int(a.shape[0])])
# packaged patch binding
z=zipfile.ZipFile(r"E:/tsuki-r018-20261126-1/TsukiOtome-Android-0.3.3-r018-Upgrade.apk")
sys.path.insert(0,str(AUDIT/"pipeline"))
from xp3_reader import XP3Reader
r=XP3Reader(z.read('assets/tsuki/part00.bin'))
bind={}
for name,p in [('system/qlie_title.ks',AUDIT/'krkr/system/qlie_title.ks'),
               ('system/source_config.ks',AUDIT/'krkr/system/source_config.ks'),
               ('system/config.ks',AUDIT/'krkr/system/source_config.ks'),
               ('system/qlie_routes.ks',AUDIT/'krkr/system/qlie_routes.ks'),
               ('system/qlie_sysvoice.ks',AUDIT/'krkr/system/qlie_sysvoice.ks'),
               ('system/qlie_sysvoice_data.tjs',AUDIT/'krkr/system/qlie_sysvoice_data.tjs'),
               ('system/saveload.ks',AUDIT/'r018-work/out/gen_sys/saveload.ks')]:
    raw=r.read(name)
    if name=='system/saveload.ks':
        bind[name]=raw.decode('utf-16')==p.read_text(encoding='utf-8',newline='')
    else:
        src=open(p,encoding='utf-8-sig',newline='').read();bind[name]=raw==b'\xff\xfe'+src.encode('utf-16-le')
ev=dict(
 schema="R018-evidence-1",
 provider=dict(provider="deepseek-harness",driver="acpRegistry",requested_model=["qw","deepseek-v4.1-flash-1017"],executed_model="unknown"),
 task=dict(path="docs/t3-collab/R018-task-dsh-2026-11-26.md",sha256=sha(AUDIT/"docs/t3-collab/R018-task-dsh-2026-11-26.md"),commit="d647d06"),
 source_baseline="b681ce2",production_commit="b662079",
 systemvoice=dict(passed=len(passes),failed=len(fails),reported_fail=int(matrix.get('fail',-1)),fail_keys=fails,
                  matrix=matrix_lines,persist=persist,negative=negative,
                  log=str(WORK/"run/sysvoice2/stdout.txt"),
                  persist_log=str(WORK/"run/sysvoice_read/stdout.txt"),
                  negative_log=str(WORK/"run/sysvoice-neg/stdout.txt")),
 title=dict(new=cadence('title-new'),old=cadence('title-old'),rgba=rgba,
            cadence_csv=str(WORK/"evidence/title_tick_intervals.csv"),
            logs=[str(WORK/"run/title-new/stdout.txt"),str(WORK/"run/title-old/stdout.txt")],
            pixel_logs=[str(WORK/"run/seed-new/stdout.txt"),str(WORK/"run/seed-old/stdout.txt")]),
 patch=json.loads((WORK/"out/R018-patch.json").read_text(encoding='utf8')),
 apk=json.loads(Path(r"E:/tsuki-r018-20261126-1/apk-validation.json").read_text(encoding='utf8')),
 packaged_source_binding=bind,
 data_dependency=dict(bytes=4206065114,sha256="b38d8cd70aa06348afb3bb08c77aee749537aca6581a96a84420a51636bb6f56",
                      reuse_only=True,parts=[]),
 voice_files={n:dict(bytes=r.files[n]['size'],sha256=hashlib.sha256(r.read(n)).hexdigest()) for n in r.files if n.startswith('data7/ボイス/')},
 android_device_verified=False,
)
(OUT/"R018-evidence.json").write_text(json.dumps(ev,ensure_ascii=False,indent=2),encoding='utf8')
print(json.dumps(dict(passes=len(passes),fails=fails,new_hz=new['mean_hz'],old_hz=old['mean_hz'],
                      rgba_ok=all(v['diff_pixels']==0 for v in rgba.values()),binding=bind,
                      apk=ev['apk']['sha256'],patch=ev['patch']['patch']['sha256'],
                      log=str(WORK/"run/sysvoice2/stdout.txt")),ensure_ascii=False,indent=2))