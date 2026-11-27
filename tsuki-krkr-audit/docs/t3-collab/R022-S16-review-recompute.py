"""S16 consumer pixels, snapshot-owned provider and exact hotspot predicate."""
import hashlib,json,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab'
CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual'
OUT=ROOT/'.local/r022s16-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S16-artifacts.json').read_text(encoding='utf-8'))
FIX=json.loads((DOC/'R022-S16-gpt-fix.json').read_text(encoding='utf-8'))
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def run(cmd,name,cwd=ROOT):
    p=subprocess.run([str(x) for x in cmd],cwd=cwd,capture_output=True)
    (OUT/(name+'.log')).write_bytes(p.stdout+p.stderr)
    assert p.returncode==0,(name,p.stderr[-1200:])
    return p.stdout.decode(errors='replace')
scratch=OUT/'patch-replay';scratch.mkdir(exist_ok=True)
for f in ART['production']['files']:
    p=scratch/f['name'];p.parent.mkdir(parents=True,exist_ok=True)
    if f['before']:p.write_bytes(Path(f['before']['path']).read_bytes())
    elif p.exists():p.unlink()
for rev in (False,True):
    run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R'] if rev else []),ART['production']['patch']['path']],'child-'+str(rev),scratch)
    for f in ART['production']['files']:
        x=f['before' if rev else 'after'];p=scratch/f['name'];assert (sha(p)==x['sha256']) if x else not p.exists()
# Child patch was cumulative from S12; replay corrected incremental from S13.
(scratch/'sdl3/visual/SDLOGLDrawDevice.cpp').write_bytes((OUT/'actual-parent/sdl3/visual/SDLOGLDrawDevice.cpp').read_bytes())
for rev in (False,True):
    run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R'] if rev else []),DOC/'R022-S16-corrected-incremental.patch'],'incremental-'+str(rev),scratch)
    if not rev:
        for f in ART['production']['files']:assert sha(scratch/f['name'])==f['after']['sha256']
for f in FIX['files']:
    p=scratch/f['name'];p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(Path(f['candidate_snapshot']).read_bytes())
for rev in (False,True):
    run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R'] if rev else []),DOC/'R022-S16-gpt-consumer-safety.patch'],'parent-'+str(rev),scratch)
    for f in FIX['files']:assert sha(scratch/f['name'])==f['before_sha256' if rev else 'after_sha256']
