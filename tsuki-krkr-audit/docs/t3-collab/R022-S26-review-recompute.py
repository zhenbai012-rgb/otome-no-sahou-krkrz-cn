"""Independent batch execution, real mid-draw error, GL IO and input checks."""
import hashlib,json,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab';CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual';OUT=ROOT/'.local/r022s26-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S26-artifacts.json').read_text('utf-8'))
def sha(b):return hashlib.sha256(b).hexdigest()
def run(cmd,name,cwd=ROOT):
 p=subprocess.run([str(x)for x in cmd],cwd=cwd,capture_output=True);(OUT/(name+'.log')).write_bytes(p.stdout+p.stderr);assert p.returncode==0,(name,p.stderr[-1200:]);return p.stdout.decode(errors='replace')
f=ART['production']['files'][0];before=Path(f['before']['path']).read_bytes();assert sha(before)==f['before']['sha256'];assert sha(Path(f['after']['path']).read_bytes())==f['after']['sha256']
for n in ART['native_build']['objects']+[ART['native_build']['so']]:assert sha(Path(n['path']).read_bytes())==n['sha256']
scratch=OUT/'patch-replay';q=scratch/f['name'];q.parent.mkdir(parents=True,exist_ok=True);q.write_bytes(before)
for rev in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R']if rev else[]),ART['production']['patch']['path']],f'patch-{rev}',scratch);assert sha(q.read_bytes())==f['before'if rev else'after']['sha256']
src=Path(ART['host']['harness']['path']).read_text('utf-8').replace('#include <unordered_map>','#include <unordered_map>\n#include <sstream>')
draw_wrapper=r'''
static int draw_calls=0,fault_countdown=0;
static void APIENTRY CheckedDraw(GLenum mode,GLint first,GLsizei count){
 typedef void(APIENTRY *DrawFn)(GLenum,GLint,GLsizei);
 static DrawFn real_draw=reinterpret_cast<DrawFn>(GetGL("glDrawArrays"));
 real_draw(mode,first,count);++draw_calls;
 if(fault_countdown>0&&--fault_countdown==0)glEnable(static_cast<GLenum>(0xffffffffu));
}
#define glDrawArrays CheckedDraw
'''
src=src.replace('#define glReadPixels my_glReadPixels',draw_wrapper+'\n#define glReadPixels my_glReadPixels')
src=src.replace('TsukiTitleGpu::RootFrameConsumer::RenderMappedBatch(', 'CheckedBatch(').replace('TsukiTitleGpu::RootFrameConsumer::RenderMappedSegment(', 'CheckedSingle(')
wrapper=r'''
static std::string LedgerState(const TsukiTitleGpu::RootCaptureLedger&l){std::ostringstream o;o<<l.Count()<<'/'<<l.GenerationNumber()<<'/'<<l.IsIncomplete();for(const auto&p:l.Primitives()){o<<'|'<<p.dest_x<<','<<p.dest_y<<','<<p.logical_x<<','<<p.logical_y<<','<<p.src_x<<','<<p.src_y<<','<<p.target_segment<<','<<p.target_logical_x<<','<<p.target_logical_y<<','<<p.source_snapshot.get()<<','<<p.projected_source_snapshot.get()<<','<<p.source_snapshot.use_count()<<','<<p.projected_source_snapshot.use_count();for(double q:p.projected_quad)o<<','<<q;}return o.str();}
static int io_violations=0,mutations=0;
static bool CheckedBatch(TsukiTitleGpuGl::Renderer&r,const TsukiTitleGpu::RootSegmentRegistry&reg,const TsukiTitleGpu::RootCaptureLedger&l,uint64_t gen,int w,int h,TsukiTitleGpu::RootFrameSourceResolver&v,const uint8_t*a,const uint8_t*n,std::string*e){auto state=LedgerState(l);int p=g_readpixels_calls,t=g_getteximage_calls,f=g_finish_calls;bool ok=TsukiTitleGpu::RootFrameConsumer::RenderMappedBatch(r,reg,l,gen,w,h,v,a,n,e);if(state!=LedgerState(l))++mutations;if(p!=g_readpixels_calls||t!=g_getteximage_calls||f!=g_finish_calls)++io_violations;return ok;}
static bool CheckedSingle(TsukiTitleGpuGl::Renderer&r,const TsukiTitleGpu::RootCaptureLedger&l,const TsukiTitleGpu::RootTargetSegment&s,uint64_t gen,int w,int h,TsukiTitleGpu::RootFrameSourceResolver&v,const uint8_t*a,const uint8_t*n,std::string*e){int p=g_readpixels_calls,t=g_getteximage_calls,f=g_finish_calls;bool ok=TsukiTitleGpu::RootFrameConsumer::RenderMappedSegment(r,l,s,gen,w,h,v,a,n,e);if(p!=g_readpixels_calls||t!=g_getteximage_calls||f!=g_finish_calls)++io_violations;return ok;}
'''
src=src.replace('int main(int argc, char **argv)',wrapper+'\nint main(int argc, char **argv)')
assert 'glBindFramebuffer(GL_FRAMEBUFFER, 0xDEADu);'in src
src=src.replace('glBindFramebuffer(GL_FRAMEBUFFER, 0xDEADu);','while(glGetError()!=GL_NO_ERROR){}\n        int prefix_draw_start=draw_calls;fault_countdown=4;')
src=src.replace('        bool invalid=!r.SessionValid;',r'''
        bool invalid=!r.SessionValid;
        bool prefixRan=fault_countdown==0&&draw_calls-prefix_draw_start>=4;
        int present_start=draw_calls;float position[8]={-1,-1,1,-1,-1,1,1,1};r.Present(position,W,H);
        bool noPublish=draw_calls==present_start;
        std::printf("GPT_FAULT actual_prefix=%d no_publish=%d actual_draw_calls=%d\n",prefixRan,noPublish,draw_calls-prefix_draw_start);
        if(!prefixRan||!noPublish)++failures;
''')

