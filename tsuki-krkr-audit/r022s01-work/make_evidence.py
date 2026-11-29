import hashlib
import json
from pathlib import Path

AUDIT = Path(r'D:/Projects/tsuki-otome/tsuki-krkr-audit')
OUT = AUDIT / 'r022s01-work'
RUN = AUDIT / 'r019-work' / 'run'
RUNNER = AUDIT / 'docs/t3-collab/r022s01/run_contract.py'
COMPARE = AUDIT / 'docs/t3-collab/r022s01/compare_contract.py'
BEFORE = AUDIT / 'docs/t3-collab/r022s01/qlie_abmp.before.ks'
PROD = AUDIT / 'krkr/system/qlie_abmp.ks'
ENGINE = AUDIT / 'runtime/run/tvpwin32.exe'
BASE_PATCH = AUDIT / 'r019-work/out/patch.xp3'


def sha(path: Path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def hinfo(path: Path):
    return dict(path=str(path), bytes=path.stat().st_size, sha256=sha(path))


results = json.loads((OUT / 'contract-results.json').read_text(encoding='utf-8'))
compare = json.loads((OUT / 'contract-compare.json').read_text(encoding='utf-8'))
summary = dict(
    identity=dict(
        round='R022-S01',
        task='docs/t3-collab/R022-S01-task-dsh-2026-11-27.md',
        dispatch='docs/t3-collab/R022-S01-dispatch.json',
        task_id='node:delegated-task:command%3Amcp%3Aaa6fe689-ad49-4262-85a0-74fc743877c8%3Adelegate-task%3Atsuki-R022-S01-generic-entry-dsh-flash1017',
        thread_id='thread:delegated-task:command%3Amcp%3Aaa6fe689-ad49-4262-85a0-74fc743877c8%3Adelegate-task%3Atsuki-R022-S01-generic-entry-dsh-flash1017',
        provider='deepseek-harness', driver='acpRegistry',
        requested_model='["qw","deepseek-v4.1-flash-1017"]', executed_model='unknown',
        task_baseline_commit='1f7deec2e3feea95c8caa1b4a082993850c1c6f7',
        source_baseline_commit='c054ec3df1f53caecd473336b8a97611ff110926',
    ),
    production=dict(
        file='krkr/system/qlie_abmp.ks', before=hinfo(BEFORE), after=hinfo(PROD),
        diff_stat='63 insertions(+), 12 deletions(-)',
    ),
    harness=dict(runner=hinfo(RUNNER), compare=hinfo(COMPARE),
                 engine=hinfo(ENGINE), base_patch=hinfo(BASE_PATCH),
                 results=hinfo(OUT / 'contract-results.json'),
                 comparison=hinfo(OUT / 'contract-compare.json')),
    poses={}, negative=compare['negative'], throwing=compare['throwing'], probe=compare['probe'],
    premise=dict(
        real_path='back.b(e4114f2f) -> Back_Compo(d431a6a1) -> Particle kind20 -> P_Sakura(b0afdd05b53e09f19e9ece62)',
        particle_container_depth=0,
        p_sakura_depth=1000,
        p_sakura_motions=4,
        simple_particle_plan=4,
        leaf_route='particleLeaf fast plan -> emit/emitQuad; no depth-0 generic tree for this data',
        actual_entry_gap='projected leaves bypassed emit() through emitQuad(); affine leaves reached emit() only',
    ),
    not_run=[
        'native/GPU petal submission and actual GPU draw',
        'full GPU failure transaction / next-frame fallback',
        'Android/device pixel or performance',
        'shader/native/APK/build changes',
        'depth-0 generic-tree positive path with real title P_Sakura (not reachable: plan=4)',
        'sound-event noninterference beyond count equality (title poses have sounds=0)',
    ],
)

for pose in ('4500', '9000'):
    key = f'new-rec-{pose}'
    rec = results[key]
    logs = (OUT / f'r022s01-{key}.log').read_text(encoding='utf-8', errors='replace')
    plan = [l.strip() for l in logs.splitlines() if 'S01_PLAN=' in l][:1]
    path = [l.strip() for l in logs.splitlines() if 'S01_PATH=' in l][:2]
    frames = {}
    for fk in (f'before-off-{pose}', f'new-off-{pose}', f'new-rec-{pose}'):
        p = RUN / f'r022s01-{fk}' / 's01cap' / 'frame.bmp'
        frames[fk] = hinfo(p)
    case = json.loads((RUN / f'r022s01-{key}' / 'case.json').read_text(encoding='utf-8'))
    sak = [t for t in rec['trace'] if t.get('sak') == '1']
    summary['poses'][pose] = dict(
        key=key, case_dir=str(RUN / f'r022s01-{key}'),
        opened=rec['opened'], plan=plan, path=path,
        node_index=rec['state']['nodeIndex'], nodes=rec['state']['nodes'],
        clock_state=rec['state']['clocks'], sounds=rec['state']['sounds'],
        math_rand_calls=rec['state']['mathRand'], raster=rec['state']['raster'],
        pixels=rec['state']['pixels'], paint=rec['state']['paint'],
        resize=rec['state']['resize'], loads=rec['state']['loads'],
        shared=rec['state']['shared'], registrations=len(rec['reg']),
        sak_trace=len(sak), quad=sum(1 for t in rec['trace'] if t.get('sak') == '1' and t.get('type') == 'Q'),
        affine=sum(1 for t in rec['trace'] if t.get('sak') == '1' and t.get('type') == 'E'),
        first_registration=rec['reg'][0], last_registration=rec['reg'][-1],
        frames=frames,
        patch=case['patch'], data=case['data'], log=hinfo(OUT / f'r022s01-{key}.log'),
        checks=compare['poses'][pose],
    )

(OUT / 'evidence-summary.json').write_text(json.dumps(summary, ensure_ascii=False, indent=1), encoding='utf-8')
print(json.dumps(dict(production=summary['production'], harness=summary['harness'],
                      poses={k: dict(registrations=v['registrations'], sak=v['sak_trace'],
                                     quad=v['quad'], affine=v['affine'], nodes=v['nodes'])
                             for k, v in summary['poses'].items()},
                      files=[str(OUT / 'evidence-summary.json')]), ensure_ascii=False, indent=1))