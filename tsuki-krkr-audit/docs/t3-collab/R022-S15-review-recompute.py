"""Independent GPU Fill pixels, failure paths, and touched-state checks."""
import hashlib,json,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab'
CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual'
OUT=ROOT/'.local/r022s15-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S15-artifacts.json').read_text(encoding='utf-8'))
FIX=json.loads((DOC/'R022-S15-gpt-fix.json').read_text(encoding='utf-8'))
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def run(cmd,name,cwd=ROOT):
    p=subprocess.run([str(x) for x in cmd],cwd=cwd,capture_output=True)
    (OUT/(name+'.log')).write_bytes(p.stdout+p.stderr)
    assert p.returncode==0,(name,p.stderr[-1400:])
    return p.stdout.decode(errors='replace')
scratch=OUT/'patch-replay';scratch.mkdir(exist_ok=True)
for f in ART['production']['files']:
    p=scratch/f['name'];p.parent.mkdir(parents=True,exist_ok=True)
    assert sha(f['before']['path'])==f['before']['sha256'];p.write_bytes(Path(f['before']['path']).read_bytes())
for rev in (False,True):
    run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R'] if rev else []),ART['production']['patch']['path']],'child-'+str(rev),scratch)
    for f in ART['production']['files']:assert sha(scratch/f['name'])==f['before' if rev else 'after']['sha256']
p=scratch/FIX['name'];p.write_bytes(Path(FIX['candidate_snapshot']).read_bytes())
for rev in (False,True):
    run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R'] if rev else []),DOC/'R022-S15-gpt-fill-state.patch'],'parent-'+str(rev),scratch)
    assert sha(p)==FIX['before_sha256' if rev else 'after_sha256']
