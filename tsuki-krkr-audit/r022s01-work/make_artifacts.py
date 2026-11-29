import json
from pathlib import Path

AUDIT = Path(r'D:/Projects/tsuki-otome/tsuki-krkr-audit')
OUT = AUDIT / 'r022s01-work'
s = json.loads((OUT / 'evidence-summary.json').read_text(encoding='utf-8'))
c = json.loads((OUT / 'contract-compare.json').read_text(encoding='utf-8'))
r = json.loads((OUT / 'contract-results.json').read_text(encoding='utf-8'))

art = {
    'round': 'R022-S01',
    'title': '真实标题 P_Sakura 叶绘制到达同一生产登记入口 / CPU 不变性',
    'verdict': 'ENTRY_CONTRACT_VERIFIED',
    'verdict_scope': 'entry contract + CPU invariance only; not GPU render, not full RGBA GPU, not Android/performance',
    'premise_correction': True,
    'gpu_default': False,
    'android_verified': False,
    'apk': None,
    'identity': s['identity'],
    'baseline': {
        'task_baseline_commit': s['identity']['task_baseline_commit'],
        'source_baseline_commit': s['identity']['source_baseline_commit'],
        'production_before': s['production']['before'],
        'production_after': s['production']['after'],
        'production_commit': '382acee179353db7dbbf3f99c973e1b317f054ba',
        'production_diff': {
            'file': 'tsuki-krkr-audit/krkr/system/qlie_abmp.ks',
            'diff_stat': s['production']['diff_stat'],
            'diff_sha256': 'eebbe604986c951fb52839c424685349d042a3cba06b29c9d72dca5180226278',
            'other_production_files_modified': [],
            'title_ks_modified': False,
            'shader_native_cmake_launcher_media_modified': False,
        },
    },
    'premise': s['premise'],
    'harness': {
        'runner': s['harness']['runner'],
        'compare': s['harness']['compare'],
        'engine': s['harness']['engine'],
        'base_patch': s['harness']['base_patch'],
        'contract_results': s['harness']['results'],
        'contract_compare': s['harness']['comparison'],
        'evidence_summary': str(OUT / 'evidence-summary.json'),
        'commands': [
            {'command': 'py -3.14 -X utf8 tsuki-krkr-audit/docs/t3-collab/r022s01/run_contract.py', 'exit_code': 0},
            {'command': 'py -3.14 -X utf8 tsuki-krkr-audit/docs/t3-collab/r022s01/compare_contract.py', 'exit_code': 0},
        ],
        'host_audio_muted': True,
        'engine_identity': '2017 stock tvpwin32.exe, CPU host; no project native/GPU symbols',
    },
    'poses': {},
    'negative': c['negative'],
    'throwing_receiver': c['throwing'],
    'alpha_probe': c['probe'],
    'not_run': s['not_run'],
    'evidence': {
        'work_dir': str(OUT),
        'case_dirs': [v['case_dir'] for v in s['poses'].values()],
        'report': str(AUDIT / 'docs/t3-collab/R022-S01-report-2026-11-27.md'),
        'note': 'r022s01-work and r019-work/run evidence are intentionally not committed; hashes below bind them.',
    },
    'committed_files': [
        'tsuki-krkr-audit/krkr/system/qlie_abmp.ks',
        'tsuki-krkr-audit/docs/t3-collab/r022s01/run_contract.py',
        'tsuki-krkr-audit/docs/t3-collab/r022s01/compare_contract.py',
        'tsuki-krkr-audit/docs/t3-collab/r022s01/qlie_abmp.before.ks',
        'tsuki-krkr-audit/docs/t3-collab/R022-S01-report-2026-11-27.md',
        'tsuki-krkr-audit/docs/t3-collab/R022-S01-artifacts.json',
    ],
    'not_committed': [
        'r022s01-work/ (logs, images, contract JSONs, evidence summary)',
        'r019-work/ and r018-work/ existing work dirs',
        'GPT task/dispatch/state/review/authorization files',
        'native/Android dirty trees, APK/media',
        'old untracked work directories',
    ],
}
for pose, v in s['poses'].items():
    comp = c['poses'][pose]
    art['poses'][pose] = {
        'pose_ms': int(pose),
        'opened': v['opened'],
        'plan_line': v['plan'],
        'path_lines': v['path'],
        'nodeIndex': v['node_index'],
        'nodes': v['nodes'],
        'total_leaf_trace': len(r[f'new-rec-{pose}']['trace']),
        'p_sakura_leaves': v['sak_trace'],
        'quad_leaves': v['quad'],
        'affine_leaves': v['affine'],
        'registrations': v['registrations'],
        'first_registration': v['first_registration'],
        'last_registration': v['last_registration'],
        'clock_state': v['clock_state'],
        'sounds': v['sounds'],
        'math_rand_calls': v['math_rand_calls'],
        'stats': {k: v[k] for k in ('raster', 'pixels', 'paint', 'resize', 'loads', 'shared')},
        'frames': v['frames'],
        'frame_checks': {k: comp[k] for k in ('frame_before_vs_off', 'frame_before_vs_rec', 'frame_off_vs_rec')},
        'state_before_vs_new_equal': comp['state_before_vs_new']['equal'],
        'state_off_vs_rec_equal': comp['state_off_vs_rec']['equal'],
        'trace_before_vs_off_equal': comp['trace_before_vs_off']['equal'],
        'trace_before_vs_rec_equal': comp['trace_before_vs_rec']['equal'],
        'trace_off_vs_rec_equal': comp['trace_off_vs_rec']['equal'],
        'registration_matches_cpu_trace': comp['reg_vs_trace']['equal'],
        'registration_vs_trace_counts': [comp['reg_vs_trace']['trace_sak'], comp['reg_vs_trace']['regs']],
        'log': v['log'],
        'patch': {k: v['patch'][k] for k in ('bytes', 'sha256')},
        'data': {k: v['data'][k] for k in ('bytes', 'sha256', 'media_files')},
    }
path = AUDIT / 'docs/t3-collab/R022-S01-artifacts.json'
path.write_text(json.dumps(art, ensure_ascii=False, indent=1), encoding='utf-8')
print(path, path.stat().st_size)
print(json.dumps({'verdict': art['verdict'], 'poses': {k: {'reg': v['registrations'], 'frames': [v['frame_checks'][x]['equal'] for x in v['frame_checks']], 'reg_trace': v['registration_matches_cpu_trace']} for k, v in art['poses'].items()}}, ensure_ascii=False, indent=1))