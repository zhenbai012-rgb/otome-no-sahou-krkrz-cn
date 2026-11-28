"""Registry plan reuse, real-sized stripe count, extracted device Begin/End."""
import json,hashlib,difflib,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab';CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual';OUT=ROOT/'.local/r022s23-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S23-artifacts.json').read_text('utf-8'))
def sha(b):return hashlib.sha256(b).hexdigest()
def run(cmd,name,cwd=ROOT):
 p=subprocess.run([str(x)for x in cmd],cwd=cwd,capture_output=True);(OUT/(name+'.log')).write_bytes(p.stdout+p.stderr);assert p.returncode==0,(name,p.stderr[-1200:]);return p.stdout.decode(errors='replace')
scratch=OUT/'patch-replay';scratch.mkdir(exist_ok=True)
for f in ART['production']['files']:
 b=Path(f['before']['path']).read_bytes();assert sha(b)==f['before']['sha256'];p=scratch/f['name'];p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b)
for rev in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R']if rev else[]),ART['production']['patch']['path']],f'child-{rev}',scratch)
 for f in ART['production']['files']:assert sha((scratch/f['name']).read_bytes())==f['before'if rev else'after']['sha256']
fixpath=DOC/'R022-S23-gpt-plan-reuse.patch'
if not fixpath.exists():
 for f in ART['native_build']['objects']+[ART['native_build']['so']]:assert sha(Path(f['path']).read_bytes())==f['sha256']
 patches=[];fixes=[]
 for f in ART['production']['files']:
  p=CORE/f['name'];before=p.read_bytes();assert sha(before)==f['after']['sha256'];snap=OUT/(p.name+'.candidate');snap.write_bytes(before);s=before.decode().replace('\r\n','\n')
  if p.name=='tsuki_title_root_capture.h':
   s=s.replace('static const int kMaxSegments = 16;','static const int kMaxSegments = 128; // 720/8 = 90 ordinary full-height strips')
   s=s.replace('        if (!segment.target || segment.target_w <= 0','        if (segment.target_type != 1 || !segment.target || segment.target_w <= 0')
   s=s.replace('static const int kMaxSpans = 16;','static const int kMaxSpans = RootSegmentRegistry::kMaxSegments;')
   s=s.replace('void Clear() { Valid = false; SpanCount = 0; }','void Clear() { Valid = false; SpanCount = 0; for (auto &span : Spans) span = RootSegmentSpan{}; }')
  else:
   start=s.index('    bool BeginRootTargetSegment(');end=s.index('    void EndRootTargetSegment()',start);part=s[start:end]
   old='''                               target_type))
            return false;''';assert old in part
   part=part.replace(old,'''                               target_type))
        {
            RootLedger.MarkIncomplete("target segment push rejected");
            Stats.capture_incomplete++;
            return false;
        }''');s=s[:start]+part+s[end:]
  after=s.replace('\n','\r\n').encode()if b'\r\n'in before else s.encode();p.write_bytes(after);patches.extend(difflib.unified_diff(before.decode().splitlines(True),after.decode().splitlines(True),'a/'+f['name'],'b/'+f['name'],n=0));fixes.append({'name':f['name'],'snapshot':str(snap),'before_sha256':sha(before),'after_sha256':sha(after)})
 fixpath.write_bytes(''.join(patches).encode());(DOC/'R022-S23-gpt-fix.json').write_text(json.dumps({'files':fixes},indent=2)+'\n','utf-8')
fixes=json.loads((DOC/'R022-S23-gpt-fix.json').read_text('utf-8'))['files']
for f in fixes:(scratch/f['name']).write_bytes(Path(f['snapshot']).read_bytes())
for rev in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R']if rev else[]),fixpath],f'fix-{rev}',scratch)
 for f in fixes:assert sha((scratch/f['name']).read_bytes())==f['before_sha256'if rev else'after_sha256']
dev=(CORE/'sdl3/visual/SDLOGLDrawDevice.cpp').read_text('utf-8')
def method(name):
 a=dev.index('    '+name);b=dev.index('{',a);depth=1;i=b+1
 while depth:
  depth+=int(dev[i]=='{')-int(dev[i]=='}');i+=1
 return dev[a:i].replace(' override','')
