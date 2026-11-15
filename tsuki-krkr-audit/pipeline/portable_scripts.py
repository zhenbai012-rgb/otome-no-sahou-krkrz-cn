"""Explicit Unicode storage for Scripts.execStorage, independent of locale."""
def encode_unicode_scripts(files):
    encoded=[]
    for name,raw in list(files.items()):
        if not name.endswith(('.tjs','.ks')):continue
        text=raw.decode('utf-16') if raw.startswith((b'\xff\xfe',b'\xfe\xff')) else raw.decode('utf-8-sig')
        result=b'\xff\xfe'+text.encode('utf-16-le')
        assert result.decode('utf-16')==text
        files[name]=result;encoded.append(name)
    return encoded
