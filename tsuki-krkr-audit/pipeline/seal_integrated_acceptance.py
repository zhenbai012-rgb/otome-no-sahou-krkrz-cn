"""Seal a bounded capture correction after the full baseline acceptance."""
import json,subprocess,sys
from full_payload import ROOT,collect,script_fingerprint
WORK=ROOT/'build/integrated-acceptance'
def main():
    path=ROOT/'build/full-content/verified-inputs.json';before=json.loads(path.read_text(encoding='utf8'))
    old=before['android_script_fingerprint'];current=script_fingerprint(collect(android=True))
    changed={n:dict(before=old.get(n),after=h) for n,h in current.items() if old.get(n)!=h}
    assert all(n.startswith('system/') or n=='startup.tjs' for n in changed),changed
    tests=json.loads((WORK/'capture-regression.json').read_text());assert len(tests)==6 and all(x['exit_code']==0 for x in tests.values())
    subprocess.run([sys.executable,'-X','utf8',str(ROOT/'pipeline/full_content_workflow.py'),'--seal'],check=True)
    final=json.loads(path.read_text(encoding='utf8'))
    final['targeted_capture_update']=dict(changed=changed,tests=tests,
        source_basis='Original SaveThumPriority=999 excludes message/UI at 1000+, including independent ABMP auxiliary and wait roots',
        previous_full_acceptance_created=before['created'])
    path.write_text(json.dumps(final,ensure_ascii=False,indent=2),encoding='utf8')
    (WORK/'sealed-candidate.json').write_text(json.dumps(final,ensure_ascii=False,indent=2),encoding='utf8')
    print('SEALED_CAPTURE_CORRECTION',list(changed))
if __name__=='__main__':main()
