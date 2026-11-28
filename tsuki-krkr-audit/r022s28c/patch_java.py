from pathlib import Path
p = Path('D:/Projects/tsuki-otome/tsuki-krkr-audit/android/java/jp/wamsoft/krkrz/TsukiLauncherActivity.java')
s = p.read_text(encoding='utf-8')
s = s.replace('private static final String PREF_SHUTTER = "shutterPlanned";',
              'private static final String PREF_TITLE_GPU = "titleGpu";')
s = s.replace('PREF_SHUTTER', 'PREF_TITLE_GPU')
s = s.replace('shutterToggle.setText("合页优化（实验）");',
              'shutterToggle.setText("Title GPU (experimental)");')
s = s.replace('setStatus("合页优化（实验）已" + (checked ? "开启" : "关闭") + "。下次「开始游戏」生效。");',
              'setStatus("Title GPU (experimental) " + (checked ? "ON" : "OFF") + ". Applies to the next game start.");')
s = s.replace('''toggleNote.setText("默认关闭。关闭时走原绘制路径；开启后仅对已验证的合页动画使用实验路径；"
                + "动画时长、画质、分辨率和花瓣数不变。该开关只影响随后启动的正常游戏，不影响验收过程。");''',
              '''toggleNote.setText("Default OFF. OFF keeps the original CPU path. ON enables the experimental title GPU path only; timing, image quality, resolution and petal counts are unchanged. It applies to the next normal game start, not to the acceptance run.");''')
s = s.replace('boolean planned = shutterToggle != null && shutterToggle.isChecked();',
              'boolean titleGpu = shutterToggle != null && shutterToggle.isChecked();')
s = s.replace('writeRuntimeConfig(root, planned);', 'writeRuntimeConfig(root, titleGpu);')
s = s.replace('setStatus("已启动正常游戏：合页优化（实验）=" + (planned ? "开" : "关") + "，默认关闭。");',
              'setStatus("Starting game: Title GPU (experimental)=" + (titleGpu ? "ON" : "OFF") + ".");')
s = s.replace('''private void writeRuntimeConfig(File root, boolean planned) throws Exception {
        String text = "# TsukiOtome R013 runtime config\\n"
                + "# accepted values: only exact lowercase true/false\\n"
                + "shutter_planned=" + (planned ? "true" : "false") + "\\n";''',
              '''private void writeRuntimeConfig(File root, boolean titleGpu) throws Exception {
        String text = "# TsukiOtome runtime config\\n"
                + "# accepted values: only exact lowercase true/false\\n"
                + "shutter_planned=false\\n"
                + "title_gpu=" + (titleGpu ? "true" : "false") + "\\n";''')
s = s.replace('device.put("shutter_planned_pref",', 'device.put("title_gpu_pref",')
p.write_text(s, encoding='utf-8')
print('ok')