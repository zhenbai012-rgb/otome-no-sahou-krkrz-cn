"""Independent segment bounds/translation/generation and extracted scope.
Only substitute primary resources execute; current native Draw does not.
"""
import json,hashlib,subprocess,difflib
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab';CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual';OUT=ROOT/'.local/r022s21-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S21-artifacts.json').read_text('utf-8'))
def sha(b):return hashlib.sha256(b).hexdigest()
def run(cmd,name,cwd=ROOT):
 p=subprocess.run([str(x)for x in cmd],cwd=cwd,capture_output=True);(OUT/(name+'.log')).write_bytes(p.stdout+p.stderr);assert p.returncode==0,(name,p.stderr[-1200:]);return p.stdout.decode(errors='replace')
scratch=OUT/'patch-replay';scratch.mkdir(exist_ok=True)
manifest=json.loads((DOC/'R022-S20-reviewed-native-manifest.json').read_text('utf-8'));known={Path(f['path']).as_posix():f['sha256']for f in manifest['files']}
for f in ART['production']['files']:
 b=Path(f['before']['path']).read_bytes();assert sha(b)==f['before']['sha256']==known[(CORE/f['name']).as_posix()];p=scratch/f['name'];p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b)
for rev in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R']if rev else[]),ART['production']['patch']['path']],f'child-{rev}',scratch)
 for f in ART['production']['files']:assert sha((scratch/f['name']).read_bytes())==f['before'if rev else'after']['sha256']
fixpath=DOC/'R022-S21-gpt-segment-contract.patch'
if not fixpath.exists():
 for f in ART['native_build']['objects']+[ART['native_build']['so']]:assert sha(Path(f['path']).read_bytes())==f['sha256']
 fixes=[];patch=[]
 for name in ['common/visual/tsuki_title_root_capture.h','sdl3/visual/SDLOGLDrawDevice.cpp']:
  p=CORE/name;before=p.read_bytes();snap=OUT/(p.name+'.candidate');snap.write_bytes(before);s=before.decode().replace('\r\n','\n')
  if name.endswith('root_capture.h'):
   s=s.replace('    int target_clip_x = 0, target_clip_y = 0, target_clip_w = 0, target_clip_h = 0;','    int target_clip_x = 0, target_clip_y = 0, target_clip_w = 0, target_clip_h = 0;\n    int target_logical_x = 0, target_logical_y = 0, target_logical_w = 0, target_logical_h = 0;')
   s=s.replace('                                const void *target_buffer)\n','                                const void *target_buffer, uint64_t current_generation)\n')
   s=s.replace('    primitive.has_target_segment = false;','    primitive.has_target_segment = false;\n    primitive.target_generation = primitive.target_segment = 0;')
   s=s.replace('    if (!segment || !target_buffer || segment->target != target_buffer ||','    if (!segment || !target_buffer || segment->target != target_buffer ||\n        primitive.target_buffer != target_buffer || segment->generation != current_generation ||\n        primitive.target_type != segment->target_type || primitive.dest_w <= 0 || primitive.dest_h <= 0 ||')
   s=s.replace('        segment->target_type != 1 || primitive.logical_w != primitive.dest_w ||','        segment->target_type != 1 ||\n        static_cast<int64_t>(primitive.logical_x) - segment->logical_x != static_cast<int64_t>(primitive.dest_x) - segment->clip_x ||\n        static_cast<int64_t>(primitive.logical_y) - segment->logical_y != static_cast<int64_t>(primitive.dest_y) - segment->clip_y ||\n        primitive.logical_w != primitive.dest_w ||')
   s=s.replace('    primitive.target_clip_h = segment->clip_h;','    primitive.target_clip_h = segment->clip_h;\n    primitive.target_logical_x = segment->logical_x;\n    primitive.target_logical_y = segment->logical_y;\n    primitive.target_logical_w = segment->logical_w;\n    primitive.target_logical_h = segment->logical_h;')
  else:
   old='TsukiTitleGpu::AttachTargetSegment(p, RootSegments.Current(), target_buffer);'
   assert s.count(old)==3
   s=s.replace(old,'if (!TsukiTitleGpu::AttachTargetSegment(p, RootSegments.Current(), target_buffer, RootSegments.GenerationNumber()))\n            { RootLedger.MarkIncomplete("target segment unavailable or inconsistent"); Stats.capture_incomplete++; }')
  after=s.replace('\n','\r\n').encode()if b'\r\n'in before else s.encode();p.write_bytes(after)
  fixes.append({'name':name,'snapshot':str(snap),'before_sha256':sha(before),'after_sha256':sha(after)});patch.extend(difflib.unified_diff(before.decode().splitlines(True),after.decode().splitlines(True),'a/'+name,'b/'+name,n=0))
 fixpath.write_bytes(''.join(patch).encode());(DOC/'R022-S21-gpt-fix.json').write_text(json.dumps({'files':fixes},indent=2)+'\n','utf-8')
