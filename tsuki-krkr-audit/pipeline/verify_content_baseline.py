"""Keep the accepted runtime/chapters/assets while adding explicit new content."""
import argparse,hashlib,json
from pathlib import Path
from portable_scripts import encode_unicode_scripts
from stage_android_probe import CONTENT_SCOPE,scoped_reader_files,PC_DATA
from verify_packaged_host import desktop_payload
from xp3_reader import XP3Reader
ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/content-baseline-contract')


def main():
    p=argparse.ArgumentParser();p.add_argument('--staged',action='store_true');a=p.parse_args()
    b=json.loads((ROOT/'workflow/content-baseline-0.1.25.json').read_text(encoding='utf8'))
    old=Path(b['apk']);assert hashlib.sha256(old.read_bytes()).hexdigest()==b['apk_sha256']
    base,raw=desktop_payload(old);archive=XP3Reader(raw);base={n:archive.read(n) for n in archive.files}
    old_manifest=json.loads(base['android-probe-manifest.json']);old_chapters=old_manifest['chapters']
    if a.staged:
        current=dict(base)
        from staged_payload import overlay
        overlay(current)
        # Retain Android entry adapters when comparing a staged Windows runtime.
        staged_entry=(PC_DATA/'scenario/first.ks').read_text(encoding='utf8')
        old_entry=base['scenario/first.ks'].decode('utf16').replace('\r\n','\n')
        adapted=old_entry.replace('; Android engine contains the Vorbis decoder natively.','[loadplugin module="wuvorbis.dll"]').replace("[if exp=\"System.getArgument('-tsuki-checks')=='1'\"]\n[jump storage=\"scenario/android_checks.ks\" target=\"*MAIN\"]\n[endif]\n",'')
        assert staged_entry==adapted
        current['scenario/first.ks']=base['scenario/first.ks']
        encode_unicode_scripts(current)
        apk_sha=None
    else:
        apk=Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf8'))['apk'])
        _,raw=desktop_payload(apk);ar=XP3Reader(raw);current={n:ar.read(n) for n in ar.files};apk_sha=hashlib.sha256(apk.read_bytes()).hexdigest()
    permitted={'android-probe-manifest.json','system/qlie_reader_data.tjs','system/qlie_reader_units.tjs','system/qlie_title.ks','system/qlie_abmp_data.tjs',*CONTENT_SCOPE['added_chapters']}
    changed=[n for n,d in base.items() if n not in permitted and current.get(n)!=d]
    checks=dict(approved_files_byte_identical=not changed,old_package_does_not_contain_new_batch=any(n not in base for n in CONTENT_SCOPE['added_chapters']))
    expected=scoped_reader_files(old_chapters);encode_unicode_scripts(expected)
    checks['old_reading_metadata_exact_subset']=all(expected[n]==base[n] for n in expected)
    title=base['system/qlie_title.ks'].decode('utf16');expected_title=title.replace('本版本仅收录序章。','本版本尚未收录 AfterStory。')
    checks['title_only_scope_notice_changed']=current['system/qlie_title.ks'].decode('utf16')==expected_title
    abmp=json.loads((ROOT/'build/fidelity/abmp-source.json').read_text(encoding='utf8'))
    abmp_base=json.loads((ROOT/'workflow/abmp-baseline-0.1.25.json').read_text(encoding='utf8'))
    digest=lambda v:hashlib.sha256(json.dumps(v,ensure_ascii=False,sort_keys=True,separators=(',',':')).encode('utf8')).hexdigest()
    from tjs_data import assignment
    original_abmp=assignment(base['system/qlie_abmp_data.tjs'].decode('utf16'))
    assert all(digest(original_abmp[section][k])==sha for section,entries in abmp_base.items() for k,sha in entries.items())
    # Content-addressed images can occur in multiple source containers. A new
    # identical bitmap may update only its diagnostic source label; retain and
    # compare every byte/size field, plus the actual packaged PNG above.
    project=lambda v:{k:x for k,x in v.items() if k!='source'}
    preserved=True;provenance=[]
    for section,entries in abmp_base.items():
        for k,sha in entries.items():
            value=abmp[section].get(k)
            if section=='assets':
                previous=original_abmp[section][k]
                preserved=preserved and value is not None and project(previous)==project(value)
                if value is not None and previous.get('source')!=value.get('source'):provenance.append(k)
            else:preserved=preserved and digest(value)==sha
    checks['original_animation_tables_retained']=preserved
    from build_qlie_effect_assets import tjs
    checks['actual_animation_table_matches_expansion']=current['system/qlie_abmp_data.tjs'].decode('utf16').replace('\r\n','\n')=='global.QABMPData='+tjs(abmp)+';\n'
    checks['all_original_chapters_retained']=all(current[n]==base[n] for n in old_chapters)
    checks['new_batch_has_real_scripts']=all(current.get(n)==b'\xff\xfe'+(PC_DATA/n).read_text(encoding='utf8').encode('utf-16-le') for n in CONTENT_SCOPE['added_chapters'])
    result=dict(ok=all(checks.values()),checks=checks,changed_existing_files=changed,
                unchanged_file_count=len([n for n in base if n not in permitted]),baseline_apk_sha256=b['apk_sha256'],identical_bitmap_source_label_updates=provenance,
                baseline_retained=True,staged=a.staged,apk_sha256=apk_sha,android_device_verified=False)
    WORK.mkdir(exist_ok=True);(WORK/('staged-result.json' if a.staged else 'result.json')).write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    print(json.dumps(result,ensure_ascii=False,indent=2));assert result['ok']

if __name__=='__main__':main()
