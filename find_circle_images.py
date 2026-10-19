import urllib.request, re, os
url = "https://bindingofisaacrebirth.wiki.gg/wiki/Circle_of_Protection"
req = urllib.request.Request(url, headers={"User-Agent":"Mozilla/5.0"})
html = urllib.request.urlopen(req, timeout=60).read().decode("utf-8", "ignore")
for m in re.finditer(r'https?://[^"\']+?\.(?:png|jpg|gif|webp)', html):
    u = m.group(0)
    if "site-logo" in u or "favicon" in u: continue
    print(u)
