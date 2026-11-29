import re, json
from pathlib import Path
AUDIT = Path(__file__).resolve().parents[1]


def parse(mode):
    log = (AUDIT / 'r019-work' / ('title-%s.log' % mode)).read_text(encoding='utf-8')
    res = {}
    for line in log.splitlines():
        m = re.search(r'R019RESULT ([^=]+)=(.*)$', line)
        if m:
            res[m.group(1)] = m.group(2)
    ticks = [int(x) for x in res['ticks'].split(',') if x]
    open_at = int(res['titleOpenAt'])
    gaps = [ticks[i] - ticks[i - 1] for i in range(1, len(ticks))]
    logo = [ticks[i] - ticks[i - 1] for i in range(1, len(ticks)) if ticks[i] < open_at]
    after = [ticks[i] - ticks[i - 1] for i in range(1, len(ticks)) if ticks[i] >= open_at]
    def stats(xs):
        s = sorted(xs)
        def pct(p): return s[min(len(s) - 1, int(len(s) * p))]
        return dict(n=len(xs), p50=pct(.5), p95=pct(.95), max=max(xs), over50=sum(1 for x in xs if x > 50), over33=sum(1 for x in xs if x > 33))
    # gap containing title open
    idx = ticks.index(open_at)
    open_gap = ticks[idx] - ticks[idx - 1]
    return dict(res=res, all=stats(gaps), logo=stats(logo), after=stats(after), open_gap=open_gap,
                cache=int(re.search(r'cacheBytes=(\d+)', log).group(1)) if 'cacheBytes=' in log else None)


for mode in ('on', 'off'):
    d = parse(mode)
    print('=====', mode)
    print('openMs', d['res'].get('openMs'), 'titleOpenGap', d['open_gap'], 'rand', d['res'].get('randCalls'))
    for k in ('all', 'logo', 'after'):
        print(k, d[k])
    print('status', [l for l in d['res'].get('ticks', '').split() if False])
    log = (AUDIT / 'r019-work' / ('title-%s.log' % mode)).read_text(encoding='utf-8')
    for line in log.splitlines():
        if 'QPRELOAD_STATUS' in line:
            print(line.split('QPRELOAD_STATUS ', 1)[1])