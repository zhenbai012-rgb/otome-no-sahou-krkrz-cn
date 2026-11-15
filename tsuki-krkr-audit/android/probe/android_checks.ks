; Temporary compatibility checks, explicitly separate from the original plot.
*MAIN
[cm]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
[position layer=message0 page=fore frame="msgwindow" left=0 top=420 width=1280 height=300 marginl=175 margint=44 marginr=175 marginb=60 visible=true]
[deffont face="SimHei" size=24 color=0xffffff bold=false]
安卓兼容性测试（以下选项不属于原剧情）。[r]
[link target=*CHOICE]文字、选项、声音与震动[endlink][r]
[link target=*VIDEO]播放原版中文 OP（检查影片兼容性）[endlink][r]
[link storage="scenario/reader_diagnostics.ks" target="*MAIN"]自动检查 Log、语音等待和设置[endlink][r]
[link target=*STORY]进入序章第一节[endlink]
[s]

*CHOICE
[cm]
请选择一个选项，检查触摸命中与分支处理。[r]
[link target=*A]选择甲[endlink][r]
[link target=*B]选择乙[endlink]
[s]
*A
[eval exp="sf.androidProbeChoice='甲'; kag.saveSystemVariables()"]
[jump target=*AUDIO]
*B
[eval exp="sf.androidProbeChoice='乙'; kag.saveSystemVariables()"]
[jump target=*AUDIO]
*AUDIO
[cm]
已选择：[emb exp="sf.androidProbeChoice"]。该测试值已请求写入本地设置。[r]
接下来同时测试音乐、音效、语音及画面震动。
[p]
[playbgm storage="data1/音楽/bgm30.ogg"]
[playse storage="data5/効果音/se038.ogg" buf=1]
[playse storage="data1/ボイス/v_sta0001.ogg" buf=0]
[quake time=500 timemode=ms hmax=8 vmax=8]
[cm]
请确认：背景正常、声音能听见、画面短暂震动，存档面板也能打开。
[p]
[stopbgm]
[stopse buf=0]
[stopse buf=1]
[jump target=*MAIN]

*VIDEO
[cm]
即将尝试播放 PC 中文版使用的原始 OP 文件。
[p]
[layopt layer=message0 visible=false]
[video slot=0 left=0 top=0 width=1280 height=720 visible=true]
[playvideo slot=0 storage="video/op1.ogv"]
[wv slot=0 canskip=true]
[stopvideo slot=0]
[video slot=0 visible=false]
[layopt layer=message0 visible=true]
[jump target=*MAIN]

*STORY
[jump storage="scenario/本編/c00_01a.ks" target="*MAIN"]
