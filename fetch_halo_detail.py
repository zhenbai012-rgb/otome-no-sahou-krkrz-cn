import urllib.request, re
url = "https://wofsauge.github.io/IsaacDocs/rep/enums/EffectVariant.html"
req = urllib.request.Request(url, headers={"User-Agent":"Mozilla/5.0"})
html = urllib.request.urlopen(req, timeout=60).read().decode("utf-8", "ignore")
text = re.sub(r"<[^>]+>", "\n", html)
text = re.sub(r"\n\s*\n+", "\n", text)
idx = text.find("HALO")
print(text[max(0,idx-800):idx+800])