fixes=json.loads((DOC/'R022-S21-gpt-fix.json').read_text('utf-8'))['files']
for f in fixes:(scratch/f['name']).write_bytes(Path(f['snapshot']).read_bytes())
for rev in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R']if rev else[]),fixpath],f'parent-{rev}',scratch)
 for f in fixes:assert sha((scratch/f['name']).read_bytes())==f['before_sha256'if rev else'after_sha256']
src=Path(ART['host']['harness']['path']).read_text('utf-8')
for v in ['a','b','c','stale']:src=src.replace(v+'.target_buffer)',v+'.target_buffer, t.GenerationNumber())')
# Extract the actual local RAII scope, with a mock iTitleGpu tracker only.
layer=(V/'LayerIntf.cpp').read_text('utf-8');a=layer.index('\t\t\t\tstruct RootSegmentScope');b=layer.index('\n\n',a);scope=layer[a:b]
decl=r'''
namespace TsukiTitleGpu{class iTitleGpu{public:RootTargetSegmentTracker t;int ends=0;void EndRootTargetSegment(){++ends;t.Pop();}};}
static bool ScopeCheck(bool enabled,bool throwing){TsukiTitleGpu::iTitleGpu device;device.t.Begin(9);auto*root_segment_gpu=&device;bool root_segment_bound=enabled&&device.t.Push((void*)1,16,8,0,0,16,8,0,8,16,8,1);int cpu_calls=0;
try {
'''+scope+r'''
++cpu_calls; if(throwing)throw 1;++cpu_calls;
}catch(int){}
return device.t.Current()==nullptr&&device.ends==int(enabled)&&cpu_calls==(throwing?1:2);}
'''
src=src.replace('int main()',decl+'\nint main()')
extra=r'''
    RootTargetSegmentTracker more;more.Begin(12);more.Push((void*)1,100,80,10,5,40,8,100,20,40,8,1);
    auto p=MakeCopy((void*)1,101,20,3,2);p.dest_x=11;p.dest_y=5;
    bool exact=AttachTargetSegment(p,more.Current(),(void*)1,12)&&p.target_logical_x==100&&p.target_logical_y==20;
    auto bad=p;bad.logical_x=102;bool translation=!AttachTargetSegment(bad,more.Current(),(void*)1,12)&&!bad.has_target_segment;
    auto old=*more.Current();more.Begin(13);bool stalegen=!AttachTargetSegment(p,&old,(void*)1,13);
    more.Push((void*)1,100,80,10,5,40,8,100,20,40,8,1);auto parent=*more.Current();
    more.Push((void*)1,100,80,10,5,40,8,100,28,40,8,1);more.Pop();bool nested=more.Current()&&more.Current()->sequence==parent.sequence;
    auto zero=MakeCopy((void*)1,100,20,0,1);zero.dest_x=10;zero.dest_y=5;bool invalid=!AttachTargetSegment(zero,more.Current(),(void*)1,13);
    bool normal=ScopeCheck(true,false),exception=ScopeCheck(true,true),disabled=ScopeCheck(false,false);
    std::printf("GPT_EXTRA exact=%d translation=%d stalegen=%d nested=%d invalid=%d scope=%d/%d/%d\n",exact,translation,stalegen,nested,invalid,normal,exception,disabled);
    ok=ok&&exact&&translation&&stalegen&&nested&&invalid&&normal&&exception&&disabled;
'''
src=src.replace('    return ok ? 0 : 3;',extra+'\n    return ok ? 0 : 3;')
cpp=OUT/'review.cpp';cpp.write_text(src,'utf-8');run(['g++','-O2','-std=c++17',cpp,'-I'+str(V),'-o',OUT/'review.exe'],'compile');log=run([OUT/'review.exe'],'run');assert 'scope=1/1/1'in log
e={'verdict':'ACCEPT_TARGET_SEGMENT_WITH_PARENT_TRANSLATION_GUARDS','original_baseline_matches_manifest':True,'same_buffer_segments_distinct':True,'nonzero_clip_exact_translation':True,'in_bounds_wrong_translation_rejected':True,'wrong_current_generation_rejected':True,'copied_logical_segment_rect':True,'native_local_scope_excerpt_executed':True,'normal_exception_disabled_scope':True,'substitute_gpu_and_primary_resources':True,'actual_primary_draw_body_executed':False,'native_executed':False,'android_verified':False,'performance_accepted':False}
(DOC/'R022-S21-review-evidence.json').write_text(json.dumps(e,indent=2)+'\n','utf-8');print(json.dumps(e,indent=2))
