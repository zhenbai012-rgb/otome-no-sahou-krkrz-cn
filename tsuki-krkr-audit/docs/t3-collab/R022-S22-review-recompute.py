"""Single-segment mapping: exact descriptor match, input preservation, GL IO."""
import hashlib,json,subprocess,difflib
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab';CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual';OUT=ROOT/'.local/r022s22-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S22-artifacts.json').read_text('utf-8'))
def sha(b):return hashlib.sha256(b).hexdigest()
def run(cmd,name,cwd=ROOT):
 p=subprocess.run([str(x)for x in cmd],cwd=cwd,capture_output=True);(OUT/(name+'.log')).write_bytes(p.stdout+p.stderr);assert p.returncode==0,(name,p.stderr[-1200:]);return p.stdout.decode(errors='replace')
f=ART['production']['files'][0];before=Path(f['before']['path']).read_bytes();assert sha(before)==f['before']['sha256']
scratch=OUT/'patch-replay';q=scratch/f['name'];q.parent.mkdir(parents=True,exist_ok=True);q.write_bytes(before)
for rev in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R']if rev else[]),ART['production']['patch']['path']],f'child-{rev}',scratch);assert sha(q.read_bytes())==f['before'if rev else'after']['sha256']
fixpath=DOC/'R022-S22-gpt-mapped-descriptor.patch';header=CORE/f['name']
if not fixpath.exists():
 for n in ART['native_build']['objects']+[ART['native_build']['so']]:assert sha(Path(n['path']).read_bytes())==n['sha256']
 candidate=header.read_bytes();assert sha(candidate)==f['after']['sha256'];(OUT/'consumer.candidate').write_bytes(candidate);s=candidate.decode().replace('\r\n','\n')
 s=s.replace('// R022-S22: explicit','    // R022-S22: explicit')
 s=s.replace('        if (!segment.target || segment.target_type != 1 ||','        if (!segment.target || segment.target_type != 1 || segment.sequence == 0 ||')
 s=s.replace('                p.target_h != segment.target_h || p.target_type != 1 ||','                p.target_h != segment.target_h || p.target_type != 1 ||\n                p.target_logical_x != segment.logical_x || p.target_logical_y != segment.logical_y ||\n                p.target_logical_w != segment.logical_w || p.target_logical_h != segment.logical_h ||')
 fixed=s.replace('\n','\r\n').encode()if b'\r\n'in candidate else s.encode();header.write_bytes(fixed)
 patch=''.join(difflib.unified_diff(candidate.decode().splitlines(True),fixed.decode().splitlines(True),'a/'+f['name'],'b/'+f['name'],n=0));fixpath.write_bytes(patch.encode())
