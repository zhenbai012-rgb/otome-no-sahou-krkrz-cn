"""R018 narrow review corrections: real production unlock/reset/random helpers.

Builds one bounded host media subset. Does not run the old matrix,
title cadence, GPU, Android, or a benchmark. Host engine is globally muted.
"""
import sys, json, os, shutil, hashlib
from pathlib import Path

AUDIT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(AUDIT/'pipeline'))
import r018_host as H
from stage_integrated import write_compact

fixture=r'''
kag.visible=false;
global.R18G=%[done:false,checks:0,fail:0];
global.R18G.check=function(ok,name){global.R18G.checks++;if(!ok)global.R18G.fail++;global.Debug.message("R018_REVIEW_CHECK "+name+"="+int(ok));};
global.R18G.tick=function(){
 if(global.R18G.done || typeof global.QSysVoice=="undefined" || typeof global.CFG=="undefined")return;
 global.R18G.done=true;
 var q=global.QSysVoice,c=global.CFG,codes=["LUN","MIN","UFJ","MIZ"],names=global.QSysVoiceData.randomlist;
 global.sf.routeValues=%[];
 for(var i=0;i<4;i++)delete global.Q["SystemVoiceEnable_"+codes[i]];
 var can=function(){return global.CFG.canOperate(%[action:"SystemVoice",argument:"random"]);};
 for(var i=0;i<=4;i++){
  global.R18G.check(can()==(i==4),"random_unlocked_count_"+i);
  if(i<4)global.Q["SystemVoiceEnable_"+codes[i]]=0;
 }
 global.R18G.check(c.canOperate(%[action:"SystemVoice",argument:names[0]]),"zero_value_role_enabled");
 delete global.Q.SystemVoiceEnable_MIZ;global.sf.routeValues.SystemVoiceEnable_MIZ=0;
 global.R18G.check(can(),"all_exists_across_stores");
 q.setSelected(names[0]);c.open();c.page="sound";c.resetPage();
 global.R18G.check(q.selected()=="none" && global.Q.SystemVoice=="none" && global.sf.routeValues.SystemVoice=="none" && global.sf.sourceConfig.SystemVoice=="none","reset_sound_sync_all_mirrors");
 global.R18G.check(q.play("config").reason=="none","reset_sound_silent");
 delete global.sf.SystemVoiceRandomNo;var r=q.resolve("config","random");
 global.R18G.check(global.sf.SystemVoiceRandomNo!=0,"original_svar_default_zero_skips_first_role");
 global.sf.SystemVoiceRandomNo=0;var original=global.Math.random;
 global.Math.random=function(){return 0;};r=q.resolve("config","random");global.Math.random=original;
 global.R18G.check(global.sf.SystemVoiceRandomNo!=0 && r.reason=="ok","bounded_rng_does_not_repeat");
 global.R18G.check(q.play("save").reason=="empty_event","save_stays_empty");
 global.R18G.check(q.play("load",names[0]).reason=="ok" && global.kag.se[15].status=="play","real_ogg_load_play");
 global.Debug.message("R018_REVIEW_END checks="+global.R18G.checks+" fail="+global.R18G.fail);
 global.System.exit();
};
global.R18G.timer=new global.Timer(global.R18G.tick,"");global.R18G.timer.interval=20;global.R18G.timer.enabled=true;
'''

def main():
    base=AUDIT.parent/'.local/R018-review-targeted'
    case=base/'checks3'
    if case.exists() and any(case.iterdir()): raise RuntimeError('Refusing to overwrite existing evidence')
    base.mkdir(parents=True,exist_ok=True)
    (base/'.review-work.json').write_text('{"task":"R018 GPT review"}\n')
    H.WORK=base
    assert case.resolve().is_relative_to((AUDIT.parent/'.local').resolve())
    # Use the same host-only module-order entry as the original narrow matrix;
    # the bounded media subset intentionally does not carry Logo movie frames.
    from xp3_reader import XP3Reader
    old=XP3Reader((AUDIT/'r018-work/run/sysvoice2/patch.xp3').read_bytes())
    H.prepare('checks3',fixture,first_override=old.read('scenario/first.ks').decode('utf-16'))
    code,log,_=H.run('checks3',timeout=25)
    checks=[l.split('R018_REVIEW_CHECK ',1)[1] for l in log.splitlines() if 'R018_REVIEW_CHECK ' in l]
    ends=[l for l in log.splitlines() if 'R018_REVIEW_END ' in l]
    result=dict(exit_code=code,checks=checks,end=ends,checks_ok=len(checks)==13 and all(x.endswith('=1') for x in checks),
                exception_blocks=log.count('An exception occured'),
                host_finalize_exceptions=log.lower().count('an exception occured at buttonlayer.tjs'),host_muted=True,
                log=str(case/'stdout.txt'),patch_sha256=hashlib.sha256((case/'patch.xp3').read_bytes()).hexdigest())
    (AUDIT/'docs/t3-collab/R018-review-targeted.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))
    return 0 if result['checks_ok'] and len(ends)==1 and 'fail=0' in ends[0] else 1

if __name__=='__main__': raise SystemExit(main())
