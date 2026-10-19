import os
p = r'C:\Users\27828\Desktop\woork\boi_decomp\Binding-of-Isaac-master\source.flr'
print(os.path.getsize(p))
with open(p, 'rb') as f:
    print(f.read(64))
print(open(r'C:\Users\27828\Desktop\woork\boi_decomp\Binding-of-Isaac-master\ReferenceSheet.txt', encoding='utf-8', errors='replace').read()[:2000])
