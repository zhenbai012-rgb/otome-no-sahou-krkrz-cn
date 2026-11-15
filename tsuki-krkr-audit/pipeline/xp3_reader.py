"""Read this project's unencrypted XP3 v1 archives for independent APK checks."""
import struct
import zlib

class XP3Reader:
    def __init__(self,data):
        self.data=data;self.files={}
        if data[:11]!=b'XP3\r\n \n\x1a\x8bg\x01':raise ValueError('Not XP3 v1')
        offset=struct.unpack_from('<Q',data,11)[0]
        flag,packed,plain=struct.unpack_from('<BQQ',data,offset)
        if flag!=1 or plain>64*1024*1024:raise ValueError('Unsupported XP3 index')
        index=zlib.decompress(data[offset+17:offset+17+packed])
        if len(index)!=plain:raise ValueError('XP3 index length mismatch')
        def blocks(blob):
            p=0
            while p<len(blob):
                tag=blob[p:p+4];size=struct.unpack_from('<Q',blob,p+4)[0]
                if p+12+size>len(blob):raise ValueError('Truncated XP3 block')
                yield tag,blob[p+12:p+12+size];p+=12+size
        for tag,entry in blocks(index):
            if tag!=b'File':continue
            record={'segments':[]}
            for kind,body in blocks(entry):
                if kind==b'info':
                    flags,original,archived,n=struct.unpack_from('<IQQH',body)
                    if flags:raise ValueError('Protected XP3 entry')
                    record.update(name=body[22:22+n*2].decode('utf-16-le'),size=original)
                elif kind==b'segm':
                    for p in range(0,len(body),28):record['segments'].append(struct.unpack_from('<IQQQ',body,p))
                elif kind==b'adlr':record['adler']=struct.unpack_from('<I',body)[0]
            if record['name'] in self.files:raise ValueError('Duplicate XP3 name')
            self.files[record['name']]=record

    def read(self,name):
        record=self.files[name];pieces=[]
        for flags,offset,plain,packed in record['segments']:
            piece=self.data[offset:offset+packed]
            if flags==1:piece=zlib.decompress(piece)
            elif flags!=0:raise ValueError('Unsupported XP3 segment')
            if len(piece)!=plain:raise ValueError('XP3 segment length mismatch')
            pieces.append(piece)
        data=b''.join(pieces)
        if len(data)!=record['size'] or zlib.adler32(data)&0xffffffff!=record['adler']:raise ValueError('XP3 entry check failed')
        return data
