; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/l12_04d1", 0)']
[scenetitle arg="\"小王子（圣·埃克絮佩里同名小说）\"|\"12月下旬\""]
[eval exp='global.SceneName = "小王子（圣·埃克絮佩里同名小说）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/l12_04d1")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/l12_04d1"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/l12_04d2.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07c.png", "motion" => "0", "show" => "true", "x" => "640", "y" => "360", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "0", "addpri" => "0", "align" => "center:center", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "voltype" => "se", "vol" => "100", "dchannel" => "0"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN11C", "motion" => "0", "show" => "true", "x" => "640", "y" => "360", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "800", "addpri" => "0", "align" => "center:center", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "voltype" => "se", "vol" => "100", "dchannel" => "0"], "render" => false]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07c.png", "motion" => "0", "show" => "true", "x" => "640", "y" => "360", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "0", "addpri" => "0", "align" => "center:center", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "voltype" => "se", "vol" => "100", "dchannel" => "0"])']
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore left=640 top=360]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png" opacity=$FF]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[endif]
[eval exp="0"]
[facehide]
[eval exp='global.QReader.unit("本編/l12_04d1", 0)']
[cm]
　嗯，我知道把主导权交给露娜的话就会发生很悲惨的事……
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="嗯，我知道把主导权交给露娜的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0756.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 1)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我果然还是想作为男生当你的男朋友哦」
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我果然还是想作"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN11C", "motion" => "0", "show" => "true", "x" => "640", "y" => "360", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "800", "addpri" => "0", "align" => "center:center", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "voltype" => "se", "vol" => "100", "dchannel" => "0"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore left=640 top=360]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png" opacity=$FF]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6082.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 2)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，如你所愿也无所谓」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，如你所愿"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0757.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 3)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「虽然好像还有点不太习惯的感觉」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「虽然好像还有点"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 4)']
[cm]
　实际上考虑到也许还有机会和露娜拥抱，于是私下里用手机上网做了各种调查，应该会比昨天（正确来说是今天）做得更好吧。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="实际上考虑到也许还有机会和露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["show" => "false"], "render" => false]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[faceimg show="true"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07c.png"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "L_", "file3" => "2_", "file4" => "0_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_00.png"]]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07c.png"])']
[eval exp='global.QActors.update(1, %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "L_", "file3" => "2_", "file4" => "0_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_00.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 5)']
[cm]
　嘿呀，把露娜从膝盖上放了下来。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="嘿呀，把露娜从膝盖上放了下来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file2" => "L_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file2" => "L_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6083.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 6)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["show" => "false", "hide" => "true", "x" => "1100", "file0" => "大蔵遊星/", "file1" => "ASA_", "file2" => "S_", "file3" => "6_", "file4" => "1_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_00.png"]]], [])']
[eval exp='global.QActors.update(7, %["show" => "false", "hide" => "true", "x" => "1100", "file0" => "大蔵遊星/", "file1" => "ASA_", "file2" => "S_", "file3" => "6_", "file4" => "1_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0758.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 7)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不，因为是平等的立场，所以不存在谁主导的问题，不过我在想能不能说一下我想做的事」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不，因为是平等"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 8)']
[cm]
　我抱住了露娜纤细的肩膀，她迅速看了一眼我的手。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="我抱住了露娜纤细的肩膀，她迅"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "10", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_10.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "10", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_10.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6084.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 9)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「原来如此，你想做的事情吗？我也有兴趣呢」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「原来如此，你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 10)']
[cm]
　从正面这样看过去，就会明白露娜的脸长得非常端庄。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="从正面这样看过去，就会明白露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 11)']
[cm]
　这是个美人，也许是因为受她皮肤和头发颜色的影响，很少有人会认真地直视她的脸。
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="这是个美人，也许是因为受她皮"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 12)']
[cm]
　但是这样正面观察的话就会明白，这漂亮姑娘跟了我真是有点浪费了。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="但是这样正面观察的话就会明白"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0759.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 13)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我想和你接吻」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我想和你接吻」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "12", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_12.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "12", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_12.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6085.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 14)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「接吻吗？不算坏，我也想和你接吻」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「接吻吗？不算"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "10", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_10.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "10", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_10.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6086.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 15)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「没想过会被你抱着肩膀、被你的手抚摸着接吻，稍微有点紧张」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「没想过会被你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0760.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 16)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜，闭上眼睛」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜，闭上眼睛"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "12", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_12.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "12", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_12.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6087.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 17)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯。嘛，也好吧」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯。嘛，也好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 18)']
[cm]
　露娜好像意识到了平等立场的约定，把我说的话斟酌了一遍之后闭上了眼睛。
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="露娜好像意识到了平等立场的约"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "11", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_11.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "11", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_11.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6088.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 19)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "21", "storage" => ""]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "21", "storage" => ""], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0761.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 20)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6089.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 21)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯么」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯么」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 22)']
[cm]
　她坦率地接受着我的吻。我想起了获得最优秀奖时候的事情，心情变得极好。
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="她坦率地接受着我的吻。我想起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0762.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 23)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 24)']
[cm]
　我亲了一下她的后颈，露娜的身体一颤。
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="我亲了一下她的后颈，露娜的身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "16", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_16.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "16", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_16.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6090.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 25)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "13", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_13.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "13", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_13.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6091.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 26)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，嗯，嗯？意外的很性急嘛。不，你可以这么做，不过还真是很积极呢」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，嗯，嗯？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_00.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0763.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 27)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我想试一下你对朝日做过的事」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我想试一下你对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6092.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 28)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那会让我困扰的」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那会让我困扰"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 29)']
[cm]
　干净利落地拒绝了。
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="干净利落地拒绝了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_04.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0764.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 30)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「为什么？」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「为什么？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file2" => "M_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_2_0_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file2" => "M_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_2_0_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6093.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 31)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「因为我和朝日是主从关系，与现在和你的关系不同」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「因为我和朝日"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "02", "storage" => ""]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "02", "storage" => ""], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0765.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 32)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「并不是要做完全一样的事情哦，我只是在说我想模仿一下露娜的积极性」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「并不是要做完全"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_2_2_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_2_2_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6094.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 33)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那是当然，怎么可能让你对我做同样的事情啊」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那是当然，怎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_2_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_2_2_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6095.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 34)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你以为我是如何玩弄朝日的？如果你说要我把裙子卷到极限位置的话，就算是将来的丈夫，我也会向八千代告状的」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你以为我是如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_09.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0766.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 35)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「求你别这样。把其他人卷入进来就太狡猾了哦。况且（把裙子卷起来什么的）这是你自己说的吧？」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「求你别这样。把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_2_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_2_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6096.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 36)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我是对朝日那么说的，所以没问题，因为无论我说什么朝日都会听的」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我是对朝日那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_04.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0767.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 37)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜就知道喜欢朝日，你也喜欢一下游星好不好」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜就知道喜欢"]
[eval exp="global.QReader.after()"]
[facehide]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN11C", "show" => "true"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "show" => "true", "storage" => ""]]], [%["fade" => "rule:500:wipe_08:$00"]])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png"]
[eval exp='global.QActors.update(1, %["file0" => "none", "show" => "true", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 38)']
[cm]
　嘿咻，再次抱起露娜，让她坐到我的大腿上。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="嘿咻，再次抱起露娜，让她坐到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6097.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 39)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你的力气还真大呢……」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你的力气还真"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0768.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 40)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为我是男孩子嘛」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「因为我是男孩子"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6098.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 41)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「被那种力量推倒的话，无力的我是抵抗不了的呢」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「被那种力量推"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0769.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 42)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我不会强迫你哦，因为我不想被露娜讨厌」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我不会强迫你哦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 43)']
[cm]
　我温柔地抱住她的肩膀。露娜就像自己说的一样，觉得没有作用，所以没有抵抗。
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="我温柔地抱住她的肩膀。露娜就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 44)']
[cm]
　继续亲吻她的耳垂，从背后咬住，让舌头在上面游走。
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="继续亲吻她的耳垂，从背后咬住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6099.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 45)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 46)']
[cm]
　不停地舔着她的耳垂，我发现露娜的身体正在微微颤抖。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="不停地舔着她的耳垂，我发现露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6100.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 47)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「咳……咳、咳……！」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「咳……咳、咳"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 48)']
[cm]
　好像很痒的样子……
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="好像很痒的样子……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 49)']
[cm]
　然而因为我现在很想抱露娜，所以要继续爱抚，把舌头伸进她的耳朵里。
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="然而因为我现在很想抱露娜，所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN11B"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11b.png"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6101.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 50)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哦呵呵呵呵呵呵呵呵呵——……」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哦呵呵呵呵呵"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 51)']
[cm]
　露娜发出了无法形容的微妙声音。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="露娜发出了无法形容的微妙声音"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6102.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 52)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那是什么……不同寻常的酥痒……好吧我知道了，到此为止」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那是什么……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0770.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 53)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「今天不能做到最后吗？」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「今天不能做到最"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6103.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 54)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你真直接呢，让我都害羞起来了」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你真直接呢，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0771.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 55)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「有点害羞吧，其实从露娜过来的时候我就在想了」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「有点害羞吧，其"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6104.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 56)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵，原来你早有打算」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呵，原来你早"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0772.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 57)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。比如展会的事情啊、这一个月是怎么过的，想说的事情太多了，实在是让人头疼」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯。比如展会的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0773.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 58)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「而且全部说完也没时间，我打算以后慢慢再说」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「而且全部说完也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0774.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 59)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是只有这份心情没有办法抑制，想在这里解决。如果露娜同意的话，我想和你肌肤相亲」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「但是只有这份心"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6105.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 60)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你这样太会耍滑头了吧。引出今天发生的事情和分开期间的事情之后，我也不可能拒绝了」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你这样太会耍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0775.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 61)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那好，如果实在忍不住的话就说哦」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那好，如果实在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 62)']
[cm]
　我用舌头吮吸她的耳垂。
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="我用舌头吮吸她的耳垂。"]
[eval exp="global.QReader.after()"]
[playbgm storage="data1/音楽/bgm42.ogg" time="2000"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6106.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 63)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「受不了……」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「受不了……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 64)']
[cm]
　不到两秒就投降了。
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="不到两秒就投降了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0776.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 65)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么这里呢？」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那么这里呢？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 66)']
[cm]
　让舌头在她的脖子上滑动，轻轻地、尽量不要过于刺激。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="让舌头在她的脖子上滑动，轻轻"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6107.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 67)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「太痒了……」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「太痒了……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 68)']
[cm]
　好像无论如何都不行。
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="好像无论如何都不行。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0777.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 69)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么从衣服上面开始」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那么从衣服上面"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6108.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 70)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 71)']
[cm]
　露娜似乎很敏感。虽然以前和朝日有过很多接触，但是没有这么大的反应，主要还是因为心情不同吧。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="露娜似乎很敏感。虽然以前和朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 72)']
[cm]
　隔着衣服慢慢地揉她的胸。
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="隔着衣服慢慢地揉她的胸。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN11D"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11d.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6109.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 73)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「……嗯」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「……嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0778.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 74)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「舒服的话，说出来我会很高兴的。因为我也没有经验，实际上并不知道怎么做比较好」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「舒服的话，说出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6110.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 75)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「实在说不出别再继续摸索了」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「实在说不出别"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0779.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 76)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 77)']
[cm]
　如她所说，暂时更温柔地抚摸露娜的胸部。
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="如她所说，暂时更温柔地抚摸露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6111.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 78)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0780.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 79)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如何？」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「如何？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6112.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 80)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0781.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 81)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「果然不能触摸露出的肌肤吗？」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「果然不能触摸露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6113.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 82)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「刚才那种情况很抱歉，不可能忍耐得住」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「刚才那种情况"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 83)']
[cm]
　露娜似乎受不了痒。
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="露娜似乎受不了痒。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0782.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 84)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么腿部呢？」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那么腿部呢？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6114.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 85)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「腿部……嘛，好吧」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「腿部……嘛，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 86)']
[cm]
　这个姿势很难摸到腿……稍微换个姿势吧。嘿咻。
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="这个姿势很难摸到腿……稍微换"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => false], %["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN15A"], "render" => false]], [%["fade" => "rule:500:wipe_08:$00"]])']
[layopt layer=13 page=fore visible=false]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun15a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 87)']
[cm]
　然后一旦试着触摸之后，就切实感受到露娜的腿真是纤细欲折。
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="然后一旦试着触摸之后，就切实"]
[eval exp="global.QReader.after()"]
[qlie tag="savefilter" arg="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6115.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 88)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不过，为何变成了如此羞耻的姿势……」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不过，为何变"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0783.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 89)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不要紧，从后面看不到哦」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不要紧，从后面"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6116.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 90)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「普普通通地从上面摆弄不行吗」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「普普通通地从"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0784.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 91)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为你马上就会逃避」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「因为你马上就会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 92)']
[cm]
　我听见露娜用鼻子哼了一声，就像在说「这不是挺了解我吗」。露娜连这种弱点也能自豪地应对，好可爱啊。
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="我听见露娜用鼻子哼了一声，就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0785.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 93)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「实在不行的话可以说出来，但是先稍微忍耐一下吧」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「实在不行的话可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6117.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 94)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「没有退路了，有点困难呢」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「没有退路了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 95)']
[cm]
　我把指尖伸进露娜的大腿内侧，希望她不会感到太痒……
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="我把指尖伸进露娜的大腿内侧，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6118.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 96)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「打住……」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「打住……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 97)']
[cm]
　露娜就像毫无忍耐力的孩子一样。
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="露娜就像毫无忍耐力的孩子一样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0786.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 98)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「希望你再稍微多努力一点啊」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「希望你再稍微多"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6119.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 99)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真的就稍微多一点哦」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「真的就稍微多"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 100)']
[cm]
　即使一瞬间的接触也会立刻宣告终止的样子……
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="即使一瞬间的接触也会立刻宣告"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 101)']
[cm]
　没办法，只好放弃直接接触，隔着袜子用手指轻轻抚摸。
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="没办法，只好放弃直接接触，隔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6120.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 102)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 103)']
[cm]
　露娜身体一颤，只是隔着布稍微摸了一下就这样了，直接触摸皮肤什么的是不行的。对不起，不该说你是毫无忍耐力的孩子。
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="露娜身体一颤，只是隔着布稍微"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6121.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 104)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，呼……哈，呜呜……」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，呼……哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6122.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 105)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……啊，哈……嗯，呜呜……哈……」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈……啊，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6123.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 106)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「……怎、怎么样？这次我是不是特别能忍耐？虽然有点痒，不过这样我也没问题」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「……怎、怎么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0787.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 107)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「太好了！不愧是露娜，意志很坚强哦」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「太好了！不愧是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6124.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 108)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「一般吧」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「一般吧」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 109)']
[cm]
　露娜的直觉很敏锐，想奉承她也不容易。我继续隔着吊带袜用手指摩挲着。
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="露娜的直觉很敏锐，想奉承她也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6125.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 110)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……哈，啊……呜呜……嗯！呜呜……太痒了……！」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈……哈，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6126.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 111)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，啊……呀，啊……呜啊……啊，啊……嗯！哈……啊」
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，啊……呀"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6127.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 112)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜啊……嗯！呼，哈……啊……没、没想到我也有被你如此对待的一天……」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呜啊……嗯！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0788.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 113)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果不算我是朝日的时间，那么今天只是我们第二次见面而已」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「如果不算我是朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6128.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 114)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真是个啰嗦的丈夫。爱的深度和天数什么的有关系吗？你要更加郑重地对待我啊」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「真是个啰嗦的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0789.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 115)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我觉得这已经非常温柔了」
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我觉得这已经非"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6129.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 116)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「腿已经够了……太痒了，我累了」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「腿已经够了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 117)']
[cm]
　虽说如此，但是露出的部分全都不行，又找不到其他有感觉的地方。
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="虽说如此，但是露出的部分全都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 118)']
[cm]
　经过考虑之后，我得出了「那么还是从这里开始抚摸吧」的结论。
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="经过考虑之后，我得出了「那么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN15B"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun15b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6130.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 119)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呃……」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呃……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 120)']
[cm]
　隔着内衣试着摸了一下露娜的重要部位。意外地，指尖沾上了粘液。
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="隔着内衣试着摸了一下露娜的重"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 121)']
[cm]
　露娜刚才感觉很舒服吗？
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="露娜刚才感觉很舒服吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6131.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 122)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘿呜……！那、那里是最不能摸的吧……！」
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘿呜……！那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0790.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 123)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是这里是最后接触的地方，或许应该从现在开始习惯」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「但是这里是最后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6132.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 124)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「咳，确实无论从哪里开始接触都没区别……知道了，我会忍耐的」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「咳，确实无论"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 125)']
[cm]
　一边增加指头的力度，一边慢慢在其周围捉捏。
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="一边增加指头的力度，一边慢慢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6133.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 126)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜，嘿，嘿呜……呐，库……这种程度……嗯！」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呜，嘿，嘿呜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6134.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 127)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……果、果然可能受不了……嘿呜呜呜！」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈……果、果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 128)']
[cm]
　露娜的意志真是薄弱……明明平时意志那么坚强。
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="露娜的意志真是薄弱……明明平"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 129)']
[cm]
　但是因为身体的情况，无法忍耐的事情还是忍受不了吗……哎呀？
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="但是因为身体的情况，无法忍耐"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 130)']
[cm]
　忽然手指感到一种违和感。刚才一直只想着自己增加力度……稍微停止增加力度试试看。
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="忽然手指感到一种违和感。刚才"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6135.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 131)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……哈，呜呜……这种、事情……嗯！」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈……哈，呜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6136.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 132)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……！嗯，哈……哈，呜呜……嗯！」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……！嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 133)']
[cm]
　露娜主动把身体压过来。
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="露娜主动把身体压过来。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 134)']
[cm]
　虽然她一直在说不行，不过似乎也在努力获得快感。
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="虽然她一直在说不行，不过似乎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 135)']
[cm]
　既然如此，那就稍微继续下去吧……
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="既然如此，那就稍微继续下去吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6137.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 136)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，哈，啊……库，这种声音……哈，啊」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，哈，啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6138.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 137)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊……啊，啊……嗯，库呜……哈，哈」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，啊……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 138)']
[cm]
　我配合着露娜的动作，也不深追，当她压过来的时候就轻轻用力，一直保持这样，她慢慢地变得不再抗拒。
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="我配合着露娜的动作，也不深追"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 139)']
[cm]
　这个过程变得越来越自然。我对露娜的爱抚越来越顺手了。
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="这个过程变得越来越自然。我对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6139.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 140)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，啊，啊……呼，哈……嗯……哈，啊，库……」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，啊，啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6140.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 141)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜库……！嗯！啊，呜……库，被丈夫随心所欲地对待真是不甘心……库！」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呜库……！嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 142)']
[cm]
　她很不甘心。
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="她很不甘心。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 143)']
[cm]
　另外「丈夫」什么的……我有点高兴，于是试着前进一步，让自己的手指侵入露娜的体内。
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="另外「丈夫」什么的……我有点"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6141.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 144)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呼啊——……！」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呼啊——……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 145)']
[cm]
　嘣噔！她做出了几乎跳起来的反应。那个露娜竟然……如此吗。
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="嘣噔！她做出了几乎跳起来的反"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0791.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 146)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是不是和昨天的出血有关系……该不会弄疼你了吧！？」
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「是不是和昨天的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 147)']
[cm]
　如此一来，今天的行为只能中断了。看到她过大的反应，我心里有点不安。
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="如此一来，今天的行为只能中断"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 148)']
[cm]
　但是露娜用不满的声音说……
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="但是露娜用不满的声音说……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6142.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 149)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「库……！既、既然你有这种顾虑，那么非得要我把话说白吗……！」
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「库……！既、"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6143.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 150)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你做的事情让我得到了快感，因为控制不住而发出了声音！有什么问题吗！？」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你做的事情让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 151)']
[cm]
　被她训斥了。
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="被她训斥了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6144.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 152)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你在行为过程中说得太多了，我希望你稍微少说点话」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你在行为过程"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 153)']
[cm]
　被她怒骂了，看来只能说对不起了。
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="被她怒骂了，看来只能说对不起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 154)']
[cm]
　我连「那么继续吧」都不敢说了，默默地继续活动手指。
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="我连「那么继续吧」都不敢说了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6145.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 155)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊——呜——……！突、突然重新开始，这种情况给我说一声啊！？」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊——呜——"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 156)']
[cm]
　真是反复无常。既然如此，干脆彻底激怒她，问清楚露娜想要的东西。
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="真是反复无常。既然如此，干脆"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0792.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 157)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「舒服吗？」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「舒服吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6146.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 158)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「说出那么羞耻的话的人……啊——，啊！呀，嘿呜！呀——！别问我的感想」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「说出那么羞耻"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0793.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 159)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「接下来把食指变成钩形，在内壁随意搔抓哦。之后把中指也放进去哦？」
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「接下来把食指变"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6147.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 160)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「别、别解说了，这是什么羞耻play……啊，啊——……啊，啊哈……呀，呜啊！闭上嘴干活……！」
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「别、别解说了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0794.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 161)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6148.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 162)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊——，啊，嘿啊……啊，哈呜！指头、不行，笨蛋，啊，啊……至少回答一下……！」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊——，啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 163)']
[cm]
　露娜……莫非是……
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="露娜……莫非是……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6149.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 164)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，够了，不要用指头……不过，舌头就更讨厌了……」
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，够了，不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0795.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 165)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那就没办法了哦……？」
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那就没办法了哦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6150.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 166)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「做到最后……不好吗……？现在……」
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「做到最后……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 167)']
[cm]
　做到最后……
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="做到最后……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 168)']
[cm]
　当然，从一开始我就打算做到最后的，但是被露娜这么一说，我忍不住咽了一口唾液。
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="当然，从一开始我就打算做到最"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 169)']
[cm]
　露娜现在不要紧吗，另外昨天是女装形态,而今天第一次以男性身份来做……也有这种紧张。
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="露娜现在不要紧吗，另外昨天是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6151.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 170)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「总之我已经讨厌指头了……」
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「总之我已经讨"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 171)']
[cm]
　露娜就快筋疲力尽了，我也正在和不想出来的状态苦战着，把自己身体的一部分取出来，放到露娜的入口处。
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="露娜就快筋疲力尽了，我也正在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN15C"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun15c.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6152.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 172)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……啊————！」
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊……啊——"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 173)']
[cm]
　好像昨天的苦战是假的一样，一下子就被她吞没了。
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="好像昨天的苦战是假的一样，一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0796.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 174)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「太难受的话说出来哦……？」
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「太难受的话说出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6153.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 175)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯！啊，库……呼，哈，嗯……嗯！」
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯！啊，库…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6154.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 176)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，啊，某种意义上很吃力……不这样做的话，你就无法满足吧？」
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，啊，某种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0797.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 177)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，那么，直到最后……」
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，那么，直到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 178)']
[cm]
　露娜在我上面很难运动。我两手抓住腰，从下面把她顶起来。
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="露娜在我上面很难运动。我两手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6155.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 179)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，呀，啊，呀……！呀，哈，那，啊，呜……」
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，呀，啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6156.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 180)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「为什么我会发出这种声音……呜呜，本来打算用冷静的目光俯视着拼命振动腰部的你……！」
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「为什么我会发"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 181)']
[cm]
　原来她是这么想的，怪不得一直在故作从容。
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="原来她是这么想的，怪不得一直"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0798.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 182)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「昨天没有做到这里……」
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「昨天没有做到这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 183)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「…………」
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6157.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 184)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「昨天混着一半的疼痛……所以和今天感觉完全不同」
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「昨天混着一半"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 185)']
[cm]
　啊，那么……既然承认理解了昨天的情况……
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="啊，那么……既然承认理解了昨"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0799.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 186)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那是因为，露娜的体质很敏感――」
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那是因为，露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6158.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 187)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯！嗯、嗯！嗯——！」
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯！嗯、嗯！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 188)']
[cm]
　她奋力闭上嘴，不想发出声音。
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="她奋力闭上嘴，不想发出声音。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0800.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 189)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「可能的话，坦率地享受快感吧，这样我也会高兴的，而且我也很舒服」
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「可能的话，坦率"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6159.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 190)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「骗人的……不是还很从容吗……啊啊，呜，哈……！」
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「骗人的……不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0801.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 191)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「或许要再过一会儿才会舒服吧，昨天也是那样」
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「或许要再过一会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 192)']
[cm]
　我为了寻找快感，试着加快腰部运动，结果导致露娜向前倾倒下来。
*__tsuki_read_192
[eval exp="global.QReader.arm()"]
[p page="我为了寻找快感，试着加快腰部"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN15D"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun15d.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6160.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 193)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊！呀，怎么，这样……哈，没有听见……」
*__tsuki_read_193
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊！呀，怎么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6161.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 194)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，啊，啊……！嗯，哈，啊……嗯……嗯，啊！」
*__tsuki_read_194
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，啊，啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 195)']
[cm]
　我敬爱的、心仪的人正在张开双腿乱动着。
*__tsuki_read_195
[eval exp="global.QReader.arm()"]
[p page="我敬爱的、心仪的人正在张开双"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 196)']
[cm]
　我的心境很复杂。一方面不想玷污她，另一方面又因为她的这种表现而感到开心。
*__tsuki_read_196
[eval exp="global.QReader.arm()"]
[p page="我的心境很复杂。一方面不想玷"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 197)']
[cm]
　我的脑海中浮现出露娜站在舞台上的样子……那个比世上一切东西更美丽的人现在正在这样爱着我……这种背德感似的感情开始推高我的快感。
*__tsuki_read_197
[eval exp="global.QReader.arm()"]
[p page="我的脑海中浮现出露娜站在舞台"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 198)']
[cm]
　这个时间非常可爱……
*__tsuki_read_198
[eval exp="global.QReader.arm()"]
[p page="这个时间非常可爱……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6162.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 199)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呼，啊，哈……！啊，呀，嗯……啊，啊——！」
*__tsuki_read_199
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呼，啊，哈…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6163.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 200)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「么，啊，库……啊，啊……呜，嗯！嗯，哈……」
*__tsuki_read_200
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「么，啊，库…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6164.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 201)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜呜呜，我的、丈夫……有点坏心眼啊……呜呜，我想见朝日……！」
*__tsuki_read_201
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呜呜呜，我的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0802.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 202)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，知道了……呼，下一次，按照露娜希望的来……变成朝日见你哦」
*__tsuki_read_202
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，知道了……"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se153.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6165.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 203)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真的吗！？」
*__tsuki_read_203
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「真的吗！？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0803.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 204)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「很开心的样子呢……稍微多喜欢游星一点怎么样」
*__tsuki_read_204
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「很开心的样子呢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6166.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 205)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「都说了我爱你……但是恋人是……嗯！哈，啊，啊……因为我和朝日共享了很多重要的时间……」
*__tsuki_read_205
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「都说了我爱你"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d1", 206)']
[cm]
　这个也有点心情复杂，不过还是很高兴。如果露娜那么想的话，我希望得到二人份的爱。
*__tsuki_read_206
[eval exp="global.QReader.arm()"]
[p page="这个也有点心情复杂，不过还是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6167.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 207)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊，啊……已经……难受……哈，啊」
*__tsuki_read_207
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，啊，啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 208)']
[cm]
　承受不了快感而开始前倾的露娜，终于从我身上下来，抓住椅子。
*__tsuki_read_208
[eval exp="global.QReader.arm()"]
[p page="承受不了快感而开始前倾的露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN16A"], "render" => false]], [%["fade" => "rule:500:wipe_01:$00"]])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun16a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6168.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 209)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，啊，呜……什么啊，这个姿势……这样，讨厌……」
*__tsuki_read_209
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，啊，呜…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 210)']
[cm]
　露娜瞬间理解了自己的样子，无法忍受这个姿势的羞耻而不停地摇头。
*__tsuki_read_210
[eval exp="global.QReader.arm()"]
[p page="露娜瞬间理解了自己的样子，无"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0804.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 211)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱起，露娜……我感觉这样比较好……」
*__tsuki_read_211
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「抱起，露娜……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6169.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 212)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「诶……？」
*__tsuki_read_212
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「诶……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0805.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 213)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「很舒服……这样下去，昨天的……最后的那个……」
*__tsuki_read_213
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「很舒服……这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6170.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 214)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你在舒服的时候……就会出来吗？」
*__tsuki_read_214
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你在舒服的时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 215)']
[cm]
　虽然知道看不见，我还是点了点头，不过这似乎确实传达了过去，露娜手上用力，已经不再讨厌这个姿势。
*__tsuki_read_215
[eval exp="global.QReader.arm()"]
[p page="虽然知道看不见，我还是点了点"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0806.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 216)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜……？」
*__tsuki_read_216
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6171.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 217)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，我尽想着朝日，让你感到不安了吧……？」
*__tsuki_read_217
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，我尽想着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6172.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 218)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「其实不是那样……嗯，哈，嗯库……！我确实爱着你……作为证明……啊，哈，啊……」
*__tsuki_read_218
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「其实不是那样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6173.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 219)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「就连这个难以忍受的样子也接受……同意你的要求……所以希望你也原谅我……啊」
*__tsuki_read_219
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「就连这个难以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6174.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 220)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「将来在我身边的人是你……无论去那里，我想和你一起……但是朝日呢……在我疲倦的时候、需要设计灵感的时候……」
*__tsuki_read_220
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「将来在我身边"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6175.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 221)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「无论如何都是必要的……所以我无法停止爱你们二人……哈，啊，啊……希望你原谅花心的我……」
*__tsuki_read_221
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「无论如何都是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6176.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 222)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「今天把我的身体奉献给你……原谅我，爱我……」
*__tsuki_read_222
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「今天把我的身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0807.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 223)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「别说那种话……」
*__tsuki_read_223
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「别说那种话……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 224)']
[cm]
　明明是同一个人……但是，对露娜来说是两个……虽然不能断言，我们是共享思考和记忆的特别存在……
*__tsuki_read_224
[eval exp="global.QReader.arm()"]
[p page="明明是同一个人……但是，对露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 225)']
[cm]
　感受到露娜深沉的、巨大的爱情，我已经停不下来。
*__tsuki_read_225
[eval exp="global.QReader.arm()"]
[p page="感受到露娜深沉的、巨大的爱情"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 226)']
[cm]
　我抱住她的腰，拼命地振动身体。非常舒服。很想就这样到达顶峰。
*__tsuki_read_226
[eval exp="global.QReader.arm()"]
[p page="我抱住她的腰，拼命地振动身体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN16B"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun16b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6177.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 227)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊——，啊，啊……啊，啊……啊……！」
*__tsuki_read_227
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊——，啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6178.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 228)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊嗯！呜呜，这样、错乱的声音……啊！啊，啊……我以为、自己不会发出……！」
*__tsuki_read_228
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊嗯！呜呜，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6179.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 229)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是现在……控制不了……啊，啊……已经……啊，就这样……直到最后」
*__tsuki_read_229
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「但是现在……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0808.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 230)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜……我也，爱你……非常、深地爱……」
*__tsuki_read_230
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜……我也，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6180.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 231)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，嗯，库……！啊，哈，啊啊……啊，呀，库呜……嗯！」
*__tsuki_read_231
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，嗯，库…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6181.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 232)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜啊，啊，哈，啊啊……呀，库……啊嗯！啊，哈，啊——，啊！」
*__tsuki_read_232
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呜啊，啊，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6182.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 233)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「已经……怎么、样了……这种……啊！啊，已经，我……喜欢，你……！」
*__tsuki_read_233
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「已经……怎么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 234)']
[cm]
　这句话提醒了我，迸发的思念集中到自己的前端。
*__tsuki_read_234
[eval exp="global.QReader.arm()"]
[p page="这句话提醒了我，迸发的思念集"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0809.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 235)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱歉……这个，已经……这样下去，要出来了……！」
*__tsuki_read_235
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「抱歉……这个，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6183.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 236)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「没关系……怎么样都好……随你、喜欢……！」
*__tsuki_read_236
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「没关系……怎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 237)']
[cm]
　露娜纤细而美丽、娇小的身躯非常柔弱。我用自己的身体一次又一次地撞击那个尤物。马上就到极限了。
*__tsuki_read_237
[eval exp="global.QReader.arm()"]
[p page="露娜纤细而美丽、娇小的身躯非"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6184.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 238)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊！啊，呀！库呜……啊——！啊！啊，啊——嗯！」
*__tsuki_read_238
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，啊！啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6185.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 239)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呀，哈，乱了……啊！啊，哈，啊……啊！啊，啊啊！」
*__tsuki_read_239
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呀，哈，乱了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6186.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 240)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊——，啊，啊，啊——，啊，啊——！啊，啊，啊，啊——……！」
*__tsuki_read_240
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊——，啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0810.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 241)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「出来了……！」
*__tsuki_read_241
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「出来了……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 242)']
[cm]
　我抓紧露娜的下半身，在喷出的瞬间，一口气把自己从那个身体里拔出来。
*__tsuki_read_242
[eval exp="global.QReader.arm()"]
[p page="我抓紧露娜的下半身，在喷出的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QFx.prepareUnit("avg", [], [%["fade" => "cut"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [], [%["fade" => "cut"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6187.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 243)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊——！啊！啊——，啊，啊——！」
*__tsuki_read_243
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，啊——！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN16C"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun16c.png"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6188.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 244)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊——！啊，啊————！」
*__tsuki_read_244
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊——！啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 245)']
[cm]
　从身体里面迸出的储藏的爱情全部飞散到露娜身上。
*__tsuki_read_245
[eval exp="global.QReader.arm()"]
[p page="从身体里面迸出的储藏的爱情全"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0811.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 246)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈……哈，哈啊……」
*__tsuki_read_246
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈……哈，哈啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6189.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 247)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……啊，哈啊……啊，啊……」
*__tsuki_read_247
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊……啊，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 248)']
[cm]
　露娜疲惫地倒向椅子，我为了支撑住她的腰而保持着姿势。
*__tsuki_read_248
[eval exp="global.QReader.arm()"]
[p page="露娜疲惫地倒向椅子，我为了支"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 249)']
[cm]
　就像把自己的体力全部榨出来了一样的疲劳感……
*__tsuki_read_249
[eval exp="global.QReader.arm()"]
[p page="就像把自己的体力全部榨出来了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN16D"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun16d.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6190.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 250)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……啊——……很舒服……」
*__tsuki_read_250
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊……啊——"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 251)']
[cm]
　露娜难得亲口承认自己的快乐。
*__tsuki_read_251
[eval exp="global.QReader.arm()"]
[p page="露娜难得亲口承认自己的快乐。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0812.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 252)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「很舒服吗……？我也很舒服……都快动不了」
*__tsuki_read_252
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「很舒服吗……？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6191.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 253)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，很舒服……我自己也很吃惊……已经使出了全力」
*__tsuki_read_253
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，很舒服…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0813.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 254)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「太好了……因为你是那么爱我……」
*__tsuki_read_254
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「太好了……因为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 255)']
[cm]
　我很开心，感觉自己和露娜的爱情深深的重合了。
*__tsuki_read_255
[eval exp="global.QReader.arm()"]
[p page="我很开心，感觉自己和露娜的爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 256)']
[cm]
　这么幸福的疲劳感……我还不太懂呢……
*__tsuki_read_256
[eval exp="global.QReader.arm()"]
[p page="这么幸福的疲劳感……我还不太"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6192.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 257)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，总算明白了……爱情要说得夸张一点才更容易渐入佳境呢……」
*__tsuki_read_257
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，总算明白"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0814.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 258)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是啊，爱情还是要说出来才……夸张……」
*__tsuki_read_258
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「是啊，爱情还是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 259)']
[cm]
　夸张？
*__tsuki_read_259
[eval exp="global.QReader.arm()"]
[p page="夸张？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 260)']
[cm]
　当我因此发愣的时候，或许是注意到了，露娜忽地转向这边。
*__tsuki_read_260
[eval exp="global.QReader.arm()"]
[p page="当我因此发愣的时候，或许是注"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6193.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 261)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不，同时爱着两个人啊，花心很对不起啊，希望你原谅啊……你以为我说的是认真的吗？」
*__tsuki_read_261
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不，同时爱着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6194.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 262)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我爱你是确实的，但是我也不打算说得很夸张，就是普通的喜欢，仅此而已」
*__tsuki_read_262
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我爱你是确实"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0815.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 263)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
*__tsuki_read_263
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「…………」"]
[eval exp="global.QReader.after()"]
[faceimg show="true"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07c.png"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["show" => "false"], "render" => false]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07c.png"])']
[layopt layer=12 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d1", 264)']
[cm]
　好过分……
*__tsuki_read_264
[eval exp="global.QReader.arm()"]
[p page="好过分……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:縦衝撃")']
[playse storage="data5/効果音/se018.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d1", 265)']
[cm]
　我无法支撑自己的身体而倒在地板上。和铺着柔软绒毯的大小姐们的房间不同，我房间的地板很坚硬。
*__tsuki_read_265
[eval exp="global.QReader.arm()"]
[p page="我无法支撑自己的身体而倒在地"]
[eval exp="global.QReader.after()"]
[faceimg file="ルナ/LUN_F_2_0_07"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6195.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 266)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「没事吧……？喂」
*__tsuki_read_266
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「没事吧……？"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_14"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0816.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 267)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我明明那么感动……对于深沉的、巨大的爱情」
*__tsuki_read_267
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我明明那么感动"]
[eval exp="global.QReader.after()"]
[faceimg file="ルナ/LUN_F_2_0_04"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6196.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 268)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不好意思。嘛……只是夸大其辞而已。我所说的话里面还是有大约十分之一是真心的」
*__tsuki_read_268
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不好意思。嘛"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 269)']
[cm]
　十分之一吗……嗯，虽然只有那么点，她还是为我考虑了很多，所以这样就好。
*__tsuki_read_269
[eval exp="global.QReader.arm()"]
[p page="十分之一吗……嗯，虽然只有那"]
[eval exp="global.QReader.after()"]
[faceimg file="ルナ/LUN_F_2_0_00"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6197.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d1", 270)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「另外我也没有忘记下次和朝日的约定，我很期待」
*__tsuki_read_270
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「另外我也没有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d1", 271)']
[cm]
　算了，无论我还是朝日，让她爱吧，用同样深的爱情。
*__tsuki_read_271
[eval exp="global.QReader.arm()"]
[p page="算了，无论我还是朝日，让她爱"]
[eval exp="global.QReader.after()"]
[qlie tag="savefilter" arg="0"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "false", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "motion/僔儍僢僞ー廲", "pri" => "900", "rep0" => "bg/EC02"], "render" => false]], [%["fade" => "cut"]])']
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
[jump storage="scenario/本編/l12_04d2.ks" target="*MAIN"]
