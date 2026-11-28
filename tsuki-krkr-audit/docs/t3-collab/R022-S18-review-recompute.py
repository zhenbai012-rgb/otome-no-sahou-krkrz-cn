"""S18 bounded independent checks; extracted code uses substitute resources.
No current-native/Android execution is claimed.
"""
from pathlib import Path
import hashlib,json,subprocess,difflib,re,importlib.util
ROOT=Path(__file__).resolve().parents[3]
DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab'
CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core')
OUT=ROOT/'.local/r022s18-gpt-review';OUT.mkdir(exist_ok=True)
def sha(b):return hashlib.sha256(b).hexdigest()
def run(cmd,name,cwd=ROOT):
 p=subprocess.run([str(x) for x in cmd],cwd=cwd,capture_output=True)
 (OUT/(name+'.log')).write_bytes(p.stdout+p.stderr)
 assert p.returncode==0,(name,p.stderr[-1200:])
 return p.stdout.decode(errors='replace')
art=json.loads((DOC/'R022-S18-artifacts.json').read_text('utf-8'))
manifest=json.loads((DOC/'NIGHT-small-tasks-native-manifest-2026-11-28.json').read_text('utf-8'))
expected={Path(f['path']).as_posix():f for f in manifest['files']}
scratch=OUT/'original-patch-replay';scratch.mkdir(exist_ok=True)
for f in art['production']['files']:
 b=Path(f['before']['path']).read_bytes();assert sha(b)==f['before']['sha256']
 p=scratch/f['name'];p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b)
 assert sha(Path(f['after']['path']).read_bytes())==f['after']['sha256']
for reverse in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R']if reverse else []),art['production']['patch']['path']],f'original-{reverse}',scratch)
 for f in art['production']['files']:assert sha((scratch/f['name']).read_bytes())==f['before'if reverse else'after']['sha256']
cpp=(CORE/'common/visual/LayerIntf.cpp').read_text('utf-8')
block=cpp[cpp.index('\t// R022-S18: capture'):cpp.index('\tconst int status = g->RegisterProjectedLeaf(leaf);',cpp.index('\t// R022-S18: capture'))]
hdr=(CORE/'common/visual/tsuki_title_gpu.h').read_text('utf-8')
struct=hdr[hdr.index('struct ProjectedLayerAssociation'):hdr.index('struct ProjectedLeaf')]
patch=[];baseline=[]
for f in art['production']['files']:
 after=Path(f['after']['path']).read_bytes();before=after
 if f['name'].endswith('LayerIntf.cpp'):before=after.replace(block.replace('\n','\r\n').encode(),b'') if b'\r\n' in after else after.replace(block.encode(),b'')
 elif f['name'].endswith('tsuki_title_gpu.h'):
  nl='\r\n' if b'\r\n' in after else '\n'
  before=after.replace(struct.replace('\n',nl).encode(),b'').replace(('    ProjectedLayerAssociation layer_origin;'+nl).encode(),b'')
 else:
  before=after.replace(b'        rec.leaf.layer_origin.generation = ProjectedGeneration;\r\n',b'').replace(b'        rec.leaf.layer_origin.generation = ProjectedGeneration;\n',b'')
 want=expected[(CORE/f['name']).as_posix()]['sha256'];assert sha(before)==want,(f['name'],sha(before),want)
 p=OUT/'corrected-replay'/f['name'];p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(before)
 patch.extend(difflib.unified_diff(before.decode().splitlines(True),after.decode().splitlines(True),'a/'+f['name'],'b/'+f['name'],n=0))
 baseline.append({'name':f['name'],'before_sha256':sha(before),'after_sha256':sha(after)})
patchpath=DOC/'R022-S18-corrected-incremental.patch';patchpath.write_bytes(''.join(patch).encode())
for reverse in [False,True]:
 run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R']if reverse else []),patchpath],f'corrected-{reverse}',OUT/'corrected-replay')
 for f in baseline:assert sha((OUT/'corrected-replay'/f['name']).read_bytes())==f['before_sha256'if reverse else'after_sha256']
code='#include <cstdint>\n#include <cstdio>\n'+struct+r'''
const int ltBinder=0;
struct tTJSNI_BaseLayer{int type,order; tTJSNI_BaseLayer*parent;auto GetParent(){return parent;}int GetType(){return type;}int GetAbsoluteOrderIndex(){return order;}};
struct Leaf{ProjectedLayerAssociation layer_origin;};
Leaf collect(tTJSNI_BaseLayer*dl){Leaf leaf;
'''+block+r'''
return leaf;}
int main(){
 tTJSNI_BaseLayer base{1,0,nullptr},root{0,1900000,&base},node{2,3,&root};
 auto leaf=collect(&node);auto primary=collect(&base);
 bool ok=leaf.layer_origin.dest_type==2&&leaf.layer_origin.parent_is_binder&&leaf.layer_origin.parent_absolute==1900000&&leaf.layer_origin.grandparent_type==1&&!leaf.layer_origin.dest_is_primary;
 root.order=17;node.parent=nullptr;
 ok=ok&&leaf.layer_origin.parent_absolute==1900000&&primary.layer_origin.dest_is_primary;
 auto orphan=collect(&node);ok=ok&&orphan.layer_origin.parent_absolute==-1&&!orphan.layer_origin.parent_is_binder;
 std::printf("ASSOCIATION_EXTRACT copied=%d primary=%d orphan=%d\n",int(ok),int(primary.layer_origin.dest_is_primary),int(orphan.layer_origin.parent_absolute==-1));return ok?0:1;
}
'''
(OUT/'contract.cpp').write_text(code,'utf-8');run(['g++','-std=c++17',OUT/'contract.cpp','-o',OUT/'contract.exe'],'compile');run([OUT/'contract.exe'],'contract')
reparsed={}
summary=json.loads((DOC/'R022-S18-chain-summary.json').read_text('utf-8'))
for pose in [4500,9000]:
 f=summary[str(pose)];log=ROOT/f['log'];b=log.read_bytes();assert sha(b)==f['sha256']
 rows=[dict(x.split('=',1)for x in l.split('S01_DEST=',1)[1].split('|'))for l in b.decode('utf-8').splitlines()if 'S01_DEST='in l]
 assert len(rows)==f['records']
 assert all(r['parentIsRoot']=='1'and r['parentParentIsBase']=='1'and r['parentType']=='0'for r in rows)
 # isRoot compares owner.root, not the actual engine primary Layer.
 reparsed[str(pose)]={'records':len(rows),'isRoot_compares_owner_root_not_primary':True,'direct_primary_reachability_proven':False}
for f in art['native_build']['objects']+[art['native_build']['so']]+art['native_build']['logs']:
 assert sha(Path(f['path']).read_bytes())==f['sha256'],f['path']
host=json.loads((DOC/'R022-S18-host-chain-evidence.json').read_text('utf-8')) if (DOC/'R022-S18-host-chain-evidence.json').exists() else None
e={'verdict':'ACCEPT_STRUCTURAL_METADATA_ONLY_WITH_FORWARDING_CORRECTION','corrected_incremental':baseline,'patch_sha256':sha(patchpath.read_bytes()),'original_patch_contains_S14_hunks':True,'raw_log_reparse':reparsed,'association_assignment_excerpt_executed':True,'substitute_layers':True,'current_native_executed':False,'actual_primary_chain_proven':False,'host_base_chain_extra':host,'type_absolute_is_unique_identity':False,'android_verified':False,'performance_accepted':False}
(DOC/'R022-S18-review-evidence.json').write_text(json.dumps(e,indent=2)+'\n','utf-8')
print(json.dumps(e,indent=2))
