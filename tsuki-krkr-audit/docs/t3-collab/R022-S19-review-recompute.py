"""S19: correct Android/C oracle, prove candidate failure then small shader fix.
The WGL run is not current native or Android execution.
"""
import hashlib,json,subprocess,difflib
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab'
CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual'
OUT=ROOT/'.local/r022s19-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S19-artifacts.json').read_text('utf-8'))
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def run(cmd,name,cwd=ROOT,expect=0):
 p=subprocess.run([str(x)for x in cmd],cwd=cwd,capture_output=True)
 (OUT/(name+'.log')).write_bytes(p.stdout+p.stderr)
 assert p.returncode==expect,(name,p.returncode,p.stderr[-1000:])
 return p.stdout.decode(errors='replace')
scratch=OUT/'patch-replay';scratch.mkdir(exist_ok=True)
for f in ART['production']['files']:
 assert sha(f['before']['path'])==f['before']['sha256'];p=scratch/f['name'];p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(Path(f['before']['path']).read_bytes())
for rev in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R']if rev else[]),ART['production']['patch']['path']],f'patch-{rev}',scratch)
 for f in ART['production']['files']:assert sha(scratch/f['name'])==f['before'if rev else'after']['sha256']
src=Path(ART['host']['harness']['path']).read_text('utf-8')
# Replace hand-built copy_src_branch with the actual core C reference functor.
src=src.replace('    alpha_blend_func blend;','    alpha_blend_functor blend;')
old='''            const tjs_uint32 a = s >> 24;
            if (a == 255) d = s;
            else if (a != 0) d = blend(d, s, a);'''
