"""One projected Blt: payload provider, real candidate assembly, bounded guards.
Native resource types are substituted; no current-native execution claim.
"""
import hashlib,json,difflib,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab'
CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual'
OUT=ROOT/'.local/r022s20-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S20-artifacts.json').read_text('utf-8'))
def sha(b):return hashlib.sha256(b).hexdigest()
def run(cmd,name,cwd=ROOT):
 p=subprocess.run([str(x)for x in cmd],cwd=cwd,capture_output=True)
 (OUT/(name+'.log')).write_bytes(p.stdout+p.stderr);assert p.returncode==0,(name,p.stderr[-1300:])
 return p.stdout.decode(errors='replace')
scratch=OUT/'original-replay';scratch.mkdir(exist_ok=True)
for f in ART['production']['files']:
 b=Path(f['before']['path']).read_bytes();assert sha(b)==f['before']['sha256'];p=scratch/f['name'];p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b)
for rev in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R']if rev else[]),ART['production']['patch']['path']],f'original-{rev}',scratch)
 for f in ART['production']['files']:assert sha((scratch/f['name']).read_bytes())==f['before'if rev else'after']['sha256']
fixpath=DOC/'R022-S20-gpt-candidate-safety.patch'
if not fixpath.exists():
 for f in ART['native_build']['objects']+[ART['native_build']['so']]:assert sha(Path(f['path']).read_bytes())==f['sha256']
 corrected=[];fix=[];fixes=[]
 for f in ART['production']['files']:
  p=CORE/f['name'];candidate=p.read_bytes();assert sha(candidate)==f['after']['sha256'];baseline=Path(f['before']['path']).read_bytes()
  if f['name'].endswith('SDLOGLDrawDevice.cpp'):
   line=b'        rec.leaf.generation = ProjectedGeneration;\r\n'
   baseline=baseline.replace(line,line+b'        rec.leaf.layer_origin.generation = ProjectedGeneration;\r\n')
   assert sha(baseline)=='de230fc416d031dbb55f58ad835fa3609612520141493ddf349b655277ee0395'
  corrected.extend(difflib.unified_diff(baseline.decode().splitlines(True),candidate.decode().splitlines(True),'a/'+f['name'],'b/'+f['name'],n=0))
  q=OUT/'corrected-replay'/f['name'];q.parent.mkdir(parents=True,exist_ok=True);q.write_bytes(baseline)
  after=candidate
  if f['name'].endswith('SDLOGLDrawDevice.cpp'):
   after=after.replace(b'                if (rec.leaf.dest == src) cpu_hotspot = true;\r\n',b'                if (rec.leaf.dest != src) continue;\r\n                cpu_hotspot = true;\r\n')
   after=after.replace(b'c.raw_w = rec.leaf.dest ? static_cast<int>(rec.leaf.dest->GetWidth()) : 0;',b'c.raw_w = static_cast<int>(src->GetWidth());').replace(b'c.raw_h = rec.leaf.dest ? static_cast<int>(rec.leaf.dest->GetHeight()) : 0;',b'c.raw_h = static_cast<int>(src->GetHeight());')
  if f['name'].endswith('tsuki_title_gpu_gl.h'):
   text=after.decode();start=text.index('inline bool BuildProjectedOpaqueGlOp');pos=text.index('    if (src_x < 0.0',start)
   text=text[:pos]+text[pos:].replace('    if (src_x < 0.0','    if (!std::isfinite(src_x) || !std::isfinite(src_y) ||\r\n        !std::isfinite(src_w) || !std::isfinite(src_h) ||\r\n        src_x < 0.0',1);after=text.encode()
  if after!=candidate:
   snap=OUT/(p.name+'.candidate');snap.write_bytes(candidate);p.write_bytes(after)
   fix.extend(difflib.unified_diff(candidate.decode().splitlines(True),after.decode().splitlines(True),'a/'+f['name'],'b/'+f['name'],n=0));fixes.append({'name':f['name'],'snapshot':str(snap),'before_sha256':sha(candidate),'after_sha256':sha(after)})
 cp=DOC/'R022-S20-corrected-incremental.patch';cp.write_bytes(''.join(corrected).encode());fixpath.write_bytes(''.join(fix).encode())
 (DOC/'R022-S20-gpt-fix.json').write_text(json.dumps({'files':fixes,'corrected_baseline_includes_existing_S18_generation':True},indent=2)+'\n','utf-8')
 for rev in [False,True]:
  run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R']if rev else[]),cp],f'corrected-{rev}',OUT/'corrected-replay')
