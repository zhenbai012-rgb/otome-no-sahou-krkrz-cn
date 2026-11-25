"""Read-only oracle: execute this game's original 32-bit ABLayer18 clock.

No game process is launched and no audio is played. The local base executable
supplies machine code, packed keys come directly from the original containers.
This catches ABI differences that a comparison with our old port cannot catch.
"""
from pathlib import Path
import struct
import pefile
from unicorn import Uc,UC_ARCH_X86,UC_MODE_32
from unicorn.x86_const import UC_X86_REG_ESP,UC_X86_REG_FPCW,UC_X86_REG_EIP,UC_X86_REG_EAX,UC_X86_REG_EDX,UC_X86_REG_ECX
from qlie_abdata import read_first_abdata

EXE=Path('D:/Game/近月少女的礼仪/近月少女的礼仪/月に寄りそう乙女の作法.exe')
ENTRY=0x4e8890

def packed_motions(raw):
    _,data=read_first_abdata(raw);at=0
    def take(n):
        nonlocal at
        v=data[at:at+n];assert len(v)==n;at+=n;return v
    def word():return int.from_bytes(take(2),'little')
    def string():return take(word()).decode('cp932')
    string();take(4*6);string();motions=[]
    for _ in range(take(1)[0]):
        assert take(16).rstrip(b'\0')==b'abmotion10'
        name=string();tracks=[]
        for _ in range(take(1)[0]):
            assert take(16).rstrip(b'\0')==b'ablayer18'
            title=string();enabled=take(1)[0];count=take(1)[0];channel=take(1)[0]
            tracks.append(dict(name=title,enabled=enabled,channel=channel,keys=[take(162) for _ in range(count)]))
        motions.append(dict(name=name,tracks=tracks))
    assert at==len(data)
    return motions

class NativeClock:
    def __init__(self,tracks,flags=None,targets=None):
        pe=pefile.PE(str(EXE),fast_load=True);self.u=u=Uc(UC_ARCH_X86,UC_MODE_32)
        mapped=pe.get_memory_mapped_image();u.mem_map(0x400000,(len(mapped)+4095)//4096*4096);u.mem_write(0x400000,mapped)
        u.mem_map(0x1000000,0x100000);u.mem_map(0x2000000,0x10000)
        self.owner=0x1001000;bundle=0x1004000;motions=0x1004100;motion=0x1004200;table=0x1004300
        self.bundle=bundle;self.count=len(tracks);self.link=0x1000300;self.stop=0x200f000;self.stack=0x200e000
        def put(at,n):u.mem_write(at,struct.pack('<I',n))
        put(self.link-4,self.owner);put(self.owner+0x468,bundle);put(bundle+0x1c,motions);put(motions,motion)
        put(motion+0x10,self.count);put(motion+0x1c,table)
        pos=0x1005000
        for i,t in enumerate(tracks):
            obj=pos;pos+=0x100;put(table+i*4,obj);put(obj+0x10,len(t['keys']));put(obj+0x20,pos)
            blob=b''.join(t['keys']);u.mem_write(pos,blob);pos+=(len(blob)+255)//256*256
            put(self.owner+0x14+i*4,0xffffffff)
        put(self.owner+0x10,0xffffffff)
        u.mem_write(self.owner+0xda8,b'\xff'*32)
        for i,v in (flags or {}).items():u.mem_write(self.owner+0xd88+i,bytes([int(bool(v))]))
        for i,v in (targets or {}).items():u.mem_write(self.owner+0xda8+i,bytes([v]))
        u.reg_write(UC_X86_REG_FPCW,0x37f)

    def advance(self,delta):
        u=self.u;u.mem_write(self.stack,struct.pack('<IfI',self.stop,float(delta),self.link));u.reg_write(UC_X86_REG_ESP,self.stack)
        try:u.emu_start(ENTRY,self.stop,count=200000)
        except Exception as e:raise RuntimeError(f'Original clock at {u.reg_read(UC_X86_REG_EIP):x}: {e}') from e
        assert u.reg_read(UC_X86_REG_EIP)==self.stop
        return [struct.unpack('<f',u.mem_read(self.owner+0x488+i*4,4))[0] for i in range(self.count)]

    def normalize(self,end,first,time):
        u=self.u;u.mem_write(self.bundle+0x2c,struct.pack('<ii',end,first));u.reg_write(UC_X86_REG_EAX,self.owner);u.reg_write(UC_X86_REG_EDX,time&0xffffffff)
        u.mem_write(self.stack,struct.pack('<I',self.stop));u.reg_write(UC_X86_REG_ESP,self.stack);u.emu_start(0x4ebbb4,self.stop,count=1000)
        return struct.unpack('<i',struct.pack('<I',u.reg_read(UC_X86_REG_EAX)))[0]

    def project(self,points):
        """Original 4DC4F0 up to its independent viewport clipping call."""
        u=self.u;canvas=0x100d000;quad=0x100d200
        u.mem_write(canvas+0x18,struct.pack('<ii',1280,720));u.mem_write(quad,b'\0'*0x74)
        for i,(x,y,z) in enumerate(points):
            for offset,value in [(0,x),(0x10,y),(0x20,1000+z)]:u.mem_write(quad+offset+4*i,struct.pack('<f',value))
        u.mem_write(quad+0x70,struct.pack('<i',len(points)))
        u.reg_write(UC_X86_REG_EAX,canvas);u.reg_write(UC_X86_REG_EDX,quad);u.reg_write(UC_X86_REG_ECX,0)
        u.mem_write(self.stack,struct.pack('<I',self.stop));u.reg_write(UC_X86_REG_ESP,self.stack)
        u.emu_start(0x4dc4f0,0x4dc5bc,count=2000)
        return [struct.unpack('<f',u.mem_read(quad+offset+4*i,4))[0] for i in range(len(points)) for offset in [0,0x10]]

    def common_pair(self):
        # Execute original common-stack push twice: TimeShift then Particle.
        u=self.u;stack=0x1008000;src=0x100c000;u.mem_write(stack,b'\0'*0x1c48)
        for phase in range(2):
            data=bytearray(0xe2)
            fields=[0,0,0,0,-80,80,0,0] if phase==0 else [80,0,0,24,0,0,0,-50]
            for i,v in enumerate(fields):struct.pack_into('<f',data,0x0b+4*i,v)
            struct.pack_into('<ii',data,0x2b,3200 if phase==0 else 0,3200 if phase==0 else 1000)
            u.mem_write(src,bytes(data));u.reg_write(UC_X86_REG_EAX,stack);u.reg_write(UC_X86_REG_EDX,src)
            u.mem_write(self.stack,struct.pack('<I',self.stop));u.reg_write(UC_X86_REG_ESP,self.stack);u.emu_start(0x4f962c,self.stop,count=3000)
        raw=u.mem_read(stack+4+0xe2,0xe2)
        return dict(params=[struct.unpack_from('<f',raw,0x0b+i*4)[0] for i in range(8)],seek=list(struct.unpack_from('<ii',raw,0x2b)))

if __name__=='__main__':
    from qlie_templates import virtual_file
    tracks=packed_motions(virtual_file('script/title/back.b').read_bytes())[0]['tracks'];clock=NativeClock(tracks)
    for t in range(0,20001,16):
        state=clock.advance(0 if t==0 else 16)
        if t%2000==0:print(t,state)
