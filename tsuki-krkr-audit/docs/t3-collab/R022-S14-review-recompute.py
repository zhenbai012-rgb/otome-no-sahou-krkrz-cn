"""S14 shared scope + actual self-paint bodies and actual caller fragment.
Bitmap/window/receiver are explicit substitutes, reused from the S13 review.
"""
import ast,hashlib,json,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab'
CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual'
OUT=ROOT/'.local/r022s14-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S14-artifacts.json').read_text(encoding='utf-8'))
FIX=json.loads((DOC/'R022-S14-gpt-fix.json').read_text(encoding='utf-8'))
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def run(cmd,name,cwd=ROOT):
    p=subprocess.run([str(x) for x in cmd],cwd=cwd,capture_output=True)
    (OUT/(name+'.log')).write_bytes(p.stdout+p.stderr)
    assert p.returncode==0,(name,p.stderr[-1800:])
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
    run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R'] if rev else []),DOC/'R022-S14-gpt-wide-origin.patch'],'parent-'+str(rev),scratch)
    assert sha(p)==FIX['before_sha256' if rev else 'after_sha256']
run(['g++','-std=c++17','-O2','-I'+str(V),ART['host_contract']['harness']['path'],'-o',OUT/'contract.exe'],'contract-build')
assert 'failures=0' in run([OUT/'contract.exe'],'contract-run')
# Reuse the previous review resource substitutes, not a second production path.
tree=ast.parse((DOC/'R022-S13-review-recompute.py').read_text(encoding='utf-8'))
vals={}
for n in tree.body:
    if isinstance(n,ast.Assign) and len(n.targets)==1 and isinstance(n.targets[0],ast.Name) and n.targets[0].id in ('prefix','suffix'):
        vals[n.targets[0].id]=ast.literal_eval(n.value)
def method(txt,name):
    a=txt.index('void tTJSNI_BaseLayer::'+name+'(');i=txt.index('{',a)+1;dep=1
    while dep:
        if txt[i]=='{':dep+=1
        elif txt[i]=='}':dep-=1
        i+=1
    return txt[a:i]
