import urllib.request, re
url = "https://wofsauge.github.io/IsaacDocs/rep/enums/ModCallbacks.html"
req = urllib.request.Request(url, headers={"User-Agent":"Mozilla/5.0"})
html = urllib.request.urlopen(req, timeout=60).read().decode("utf-8", "ignore")
for key in ["PRE_PLAYER_RENDER", "POST_PLAYER_RENDER", "PRE_EFFECT_RENDER", "POST_EFFECT_RENDER"]:
    print(key, key in html)
    for m in re.finditer(key, html):
        seg = html[max(0, m.start()-250):m.start()+300]
        seg = re.sub(r"<[^>]+>", " ", seg)
        seg = re.sub(r"\s+", " ", seg)
        print("   ", seg[:500])
        break
