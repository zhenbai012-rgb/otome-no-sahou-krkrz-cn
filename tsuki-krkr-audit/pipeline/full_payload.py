"""File-backed all-content payload: scripts in memory, immutable media on disk."""
import hashlib,json,os,re,struct,zlib
from pathlib import Path
from stage_android_probe import PC_DATA,ROOT,CHAPTERS,chapter_resource_paths,scoped_reader_files,block
from portable_scripts import encode_unicode_scripts

BOOTSTRAP=('var tsukiMain=Storages.getPlacedPath("startup.tjs");'
 'var tsukiOuter=tsukiMain.substr(0,tsukiMain.indexOf(">"));'
 'global.TsukiScriptArchive=Storages.extractStoragePath(tsukiOuter)+"patch.xp3>";'
 +''.join('Storages.addAutoPath(global.TsukiScriptArchive+'+json.dumps(d,ensure_ascii=False)+');' for d in ('','system/','system/reader/','scenario/','scenario/本編/','scenario/アフター/','scenario/エイプリル/'))+
 'Scripts.execStorage(global.TsukiScriptArchive+"startup.tjs");\n')
BOOTSTRAP=b'\xff\xfe'+BOOTSTRAP.encode('utf-16-le')

def collect(android=False):
    files={}
    for folder in ('system','image','rule','others','sound','movie'):
        root=PC_DATA/folder
        if not root.exists():continue
        for base,dirs,names in os.walk(root,followlinks=False):
            dirs[:]=[n for n in dirs if not (Path(base)/n).is_junction()]
            for name in names:
                p=Path(base)/name
                if folder=='image' and (name.startswith('cfg_') or 'qabmp' in p.parts):continue
                files[p.relative_to(PC_DATA).as_posix()]=p
    # Only ABMP bitmaps reached by this source scope; old generated files never
    # creep into delivery merely because they still exist in the cache.
    abmp=json.loads((ROOT/'build/fidelity/abmp-source.json').read_text(encoding='utf8'))
    for n in abmp['assets']:files[n]=PC_DATA/n
    for n in abmp.get('effect_images',{}).values():files[n]=PC_DATA/n
    for n in ('startup.tjs','scenario/first.ks','scenario/ui_init.ks',*CHAPTERS):files[n]=PC_DATA/n
    text='\n'.join((PC_DATA/n).read_text(encoding='utf8') for n in CHAPTERS)
    for n in chapter_resource_paths(text):files[n]=PC_DATA/n
    for p in (PC_DATA/'system').glob('*data.tjs'):
        for n in re.findall(r'["\']((?:data\d+|dpng_fixed)/[^"\'\n]+\.(?:ogg|png|jpg|wav))["\']',p.read_text(encoding='utf8')):
            if (PC_DATA/n).is_file():files[n]=PC_DATA/n
    files.update(scoped_reader_files())
    # Encode every generated script, including helpers, exactly once.
    scripts={n:(p.read_bytes() if isinstance(p,Path) else p) for n,p in files.items() if n.endswith(('.tjs','.ks'))}
    for name in ('simhei.ttf','simsun.ttc','msyh.ttc'):files['fonts/'+name]=Path('C:/Windows/Fonts')/name
    files['fonts.json']=json.dumps({'fonts':[{'file':'fonts/'+f,'family':n} for f,n in [('simhei.ttf','SimHei'),('simsun.ttc','SimSun'),('msyh.ttc','Microsoft YaHei')]]}).encode('utf8')
    if android:
        startup=scripts['startup.tjs'].decode('utf8').replace('Plugins.link("KAGParser.dll");','Plugins.link("KAGParserEx.dll");').replace('Plugins.link("menu.dll");','Scripts.execStorage("system/android_menu_state.tjs");')
        # Tracked production bootstrap source. Inlined (not execStorage) so the
        # guarded prefix is the first TJS on the device; the security-sensitive
        # optional-global read must not live only in this generator.
        prefix=(ROOT/'krkr/system/tsuki_android_startup.tjs').read_text(encoding='utf8').replace('\r\n','\n').rstrip('\n')+'\n'
        startup=prefix+startup
        # R018: patch-side system-voice OGGs live under data7/ボイス. The data
        # bootstrap mounts patch script dirs only, so the patch startup adds the
        # exact media mounts before KAG initialises.
        startup=('Storages.addAutoPath(global.TsukiScriptArchive+"data7/");\n'
                 'Storages.addAutoPath(global.TsukiScriptArchive+"data7/ボイス/");\n')+startup
        for name in ('simhei.ttf','simsun.ttc','msyh.ttc'):
            files['fonts/'+name]=Path('C:/Windows/Fonts')/name;startup='Font.addFont("fonts/'+name+'");\n'+startup
        scripts['startup.tjs']=startup.encode('utf8')
        scripts['system/android_menu_state.tjs']=(ROOT/'android/probe/kag_menu_state.tjs').read_bytes()
        mw=scripts['system/MainWindow.tjs'].decode('utf8').replace('class KAGWindow extends Window\n{','class KAGWindow extends Window\n{\n    var menu;').replace('super.Window();','super.Window();\n        menu = new MenuItem(this);',1)
        assert 'var menu;' in mw;scripts['system/MainWindow.tjs']=mw.encode('utf8')
        scripts['scenario/first.ks']=scripts['scenario/first.ks'].replace(b'[loadplugin module="wuvorbis.dll"]',b'; Native Android Vorbis decoder.')
        # Android's pinned backend uses MediaExtractor/MediaCodec. Its lossless
        # VP9 copy has every decoded source frame verified by movie-check.json.
        assert json.loads((ROOT/'build/full-content/movie-check.json').read_text())['ok']
        for name in list(scripts):
            if name.endswith('.ks'):scripts[name]=scripts[name].replace(b'movie/op1.ogv',b'movie/op1.webm')
        files['fonts.json']=json.dumps({'fonts':[{'file':'fonts/'+f,'family':n} for f,n in [('simhei.ttf','SimHei'),('simsun.ttc','SimSun'),('msyh.ttc','Microsoft YaHei')]]}).encode('utf8')
    encode_unicode_scripts(scripts);files.update(scripts)
    missing=[n for n,p in files.items() if isinstance(p,Path) and not p.is_file()]
    if missing:raise ValueError('Missing full-content assets: '+repr(missing))
    return files

