"""Independent full-window-shaped GPU test and source-bound Finish control body.
This executes shared production C++ with controlled providers, not Android/native Draw.
"""
from pathlib import Path
import hashlib,json,subprocess,difflib
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab'
CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual'
OUT=ROOT/'.local/r022s27-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S27-artifacts.json').read_text('utf-8'))
def sha(b):return hashlib.sha256(b).hexdigest()
def run(cmd,name,cwd=ROOT):
 p=subprocess.run([str(x)for x in cmd],cwd=cwd,capture_output=True);(OUT/(name+'.log')).write_bytes(p.stdout+p.stderr)
 assert p.returncode==0,(name,p.stdout[-800:],p.stderr[-1500:]);return p.stdout.decode(errors='replace')
scratch=OUT/'child-patch-check'
for f in ART['production']['files']:
 p=scratch/f['name'];p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(Path(f['before']['path']).read_bytes());assert sha(p.read_bytes())==f['before']['sha256']
for reverse in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R']if reverse else[]),ART['production']['patch']['path']],f'child-patch-{reverse}',scratch)
 for f in ART['production']['files']:assert sha((scratch/f['name']).read_bytes())==f['before'if reverse else'after']['sha256']
native=(CORE/'sdl3/visual/SDLOGLDrawDevice.cpp').read_text('utf-8-sig')
start=native.index('    bool FinishFrame() override');start=native.index('{',start)+1
end=native.index('        bool ok = false;',start)
body=native[start:end]
assert 'RootFrameConsumer::RenderMappedBatch'in body and 'Render.ResetSession()'in body
(OUT/'finish-body.txt').write_text(body,'utf-8')
host=r'''
class HostFinish {
public:
    bool Active=true,RootCapture=true,GpuReady=true,Replayed=true;
    int SurfaceW=1280,SurfaceH=720; uint64_t RootGeneration=7;
    TsukiTitleGpuGl::Renderer Render;
    TsukiTitleGpu::RootCaptureLedger RootLedger;
    TsukiTitleGpu::RootTargetSegmentTracker RootSegments;
    TsukiTitleGpu::RootSegmentRegistry RootRegistry;
    struct {int capture_frames=0,captured_primitives=0,capture_incomplete=0;} Stats;
    std::vector<int> Ops,ActivePetals,ActiveProjected,PendingPetals,PendingProjected;
    struct RootCaptureResolver:TsukiTitleGpu::RootFrameSourceResolver {
        RootCaptureResolver(HostFinish*){}
        const TsukiTitleGpuFrame::BitmapProvider*Resolve(const TsukiTitleGpu::RootPrimitive&p)override{
            return static_cast<const PitchedBitmap*>((p.projected_blt||p.projected_copy)?p.projected_source_snapshot.get():p.source_snapshot.get());
        }
    };
    bool FinishFrame(){__BODY__ return false;}
};
static std::vector<GLint> SavedBindings(){
    std::vector<GLint> v(15);glGetIntegerv(GL_DRAW_FRAMEBUFFER_BINDING,&v[0]);glGetIntegerv(GL_READ_FRAMEBUFFER_BINDING,&v[1]);
    glGetIntegerv(GL_ACTIVE_TEXTURE,&v[2]);glGetIntegerv(GL_TEXTURE_BINDING_2D,&v[3]);glGetIntegerv(GL_UNPACK_ROW_LENGTH,&v[4]);
    glGetIntegerv(GL_COLOR_WRITEMASK,&v[5]);glGetIntegerv(GL_VIEWPORT,&v[9]);v[13]=glIsEnabled(GL_SCISSOR_TEST);v[14]=glIsEnabled(GL_BLEND);return v;
}
'''.replace('__BODY__',body)
extra=r'''
    {
        const int FW=1280,FH=720;const void*ft=(const void*)0x2700;
        TsukiTitleGpu::RootTargetSegmentTracker tr;TsukiTitleGpu::RootSegmentRegistry rg;TsukiTitleGpu::RootCaptureLedger ledger;
        tr.Begin(7);rg.Begin(7);ledger.Begin(7);
        auto holder=std::make_shared<PitchedBitmap>(src,320,true);auto fc=candidate;fc.source_snapshot=holder;
        std::vector<uint8_t> expected((size_t)FW*FH*4,0);
        for(int y=0;y<FH;y+=8){
            if(!tr.Push(ft,FW,8,0,0,FW,8,0,y,FW,8,1))return 8;
            auto sg=*tr.Current();if(!rg.Register(sg))return 8;
            uint32_t color=0x40112233u+(uint32_t)(y*101);
            auto f=BatchFill(ft,0,0,0,y,FW,8,color);auto p=BatchBlt(ft,&node,cpu_meta,18,0,18,y,37,8,6,5);
            if(!TsukiTitleGpu::AttachTargetSegment(f,&sg,ft,7)||!TsukiTitleGpu::AttachTargetSegment(p,&sg,ft,7)||!TsukiTitleGpu::AttachProjectedBltPayload(p,{fc},7))return 8;
            if(!ledger.Add(f)||!ledger.Add(p)||!rg.Close(sg.sequence))return 8;tr.Pop();
            batch_cpu_fill(expected,FW,0,y,FW,8,color);batch_cpu_blit(expected,FW,node.bgra,node.w,18,y,6,5,37,8);
        }
        TsukiTitleGpu::RootFrameClosure closure;std::string ce;bool closure_ok=closure.Build(rg,ledger,7,FW,FH,&ce);
        HostFinish hf;hf.RootRegistry=rg;hf.RootLedger=ledger;
        glActiveTexture(GL_TEXTURE3);glColorMask(GL_FALSE,GL_TRUE,GL_FALSE,GL_TRUE);glEnable(GL_SCISSOR_TEST);glViewport(3,5,29,31);
        auto state=SavedBindings();int reads=g_readpixels_calls,gets=g_getteximage_calls,fin=g_finish_calls;
        bool ret=hf.FinishFrame();bool glstate=SavedBindings()==state;
        bool io=g_readpixels_calls==reads&&g_getteximage_calls==gets&&g_finish_calls==fin;
        std::vector<uint8_t> got;bool output=hf.Render.SessionValid&&ReadSurface(hf.Render,FW,FH,got);
        int fd=output?diff_bytes(expected,got):-1;
        WriteRaw(outdir+"full_cpu.rgba",expected);WriteRaw(outdir+"full_gpu.rgba",got);
        bool cleared=hf.RootLedger.Count()==0&&hf.RootRegistry.CountSegments()==0&&!hf.Active;
        std::printf("GPT_FULL closure=%d strips=%d finish_false=%d private_valid=%d diff=%d cpu_present=%d cleared=%d io0=%d glstate=%d raw=%d uploads=%d bytes=%d\n",closure_ok,rg.CountSegments(),!ret,hf.Render.SessionValid,fd,!hf.GpuReady&&!hf.Replayed,cleared,io,glstate,hf.Render.stats.raw_draws,hf.Render.stats.uploads,hf.Render.stats.upload_bytes);
        if(!closure_ok||ret||!output||fd||hf.GpuReady||hf.Replayed||!cleared||!io||!glstate)++failures;
        // Real-path safety marker cannot be cleared just by geometric closure.
        hf.Active=true;hf.RootCapture=true;hf.RootRegistry=rg;hf.RootLedger=ledger;hf.RootLedger.MarkIncomplete("primary Draw path observation not yet proven");
        int draws=hf.Render.stats.draws;hf.FinishFrame();bool closed=!hf.Render.SessionValid&&hf.Render.stats.draws==draws&&!hf.GpuReady;
        std::printf("GPT_UNPROVEN closed=%d\n",closed);if(!closed)++failures;
        // Consumer rejects a semantically bad final record, private session invalidated.
        hf.Active=true;hf.RootCapture=true;hf.RootRegistry=rg;hf.RootLedger=ledger;
        auto bad=BatchBlt(ft,&node,cpu_meta,18,0,18,FH-8,37,8,6,5);bad.type=12;
        TsukiTitleGpu::AttachTargetSegment(bad,rg.At(rg.CountSegments()-1),ft,7);hf.RootLedger.Add(bad);
        draws=hf.Render.stats.draws;hf.FinishFrame();bool bad_closed=!hf.Render.SessionValid&&hf.Render.stats.draws==draws;
        std::printf("GPT_BAD_TAIL closed=%d\n",bad_closed);if(!bad_closed)++failures;
        // Same closure object reused after success must expose no stale descriptor.
        TsukiTitleGpu::RootCaptureLedger invalid;invalid.Begin(7);invalid.MarkIncomplete("expected");
        bool stale=!closure.Build(rg,invalid,7,FW,FH,&ce)&&!closure.IsValid()&&closure.TargetBuffer()==nullptr&&closure.GenerationNumber()==0;
        std::printf("GPT_REUSE cleared=%d\n",stale);if(!stale)++failures;
        hf.Render.Release();glColorMask(GL_TRUE,GL_TRUE,GL_TRUE,GL_TRUE);glDisable(GL_SCISSOR_TEST);
    }
'''
src=(DOC/'r022s26/r022s26_opaque_blt_harness.cpp').read_text('utf-8-sig')
src=src.replace('int main(int argc, char **argv)',host+'\nint main(int argc, char **argv)')
src=src.replace('    r.Release();',extra+'\n    r.Release();')
cpp=OUT/'review.cpp';cpp.write_text(src,'utf-8');incs=['-I'+str(p)for p in [V,V/'gl',CORE/'common/base',CORE/'common/tjs2']]
run(['gcc','-O2','-std=c11','-c',V/'tvpgl.c',*incs,'-I'+str(CORE/'common'),'-o',OUT/'tvpgl.o'],'tables')
run(['g++','-O2','-std=c++17','-DTSUKI_TITLE_GL_DESKTOP',cpp,OUT/'tvpgl.o',*incs,'-lopengl32','-lgdi32','-luser32','-lm','-o',OUT/'review.exe'],'compile')
log=run([OUT/'review.exe','--src',ROOT/'tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp','--out',OUT],'run')
assert 'GPT_FULL closure=1 strips=90 finish_false=1 private_valid=1 diff=0 cpu_present=1 cleared=1 io0=1 glstate=1'in log,log
assert 'GPT_UNPROVEN closed=1'in log and 'GPT_BAD_TAIL closed=1'in log and 'GPT_REUSE cleared=1'in log
cpu=(OUT/'full_cpu.rgba').read_bytes();assert cpu==(OUT/'full_gpu.rgba').read_bytes()and len(cpu)==1280*720*4
e=dict(verdict='ACCEPT_STRUCTURAL_CLOSURE_AND_EXTRACTED_FINISH_AFTER_PARENT_FIXES_REAL_DRAW_UNPROVEN',full_rgba_sha256=sha(cpu),full_size=[1280,720],strips=90,full_diff_bytes=0,finish_body_sha256=sha(body.encode()),actual_current_native_window=False,android_verified=False,performance_accepted=False,source_bound_extracted_finish_executed=True,real_path_still_closed=True,private_initialization_verified=True,bad_tail_invalidates=True,first_use_selected_gl_state_restored=True,intermediate_gl_io=0)
ep=DOC/'R022-S27-review-evidence.json'
if ep.exists():
 previous=json.loads(ep.read_text('utf-8'))
 if previous.get('finish_body_sha256')==e['finish_body_sha256']:
  for key in ['parent_fix','parent_native_build']:
   if key in previous:e[key]=previous[key]
(DOC/'R022-S27-review-evidence.json').write_text(json.dumps(e,indent=2)+'\n','utf-8');print(log)
