"""One muted real-host pose: disambiguate fore.base and primary (not native)."""
from pathlib import Path
import importlib.util,json,hashlib
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab'
OUT=ROOT/'.local/r022s18-gpt-host'
assert not OUT.exists(),'Use preserved result; do not overwrite evidence'
OUT.mkdir();(OUT/'cases').mkdir()
spec=importlib.util.spec_from_file_location('s18_host',DOC/'r022s18/run_chain.py')
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
m.OUT=OUT;m.CASE_ROOT=OUT/'cases';m.H19.WORK=OUT/'cases'
extra=r'''
     if(global.AB.regN==1){
      var bb=global.kag.fore.base,pp=global.kag.primaryLayer;
      global.AB.note("BASECHAIN","baseIsPrimary="+int(bb===pp)+"|baseType="+int(bb.type)+"|baseParentVoid="+int(bb.parent===void)+"|baseParentIsPrimary="+int(bb.parent===pp)+"|rootParentIsPrimary="+int(pq.parent===pp)+"|primaryType="+int(pp.type));
     }
'''
m.FIXTURE=m.FIXTURE.replace('     var pq=global.QTitle.owner.root;','     var pq=global.QTitle.owner.root;'+extra)
assert 'BASECHAIN'in m.FIXTURE
r=m.run_case(m.NEW_SRC,'gpt-s18-chain','rec',4500,timeout=60)
log=Path(r['log']).read_text('utf-8');rows=[l for l in log.splitlines()if 'S01_BASECHAIN='in l]
assert r['exit']==0 and len(rows)==1,(r['exit'],rows,r['failures'])
e={'exit':r['exit'],'base_chain':dict(x.split('=',1)for x in rows[0].split('S01_BASECHAIN=',1)[1].split('|')),'log':r['log'],'log_sha256':hashlib.sha256(Path(r['log']).read_bytes()).hexdigest(),'host':'2017 Windows KAG; global host muted','current_native_executed':False}
(DOC/'R022-S18-host-chain-evidence.json').write_text(json.dumps(e,indent=2)+'\n','utf-8');print(json.dumps(e,indent=2))