def script_fingerprint(files):
    return {n:hashlib.sha256(v if isinstance(v,bytes) else v.read_bytes()).hexdigest() for n,v in sorted(files.items()) if n.endswith(('.ks','.tjs'))}

def chunks(value):
    if isinstance(value,bytes):yield value;return
    with value.open('rb') as f:
        while raw:=f.read(4*1024*1024):yield raw

def write_archive(dest,files):
    """Streaming XP3 v1, 64-bit offsets; peak media buffer is 4 MiB."""
    dest=Path(dest);dest.parent.mkdir(parents=True,exist_ok=True);entries=[];manifest={}
    # Large buffered output avoids a read/write disk seek for each of ~37,000
    # small voice/image files on a mechanical D: volume.
    with dest.open('wb',buffering=64*1024*1024) as out:
        out.write(b'XP3\r\n \n\x1a\x8bg\x01'+b'\0'*8)
        for name,value in sorted(files.items()):
            offset=out.tell();sha=hashlib.sha256();adler=1;length=0
            for raw in chunks(value):out.write(raw);sha.update(raw);adler=zlib.adler32(raw,adler);length+=len(raw)
            encoded=name.encode('utf-16-le');info=struct.pack('<IQQH',0,length,length,len(encoded)//2)+encoded
            entries.append(block(b'File',block(b'info',info)+block(b'segm',struct.pack('<IQQQ',0,offset,length,length))+block(b'adlr',struct.pack('<I',adler&0xffffffff))))
            manifest[name]=dict(bytes=length,sha256=sha.hexdigest())
        position=out.tell();plain=b''.join(entries);packed=zlib.compress(plain,9);out.write(struct.pack('<BQQ',1,len(packed),len(plain))+packed);out.seek(11);out.write(struct.pack('<Q',position))
    return manifest

def verify_archive(path,manifest):
    # mmap does not duplicate a multi-GB archive in Python's heap.
    import mmap
    from xp3_reader import XP3Reader
    with Path(path).open('rb') as f,mmap.mmap(f.fileno(),0,access=mmap.ACCESS_READ) as data:
        reader=XP3Reader(data)
        assert set(reader.files)==set(manifest)
        for n,expected in manifest.items():
            raw=reader.read(n)
            if len(raw)!=expected['bytes'] or hashlib.sha256(raw).hexdigest()!=expected['sha256']:raise ValueError('XP3 payload mismatch: '+n)
    return True

def shared_assets(files):
    media={n:v for n,v in files.items() if not n.endswith(('.ks','.tjs'))}
    media['startup.tjs']=BOOTSTRAP
    folder=Path('D:/Dev/TsukiAndroid/probe/full-content');folder.mkdir(parents=True,exist_ok=True)
    dest=folder/'assets.xp3';receipt=folder/'assets-manifest.json'
    inputs={n:dict(path=str(v),bytes=v.stat().st_size,mtime=v.stat().st_mtime_ns) if isinstance(v,Path) else dict(bytes=len(v),sha256=hashlib.sha256(v).hexdigest()) for n,v in media.items()}
    if receipt.exists() and dest.exists():
        old=json.loads(receipt.read_text(encoding='utf8'))
        if old['inputs']==inputs and old['bytes']==dest.stat().st_size:return dest,old['files']
        old_media=set(old['inputs'])-{'startup.tjs'}
        if old_media==set(inputs)-{'startup.tjs'} and old['bytes']==dest.stat().st_size and all(old['inputs'][n]==inputs[n] for n in old_media):
            old['files']=append_bootstrap(dest,BOOTSTRAP);old['bytes']=dest.stat().st_size;old['inputs']=inputs
            receipt.write_text(json.dumps(old,ensure_ascii=False,indent=2),encoding='utf8');return dest,old['files']
        if set(old['inputs'])<=set(inputs) and old['bytes']==dest.stat().st_size:
            changed={}
            for n,v in media.items():
                if old['inputs'].get(n)==inputs[n]:continue
                sha=hashlib.file_digest(v.open('rb'),'sha256').hexdigest() if isinstance(v,Path) else hashlib.sha256(v).hexdigest()
                if n not in old['files'] or sha!=old['files'][n]['sha256']:changed[n]=v
            if len(changed)<=64 and sum(v.stat().st_size if isinstance(v,Path) else len(v) for v in changed.values())<=64*1024*1024:
                manifest=append_small_files(dest,changed,old['files']);old.update(inputs=inputs,bytes=dest.stat().st_size,files=manifest)
                receipt.write_text(json.dumps(old,ensure_ascii=False,indent=2),encoding='utf8');(folder/'assets.pending.xp3').unlink(missing_ok=True);return dest,manifest
        if set(old['inputs'])==set(inputs) and old['bytes']==dest.stat().st_size:
            same=True
            for n,v in media.items():
                if old['inputs'][n]==inputs[n]:continue
                sha=hashlib.file_digest(v.open('rb'),'sha256').hexdigest() if isinstance(v,Path) else hashlib.sha256(v).hexdigest()
                if sha!=old['files'][n]['sha256']:same=False;break
            if same:
                old['inputs']=inputs;receipt.write_text(json.dumps(old,ensure_ascii=False,indent=2),encoding='utf8');return dest,old['files']
    pending=folder/'assets.pending.xp3'
    manifest=write_archive(pending,media);os.replace(pending,dest)
    receipt.write_text(json.dumps(dict(inputs=inputs,bytes=dest.stat().st_size,files=manifest),ensure_ascii=False,indent=2),encoding='utf8')
    return dest,manifest

def append_bootstrap(path,raw):
    """Add only the fixed main-archive loader; retain all existing media bytes."""
    import mmap
    from xp3_reader import XP3Reader
    with Path(path).open('rb') as f,mmap.mmap(f.fileno(),0,access=mmap.ACCESS_READ) as data:
        records=XP3Reader(data).files
    with Path(path).open('r+b') as out:
        out.seek(0,2);position=out.tell();out.write(raw)
        records['startup.tjs']=dict(name='startup.tjs',size=len(raw),segments=[(0,position,len(raw),len(raw))],adler=zlib.adler32(raw)&0xffffffff)
        entries=[]
        for n,r in sorted(records.items()):
            encoded=n.encode('utf-16-le');info=struct.pack('<IQQH',0,r['size'],sum(s[3] for s in r['segments']),len(encoded)//2)+encoded
            seg=b''.join(struct.pack('<IQQQ',*s) for s in r['segments']);entries.append(block(b'File',block(b'info',info)+block(b'segm',seg)+block(b'adlr',struct.pack('<I',r['adler']))))
        offset=out.tell();plain=b''.join(entries);packed=zlib.compress(plain,9);out.write(struct.pack('<BQQ',1,len(packed),len(plain))+packed);out.seek(11);out.write(struct.pack('<Q',offset))
    receipt=json.loads((Path(path).parent/'assets-manifest.json').read_text(encoding='utf8'))['files'];receipt['startup.tjs']=dict(bytes=len(raw),sha256=hashlib.sha256(raw).hexdigest());return receipt

def append_small_files(path,files,manifest):
    import mmap
    from xp3_reader import XP3Reader
    with Path(path).open('rb') as f,mmap.mmap(f.fileno(),0,access=mmap.ACCESS_READ) as data:records=XP3Reader(data).files
    with Path(path).open('r+b',buffering=64*1024*1024) as out:
        out.seek(0,2)
        for n,v in files.items():
            at=out.tell();sha=hashlib.sha256();adler=1;length=0
            for raw in chunks(v):out.write(raw);sha.update(raw);adler=zlib.adler32(raw,adler);length+=len(raw)
            records[n]=dict(name=n,size=length,segments=[(0,at,length,length)],adler=adler&0xffffffff);manifest[n]=dict(bytes=length,sha256=sha.hexdigest())
        entries=[]
        for n,r in sorted(records.items()):
            name=n.encode('utf-16-le');info=struct.pack('<IQQH',0,r['size'],sum(x[3] for x in r['segments']),len(name)//2)+name
            entries.append(block(b'File',block(b'info',info)+block(b'segm',b''.join(struct.pack('<IQQQ',*x) for x in r['segments']))+block(b'adlr',struct.pack('<I',r['adler']))))
        offset=out.tell();plain=b''.join(entries);packed=zlib.compress(plain,9);out.write(struct.pack('<BQQ',1,len(packed),len(plain))+packed);out.seek(11);out.write(struct.pack('<Q',offset))
    return manifest

def thin_host(files,prelude=''):
    scripts={n:v for n,v in files.items() if n.endswith(('.ks','.tjs')) or n in ('Config.tjs',)}
    scripts={n:(v.read_bytes() if isinstance(v,Path) else v) for n,v in scripts.items()}
    startup=scripts['startup.tjs'].decode('utf16')
    startup=startup.replace('Plugins.link("KAGParser.dll");','Plugins.link("KAGParser.dll");Plugins.link("krdstheora.dll");')
    # Absolute explicit resource root. Source scripts remain in the thin XP3;
    # only immutable image/audio/movie bytes resolve through this auto path.
    archive,_=shared_assets(files)
    scripts['startup.tjs']=b'\xff\xfe'+(prelude+startup).encode('utf-16-le')
    if 'scenario/op_movie.ks' in scripts:
        scripts['scenario/op_movie.ks']=scripts['scenario/op_movie.ks'].decode('utf16').replace('movie/op1.ogv',silent_host_movie()).encode('utf-16')
    return scripts

def silent_host_movie():
    """Fixed host-only original video packets plus a decoded-all-zero audio track."""
    import subprocess
    source=PC_DATA/'movie/op1.ogv';folder=Path('D:/Dev/TsukiAndroid/preview/media');folder.mkdir(exist_ok=True)
    dest=folder/'op1-silent.ogv';receipt=folder/'op1-silent.json'
    stamp=dict(bytes=source.stat().st_size,mtime=source.stat().st_mtime_ns)
    if not (dest.is_file() and receipt.is_file() and json.loads(receipt.read_text()).get('silence_version')==2 and json.loads(receipt.read_text())['source']==stamp):
        ff=Path('E:/app/Virtual Desktop Streamer')
        duration=json.loads(subprocess.check_output([str(ff/'ffprobe.exe'),'-v','error','-show_entries','format=duration','-of','json',str(source)]))['format']['duration']
        subprocess.run([str(ff/'ffmpeg.exe'),'-v','error','-y','-i',str(source),'-f','lavfi','-i','anullsrc=sample_rate=44100:channel_layout=stereo','-map','0:v:0','-map','1:a:0','-c:v','copy','-c:a','libvorbis','-t',duration,str(dest)],check=True)
        def video_packets(path):
            return subprocess.check_output([str(ff/'ffprobe.exe'),'-v','error','-select_streams','v:0','-show_packets','-show_entries','packet=data_hash','-show_data_hash','sha256','-of','csv=p=0',str(path)])
        assert video_packets(source)==video_packets(dest),'Silent host copy changed encoded video'
        streams=json.loads(subprocess.check_output([str(ff/'ffprobe.exe'),'-v','error','-show_entries','stream=codec_type','-of','json',str(dest)]))['streams']
        assert [s['codec_type'] for s in streams]==['video','audio']
        decoder=subprocess.Popen([str(ff/'ffmpeg.exe'),'-v','error','-i',str(dest),'-map','0:a:0','-f','f32le','-'],stdout=subprocess.PIPE)
        while chunk:=decoder.stdout.read(1024*1024):assert not chunk.strip(b'\0'),'Host soundtrack is not digital silence'
        assert decoder.wait()==0
        receipt.write_text(json.dumps(dict(source=stamp,video_packets_unchanged=True,decoded_audio_all_zero=True,silence_version=2)),encoding='utf8')
    return 'file://./d/dev/tsukiandroid/preview/media/op1-silent.ogv'

def packaged_host(prelude=''):
    """Use the actual delivered Android patch; only adapt platform facilities."""
    from xp3_reader import XP3Reader
    receipt=json.loads((ROOT/'build/full-content/package.json').read_text(encoding='utf8'))
    patch=Path(receipt['resource_archive'])
    with patch.open('rb') as f:assert hashlib.file_digest(f,'sha256').hexdigest()==receipt['resource_sha256']
    reader=XP3Reader(patch.read_bytes());files={n:reader.read(n) for n in reader.files}
    startup=files['startup.tjs'].decode('utf16')
    startup=re.sub(r'Font\.addFont\("fonts/[^"\n]+"\);\s*','',startup)
    startup=startup.replace('Plugins.link("KAGParserEx.dll");','Plugins.link("KAGParser.dll");Plugins.link("wuvorbis.dll");Plugins.link("krdstheora.dll");')
    files['startup.tjs']=(prelude+startup).encode('utf8')
    files['scenario/op_movie.ks']=files['scenario/op_movie.ks'].decode('utf16').replace('movie/op1.webm',silent_host_movie()).encode('utf8')
    encode_unicode_scripts(files)
    return files
