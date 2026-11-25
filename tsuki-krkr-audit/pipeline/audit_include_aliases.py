"""Verify mixed-encoding include names against every paired original script.

Identity is verified for every call site. Native validation of the scoped
cleanup programs is separate from complete object/route rendering support.
"""
from collections import Counter
import hashlib
import json
from pathlib import Path
from convert_s3 import decode_script,scenario_lines
from qlie_templates import driver,include_files

ROOT=Path(__file__).resolve().parents[1]
EXPECTED={'僔儍僢僞ー僄儞僪':'シャッターエンド','僔儍僢僞ー僄儞僪2':'シャッターエンド2'}


def main():
    sources={};sites=[];counts=Counter();pairs=0
    def scan(p):
        sources[p.relative_to(ROOT).as_posix()]=hashlib.sha256(p.read_bytes()).hexdigest()
        text=decode_script(p.read_bytes())
        return driver(text),[(i,l.strip().split(',',1)[1].strip('"')) for i,l in enumerate(scenario_lines(text),1) if l.strip().startswith('^include,')]
    for cn in sorted((ROOT/'scenario_cn').rglob('*.s')):
        jp=ROOT/'scenario_merged'/cn.relative_to(ROOT/'scenario_cn');assert jp.is_file(),jp
        cf,cs=scan(cn);jf,js=scan(jp);assert cf==jf and len(cs)==len(js),(cn,'include sequence/driver differs')
        pairs+=1
        for ordinal,((cl,ct),(jl,jt)) in enumerate(zip(cs,js)):
            if ct==jt:continue
            assert EXPECTED.get(ct)==jt,(cn,cl,ct,jt,'unreviewed include difference')
            target=include_files(cf).get(jt.lower());assert target,(cf,jt)
            assert ct.lower() not in include_files(cf),'Alias no longer needed'
            # All other include names and occurrence order match exactly. No
            # nearest filename, transliteration fallback or cross-driver merge.
            sources[target.relative_to(ROOT).as_posix()]=hashlib.sha256(target.read_bytes()).hexdigest()
            sites.append(dict(chinese=cn.relative_to(ROOT).as_posix(),line=cl,original=jp.relative_to(ROOT).as_posix(),original_line=jl,
                              ordinal=ordinal,driver=cf,alias=ct,target=jt,resolved=target.relative_to(ROOT).as_posix()))
            counts[(cf,ct,jt)]+=1
    assert len(sites)==376 and pairs==280,(pairs,len(sites))
    report=dict(ok=True,paired_scripts=pairs,matched_references=len(sites),unique_aliases=len(EXPECTED),
                groups=[dict(driver=k[0],alias=k[1],target=k[2],count=v) for k,v in sorted(counts.items())],
                sources=sources,sites=sites,runtime_enabled=True,
                runtime_scope='cleanup_contract.py + qlie_cleanup.ks; source reset/hide/stop and retained catch; not complete object rendering',
                remaining='Shutter ABM presentation, 3D/nested/generator rendering and full route execution remain separate gaps')
    dest=ROOT/'build/fidelity/include-alias-audit.json';dest.parent.mkdir(parents=True,exist_ok=True)
    dest.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:report[k] for k in ['ok','paired_scripts','matched_references','unique_aliases','groups','runtime_enabled']},ensure_ascii=False,indent=2))


if __name__=='__main__':main()
