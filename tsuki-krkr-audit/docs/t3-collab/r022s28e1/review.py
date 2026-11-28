"""Independent small CPU replay and source-bound publication check, not Android."""
from pathlib import Path
import json,hashlib,subprocess,shutil
R=Path(__file__).resolve().parents[4];A=R/'tsuki-krkr-audit';N=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');C=Path(__file__).parent;W=R/'.local/r022s28e1-review';W.mkdir(exist_ok=True)
for p in [C/'LayerBitmapIntf.h',C/'replay_test.cpp',N/'common/visual/tsuki_title_root_replay.h']:shutil.copy2(p,W/p.name)
s=(N/'sdl3/visual/SDLOGLDrawDevice.cpp').read_text('utf-8')
a=s.index('                        std::shared_ptr<tTVPBaseBitmap> replay;',s.index('bool FinishFrame()'));b=s.index('                        Render.ResetSession();',a);publish=s[a:b]
a=s.index('    tTVPBaseBitmap *ReplayTarget() const');b=s.index('    int UploadBytes()',a);target=s[a:b]
inc='''class SourceBoundFinish {public:
 RootSegmentRegistry RootRegistry;RootCaptureLedger RootLedger;uint64_t RootGeneration=7,RootReplayGeneration=0;
 int SurfaceW=120,SurfaceH=80;bool GpuReady=false,Replayed=false;tTVPBaseBitmap*CpuFrame=nullptr;
 std::shared_ptr<tTVPBaseBitmap>RootReplayFrame;
 void TryFailureReplay(){\n'''+publish+'\n}\n'+target+'};\n'
(W/'finish_extract.inc').write_text(inc,'utf-8')
def body(anchor):
 a=s.index(anchor);i=s.index('{',a);depth=1;j=i+1
 while depth:
  if s[j]=='{':depth+=1
  elif s[j]=='}':depth-=1
  j+=1
 return s[a:j]
for anchor in ['void SetContext(','void ArmNextFrame(','bool BeginFrame(','void Abort(','void EndSession(']:
 q=body(anchor);assert 'RootReplayFrame.reset()' in q and 'RootReplayGeneration = 0' in q,anchor
cmd=['g++','-std=c++17','-O2',str(W/'replay_test.cpp'),str(R/'.local/r022s26-gpt-review/tvpgl.o')]+['-I'+str(N/x)for x in ['common/visual','common/visual/gl','common/tjs2','common/base']]+['-o',str(W/'replay_test.exe')]
p=subprocess.run(cmd,capture_output=True);(W/'compile.log').write_bytes(p.stdout+p.stderr);assert p.returncode==0,p.stderr.decode(errors='replace')
src=A/'r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp';p=subprocess.run([str(W/'replay_test.exe'),str(src)],cwd=W,capture_output=True);(W/'run.log').write_bytes(p.stdout+p.stderr);print((p.stdout+p.stderr).decode(errors='replace'));assert p.returncode==0
sha=lambda b:hashlib.sha256(b).hexdigest();results=[]
for name in ['copy','blt']:
 a=(W/(name+'-actual.rgba')).read_bytes();b=(W/(name+'-expected.rgba')).read_bytes();assert a==b and len(a)==120*80*4;results.append({'case':name,'bytes':len(a),'sha256':sha(a),'rgba_diff_bytes':sum(x!=y for x,y in zip(a,b)),'raster_calls':1})
e={'verdict':'SMALL_REPLAY_RGBA_AND_SOURCE_BOUND_PUBLICATION_VERIFIED','results':results,'source_header_sha256':sha((W/'tsuki_title_root_replay.h').read_bytes()),'same_as_production_header':(W/'tsuki_title_root_replay.h').read_bytes()==(N/'common/visual/tsuki_title_root_replay.h').read_bytes(),'source_bound_publish_sha256':sha((publish+target).encode()),'source_bmp_sha256':sha(src.read_bytes()),'stdout':str(W/'run.log'),'bitmap_shell_substituted':True,'blend_core':'current alpha_blend_func C reference, hda=false','current_native_window_executed':False,'android_verified':False,'performance_accepted':False}
(A/'docs/t3-collab/R022-S28E1-review-evidence.json').write_text(json.dumps(e,indent=2)+'\n','utf-8');print(json.dumps(e))
