"""Independent full-channel copy validation, including corrected negative control."""
import hashlib,json,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab'
CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual'
OUT=ROOT/'.local/r022s11-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S11-artifacts.json').read_text(encoding='utf-8'))
FIX=json.loads((DOC/'R022-S11-gpt-fix.json').read_text(encoding='utf-8'))
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def run(cmd,name,cwd=ROOT):
    p=subprocess.run([str(x) for x in cmd],cwd=cwd,capture_output=True)
    (OUT/(name+'.log')).write_bytes(p.stdout+p.stderr)
    assert p.returncode==0,(name,p.stderr[-1200:])
    return p.stdout.decode(errors='replace')
scratch=OUT/'patch-replay';scratch.mkdir(exist_ok=True)
for f in ART['production']['files']:
    q=scratch/f['name'];q.parent.mkdir(parents=True,exist_ok=True)
    assert sha(f['before']['path'])==f['before']['sha256']
    q.write_bytes(Path(f['before']['path']).read_bytes())
assert sha(ART['production']['patch']['path'])==ART['production']['patch']['sha256']
for rev in (False,True):
    run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R'] if rev else []),ART['production']['patch']['path']],'child-'+str(rev),scratch)
    for f in ART['production']['files']:assert sha(scratch/f['name'])==f['before' if rev else 'after']['sha256']
for f in FIX['files']:
    assert sha(f['candidate_snapshot'])==f['before_sha256']
    assert sha(f['file'])==f['after_sha256']
    (scratch/f['name']).write_bytes(Path(f['candidate_snapshot']).read_bytes())
for rev in (False,True):
    run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R'] if rev else []),DOC/'R022-S11-gpt-copy-bounds.patch'],'parent-'+str(rev),scratch)
    for f in FIX['files']:assert sha(scratch/f['name'])==f['before_sha256' if rev else 'after_sha256']