else:candidate=(OUT/'consumer.candidate').read_bytes();fixed=header.read_bytes()
q.write_bytes(candidate)
for rev in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R']if rev else[]),fixpath],f'fix-{rev}',scratch);assert q.read_bytes()==(candidate if rev else fixed)
src=Path(ART['host']['harness']['path']).read_text('utf-8')
src=src.replace('#include <unordered_map>','#include <unordered_map>\n#include <sstream>')
src=src.replace('TsukiTitleGpu::RootFrameConsumer::RenderMappedSegment(', 'CheckedMapped(').replace('TsukiTitleGpu::RootFrameConsumer::Render(', 'CheckedRender(')
wrapper=r'''
std::string LedgerState(const TsukiTitleGpu::RootCaptureLedger&l){
std::ostringstream o;o<<l.Count()<<'/'<<l.GenerationNumber()<<'/'<<l.IsIncomplete();
for(const auto&p:l.Primitives()){
 o<<'|'<<p.dest_x<<','<<p.dest_y<<','<<p.dest_w<<','<<p.dest_h<<','<<p.src_x<<','<<p.src_y<<','<<p.src_w<<','<<p.src_h<<','<<p.logical_x<<','<<p.logical_y<<','<<p.logical_w<<','<<p.logical_h<<','<<p.target_generation<<','<<p.target_segment<<','<<p.target_logical_x<<','<<p.target_logical_y<<','<<p.target_logical_w<<','<<p.target_logical_h<<','<<p.source_snapshot.get()<<','<<p.projected_source_snapshot.get()<<','<<p.source_snapshot.use_count()<<','<<p.projected_source_snapshot.use_count();
 for(double x:p.projected_quad)o<<','<<x;
}return o.str();}
int io_violations=0,mutation_violations=0;
bool CheckedMapped(TsukiTitleGpuGl::Renderer&r,const TsukiTitleGpu::RootCaptureLedger&l,const TsukiTitleGpu::RootTargetSegment&s,uint64_t gen,int w,int h,TsukiTitleGpu::RootFrameSourceResolver&v,const uint8_t*a,const uint8_t*n,std::string*e){
 auto state=LedgerState(l);int p=g_readpixels_calls,g=g_getteximage_calls,f=g_finish_calls;
 bool ok=TsukiTitleGpu::RootFrameConsumer::RenderMappedSegment(r,l,s,gen,w,h,v,a,n,e);
 if(state!=LedgerState(l))++mutation_violations;
 if(p!=g_readpixels_calls||g!=g_getteximage_calls||f!=g_finish_calls)++io_violations;
 return ok;
}
bool CheckedRender(TsukiTitleGpuGl::Renderer&r,const TsukiTitleGpu::RootCaptureLedger&l,const void*t,int w,int h,TsukiTitleGpu::RootFrameSourceResolver&v,const uint8_t*a,const uint8_t*n,std::string*e){
 int p=g_readpixels_calls,g=g_getteximage_calls,f=g_finish_calls;
 bool ok=TsukiTitleGpu::RootFrameConsumer::Render(r,l,t,w,h,v,a,n,e);
 if(p!=g_readpixels_calls||g!=g_getteximage_calls||f!=g_finish_calls)++io_violations;return ok;
}
'''
src=src.replace('int main(int argc, char **argv)',wrapper+'\nint main(int argc, char **argv)')
extra=r'''
    {auto wrong=f1;wrong.target_logical_x++;
    TsukiTitleGpu::RootCaptureLedger bl;bl.Begin(7);bl.Add(wrong);std::string er;int d0=r.stats.draws,u0=r.stats.uploads;
    bool badmeta=!CheckedMapped(r,bl,s1,7,W,H,resolver,TVPOpacityOnOpacityTable,TVPNegativeMulTable,&er)&&d0==r.stats.draws&&u0==r.stats.uploads;
    auto zs=s1;zs.sequence=0;wrong=f1;wrong.target_segment=0;bl.Clear();bl.Begin(7);bl.Add(wrong);
    bool zero=!CheckedMapped(r,bl,zs,7,W,H,resolver,TVPOpacityOnOpacityTable,TVPNegativeMulTable,&er)&&d0==r.stats.draws&&u0==r.stats.uploads;
    std::printf("GPT_EXTRA logical_meta=%d zero_seq=%d io=%d mutations=%d test_reads=%d gettex=%d finish=%d\n",badmeta,zero,io_violations,mutation_violations,g_readpixels_calls,g_getteximage_calls,g_finish_calls);
    if(!badmeta||!zero||io_violations||mutation_violations)++failures;}
'''
src=src.replace('    r.Release();',extra+'\n    r.Release();');cpp=OUT/'review.cpp';cpp.write_text(src,'utf-8');incs=['-I'+str(p)for p in [V,V/'gl',CORE/'common/base',CORE/'common/tjs2']]
run(['gcc','-O2','-std=c11','-c',V/'tvpgl.c',*incs,'-I'+str(CORE/'common'),'-o',OUT/'tvpgl.o'],'tables')
run(['g++','-O2','-std=c++17','-DTSUKI_TITLE_GL_DESKTOP',cpp,OUT/'tvpgl.o',*incs,'-lopengl32','-lgdi32','-luser32','-lm','-o',OUT/'review.exe'],'compile')
log=run([OUT/'review.exe','--src',ROOT/'tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp','--out',OUT],'run');assert 'logical_meta=1 zero_seq=1 io=0 mutations=0'in log
a=(OUT/'mapped_segment_cpu.rgba').read_bytes();b=(OUT/'mapped_segment_gpu.rgba').read_bytes();assert a==b and len(a)==38400
e={'verdict':'ACCEPT_SINGLE_SEGMENT_MAPPING_WITH_PARENT_DESCRIPTOR_GUARDS','different_bytes':0,'rgba_sha256':sha(a),'before_sha256':sha(candidate),'after_sha256':sha(fixed),'full_logical_descriptor_rejected_if_mismatch':True,'zero_sequence_rejected':True,'input_selected_fields_and_snapshot_refcounts_unchanged':True,'actual_intermediate_readback_finish':0,'native_executed':False,'android_verified':False,'performance_accepted':False,'artifact_thread_id_typo':'tuski in child manifest; authoritative S22-dispatch and state use tsuki'}
(DOC/'R022-S22-review-evidence.json').write_text(json.dumps(e,indent=2)+'\n','utf-8');print(json.dumps(e,indent=2))
