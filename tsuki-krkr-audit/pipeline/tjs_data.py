"""Read the data-only dictionaries emitted by build_qlie_effect_assets.tjs."""
import json


def assignment(text):
    data=text.split('=',1)[1].strip().removesuffix(';').strip()
    out=[];stack=[];i=0;decoder=json.JSONDecoder()
    while i<len(data):
        if data[i]=='"':
            _,end=decoder.raw_decode(data,i);out.append(data[i:end]);i=end
        elif data.startswith('%[',i):out.append('{');stack.append('dict');i+=2
        elif data.startswith('=>',i):out.append(':');i+=2
        elif data[i]=='[':out.append('[');stack.append('array');i+=1
        elif data[i]==']':out.append('}' if stack.pop()=='dict' else ']');i+=1
        else:out.append(data[i]);i+=1
    assert not stack
    return json.loads(''.join(out))
