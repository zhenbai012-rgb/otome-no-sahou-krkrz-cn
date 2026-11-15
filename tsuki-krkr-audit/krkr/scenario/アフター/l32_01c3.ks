; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("アフター/l32_01c3", 0)']
[scenetitle arg="\"站起来是王子大人，坐下是女仆\"|\"2月中旬\""]
[eval exp='global.SceneName = "站起来是王子大人，坐下是女仆"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("アフター/l32_01c3")']
[if exp="Q.ResultInt==1"]
[qscene file="アフター/l32_01c3"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/l33_01a.ks" target="*MAIN"]
[endif]
[endif]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[stopse buf="3"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "0"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "0", "addpri" => "10"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true"]], %["kind" => "actor", "id" => 2, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "10"]], %["kind" => "actor", "id" => 3, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "20"]], %["kind" => "actor", "id" => 4, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "30"]], %["kind" => "actor", "id" => 5, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "40"]], %["kind" => "actor", "id" => 6, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "50"]], %["kind" => "actor", "id" => 7, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "60"]], %["kind" => "actor", "id" => 8, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "70"]], %["kind" => "actor", "id" => 9, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "80"]], %["kind" => "actor", "id" => 10, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "90"]]], [%["autowait" => "true"]])']
[eval exp='global.QImages.update(1, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "0"])']
[layopt layer=11 page=fore visible=false]
[eval exp='global.QActors.update(1, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true"], "avg2")']
[eval exp='global.QActors.update(2, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "10"], "avg2")']
[eval exp='global.QActors.update(3, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "20"], "avg2")']
[eval exp='global.QActors.update(4, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "30"], "avg2")']
[eval exp='global.QActors.update(5, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "40"], "avg2")']
[eval exp='global.QActors.update(6, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "50"], "avg2")']
[eval exp='global.QActors.update(7, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "60"], "avg2")']
[eval exp='global.QActors.update(8, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "70"], "avg2")']
[eval exp='global.QActors.update(9, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "80"], "avg2")']
[eval exp='global.QActors.update(10, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "90"], "avg2")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm41.ogg"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg08c.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg08c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 0)']
[cm]
　姑且像自己之前所想的那样试着躺在露娜的床上。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="姑且像自己之前所想的那样试着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 1)']
[cm]
　然后像眼前的人一样把身体横过来躺着，露娜的脸近在咫尺。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="然后像眼前的人一样把身体横过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "S_", "file3" => "2_", "file4" => "2_", "file5" => "11", "show" => "false", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_2_11.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "S_", "file3" => "2_", "file4" => "2_", "file5" => "11", "show" => "false", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_2_11.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31779.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 2)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵，我还想象了你从上面压在我身上的样子，但是这样平等的感觉也挺好的」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呵，我还想象"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file0" => "朝日/", "file1" => "ASA_", "file2" => "S_", "file3" => "6_", "file4" => "1_", "file5" => "18", "show" => "false", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_18.png"]]], [])']
[eval exp='global.QActors.update(6, %["file0" => "朝日/", "file1" => "ASA_", "file2" => "S_", "file3" => "6_", "file4" => "1_", "file5" => "18", "show" => "false", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_18.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31923.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 3)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我没有那么想过哦。我只想和你一起躺下而已」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我没有那么想过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "12", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_2_12.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "12", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_2_12.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31780.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 4)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嚯嚯」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嚯嚯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "24", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_24.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "24", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_24.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31924.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 5)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这样悠闲地聊着，互相注视着，不知不觉地睡着了或许也不错呢」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这样悠闲地聊着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "10", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_2_2_10.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "10", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_2_2_10.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31781.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 6)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那种情景也令人向往呢。然而即使我可以那样，你还是会忍不住进行身体的交往吧？真是个让人无可奈何的丈夫呢」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那种情景也令"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 7)']
[cm]
　露娜今天好积极啊，我应该感到高兴吧。
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="露娜今天好积极啊，我应该感到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "25", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_25.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "25", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_25.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31925.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 8)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜的脸看着好漂亮……甚至还有一些神秘的感觉呢」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜的脸看着好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "18", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_2_0_18.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "18", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_2_0_18.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31782.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 9)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，怎么突然说这些」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，怎么突然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "21", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_21.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "21", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_21.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31926.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 10)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不是突然哦。我是在营造气氛」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不是突然哦。我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "11", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_11.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "11", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_11.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31783.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 11)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是吗，抱歉打扰你了，说起来你是个英国绅士呢，口里说出来的话都是手段吗」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「是吗，抱歉打"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "25", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_25.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "25", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_25.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31927.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 12)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「即使这样，我不认为自己是八千代小姐所说的月之王子大人。但是露娜有可能是月之大小姐呢」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「即使这样，我不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "18", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_2_0_18.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "18", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_2_0_18.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31784.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 13)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这不是没什么区别吗」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这不是没什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "24", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_24.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "24", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_24.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31928.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 14)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为露娜很适合月亮（的比喻），名字也和月亮有关，另外在时装展开始前的电梯里，担任工作人员的女生们都说你『宛如月之妖精』」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「因为露娜很适合"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "10", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_10.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "10", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_10.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31785.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 15)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嚯，这还是第一次听说，原来如此，心情不错呢」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嚯，这还是第"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "25", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_25.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "25", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_25.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31929.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 16)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也心情大好哦，因为我正在和她们所说的那个人交往中」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我也心情大好哦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "18", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_2_0_18.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "18", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_2_0_18.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31786.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 17)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「别说了，情绪会变得无法控制的」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「别说了，情绪"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "22", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_22.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "22", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_6_1_22.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31930.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 18)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这个状态下有必要控制情绪吗？」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这个状态下有必"]
[eval exp="global.QReader.after()"]
[facehide]
[qlie tag="savefilter" arg="1"]
[playbgm storage="data1/音楽/bgm42.ogg" vol="100"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun32b.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun32b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 19)']
[cm]
　这句话使自己失去了控制，我们的嘴唇重合了，露娜也自然地接受了。
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="这句话使自己失去了控制，我们"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 20)']
[cm]
　终于做了自己想做的事，真是非常开心，那也是因为我正在和这么优秀的人接吻。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="终于做了自己想做的事，真是非"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31787.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 21)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31931.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 22)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 23)']
[cm]
　仔细想想，这是多么难得的事情啊。那一天，在樱公馆相会的时候，我根本想不到能够和这个人用这种方式结合。
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="仔细想想，这是多么难得的事情"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 24)']
[cm]
　凛凛可畏、威风凛凛的我的主人，以男性的身份成为她的恋人什么的，至今依然有些不敢相信。
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="凛凛可畏、威风凛凛的我的主人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 25)']
[cm]
　如果真的有命运这种东西，我想感谢它。有了这么优秀的恋人，以后再也无法爱上其他人了吧。
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="如果真的有命运这种东西，我想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun32a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun32a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31788.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 26)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵……」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呵……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 27)']
[cm]
　唇与唇暂时分离，伴随着齿间漏出的寂寞声音，眼前的人儿用略带戏谑的微笑注视我。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="唇与唇暂时分离，伴随着齿间漏"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31789.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 28)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「仅此而已吗？」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「仅此而已吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31932.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 29)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不，我想做点下流的事」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不，我想做点下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31790.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 30)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「有何不可？现在我可以接受，来吧」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「有何不可？现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun32b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun32b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 31)']
[cm]
　这也是之前想做的事情，再次覆盖她的嘴唇，将舌头伸入上下齿的缝隙之间。
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="这也是之前想做的事情，再次覆"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun32c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun32c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31791.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 32)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31933.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 33)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啾……啾，嗯啾，啾……啾……」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啾……啾，嗯啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31792.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 34)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯姆……嘞咯，哈……嘞咯，嘞咯，嗯……嗯姆……」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯姆……嘞咯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31793.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 35)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾……呵，哈……哈，啾……嗯，嘞咯……哈，嘞咯……」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯啾……呵，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 36)']
[cm]
　是因为嘴里有点痒吗，每次用舌头捣弄的时候，露娜的身体就会微微颤抖。说起来，她有着很敏感的体质。
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="是因为嘴里有点痒吗，每次用舌"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31794.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 37)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……嗯，啾……呜，嗯……！嗯，啾……哈，哈……嗯啾」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈……嗯，啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31795.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 38)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾……嘞咯，嗯呜……啾，哼……嗯！嘞咯……哈，哈，嗯……啾」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啾……嘞咯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31796.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 39)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾，啾……嘞咯，嘞咯……嘞咯，啾，哈，哈，嗯啾……啾」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啾，啾……嘞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 40)']
[cm]
　好开心，如此这般舌头互相纠缠，感觉就像在和露娜玩游戏一样。
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="好开心，如此这般舌头互相纠缠"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 41)']
[cm]
　那也是尚处于儿童时期的男女之间勉强可以进行的游戏。就像和喜欢的男子玩耍时嘴唇相接，进而尝试着轻轻地伸出舌头，对方也顺势配合的样子。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="那也是尚处于儿童时期的男女之"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 42)']
[cm]
　其结果是，在不知道行为内容的情况下开始对这种互相追求的游戏产生兴趣，尽管有违道德，但是仍然能够坚称那是游戏。
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="其结果是，在不知道行为内容的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 43)']
[cm]
　但是从这里向前……毫无疑问就是那个「行为」。
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="但是从这里向前……毫无疑问就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31934.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 44)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜……我帮你脱衣服吧」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜……我帮你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31797.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 45)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……我丈夫很积极嘛，心情非常好」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……我丈夫"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31935.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 46)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也心情不错。没被拒绝真是太好了」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我也心情不错。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31798.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 47)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「因为多数时候是我主动要求的，偶尔也想看看你把持不住的粗暴姿态」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「因为多数时候"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 48)']
[cm]
　对不起，我一点也不粗暴。
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="对不起，我一点也不粗暴。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 49)']
[cm]
　比起那个，现在我还在考虑怎么做才能让露娜高兴，我能满足她的期待吗。
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="比起那个，现在我还在考虑怎么"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se132.ogg" buf="1"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 50)']
[cm]
　哈！从现在开始，必须制造出我能做到最后的假象。要是再发生以前那种事情的话，就会让露娜怀疑自己的身体是不是没有魅力，最后使她蒙羞。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="哈！从现在开始，必须制造出我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun32d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun32d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31799.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 51)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……呵呵，像这样给你看我的身体是第几次了呢？虽然不想忘记那种羞耻」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈……呵呵，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31936.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 52)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我觉得很漂亮……真的，我最喜欢露娜的身体了。非常漂亮，甚至让人觉得很神圣」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我觉得很漂亮…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 53)']
[cm]
　我以事实作为借口，趁现在张开防线。
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="我以事实作为借口，趁现在张开"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31800.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 54)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这是我的荣幸呢……就连平时不怎么显露性趣的你，也对我的身体如此兴奋」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这是我的荣幸"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 55)']
[cm]
　明明我正在说神圣的话题。
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="明明我正在说神圣的话题。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31801.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 56)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这么说了之后总感觉，自从和你结合以来，就连我的身体也变得更有女性魅力了不是吗？昨天在更衣室也这么想了」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这么说了之后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31802.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 57)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「怎么样，能够满足身为男子的你的期待吗」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「怎么样，能够"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31937.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 58)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是的。我觉得非常有魅力，美丽的露娜大人」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是的。我觉得非"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se132.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun32e.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun32e.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 59)']
[cm]
　哈！完了，迷迷糊糊地用女性口吻回答了！
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="哈！完了，迷迷糊糊地用女性口"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31803.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 60)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你啊，这个笑话可不好笑呢。我觉得英国绅士应该懂得选择时间和场合吧？」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你啊，这个笑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31938.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 61)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜的身体很有魅力哦，这是千真万确的」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜的身体很有"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31804.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 62)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「莫非，你该不会仅仅通过胸部隆起的大小来判断一个人吧。我可不打算依从那么低俗的丈夫哦？」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「莫非，你该不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31939.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 63)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是胸部还是小一点比较好哦。模特里面没有胸大的人吧，因为衣服的线条看起来非常漂亮哦」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「但是胸部还是小"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31805.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 64)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不要一本正经地胡说八道。如果你是那种水平的话，我应该让你加深对女性身体的兴趣，一直烦恼着『再稍微大一点比较好吧』，我真是个笨蛋」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不要一本正经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31940.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 65)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「比起那个，露娜为什么会在意这种事呢？大了之后有什么好处吗？」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「比起那个，露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31806.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 66)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你啊，向全世界接受丰胸手术的人道歉吧。我虽然因为身体原因不能接受手术，但是那种心情我十二分地理解」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你啊，向全世"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31941.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 67)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「完全不明白。因为露娜的身材已经很完美了。不过，我可以理解世界上存在『大的比较好』这种潮流」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「完全不明白。因"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31807.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 68)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「过了成长期以后，圆希尔开始变得很喜欢谈论身高、胸围、腰围的数值呢。明明其他方面没有一个比她差，那个女人仅仅因为这一点而欢呼雀跃，真让人火冒三丈（注：露娜所说的“圆希尔”等于“圆形的尤希尔”）」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「过了成长期以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 69)']
[cm]
　不愧是露娜，很有孩子气呢。
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="不愧是露娜，很有孩子气呢。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31808.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 70)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「有一次我不经意间说出了自己的数字，电话那边的人兴奋到以头撞墙的程度呢。我怒不可遏，就把她记的『说』这个动词矫正成了『嗍』」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「有一次我不经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31809.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 71)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「从那以后，我就再也不碰这个话题了。你明白我的心情吗」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「从那以后，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31942.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 72)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哼嗯。在现有感情之外，我对身体上的特征并不抱有特别的感情哦」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哼嗯。在现有感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31810.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 73)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是吗。嘛，那样也好。那么当然了，你现在应该能够没有任何不自由地与我结合吧？」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「是吗。嘛，那"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se134.ogg" buf="1"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 74)']
[cm]
　来了！
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="来了！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 75)']
[cm]
　顺便一提，我现在完全没达到露娜所期望的身体状态。比起那个，在说了这些话以后，「兴奋起来吧」这种要求本来就是强人所难。
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="顺便一提，我现在完全没达到露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31811.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 76)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我愿意把身体交给你。来吧，赌上我的尊严，你能够没有任何问题地爱我对吧，老公？」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我愿意把身体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 77)']
[cm]
　而且略微读到了我的心思。嘛，虽然从外表可以看出来也说不定，但是「真的一点也没兴奋」这种话很难说出口。
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="而且略微读到了我的心思。嘛，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 78)']
[cm]
　我要想办法在那之前让自己的身体发生反应……为此，我试着大胆地剥开露娜的衣服。
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="我要想办法在那之前让自己的身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun33a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun33a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31812.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 79)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嚯、嚯……这可真是相当大胆呢。原来如此，你也是嘴上说一套，实际上很喜欢这种性感的姿势呢」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嚯、嚯……这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 80)']
[cm]
　来吧，加油吧。来吧，现在开始兴奋吧。
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="来吧，加油吧。来吧，现在开始"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 81)']
[cm]
　露娜是读取我心思的天才，但她暂时被羞耻心分散了注意力，我想在她冷静下来之前决出胜负。
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="露娜是读取我心思的天才，但她"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31813.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 82)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「明确地说，我觉得这个样子非常丢人，身体全部都暴露无疑了。正因为是你，我才允许这样，希望你理解这一点」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「明确地说，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31943.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 83)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「当然。这是我的荣幸哦」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「当然。这是我的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31814.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 84)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「另外有空让朝日也摆出同样的造型」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「另外有空让朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31944.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 85)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个等到朝日登场的时候再问吧」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那个等到朝日登"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 86)']
[cm]
　比起那个，现在被她这么说了以后，难得兴奋起来的心情又变淡了，所以请别再这样了。
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="比起那个，现在被她这么说了以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31945.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 87)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「话说回来，露娜，在那之后我也做了一些研究」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「话说回来，露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31815.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 88)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「研究？」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「研究？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31946.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 89)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。为了让露娜高兴，应该怎么做才好、做什么才好……我学习了很多」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯。为了让露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31947.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 90)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为我也不喜欢强迫你，真心不愿意的话就说出来哦。但是我希望尽我所能地让露娜高兴」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「因为我也不喜欢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31816.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 91)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「为了让我高兴，意思是？」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「为了让我高兴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31948.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 92)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「用舌头」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「用舌头」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 93)']
[cm]
　我把脸凑到了露娜重要的地方，并不是脑袋被人摁住一样。
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="我把脸凑到了露娜重要的地方，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun33b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun33b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31949.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 94)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我要爱抚露娜敏感的地方」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我要爱抚露娜敏"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31817.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 95)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘿呜」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘿呜」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 96)']
[cm]
　舌头滑过，露娜马上漏出了甜美的气息。她果然是敏感体质。
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="舌头滑过，露娜马上漏出了甜美"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 97)']
[cm]
　但我不可能在这里停下，舌头像伸进去一样开始向露娜的里面入侵。
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="但我不可能在这里停下，舌头像"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31818.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 98)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘿呀！？呀，哈，滑、滑了……感觉、刚才、滑了一下……（注：某种粘液可以减小运动物体之间的摩擦力）」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘿呀！？呀，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 99)']
[cm]
　她好像对我说了些什么，但是我没办法回答，只能继续这样爱抚。
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="她好像对我说了些什么，但是我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31819.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 100)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，呵啊，啊，呀……等、等等，等一下，等一下等一下，凡事都该有个先后顺序吧……嘿呜！」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，呵啊，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 101)']
[cm]
　这是露娜比较容易发现的弱点之一，但是我希望她明白，我没有实行她最怕的全身爱抚已经很算是温柔了。
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="这是露娜比较容易发现的弱点之"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31820.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 102)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，啊，嗯……！呜，哈，呀……受、受不了……」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，啊，嗯…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31821.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 103)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊啊啊！啊，哈……呵，这种、未知的感觉、受不了……嗯，咕……啊，呀……！」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊啊啊！啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31822.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 104)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘿，呜呜，呜……啊，呀……！嗯！为什、么……我会发出这种声音……呜呜，不行……」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘿，呜呜，呜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 105)']
[cm]
　露娜剧烈地颤抖了一下，是因为很害羞吗？真的忍受不住了吗？她没有了平时的坚强。
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="露娜剧烈地颤抖了一下，是因为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 106)']
[cm]
　也可能是因为我的手牢牢地按着她，使她无处可逃吧……漏出甘甜的气息并拼命挣扎。
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="也可能是因为我的手牢牢地按着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31823.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 107)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，呵啊，啊……呀！呜……嘿！啊，啊，忍耐不住……嗯！哈，呵……」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，呵啊，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31824.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 108)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，哈……哈嗯！啊，哈……嘿，呼……啊，啊，啊……呜，呀……这、这种事情……呜呜，我不想被这样……」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，哈……哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31825.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 109)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「另、另外……让未来的丈夫、做这种事情、没问题吗，我在想这个问题……」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「另、另外……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 110)']
[cm]
　我现在说不了话，所以握住她的手作为回答，我完全没关系的。
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="我现在说不了话，所以握住她的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 111)']
[cm]
　幸好我本来是个女仆，这种侍奉精神已经在我心里扎下了根。
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="幸好我本来是个女仆，这种侍奉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 112)']
[cm]
　舌头动啊、动啊，舔到精疲力尽为止。
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="舌头动啊、动啊，舔到精疲力尽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31826.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 113)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「等、等一下等一下等一下，莫非你在这种时候发挥了女仆心理……嗯！连这个行为都要用你那愚痴的侍奉精神为我尽力吗！？」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「等、等一下等"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31827.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 114)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呀、等等等等一……那么、小心的、规规矩矩的、毫不妥协的、一心一意的朝日的心用来做这种事的话……嘿啊！」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呀、等等等等"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31828.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 115)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「等、等一下，听我说……啊嗯！你不是说过如果我说了真心不愿意的话你就会停下来吗……呵啊，嘿啊！不、不要，不行不行不行……嘿啊啊啊啊！」
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「等、等一下，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31829.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 116)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊啊——！朝日救我……呀啊啊啊啊——！」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，啊啊——"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 117)']
[cm]
　很遗憾，朝日不在这里哦。她变成星星了。
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="很遗憾，朝日不在这里哦。她变"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 118)']
[cm]
　之后，我精心地舔舐她的体内和入口，对反应强烈的地方持续刺激，在那个为之尽力的身体无数次的颤抖中，持续侍奉了30分钟以上。
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="之后，我精心地舔舐她的体内和"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun33c.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun33c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31830.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 119)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「已经……明白了……我痛切地感受到了你对我的珍惜之情……」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「已经……明白"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31831.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 120)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以，暂时别再……用舌头了……身、身体……已经动不了了……」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「所以，暂时别"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 121)']
[cm]
　做得有点过了。
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="做得有点过了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 122)']
[cm]
　露娜筋疲力尽了，我对她的爱太强了，以至于不知不觉地埋头于侍奉了。
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="露娜筋疲力尽了，我对她的爱太"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31950.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 123)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜……对不起，我对你的爱一发不可收拾」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜……对不起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 124)']
[cm]
　用侍奉精神对露娜尽力之后，自己的感情也慢慢地兴奋起来了。正在为心爱之人尽力的真实感给我心里带来了爱意和兴奋。
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="用侍奉精神对露娜尽力之后，自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 125)']
[cm]
　看到被我的行为折腾得气喘吁吁的露娜，我的心被爱意紧紧包围。
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="看到被我的行为折腾得气喘吁吁"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31832.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 126)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你啊……当爱情暴走的时候就会有病娇气质，要小心一点……」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你啊……当爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31951.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 127)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那种时候你只要说『我想画服装设计图』，我就会戛然而止吧」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那种时候你只要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31833.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 128)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「原来如此，还有那种手段……」
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「原来如此，还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31952.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 129)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「另外我觉得现在可以结为一体了。稍微有点累也说不定，可以陪我吗」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「另外我觉得现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31834.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 130)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「好啊……我宁愿那样，因为我也能欣赏你的表情呢……在此之前都是你在单方面地侍奉我，不可否认有一些美中不足的感觉……」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「好啊……我宁"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31835.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 131)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「看不到你有感觉之后困惑的样子，我果然无法满足……来吧，让我好好欣赏你的脸……」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「看不到你有感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31953.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 132)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢你那么爱我」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「谢谢你那么爱我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 133)']
[cm]
　脱下裤子，我的身体已经准备好了。虽然有点害羞，但是我果然很喜欢露娜。
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="脱下裤子，我的身体已经准备好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31836.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 134)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你、刚才、绝对在想什么错误的事情吧……因为这和爱情稍微有点方向不同吧……？」
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你、刚才、绝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun33d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun33d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31837.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 135)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……！」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 136)']
[cm]
　侍奉了30分钟的露娜的身体，已经做好了接受我的准备。
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="侍奉了30分钟的露娜的身体，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 137)']
[cm]
　对准她的入口往里一推，我身体的一部分就顺滑地埋没到她的体内了。
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="对准她的入口往里一推，我身体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31838.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 138)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，呵啊……呵，被折腾了那么久之后……这么……！」
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，呵啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 139)']
[cm]
　露娜搂住了我的身体，明明她不喜欢暴露沉迷于这种事情的自己。
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="露娜搂住了我的身体，明明她不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31839.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 140)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，哈，啊……呀，嗯，呵……嗯！嗯，哈，啊啊啊啊！」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，哈，啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31840.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 141)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，呀！嗯，哈，啊，呜呜……嗯，嗯！哈，哈啊……」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，呀！嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31841.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 142)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜，呵……呼……呜，老公……很舒服、不是吗……！」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呜，呵……呼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31954.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 143)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「真的……？太开心了……」
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「真的……？太开"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31842.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 144)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，呵，哈……嗯！哈，啊……呜，嗯，啊呜……呵……」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，呵，哈…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31843.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 145)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈！啊，呀，咕……嗯！哈，哈……呜，呜……这种……这种事情每天都做的话……」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈！啊，呀，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31955.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 146)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶……？」
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31844.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 147)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「开始和你一起生活之后……一段时间内，每天，都会做这种事情……吧……」
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「开始和你一起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31845.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 148)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「和你一起的话，那样也没关系吧……暂时沉迷于恋爱……也很快乐的样子……哈哈」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「和你一起的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31846.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 149)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「最重要的是，我想看到单纯的你专注于我的样子……呵呵，现在的表情也不错……嗯」
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「最重要的是，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31956.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 150)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我的脸……明明不用看也可以……呵，哈……但是露娜能看到我的脸意味着，反之也是当然的哦……？」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我的脸……明明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31847.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 151)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我已经放弃了……只要能看到你高潮瞬间的表情的话，那就可以了……呃呵……」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我已经放弃了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31957.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 152)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个……就算道歉也不会原谅我吧……」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那个……就算道"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 153)']
[cm]
　太丢人了，但是很快就能看到那个表情。现在也是马上就要到达的感觉。
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="太丢人了，但是很快就能看到那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 154)']
[cm]
　露娜的身体里面很紧。之前已经侍奉过了，现在还是被紧紧包围，就连我的快感的时机也被她支配着一样。
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="露娜的身体里面很紧。之前已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31848.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 155)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……哈，嗯，哈……呜，啊……嗯！呜，哈……」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈……哈，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31849.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 156)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜——，呼……嗯！嗯！哈，哈……啊！啊，呵啊……」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呜——，呼…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31850.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 157)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，哈，啊……嗯！呵，哈……呜，呜……啊，哈，啊……！」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，哈，啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31958.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 158)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，哈……嗯，咕……露娜……哈，啊，我，已经……」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈，哈……嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31851.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 159)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，呼……哈哈，很好哟……那个难受的表情真是可爱到爆……希望你为了我们的行为再多努力一下……嗯，嗯，哈……」
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，呼……哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 160)']
[cm]
　她用脉脉含情的眼神侧着一瞥来偷窥我的脸，露娜好像很爱这种表情。
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="她用脉脉含情的眼神侧着一瞥来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 161)']
[cm]
　知道了露娜期望看到我高潮的表情，于是我朝着自己迸发的瞬间，开始了最后的抽插，甚至能听到体液混合的声音。
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="知道了露娜期望看到我高潮的表"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31959.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 162)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，啊，哈……啊，嗯……呵，嗯，呵……哈……」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈，啊，哈……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31852.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 163)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，哈……哈，啊，呵……哈，啊，嗯……咦……嗯，嗯！」
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，哈……哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31853.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 164)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……哈，哈啊……！嗯！哈，再来……很好……哈，啊，啊，嗯，呜……！」
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……哈，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31854.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 165)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊呜……！呜，再、稍微……哈，啊，嗯……把脸……转过来……嗯！哈，啊，啊！哈……！」
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊呜……！呜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 166)']
[cm]
　我本想通过接吻来隐藏，但是既然她这么要求，我只好把互相拥抱的身体分开，两手撑在露娜的头两边，使自己的脸正对着她。
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="我本想通过接吻来隐藏，但是既"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31960.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 167)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，哈……呵，哈……露娜……啊，哈……嗯」
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈，哈……呵，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31855.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 168)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵啊，咕……呜，嗯，哈……嗯！咕……嗯！哈，哈……！」
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呵啊，咕……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31856.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 169)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，嗯……啊！啊，嗯，啊……！呜啊，咕，哈，嗯……嗯！嘿呜！」
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，嗯……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31857.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 170)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，哈，啊……啊！啊，哈……啊，你的……最可爱的表情……！」
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，哈，啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31961.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 171)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，啊，露娜……对不起，要出来了……！」
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈，啊，露娜…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 172)']
[cm]
　我忍住想要抱紧她的冲动，把自己马上就要爆炸的东西从她的最深处拔了出来。
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="我忍住想要抱紧她的冲动，把自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31858.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 173)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，还有人在这种时候拔出来吗――啊，啊，啊，呀，啊……！啊啊啊啊啊啊啊！」
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，还有人在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun33e.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun33e.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31859.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 174)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊！啊啊啊啊啊！啊……啊啊啊啊啊啊！」
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊！啊啊啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31962.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 175)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，咕……！嗯，哈，啊……啊，呵——……」
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，咕……！嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 176)']
[cm]
　比她白皙的肌肤远远更脏的欲望撒到她的身体上，我的身体也剧烈地颤抖着。
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="比她白皙的肌肤远远更脏的欲望"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31860.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 177)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……啊……明明以前说过，我想用自己的身体承受你忍耐不住吐出来的东西……」
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊……啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31963.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 178)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……但是为了彼此的将来，等我们结合以后再那样——我也这样说过吧……？」
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……但是为了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31861.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 179)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「而、而且……」
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「而、而且……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31964.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 180)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯？」
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31862.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 181)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「被下半身吸引了注意力，没有看到你高潮瞬间的最好表情……！开什么玩笑，笨蛋……现在马上给我做出那个表情……！」
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「被下半身吸引"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31965.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 182)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……明天还有面试，下次吧」
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……明天还有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31863.ogg")']
[eval exp='global.QReader.unit("アフター/l32_01c3", 183)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，是吗……哼哼，但是你这个人连面试都忘了，渴望着我的身体……彼此都必须反省了，但是心情不坏……」
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，是吗……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 184)']
[cm]
　结果最后还是变成了由我主动要求这个行为，果然无法接受。
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="结果最后还是变成了由我主动要"]
[eval exp="global.QReader.after()"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="savefilter" arg="0"]
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[return]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30a.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 185)']
[cm]
　后日谈。里想奈在哥哥面前用堂堂正正的态度完成了面试，赢得了他笑着给予的所谓「强盗似的1分」的加分，从四月开始就可以成为菲利亚学院女子部一年级学生了。
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="后日谈。里想奈在哥哥面前用堂"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l32_01c3", 186)']
[cm]
　我也平安无事地及格了，这样就能让罕见地抱着「万一发生什么事，都是我的错吧」这种不安的露娜放心了。
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="我也平安无事地及格了，这样就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [], [%["fade" => "overlap:300"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l32_01c3", 187)']
[cm]
　可喜可贺。
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="可喜可贺。"]
[eval exp="global.QReader.after()"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[eval exp='global.QFx.prepareUnit("avg2", [], [%["fade" => "cut"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[eval exp='global.QFx.prepareUnit("avg2", [], [%["fade" => "cut", "wait" => "click:2000"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/アフター/l33_01a.ks" target="*MAIN"]
