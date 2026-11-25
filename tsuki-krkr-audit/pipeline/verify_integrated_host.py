"""Run the actual integrated patch in the native PC host, with platform adapters.

Media uses the original PC PNGs; the exact corresponding packed pixels have
independently passed test_packed_images.cpp. This is not an Android emulator.
"""
import hashlib,json,re,sys
from pathlib import Path
import full_payload
from full_payload import ROOT,silent_host_movie
from xp3_reader import XP3Reader
from portable_scripts import encode_unicode_scripts

def host(prelude=''):
    receipt=json.loads((ROOT/'build/integrated-acceptance/integrated-payload.json').read_text(encoding='utf8'))
    path=Path('D:/Dev/TsukiAndroid/probe/integrated/patch.xp3');raw=path.read_bytes()
    assert hashlib.sha256(raw).hexdigest()==receipt['archives']['patch.xp3']['sha256']
    r=XP3Reader(raw);files={n:r.read(n) for n in r.files}
    s=files['startup.tjs'].decode('utf16');s=re.sub(r'Font\.addFont\("fonts/[^"\n]+"\);\s*','',s)
    s=s.replace('Plugins.link("KAGParserEx.dll");','Plugins.link("KAGParser.dll");Plugins.link("wuvorbis.dll");Plugins.link("krdstheora.dll");')
    files['startup.tjs']=(prelude+s).encode('utf8')
    files['scenario/op_movie.ks']=files['scenario/op_movie.ks'].decode('utf16').replace('movie/op1.webm',silent_host_movie()).encode('utf8')
    encode_unicode_scripts(files);return files

def main():
    import verify_full_resume
    full_payload.packaged_host=host
    # The legacy Windows host also runs the Android touch gate here. Allow a
    # bounded larger harness budget; production waits and animation stay exact.
    sys.argv=[str(verify_full_resume.__file__),'--package','--host-budget-ms','90000'];verify_full_resume.main()
if __name__=='__main__':main()
