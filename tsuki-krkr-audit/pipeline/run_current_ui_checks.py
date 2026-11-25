"""Reuse bounded native UI fixtures against current, sealed scripts/media.

Old fixtures originally loaded a small historical APK. This explicit adapter
uses file-backed current content and shared media instead of copying GBs or
silently treating the old APK as the candidate. No production logic is mocked.
"""
import argparse,importlib,json,sys
from pathlib import Path
from full_payload import ROOT,collect,thin_host,script_fingerprint
from host_process import write_split_test_xp3

class Files(dict):
    def __init__(self,files,resources=None):super().__init__(files);self.resources=resources or {}
    def __getitem__(self,n):
        v=super().__getitem__(n) if n in self else self.resources[n]
        return v.read_bytes() if isinstance(v,Path) else v
    def copy(self):return Files(self,self.resources)

def main():
    p=argparse.ArgumentParser();p.add_argument('suite',choices=['reported_fixes','ui_transitions','save_visual','portrait']);a=p.parse_args()
    before=script_fingerprint(collect(android=True))
    module=importlib.import_module('verify_'+a.suite)
    resources=collect()
    module.desktop_payload=lambda _apk:(Files(thin_host(resources,prelude='global.TsukiSkipTitle=true;\n'),resources),None)
    import staged_payload
    staged_payload.overlay=lambda files:files
    if hasattr(module,'overlay'):module.overlay=staged_payload.overlay
    if hasattr(module,'write_test_xp3'):module.write_test_xp3=write_split_test_xp3
    if hasattr(module,'write_xp3'):module.write_xp3=write_split_test_xp3
    sys.argv=[str(module.__file__),'--staged']
    module.main()
    assert before==script_fingerprint(collect(android=True)),'Acceptance changed production scripts'
    print('CURRENT_UI_INPUT_FINGERPRINT_UNCHANGED',len(before))
if __name__=='__main__':main()