assert old in src;src=src.replace(old,'            d = blend(d, s);')
# Check actual forbidden GL calls around every production assembly invocation.
marker='int main(int argc, char **argv)'
src=src.replace(marker,r'''
static int io_violations=0;
static bool CheckedAssemble(TsukiTitleGpuFrame::FrameAssembler&a,TsukiTitleGpuGl::Renderer&r,int w,int h,const TsukiTitleGpuFrame::FrameInput&in,bool clear,std::string*error){
 int p=g_readpixels_calls,t=g_getteximage_calls,f=g_finish_calls;
 bool ok=a.Render(r,w,h,in,clear,error);
 if(p!=g_readpixels_calls||t!=g_getteximage_calls||f!=g_finish_calls)++io_violations;
 return ok;
}
'''+marker)
src=src.replace('assembler.Render(r, W, H, in, false, &err)','CheckedAssemble(assembler, r, W, H, in, false, &err)').replace('assembler.Render(r, W, H, in, false, &e)','CheckedAssemble(assembler, r, W, H, in, false, &e)')
# Explicit source alpha endpoints, with nonzero RGB under alpha0.
src=src.replace('    PitchedBitmap bm(src, 320, true);',r'''
    for(int i=0;i<4;++i){size_t p=((size_t)5*src.w+6+i)*4;src.bgra[p]=213;src.bgra[p+1]=97;src.bgra[p+2]=51;src.bgra[p+3]=(i==0?0:i==1?255:i==2?1:254);}
    PitchedBitmap bm(src, 320, true);
''')
# A second opaque-target initialization, without rerunning unrelated old tests.
start=src.index('    // Explicit ltAlpha(2)');end=src.index('    // Existing alpha-target',start)
case=src[start:end]
second=case.replace('"opaque','"opaque_ff').replace('    {','    {\n        for(size_t p=3;p<bg.bgra.size();p+=4) bg.bgra[p]=255;',1)
src=src[:end]+second+src[end:]
src=src.replace('    r.Release();','    std::printf("GPU_IO intermediate=%d test_reads=%d gettex=%d finish=%d\\n",io_violations,g_readpixels_calls,g_getteximage_calls,g_finish_calls);\n    failures+=io_violations;\n    r.Release();')
cpp=OUT/'review.cpp';cpp.write_text(src,'utf-8')
incs=['-I'+str(x)for x in [V,V/'gl',CORE/'common/base',CORE/'common/tjs2']]
run(['gcc','-O2','-std=c11','-c',V/'tvpgl.c',*incs,'-I'+str(CORE/'common'),'-o',OUT/'tvpgl.o'],'tables')
def build():run(['g++','-O2','-std=c++17','-DTSUKI_TITLE_GL_DESKTOP',cpp,OUT/'tvpgl.o',*incs,'-lopengl32','-lgdi32','-luser32','-lm','-o',OUT/'review.exe'],'build')
gl=V/'tsuki_title_gpu_gl.h';candidate=Path(ART['production']['files'][0]['after']['path'])
fixpath=DOC/'R022-S19-gpt-opaque-endpoints.patch'
source=ROOT/'tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp'
if not fixpath.exists():
 assert sha(gl)==ART['production']['files'][0]['after']['sha256']
 for f in ART['native_build']['objects']+[ART['native_build']['so']]:assert sha(f['path'])==f['sha256']
 build();bad=OUT/'candidate';bad.mkdir(exist_ok=True)
 # Harness returns failures when the correct oracle disagrees.
 p=subprocess.run([str(OUT/'review.exe'),'--src',str(source),'--out',str(bad)],capture_output=True)
 (OUT/'candidate-wrong-endpoints.log').write_bytes(p.stdout+p.stderr);assert p.returncode!=0
 before=gl.read_bytes();(OUT/'shader.candidate').write_bytes(before)
 text=before.decode();a=text.index('      // bmAlpha to ltOpaque:');b=text.index('      return alphaBlend(d, s, aa) & 0x00ffffffu;',a)
 text=text[:a]+'''      // Current Android NEON copy_func and C alpha_blend_functor have no
      // alpha0/255 copy shortcuts; all inputs use the /256 RGB kernel,
      // with result alpha zero (hda=false).
'''+text[b:]
 # Preserve this native file's original newline format.
 if b'\r\n'in before:text=text.replace('\r\n','\n').replace('\n','\r\n')
 after=text.encode();gl.write_bytes(after)
 patch=''.join(difflib.unified_diff(before.decode().splitlines(True),after.decode().splitlines(True),'a/common/visual/tsuki_title_gpu_gl.h','b/common/visual/tsuki_title_gpu_gl.h',n=0))
 fixpath.write_bytes(patch.encode())
else:before=(OUT/'shader.candidate').read_bytes();after=gl.read_bytes()
build();good=OUT/'corrected';good.mkdir(exist_ok=True)
log=run([OUT/'review.exe','--src',source,'--out',good],'corrected-run')
assert 'GPU_IO intermediate=0'in log
raw={}
for n in ['opaque','opaque_ff','aa128']:
 a=(good/(n+'_cpu.rgba')).read_bytes();b=(good/(n+'_gpu.rgba')).read_bytes();assert a==b and len(a)==38400
 raw[n]={'bytes':len(a),'different_bytes':0,'sha256':hashlib.sha256(a).hexdigest()}
q=scratch/'common/visual/tsuki_title_gpu_gl.h';q.write_bytes(before)
for rev in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R']if rev else[]),fixpath],f'fix-{rev}',scratch);assert q.read_bytes()==(before if rev else after)
e={'verdict':'ACCEPT_ORDINARY_OPAQUE_WITH_PARENT_ANDROID_ENDPOINT_FIX','wrong_child_oracle_copy_shortcuts_rejected':True,'before_sha256':hashlib.sha256(before).hexdigest(),'after_sha256':hashlib.sha256(after).hexdigest(),'raw':raw,'actual_intermediate_GL_io':0,'cpu_oracle':'current core alpha_blend_functor directly; scalar C reference to current NEON formula, no ARM execution','native_executed':False,'android_verified':False,'performance_accepted':False}
(DOC/'R022-S19-review-evidence.json').write_text(json.dumps(e,indent=2)+'\n','utf-8');print(json.dumps(e,indent=2))
