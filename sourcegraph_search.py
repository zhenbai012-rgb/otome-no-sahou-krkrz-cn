import urllib.request, urllib.parse
q = 'context:global EffectVariant.HALO'
url = 'https://sourcegraph.com/search/stream?q=' + urllib.parse.quote(q) + '&v=V3&t=standard'
req = urllib.request.Request(url, headers={'User-Agent':'Mozilla/5.0','Accept':'text/event-stream'})
try:
    with urllib.request.urlopen(req, timeout=90) as r:
        text = r.read().decode('utf-8','ignore')
    print(text[:5000])
except Exception as e:
    print('ERR', e)
