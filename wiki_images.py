import urllib.request, json
url = "https://bindingofisaacrebirth.wiki.gg/api.php?action=parse&page=Circle_of_Protection&prop=images&format=json"
req = urllib.request.Request(url, headers={"User-Agent":"Mozilla/5.0 (compatible; research)"})
data = json.load(urllib.request.urlopen(req, timeout=60))
print(json.dumps(data, indent=2)[:4000])