for f in json.loads((DOC/'R022-S20-gpt-fix.json').read_text('utf-8'))['files']:(scratch/f['name']).write_bytes(Path(f['snapshot']).read_bytes())
for rev in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R']if rev else[]),fixpath],f'fix-{rev}',scratch)
 for f in json.loads((DOC/'R022-S20-gpt-fix.json').read_text('utf-8'))['files']:assert sha((scratch/f['name']).read_bytes())==f['before_sha256'if rev else'after_sha256']
src=Path(ART['host']['harness']['path']).read_text('utf-8')
start=src.index('class HostResolver');end=src.index('static TsukiTitleGpu::RootPrimitive MakeFill',start)
src=src[:start]+r'''
class HostResolver:public TsukiTitleGpu::RootFrameSourceResolver{
public:const void*cpu_node=nullptr;
const TsukiTitleGpuFrame::BitmapProvider*Resolve(const TsukiTitleGpu::RootPrimitive&p)override{
 if(p.projected_copy||p.projected_blt){if(p.source_identity!=cpu_node||p.projected_generation!=7)return nullptr;return static_cast<const PitchedBitmap*>(p.projected_source_snapshot.get());}
 if(p.source_identity==cpu_node)return nullptr;
 return static_cast<const PitchedBitmap*>(p.source_snapshot.get());
}};
'''+src[end:]
src=src.replace('    resolver.Map[&node] = original_holder.get();\n    resolver.Map[&*original_holder] = original_holder.get();','    resolver.cpu_node = &node;')
src=src.replace('struct Image { int w = 0, h = 0;', 'struct Image { int GetWidth() const{return w;}int GetHeight()const{return h;} int w = 0, h = 0;')
dev=(CORE/'sdl3/visual/SDLOGLDrawDevice.cpp').read_text('utf-8');start=dev.index('std::vector<TsukiTitleGpu::ProjectedCopyCandidate> candidates;',dev.index('void CaptureRootBlt'));end=dev.index('            if (cpu_hotspot && !projected)',start);assembly=dev[start:end]
adapter=r'''
struct TestLeaf{const Image*dest;uint64_t generation;double local_quad[8];int sx,sy,sw,sh;};
struct TestRecord{TestLeaf leaf;std::shared_ptr<void>src_snapshot;};
bool ActualAssembly(TsukiTitleGpu::RootPrimitive&p,const Image*src,const std::vector<TestRecord>&ActiveProjected,uint64_t ProjectedGeneration){
'''+assembly+'return projected;\n}\n'
wrapper=r'''
int io_violations=0;
bool CheckedRender(TsukiTitleGpuGl::Renderer&r,const TsukiTitleGpu::RootCaptureLedger&l,const void*t,int w,int h,TsukiTitleGpu::RootFrameSourceResolver&v,const uint8_t*a,const uint8_t*n,std::string*e){
 int p=g_readpixels_calls,g=g_getteximage_calls,f=g_finish_calls;
 bool ok=TsukiTitleGpu::RootFrameConsumer::Render(r,l,t,w,h,v,a,n,e);
 if(p!=g_readpixels_calls||g!=g_getteximage_calls||f!=g_finish_calls)++io_violations;
 return ok;
}
'''
src=src.replace('TsukiTitleGpu::RootFrameConsumer::Render(', 'CheckedRender(')
src=src.replace('int main(int argc, char **argv)',adapter+wrapper+'int main(int argc, char **argv)')
src=src.replace('bool attach = TsukiTitleGpu::AttachProjectedBltPayload(blt, {candidate}, 7);',r'''
TestRecord rr{};rr.leaf.dest=&node;rr.leaf.generation=7;rr.leaf.sw=79;rr.leaf.sh=66;rr.src_snapshot=original_holder;for(int i=0;i<8;++i)rr.leaf.local_quad[i]=kQuad[i];
TestRecord unrelated=rr;unrelated.leaf.dest=reinterpret_cast<const Image*>(1);
bool attach=ActualAssembly(blt,&node,{unrelated,rr},7);
rr.src_snapshot.reset();unrelated.src_snapshot.reset();
''')
src=src.replace('    bool held = !weak.expired();\n    ledger.Clear();\n    blt = TsukiTitleGpu::RootPrimitive{};\n    candidate.source_snapshot.reset();\n    original_holder.reset();',r'''
    auto nan=blt;nan.projected_src_x=std::numeric_limits<double>::quiet_NaN();TsukiTitleGpu::RootCaptureLedger badnan;badnan.Begin(7);badnan.Add(nan);
    int nd=r.stats.draws;std::string ne;bool rejected=!CheckedRender(r,badnan,target,W,H,resolver,TVPOpacityOnOpacityTable,TVPNegativeMulTable,&ne)&&nd==r.stats.draws;badnan.Clear();nan=TsukiTitleGpu::RootPrimitive{};
    blt = TsukiTitleGpu::RootPrimitive{};
    candidate.source_snapshot.reset(); original_holder.reset();
    bool held = !weak.expired();
    UploadSurface(r,W,H,bg.bgra);std::string he;bool afterRelease=CheckedRender(r,ledger,target,W,H,resolver,TVPOpacityOnOpacityTable,TVPNegativeMulTable,&he);
    std::vector<uint8_t>heldGpu;if(afterRelease)afterRelease=ReadSurface(r,W,H,heldGpu)&&heldGpu==cpu;
    ledger.Clear();
    std::printf("GPT_EXTRA nan=%d held_render=%d intermediate=%d\n",int(rejected),int(afterRelease),io_violations);
    if(!rejected||!afterRelease||io_violations)++failures;
''')
cpp=OUT/'review.cpp';cpp.write_text(src,'utf-8');incs=['-I'+str(p)for p in [V,V/'gl',CORE/'common/base',CORE/'common/tjs2']]
run(['gcc','-O2','-std=c11','-c',V/'tvpgl.c',*incs,'-I'+str(CORE/'common'),'-o',OUT/'tvpgl.o'],'tables')
run(['g++','-O2','-std=c++17','-DTSUKI_TITLE_GL_DESKTOP',cpp,OUT/'tvpgl.o',*incs,'-lopengl32','-lgdi32','-luser32','-lm','-o',OUT/'review.exe'],'host-build')
log=run([OUT/'review.exe','--src',ROOT/'tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp','--out',OUT],'host-run')
assert 'GPT_EXTRA nan=1 held_render=1 intermediate=0'in log
a=(OUT/'projected_blt_cpu.rgba').read_bytes();b=(OUT/'projected_blt_gpu.rgba').read_bytes();assert a==b and len(a)==38400
e={'verdict':'ACCEPT_ONE_PROJECTED_BLT_WITH_PARENT_CANDIDATE_FIXES','rgba_bytes':len(a),'rgba_sha256':sha(a),'different_bytes':0,'nan_rejected':True,'actual_candidate_assembly_excerpt_executed':True,'substitute_native_resources':True,'unrelated_raw_pointer_not_dereferenced':True,'payload_provider_render_after_external_release':True,'released_after_ledger_clear':True,'intermediate_readback_finish':0,'original_patch_cumulative_S18_generation':True,'native_executed':False,'android_verified':False,'performance_accepted':False}
(DOC/'R022-S20-review-evidence.json').write_text(json.dumps(e,indent=2)+'\n','utf-8');print(json.dumps(e,indent=2))
