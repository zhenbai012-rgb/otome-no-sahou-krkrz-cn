"""Targeted real TJS affine entry verification; not current native/Android."""
from pathlib import Path
import hashlib, importlib.util, json, os, shutil, subprocess, sys, difflib

ROOT=Path(__file__).resolve().parents[3]
AUDIT=ROOT/'tsuki-krkr-audit'; DOC=AUDIT/'docs/t3-collab'
OUT=ROOT/'.local/r022s25-gpt-review'; OUT.mkdir(parents=True,exist_ok=True)
spec=importlib.util.spec_from_file_location('s25',DOC/'r022s25/run_s25_s05.py')
M=importlib.util.module_from_spec(spec);spec.loader.exec_module(M)
M.OUT=OUT
from host_process import wait_engine
ART=json.loads((DOC/'R022-S25-artifacts.json').read_text('utf-8'))
def sha(b):return hashlib.sha256(b).hexdigest()
for f in ART['production']['files']:
 assert sha(Path(f['before']['path']).read_bytes())==f['before']['sha256']
for f in ART['native_build']['objects']+[ART['native_build']['so']]:
 assert sha(Path(f['path']).read_bytes())==f['sha256']
# The child patch is reviewed independently of the subsequent parent fix.
scratch=OUT/'patch-replay'
def patch_name(f):return ('tsuki-krkr-audit/' if f['name'].startswith('krkr/')else '')+f['name']
for f in ART['production']['files']:
 p=scratch/patch_name(f);p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(Path(f['before']['path']).read_bytes())
for reverse in [False,True]:
 p=subprocess.run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R']if reverse else[]),ART['production']['patch']['path']],cwd=scratch,capture_output=True)
 assert p.returncode==0,p.stderr
 for f in ART['production']['files']:assert sha((scratch/patch_name(f)).read_bytes())==f['before'if reverse else'after']['sha256']

base=AUDIT/'r019-work/run/r022s05-new-quadstub-9000'
reference=base/'s05cap/frame.bmp';expected=reference.read_bytes()
assert sha(expected)==ART['host']['frame_sha256']
original_fixture=M.FIXTURE
# Log actual receiver type, then exercise unknown and missing return paths too.
original_fixture=original_fixture.replace('var sm=global.Layer.qlieTitleGpuPetal;',
 'var sm=global.Layer.qlieTitleGpuPetal;global.AB.note("TYPE",typeof sm);')
needle='global.Layer.qlieTitleGpuPetal=sm;'
extra=''
for name,body in [('FRACTION','return 2.9;'),('STRING','return "2";'),('THROW','throw "EXPECTED_DIRECT";')]:
 extra+='global.Layer.qlieTitleGpuPetal=function(){'+body+'};global.AB.note("CONTRACT'+name+'",global.QABMP.titlePetalEntry(q.owner.root,q.surface,[0,0,79,66],[1,0,0,0,1,0,0,0,1,0,0,0],255,0,0,0,79,66));\n'
extra+='delete global.Layer.qlieTitleGpuPetal;global.AB.note("CONTRACTMISSING",global.QABMP.titlePetalEntry(q.owner.root,q.surface,[0,0,79,66],[1,0,0,0,1,0,0,0,1,0,0,0],255,0,0,0,79,66));\n'
original_fixture=original_fixture.replace(needle,extra+needle)
original_fixture=original_fixture.replace('return global.AB.mode=="petal1"?1:2;',
 'if(global.AB.mode=="throw")throw "EXPECTED_AFFINE";return global.AB.mode=="zero"?0:(global.AB.mode=="petal1"?1:2);')
original_fixture=original_fixture.replace('if(global.AB.mode=="throw" && global.AB.regN==1)throw "S05_THROW";','')
original_fixture=original_fixture.replace('return global.AB.mode=="zero"?0:2;','return 2;')
# No per-leaf image export required here; logs still contain all real leaf calls.
original_fixture=original_fixture.replace('layer.saveLayerImage(global.AB.dir+n,"bmp32");return n;','return n;')

def prepare_slot(slot,patch,fixture):
 p=OUT/f'slot{slot}'
 if p.exists():
  assert p.resolve().parent==OUT.resolve() and (p/'parent-controlled.marker').is_file()
  shutil.rmtree(p)
 p.mkdir();(p/'parent-controlled.marker').write_text('R022-S25 targeted parent test','utf-8')
 files=M.XP3Reader(patch.read_bytes());files={n:files.read(n)for n in files.files}
 M.H.desktop_startup(files,fixture);files['scenario/first.ks']=M.H.utf16(M.H19.TEST_FIRST)
 M.write_compact(p/'patch.xp3',files,compress_scripts=True)
 for n in ['data.xp3','tvpwin32.exe']:os.link(base/n,p/n)
 shutil.copytree(base/'plugin',p/'plugin');(p/'s05cap').mkdir();(p/'userdata').mkdir()
 return p

