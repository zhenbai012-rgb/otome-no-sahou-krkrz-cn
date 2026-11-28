from pathlib import Path
p = Path('D:/Projects/tsuki-otome/tsuki-krkr-audit/krkr/first.ks')
b = p.read_bytes()
old = b'[call storage="system/qlie_init.ks"]\n'
assert old in b, 'anchor missing'
new = old + b'[call storage="system/qlie_runtime_config.ks"]\n'
b = b.replace(old, new, 1)
p.write_bytes(b)
print('ok')