extra=r"""
    for(int variant=0;variant<3;++variant){
        TsukiTitleGpu::RootCaptureLedger bad=all;
        auto op=BatchBlt(target,&node,cpu_meta,10,2,10,2,100,8,0,0);
        op.target_type=1;op.opacity=255;
        if(variant==0)op.type=12;
        if(variant==1)op.source_snapshot.reset();
        if(variant==2)op.target_type=3;
        TsukiTitleGpu::AttachTargetSegment(op,&s3,target,7);
        bad.Add(op);
        int d=r.stats.draws,u=r.stats.uploads,f=r.stats.fill_draws;
        std::string e;
        bool ok=CheckedBatch(r,registry,bad,7,W,H,resolver,TVPOpacityOnOpacityTable,TVPNegativeMulTable,&e);
        bool rejected=!ok&&r.stats.draws==d&&r.stats.uploads==u&&r.stats.fill_draws==f;
        std::printf("GPT_TAIL variant=%d reject_before_gpu=%d error=%s\n",variant,rejected,e.c_str());
        if(!rejected)++failures;
    }
"""
src=src.replace('    // CPU hotspot without projected payload',extra+'\n    // CPU hotspot without projected payload')
src=src.replace('    r.Release();','    std::printf("GPT_EXTRA io=%d mutations=%d test_reads=%d gettex=%d finish=%d\\n",io_violations,mutations,g_readpixels_calls,g_getteximage_calls,g_finish_calls);\n    failures+=io_violations+mutations;\n    r.Release();')
cpp=OUT/'review.cpp';cpp.write_text(src,'utf-8');incs=['-I'+str(p)for p in [V,V/'gl',CORE/'common/base',CORE/'common/tjs2']]
run(['gcc','-O2','-std=c11','-c',V/'tvpgl.c',*incs,'-I'+str(CORE/'common'),'-o',OUT/'tvpgl.o'],'tables')
run(['g++','-O2','-std=c++17','-DTSUKI_TITLE_GL_DESKTOP',cpp,OUT/'tvpgl.o',*incs,'-lopengl32','-lgdi32','-luser32','-lm','-o',OUT/'review.exe'],'compile')
log=run([OUT/'review.exe','--src',ROOT/'tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp','--out',OUT],'run');assert 'actual_prefix=1 no_publish=1'in log and 'GPT_EXTRA io=0 mutations=0'in log
a=(OUT/'batch_cpu.rgba').read_bytes();b=(OUT/'batch_gpu.rgba').read_bytes();assert a==b and len(a)==38400
e={'verdict':'ACCEPT_ORDINARY_ROOT_OPAQUE_ROUTE_HOST_VERIFIED','production_source_changed_in_review':False,'different_bytes':0,'rgba_sha256':sha(a),'bad_last_no_draw_upload':True,'mid_draw_error_after_successful_prefix':True,'invalid_surface_present_suppressed':True,'explicit_reinitialization_restores_rgba':True,'actual_intermediate_readback_finish':0,'input_selected_fields_and_refcounts_unchanged':True,'native_executed':False,'android_verified':False,'performance_accepted':False,'native_build':ART['native_build']}
(DOC/'R022-S26-review-evidence.json').write_text(json.dumps(e,indent=2)+'\n','utf-8');print(json.dumps({k:v for k,v in e.items()if k!='native_build'},indent=2))
