; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/l12_04d0", 0)']
[scenetitle arg="\"男生的义务\"|\"12月下旬\""]
[eval exp='global.SceneName = "男生的义务"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/l12_04d0")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/l12_04d0"]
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
[playbgm storage="data1/音楽/bgm00.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07c.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 0)']
[cm]
　今天很开心。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="今天很开心。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 1)']
[cm]
　一个月以来默默地缝衣服终于得到了回报，能够回到樱公馆真是太好了。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="一个月以来默默地缝衣服终于得"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se122.ogg" buf="1" loop="3"]
[eval exp='global.QReader.unit("本編/l12_04d0", 2)']
[cm]
　再次住进这个房间，有阔别半年的感觉。呀嗬！我的房间最好了！
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="再次住进这个房间，有阔别半年"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 3)']
[cm]
　嗯……果然还是自己的房间好啊，我已经深深地喜欢上这里了。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="嗯……果然还是自己的房间好啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 4)']
[cm]
　要说宽敞的话，只有到昨天为止居住的房间的四分之一。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="要说宽敞的话，只有到昨天为止"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d0", 5)']
[cm]
　露娜对我说「给你准备一间别的房间吧」，里想奈也说了「明明回来比较好」之类的。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="露娜对我说「给你准备一间别的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 6)']
[cm]
　但是我拒绝了，并非讨厌宽敞的房间。应该说在这个房间里能够静下心来吧，我觉得这里非常安逸。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="但是我拒绝了，并非讨厌宽敞的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 7)']
[cm]
　嘛……到昨天为止还一直害怕哥哥什么时候回来，在这里就没有必要紧张谁会过来了……
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="嘛……到昨天为止还一直害怕哥"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 8)']
[cm]
　现在和哥哥大人也和解了，作为男性生活的话也没有必要害怕了！多么幸福的每一天啊！
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="现在和哥哥大人也和解了，作为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 9)']
[cm]
　心旷神怡。回顾过去，大概不曾有过这么幸福的时间吧。
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="心旷神怡。回顾过去，大概不曾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 10)']
[cm]
　那一天，尝试里想奈的提案真是太好了，这件事也早晚要再次向她道谢。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="那一天，尝试里想奈的提案真是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 11)']
[cm]
　还有雇佣了我的露娜大人。因为有她在，我才能有这么大的幸福。
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="还有雇佣了我的露娜大人。因为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 12)']
[cm]
　我可以昂首挺胸说，我从发自内心感受到这是一次美好的邂逅。一路走来的旅程，感受到幸福的现在，以及拥有无限快乐的未来。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="我可以昂首挺胸说，我从发自内"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 13)']
[cm]
　现在展会这一目标已经完成，虽然我还面临着考试，露娜大人则是无所事事的状态。
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="现在展会这一目标已经完成，虽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 14)']
[cm]
　她现在应该有多余的时间吧。还是说，因为是露娜，所以现在也在画服装设计图吗？但是当模特也累了，也许已经睡了吧。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="她现在应该有多余的时间吧。还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 15)']
[cm]
　嗯……
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="嗯……"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se207.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d0", 16)']
[cm]
　去露娜的房间找她吧。
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="去露娜的房间找她吧。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 17)']
[cm]
　虽然至今为止没太考虑过恋爱的事，但是我姑且也算是适龄少年啊。用「想看看你」这种理由去她的房间造访也并不奇怪……
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="虽然至今为止没太考虑过恋爱的"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se228.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d0", 18)']
[cm]
　哎呀？
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="哎呀？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 19)']
[cm]
　有人来了。刚想着大家是不是已经累得睡着了，有人似乎出乎意料地精力十足啊。
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="有人来了。刚想着大家是不是已"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 20)']
[cm]
　如果是瑞穗大人，就必须戴上假发，再换身衣服。先确认一下来的是谁，于是我向门外搭话。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="如果是瑞穗大人，就必须戴上假"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["show" => "false", "hide" => "true", "x" => "1100", "file0" => "大蔵遊星/", "file1" => "ASA_", "file2" => "S_", "file3" => "6_", "file4" => "1_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_01.png"]]], [])']
[eval exp='global.QActors.update(7, %["show" => "false", "hide" => "true", "x" => "1100", "file0" => "大蔵遊星/", "file1" => "ASA_", "file2" => "S_", "file3" => "6_", "file4" => "1_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0710.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 21)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我在房间里，您是哪位？」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我在房间里，您"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "S_", "file3" => "2_", "file4" => "0_", "file5" => "00", "show" => "false", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "S_", "file3" => "2_", "file4" => "0_", "file5" => "00", "show" => "false", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4709.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 22)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是我」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「是我」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "16", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_16.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "16", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_16.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0711.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 23)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜！？」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜！？」"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se245.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["show" => "true"]]], [])']
[eval exp='global.QActors.update(1, %["show" => "true"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 24)']
[cm]
　我大吃一惊。刚想去她房间，没想到她本人先过来了。
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="我大吃一惊。刚想去她房间，没"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se246.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_02.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 25)']
[cm]
　不愧是露娜……莫非她对我用了读心术吗。我想起以前经常被她读到我的想法。
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="不愧是露娜……莫非她对我用了"]
[eval exp="global.QReader.after()"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_00.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0712.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 26)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「您来啦。虽然窄了点，请进……对房子的主人露娜说这种话，是不是没礼貌啊」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「您来啦。虽然窄"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 27)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「…………」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_01.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0713.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 28)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜？」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4710.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 29)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，深夜突然造访真是抱歉。在你休息的时候前来打扰，不好意思」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，深夜突然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_00.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0714.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 30)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜才是，今天当模特很不容易吧？我想你应该精疲力尽了，辛苦了」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜才是，今天"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4711.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 31)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哼」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 32)']
[cm]
　哎呀？看着走廊的方向？而且门也不关？
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="哎呀？看着走廊的方向？而且门"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se327.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["show" => "false"]]], [])']
[eval exp='global.QActors.update(1, %["show" => "false"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 33)']
[cm]
　盯了门把手一会儿，露娜咔嗒一声把门锁上了，然后快步走向房间中央。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="盯了门把手一会儿，露娜咔嗒一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0715.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 34)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜？」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "show" => "true", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_2_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "show" => "true", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_2_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4712.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 35)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不，虽然我想过你也累了」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不，虽然我想"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d0", 36)']
[cm]
　虽然想过？平时说话很干脆的露娜现在却欲言又止，让人感觉她正在客气。
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="虽然想过？平时说话很干脆的露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0716.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 37)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜，有什么想说的，对我别客气，想到什么直说就好」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜，有什么想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_2_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_2_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4713.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 38)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是吗，那我就直说了。虽说昨天也算是两个人独处，我和你不是已经分开了将近一个月吗？而且，巨大的舞台落幕之后，还残留着相应的感动和余韵」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「是吗，那我就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4714.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 39)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「和大家一起吵闹，度过了一段开心的时间，当这些都结束以后，从现在开始就是我们二人的时间了。你不想见我吗」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「和大家一起吵"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_00.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0717.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 40)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「当然想了。我想和露娜说话」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「当然想了。我想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4715.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 41)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「正如你所言，我还没习惯当模特，所以精疲力尽。这时候不是应该男生主动过来吗」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「正如你所言，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_05.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0718.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 42)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……是啊，我的女仆意识还没有完全去掉，可能有点顾虑吧」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……是啊，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 43)']
[cm]
　看来露娜好像并不是读取了我的思想，只是纯粹想见我而已。
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="看来露娜好像并不是读取了我的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 44)']
[cm]
　好开心。无需互相示意，两个人心有灵犀一点通，能够感到爱情的联系。
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="好开心。无需互相示意，两个人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_00.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0719.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 45)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是我真的不是找借口，刚想着现在去露娜房间拜访，你就过来了。对不起啊」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「但是我真的不是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4716.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 46)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵——」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呵——」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0720.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 47)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「和这个房间阔别重逢也很开心。我也确认了自己对露娜的爱情，暂时沉浸在这余韵中」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「和这个房间阔别"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4717.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 48)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是吗，那我就不责怪你了」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「是吗，那我就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0721.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 49)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不是。我确实背叛了你的期待，为了表示歉意，无论做什么都可以哦」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不是。我确实背"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4718.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 50)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「无论什么都可以？」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「无论什么都可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0722.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 51)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4719.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 52)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「既然如此……」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「既然如此……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 53)']
[cm]
　露娜盯着和她那带有顶棚的床相比而言显得非常简单的我的床。
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="露娜盯着和她那带有顶棚的床相"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4720.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 54)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我想让你坐在这里」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我想让你坐在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_01.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0723.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 55)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶，仅此而已？」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶，仅此而已？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 56)']
[cm]
　也不是什么难为情的事情，所以我按她说的坐到了床上。本以为就算她提出一些更任性的要求也好，没想到这么简单，稍微有点意外。
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="也不是什么难为情的事情，所以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_06.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_06.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0724.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 57)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这就好了吗？」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这就好了吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4721.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 58)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「让我坐在那个上面」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「让我坐在那个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "16", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_16.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "16", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_16.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0725.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 59)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 60)']
[cm]
　一瞬间，不明白到底是哪个「上面」，于是确认了一下。但是立刻发觉了，是我的膝盖上面。
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="一瞬间，不明白到底是哪个「上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 61)']
[cm]
　这是把露娜抱在膝上的回忆。原来如此，很好玩的样子。
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="这是把露娜抱在膝上的回忆。原"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 62)']
[cm]
　但是提议的人一说出口就害羞了吗，把脸转向了另一边。
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="但是提议的人一说出口就害羞了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_06.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/大蔵遊星/asa_s_6_1_06.png"], "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0726.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 63)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这么好的事我也很期待。好的，请上来吧」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这么好的事我也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "12", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_12.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "12", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_12.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4722.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 64)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……那么，打扰了」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……那么，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 65)']
[cm]
　我在膝盖上嗙嗙敲了几下弄干净。背对我而坐的露娜，为了保持矜持，小心翼翼地坐了下来。
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="我在膝盖上嗙嗙敲了几下弄干净"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QActors.update(7, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d0", 66)']
[cm]
　以前我当成马的时候，也没见她为此费神过，现在那已经变成了她的黑历史吧。不想欺负她，所以我就不提了。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="以前我当成马的时候，也没见她"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN11A"], "render" => false]], [%["fade" => "rule:500:wipe_08:$00"]])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0727.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 67)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「今天辛苦了，真的很不错」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「今天辛苦了，真"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4723.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 68)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，是吗……穿时装并不是我的本行，就算被表扬也没什么感觉」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，是吗……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4724.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 69)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我的个子太小了，就连衣服本来的印象都变成了短小精干，不管怎么走，迫力都出不来。实际上，其他班都选择了最高的人当模特」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我的个子太小"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 70)']
[cm]
　只有这个没办法安慰，因为变成那种风格也是事实。
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="只有这个没办法安慰，因为变成"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0728.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 71)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是纯朴又不失魅力哦，所以才被选为最优秀奖」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「但是纯朴又不失"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4725.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 72)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那是因为你做的衣服很好」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那是因为你做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0729.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 73)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「也多亏了露娜的设计哦」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「也多亏了露娜的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4726.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 74)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是啊，表扬那方面的话我就很开心，因为那是我从今以后战斗的领域啊」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「是啊，表扬那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0730.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 75)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「只是，我也是在那件衣服预定是露娜穿的基础上才做的。所以我希望作为『穿的人』的露娜这次也能受到好评」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「只是，我也是在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4727.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 76)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0731.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 77)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「舞台表现非常棒哦」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「舞台表现非常棒"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4728.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 78)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯。仅限今天，表扬我走台也很开心，虽然不想再做第二次了。假如描绘出了你所想象的世界，我会感到自豪的」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯。仅限今天"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0732.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 79)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不，已经超出想象了」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不，已经超出想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 80)']
[cm]
　从后面亲吻耳垂之后，可以看到露娜的肌肤迅速被红潮覆盖。因为她已经害羞了，所以我不能点明。对于不想让人发现她正在害羞的露娜来说，真是一种可怜的体质。
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="从后面亲吻耳垂之后，可以看到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN11C"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4729.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 81)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「切，完全高兴起来了……心情真爽」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「切，完全高兴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0733.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 82)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「既然很高兴就不用感到懊悔了，我还想继续增加这种机会呢」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「既然很高兴就不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4730.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 83)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我不否定这一点，但是果然太害臊了」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我不否定这一"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se122.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d0", 84)']
[cm]
　不过，和她那固执的话语截然相反，她的后脑勺靠到了我的胸膛上。
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="不过，和她那固执的话语截然相"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 85)']
[cm]
　对我来说，这种坦率的表现反而比较容易应对。我轻轻地把下巴放在露娜的头顶。
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="对我来说，这种坦率的表现反而"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4731.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 86)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，说起来，我有一个必须向你确认的事情」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，说起来，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0734.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 87)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯？什么？重要的事情？」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯？什么？重要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4732.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 88)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我想那是比较影响今后生活的事情」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我想那是比较"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0735.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 89)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是、是吗。什么啊，说说看？」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「是、是吗。什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 90)']
[cm]
　希望不是沉重的话题……虽然这么想着，但是心里没什么线索。
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="希望不是沉重的话题……虽然这"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN11A"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4733.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 91)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「凑的初恋是你啊……」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「凑的初恋是你"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se826.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d0", 92)']
[cm]
　沉重的话题……
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="沉重的话题……"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0736.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 93)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……没错哦。不过我已经对她说过对不起了。凑也只是有点困扰而已，她说我们不用特别注意，就是这样，嗯」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……没错哦。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4734.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 94)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊。还是尽可能不要在人前表现出恋人的气氛吧。今天里想奈也多次说到恋人、交往之类的话，让我有点在意」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊。还是尽可"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0737.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 95)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我们要是成天形影不离，大家也会很困扰的，还是自然一点比较好呢。总之两个人单独相处的时候，再恢复恋人关系比较好」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我们要是成天形"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4735.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 96)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是啊……嗯」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「是啊……嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0738.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 97)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 98)']
[cm]
　嗯。
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="嗯。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 99)']
[cm]
　虽然是个无法回避的话题，但是在如此幸福的时候还是不说也罢。
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="虽然是个无法回避的话题，但是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 100)']
[cm]
　啊，趁此机会问个之前想问的事情吧。
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="啊，趁此机会问个之前想问的事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0739.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 101)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「话说……」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「话说……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4736.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 102)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0740.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 103)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「今天早上，在我还没睡醒的时候，露娜就去学校了，其实把我叫起来也好」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「今天早上，在我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4737.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 104)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「因为我扮演的是一夜情的女子啊，就算把你叫起来也无法一起出去吧」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「因为我扮演的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0741.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 105)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「话虽如此，至少把我叫醒再走也好啊。实际上我都差点睡过头了」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「话虽如此，至少"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4738.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 106)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛，很多天不睡觉的话就会那样吧，况且看到你那安详的睡脸我也不忍心把你叫醒」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘛，很多天不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4739.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 107)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「另外，其实我心里也挺纠结。虽然想让你看看你做的衣服在舞台上展出的样子，但是让你看到非专业人士的我当模特的话，心里果然还是很抗拒」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「另外，其实我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4740.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 108)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以我只设置了闹钟，采取了考验你运气的方法，结果似乎恶运相当强啊」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「所以我只设置"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0742.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 109)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，能看到露娜的登场真的太好了，纯粹被感动了」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，能看到露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN11B"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4741.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 110)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……所以说，那个话题太害臊了，别老是提起」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……所以说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4742.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 111)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「以前一直被逐出前台那种华丽的地方，昨天感受到自己的身体曝光在众目睽睽之下，真的快要魂不附体了」
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「以前一直被逐"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4743.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 112)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我现在很尊敬本职模特哦。从这个意义上说，那也是个不错的体验。今后对待模特，我会抱着尊敬之心接触她们的」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我现在很尊敬"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0743.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 113)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「你在舞台上明明那么威风凛凛，何必自谦」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「你在舞台上明明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4744.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 114)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「笨蛋，我已经使出了浑身解数，心脏还扑通扑通地跳个不停」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「笨蛋，我已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4745.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 115)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「话虽如此，因为不能带你一起去，反而能够壮起胆子了。虽然也很紧张，但是想起以前和你的每一次谈话，破釜沉舟的觉悟就变得更加坚强」
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「话虽如此，因"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0744.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 116)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「谢谢」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4746.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 117)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「绝对……不想和你分开」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「绝对……不想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0745.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 118)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢……多亏了露娜的这份觉悟，我们才能这样在一起，我很感谢」
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「谢谢……多亏了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN11C"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4747.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 119)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 120)']
[cm]
　抱着露娜的胳膊更使劲了。一旦放手就再也触碰不到了，想到这些就非常害怕。
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="抱着露娜的胳膊更使劲了。一旦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 121)']
[cm]
　不过那种未来已经不存在了，所以我们才能互相追求。
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="不过那种未来已经不存在了，所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4748.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 122)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0746.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 123)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4749.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 124)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不，其实是……」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不，其实是…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0747.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 125)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4750.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 126)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「一旦想起紧张的场面，身体就会发热呢。我到这里来的一部分原因是，一个人想起展会的事情就无论如何也平静不下来」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「一旦想起紧张"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0748.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 127)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，是的……诶？」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，是的……诶"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4751.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 128)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我想和你贴得更近」
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我想和你贴得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0749.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 129)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 130)']
[cm]
　听了这种话之后，又想接吻了，就像第二次互相接触时候的那种热吻。
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="听了这种话之后，又想接吻了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0750.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 131)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个……」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那个……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4752.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 132)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0751.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 133)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「面向这边……闭上眼睛？」
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「面向这边……闭"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4753.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 134)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「很渴求啊，没想到你会主动说出这种话呢」
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「很渴求啊，没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 135)']
[cm]
　那是因为，嘛，我喜欢和露娜接吻。我想快速前进，不太想贪婪地索取。
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="那是因为，嘛，我喜欢和露娜接"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4754.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 136)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……只是，虽然被你渴求也挺开心的，我果然还是想像以前那样对你为所欲为」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……只是，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0752.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 137)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「你说了很不得了的话呢」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「你说了很不得了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 138)']
[cm]
　虽然知道露娜有S性格，但没想到在这种时候也会出现。
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="虽然知道露娜有S性格，但没想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4755.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 139)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「看样子你好像忘了，以前有个保留回答的问题还记得吗？」
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「看样子你好像"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0753.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 140)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4756.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 141)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「就是我和你的关系。虽然普通的恋人关系也无所谓……如果让我主导比较好的话，以前的主从关系我也会欣然接受的」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「就是我和你的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0754.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 142)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈？」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4757.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 143)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「以前也问过吧，是恋人关系好呢，还是主从关系好？现在不是应该做出决定吗」
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「以前也问过吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4758.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 144)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「提醒一下，如你所知，我多少有些虐待倾向，也会做出一些出格的行为。要点是，选择正常关系还是想变成非正常关系呢」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「提醒一下，如"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se134a.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0755.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d0", 145)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 146)']
[cm]
　诶诶诶……说起来我好像确实被问过这个问题。
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="诶诶诶……说起来我好像确实被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 147)']
[cm]
　那个时候就意识到这是个非常重大的选择……确实，从前者转移到后者似乎是可能的，然而一旦选择了后者，我觉得可能就再也无法反抗了。
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="那个时候就意识到这是个非常重"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d0", 148)']
[cm]
　但是如果说了「请露娜大人随心所欲吧」之类的话，无法想象会变成什么情况，只知道确实会发生可怕的事情。
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="但是如果说了「请露娜大人随心"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d0", 149)']
[cm]
　这种事情似乎根本无从考虑……怎么办？
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="这种事情似乎根本无从考虑……"]
[eval exp="global.QReader.after()"]

*SecneBack
[msgshow]
[eval exp='global.QChoice.open("本編/l12_04d0", 1, ["恋人关系", "主从关系"], "avg")']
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
[jump storage="scenario/本編/l12_04d1.ks" target="*MAIN"]

*Qsel1_0
[call storage="scenario/select.ks" target="*L12_04D0_sel1_0"]
[jump target="*Qseldone_1"]

*Qsel1_1
[call storage="scenario/select.ks" target="*L12_04D0_sel1_1"]
[jump target="*Qseldone_1"]
