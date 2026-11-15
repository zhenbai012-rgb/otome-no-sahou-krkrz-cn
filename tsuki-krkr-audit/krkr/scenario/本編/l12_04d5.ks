; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/l12_04d5", 0)']
[scenetitle arg="\"悲惨世界（法国作家维克多·雨果同名作品）\"|\"12月下旬\""]
[eval exp='global.SceneName = "悲惨世界（法国作家维克多·雨果同名作品）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/l12_04d5")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/l12_04d5"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp='Q.copy(Q, "sys", "\\lk,0")']
[qlie tag="syssub" name="Avg_Create"]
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
[eval exp="1"]
[jump target="*SecneBack"]
[endif]
[eval exp="1"]
[endif]

*REPLAY1
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[eval exp="1"]
[endif]
[if exp="Q.AVG_SceneOnSkip==1"]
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
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[playbgm storage="data1/音楽/bgm01.ogg" vol="100" loop="true" time="800" pan="50" voltype="bgm"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN11C"], "render" => false], %["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07c.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07c.png"])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[endif]
[eval exp="0"]
[qlie tag="savefilter" arg="1"]
[facehide]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0821.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 0)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「只有这件事我想确定一下」
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「只有这件事我想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6198.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 1)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「什么」
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「什么」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0822.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 2)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不仅仅是朝日，对[ruby text="僕"]我也会更加喜欢吧？」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不仅仅是朝日，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6199.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 3)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真是个少女啊」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「真是个少女啊"]
[eval exp="global.QReader.after()"]
[faceimg show="true"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => false]], [%["fade" => "rule:500:wipe_09:$00"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 4)']
[cm]
　被说要夺走我的第一次的人这么说，真让人无语。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="被说要夺走我的第一次的人这么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "L_", "file3" => "2_", "file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_2_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "L_", "file3" => "2_", "file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_2_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6200.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 5)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「当然了，我正是这个意思，我想爱你更深」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「当然了，我正"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0823.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 6)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么我要换衣服了，你先出去到外面等一下可以吗？」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那么我要换衣服"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 7)']
[cm]
　我满足了露娜的愿望，而她的喜悦超出了我的想象。
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="我满足了露娜的愿望，而她的喜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6201.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 8)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「太好了。我一直很在意以前的约定，这样就终于可以实现我和朝日的誓言了」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「太好了。我一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 9)']
[cm]
　是露娜主动说出「想和我结合」时候的事情吗？如果是的话，我当时可就做了一个不得了的约定啊。
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="是露娜主动说出「想和我结合」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 10)']
[cm]
　但是既然她很高兴，那就没什么不好吧，我这么想过。当时没有太深入地考虑。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="但是既然她很高兴，那就没什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6202.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 11)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么我也回房间去做些准备。那个道具放在哪儿呢……毕竟是两个月前的事情了」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么我也回房"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 12)']
[cm]
　现在看来，如果当时想得更深一些就好了。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="现在看来，如果当时想得更深一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_2_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6203.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 13)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，而且我和朝日的初吻是最美好的回忆。为了营造那天的气氛，穿上校服等着我」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，而且我和"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 14)']
[cm]
　而且要求越来越多了，我真的不要紧吗。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="而且要求越来越多了，我真的不"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file3" => "0_", "file5" => "01", "show" => "true", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_01.png"]]], [%["fade" => "anime:1500:アニメーション/シャッター夜_縦"]])']
[eval exp='global.QActors.update(1, %["file3" => "0_", "file5" => "01", "show" => "true", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_01.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm42.ogg"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6204.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 15)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛，本来应该是夏季校服……脱了会很冷吧，这次就这样吧」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘛，本来应该"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 16)']
[cm]
　露娜大人总是很积极。
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="露娜大人总是很积极。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 17)']
[cm]
　她抱着胳膊威严地站立着，平时的干劲不足就像是骗人的一样，不过这样也挺帅气的。
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="她抱着胳膊威严地站立着，平时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6205.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 18)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么朝日」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么朝日」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["show" => "false", "hide" => "true", "x" => "1100", "file0" => "朝日/", "file1" => "ASA_", "file2" => "S_", "file3" => "0_", "file4" => "0_", "file5" => "00", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_0_0_00.png"]]], [])']
[eval exp='global.QActors.update(7, %["show" => "false", "hide" => "true", "x" => "1100", "file0" => "朝日/", "file1" => "ASA_", "file2" => "S_", "file3" => "0_", "file4" => "0_", "file5" => "00", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_0_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3368.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 19)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「在」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「在」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6206.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 20)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「今天我作为主导的一方，可能会对你提出各种无理的要求，所以有言在先」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「今天我作为主"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "01", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_01.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "01", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3369.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 21)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好的」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6207.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 22)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我喜欢你」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我喜欢你」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "18", "storage" => ""]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "18", "storage" => ""], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3370.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 23)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是的」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是的」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6208.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 24)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「要说有多喜欢的话，我可以对你奉献出超越当前的一切，所以我也希望你把一切都奉献给我」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「要说有多喜欢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "20", "storage" => ""]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "20", "storage" => ""], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3371.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 25)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的。但是为什么现在要说这种话呢？」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好的。但是为什"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6209.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 26)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「因为我可能会做出一些稍微强迫你的事，但是，我爱你，只有这件事希望你不要怀疑，就是这个意思」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「因为我可能会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "19", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_19.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "19", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_19.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3372.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 27)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好的」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 28)']
[cm]
　露娜大人真的很会操纵我的心情，现在我觉得除了疼痛以外无论什么我都能忍受。
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="露娜大人真的很会操纵我的心情"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6210.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 29)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么，首先是——」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么，首先是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 30)']
[cm]
　露娜大人瞥了一眼我的裙子。呜，突然有一种将要发生什么的预感。
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="露娜大人瞥了一眼我的裙子。呜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6211.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 31)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「在这个状态下，把内衣脱到膝盖位置」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「在这个状态下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "21", "storage" => ""]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "21", "storage" => ""], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3373.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 32)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「一上来就很变态呢」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「一上来就很变态"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 33)']
[cm]
　反正都要被她脱掉，不是连裤袜而是过膝袜真是太好了。如果是连裤袜被脱掉的话，感觉变态度更高。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="反正都要被她脱掉，不是连裤袜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6212.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 34)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我没有用牙齿帮你脱，你就应该谢天谢地了」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我没有用牙齿"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "22", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_22.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "22", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_22.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3374.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 35)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个……」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 36)']
[cm]
　本来想拖延一下时间，但是露娜大人仍然是那副威严站立的姿态，似乎不太可能轻易放过我。
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="本来想拖延一下时间，但是露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 37)']
[cm]
　不过她已经说了爱我，总之先老老实实地听从指示吧。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="不过她已经说了爱我，总之先老"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 38)']
[cm]
　我把手深进裙子里，把内衣脱到膝盖位置。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="我把手深进裙子里，把内衣脱到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6213.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 39)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这种动作也练习过吗？」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这种动作也练"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "01", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_01.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "01", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3375.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 40)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「姑且做过一些女性风格的走路练习，但是也仅此而已」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「姑且做过一些女"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6214.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 41)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「原来如此。接下来，坐到床上」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「原来如此。接"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "02", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_02.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "02", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3376.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 42)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的。普通的坐姿可以吗？」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好的。普通的坐"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_l_0_2_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6215.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 43)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「对。坐下之后，把裙子提起来」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「对。坐下之后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "22", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_22.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "22", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_22.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3377.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 44)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「怎、怎么感觉变态度增加了呢……」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「怎、怎么感觉变"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file2" => "L_", "file4" => "0_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file2" => "L_", "file4" => "0_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_00.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 45)']
[cm]
　而且露娜大人在我的眼前蹲下，就在正前方。
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="而且露娜大人在我的眼前蹲下，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "30", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_30.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "30", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_30.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3378.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 46)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个，这个距离太让人害臊了……」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个，这个距离"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6216.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 47)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么，我和你第一次结合时衣服被脱掉就不觉得害臊吗？」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么，我和你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "13", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_13.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "13", "storage" => "dpng_fixed/data14/立ち絵/朝日/asa_s_0_0_13.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3379.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 48)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是，是我给您脱的……」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是，是我给您脱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 49)']
[cm]
　对啊，这么说来这样就扯平了。自己干坏事的时候竟然没有罪恶感，虽然已经晚了，还是应当反省。
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="对啊，这么说来这样就扯平了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN18A"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]], %["kind" => "actor", "id" => 7, "props" => %["file0" => "none", "storage" => ""]]], [%["fade" => "rule:800:wipe_08:$00"]])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18a.png"]
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp='global.QActors.update(7, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 50)']
[cm]
　但是在她眼前这样，果然还是感到特别羞耻。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="但是在她眼前这样，果然还是感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3380.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 51)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6217.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 52)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「怎么了」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「怎么了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3381.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 53)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「太羞耻了，请尽量不要看」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「太羞耻了，请尽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6218.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 54)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你是少女吗」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你是少女吗」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3382.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 55)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「比起那个，为什么还开着灯呢？太羞耻了，请把灯关掉吧」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「比起那个，为什"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6219.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 56)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你是少女吗」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你是少女吗」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 57)']
[cm]
　她在一一吐槽之后，握住了手中的东西。一想到我正在被露娜大人触摸，就不可思议地硬了。
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="她在一一吐槽之后，握住了手中"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4812a.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 58)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「然而那一天，我很惊讶你竟然还长着这种东西，不过说老实话，当时的样子很萎靡……」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「然而那一天，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3383.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 59)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「非常抱歉」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「非常抱歉」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6221.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 60)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不，这不需要道歉。只是觉得我自己还处于从容的状态，所以那并不是那么讨厌的东西」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不，这不需要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 61)']
[cm]
　露娜大人把我重要的部位朝右朝左拨弄，太难为情了。
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="露娜大人把我重要的部位朝右朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6222.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 62)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，痛吗？抱歉」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，痛吗？抱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3384.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 63)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，不太……或者说完全没有。甚至，那个……」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不，不太……或"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6223.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 64)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「舒服吗？」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「舒服吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 65)']
[cm]
　我微微点头。既然被露娜大人掌握了主动权，说谎也没有意义。
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="我微微点头。既然被露娜大人掌"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6224.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 66)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，不得了了」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，不得了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3385.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 67)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这、这次又怎么了」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这、这次又怎么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6225.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 68)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「到刚才为止一直觉得『并不是那么讨厌的东西』，变成了『太可爱了没办法』的东西」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「到刚才为止一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3386.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 69)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真是难以言喻的光荣」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「真是难以言喻的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6226.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 70)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「让喜欢的人感到舒服，真是非常开心的事……怎么感觉胸口一紧」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「让喜欢的人感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 71)']
[cm]
　露娜大人，您这句话让我也胸口一紧。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="露娜大人，您这句话让我也胸口"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6227.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 72)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「话说，其实呢，我试着调查了一些引起快感的方法」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「话说，其实呢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3387.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 73)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6228.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 74)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以说，上次我们都太无知了对吧，应该怎么做好呢……我调查了一番」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「所以说，上次"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3388.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 75)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「如、如何调查的？」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「如、如何调查的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6229.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 76)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛，那个……在网络上」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘛，那个……"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se811.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d5", 77)']
[cm]
　我愕然了。
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="我愕然了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 78)']
[cm]
　我高傲的主人，在网上……调查什么呢……
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="我高傲的主人，在网上……调查"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6230.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 79)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，不好了。渐渐萎了下去，这是我的责任吗？我的心情变得非常抱歉」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，不好了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3389.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 80)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜呜，不能这样，露娜大人……那个美丽高傲的露娜大人，竟然在因特网上打出中学生经常搜索的关键字，一想到这里，就想为自己的没用而落泪，我竟然让露娜大人去做那种事……」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呜呜，不能这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6231.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 81)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你……变成朝日之后真的很入戏啊，已经找不到一点游星同学的影子了哦」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你……变成朝"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se146.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3390.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 82)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「非常抱歉，今天已经不行了……我的可爱的露娜大人竟然……搜索那种关键字……」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「非常抱歉，今天"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 83)']
[cm]
　假如现在进入露娜大人的搜索引擎，在空的状态下点击之后会列出那些单词呢？只是想象一下就感到心里非常难受。
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="假如现在进入露娜大人的搜索引"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6232.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 84)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……好像都是我的责任呢。知道了，是我不好。现在就用网上看到的方法让你舒服，期待吧。如果你不期待的话，我会伤心的」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊……好像都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3391.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 85)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人看了……这种动画呀、那种动画……」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人看了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6233.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 86)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日不好的地方是一旦入戏之后就连我的话都不听了。也罢，我也很想疼爱朝日，实在没办法等待了。开始啰」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日不好的地"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d5", 87)']
[cm]
　我已经变成了无意识的、空虚的人偶，断了线的提线人偶。
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="我已经变成了无意识的、空虚的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN18B"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 88)']
[cm]
　但是那些线硬是被露娜大人给接上了，于是提线人偶又复活了。
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="但是那些线硬是被露娜大人给接"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3392.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 89)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呃……」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呃……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6234.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 90)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊姆……嗯姆，嗯——」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊姆……嗯姆"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se809.ogg" buf="2"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3393.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 91)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呃，诶！？诶——！？」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呃，诶！？诶—"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 92)']
[cm]
　我吃了一惊。何止吃惊，甚至都要吓死了。露娜大人竟然？我的可爱的露娜大人竟然？做什么呢！？
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="我吃了一惊。何止吃惊，甚至都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[playse storage="data5/効果音/se127.ogg" buf="1"]
[font size="29:29"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3394.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 93)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「您的脑袋被门挤了吗！？」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「您的脑袋被门挤"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.unit("本編/l12_04d5", 94)']
[cm]
　舔来舔去。
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="舔来舔去。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:横衝撃")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3395.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 95)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯……！」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯……！」"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[stopse buf="2"]
[eval exp='global.QReader.unit("本編/l12_04d5", 96)']
[cm]
　露娜大人的舌头紧贴着我的敏感部位。从未体验过的快感使我的芯不禁颤动起来。
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="露娜大人的舌头紧贴着我的敏感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3396.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 97)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜大人，不可以……作为樱小路露娜大人」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露、露娜大人，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6235.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 98)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯姆……噗哈。我不是那么高大的人物哦」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯姆……噗哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3397.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 99)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是露娜大人，怎么能，用嘴……嘴，那个……我的……」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但是露娜大人，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN18A"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6236.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 100)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「受惊了吗」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「受惊了吗」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 101)']
[cm]
　我不停地点头。露娜大人从心里感到满意似的微笑了。
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="我不停地点头。露娜大人从心里"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6237.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 102)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「据说这样非常舒服，而且这是我这边可以掌握主导权的好方法」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「据说这样非常"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6238.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 103)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「更进一步，考虑到从这里还可以观察朝日的表情……不好意思，我有点激动了」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「更进一步，考"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 104)']
[cm]
　真是个抖S呢。
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="真是个抖S呢。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6239.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 105)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我一直期待着对朝日做这种事，不要干扰嘛」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我一直期待着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3398.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 106)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但、但是那个、脏……脏东西……」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但、但是那个、"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6240.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 107)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哼」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 108)']
[cm]
　哔唧！被她用指尖戳了一下。我的命根再次传过一阵颤抖。
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="哔唧！被她用指尖戳了一下。我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6241.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 109)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也一样，其他人的东西就连想象都很讨厌。谁会去碰那种东西啊。要是暴露给我看的话，就把他放到断头台上砍掉」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我也一样，其"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6242.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 110)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是刚才也说了，朝日的小弟弟是这么的……可爱啊。一点也不脏，甚至可以说现在已经让人爱到无法自拔的程度了。啊……嗯」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「但是刚才也说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN18B"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 111)']
[cm]
　露娜大人再次把我身体的一部分吞进口中，涂上唾液。
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="露娜大人再次把我身体的一部分"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6243.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 112)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯姆……嗯姆，啾……嘞咯，嗯嘞噢……嘞咯，嘞咯……」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯姆……嗯姆"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6244.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 113)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾，啾，嗯姆，嘞咯……嗯噜噜……啾，嘞咯，嘞溜……嗯，啾」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯啾，啾，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6245.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 114)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯弗弗……嗯啾，啾，嘞咯……嘞咯，嘞咯嗯……嘞噢，嘞，嘞咯……」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯弗弗……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3399.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 115)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜，呜哇……」
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呜，呜哇……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 116)']
[cm]
　根本没有想到。无法想象。现在发生的事情难以置信。
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="根本没有想到。无法想象。现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 117)']
[cm]
　那个露娜大人竟然做出这种事。自尊心很高的我的主人露娜大人正咬着我那肮脏的部位。
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="那个露娜大人竟然做出这种事。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 118)']
[cm]
　从这个角度看去，露娜大人的样子妖艳得令人恐惧。虽然本来就是个带有妖气的人……今天的气氛特别蛊惑人心。
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="从这个角度看去，露娜大人的样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6246.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 119)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯姆，啾，啾……嘞咯，嘞咯，嗯嘞咯……啾噜」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯姆，啾，啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6247.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 120)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘞咯，啾啪，嗯啾……嘞咯，嗯姆，嘞咯，啾啪……嗯，嗯姆……啾」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘞咯，啾啪，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 121)']
[cm]
　而且最可怕的是……受到如此待遇的我自己……现在非常舒服。
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="而且最可怕的是……受到如此待"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 122)']
[cm]
　被露娜大人咬着的部位逐渐变硬了，甚至涨得有点疼，也就是说我的真实想法是希望露娜大人进一步做下去。
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="被露娜大人咬着的部位逐渐变硬"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 123)']
[cm]
　好舒服……但是如果说出这句话，就会变成请求露娜大人做出这种行为。
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="好舒服……但是如果说出这句话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6248.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 124)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾，啾，啾噗，嗯，嘞咯……嗯噗，啾，啾……啾叭，啾叭，啾噗」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯啾，啾，啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6249.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 125)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾噗，啾，啾噜……嘞咯嘞咯，嗯姆……嘞咯，咯嘞……嗯啾」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯啾噗，啾，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 126)']
[cm]
　在我心中处于神圣地位的人，为了我而做出这种事……我不知道怎么应对比较好。但是，我也不知道自己的渴求是否正确。
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="在我心中处于神圣地位的人，为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 127)']
[cm]
　怎么办…露娜大人，我感到、很爽……
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="怎么办…露娜大人，我感到、很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 128)']
[cm]
　这时候，我不经意地看向露娜大人的脸，结果和正在窥视我表情的那双眼睛视线相撞。
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="这时候，我不经意地看向露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 129)']
[cm]
　我不敢继续和她对视，只好把目光移开。见状之下，露娜大人发出了坏笑。
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="我不敢继续和她对视，只好把目"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN18A"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18a.png"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6250.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 130)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「噗哈……你，感到害羞吗？」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「噗哈……你，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3400.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 131)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 132)']
[cm]
　我默默地点头，心里有一种不好的预感。
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="我默默地点头，心里有一种不好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6251.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 133)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「爽吗？」
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「爽吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 134)']
[cm]
　我再次默默地点头，结果被她用舌尖舔了一下。
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="我再次默默地点头，结果被她用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6252.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 135)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「反应太小很无聊……」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「反应太小很无"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 136)']
[cm]
　被她蹬了一眼。可是就算您这么说……
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="被她蹬了一眼。可是就算您这么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6253.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 137)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，这是命令，发出声音」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，这是命"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3401.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 138)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈！？」
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈！？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 139)']
[cm]
　不好的预感果然命中了，无理取闹的要求随即到来。
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="不好的预感果然命中了，无理取"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6254.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 140)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「有感觉的话就发出声音，不允许憋着。我知道的，因为你这里有反应」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「有感觉的话就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 141)']
[cm]
　我像拨浪鼓一样摇头，而露娜大人很开心地看着这样的我。
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="我像拨浪鼓一样摇头，而露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6255.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 142)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「如果你敢憋着」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「如果你敢憋着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 143)']
[cm]
　露娜大人伸出手指，把指尖对着那个不能触摸的地方。
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="露娜大人伸出手指，把指尖对着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ")']
[playse storage="data5/効果音/se860.ogg" buf="1"]
[playse storage="data5/効果音/se132.ogg" buf="2"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6256.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 144)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我就插进去」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我就插进去」"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se826.ogg" buf="2"]
[eval exp='global.QReader.unit("本編/l12_04d5", 145)']
[cm]
　这个人是认真的……
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="这个人是认真的……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN18B"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6257.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 146)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么继续。啊……嘞咯嘞咯」
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么继续。啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3402.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 147)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯……」
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN18C"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18c.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6258.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 148)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「声音」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「声音」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 149)']
[cm]
　露娜大人的食指前进了。我明白了。
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="露娜大人的食指前进了。我明白"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN18B"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6259.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 150)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯姆……啾，啾噗……嘞咯，嘞，嘞噢……嗯啾，嗯噗……嘞咯嘞咯，嗯啾，啾」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯姆……啾，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6260.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 151)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘞咯，嗯啾，嗯啾……嘞咯，嗯，嗯姆，咕，嗯咕……嗯啾噗……嗯啾」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘞咯，嗯啾，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3403.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 152)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 153)']
[cm]
　我预感到不出声就会被她杀掉。
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="我预感到不出声就会被她杀掉。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 154)']
[cm]
　但是要发出声音，究竟发出什么样的声音好呢。经常在段子里听到的「啊」、「嗯」之类的可以吗。
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="但是要发出声音，究竟发出什么"]
[eval exp="global.QReader.after()"]
[stopse buf="2"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6261.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 155)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾噜噜，嘞咯嘞咯嘞咯，嗯噜噜噜……」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯啾噜噜，嘞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3404.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 156)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊哈，啊啊，啊啊」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊哈，啊啊，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3405.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 157)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊啊——。啊——啊——。嗯嗯。嗯哼」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊啊——。啊—"]
[eval exp="global.QReader.after()"]
[font size="36:36"]
[eval exp='global.QFx.deferEffect("motion:振動")']
[playse storage="data5/効果音/se135.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN18C"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18c.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 158)']
[cm]
　插进去了！
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="插进去了！"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3406.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 159)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「……！！」
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「……！！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 160)']
[cm]
　恐怕插到第一关节的深度了。
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="恐怕插到第一关节的深度了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN18B"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6262.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 161)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾，啾噗，嗯，噜嘞嘞嘞……嗯奴噜……啾噜，嗯，嘞咯」
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯啾，啾噗，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 162)']
[cm]
　露娜大人已经不用语言警告了，仅仅把「敢开玩笑的话就插你」这种无言的威慑传达给我。
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="露娜大人已经不用语言警告了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 163)']
[cm]
　可是就算您那么说……我真的不知道怎么做才好。
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="可是就算您那么说……我真的不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6263.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 164)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯噗，嗯啾，啾噜……嗯啾，嗯啾噜……哈，啾啪，嗯姆……啾噗！啾噜」
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯噗，嗯啾，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3407.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 165)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，哈……啊，啊啊，呼……嗯」
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，哈……啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 166)']
[cm]
　没办法，我只好试着表演那种感觉。第一关节以上不要再插入了。
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="没办法，我只好试着表演那种感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6264.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 167)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾噜，啾哩，嗯啾噜……啾啪，啾噗，啾咆！啾噗！」
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啾噜，啾哩，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6265.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 168)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯嘞，嘞咯，啾噜噜……噜嘞嘞嘞，啾……嘞咯嘞咯，嗯啾噜」
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯嘞，嘞咯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3408.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 169)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈啊，呼……啊，嗯，呼哈……嗯，啊」
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，哈啊，呼…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN18C"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18c.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 170)']
[cm]
　当我发出声音的时候，露娜大人抬起头盯着我看。
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="当我发出声音的时候，露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 171)']
[cm]
　她明显正在观察我嘴上的动作，好过分啊，我明明不想发出声音的。
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="她明显正在观察我嘴上的动作，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6266.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 172)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾啪，啾噗，嗯啾，啾……啾！嗯啾，啾，啾！」
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啾啪，啾噗，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3409.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 173)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，呀，嗯……哈，嗯，啊……呀，哈……」
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，呀，嗯……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6267.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 174)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘞咯嘞咯……嗯啾！啾噗！啾噜嗯！嗯啾，啾，啾噜！」
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘞咯嘞咯……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3410.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 175)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呼，哈……啊，啊，嗯……呼啊，啊，什、么……啊」
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呼，哈……啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 176)']
[cm]
　露娜大人的手指在我体内咕尼咕尼地乱动，恐怕意思是说「怎么了」。请别再用手指说话了。
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="露娜大人的手指在我体内咕尼咕"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3411.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 177)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个、以前做的、时候的……快要出来、的感觉……」
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个、以前做的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6268.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 178)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾！啾咆！啾噜嗯！啾咆！啾咆咆！啾咆嗯！」
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯啾！啾咆！"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se809.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d5", 179)']
[cm]
　说了「快要出来」之后变得更加激烈了！
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="说了「快要出来」之后变得更加"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 180)']
[cm]
　到了这一步，露娜大人用手握住我的一部分，开始刮磨。
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="到了这一步，露娜大人用手握住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3412.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 181)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「什……！那个、不行……求……求求您、了……！」
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「什……！那个、"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6269.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 182)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾咆！啾嘭！啾咆！啾噗噜！啾咆！啾咆！啾噗！」
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啾咆！啾嘭！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6270.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 183)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾噜噜！啾嘭！啾咆！啾嘭！啾噗！啾噗噜！啾！啾嗯！」
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啾噜噜！啾嘭"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d5", 184)']
[cm]
　露娜大人好像根本不听我的请求。她摩挲着被唾液涂的黏滑的部位，把前端咬住，用手指抓住下面撸动。我已经忘了出声了。
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="露娜大人好像根本不听我的请求"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3413.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 185)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，出了，啊，啊！呀，哈。啊，露娜、大人……呼啊，哈！」
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，出了，啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6271.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 186)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾噗噜！啾噗啾咆，啾嘣！啾噜噜噜，嗯啾！啾，啾咆！」
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啾噗噜！啾噗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6272.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 187)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾啪！啾噗啾噗，嗯啾！啾啪！啾噜，嗯啾！啾噜！」
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啾啪！啾噗啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3414.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 188)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，啊，嘿……！哈，啊，啊，出、出来了……所以、嘴……！」
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，啊，嘿……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6273.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 189)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾噗噜！啾嘣！啾噗噜，啾咆……啾噜！啾咕，嗯啾噜！」
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啾噗噜！啾嘣"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3415.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 190)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「所、所以说、要出来了――」
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「所、所以说、要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:振動")']
[playse storage="data5/効果音/se135.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d5", 191)']
[cm]
　我试图用手推开露娜大人。但是在那个瞬间，她的指头插入到第二关节深度，让想说话的我马上卡壳了。太过分了。
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="我试图用手推开露娜大人。但是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3416.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 192)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊呜——！？」
*__tsuki_read_192
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊呜——！？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6274.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 193)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾噗噜！啾嘣！啾咆！啾噗噜，啾！啾噜！」
*__tsuki_read_193
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啾噗噜！啾嘣"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6275.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 194)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾咆，啾咆！啾嘭！啾噗噜，啾啪！啾咆！」
*__tsuki_read_194
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啾咆，啾咆！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3417.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 195)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，啊，啊——！出、出来——！」
*__tsuki_read_195
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，啊，啊——"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[stopse buf="1"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN18D"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18d.png"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3418.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 196)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈！啊！啊————！」
*__tsuki_read_196
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈！啊！啊——"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6276.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 197)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯姆！？嗯姆，咕，嗯姆……！嗯姆……啾噜，啾噜……咕噜」
*__tsuki_read_197
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯姆！？嗯姆"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6277.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 198)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾，啾，啾……啾，啾姆，啾噜……咕噜」
*__tsuki_read_198
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啾，啾，啾…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 199)']
[cm]
　让我发射，然后把射出的东西全部喝下……此外还用力吮吸，真的被她全部喝掉了。
*__tsuki_read_199
[eval exp="global.QReader.arm()"]
[p page="让我发射，然后把射出的东西全"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3419.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 200)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈啊……哈，哈……哈」
*__tsuki_read_200
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈啊……哈，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN18E"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18e.png"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6278.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 201)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，哈啊，哈……哈哈，哈哈哈……好、好，你很努力……」
*__tsuki_read_201
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，哈啊，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 202)']
[cm]
　在露娜大人心中，我的待遇就像受到演艺训练的小狗一样。
*__tsuki_read_202
[eval exp="global.QReader.arm()"]
[p page="在露娜大人心中，我的待遇就像"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3420.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 203)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「太过分……这种事情……一般、真的会做吗……？」
*__tsuki_read_203
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「太过分……这种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6279.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 204)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「爽了吗？」
*__tsuki_read_204
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「爽了吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3421.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 205)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
*__tsuki_read_205
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 206)']
[cm]
　我沉默了。既然已经射了，就不能再找借口了。
*__tsuki_read_206
[eval exp="global.QReader.arm()"]
[p page="我沉默了。既然已经射了，就不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6280.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 207)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「如果你感觉很爽，那么大家都会做吧，我看着也很开心」
*__tsuki_read_207
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「如果你感觉很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3422.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 208)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，这一次，是否有快感姑且不论……在露娜大人的、口……口中」
*__tsuki_read_208
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不，这一次，是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6281.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 209)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
*__tsuki_read_209
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3423.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 210)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「射了出来……非常抱歉」
*__tsuki_read_210
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「射了出来……非"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 211)']
[cm]
　虽然多次想提醒她，结果还是射到露娜大人嘴里了。被射了那种东西之后还不讨厌的人应该没有吧。
*__tsuki_read_211
[eval exp="global.QReader.arm()"]
[p page="虽然多次想提醒她，结果还是射"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6282.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 212)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「非常难喝」
*__tsuki_read_212
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「非常难喝」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3424.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 213)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「对不起……」
*__tsuki_read_213
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「对不起……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6283.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 214)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是特别可爱」
*__tsuki_read_214
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「但是特别可爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3425.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 215)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶？」
*__tsuki_read_215
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6284.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 216)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「太可爱了完全停不下来。朝日，我喜欢你……你很可爱。对我来说，没有人比你更可爱了」
*__tsuki_read_216
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「太可爱了完全"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6285.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 217)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以我一点也不讨厌，甚至可以说我希望你射到嘴里，因此硬是想办法让你射了」
*__tsuki_read_217
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「所以我一点也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 218)']
[cm]
　被射了那种东西之后还不讨厌的人……有了……
*__tsuki_read_218
[eval exp="global.QReader.arm()"]
[p page="被射了那种东西之后还不讨厌的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3426.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 219)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是果然太害羞了……而且我的心情也充满歉意」
*__tsuki_read_219
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但是果然太害羞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6286.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 220)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「原谅我」
*__tsuki_read_220
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「原谅我」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 221)']
[cm]
　露娜大人抱着我的下半身，在大腿内侧或大腿根、以及有时在萎靡的部位印上吻痕。
*__tsuki_read_221
[eval exp="global.QReader.arm()"]
[p page="露娜大人抱着我的下半身，在大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 222)']
[cm]
　看来那里似乎已经变得敏感，一旦被露娜大人的嘴唇碰到就会不由自主地颤抖。见此情形，露娜大人再次露出了坏笑。
*__tsuki_read_222
[eval exp="global.QReader.arm()"]
[p page="看来那里似乎已经变得敏感，一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6287.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 223)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你真的很可爱啊。要不以后一直扮成朝日怎么样」
*__tsuki_read_223
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你真的很可爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3427.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 224)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个……我不要」
*__tsuki_read_224
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个……我不要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6288.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 225)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？莫非你其实并不愿意吗？那就不好意思了……我希望你实话实说」
*__tsuki_read_225
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？莫非你其"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 226)']
[cm]
　这是在捉弄我吗，还是说她真的这么天然……不过露娜大人确实对这种事情几乎一无所知。
*__tsuki_read_226
[eval exp="global.QReader.arm()"]
[p page="这是在捉弄我吗，还是说她真的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6289.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 227)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日？」
*__tsuki_read_227
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3428.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 228)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「很、很爽……」
*__tsuki_read_228
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「很、很爽……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6290.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 229)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
*__tsuki_read_229
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3429.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 230)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「爽到渴求露娜大人的程度……所以，我很害怕」
*__tsuki_read_230
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「爽到渴求露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3430.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 231)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我不可能强求露娜大人『请为我做这种事吧』，所以请别太逼我了……」
*__tsuki_read_231
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我不可能强求露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6291.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 232)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「没有逼你。自然地提出请求也没什么不好吧，爽的话就跟我说」
*__tsuki_read_232
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「没有逼你。自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3431.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 233)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不行，我无法对露娜大人说出『更加激烈一些』、『我希望这样做』、『我希望那样做』什么的」
*__tsuki_read_233
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不行，我无法对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6292.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 234)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「都说了这里不需要客气」
*__tsuki_read_234
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「都说了这里不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3432.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 235)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那么，露娜大人会听我的请求吗？」
*__tsuki_read_235
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那、那么，露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6293.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 236)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「――啊？」
*__tsuki_read_236
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「――啊？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3433.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 237)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「因为您上次非常害羞……我可以对您说『希望这样做』、『希望那样做』之类的吗？」
*__tsuki_read_237
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「因为您上次非常"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 238)']
[cm]
　被略显强迫地玩到最后，再加上羞耻心的作用，我使用了别扭的语气。
*__tsuki_read_238
[eval exp="global.QReader.arm()"]
[p page="被略显强迫地玩到最后，再加上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 239)']
[cm]
　结果当然是大失败。
*__tsuki_read_239
[eval exp="global.QReader.arm()"]
[p page="结果当然是大失败。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6294.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 240)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日……刚才明明那么可爱，竟然说出这种话……你好像还不明白，我和你之间有着所谓主人和仆从的区别，是你自己说过想要这种关系的」
*__tsuki_read_240
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日……刚才"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3434.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 241)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是的」
*__tsuki_read_241
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是的」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6295.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 242)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你还会听我的话吧？」
*__tsuki_read_242
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你还会听我的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3435.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 243)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「正有此意」
*__tsuki_read_243
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「正有此意」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6296.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 244)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那就稍微给你一点惩罚吧，而且还没达到最终目的呢」
*__tsuki_read_244
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那就稍微给你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3436.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 245)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「最、最终目的……」
*__tsuki_read_245
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「最、最终目的…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 246)']
[cm]
　对啊，露娜大人的目标在别的地方，我们正是为了实现那个目标而开始的。
*__tsuki_read_246
[eval exp="global.QReader.arm()"]
[p page="对啊，露娜大人的目标在别的地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6297.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 247)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，四脚朝地趴下」
*__tsuki_read_247
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，四脚朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3437.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 248)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
*__tsuki_read_248
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6298.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 249)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「四脚朝地趴下，不是开玩笑哦。来吧，快点」
*__tsuki_read_249
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「四脚朝地趴下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 250)']
[cm]
　啊，我莫非……正在按下露娜大人的某个绝对不能触碰的开关？
*__tsuki_read_250
[eval exp="global.QReader.arm()"]
[p page="啊，我莫非……正在按下露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 251)']
[cm]
　但是我也不可能违背她的命令，只好两手两膝着地，变成了像狗一样的姿态。
*__tsuki_read_251
[eval exp="global.QReader.arm()"]
[p page="但是我也不可能违背她的命令，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN19A"], "render" => false]], [%["fade" => "rule:500:wipe_02:$00"]])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6299.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 252)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这样真好啊」
*__tsuki_read_252
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这样真好啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 253)']
[cm]
　这超乎常理的情况使我浑身发抖。
*__tsuki_read_253
[eval exp="global.QReader.arm()"]
[p page="这超乎常理的情况使我浑身发抖"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6300.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 254)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日重要的地方全都可以看到。支配感真是太棒了」
*__tsuki_read_254
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日重要的地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 255)']
[cm]
　我现在眼睛看着自己的床，可爱的主人并不在那里。
*__tsuki_read_255
[eval exp="global.QReader.arm()"]
[p page="我现在眼睛看着自己的床，可爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 256)']
[cm]
　露娜大人转到我的后面，把我脱掉内衣的下半身的裙子卷上去。
*__tsuki_read_256
[eval exp="global.QReader.arm()"]
[p page="露娜大人转到我的后面，把我脱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 257)']
[cm]
　也就是说我下面什么也没穿，自己最羞耻的部分正展示在露娜大人面前。
*__tsuki_read_257
[eval exp="global.QReader.arm()"]
[p page="也就是说我下面什么也没穿，自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 258)']
[cm]
　我并非讨厌这样，但是太丢人了，被露娜大人看着，心里充满了所谓暴露狂的罪恶感。
*__tsuki_read_258
[eval exp="global.QReader.arm()"]
[p page="我并非讨厌这样，但是太丢人了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6301.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 259)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「先从哪儿下手呢？」
*__tsuki_read_259
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「先从哪儿下手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 260)']
[cm]
　剥出的前端被抓住了，无法抵抗。
*__tsuki_read_260
[eval exp="global.QReader.arm()"]
[p page="剥出的前端被抓住了，无法抵抗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3438.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 261)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜大人」
*__tsuki_read_261
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露、露娜大人」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6302.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 262)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「怎么了」
*__tsuki_read_262
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「怎么了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3439.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 263)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人不嫌弃吗」
*__tsuki_read_263
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人不嫌弃"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6303.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 264)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「一点也不。刚才也说过了，只要是你的身体，无论哪个部分都非常可爱」
*__tsuki_read_264
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「一点也不。刚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 265)']
[cm]
　啾，我听到了亲吻的声音。通常的做法应该听不见，她是故意发出声音的。
*__tsuki_read_265
[eval exp="global.QReader.arm()"]
[p page="啾，我听到了亲吻的声音。通常"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6304.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 266)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么继续吧，绝对不要逃避哦，敢逃避就插你」
*__tsuki_read_266
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么继续吧，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 267)']
[cm]
　又要被插。
*__tsuki_read_267
[eval exp="global.QReader.arm()"]
[p page="又要被插。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6305.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 268)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么……嘞咯」
*__tsuki_read_268
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么……嘞咯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3440.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 269)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「――！！」
*__tsuki_read_269
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「――！！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 270)']
[cm]
　在、舔、哪、里……！
*__tsuki_read_270
[eval exp="global.QReader.arm()"]
[p page="在、舔、哪、里……！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 271)']
[cm]
　我的屁股中心袭来了诱惑的感触。一旦放松的话全身的力气都要消失了一样。
*__tsuki_read_271
[eval exp="global.QReader.arm()"]
[p page="我的屁股中心袭来了诱惑的感触"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3441.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 272)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜、露娜露娜露娜、露娜大人……！」
*__tsuki_read_272
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露、露娜、露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6306.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 273)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「露娜露娜大人是谁。不明白我在做什么也没关系，继续吧」
*__tsuki_read_273
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「露娜露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6307.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 274)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……嘞咯，嘞咯……嘞咯嗯，嘞咯」
*__tsuki_read_274
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……嘞咯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3442.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 275)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人，只有这个是……嘿呜，被可爱的、露娜大人……那样……」
*__tsuki_read_275
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人，只有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3443.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 276)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「最、脏的地方……嘿，呜呜……嘿呜！」
*__tsuki_read_276
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「最、脏的地方…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6308.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 277)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「迟也罢早也罢，我要用舌头爬过你身体的每一个地方」
*__tsuki_read_277
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「迟也罢早也罢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6309.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 278)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「把你的身体变成我的指头和舌头无所不及的东西，你的一切都是我的」
*__tsuki_read_278
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「把你的身体变"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3444.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 279)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……我本来就打算把一切都奉献给您……」
*__tsuki_read_279
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 280)']
[cm]
　从告白「展会那天的晚上把一切都奉献给您」的时候开始。
*__tsuki_read_280
[eval exp="global.QReader.arm()"]
[p page="从告白「展会那天的晚上把一切"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6310.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 281)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘞咯，嘞咯，嘞啾……嗯啾，啾，嘞咯……」
*__tsuki_read_281
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘞咯，嘞咯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3445.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 282)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，嘿，呜呜……啊，嘿啊，嗯……！」
*__tsuki_read_282
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，嘿，呜呜…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 283)']
[cm]
　心爱的人正在舔我肮脏的部位，这种罪恶感和背德感使我的身体更加敏感了。
*__tsuki_read_283
[eval exp="global.QReader.arm()"]
[p page="心爱的人正在舔我肮脏的部位，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6311.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 284)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，嗯……啾，啾，嘞咯……差不多可以了吧」
*__tsuki_read_284
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，嗯……啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3446.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 285)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……？」
*__tsuki_read_285
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6312.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 286)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「进入下个阶段。不要忘记最终目的哦」
*__tsuki_read_286
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「进入下个阶段"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 287)']
[cm]
　呜……到了这一步，我也不认为能够逃脱，接下来莫非是……
*__tsuki_read_287
[eval exp="global.QReader.arm()"]
[p page="呜……到了这一步，我也不认为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN19B"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 288)']
[cm]
　噜噗哩。
*__tsuki_read_288
[eval exp="global.QReader.arm()"]
[p page="噜噗哩。"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se149.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3447.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 289)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人――！？你说过逃避的话才会插我，我还没有逃避呢！？」
*__tsuki_read_289
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人――！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6313.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 290)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不是，等等，冷静。要确定事实，不是应该先接受现实吗！」
*__tsuki_read_290
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不是，等等，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3448.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 291)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「现实是指什么！？」
*__tsuki_read_291
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「现实是指什么！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6314.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 292)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我说过让你看着前面吧。亲眼看到的东西才是真实的，不要怀疑你的主人」
*__tsuki_read_292
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我说过让你看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 293)']
[cm]
　即使在说这些话的期间，露娜大人的指头仍然「呲噗哩」、「呲噗哩」地插了进来。
*__tsuki_read_293
[eval exp="global.QReader.arm()"]
[p page="即使在说这些话的期间，露娜大"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3449.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 294)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜、大人……等一下，很痛……」
*__tsuki_read_294
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜、大人……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6315.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 295)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我知道。我最开始也很痛。体内插入异物还是很恐怖的吧」
*__tsuki_read_295
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我知道。我最"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3450.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 296)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜呜……露娜大人，我相信您……」
*__tsuki_read_296
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呜呜……露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 297)']
[cm]
　每次指头前进的时候，舌头也在附近舔拭，她在给我施加润滑油。
*__tsuki_read_297
[eval exp="global.QReader.arm()"]
[p page="每次指头前进的时候，舌头也在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 298)']
[cm]
　而且侵入进来的指头像尺蠖一样活动着，感觉里面正在被扩大。
*__tsuki_read_298
[eval exp="global.QReader.arm()"]
[p page="而且侵入进来的指头像尺蠖一样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3451.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 299)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……感觉、不太舒服……」
*__tsuki_read_299
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人……感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6316.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 300)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，是吗，好奇怪啊……也许还需要一点时间，稍等」
*__tsuki_read_300
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，是吗，好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 301)']
[cm]
　露娜大人的手指还在「咕尼咕尼」地活动，但是她很快就发现那里实际上没有反应。露娜大人的手指活动逐渐缓慢下来。
*__tsuki_read_301
[eval exp="global.QReader.arm()"]
[p page="露娜大人的手指还在「咕尼咕尼"]
[eval exp="global.QReader.after()"]
[font size="18:18"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6317.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 302)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「……好无聊啊」
*__tsuki_read_302
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「……好无聊啊"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[playse storage="data5/効果音/se826.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3452.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 303)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
*__tsuki_read_303
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 304)']
[cm]
　听到了不得了的声音。
*__tsuki_read_304
[eval exp="global.QReader.arm()"]
[p page="听到了不得了的声音。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3453.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 305)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……我刚才遭受了相当不得了的事情，您竟然说那个『好无聊』……」
*__tsuki_read_305
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6318.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 306)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么有什么能让你高兴的方法吗，告诉我啊」
*__tsuki_read_306
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么有什么能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3454.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 307)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不知道……非常抱歉，我也是第一次」
*__tsuki_read_307
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不知道……非常"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6319.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 308)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是吗，是这样呢」
*__tsuki_read_308
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「是吗，是这样"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d5", 309)']
[cm]
　露娜大人停止活动，开始定睛观察。
*__tsuki_read_309
[eval exp="global.QReader.arm()"]
[p page="露娜大人停止活动，开始定睛观"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 310)']
[cm]
　我怎么觉得保持这个姿势待机好像有点傻……
*__tsuki_read_310
[eval exp="global.QReader.arm()"]
[p page="我怎么觉得保持这个姿势待机好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6320.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 311)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「果然要抓住重点吗」
*__tsuki_read_311
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「果然要抓住重"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3455.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 312)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
*__tsuki_read_312
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 313)']
[cm]
　露娜大人用没有插入的另外一只手开始摩擦我身体的一部分。
*__tsuki_read_313
[eval exp="global.QReader.arm()"]
[p page="露娜大人用没有插入的另外一只"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3456.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 314)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「什……？」
*__tsuki_read_314
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「什……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6321.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 315)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这里确实很舒服吧」
*__tsuki_read_315
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这里确实很舒"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 316)']
[cm]
　正在被「哇唏哇唏」地上下摩擦，而且用力很没有分寸。
*__tsuki_read_316
[eval exp="global.QReader.arm()"]
[p page="正在被「哇唏哇唏」地上下摩擦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:横揺れ")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3457.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 317)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「什、什么，等……露娜大人……！？」
*__tsuki_read_317
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「什、什么，等…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6322.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 318)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，叫出声来，这是命令」
*__tsuki_read_318
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，叫出声"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3458.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 319)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜呜……！」
*__tsuki_read_319
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呜呜……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 320)']
[cm]
　刷啦刷啦地上下活动的手，绵软绵软地在里面蠕动的手指。完全被露娜大人的手摆弄的感觉，虽然不算太悲惨，但是无可奈何的屈服感折磨着我。
*__tsuki_read_320
[eval exp="global.QReader.arm()"]
[p page="刷啦刷啦地上下活动的手，绵软"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3459.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 321)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈啊，哈……」
*__tsuki_read_321
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，哈啊，哈…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3460.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 322)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呀，咳……露娜大人，这个……要到什么时候……！」
*__tsuki_read_322
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呀，咳……露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6323.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 323)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我的最终目的是你的第一次，已经说过了吧」
*__tsuki_read_323
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我的最终目的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3461.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 324)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……！」
*__tsuki_read_324
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 325)']
[cm]
　而且令人可怕的是，被露娜大人的手玩弄的地方，刚刚射过一次却又变大变硬了。
*__tsuki_read_325
[eval exp="global.QReader.arm()"]
[p page="而且令人可怕的是，被露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6324.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 326)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？朝日，好像有反应了哦？或许变得有趣了」
*__tsuki_read_326
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？朝日，好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3462.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 327)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈啊……露娜大人……那个，这种事情……！」
*__tsuki_read_327
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，哈啊……露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6325.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 328)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「插入第二根」
*__tsuki_read_328
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「插入第二根」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN19C"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19c.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3463.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 329)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜呜……呜咕，嘿呜……！」
*__tsuki_read_329
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呜呜……呜咕，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6326.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 330)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日……太好玩了。你的身体正在做出反应，我终于懂了」
*__tsuki_read_330
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日……太好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3464.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 331)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那种、事情……呜呜，通常都是、反过来的……！」
*__tsuki_read_331
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那种、事情……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6327.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 332)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是你自己选择了主从关系吧。我应该早就提醒过了，我会随心所欲地做各种事」
*__tsuki_read_332
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「是你自己选择"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 333)']
[cm]
　无法反驳。露娜大人确实在事前有过提案，做出选择的是我。
*__tsuki_read_333
[eval exp="global.QReader.arm()"]
[p page="无法反驳。露娜大人确实在事前"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 334)']
[cm]
　被刷啦刷啦地上下摩擦的地方感觉很舒服，一想到我正在被露娜大人那美丽纤细的手指抓着……
*__tsuki_read_334
[eval exp="global.QReader.arm()"]
[p page="被刷啦刷啦地上下摩擦的地方感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6328.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 335)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，又变大了」
*__tsuki_read_335
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，又变大了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3465.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 336)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「对不起……！」
*__tsuki_read_336
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「对不起……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6329.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 337)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「明明说了不用道歉……那我这样做的话你会怎么办？」
*__tsuki_read_337
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「明明说了不用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6330.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 338)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「舔……啾」
*__tsuki_read_338
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「舔……啾」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3466.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 339)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嘿……！」
*__tsuki_read_339
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嘿……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 340)']
[cm]
　前端被舔了。那个唾液和粘膜的感触刺激着我的敏感部位。
*__tsuki_read_340
[eval exp="global.QReader.arm()"]
[p page="前端被舔了。那个唾液和粘膜的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6331.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 341)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘞咯，啾……嗯，又变大了，而且还在颤动」
*__tsuki_read_341
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘞咯，啾……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6332.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 342)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，我一直很想看到这个反应。看上去很痛苦地、焦躁地在我手中跳动的你的身体，我一直很想玩弄，好可爱啊」
*__tsuki_read_342
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，我一直"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se810.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d5", 343)']
[cm]
　此人是真正的S……事到如今我已经放弃了……！
*__tsuki_read_343
[eval exp="global.QReader.arm()"]
[p page="此人是真正的S……事到如今我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3467.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 344)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……」
*__tsuki_read_344
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6333.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 345)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
*__tsuki_read_345
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3468.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 346)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「只要露娜大人高兴……那么我也会高兴的」
*__tsuki_read_346
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「只要露娜大人高"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6334.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 347)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日…………不，即使你那个样子让我心中一荡」
*__tsuki_read_347
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日…………"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d5", 348)']
[cm]
　啾，敏感部位再次被她亲吻了。
*__tsuki_read_348
[eval exp="global.QReader.arm()"]
[p page="啾，敏感部位再次被她亲吻了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3469.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d5", 349)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……哈，啊……」
*__tsuki_read_349
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈……哈，啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN19D"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19d.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d5", 350)']
[cm]
　怎么办。就这样由着她下去，我想最后总会有完的时候。
*__tsuki_read_350
[eval exp="global.QReader.arm()"]
[p page="怎么办。就这样由着她下去，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 351)']
[cm]
　可是露娜大人享受着我的初体验……而且还是相当地享受。
*__tsuki_read_351
[eval exp="global.QReader.arm()"]
[p page="可是露娜大人享受着我的初体验"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 352)']
[cm]
　不过到了这一步，考虑到已经遭受了相当惨痛的待遇，难道还会有比这更厉害的吗……
*__tsuki_read_352
[eval exp="global.QReader.arm()"]
[p page="不过到了这一步，考虑到已经遭"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 353)']
[cm]
　我想这里就是最后的抉择了。保持沉默的话，就能在这里终止。如果对露娜大人说的话，还会有更加变本加厉的大悲剧等着我。
*__tsuki_read_353
[eval exp="global.QReader.arm()"]
[p page="我想这里就是最后的抉择了。保"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d5", 354)']
[cm]
　即使这样我还是……？
*__tsuki_read_354
[eval exp="global.QReader.arm()"]
[p page="即使这样我还是……？"]
[eval exp="global.QReader.after()"]

*SecneBack
[msgshow]
[eval exp='global.QChoice.open("本編/l12_04d5", 1, ["这里就先放弃", "以露娜的乐趣为优先"], "avg")']
[s]
*Qseldone_1
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "false", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "motion/僔儍僢僞ー廲", "pri" => "900", "rep0" => "bg/EC01"], "render" => false]], [%["fade" => "cut"]])']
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
[jump storage="scenario/本編/l12_04d6.ks" target="*MAIN"]

*Qsel1_0
[call storage="scenario/select.ks" target="*L12_04D5_sel1_0"]
[jump target="*Qseldone_1"]

*Qsel1_1
[call storage="scenario/select.ks" target="*L12_04D5_sel1_1"]
[jump target="*Qseldone_1"]