src=Path(ART['host']['harness']['path']).read_text(encoding='utf-8')
assert sha(ART['host']['harness']['path'])==ART['host']['harness']['sha256']
src=src.replace('assembler.Render(r, W, H, in, false, &err)','checked(in,&err)').replace('assembler.Render(r, W, H, in, false, &e2)','checked(in,&e2)')
checked=r'''
    auto checked=[&](const TsukiTitleGpuFrame::FrameInput &in,std::string *e){
        int rp=g_readpixels_calls,gt=g_getteximage_calls,fi=g_finish_calls;
        bool ok=assembler.Render(r,W,H,in,false,e);
        if(rp!=g_readpixels_calls||gt!=g_getteximage_calls||fi!=g_finish_calls)++failures;
        return ok;
    };
'''
src=src.replace('    int failures = 0;','    int failures = 0;\n'+checked)
src=src.replace('        bool okw = checked(in,&e2);','        if(!UploadSurface(r,W,H,bg.bgra))return 3;\n        bool okw = checked(in,&e2);')
src=src.replace('cpu_alpha(cw, W, N.bgra, 30, 20, 15, 3, 5, 17, 13);','cpu_copy(cw, W, N.bgra, 30, 20, 15, 3, 5, 17, 13);')
src=src.replace('        int dw = diff_bytes(cw, gw);','        int dw = diff_bytes(cw, gw);\n        WriteRaw(outdir+"wrong_route_gpu.rgba",gw);WriteRaw(outdir+"correct_copy_cpu.rgba",cw);')
# First two copy-only calls must work with no CPU alpha tables supplied.
needle='        bool ok = checked(in,&err);'
parts=src.split(needle);assert len(parts)==5
src=parts[0]+'        in.opacity_table=nullptr;in.negative_table=nullptr;\n'+needle+parts[1]+'        in.opacity_table=nullptr;in.negative_table=nullptr;\n'+needle+parts[2]+needle+parts[3]+needle+parts[4]
extra=r'''
    {
        PitchedBitmap ps(src,320,true);
        TsukiTitleGpuFrame::FrameItem it;it.copy=true;it.projected=true;it.source=&ps;
        it.dest_x=20;it.dest_y=20;it.dest_w=10;it.dest_h=10;
        it.clip_x=80;it.clip_y=10;it.clip_w=10;it.clip_h=10;it.opacity=255;
        std::memcpy(it.quad,kQuad,sizeof(it.quad));it.src_w=79;it.src_h=66;
        it.raw_w=100;it.raw_h=40;
        TsukiTitleGpuFrame::FrameInput in;in.items=&it;in.count=1;
        if(!UploadSurface(r,W,H,bg.bgra))return 3;
        std::string err;bool ok=checked(in,&err);std::vector<uint8_t>gpu;
        if(ok)ok=ReadSurface(r,W,H,gpu);
        auto cpu=bg.bgra;std::vector<uint8_t>empty(100*40*4,0);
        // Real node3 triangles end at x<57: x80..90 is clear in the raw target.
        cpu_copy(cpu,W,empty,100,20,20,80,10,10,10);
        int d=diff_bytes(cpu,gpu);
        WriteRaw(outdir+"raw_bounds_cpu.rgba",cpu);WriteRaw(outdir+"raw_bounds_gpu.rgba",gpu);
        std::printf("GPT_RAW_NODE_BOUNDS ok=%d diff=%d changed=%d\n",int(ok),d,diff_bytes(cpu,bg.bgra));
        if(!ok||d||cpu==bg.bgra)++failures;
        int d0=r.stats.draws;it.src_w=std::numeric_limits<double>::quiet_NaN();
        bool bad=checked(in,&err);if(bad||r.stats.draws!=d0)++failures;
        std::printf("GPT_COPY_NAN accepted=%d draws_delta=%d\n",int(bad),r.stats.draws-d0);
    }
    std::printf("GPT_GETTEX=%d FINISH=%d TEST_READS=%d failures=%d\n",g_getteximage_calls,g_finish_calls,g_readpixels_calls,failures);
'''
src=src.replace('    r.Release();',extra+'\n    r.Release();')
cpp=OUT/'review.cpp';cpp.write_text(src,encoding='utf-8')
incs=['-I'+str(p) for p in (V,V/'gl',CORE/'common/base',CORE/'common',CORE/'common/tjs2')]
run(['gcc','-O2','-std=c11','-c',V/'tvpgl.c',*incs,'-o',OUT/'tvpgl.o'],'tables-build')
run(['g++','-O2','-std=c++17','-DTSUKI_TITLE_GL_DESKTOP','-o',OUT/'review.exe',cpp,OUT/'tvpgl.o',*incs,'-lopengl32','-lgdi32','-luser32','-lm'],'host-build')
log=run([OUT/'review.exe','--src',ROOT/'tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp','--out',OUT],'host-run')
assert 'GPT_GETTEX=0 FINISH=0 TEST_READS=5 failures=0' in log
assert 'GPT_COPY_NAN accepted=0 draws_delta=0' in log
raw={}
for name in ('copy_ordinary','copy_projected','copy_overlap','raw_bounds'):
    a=OUT/(name+'_cpu.rgba');b=OUT/(name+'_gpu.rgba');assert a.read_bytes()==b.read_bytes() and a.stat().st_size==38400
    raw[name]={'bytes':38400,'different_bytes':0,'sha256':sha(a)}
for k in ('ordinary','projected','overlap'):
    it=ART['host'][k]
    for side in ('cpu','gpu'):assert sha(it[side]['path'])==it[side]['sha256']
    assert Path(it['cpu']['path']).read_bytes()==(OUT/Path(it['cpu']['path']).name).read_bytes()
a=(OUT/'wrong_route_gpu.rgba').read_bytes();b=(OUT/'correct_copy_cpu.rgba').read_bytes();d=sum(x!=y for x,y in zip(a,b));assert d>0
e={'verdict':'ACCEPT_EXPLICIT_RGBA_COPY_WITH_PARENT_RAW_BOUNDS_FIX','raw':raw,'corrected_wrong_route_diff_bytes':d,
   'child_negative_control_accepted':False,'reason':'child did not reset destination and compared wrong GPU path against Alpha CPU on a different starting canvas',
   'parent_fixes':FIX,'original_build_hashes_verified_before_parent_build':FIX['original_native_build_hashes_verified'],
   'copy_only_without_alpha_tables':True,'normal_intermediate_readback_finish':0,'final_test_readbacks':5,
   'log':str(OUT/'host-run.log'),'native_executed':False,'android_verified':False,'performance_accepted':False}
build=DOC/'R022-S11-gpt-build.json'
if build.exists():e['native_build']=json.loads(build.read_text(encoding='utf-8'))
(DOC/'R022-S11-review-evidence.json').write_text(json.dumps(e,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'patch_replay':True,'rgba_cases':len(raw),'corrected_wrong_route_different_bytes':d,'native_executed':False}))