src=Path(ART['host']['harness']['path']).read_text(encoding='utf-8')
src=src.replace('assembler.Render(r, W, H, in, false, &err)','checked(in,&err)')
checked=r'''
    int stateFailures=0;
    auto checked=[&](const TsukiTitleGpuFrame::FrameInput &in,std::string*err){
      glEnable(GL_SCISSOR_TEST);glScissor(2,3,4,5);
      glColorMask(GL_FALSE,GL_TRUE,GL_FALSE,GL_FALSE);glClearColor(.25f,.5f,.75f,1.f);
      int rp=g_readpixels_calls,gt=g_getteximage_calls,fi=g_finish_calls;
      bool ok=assembler.Render(r,W,H,in,false,err);
      GLint box[4];GLboolean mask[4];GLfloat clear[4];
      glGetIntegerv(GL_SCISSOR_BOX,box);glGetBooleanv(GL_COLOR_WRITEMASK,mask);glGetFloatv(GL_COLOR_CLEAR_VALUE,clear);
      bool same=glIsEnabled(GL_SCISSOR_TEST)&&box[0]==2&&box[1]==3&&box[2]==4&&box[3]==5&&
       !mask[0]&&mask[1]&&!mask[2]&&!mask[3]&&clear[0]==.25f&&clear[1]==.5f&&clear[2]==.75f&&clear[3]==1.f;
      if(!same){++stateFailures;++failures;}
      if(rp!=g_readpixels_calls||gt!=g_getteximage_calls||fi!=g_finish_calls)++failures;
      std::printf("STATE same=%d box=%d,%d,%d,%d\n",int(same),box[0],box[1],box[2],box[3]);
      glDisable(GL_SCISSOR_TEST);glColorMask(GL_TRUE,GL_TRUE,GL_TRUE,GL_TRUE);glClearColor(0,0,0,0);
      return ok;
    };
'''
src=src.replace('    int failures = 0;','    int failures = 0;\n'+checked)
src=src.replace('    return failures ? 4 : 0;',r'''
    std::printf("GPT_STATE_FAILURES=%d failures=%d READS=%d GETTEX=%d FINISH=%d\n",stateFailures,failures,g_readpixels_calls,g_getteximage_calls,g_finish_calls);
#ifdef EXPECT_STATE_LEAK
    return stateFailures>0?0:7;
#else
    return failures?4:0;
#endif
''')
extra=r'''
    {
      HostBitmap bm(src);auto good=MakeFill(11,9,37,23,0x00123456u);
      for(int kind=0;kind<3;++kind){
       auto bad=good;if(kind==0)bad.copy=true;if(kind==1)bad.projected=true;if(kind==2)bad.source=&bm;
       TsukiTitleGpuFrame::FrameItem items[2]={good,bad};TsukiTitleGpuFrame::FrameInput in;in.items=items;in.count=2;
       std::string err;int d0=r.stats.draws,f0=r.stats.fill_draws;
       bool ok=checked(in,&err);
       if(ok||r.stats.draws!=d0||r.stats.fill_draws!=f0)++failures;
       std::printf("GPT_CONFLICT kind=%d accepted=%d draws_delta=%d\n",kind,int(ok),r.stats.draws-d0);
      }
    }
'''
src=src.replace('    r.Release();',extra+'\n    r.Release();')
cpp=OUT/'review.cpp';cpp.write_text(src,encoding='utf-8')
incs=['-I'+str(p) for p in (V,V/'gl',CORE/'common/base',CORE/'common/tjs2')]
run(['gcc','-O2','-std=c11','-c',V/'tvpgl.c',*incs,'-I'+str(CORE/'common'),'-o',OUT/'tvpgl.o'],'tables-build')
variant=OUT/'candidate-headers';variant.mkdir(exist_ok=True)
(variant/'tsuki_title_gpu_gl.h').write_bytes(Path(FIX['candidate_snapshot']).read_bytes())
(variant/'tsuki_title_gpu_frame.h').write_bytes((V/'tsuki_title_gpu_frame.h').read_bytes())
for label in ('candidate','fixed'):
    out=OUT/label;out.mkdir(exist_ok=True);exe=OUT/(label+'.exe')
    run(['g++','-O2','-std=c++17','-DTSUKI_TITLE_GL_DESKTOP',*(['-I'+str(variant)] if label=='candidate' else []),'-o',exe,cpp,OUT/'tvpgl.o',*incs,'-lopengl32','-lgdi32','-luser32','-lm'],label+'-build')
    log=run([exe,'--src',ROOT/'tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp','--out',out],label+'-run')
    assert 'GPT_STATE_FAILURES=0 failures=0 READS=3 GETTEX=0 FINISH=0' in log
raw={}
for it in ART['host']['fill_only']+[ART['host']['mix']]:
    a=Path(it['cpu']['path']);b=Path(it['gpu']['path']);assert sha(a)==it['cpu']['sha256'] and sha(b)==it['gpu']['sha256']
    aa=OUT/'fixed'/a.name;bb=OUT/'fixed'/b.name
    assert aa.read_bytes()==bb.read_bytes()==a.read_bytes() and aa.stat().st_size==38400
    raw[a.stem]={'bytes':38400,'different_bytes':0,'sha256':sha(aa)}
ev={'verdict':'ACCEPT_GPU_RGBA_FILL_WITH_PARENT_STATE_FIX','patch_replay':True,'parent_fixes':FIX,'raw':raw,
    'scissor_leak_finding_withdrawn':True,'candidate_and_fixed_touched_state_restored':True,'conflict_batch_rejects':3,
    'intermediate_readback_finish':0,'final_test_readbacks':3,'native_executed':False,'android_verified':False,'performance_accepted':False}
b=DOC/'R022-S15-gpt-build.json'
if b.exists():ev['native_build']=json.loads(b.read_text(encoding='utf-8'))
(DOC/'R022-S15-review-evidence.json').write_text(json.dumps(ev,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'raw_cases':len(raw),'candidate_and_fixed_state_preserved':True,'native_executed':False}))
