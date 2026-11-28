from pathlib import Path
p = Path('D:/Projects/tsuki-otome/tsuki-krkr-audit/android/java/jp/wamsoft/krkrz/TsukiLauncherActivity.java')
s = p.read_text(encoding='utf-8')
size_at = s.index('toggleNote.setTextSize(12);')
start = s.index('toggleNote.setText(', size_at)
end = s.index(');', start) + 2
note = ('toggleNote.setText("Default OFF. OFF keeps the original CPU path; ON uses the experimental '
        'title GPU path only. Timing, quality, resolution and petal counts are unchanged. '
        'Applies to the next normal game start, not acceptance.");')
s = s[:start] + note + s[end:]
p.write_text(s, encoding='utf-8')
print('ok')