import re,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
import r018_host as H
MOD=H.PROD/"qlie_sysvoice.ks"
src=MOD.read_text(encoding="utf-8")
head,footer=src.split("\n[endscript]",1)
lines=head.splitlines()
header=[];blocks=[];cur=None
for line in lines:
    if line.startswith("global.QSysVoice") and ("=" in line) and not line.startswith("\t"):
        if cur is not None: blocks.append(cur)
        cur=[line]
    elif cur is not None:
        cur.append(line)
    else:
        header.append(line)
if cur is not None: blocks.append(cur)
print("blocks",len(blocks),[b[0][:40] for b in blocks])
fixture=open(H.AUDIT/"r018-work/fixtures/loadmod.tjs",encoding="utf-8").read()
backup=src
try:
    for keep in range(0,len(blocks)+1):
        text="\n".join(header)+"\n"+"\n".join("\n".join(b) for b in blocks[:keep])+"\n[endscript]"+footer
        MOD.write_text(text,encoding="utf-8",newline="\n")
        H.prepare("bisect",fixture)
        code,log,res=H.run("bisect",timeout=20)
        ok="R018_LOADMOD ok" in log
        print("keep",keep,"ok",ok,"next",blocks[keep][0][:50] if keep<len(blocks) else "")
        if not ok:
            break
finally:
    MOD.write_text(backup,encoding="utf-8",newline="\n")