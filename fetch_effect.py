import urllib.request, re
url = "https://wofsauge.github.io/IsaacDocs/rep/enums/EffectVariant.html"
req = urllib.request.Request(url, headers={"User-Agent":"Mozilla/5.0"})
html = urllib.request.urlopen(req, timeout=60).read().decode("utf-8", "ignore")
text = re.sub(r"<[^>]+>", " ", html)
text = re.sub(r"\s+", " ", text)
for m in re.finditer(r"[A-Z_]*CIRCLE[A-Z_]*|PROTECT[A-Z_]*|HALO[A-Z_]*", text):
    print(m.group(0))