txt=(V/'LayerIntf.cpp').read_text(encoding='utf-8');body='\n'.join(method(txt,n) for n in ['CopySelfForRect','CopySelf'])
scope=txt.index('TsukiTitleGpu::RootSelfObservationScope observe(')
start=txt.rfind('tTVPRect r(*it);',0,scope);end=txt.index('r.top, r);',scope)+len('r.top, r);')
fragment=txt[start:end]
assert 'r.add_offsets(-UpdateOfsX, -UpdateOfsY)' in fragment
prefix=vals['prefix'].replace(' void CopySelfForRect(tTVPBaseBitmap*,int,int,const tTVPRect&);',' void ChildClear(const tTVPRect&);\n void CopySelfForRect(tTVPBaseBitmap*,int,int,const tTVPRect&);')
caller='''\nvoid tTJSNI_BaseLayer::ChildClear(const tTVPRect&logicalRoot){
bool capture_root=gpu.active;auto*title_gpu=&gpu;auto it=&logicalRoot;
'''+fragment+'\n}\n'
suffix=vals['suffix']
a=suffix.index(' // The existing DrawCompleted caller');b=suffix.index(' std::printf("SELF_BODY_LIMITED',a)
extra=r'''
 // Execute the exact real child-clear call fragment with the real self bodies.
 for(bool hole:{false,true}){
  std::vector<uint32_t>before;
  for(bool active:{false,true}){
   gpu.active=active;gpu.items.clear();tTVPBaseBitmap d(48,40,0x87654321u);
   tTJSNI_BaseLayer l;l.UpdateBitmapForChild=&d;l.UpdateOfsX=10;l.UpdateOfsY=20;
   if(hole)l.UpdateExcludeRect={6,3,8,8};
   l.ChildClear({12,23,22,28});
   std::ofstream raw(outdir+"/child"+std::to_string(hole)+(active?"-on.bgra":"-off.bgra"),std::ios::binary);
   raw.write(reinterpret_cast<const char*>(d.pix.data()),d.pix.size()*4);
   if(!active)before=d.pix;
   else{
    if(before!=d.pix)++failures;
    if(gpu.items.size()!=(hole?2:1))++failures;
    for(size_t k=0;k<gpu.items.size();++k){auto &p=gpu.items[k];
     if(p.logical.left!=p.dest.left+10||p.logical.top!=p.dest.top+20)++failures;
     std::printf("REAL_CALLER hole=%d region=%zu buffer=%d,%d logical=%d,%d color=%08x\n",int(hole),k,p.dest.left,p.dest.top,p.logical.left,p.logical.top,p.color);
    }
    if(hole)for(int y=3;y<8;++y)for(int x=6;x<8;++x)if(d.pix[y*48+x]!=0x87654321u)++failures;
   }
   int dx=0,dy=0;if(TsukiTitleGpu::CurrentRootSelfOffset(&l,&d,dx,dy))++failures;
  }
 }
 TsukiTitleGpu::RootSelfInput bad;bad.dest_w=80;bad.dest_h=60;
 bad.logical_x=2;bad.logical_y=3;bad.logical_w=9;bad.logical_h=7;
 bad.logical_delta_x=2147483647;
 bool upper=TsukiTitleGpu::ClassifyRootSelf(bad).kind==TsukiTitleGpu::RootSelfKind::Unsupported;
 bad.logical_x=(-2147483647-1);bad.logical_delta_x=-1;
 bool lower=TsukiTitleGpu::ClassifyRootSelf(bad).kind==TsukiTitleGpu::RootSelfKind::Unsupported;
 bad.logical_x=2;bad.logical_delta_x=0;bad.dest_x=2147483647;
 bool dest=TsukiTitleGpu::ClassifyRootSelf(bad).kind==TsukiTitleGpu::RootSelfKind::Unsupported;
 if(!upper||!lower||!dest)++failures;
 std::printf("WIDE_GUARDS upper=%d lower=%d dest=%d\n",int(upper),int(lower),int(dest));
'''
suffix=suffix[:a]+extra+suffix[b:]
p=OUT/'actual-origin.cpp';p.write_text(prefix+body+caller+suffix,encoding='utf-8')
run(['g++','-std=c++17','-O2','-I'+str(V),p,'-o',OUT/'actual-origin.exe'],'actual-build')
log=run([OUT/'actual-origin.exe',OUT],'actual-run');assert 'failures=0' in log and 'logical=12,23' in log and 'WIDE_GUARDS upper=1 lower=1 dest=1' in log
raw={}
for key in ['mode'+str(i) for i in range(5)]+['child0','child1']:
    a=OUT/(key+'-off.bgra');b=OUT/(key+'-on.bgra');assert a.read_bytes()==b.read_bytes() and a.stat().st_size==7680
    raw[key]={'bytes':7680,'different_bytes':0,'sha256':sha(a)}
ev={'verdict':'ACCEPT_ROOT_SELF_LOGICAL_ORIGIN_WITH_PARENT_WIDE_GUARDS','patch_replay':True,'parent_fixes':FIX,
    'real_call_fragment_and_self_bodies_extracted':True,'substitute_resources':True,'raw':raw,
    'logical_origin_reconstructed':True,'exclusion_two_regions_and_hole':True,'wide_overflow_rejected':True,
    'native_bitmap_kernel_executed':False,'native_executed':False,'android_verified':False,'performance_accepted':False}
b=DOC/'R022-S14-gpt-build.json'
if b.exists():ev['native_build']=json.loads(b.read_text(encoding='utf-8'))
(DOC/'R022-S14-review-evidence.json').write_text(json.dumps(ev,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'patch':True,'caller_origin_fixed':True,'small_canvas_pairs':len(raw),'native_executed':False}))
