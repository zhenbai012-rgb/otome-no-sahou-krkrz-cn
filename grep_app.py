import urllib.request, urllib.parse, json, time
queries = ['EffectVariant.HALO', 'CIRCLE_OF_PROTECTION', 'Circle of Protection']
for q in queries:
    url = 'https://grep.app/api/search?q=' + urllib.parse.quote(q)
    req = urllib.request.Request(url, headers={'User-Agent':'Mozilla/5.0'})
    try:
        data = json.load(urllib.request.urlopen(req, timeout=60))
        print('QUERY', q, 'total', data.get('hits',{}).get('total'))
        for h in data.get('hits',{}).get('hits',[])[:10]:
            print(' ', h.get('repo'), h.get('path'))
    except Exception as e:
        print('ERR', q, e)
    time.sleep(2)
