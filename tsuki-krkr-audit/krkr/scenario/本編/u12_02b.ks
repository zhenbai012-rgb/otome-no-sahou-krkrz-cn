; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/u12_02b", 0)']
[scenetitle arg="\"将全世界都送给她\"|\"12月下旬\""]
[eval exp='global.SceneName = "将全世界都送给她"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/u12_02b")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/u12_02b"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/u12_02c.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm54.ogg" vol="20"]
[playse storage="data5/効果音/se204.ogg" buf="2" vol="50"]
[eval exp='global.QReader.unit("本編/u12_02b", 0)']
[cm]
　巨大的欢呼声此起彼伏。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="巨大的欢呼声此起彼伏。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 1)']
[cm]
　是我们前面登场的人，露娜大人的服装获得了雷鸣般的掌声，沐浴着众人的喝彩，感动不已。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="是我们前面登场的人，露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 2)']
[cm]
　我和尤希在舞台的一旁握着手，聆听着那个声音。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="我和尤希在舞台的一旁握着手，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 3)']
[cm]
　在途中忽然注意到了一件事，让后面的队伍听到对话不太妙吧，虽然想到了但为时已晚，现在我们的声音不是无法传达到了吗。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="在途中忽然注意到了一件事，让"]
[eval exp="global.QReader.after()"]
[stopse buf="2"]
[eval exp='global.QReader.unit("本編/u12_02b", 4)']
[cm]
　——那个，尤希。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="——那个，尤希。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj4244.ogg")']
[eval exp='global.QReader.unit("本編/u12_02b", 5)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「什么事？」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「什么事？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 6)']
[cm]
　露娜大人她们果然好厉害呢。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="露娜大人她们果然好厉害呢。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj4245.ogg")']
[eval exp='global.QReader.unit("本編/u12_02b", 7)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是啊。虽说这个结果我也很清楚，因为她是我的对手」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「是啊。虽说这个结"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 8)']
[cm]
　能赢吗？
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="能赢吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj4246.ogg")']
[eval exp='global.QReader.unit("本編/u12_02b", 9)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「会怎样呢？我也不知道能不能赢」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「会怎样呢？我也不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj4247.ogg")']
[eval exp='global.QReader.unit("本編/u12_02b", 10)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「与其这么说……实际上，胜负什么的都无所谓了」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「与其这么说……实"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 11)']
[cm]
　诶？
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="诶？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj4248.ogg")']
[eval exp='global.QReader.unit("本編/u12_02b", 12)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「因为她也讨厌输，不管结果如何，我们都会互相赌气，说不定会从唯心论发展到互相抬杠的地步」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「因为她也讨厌输，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 13)']
[cm]
　也是啊。
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="也是啊。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj4249.ogg")']
[eval exp='global.QReader.unit("本編/u12_02b", 14)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「请不要笑我，不过，在这一点上，我信心十足」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「请不要笑我，不过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 15)']
[cm]
　是什么呢，可以告诉我吗？
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="是什么呢，可以告诉我吗？"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se204.ogg" buf="2" vol="50"]
[eval exp='global.QReader.unit("本編/u12_02b", 16)']
[cm]
　在我询问的瞬间，又再次掀起了波涛般的掌声。
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="在我询问的瞬间，又再次掀起了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 17)']
[cm]
　刚好是瑞穗大人退场的时候，观众直到最后一刻都毫不吝啬地为今天最优秀的服装献上了最真挚的感动。
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="刚好是瑞穗大人退场的时候，观"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 18)']
[cm]
　直到声音停下来为止，尤希一直等待着默不作声，是因为她觉得声音无法传到我这边吧。
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="直到声音停下来为止，尤希一直"]
[eval exp="global.QReader.after()"]
[stopse buf="2"]
[eval exp='global.QReader.unit("本編/u12_02b", 19)']
[cm]
　不久，我们清楚地看到瑞穗大人从舞台上退了下来。
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="不久，我们清楚地看到瑞穗大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 20)']
[cm]
　轮到我们了，互相用力握了握手，之后立刻在一瞬间分开了。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="轮到我们了，互相用力握了握手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj4250.ogg")']
[eval exp='global.QReader.unit("本編/u12_02b", 21)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星，我去了」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「游星，我去了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg20b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg20b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u12_02b", 22)']
[cm]
　尤希迈出了第一步。啪嗒，鞋子发出了清脆的响声。
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="尤希迈出了第一步。啪嗒，鞋子"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "bg/BG_wh"], "render" => false]], [%["fade" => "rule:1000:wipe_08:$00"]])']
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj4251.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u12_02b", 23)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「从现在开始，我——」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「从现在开始，我—"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 24)']
[cm]
　掌声现在消失了。从她迈出第一步起，尤希的声音传入了我的耳中。
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="掌声现在消失了。从她迈出第一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj4252.ogg")']
[eval exp='global.QReader.unit("本編/u12_02b", 25)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「——会比谁都绚丽多彩」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「——会比谁都绚丽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "none"], "render" => false], %["kind" => "image", "id" => 1, "props" => %["scalex" => "800", "scaley" => "800", "rotz" => "-90", "time" => "3000", "move" => "outquart"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["file" => "bg/BG_wh", "alpha" => "0"], "render" => false]], [%["fade" => "rule:900:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["scalex" => "800", "scaley" => "800", "rotz" => "-90", "time" => "3000", "move" => "outquart"])']
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png" opacity=0]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["time" => "1200", "alpha" => "$FF", "blend" => "add"], "render" => false]], [%["wait" => "click:2000"]])']
[layopt layer=12 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "ev/UFJ09A", "show" => "false", "x" => "1600", "y" => "-360", "scalex" => "300", "scaley" => "300"], "render" => false]], [%["fade" => "cut", "wait" => "click:100"]])']
[layopt layer=11 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "200", "scaley" => "200", "time" => "500", "move" => "inoutquart"], "render" => false], %["kind" => "image", "id" => 3, "props" => %["file" => "ev/UFJ09A", "show" => "false", "x" => "-1280", "y" => "1440", "scalex" => "400", "scaley" => "400", "blend" => "normal"], "render" => false]], [%["wait" => "click:600"]])']
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["show" => "true", "x" => "700", "y" => "720", "scalex" => "200", "scaley" => "200", "time" => "500", "move" => "inoutquart"], "render" => false], %["kind" => "image", "id" => 2, "props" => %["x" => "-1280", "y" => "-360", "scalex" => "400", "scaley" => "400", "time" => "0"], "render" => false], %["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj09a.png", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "time" => "0"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["file" => "bg/BG_wh", "alpha" => "00"], "render" => false]], [%["wait" => "click:600"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj09a.png", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "time" => "0"])']
[layopt layer=12 page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png" opacity=00]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "none"], "render" => false], %["kind" => "image", "id" => 2, "props" => %["x" => "640", "y" => "360", "scalex" => "200", "scaley" => "200", "time" => "500", "move" => "inoutquart"], "render" => false], %["kind" => "image", "id" => 4, "props" => %["time" => "1500", "alpha" => "$FF", "blend" => "add"], "render" => false]], [%["wait" => "click:2000"]])']
[layopt layer=12 page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "bg/BG_wh"], "render" => false], %["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => false]], [])']
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "none"], "render" => false]], [%["fade" => "rule:1000:wipe_08:$00"]])']
[layopt layer=11 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u12_02b", 26)']
[cm]
　瞬间一片空白。
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="瞬间一片空白。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 27)']
[cm]
　大家的目光都聚集到了新的感动之上，需要一点时间让视觉将情报传递给大脑，然后再去理解。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="大家的目光都聚集到了新的感动"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 28)']
[cm]
　喂喂这是什么情况？明明觉得前一件的服装已经完美无瑕了，但现在这件服装也毫不逊色啊！
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="喂喂这是什么情况？明明觉得前"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/拍手・手拍子_1.ogg" buf="1" vol="200"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/u12_02b", 29)']
[cm]
　啪，最早的掌声响了起来。
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="啪，最早的掌声响了起来。"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/拍手・少人数～軽い_1.ogg" buf="1" vol="200"]
[eval exp='global.QReader.unit("本編/u12_02b", 30)']
[cm]
　接着，啪啪的掌声不断响起，不久之后，声音如同猛烈的飓风般此起彼伏。
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="接着，啪啪的掌声不断响起，不"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se204.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/u12_02b", 31)']
[cm]
　最后，众多的掌声汇聚在一起，形成了巨大的风暴，会场中刮起了怒涛般的掌声和欢呼声。
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="最后，众多的掌声汇聚在一起，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["x" => "0", "y" => "0", "scalex" => "200", "scaley" => "200", "time" => "500", "move" => "inoutquart"], "render" => true]], [%["wait" => "click:500"]])']
[eval exp='global.QImages.update(1, %["x" => "0", "y" => "0", "scalex" => "200", "scaley" => "200", "time" => "500", "move" => "inoutquart"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "time" => "500", "move" => "outquart"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "time" => "500", "move" => "outquart"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u12_02b", 32)']
[cm]
　尤希稍稍错开了一下时间，迈步走了上去，并非是在等待那个声音。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="尤希稍稍错开了一下时间，迈步"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 33)']
[cm]
　只是，不知道是否由于第一步慢了的原因，她的步调非常快，如同耀武扬威般前进着。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="只是，不知道是否由于第一步慢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 34)']
[cm]
　这非常适合她，光明正大地走着，无所畏惧，笔直前进。
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="这非常适合她，光明正大地走着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg20b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg20b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u12_02b", 35)']
[cm]
　洋溢着自信的步伐，如同平常时的她让大家看到的拥有高贵荣耀的贵族的身姿，不带任何一点只让我看的撒娇恋人的模样。
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="洋溢着自信的步伐，如同平常时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 36)']
[cm]
　会场上的欢呼声经久不息。这和我想象的不同，与瑞穗大人登场时相比毫不逊色。
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="会场上的欢呼声经久不息。这和"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 37)']
[cm]
　虽然可能单纯是因为服装非常惊艳，加上稳健的步伐，还有那奇迹般的风格！小小的脸庞！以及谁都会被那闪耀所迷住的美丽金发！
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="虽然可能单纯是因为服装非常惊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 38)']
[cm]
　说不定是借由那个冲击力从而打破了不利的局面。面对尤希的美，不管男女老少，都被迷住了。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="说不定是借由那个冲击力从而打"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 39)']
[cm]
　看这个形势说不定能夺得最优秀奖……不，还不是高兴的时候！
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="看这个形势说不定能夺得最优秀"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "bg/BG17g", "y" => "540", "scalex" => "100", "scaley" => "100"], "render" => false]], [])']
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore left=0 top=540]
[image layer=11 page=fore storage="data2/画像/bg/bg17g.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u12_02b", 40)']
[cm]
　视野的前端出现的是我熟知的小小的身姿。而在舞台的前端，哥哥正坐在比任何人都能看得更清楚的地方。
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="视野的前端出现的是我熟知的小"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 41)']
[cm]
　他即使鼓了掌，也没有发出声音，用冷静的目光看着尤希。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="他即使鼓了掌，也没有发出声音"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 42)']
[cm]
　那个哥哥是不会把票投给尤希的，要颠覆这个不利条件，果然还需要再推一下。
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="那个哥哥是不会把票投给尤希的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 43)']
[cm]
　为了达成这个目的，我祈祷着有谁能注意到我设置的机关。现在，那个机关仍被当作装饰品看待。
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="为了达成这个目的，我祈祷着有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 44)']
[cm]
　需要一个人告诉会场中的大家那个机关，这个人必须容易感动嗓门大，还得知识渊博，而且不能只有他一个人。
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="需要一个人告诉会场中的大家那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "none"], "render" => false], %["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:300:wipe_02:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[layopt layer=11 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg20b.png", "y" => "360"], "render" => true]], [%["fade" => "rule:300:wipe_02:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg20b.png", "y" => "360"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u12_02b", 45)']
[cm]
　但是每个人的时间本来就不长，尤希已经站到了舞台的最前端了。
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="但是每个人的时间本来就不长，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 46)']
[cm]
　已经到了？我有点着急了，是因为走得太快的原因吗，到达舞台前也太快了一点。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="已经到了？我有点着急了，是因"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj09a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj09a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u12_02b", 47)']
[cm]
　这样时间就多出来了，尤希应该准确把握好时间的吧，多余的时间要用来摆姿势。她在舞台的最前端突然露出脚，然后——
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="这样时间就多出来了，尤希应该"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4135.ogg")']
[eval exp='global.QReader.unit("本編/u12_02b", 48)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊」"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/足音・ハイヒール02_1.ogg" buf="1" vol="200"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj09b.png"], "render" => true]], [%["fade" => "overlap:1000"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj09b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u12_02b", 49)']
[cm]
　——啪的一声。
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="——啪的一声。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 50)']
[cm]
　左脚脚后跟狠狠地踩在了舞台的最前端。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="左脚脚后跟狠狠地踩在了舞台的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 51)']
[cm]
　位置真够悬的，再向前一步就要掉下去……不如说鞋子除了脚后跟以外，其余部分都悬在半空中。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="位置真够悬的，再向前一步就要"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/u12_02b", 52)']
[cm]
　尤希如同昨天跟我说的一样，比其他任何模特迈出的最后一步都要靠前。
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="尤希如同昨天跟我说的一样，比"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 53)']
[cm]
　那一刻，不知道是不是由于尤希用力踩出那一步的冲击的原因，从衣服上掉下的装饰品向舞台下面飘了下去。
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="那一刻，不知道是不是由于尤希"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 54)']
[cm]
　就在哥哥的座位附近，在能够清楚看清舞台的席位上，哥哥的头动了下。
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="就在哥哥的座位附近，在能够清"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 55)']
[cm]
　哥哥把目光投向地板，之后以惊人的速度把头转向了舞台，尤希就站在那里。
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="哥哥把目光投向地板，之后以惊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 56)']
[cm]
　我从舞台侧面是不太可能看到他的脸的，但不可思议的是，总觉得哥哥的嘴动了动。
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="我从舞台侧面是不太可能看到他"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 57)']
[cm]
「Edelweiss？」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="「Edelweiss？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 58)']
[cm]
　不知道是不是传染给了隔壁的人，舞台前排的人互相开始窃窃私语。「雪绒花？」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="不知道是不是传染给了隔壁的人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 59)']
[cm]
　最前排说出的词语开始持续发酵，知道那个花名的人们都看起了小册子。
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="最前排说出的词语开始持续发酵"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 60)']
[cm]
　学校准备的小册子，上面写着模特的姓名和作品的主题。尤希的服装主题是「我美丽的祖国」。
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="学校准备的小册子，上面写着模"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 61)']
[cm]
　装饰在衣服上的「龙胆」，高贵的金发，以及「雪绒花」，把这些都联系到一起之时，是的，所有人都意识到了。
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="装饰在衣服上的「龙胆」，高贵"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 62)']
[cm]
「啊啊，原来她是瑞士人啊」。
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="「啊啊，原来她是瑞士人啊」。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "bg/BG17g", "show" => "false", "x" => "1280", "scalex" => "200", "scaley" => "200"], "render" => false]], [])']
[layopt layer=11 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u12_02b", 63)']
[cm]
　接着，在他们眼中隐约感到美丽的服装，在理解了其中玄妙的瞬间——
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="接着，在他们眼中隐约感到美丽"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se204.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "bg/BG17g", "show" => "true", "x" => "0", "time" => "1000", "move" => "inoutquart"], "render" => false]], [%["fade" => "rule:500:wipe_01:$00", "wait" => "click:1000"]])']
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore left=0 top=0]
[image layer=11 page=fore storage="data2/画像/bg/bg17g.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["x" => "640", "scalex" => "100", "scaley" => "100", "time" => "500"], "render" => false]], [])']
[layopt layer=11 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u12_02b", 64)']
[cm]
　再次掀起了鼓掌的狂潮。
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="再次掀起了鼓掌的狂潮。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 65)']
[cm]
　以前，北斗曾说过。「如果要把故乡当做主题的话，就要简单明了到连我们日本人都能一眼看出来的程度」。
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="以前，北斗曾说过。「如果要把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 66)']
[cm]
　就知名度而言，这个花是具有压倒性的。那个国家的国花，给人以在群山之中美丽绽放的高贵洁白之花的印象。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="就知名度而言，这个花是具有压"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/u12_02b", 67)']
[cm]
　把代表纯洁的花装饰在身体上的尤希，缓缓转过身来。损失掉的时间，想必想用加快返回的步伐来弥补吧。
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="把代表纯洁的花装饰在身体上的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 68)']
[cm]
　但是在最后，尤希做了一个很不得了的举动。
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="但是在最后，尤希做了一个很不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 69)']
[cm]
　不，对观众而言是一种服务，尤希所做的不得了的举动是对我而言的。
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="不，对观众而言是一种服务，尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj09c.png"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["file" => "none"], "render" => false]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj09c.png"])']
[layopt layer=11 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u12_02b", 70)']
[cm]
　把那个只让我看到的美丽微笑和秋波一起送给了会场的所有人。
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="把那个只让我看到的美丽微笑和"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se204.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/u12_02b", 71)']
[cm]
　作为恋人的我可以保证。穿着那个服装的尤希，在这巨大的喝彩之中让他们看到那种笑容的话，不管是什么样的男人都会被俘虏的。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="作为恋人的我可以保证。穿着那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u12_02b", 72)']
[cm]
　好不甘心，所以想拥抱她。回到这里之后，要毫不犹豫地抱住独占她。
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="好不甘心，所以想拥抱她。回到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "bg/BG17g"], "render" => false]], [%["fade" => "rule:500:wipe_08:$00"]])']
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/bg/bg17g.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u12_02b", 73)']
[cm]
　如同天使一般的我的恋人，没有继续在会场中散播她那小恶魔般的魅力，最后用凛然的步伐结束了这股狂潮。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="如同天使一般的我的恋人，没有"]
[eval exp="global.QReader.after()"]
[stopbgm]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "false", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "motion/僔儍僢僞ー廲", "pri" => "900", "blend" => "normal", "rep0" => "bg/EC01"], "render" => false]], [%["fade" => "cut"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "true"], "render" => false]], [%["fade" => "cut", "wait" => "click:2000"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/u12_02c.ks" target="*MAIN"]
