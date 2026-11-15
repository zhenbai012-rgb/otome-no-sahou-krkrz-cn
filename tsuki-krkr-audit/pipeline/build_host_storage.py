"""Build the test-only Windows adapter; Android uses its existing native APIs."""
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

ROOT=Path(__file__).resolve().parents[1]
ENV=Path('D:/Dev/TsukiAndroid')


def build(destination):
    source=ROOT/'pipeline/host_storage.cpp'
    out=ENV/'save-operation-contract/adapter';out.mkdir(parents=True,exist_ok=True)
    dll=out/'tsuki_host_storage.exe'
    inputs=[source]
    fingerprint={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
    receipt=out/'inputs.json'
    if not dll.exists() or not receipt.exists() or json.loads(receipt.read_text())!=fingerprint:
        command=[shutil.which('g++'),'-std=c++17','-O2','-static','-municode','-mwindows',str(source),'-o',str(dll),'-lshell32']
        result=subprocess.run(command,capture_output=True)
        if result.returncode:raise RuntimeError(result.stderr.decode('utf-8',errors='replace')[-6000:])
        receipt.write_text(json.dumps(fingerprint,indent=2)+'\n')
    destination.mkdir(parents=True,exist_ok=True);shutil.copy2(dll,destination/dll.name)
    return destination/dll.name


if __name__=='__main__':print(build(ENV/'save-operation-contract/plugin'))
