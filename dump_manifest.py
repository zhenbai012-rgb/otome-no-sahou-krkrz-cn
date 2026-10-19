import json
p = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1\binding-manifest.json"
d = json.load(open(p, encoding="utf-8"))
print("keys:", list(d.keys()))
for k, v in d.items():
    if k == "parts":
        print("parts:", len(v))
        continue
    print(k, "=", json.dumps(v, ensure_ascii=False)[:800])