mock=r'''
struct DeviceExcerpt{bool Active=true,RootCapture=true;TsukiTitleGpu::RootTargetSegmentTracker RootSegments;TsukiTitleGpu::RootSegmentRegistry RootRegistry;TsukiTitleGpu::RootCaptureLedger RootLedger;struct{int capture_incomplete=0;}Stats;
'''+method('bool BeginRootTargetSegment(')+'\n'+method('void EndRootTargetSegment()')+'\n};\n'
src=Path(ART['host']['harness']['path']).read_text('utf-8').replace('int main()',mock+'\nint main()').replace('i < 20;','i < RootSegmentRegistry::kMaxSegments + 2;')
extra=r'''
    bool repeat=plan.Build(registry,ledger,7,120,80,&err)&&plan.At(0)->count==1&&plan.At(1)->begin==1&&plan.At(1)->count==1;
    auto broken=one;broken.MarkIncomplete("sticky");bool fail_reuse=!plan.Build(registry,broken,7,120,80,&err)&&plan.Count()==0;
    bool recover=plan.Build(registry,ledger,7,120,80,&err)&&plan.At(2)->count==1;
    auto invalidType=*registry.At(0);invalidType.target_type=2;RootSegmentRegistry typed;typed.Begin(7);bool typerej=!typed.Register(invalidType);
    DeviceExcerpt device;device.RootSegments.Begin(21);device.RootRegistry.Begin(21);device.RootLedger.Begin(21);
    for(int y=0;y<720;y+=8){bool bind=device.BeginRootTargetSegment(target,1280,8,0,0,1280,8,0,y,1280,8,1);ok=ok&&bind;auto cur=device.RootSegments.Current();auto fill=FillAt(target,0,0,0,y,1280,8);ok=ok&&AttachTargetSegment(fill,cur,target,21)&&device.RootLedger.Add(fill);device.EndRootTargetSegment();}
    RootSegmentPlan full;bool ninety=device.RootRegistry.CountSegments()==90&&full.Build(device.RootRegistry,device.RootLedger,21,1280,720,&err)&&full.Count()==90&&full.At(89)->begin==89&&full.At(89)->count==1;
    DeviceExcerpt capped;capped.RootSegments.Begin(22);capped.RootRegistry.Begin(22);capped.RootLedger.Begin(22);for(int i=0;i<RootSegmentRegistry::kMaxSegments;++i){ok=ok&&capped.BeginRootTargetSegment(target,4,4,0,0,4,4,0,0,4,4,1);capped.EndRootTargetSegment();}
    bool rollback=!capped.BeginRootTargetSegment(target,4,4,0,0,4,4,0,0,4,4,1)&&!capped.RootSegments.Current()&&capped.RootLedger.IsIncomplete();
    std::printf("GPT_EXTRA repeat=%d fail_reuse=%d recover=%d type=%d ninety=%d rollback=%d reg_bytes=%zu plan_bytes=%zu\n",repeat,fail_reuse,recover,typerej,ninety,rollback,sizeof(RootSegmentRegistry),sizeof(RootSegmentPlan));
    ok=ok&&repeat&&fail_reuse&&recover&&typerej&&ninety&&rollback;
'''
src=src.replace('    return ok ? 0 : 3;',extra+'\n    return ok ? 0 : 3;');cpp=OUT/'review.cpp';cpp.write_text(src,'utf-8');run(['g++','-O2','-std=c++17',cpp,'-I'+str(V),'-o',OUT/'review.exe'],'compile');log=run([OUT/'review.exe'],'run');assert 'ninety=1 rollback=1'in log
e={'verdict':'ACCEPT_REGISTRY_PLAN_WITH_PARENT_REBUILD_FIX','repeat_build_count_reset':True,'success_failure_success_reuse':True,'registry_rejects_non_opaque_type':True,'capacity':128,'full_height_720_8_strips':90,'actual_device_begin_end_excerpt_executed':True,'substitute_device_members':True,'failed_register_restores_active_stack':True,'actual_native_device_executed':False,'native_executed':False,'android_verified':False,'performance_accepted':False}
(DOC/'R022-S23-review-evidence.json').write_text(json.dumps(e,indent=2)+'\n','utf-8');print(json.dumps(e,indent=2))
