; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/y10_04a", 0)']
[scenetitle arg="\"男生女生\"|\"10月下旬\""]
[eval exp='global.SceneName = "男生女生"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/y10_04a")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/y10_04a"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/y11_01a.ks" target="*MAIN"]
[endif]
[endif]
[qop name="env" arg="$base_bg,pri:900"]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"], "render" => false], %["kind" => "image", "id" => 3, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "700"], "render" => false], %["kind" => "image", "id" => 4, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "800"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "560", "show" => "true"]], %["kind" => "actor", "id" => 2, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "550", "show" => "true"]], %["kind" => "actor", "id" => 3, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "540", "show" => "true"]], %["kind" => "actor", "id" => 4, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "530", "show" => "true"]], %["kind" => "actor", "id" => 5, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "520", "show" => "true"]], %["kind" => "actor", "id" => 6, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "510", "show" => "true"]], %["kind" => "actor", "id" => 7, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "500", "show" => "true"]]], [%["autowait" => "true"]])']
[eval exp='global.QImages.update(1, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"])']
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[eval exp='global.QActors.update(1, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "560", "show" => "true"], "avg")']
[eval exp='global.QActors.update(2, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "550", "show" => "true"], "avg")']
[eval exp='global.QActors.update(3, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "540", "show" => "true"], "avg")']
[eval exp='global.QActors.update(4, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "530", "show" => "true"], "avg")']
[eval exp='global.QActors.update(5, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "520", "show" => "true"], "avg")']
[eval exp='global.QActors.update(6, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "510", "show" => "true"], "avg")']
[eval exp='global.QActors.update(7, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "500", "show" => "true"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm42.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07d.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 0)']
[cm]
　不仅仅是触摸而已，还要更多…自己察觉到这一点时，不禁更加紧张了。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="不仅仅是触摸而已，还要更多…"]
[eval exp="global.QReader.after()"]
[qlie tag="savefilter" arg="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min12b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min12b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6460.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 1)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……小游想看吗？我的……」
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……小游想看吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1343.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 2)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……给我看吧。虽然可能会难为情……希望你克服一下」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……给我看吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6461.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 3)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘛，脱到内衣的话，那……那个，已经给你看了……」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嘛，脱到内衣的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 4)']
[cm]
　凑一边说着，一边用手搭在了睡衣的下摆上，自己把它撩了起来……如同透明一般的健康肌肤，在淡淡的光线下浮现出来。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="凑一边说着，一边用手搭在了睡"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min12c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min12c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6462.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 5)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……嗯，嗯。现在只能到此为止」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……嗯，嗯。现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1344.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 6)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……哇，样式还是褶边的。仔细看，胸罩真是艺术品啊」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……哇，样式"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6463.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 7)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「简朴的也有啊。但、但是……因为在小游的身边，也不能说嘿就这个，然后穿得太随便啊」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「简朴的也有啊。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 8)']
[cm]
　聊了几句后，略微缓和了一下紧张的心情……我保持着冷静，慢慢地把手与凑挡住胸的手重叠在一起。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="聊了几句后，略微缓和了一下紧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6464.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 9)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……手的动作，好下流……小游你这色狼……」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……手的动作"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 10)']
[cm]
　只是把手重叠还不够，我开始把它当嫩肥肉揉捏，凑像孩子一样撅起嘴说道。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="只是把手重叠还不够，我开始把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 11)']
[cm]
　……即使隔着胸罩也感觉很有张力。我沿着水灵娇嫩的皮肤，把手滑着摸向腹部。
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="……即使隔着胸罩也感觉很有张"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6465.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 12)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……唔。肚子被摸的时候，感觉安下心来了……我难道是动物吗」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……唔。肚子被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4518.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 13)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好漂亮的肚子……内凹弧线像雕刻出来的似的」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好漂亮的肚子…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 14)']
[cm]
　尤希尔大人也有着被美之女神所爱的模特般的身材，凑有适度的肌肉绷紧。所以，腹部的曲线非常漂亮。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="尤希尔大人也有着被美之女神所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6466.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 15)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「滚来滚去～……喂，不要再摸肚子了。我都快变成猫了，快住手」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「滚来滚去～……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1345.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 16)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑应该是略微有些调皮的猫吧……嘿」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑应该是略微有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6467.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 17)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘿，还嘿……呀，喂，手、手指……嗯嗯……」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嘿，还嘿……呀"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 18)']
[cm]
　把手从胸罩的罩杯上指伸进去，在极具魅惑的弹力下慢慢前进……然后触碰到了凑的乳头。
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="把手从胸罩的罩杯上指伸进去，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6468.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 19)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……你、你不能等一等吗。明知道碰到那里会让我出声的……嗯……」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……你、你不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1346.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 20)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……越来越硬了哦？」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……越来越硬了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6469.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 21)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「碰、碰到以后这是当然的……嗯、嗯……嗯啊……」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「碰、碰到以后这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6470.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 22)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……总是做同样的事情的话……啊……不、不好。真的不行……」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……总是做同样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 23)']
[cm]
　凑的手没力了。我暂时用手指爱抚着乳头，从凑的脸摸到后颈。
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="凑的手没力了。我暂时用手指爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6471.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 24)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……哈ー……在被小游调戏着。如果我不快点开始，就一直都是输……」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……哈ー……在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1347.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 25)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑太可爱了……一直都是输的人是我。完全冷静不下来……」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑太可爱了……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6472.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 26)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……如果不手下留情的话，虽然不能做到最后……忍着声音已经很困难了，腹肌都要疼了」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……如果不手下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1348.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 27)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯、嗯……我觉得你不用这么忍着的哦？」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯、嗯……我觉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 28)']
[cm]
　别的房间是不会轻易听到这里的声音的。这个公馆，基本都是有隔音设计的。
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="别的房间是不会轻易听到这里的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 29)']
[cm]
　而且，如果要听到我房间的声音，必须在走廊把耳朵贴在门上才行。我觉得别人肯定不知道。
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="而且，如果要听到我房间的声音"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "rule:500:wipe_11:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 30)']
[cm]
　不、不……即使是名波小姐也不可能干这种事的吧。不，因为是名波小姐，所以才可能吧。
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="不、不……即使是名波小姐也不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min12c.png"], "render" => true]], [%["fade" => "rule:500:wipe_10:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min12c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6473.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 31)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「可能会被听到，有这种顾虑就有些害怕……现在的我们，只是这个家里的女仆而已」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「可能会被听到，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1349.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 32)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……即使这样，我也不想停下」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……即使这样，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6474.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 33)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……很有男子气概。我也是等着这样的小游。但是，还是让我出下气吧」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……很有男子气"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 34)']
[cm]
　凑伸出拳头，啪地放在了我的头上。看着完全不疼但假装摸着头的我，凑把手伸向背后，把胸罩的扣子解开了。
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="凑伸出拳头，啪地放在了我的头"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min12d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min12d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.unit("本編/y10_04a", 35)']
[cm]
　胸罩拉起后，露出了形状漂亮的乳房。有着不由得让我咽了下口水的美丽形状。
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="胸罩拉起后，露出了形状漂亮的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 36)']
[cm]
　量尺寸的时候，虽然瑞穗大小姐是不言而喻的大，但凑也很厉害。美乳这个词，就是形容这个的吧……
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="量尺寸的时候，虽然瑞穗大小姐"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 37)']
[cm]
　木碗状，虽然是侧躺着，但是形状完全没有变形。太过美丽，以至于我的手都颤抖了……凑握住我的颤抖着的手，把它引导向了胸部。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="木碗状，虽然是侧躺着，但是形"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6475.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 38)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……小游的手，好暖和……」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……小游的手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1350.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 39)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……好柔软。凑的胸太棒了……太漂亮了」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……好柔软。凑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6476.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 40)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唔，嗯……你夸奖我，我很高兴，也让我很难为情。禁止过度夸奖我」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唔，嗯……你夸"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 41)']
[cm]
　我想到了无数的感激和赞赏，几乎开口就想要夸奖凑。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="我想到了无数的感激和赞赏，几"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 42)']
[cm]
　第一次触摸到的女性的胸部……虽然据里想奈说，自己的假胸也是很能以假乱真的。但果然真的就是完全不同啊。
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="第一次触摸到的女性的胸部……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1351.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 43)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……我、我试试慢慢动手了哦」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……我、我试试"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6477.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 44)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哦、哦哦……不用事先和我打招呼，听到反而可能会有些抵抗……嗯……！」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哦、哦哦……不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 45)']
[cm]
　温柔地揉着整个乳房，凑漏出了甜美的吐息。我想确认她的感受，不断地动着手。
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="温柔地揉着整个乳房，凑漏出了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6478.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 46)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……不、不知道发生了什么……总之好厉害……嗯嗯……」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……不、不知"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6479.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 47)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「小游在摸着……我的胸……」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「小游在摸着……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 48)']
[cm]
　凑盯着自己胸部被摸的样子。我用手指尖戳乳头的时候，有些忍不住地移开了眼睛。
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="凑盯着自己胸部被摸的样子。我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1352.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 49)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……什么都不做，也立起来了」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……什么都不做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6480.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 50)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这，这报告我不需要……唔……不、不好……全身痒痒的……」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这，这报告我不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 51)']
[cm]
　指尖沿着乳晕画圈的时候，乳头就会敏感立起来。凑似乎静不下来，膝盖不停地摩擦着。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="指尖沿着乳晕画圈的时候，乳头"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6481.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 52)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……嗯嗯。嗯……啊，稍、稍等下……一直都摸那里不行……我说……啊」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……嗯嗯。嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 53)']
[cm]
　在形状漂亮的乳头的诱惑下，我的爱抚集中在那里……反复用两个手指弹擦着，凑的样子开始变化了。
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="在形状漂亮的乳头的诱惑下，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 54)']
[cm]
　一直爱抚着凑的胸的同时，我产生了本能的欲求……我想吸住它。
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="一直爱抚着凑的胸的同时，我产"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6482.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 55)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「所、所以……胸部敏感啊……会发声的……呃，嗯……！」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「所、所以……胸"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 56)']
[cm]
　啾，吸住凑右边的胸部时，发出了这样的声音。在甘甜的声响的诱惑下，我啾啾地反复几次吸住它。
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="啾，吸住凑右边的胸部时，发出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6483.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 57)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唔……虽、虽然很舒服……但会发出奇怪的声音的……啊」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唔……虽、虽然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1353.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 58)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……声音很可爱啊。但是，说得对啊……」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……声音很可爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 59)']
[cm]
　我们还是在露娜大人照顾下的……不能太过旁若无人啊。
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="我们还是在露娜大人照顾下的…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 60)']
[cm]
　但是……越是摸着凑的身体，越是爱抚，理性就动摇得越厉害。一直看着喜欢的人这么可爱的样子，我……
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="但是……越是摸着凑的身体，越"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6484.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 61)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈……啊……不、不要舔……吸也不行……哈啊……嗯，嗯啊……」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈……啊……不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 62)']
[cm]
　吸住她右边的乳头，用手揉捏着左乳，指尖快速绕着乳头旋转。做了一段时间后，我松开了嘴。
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="吸住她右边的乳头，用手揉捏着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1354.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 63)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「另一边也要来一次……」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「另一边也要来一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6485.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 64)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「另、另一边……呀……唔，唔……嗯……啊，哈……」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「另、另一边……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 65)']
[cm]
　凑的身体全都在爱抚的掌控下……已经完全没有责怪的意思了。
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="凑的身体全都在爱抚的掌控下…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 66)']
[cm]
　今天又说了不能做更进一步地做……看了凑这个样子，果然还是停不下来。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="今天又说了不能做更进一步地做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1355.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 67)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑……」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 68)']
[cm]
　我开始摩擦抚摸凑的大腿。然后，恍惚的凑突然弹了一下，慌张地问了一句。
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="我开始摩擦抚摸凑的大腿。然后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6486.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 69)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「做、做到最后的话不太好吧……？会被别人听见的哦……？」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「做、做到最后的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1356.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 70)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……抱歉，确实是约定好的。今天就做到这里了」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……抱歉，确实"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6487.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 71)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不……是轮到我给小游做了。你已经让我足够舒服了」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「不……是轮到我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1357.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 72)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶……真、真的可以吗？」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶……真、真的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6488.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 73)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「虽然不知道能不能做好……如果不能给小游回礼的话，我会睡不好的」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「虽然不知道能不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6489.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 74)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……恋、恋人之间……只有一边付出是不好的。所以我也要给你做」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……恋、恋人之"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1358.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 75)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……谢谢你，凑」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……谢谢你，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07d.png"], "render" => true]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.unit("本編/y10_04a", 76)']
[cm]
　我把睡衣脱了下来，凑有些难为情地移开的视线。
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="我把睡衣脱了下来，凑有些难为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 77)']
[cm]
　……好久不见的，变大了的自己……有些奇怪的现实感让人难为情。
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="……好久不见的，变大了的自己"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1359.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 78)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑……我准备好了」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑……我准备好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6490.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 79)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呃，嗯……哇……」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呃，嗯……哇…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 80)']
[cm]
　凑看到我的那个时，身体都惊讶地颤抖了。我也是很难为情，不能一直保持这样。
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="凑看到我的那个时，身体都惊讶"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6491.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 81)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「好、好大……这个，怎么办才好？只要摸上去就舒服了吗？」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「好、好大……这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1360.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 82)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。呃……握住摩擦起来，会慢慢变舒服的」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯。呃……握住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6492.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 83)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这样啊……小游，给自己做过吗？」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这样啊……小游"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1361.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 84)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃，嗯……只做过几次」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃，嗯……只做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 85)']
[cm]
　没有自慰经验的男性，应该比女性更少……性欲这种东西，听说男人年轻时非常强。
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="没有自慰经验的男性，应该比女"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 86)']
[cm]
　……凑似乎就没做过这种事情。H的事情对她而言似乎就是未知的领域。
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="……凑似乎就没做过这种事情。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6493.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 87)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……恋人之间是怎么做的呢？」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……恋人之间是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1362.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 88)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「听说也一样用手做……或者用嘴做。这当然也有个人倾向……」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「听说也一样用手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 89)']
[cm]
　我才说到一半，凑就慢慢靠了上来。然后，慢慢地摸上了我那膨胀起来的那个。
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="我才说到一半，凑就慢慢靠了上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6494.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 90)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那就用嘴做吧。小游也是用嘴给我做的」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「那就用嘴做吧。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1363.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 91)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃……凑、凑……」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃……凑、凑…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "rule:500:wipe_10:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min13a.png"], "render" => true]], [%["fade" => "rule:500:wipe_10:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min13a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6495.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 92)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……啊唔」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……啊唔」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1364.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 93)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呀……」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呀……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 94)']
[cm]
　凑用手拿着我的那个，张开大口咬住了前端。
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="凑用手拿着我的那个，张开大口"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 95)']
[cm]
　……不，似乎是想要放进嘴里，但只能放进龟头的一半左右……嘴里温暖的粘膜摩擦着，快感慢慢扩散开来。
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="……不，似乎是想要放进嘴里，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6496.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 96)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈……果然好大。放不进去啊，这个……戳戳」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈……果然好大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1365.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 97)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱、抱歉……呃……」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「抱、抱歉……呃"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6497.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 98)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「没什么好道歉的，这是我必须努力的时候啊。再来一次……啊唔」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「没什么好道歉的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1366.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 99)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，碰到了……（牙齿）……」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，碰到了……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 100)']
[cm]
　虽然完全不痛，牙齿的感触碰到敏感的部分让人有些害怕……凑为了保证自己的牙齿不会碰到，暂时放弃了放进嘴里。
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="虽然完全不痛，牙齿的感触碰到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6498.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 101)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「还是过会挑战吧，先好好接吻吧……啾。啊唔……嗯。啾，啾」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「还是过会挑战吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1367.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 102)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……呃，嗯……嗯……」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……呃，嗯…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 103)']
[cm]
　正如她所说的，凑对我的那个倾下了亲吻的雨点。比起放进嘴里，这种纯粹的嘴唇爱抚的触碰感更让人舒服。
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="正如她所说的，凑对我的那个倾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6499.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 104)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾……啾唔。啊唔……这个能吃吗……？啊唔。啾呼……」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾……啾唔。啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 105)']
[cm]
　从边上咬上去吮吸，似乎是刚想到的一样用舌尖舔舐爱抚……敏感的棒芯涌出的快感，让前端溢出了透明的露水。
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="从边上咬上去吮吸，似乎是刚想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6500.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 106)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，好像有什么出来了……因为我问了可不可以吃，所以才流出来的？」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊，好像有什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1368.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 107)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「大概，不是可以放进嘴里的东西……嗯……」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「大概，不是可以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6501.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 108)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「总觉得……有些H。如果吸了这个，大概会剥掉作为女人的一层皮……啊呜」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「总觉得……有些"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min13b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min13b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6502.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 109)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……啾唔」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……啾唔」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1369.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 110)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃……啊……」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃……啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 111)']
[cm]
　凑笨拙地把我的前端含进嘴里，发出了吸吮声。吸光了一直漫延到尿道口的汁液。
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="凑笨拙地把我的前端含进嘴里，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 112)']
[cm]
　感觉到不断从背后游上来的快感，不由得让我要喊出自己快要射了……因为这先流出的水，是射精的前兆。
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="感觉到不断从背后游上来的快感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6503.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 113)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼……啊呜。啾噗……啾噗。啊姆……啾」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼……啊呜。啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6504.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 114)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「比起放进嘴里，这样似乎更有感觉……小游。啾……啾……」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「比起放进嘴里，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 115)']
[cm]
　凑这么问的时候，我已经完全不能回答了……嘴里轻微的碰撞感，吻上去的感觉，全都是会让我要射精的快感。
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="凑这么问的时候，我已经完全不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 116)']
[cm]
　用尽全力拼命忍着……直视着我的东西被爱抚的光景，已经想要射的诱惑冲上了头。
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="用尽全力拼命忍着……直视着我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1370.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 117)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑，凑……已经，要去了……」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑，凑……已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6505.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 118)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊唔……要去？去哪里？就……啊唔……嗯嗯，又流下来了……」
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊唔……要去？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1371.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 119)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……要、要去了……就是要出来了……」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……要、要去"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6506.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 120)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「要出来？诶，怎么出来的……啊，我用手也来给你做吧。我搓搓搓」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「要出来？诶，怎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min13b.png"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["file" => "effect/フラッシュH2"], "render" => false]], [%["fade" => "cut"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min13b.png"])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1372.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 121)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……呃……突，突然这样子……唔……唔，啊啊……」
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……呃……突，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 122)']
[cm]
　凑用舌头仔细舔着我的前端的同时，握着在颤动的肉棒上下搓着。射精感一下子膨胀起来，都快让我放弃忍耐了。
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="凑用舌头仔细舔着我的前端的同"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => false]], [])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 123)']
[cm]
　但是快乐的波浪只差一点就到绝顶了，勉强没有让它溢出堤坝……作为代替，汁液开始不停地溢出来。
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="但是快乐的波浪只差一点就到绝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6507.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 124)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「流出了这么多没关系吗……？像是快流光了啊……啾。啾唔」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「流出了这么多没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1373.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 125)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……啊啊……咕，嗯……啊……」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……啊啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 126)']
[cm]
　无法反抗，性器官被麻痹着，不断发热的快感传递扩散开来……我抓住床单，可以说像少女一样扭动着身体。
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="无法反抗，性器官被麻痹着，不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6508.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 127)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「小游……发出了很舒服的声音。已经可以去了哦？」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「小游……发出了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1374.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 128)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「就、就算你说可以了……」
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「就、就算你说可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 129)']
[cm]
　即使被喜欢的人不断爱抚着，但马上就绝顶是很让人羞耻的。
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="即使被喜欢的人不断爱抚着，但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 130)']
[cm]
　露出谁都不能看见的样子……如果这是成为恋人的必要条件的话。我用来压制快感的理性，如同打开了一扇门一样，慢慢地扩散开来。
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="露出谁都不能看见的样子……如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6509.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 131)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我已经忍不住了……啊姆。呼……咕。啊呜，嗯姆……啾啪……啾……」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我已经忍不住了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1375.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 132)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃……唔……啊啊……！」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃……唔……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 133)']
[cm]
　凑把刚才只放进过一半的我的那个，一口气放进了嘴里。温暖的感触，和贴上来的舌头的感触，终于让我走向了忘我的境地。
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="凑把刚才只放进过一半的我的那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6510.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 134)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼嗯……嗯，嗯唔……啾……啾噗。啾噗……」
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼嗯……嗯，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1376.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 135)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……去……去了……啊，凑……啊！」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……去……去了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min13c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min13c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6511.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 136)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呃呜……！？」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呃呜……！？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 137)']
[cm]
　灼热的液体在肉棒的中心上涌，产生了激烈的脉动。瞬间，灼热的液体从我身体里冲出，从被凑含住的前端迸发出来。
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="灼热的液体在肉棒的中心上涌，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6512.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 138)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哇……唔。到嘴里了……」
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哇……唔。到嘴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1377.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 139)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱、抱歉……吐出来也没关系。我去拿纸巾」
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「抱、抱歉……吐"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6513.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 140)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……咕噜。没事……咳」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……咕噜。没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1378.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 141)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃……难道说，喝掉了？」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃……难道说，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 142)']
[cm]
　凑露出有些痛苦的表情点了点头。当然，表情的意思是，刚才的不是什么美味。
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="凑露出有些痛苦的表情点了点头"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 143)']
[cm]
　然后发现握住的我的那个还是硬邦邦的……她难以置信地，舔干净手上的精液，再一次开始了爱抚。
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="然后发现握住的我的那个还是硬"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1379.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 144)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑、凑……已经，都射过一次了……」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑、凑……已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6514.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 145)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……小游，你还很精神啊？还这么硬啊……现在还是，很舒服的样子啊」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……小游，你还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 146)']
[cm]
　凑……比我想象的更H更积极。一开始给我撸的时候还是有些痛的，但快感马上就开始扩散。
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="凑……比我想象的更H更积极。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6515.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 147)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我再让你射一次，今天就结束……啊姆。啾……舔……」
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我再让你射一次"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1380.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 148)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢、谢谢……呃……咕……」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「谢、谢谢……呃"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 149)']
[cm]
　大概是让我射过一次所以心态放松了，凑开始找起了敏感的地方。舌头爬上肉棒的里筋，剥开包皮，用指尖摩擦起里面来。
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="大概是让我射过一次所以心态放"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1381.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 150)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……又要……又要去了……凑……」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……又要……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6516.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 151)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊姆……啾。可以射出来哦……？」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊姆……啾。可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 152)']
[cm]
　凑一边说着一边唰唰地上下撸着肉棒。被精液和唾液弄得润湿而光泽的肉棒被她的手粘稠地摩擦着，快感一下子就超越了临界。
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="凑一边说着一边唰唰地上下撸着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1382.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 153)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……呃，啊……呃！」
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……呃，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min13d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min13d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6517.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 154)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呀……！」
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呀……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1383.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 155)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔……咕，唔……」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「唔……咕，唔…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 156)']
[cm]
　因为从没有这么短时间就射两次，所以我不知道……全身颤抖，说不出话来。
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="因为从没有这么短时间就射两次"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 157)']
[cm]
　我的那个第一次像是要把最后的力量用尽一般剧烈颤抖着，白色的情欲倾泻在凑的脸上。
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="我的那个第一次像是要把最后的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 158)']
[cm]
　这之后，浓稠的精液完全没有停下的意思，不断流了出来……腰部以下完全没了力气，保持姿势都已经是极限了。
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="这之后，浓稠的精液完全没有停"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6518.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 159)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……真是说不出来的味道……小游，原来积攒了这么多啊」
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……真是说不出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1384.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 160)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃……不要这么说啊」
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃……不要这么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 161)']
[cm]
　和同龄的女孩子们住在一起，自慰也很难办到……虽然也有罪恶感，但如果性欲太强根本做不了女仆。
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="和同龄的女孩子们住在一起，自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 162)']
[cm]
　我这半年里，还以为自己已经接近圣人了……看来完全不是。真想继续沉浸在这快乐里。
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="我这半年里，还以为自己已经接"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 163)']
[cm]
　……同时我觉得，这样的凑太让人喜爱了。射了她一脸，必须马上给她擦拭干净才是……
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="……同时我觉得，这样的凑太让"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_11:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[faceimg file="柳ヶ瀬湊/MIN_F_5_1_03"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[qlie tag="savefilter" arg="0"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07d.png"], "render" => true]], [%["fade" => "rule:500:wipe_11:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07d.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6519.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 164)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哇，厉害……头发都沾上了，必须得去洗手间啊。小游沾上什么没有？」
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哇，厉害……头"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_4_0_04"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1385.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 165)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……嗯，这样大概就没事了吧」
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……嗯，这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "5_", "file4" => "1_", "file5" => "14", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_5_1_14.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "5_", "file4" => "1_", "file5" => "14", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_5_1_14.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 166)']
[cm]
　把脸弄干净的时候，凑似乎是很难为情地吐出舌头笑了。我也觉得很难为情，脸一个劲在发烫。
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="把脸弄干净的时候，凑似乎是很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "5_", "file4" => "1_", "file5" => "10", "storage" => "dpng_fixed/data14/立ち絵/柳ヶ瀬湊/min_s_5_1_10.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "5_", "file4" => "1_", "file5" => "10", "storage" => "dpng_fixed/data14/立ち絵/柳ヶ瀬湊/min_s_5_1_10.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6520.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 167)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「太好了，我也能为你做些事情。虽然是第一次，但还是能做得到啊」
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「太好了，我也能"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_4_0_18"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1386.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 168)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「做得很好啊，凑。谢谢你」
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「做得很好啊，凑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "11", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_5_1_11.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "11", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_5_1_11.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6521.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 169)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，小游好久没笑了。原来是这么舒服啊」
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊，小游好久没"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_4_0_22"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1387.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 170)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「本来还以为会怎么样呢……凑明明说过声音不能太大的」
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「本来还以为会怎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "10", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_5_0_10.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "10", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_5_0_10.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6522.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 171)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「本来还以为男孩子不会怎么叫喊的……小游，刚才就啊嗯啊嗯地喊着」
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「本来还以为男孩"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:縦衝撃")']
[playse storage="data5/効果音/se135.ogg" buf="1"]
[faceimg file="朝日/ASA_F_4_0_30"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1388.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 172)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，啊嗯啊嗯……唔，果然是喊了吗。啊啊，好难为情……」
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，啊嗯啊嗯…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_5_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_5_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6523.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 173)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊哈哈……不用太在意。可爱的小游，我也喜欢啊」
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊哈哈……不用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "13", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_5_2_13.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "13", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_5_2_13.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6524.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 174)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「所以如果积攒太多就和我说，我就给你做……我在说啥啊」
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「所以如果积攒太"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "15", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_5_0_15.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "15", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_5_0_15.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6525.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 175)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「冷静下来以后就慢慢地害羞起来了……好，今天还是洗洗脸睡了吧。明天就回到健全的二人关系了吧」
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「冷静下来以后就"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_4_0_34"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1389.ogg")']
[eval exp='global.QReader.unit("本編/y10_04a", 176)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃……」
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 177)']
[cm]
　用嘴为我做已经心满意足了……说实话，我很喜欢现在和凑的关系。
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="用嘴为我做已经心满意足了……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "13", "storage" => "dpng_fixed/data14/立ち絵/柳ヶ瀬湊/min_s_5_0_13.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "13", "storage" => "dpng_fixed/data14/立ち絵/柳ヶ瀬湊/min_s_5_0_13.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 178)']
[cm]
　……大概压抑着的性欲会越发强烈。我客观地考虑后，觉得应该更自重一点。嗯，大概是这样没错。
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="……大概压抑着的性欲会越发强"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "1_", "file5" => "14", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_5_1_14.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "1_", "file5" => "14", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_5_1_14.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6526.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 179)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……说说罢了。大概是不可能停下来的，这么快乐的事情」
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……说说罢了。"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se245.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 180)']
[cm]
　凑说着，露出恶作剧般的微笑，看了看外面的情况走出了房间……我还是错开时间去洗手间比较好。
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="凑说着，露出恶作剧般的微笑，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 181)']
[cm]
　会再给我做吗……不，利用露娜大人安排我们在一起房间的好意不太好。
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="会再给我做吗……不，利用露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_07:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30h.png"], "render" => true]], [%["fade" => "rule:500:wipe_07:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30h.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y10_04a", 182)']
[cm]
　但是我和凑，已经慢慢地无法把这天的情形停下来了。
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="但是我和凑，已经慢慢地无法把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y10_04a", 183)']
[cm]
　恋爱的人是盲目的。因为凑能留在东京而感到安心，然后在谁都看不见的两人独处一室的环境下，我们已经管不了能到何种地步了。
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="恋爱的人是盲目的。因为凑能留"]
[eval exp="global.QReader.after()"]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "900", "file" => "motion/僔儍僢僞ー廲", "rep0" => "bg/EC01"], "render" => false]], [%["fade" => "cut", "wait" => "click:2000"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/y11_01a.ks" target="*MAIN"]
