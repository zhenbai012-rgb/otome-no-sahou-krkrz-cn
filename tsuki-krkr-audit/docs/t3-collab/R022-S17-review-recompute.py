"""Independent projected ledger copy with exact native candidate assembly.
Native resources/resolver are substituted: no complete device execution claim.
"""
import hashlib,json,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab'
CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual'
OUT=ROOT/'.local/r022s17-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S17-artifacts.json').read_text(encoding='utf-8'))
FIX=json.loads((DOC/'R022-S17-gpt-fix.json').read_text(encoding='utf-8'))
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def run(cmd,name,cwd=ROOT):
    p=subprocess.run([str(x) for x in cmd],cwd=cwd,capture_output=True)
    (OUT/(name+'.log')).write_bytes(p.stdout+p.stderr)
    assert p.returncode==0,(name,p.stderr[-1500:])
    return p.stdout.decode(errors='replace')
scratch=OUT/'patch-replay';scratch.mkdir(exist_ok=True)
for f in ART['production']['files']:
    p=scratch/f['name'];p.parent.mkdir(parents=True,exist_ok=True)
    assert sha(f['before']['path'])==f['before']['sha256'];p.write_bytes(Path(f['before']['path']).read_bytes())
for rev in (False,True):
    run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R'] if rev else []),ART['production']['patch']['path']],'child-'+str(rev),scratch)
    for f in ART['production']['files']:assert sha(scratch/f['name'])==f['before' if rev else 'after']['sha256']
for f in FIX['files']:(scratch/f['name']).write_bytes(Path(f['candidate_snapshot']).read_bytes())
for rev in (False,True):
    run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R'] if rev else []),DOC/'R022-S17-gpt-projected-contract.patch'],'parent-'+str(rev),scratch)
    for f in FIX['files']:assert sha(scratch/f['name'])==f['before_sha256' if rev else 'after_sha256']