results={}
for i,mode in enumerate(['quadstub','petal1','zero','throw']):
 patch=M.patch_for(M.NEW_SRC,'gpt-review')
 fixture=original_fixture.replace('__MODE__',mode).replace('__POSE__','9000').replace('__ARM__','1')
 case=prepare_slot(i%2,patch,fixture)
 with (case/'stdout.txt').open('wb')as f:
  proc=subprocess.Popen([str(case/'tvpwin32.exe'),'-readencoding=Shift_JIS','-datapath='+str(case/'userdata')],cwd=case,stdout=f,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
  try:code=wait_engine(proc,60)
  except subprocess.TimeoutExpired:proc.terminate();proc.wait();raise
 log=(case/'stdout.txt').read_bytes().decode('cp932',errors='replace');(OUT/(mode+'.log')).write_text(log,'utf-8')
 assert code==0 and 'S05_DONE=1'in log and 'S05_FAIL'not in log,(mode,code,log[-1800:])
 frame=(case/'s05cap/frame.bmp').read_bytes();(OUT/(mode+'.bmp')).write_bytes(frame)
 assert frame==expected,(mode,'frame differs')
 affine=[l for l in log.splitlines()if 'S05_TRACE=E|'in l and '|sak=1|'in l]
 areg=[l for l in log.splitlines()if 'S05_AREG='in l];qreg=[l for l in log.splitlines()if 'S05_QREG='in l]
 contracts={}
 for line in log.splitlines():
  if 'S05_CONTRACT'in line:
   k,v=line.split('S05_CONTRACT',1)[1].split('=',1);contracts[k]=v
 assert contracts=={'1':'0','2':'2','0':'0','FRACTION':'0','STRING':'0','THROW':'0','MISSING':'0'},contracts
 state=next(l.split('S05_STATE=',1)[1]for l in log.splitlines()if 'S05_STATE='in l)
 state=dict(k.split('=',1)for k in state.split('|'))
 assert len(affine)==7 and len(qreg)==73 and len(areg)==(7 if mode=='quadstub'else 1)
 results[mode]=dict(exit=code,affine_trace=len(affine),affine_calls=len(areg),projected_calls=len(qreg),contracts=contracts,state=state,frame_sha256=sha(frame),diff_bytes=0)
 print(mode,'affine_calls',len(areg),'projected',len(qreg),'frame diff0',flush=True)
 # Bounded: only the two latest source-only media links/test packages remain.
for field in ['nodeIndex','nodes','clocks','sounds','mathRand','raster','pixels','paint','loads','shared']:
 assert len({r['state'][field]for r in results.values()})==1,(field,results)
child_log=Path(ART['host']['log_quad']['path']).read_text('utf-8-sig')
assert 'S05_CONTRACT2=0'in child_log and 'S05_AREG='not in child_log
baseline_state=dict(k.split('=',1)for k in next(l.split('S05_STATE=',1)[1]for l in child_log.splitlines()if 'S05_STATE='in l).split('|'))
for field in ['nodeIndex','nodes','clocks','sounds','mathRand','raster','pixels','paint','loads','shared']:
 assert all(r['state'][field]==baseline_state[field]for r in results.values()),field
e=dict(verdict='ACCEPT_AFFINE_RECORD_ONLY_AFTER_PARENT_TJS_GUARD_FIX',production_review_fix=True,child_stub_ineffective_claim_corrected=True,results=results,native_mapping_source_verified=True,native_method_executed=False,android_verified=False,performance_accepted=False)
before=(OUT/'qlie_abmp.before-review.ks').read_bytes();after=M.NEW_SRC.read_bytes();name='tsuki-krkr-audit/krkr/system/qlie_abmp.ks'
pp=DOC/'R022-S25-gpt-affine-guard.patch'
pp.write_bytes(''.join(difflib.unified_diff(before.decode('utf-8-sig').splitlines(True),after.decode('utf-8-sig').splitlines(True),fromfile='a/'+name,tofile='b/'+name)).encode('utf-8'))
ps=OUT/'parent-patch-check';q=ps/name;q.parent.mkdir(parents=True,exist_ok=True);q.write_bytes(before)
for rev in [False,True]:
 p=subprocess.run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R']if rev else[]),str(pp)],cwd=ps,capture_output=True);assert p.returncode==0,p.stderr;assert q.read_bytes()==(before if rev else after)
assert sha(Path(ART['production']['files'][1]['after']['path']).read_bytes())==ART['production']['files'][1]['after']['sha256']
e['parent_fix']=dict(before_sha256=sha(before),after_sha256=sha(after),patch=str(pp),patch_sha256=sha(pp.read_bytes()),forward_reverse_exact=True,actual_TJS_function_type='Object',native_source_unchanged_from_child=True,new_native_build_required=False)
(DOC/'R022-S25-review-evidence.json').write_text(json.dumps(e,indent=2)+'\n','utf-8')
print('S25_PARENT_REVIEW_PASS',flush=True)
