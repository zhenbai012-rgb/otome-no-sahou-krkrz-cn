import urllib.request, re
url = "https://wofsauge.github.io/IsaacDocs/rep/enums/EffectVariant.html"
req = urllib.request.Request(url, headers={"User-Agent":"Mozilla/5.0"})
html = urllib.request.urlopen(req, timeout=60).read().decode("utf-8", "ignore")
for m in re.finditer("HALO", html):
    print(html[max(0,m.start()-300):m.start()+500].replace("\n", " ")[:800])
    print("-----")
