import urllib.request, re
url = "https://wofsauge.github.io/IsaacDocs/rep/enums/EffectVariant.html"
req = urllib.request.Request(url, headers={"User-Agent":"Mozilla/5.0"})
html = urllib.request.urlopen(req, timeout=60).read().decode("utf-8", "ignore")
text = re.sub(r"<[^>]+>", "\n", html)
text = re.sub(r"\n\s*\n+", "\n", text)
for m in re.finditer(r"([A-Z0-9_]+)\s*=\s*(\d+)", text):
    if "HALO" in m.group(1) or "CIRCLE" in m.group(1) or "RING" in m.group(1):
        print(m.group(0))