src=Path(ART['host']['harness']['path']).read_text(encoding='utf-8')
owned=r'''
class OwnedResolver:public TsukiTitleGpu::RootFrameSourceResolver{
public:const TsukiTitleGpuFrame::BitmapProvider*Resolve(const TsukiTitleGpu::RootPrimitive&p)override{
return static_cast<const PitchedBitmap*>(p.source_snapshot.get());}};
'''
src=src.replace('int main(int argc, char **argv)',owned+'\nint main(int argc, char **argv)')
src=src.replace('std::shared_ptr<int> meta = std::make_shared<int>(1);','auto meta = std::make_shared<PitchedBitmap>(src,320,true);std::weak_ptr<PitchedBitmap> weak=meta;')
src=src.replace('HostResolver resolver;','OwnedResolver resolver;').replace('    resolver.Map[&bm] = &bm;','')
src=src.replace('MakeCopy(target, &bm, meta,','MakeCopy(target, meta.get(), meta,').replace('MakeBlt(target, &bm, meta,','MakeBlt(target, meta.get(), meta,')
src=src.replace('    int failures = 0;','    meta.reset();\n    int failures = 0;')
src=src.replace('    if (!UploadSurface(r, W, H, bg.bgra)) return 3;','    if (!UploadSurface(r, W, H, bg.bgra)) return 3;\n    r.SessionValid=true; // test explicitly seeded the entire surface above')
extra=r'''
    TsukiTitleGpu::RootCaptureLedger multi;multi.Begin(17);
    multi.Add(MakeFill(target,8,7,29,19,0x00123456u));multi.Add(MakeFill(other_target,8,7,29,19,0x00123456u));
    bool reject_multi=rejected(multi,target);
    TsukiTitleGpu::RootCaptureLedger typ;typ.Begin(18);auto snap=weak.lock();
    auto badtype=MakeBlt(target,snap.get(),snap,14,10,37,23,6,5,128);badtype.target_type=1;
    typ.Add(badtype);bool reject_type=rejected(typ,target);typ.Clear();badtype.source_snapshot.reset();snap.reset();
    bool saved=r.SessionValid;r.SessionValid=false;bool reject_uninit=rejected(ledger,target);r.SessionValid=saved;
    bool held=!weak.expired();ledger.Clear();bool released=weak.expired();
    if(!reject_multi||!reject_type||!reject_uninit||!held||!released)++failures;
    std::printf("GPT_EXTRA multi=%d type=%d uninit=%d held=%d released=%d\n",int(reject_multi),int(reject_type),int(reject_uninit),int(held),int(released));
'''
src=src.replace('    r.Release();',extra+'\n    r.Release();')
cpp=OUT/'review.cpp';cpp.write_text(src,encoding='utf-8')
incs=['-I'+str(p) for p in (V,V/'gl',CORE/'common/base',CORE/'common/tjs2')]
run(['gcc','-O2','-std=c11','-c',V/'tvpgl.c',*incs,'-I'+str(CORE/'common'),'-o',OUT/'tvpgl.o'],'tables-build')
run(['g++','-O2','-std=c++17','-DTSUKI_TITLE_GL_DESKTOP','-o',OUT/'review.exe',cpp,OUT/'tvpgl.o',*incs,'-lopengl32','-lgdi32','-luser32','-lm'],'host-build')
log=run([OUT/'review.exe','--src',ROOT/'tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp','--out',OUT],'host-run')
assert 'GPT_EXTRA multi=1 type=1 uninit=1 held=1 released=1' in log
a=OUT/'ledger_cpu.rgba';b=OUT/'ledger_gpu.rgba';assert a.read_bytes()==b.read_bytes() and a.stat().st_size==38400
original=ART['host']['ledger'];assert sha(a)==original['cpu']['sha256']==original['gpu']['sha256']
device=(CORE/'sdl3/visual/SDLOGLDrawDevice.cpp').read_text(encoding='utf-8')
start=device.index('            for (const auto &rec : Owner->ActiveProjected)');end=device.index('            if (hotspot) return nullptr;',start)
predicate=device[start:end].replace('Owner->ActiveProjected','records')
code='''#include <vector>\n#include <cstdio>\nstruct Leaf{const void*src;const void*dest;};struct Rec{Leaf leaf;};
bool check(const void*identity,const std::vector<Rec>&records){bool hotspot=false;
'''+predicate+'''return hotspot;}
int main(){int src=1,dst=2;std::vector<Rec>r{{{&src,&dst}}};bool good=check(&dst,r)&&!check(&src,r);std::printf("HOTSPOT_DEST good=%d\\n",int(good));return good?0:1;}'''
p=OUT/'predicate.cpp';p.write_text(code,encoding='utf-8');run(['g++','-std=c++17',p,'-o',OUT/'predicate.exe'],'predicate-build');run([OUT/'predicate.exe'],'predicate-run')
ev={'verdict':'ACCEPT_SINGLE_TARGET_ROOT_CONSUMER_WITH_PARENT_SAFETY_FIXES','raw':{'bytes':38400,'different_bytes':0,'sha256':sha(a)},
    'parent_fixes':FIX,'corrected_incremental_patch_replayed':True,'source_owned_by_ledger_and_released':True,
    'extra_multitarget_type_uninitialized_rejects':True,'actual_hotspot_predicate_uses_dest':True,
    'native_executed':False,'android_verified':False,'performance_accepted':False}
b=DOC/'R022-S16-gpt-build.json'
if b.exists():ev['native_build']=json.loads(b.read_text(encoding='utf-8'))
(DOC/'R022-S16-review-evidence.json').write_text(json.dumps(ev,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'raw_equal':True,'owned_source':True,'extra_rejects':True,'native_executed':False}))
