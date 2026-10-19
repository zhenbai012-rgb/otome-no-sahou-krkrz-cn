import struct
base = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources\packed\\"
for n in ["repentance_de.a", "repentance_es.a"]:
    d = open(base + n, "rb").read()
    print(n, len(d), d[:64].hex())
    print("magic", d[:7], "mode", d[7], "idxoff", struct.unpack_from("<I", d, 8)[0], "count", struct.unpack_from("<H", d, 12)[0])
    idx = struct.unpack_from("<I", d, 8)[0]
    for i in range(min(10, struct.unpack_from("<H", d, 12)[0])):
        print(struct.unpack_from("<IIIII", d, idx + i * 20))
