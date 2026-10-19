import urllib.request
url = "https://i.ytimg.com/vi/2ou0jTawUfA/maxresdefault.jpg"
req = urllib.request.Request(url, headers={"User-Agent":"Mozilla/5.0"})
data = urllib.request.urlopen(req, timeout=60).read()
open(r"C:\Users\27828\Desktop\woork\circle_video.jpg", "wb").write(data)
print(len(data))