device=(CORE/'sdl3/visual/SDLOGLDrawDevice.cpp').read_text(encoding='utf-8')
start=device.index('            std::vector<TsukiTitleGpu::ProjectedCopyCandidate> candidates;')
end=device.index('            if (cpu_hotspot && !projected)',start)
assembly=device[start:end]
adapter=r'''
struct Node{int w,h;int GetWidth()const{return w;}int GetHeight()const{return h;}};
struct Leaf{Node*dest=nullptr;uint64_t generation=0;double local_quad[8];int sx=0,sy=0,sw=0,sh=0;};
struct Registration{Leaf leaf;std::shared_ptr<void>src_snapshot;};
struct Binding{bool attached,hotspot;std::vector<TsukiTitleGpu::ProjectedCopyCandidate>candidates;};
static Binding ActualBinding(TsukiTitleGpu::RootPrimitive&p,const Node*src,const std::vector<Registration>&ActiveProjected,uint64_t ProjectedGeneration){
'''+assembly+r'''
 return {projected,cpu_hotspot,std::move(candidates)};
}
class SnapshotResolver:public TsukiTitleGpu::RootFrameSourceResolver{
public:const void*cpu_node=nullptr;uint64_t current=5;
 const TsukiTitleGpuFrame::BitmapProvider*Resolve(const TsukiTitleGpu::RootPrimitive&p)override{
  if(p.projected_copy){if(p.projected_generation!=current||p.source_identity!=cpu_node)return nullptr;return static_cast<const PitchedBitmap*>(p.projected_source_snapshot.get());}
  if(p.source_identity==cpu_node)return nullptr;
  return static_cast<const PitchedBitmap*>(p.source_snapshot.get());
 }
};
'''
src=Path(ART['host']['harness']['path']).read_text(encoding='utf-8')
src=src.replace('TsukiTitleGpu::RootFrameConsumer::Render(', 'CheckedRootRender(')
checked=r'''
static int intermediate_violations=0;
static bool CheckedRootRender(TsukiTitleGpuGl::Renderer&r,const TsukiTitleGpu::RootCaptureLedger&l,
 const void*t,int w,int h,TsukiTitleGpu::RootFrameSourceResolver&resolver,const uint8_t*a,const uint8_t*b,std::string*e){
 int rp=g_readpixels_calls,gt=g_getteximage_calls,fi=g_finish_calls;
 bool ok=TsukiTitleGpu::RootFrameConsumer::Render(r,l,t,w,h,resolver,a,b,e);
 if(rp!=g_readpixels_calls||gt!=g_getteximage_calls||fi!=g_finish_calls)++intermediate_violations;
 return ok;
}
'''
adapter=checked+adapter
src=src.replace('int main(int argc, char **argv)',adapter+'\nint main(int argc, char **argv)')
src=src.replace('std::shared_ptr<int> original_meta = std::make_shared<int>(9);','auto original_meta=std::make_shared<PitchedBitmap>(src,320,true);std::weak_ptr<PitchedBitmap> weak=original_meta;Node cpu_node{NW,NH};')
src=src.replace('HostResolver resolver;','SnapshotResolver resolver;resolver.cpu_node=&cpu_node;').replace('    resolver.Map[&node] = &original;','')
a=src.index('    TsukiTitleGpu::ProjectedCopyCandidate candidate;');b=src.index('    TsukiTitleGpu::RootPrimitive copy =',a)
setup=r'''
    Registration rec;rec.leaf.dest=&cpu_node;rec.leaf.generation=5;rec.src_snapshot=original_meta;
    for(int i=0;i<8;++i)rec.leaf.local_quad[i]=kQuad[i];rec.leaf.sw=79;rec.leaf.sh=66;
    Registration unrelated;unrelated.leaf.dest=reinterpret_cast<Node*>(1); // must not dereference unrelated registrations
    std::vector<Registration> regs{unrelated,rec};
'''
src=src[:a]+setup+src[b:]
src=src.replace('&node, cpu_meta','&cpu_node, cpu_meta')
src=src.replace('bool attach = TsukiTitleGpu::AttachProjectedCopyPayload(copy, {candidate}, 5);','auto binding=ActualBinding(copy,&cpu_node,regs,5);bool attach=binding.attached;auto candidate=binding.candidates.at(0);')
extra=r'''
    // Failed reattachment must erase a previous success, then be refused as a CPU hotspot.
    auto reused=copy;bool failed=!TsukiTitleGpu::AttachProjectedCopyPayload(reused,{wrong},5);
    bool cleared=failed&&!reused.projected_copy&&!reused.projected_source_snapshot&&reused.projected_generation==0;
    TsukiTitleGpu::RootCaptureLedger stale;stale.Begin(5);stale.Add(reused);
    int before=r.stats.draws;std::string ee;
    bool no_stale=!TsukiTitleGpu::RootFrameConsumer::Render(r,stale,target,W,H,resolver,TVPOpacityOnOpacityTable,TVPNegativeMulTable,&ee)&&r.stats.draws==before;
    resolver.current=6;
    bool gen_guard=!TsukiTitleGpu::RootFrameConsumer::Render(r,ledger,target,W,H,resolver,TVPOpacityOnOpacityTable,TVPNegativeMulTable,&ee)&&r.stats.draws==before;
    resolver.current=5;
    auto overflow=copy;overflow.src_x=2147483647;
    bool wide=!TsukiTitleGpu::AttachProjectedCopyPayload(overflow,{candidate},5);
    // Ordinary Copy remains available for an original static source, not the CPU node.
    TsukiTitleGpu::RootCaptureLedger ordinary;ordinary.Begin(7);
    auto oc=MakeCopy(target,original_meta.get(),original_meta,18,12,37,14,6,5);ordinary.Add(oc);
    if(!UploadSurface(r,W,H,bg.bgra))return 3;
    bool ordinary_ok=TsukiTitleGpu::RootFrameConsumer::Render(r,ordinary,target,W,H,resolver,TVPOpacityOnOpacityTable,TVPNegativeMulTable,&ee);
    std::vector<uint8_t>og;if(ordinary_ok)ordinary_ok=ReadSurface(r,W,H,og);
    auto expected=bg.bgra;cpu_copy(expected,W,src.bgra,src.w,18,12,6,5,37,14);
    ordinary_ok=ordinary_ok&&expected==og;
    WriteRaw(outdir+"ordinary_cpu.rgba",expected);WriteRaw(outdir+"ordinary_gpu.rgba",og);
    ordinary.Clear();oc.source_snapshot.reset();regs.clear();rec.src_snapshot.reset();binding.candidates.clear();candidate.source_snapshot.reset();wrong.source_snapshot.reset();copy.projected_source_snapshot.reset();original_meta.reset();
    bool held=!weak.expired();ledger.Clear();bool released=weak.expired();
    if(!cleared||!no_stale||!gen_guard||!wide||!ordinary_ok||!held||!released)++failures;
    if(intermediate_violations||g_readpixels_calls!=2||g_getteximage_calls||g_finish_calls)++failures;
    std::printf("GPU_IO intermediate=%d test_reads=%d gettex=%d finish=%d\n",intermediate_violations,g_readpixels_calls,g_getteximage_calls,g_finish_calls);
    std::printf("GPT_EXTRA cleared=%d no_stale=%d gen_guard=%d wide=%d ordinary=%d held=%d released=%d failures=%d\n",int(cleared),int(no_stale),int(gen_guard),int(wide),int(ordinary_ok),int(held),int(released),failures);
'''
src=src.replace('    r.Release();',extra+'\n    r.Release();')
# The added regression fragment must use the same instrumented call wrapper.
a=src.index('    // Failed reattachment')
src=src[:a]+src[a:].replace('TsukiTitleGpu::RootFrameConsumer::Render(', 'CheckedRootRender(')
p=OUT/'review.cpp';p.write_text(src,encoding='utf-8')
incs=['-I'+str(p) for p in (V,V/'gl',CORE/'common/base',CORE/'common/tjs2')]
run(['gcc','-O2','-std=c11','-c',V/'tvpgl.c',*incs,'-I'+str(CORE/'common'),'-o',OUT/'tvpgl.o'],'tables-build')
run(['g++','-O2','-std=c++17','-DTSUKI_TITLE_GL_DESKTOP','-o',OUT/'review.exe',p,OUT/'tvpgl.o',*incs,'-lopengl32','-lgdi32','-luser32','-lm'],'host-build')
log=run([OUT/'review.exe','--src',ROOT/'tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp','--out',OUT],'host-run')
assert 'GPT_EXTRA cleared=1 no_stale=1 gen_guard=1 wide=1 ordinary=1 held=1 released=1 failures=0' in log
raw={}
for name in ['projected_copy','ordinary']:
    a=OUT/(name+'_cpu.rgba');b=OUT/(name+'_gpu.rgba');assert a.read_bytes()==b.read_bytes() and a.stat().st_size==38400
    raw[name]={'bytes':38400,'different_bytes':0,'sha256':sha(a)}
assert raw['projected_copy']['sha256']==ART['host']['projected_copy']['cpu']['sha256']
ev={'verdict':'ACCEPT_ONE_PROJECTED_ROOT_COPY_WITH_PARENT_CONTRACT_FIXES','raw':raw,'parent_fixes':FIX,
 'actual_native_candidate_assembly_excerpt_executed':True,'substitute_registration_bitmap_resources':True,
 'original_snapshot_provider_and_release':True,'stale_payload_cleared_and_rejected':True,
 'actual_intermediate_readback_finish':0,'final_test_readbacks':2,
 'unrelated_raw_node_not_dereferenced':True,'ordinary_copy_regression':True,
 'native_resolver_and_layer_manager_executed':False,'native_executed':False,'android_verified':False,'performance_accepted':False}
b=DOC/'R022-S17-gpt-build.json'
if b.exists():ev['native_build']=json.loads(b.read_text(encoding='utf-8'))
(DOC/'R022-S17-review-evidence.json').write_text(json.dumps(ev,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'projected_rgba_equal':True,'ordinary_rgba_equal':True,'snapshot_ownership':True,'native_executed':False}))
