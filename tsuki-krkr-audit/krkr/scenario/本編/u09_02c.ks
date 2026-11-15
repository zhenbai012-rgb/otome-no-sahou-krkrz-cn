; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/u09_02c", 0)']
[scenetitle arg="\"露娜大人，斯雷普尼尔是有八条腿的\"|\"9月中旬\""]
[eval exp='global.SceneName = "露娜大人，斯雷普尼尔是有八条腿的"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/u09_02c")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/u09_02c"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/u09_02d.ks" target="*MAIN"]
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
[playbgm storage="data1/音楽/bgm33.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg12a.png", "y" => "520"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg12a.png", "y" => "520"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playse storage="data9/効果音/se222.ogg" buf="2"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["y" => "200", "time" => "10000", "move" => "linear", "movepow" => "50"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["y" => "200", "time" => "10000", "move" => "linear", "movepow" => "50"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 0)']
[cm]
　我一下子跳了三级台阶，楼梯到一半就跳着冲下去，一边向路人道歉一边跌跌撞撞打开一条血路，然后一直就这样跑跑跳跳下了楼梯。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="我一下子跳了三级台阶，楼梯到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 1)']
[cm]
　虽然我连气都忘了喘，马不停蹄地下着楼梯，但还是追不上电梯的速度──
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="虽然我连气都忘了喘，马不停蹄"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se427.ogg" buf="1"]
[stopse buf="2"]
[eval exp='global.QReader.unit("本編/u09_02c", 2)']
[cm]
　──当我到达一楼的时候，尤希应该乘坐过的电梯已经开始载着客人返回了。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="──当我到达一楼的时候，尤希"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 3)']
[cm]
　不过，如果反过来想的话──电梯还没有完全回去──这说明到达一楼所用的时间并没有多少。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="不过，如果反过来想的话──电"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 4)']
[cm]
　如果考虑到尤希已经用惯了这座电梯而所用时间，她应该没有在中间的楼层里上下过。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="如果考虑到尤希已经用惯了这座"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 5)']
[cm]
　也就是说，尤希还在附近。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="也就是说，尤希还在附近。"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/gravel_65.ogg" buf="1" vol="200"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["show" => "true", "x" => "640", "y" => "200", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "data2/画像/bg/bg12a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["show" => "true", "x" => "640", "y" => "200", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "data2/画像/bg/bg12a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 6)']
[cm]
　我走到学校外面看着四周，比起瞎折腾，还是思考一下吧，思考一下尤希的心情……
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="我走到学校外面看着四周，比起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 7)']
[cm]
　高雅且高傲的伯爵家女儿，不会想让别人看到自己的眼泪。
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="高雅且高傲的伯爵家女儿，不会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 8)']
[cm]
　注意到我去追她，但还是逃进了电梯里，这说明她真心不想被安慰，她实际上是想一个人静静。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="注意到我去追她，但还是逃进了"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_10"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3936.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 9)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是……！」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但是……！」"]
[eval exp="global.QReader.after()"]
[playse storage="data9/効果音/se219.ogg" buf="2"]
[eval exp='global.QReader.unit("本編/u09_02c", 10)']
[cm]
　但是，我，不想让现在的她孤身一人。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="但是，我，不想让现在的她孤身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 11)']
[cm]
　尤希尔·弗洛·让梅尔是天生的贵族，即使感情用事飞奔出去，也应该没有丧失理性。她不是那种会放弃学校活动给班里的同学添麻烦的人。
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="尤希尔·弗洛·让梅尔是天生的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 12)']
[cm]
　无论何时都应身先士卒以示表率。这才是尤希的形象，[ruby text="noblesse oblige"]贵族的责务。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="无论何时都应身先士卒以示表率"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 13)']
[cm]
　所以她绝对不会跑太远！
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="所以她绝对不会跑太远！"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se207.ogg" buf="1"]
[stopse buf="2"]
[eval exp='global.QReader.unit("本編/u09_02c", 14)']
[cm]
　我寻着[ruby text="ranger"]游骑兵索隆戈尔老师的教诲，站立着张开身体每一寸肌肤，感受着周围每一个方向。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="我寻着游骑兵索隆戈尔老师的教"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_03"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3937.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 15)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「………………」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「………………」"]
[eval exp="global.QReader.after()"]
[playse storage="data9/効果音/se147.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg12a.png", "y" => "200", "time" => "500", "imgfilter" => "blur20"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["file" => "effect/白加算"], "render" => false]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg12a.png", "y" => "200", "time" => "500", "imgfilter" => "blur20"])']
[layopt layer=11 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 16)']
[cm]
　我用眼凝视，用耳聆听着周围。
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="我用眼凝视，用耳聆听着周围。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 17)']
[cm]
　让自己与世界融为一体，让周围的景物变得更加清晰，使其浮现出本不该有的别扭感。
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="让自己与世界融为一体，让周围"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 18)']
[cm]
　校舍大楼的附近有一个很难发现的地方，在与川流不息的街道相反的树阴深处──
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="校舍大楼的附近有一个很难发现"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QReader.unit("本編/u09_02c", 19)']
[cm]
　──找到她了，没有融入到树阴中的白色靓影。
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="──找到她了，没有融入到树阴"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/gravel__3.ogg" buf="1" loop="infinity"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg12a.png", "y" => "200", "imgfilter" => "none"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg12a.png", "y" => "200", "imgfilter" => "none"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 20)']
[cm]
　这片区域的周边，由于一个长期绿化工程，被人工移栽了很多低矮树种。我拨开枝条，向着茂密的深处前进。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="这片区域的周边，由于一个长期"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/u09_02c", 21)']
[cm]
　她果然在那里，碧绿丛生的灌木一侧，像是被人遗忘的旧公园旁边。她在那掩面啜泣着。
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="她果然在那里，碧绿丛生的灌木"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3938.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 22)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「尤希」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「尤希」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 23)']
[cm]
　我有意不带同情口吻，并尽可能地用轻松明快的语气叫她的名字。
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="我有意不带同情口吻，并尽可能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png", "y" => "360"], "render" => true]], [%["fade" => "rule:500:wipe_10:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png", "y" => "360"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_10:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm14.ogg" time="2000"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/UFJ07A"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/ufj07a.png"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3827.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 24)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星先生……不，朝日」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「游星先生……不，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 25)']
[cm]
　能待这种地方，应该不会想到要做那种想不开的事吧，尤希果然还没有失去理智。
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="能待这种地方，应该不会想到要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3939.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 26)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「用你喜欢的叫法来称呼我也没有关系，要是发生了什么，我会尽力蒙混过去的」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「用你喜欢的叫法"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3940.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 27)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「比起这个来，被你扔在那里，可把我吓了一跳。本以为我们最近的关系非常亲密了，所以什么话都可以互诉衷肠」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「比起这个来，被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3828.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 28)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是的……我没有什么话要找你倾诉，我只是要些时间来想点事情……」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「是的……我没有什"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3941.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 29)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这种时候要想些事情的话，倒不如两个人一起想比较好吧？你看，一个人悲伤时冥思苦想的话，会想到一些悲观的事物吧」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这种时候要想些"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3942.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 30)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「要是说出『不做设计了』之类的话，会变得很可怕的」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「要是说出『不做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 31)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「…………」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3829.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 32)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「你没有说错……我稍微想过……这种事」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「你没有说错……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 33)']
[cm]
　听到这番话，我觉得自己追上来真是太好了。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="听到这番话，我觉得自己追上来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 34)']
[cm]
　如果是想为了变得更加坚强，所以才独自一人冷静下，倒还不错。但是这次她彻底软弱下来了，说不定再也无法变得坚强起来了，所以想一个人冷静一下。
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="如果是想为了变得更加坚强，所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 35)']
[cm]
　但是尤希尔很讨厌输，是个很直率的人，所以不可能无法恢复。我想给她一个让她再次站起来的契机。
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="但是尤希尔很讨厌输，是个很直"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3943.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 36)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「决定设计的时候，我因为没能选择而后悔过，但是之后不是发生了很多快乐的事吗。还有两年的时间，所以没事的」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「决定设计的时候"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3830.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 37)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是，Quartz奖，菲利亚·时装展的设计比赛，还有这次……我来日本只有半年，可是却已经完败三次了呀？」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「但是，Quart"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3831.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 38)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「一想到这种事情还有可能发生多次……还有，我每次都会给予第二次第三次比赛更大的期待，输掉的时候，心中的悲伤也越来越大」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「一想到这种事情还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3832.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 39)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「每当这时，我都会像这样不得不大哭一场，这种感觉真是太难受了……而且这次还在有露娜的地方让她看到了我的眼泪……」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「每当这时，我都会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3944.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 40)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哭出来也没关系哦。后悔是成长的跳板，这是话粗理不粗。我想既然尤希这么后悔，那也是你会跳得更高的证明」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哭出来也没关系"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3945.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 41)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「一个人难过的话，不是有我在吗，我会帮助尤希的」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「一个人难过的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3833.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 42)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这个，我虽然很高兴……但是这次是我们两人一起合作参赛，都没能赢过露娜……」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「这个，我虽然很高"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3834.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 43)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「果然那孩子是天才，我这次深切地感受到了。对于天才一类的人来说……我这种程度望尘莫及」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「果然那孩子是天才"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3835.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 44)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我这次也是很有自信……可是，当那孩子的服装设计图出场的时候，看到那些观众们的反应……就马上明白了。露娜的设计里果然有着一股华丽之气……那是真家伙」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我这次也是很有自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3946.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 45)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「确实露娜大人是个天才一样的人，但你错了，她不仅仅是这样。她所拥有的华丽之气，那个才能不是靠盘坐坐出来的」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「确实露娜大人是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 46)']
[cm]
　原本比两人实力还差的我，没有资格评论她们……但是一想到正在依靠着我的尤希，我就把自己的想法传达给了她。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="原本比两人实力还差的我，没有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3947.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 47)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人是一位不仅拥有才能，而且在不断努力的人。和我们的成长一样，那位大人也不会经常停留在一个地方」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人是一位"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3948.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 48)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「有才能的人不断努力，那样的姿态映射在作品之上才会闪闪发光」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「有才能的人不断"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3836.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 49)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这样不就更加……」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「这样不就更加……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 50)']
[cm]
「赶不上她了吗」，我对着想这样说的尤希摇了摇头，予以否定。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="「赶不上她了吗」，我对着想这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3949.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 51)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是我不认为追不上她，冰冻三尺非一日之寒，不是还有半年的时间吗」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但是我不认为追"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3950.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 52)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「期待越大就越有可能追上她，倒不如说，半年的时间足以接近露娜了」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「期待越大就越有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3951.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 53)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「作为代价，在接近她的过程中会有失败时的悔恨涌出，这里请一定要跨越过去。放弃是最可惜的选项」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「作为代价，在接"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3952.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 54)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「……我连竞争对手都没有，一直都是被哥哥给予厚望而战斗着。我非常羡慕能够明确看到对手的尤希」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「……我连竞争对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3837.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 55)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是，我怀疑自己能否进得了那孩子的眼界」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「但是，我怀疑自己"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3953.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 56)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不是能否进去，而是让我们一起进入吧。我现在都认为这次的设计真的很不错。露娜大人不在的话就取得优胜了，拿出自信来」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不是能否进去，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3838.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 57)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那孩子，昨天晚上才决定参加的……那种突然随便拿出来的作品我都赢不了啊？」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那孩子，昨天晚上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3954.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 58)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人无论何时都要把获奖的想法融入到画出的任何一幅作品之中，这点尤希不也是知道吗」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人无论何"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3955.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 59)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「即使如此，我们画出十幅作品的话，必然会有一幅能够匹敌露娜大人。如果露娜大人画出一百幅，那么我们画出一千幅就可以一决胜负」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「即使如此，我们"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3956.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 60)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「对手脚踏实地地选择了通过不断积累数量来努力的一般人做法 ，那我们也就没法选更轻松的方式，只能走同样的道路去挑战她」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「对手脚踏实地地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3839.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 61)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「真是的……朝日所说的道路，全都是捷径。帮我探索出更多的捷径也是可以的？但是……」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「真是的……朝日所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 62)']
[cm]
　她不满地紧紧攥住衣服的前臂处，看起来很是用力。
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="她不满地紧紧攥住衣服的前臂处"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 63)']
[cm]
　但是太好了，她至少取回了握住手的精神。
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="但是太好了，她至少取回了握住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3840.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 64)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是我对这种不讨巧的努力方式很擅长。因为我一直以来都是这么做的」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「但是我对这种不讨"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3957.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 65)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是啊，台上的光鲜亮丽和台下的辛勤耕耘，我最喜欢这种反差的美了」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是啊，台上的光"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3958.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 66)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这反差感必定会让光辉的明天到来，赢得太简单就没意思了。我们两人在三年间一起追上露娜吧」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这反差感必定会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3841.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 67)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「两人用三年……」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「两人用三年……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 68)']
[cm]
　尤希对这句话有反应了，攥袖子的方式也变了。
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="尤希对这句话有反应了，攥袖子"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 69)']
[cm]
　从外侧朝内侧攥，这是为了进一步向我靠近。
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="从外侧朝内侧攥，这是为了进一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 70)']
[cm]
　啊，现在我们的距离变得相当近啊……？
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="啊，现在我们的距离变得相当近"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3842.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 71)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那个，设计的事我已经想通了，我还会继续努力的，为了早晚有一天让花朵盛开……我不会放弃了」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那个，设计的事我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3843.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 72)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是，现在的我胆怯的其中一个理由就是……在露娜面前，我一直隐藏至今的软弱让她看到了」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「但是，现在的我胆"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3959.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 73)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这个……」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这个……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 74)']
[cm]
　麻烦了，不是那个时候露娜大人有没有看到的问题，这里完全无法忍受被别人看见才是问题。
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="麻烦了，不是那个时候露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 75)']
[cm]
　尤希即使是口头吵架导致悔恨，也不会因为设计比赛输掉而悔恨不已。这到底还是因为公开撒了「自己很有自信」——这种从容的谎。
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="尤希即使是口头吵架导致悔恨，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 76)']
[cm]
　撒谎也好，我也好，尤希也好，都因为太高兴了，所以很少说出来……这次作为「文化祭计划之一」的展览会和我们的兴奋相比，根本就是游玩一样的东西。这点真的让我们很不甘心。
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="撒谎也好，我也好，尤希也好，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3960.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 77)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是至今为止，即使逞强，你也会一意孤行，为什么只有今天……」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但是至今为止，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3844.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 78)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「你应该知道吧？」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「你应该知道吧？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 79)']
[cm]
　尤希就像从下往上仰视一样瞪了我，但这不是生气的眼神。
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="尤希就像从下往上仰视一样瞪了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3845.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 80)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「即使是我在不甘心的时候，也不会去逞强，去一意孤行，其实我肯定是想发泄出自己真正的情绪」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「即使是我在不甘心"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3846.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 81)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「至今为止，我即使想哭也会去强装笑颜，装作很从容的样子，你知道我觉得自己有多惨吗……即使如此，只有露娜不行，不能让她看到我的这副样子……」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「至今为止，我即使"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3847.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 82)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是今天我比露娜更先看到了你的脸，所以我不想逞强，想要撒娇，想要马上飞扑过去，把所有的情绪都向你宣泄出来」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「但是今天我比露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3848.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 83)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「都是因为你……看到了我的真面目，还对我那么温柔，都是因为有你在，我已经讨厌那个一意孤行的自己了……」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「都是因为你……看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 84)']
[cm]
　尤希加大了攥衣服的力度，因为尤希勒住了腋下和肘部，所以我们又靠近了一些。
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="尤希加大了攥衣服的力度，因为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3961.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 85)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个……真是抱歉。如果是因为我，该怎么负责才好呢」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个……真是抱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3849.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 86)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我说不定已经不能再在露娜面前逞强了……我能够努力到今天，主要是因为连自己都觉得吃惊的不服输的精神」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我说不定已经不能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3850.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 87)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是支撑着这股不服输精神的我的自尊心已经坏掉了……今后还要把露娜看做对手，需要一种可以改变不服输精神的心灵力量」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「但是支撑着这股不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3962.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 88)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是这样啊」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是这样啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 89)']
[cm]
　那是什么，感觉似懂非懂。
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="那是什么，感觉似懂非懂。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3851.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 90)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「为了掩盖住我的软弱，代替从嘴里说出来的难听话，我需要能够支援我的强力话语」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「为了掩盖住我的软"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3852.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 91)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「为了代替快要哭泣，快要挫伤的心隐藏起来的大笑声，我需要能让我撒娇的温柔话语」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「为了代替快要哭泣"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3853.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 92)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「为了和那个才能的集合体露娜战斗，我需要一个能够支撑着我，可以信赖且不可缺少的人」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「为了和那个才能的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 93)']
[cm]
　聚精会神地盯着我看的瞳孔深处，开始燃起了炽热的火种。
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="聚精会神地盯着我看的瞳孔深处"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3854.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 94)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我现在最依靠的人……你应该知道吧？朝日……我需要你一直待在我的身边」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我现在最依靠的人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3855.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 95)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「今后这三年间，你能够来支撑我吗？现在的我不能没有你，我已经没办法去一意孤行了」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「今后这三年间，你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3856.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 96)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我其实很会向男人撒娇的。在老家，我经常向祖父大人撒娇。我真是个软弱的爱哭鬼，但是又不服输，又很任性，我一直都想要一个能让这样的我撒娇的人」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我其实很会向男人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3857.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 97)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「和从暑假开始的……我一起互相笑着画服装设计图，看到我的真面目并非常认真地面对我，我希望这样的你能待在我的身边」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「和从暑假开始的…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 98)']
[cm]
　她眼睛深处的火焰在摇曳着，那蓝色的火焰非常美丽。
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="她眼睛深处的火焰在摇曳着，那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3963.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 99)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我当然会继续下去的，这三年间，请我让呆在您的身旁」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我当然会继续下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3964.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 100)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「以前我就说过，尤希战胜露娜大人这件事关系到我的自信。我也是为了自己，想要看到努力超越才能的那一瞬间」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「以前我就说过，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3965.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 101)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「所以，让我们一起努力」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「所以，让我们一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3858.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 102)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「向你撒娇也可以吗？」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「向你撒娇也可以吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3966.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 103)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这个……」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这个……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 104)']
[cm]
　要是允许的话，就说明我会变成和尤希最亲密的人。
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="要是允许的话，就说明我会变成"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 105)']
[cm]
　这代表了什么，我想我自己明白。
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="这代表了什么，我想我自己明白"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 106)']
[cm]
　即使变成那种情况，我也想做她的支柱。既然我有不管如何都想保护她的想法，就放弃逃避吧。
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="即使变成那种情况，我也想做她"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3967.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 107)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「向我撒娇也可以哦」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「向我撒娇也可以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3859.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 108)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶？」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3968.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 109)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「请向我撒娇，我想接受你的撒娇」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「请向我撒娇，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 110)']
[cm]
　我和她做了约定，而且没有考虑现在自己的立场。
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="我和她做了约定，而且没有考虑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3860.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 111)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那么请快点满足我的一个请求」
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那么请快点满足我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3969.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 112)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的，什么都可以」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好的，什么都可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3861.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 113)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我想让你抱紧我」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我想让你抱紧我」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/UFJ07B"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/ufj07b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playse storage="data5/効果音/se217.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/u09_02c", 114)']
[cm]
　我看着她那燃烧着欲火的碧瞳深处，抱紧那具渴望着被疼爱的胴体。
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="我看着她那燃烧着欲火的碧瞳深"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 115)']
[cm]
　在抱紧的一瞬间，我的胸口就像是靠近一团火一般变得温热。这到底是怎么回事。这种感觉我第一次体会到。
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="在抱紧的一瞬间，我的胸口就像"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3862.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 116)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊……」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3863.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 117)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「已经……受不了，我已经忍受不了了。你继续做露娜的仆从也行，但我想要你做我的专属物」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「已经……受不了，"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/布～すれる音.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/u09_02c", 118)']
[cm]
　在我怀里的尤希紧紧地贴着我的身体，包括脚和双臂，我们的身体深深地缠在了一起。
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="在我怀里的尤希紧紧地贴着我的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3864.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 119)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我想让你呆在我的身边……我想让你成为我的专属物」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我想让你呆在我的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3970.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 120)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「当然，我本来就打算陪在你的身边，不过成为你的仆从……我已经有露娜大人了，尤希也有萨莎小姐在」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「当然，我本来就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3865.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 121)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「谁说过我要让你当我的仆从、成为我的专属物了？」
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「谁说过我要让你当"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3971.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 122)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶？」
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3866.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 123)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我的意思是，我想和你成为恋人」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我的意思是，我想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3972.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 124)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「咦咦！」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「咦咦！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3867.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 125)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我允许你任由摆布我的身体，所以我想让你成为我的专属物」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我允许你任由摆布"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 126)']
[cm]
　尤希用力紧贴着我的身体，然后用激情的话语向我告白了。
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="尤希用力紧贴着我的身体，然后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 127)']
[cm]
　我已经做好了今晚会不会被告白的觉悟，不过来的太早了点，所以我有些动摇。
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="我已经做好了今晚会不会被告白"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 128)']
[cm]
　但是被告白的时候该怎么做，我在抱住尤希的时候就已经决定好了。
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="但是被告白的时候该怎么做，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3973.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 129)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「尤希……即使平时可以用气势蒙混过去，但只要认真说起话来，日语还是有些拗口」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「尤希……即使平"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3868.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 130)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶？」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3974.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 131)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「从立场上来看，我还是露娜大人的佣人，需要隐瞒的事一旦多了起来，今后会变得很麻烦……」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「从立场上来看，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3975.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 132)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是很抱歉，我无法抑制自己的感情，我喜欢尤希」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但是很抱歉，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 133)']
[cm]
　尤希眼中的火焰猛烈地扭曲了起来。
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="尤希眼中的火焰猛烈地扭曲了起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 134)']
[cm]
　刚想到这火焰非常美丽时，结果火焰就摇曳在了湖水中，尤希的眼睑里噙着满满的泪水。
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="刚想到这火焰非常美丽时，结果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3869.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 135)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「真是的……」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「真是的……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3870.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 136)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不知道该说些什么了。现在明明很高兴，但是却想不到该如何用语言来表达现在的感情。我好高兴，我好幸福，我好快乐，感觉这些话语还是不够」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「不知道该说些什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3871.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 137)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我喜欢你，我喜欢你，我现在喜欢你的感情变得越来越浓烈了。我喜欢你，我非常喜欢你，我喜欢你」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我喜欢你，我喜欢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3872.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 138)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我想更多地依靠着你，即使这样还是不够，我想被你更加紧紧地抱住。我喜欢你，喜欢得苦闷难受，我喜欢你，我好喜欢你，请更加火热地抱住我」
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我想更多地依靠着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 139)']
[cm]
　更加火热，更加强有力一点会比较好吗。我用手贴住尤希的肩和后脑勺，猛烈地将她拉到了身旁。
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="更加火热，更加强有力一点会比"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3873.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 140)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那样的话……」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那样的话……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3976.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 141)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶？」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3874.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 142)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那样的话没办法做了吧？」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那样的话没办法做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3977.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 143)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「做什么？」
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「做什么？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3875.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 144)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「接吻」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「接吻」"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se159a.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/u09_02c", 145)']
[cm]
　我的胸口「咚」地响了一下，要是没有假胸的话说不定会发出声来。
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="我的胸口「咚」地响了一下，要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 146)']
[cm]
　尤希毫不犹豫闭上了自己的眼睛，看来我完全没有能犹豫的时间。
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="尤希毫不犹豫闭上了自己的眼睛"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/UFJ07C"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/ufj07c.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 147)']
[cm]
　与身体激情四射地缠绵不同，这次的只是轻吻。
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="与身体激情四射地缠绵不同，这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 148)']
[cm]
　如此大胆地不停对我表达喜欢的尤希，她的脸颊已染上了绯红。虽然按她本人的说法是洋人都比较主动的，但在西洋人里面，瑞士少女的内心似乎独有一些可爱和单纯。
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="如此大胆地不停对我表达喜欢的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/UFJ07B"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/ufj07b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 149)']
[cm]
　当然，接吻的时间并不长，我和尤希的嘴唇分开了。
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="当然，接吻的时间并不长，我和"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3876.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 150)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呵呵」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「呵呵」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3978.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 151)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈哈」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈哈」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3877.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 152)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我们接吻了呢」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我们接吻了呢」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3979.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 153)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，我们接过吻了」
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，我们接过吻"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3878.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 154)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呵呵，呵呵，呵呵呵呵，我第一次接吻了」
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「呵呵，呵呵，呵呵"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 155)']
[cm]
　天使般的接吻之后是妖精版的淘气微笑，与艳丽的外表相反，尤希纯情到了天真无邪的地步。
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="天使般的接吻之后是妖精版的淘"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3879.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 156)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我心里的鼓动都疼得要裂开了，很难受。我的感情已经停不下来了」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我心里的鼓动都疼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3980.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 157)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，我没想到只是一次接吻就让我如此紧张」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，我没想到只"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3880.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 158)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我还想要，再一次缠绵在一起吧？然后，再一次进行激情的接吻好吗？」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我还想要，再一次"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3881.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 159)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我还要，还要更多」
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我还要，还要更多"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 160)']
[cm]
　撒娇的尤希真的好可爱，这笑容说明她不会放弃做设计师了吧，我能帮得到她真是太好了。
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="撒娇的尤希真的好可爱，这笑容"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 161)']
[cm]
　她现在只是为了把心中的兴奋感抑制住才想接吻的……
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="她现在只是为了把心中的兴奋感"]
[eval exp="global.QReader.after()"]
[font size="24:36"]
[stopbgm]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5098.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 162)']
[cm]
「嗯哼！」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="「嗯哼！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/UFJ07D"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/ufj07d.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[font size="24:24"]
[playse storage="data5/効果音/se134.ogg" buf="1"]
[playse storage="data5/効果音/se159.ogg" buf="2" loop="infinity"]
[eval exp='global.QReader.unit("本編/u09_02c", 163)']
[cm]
　但是突然杀出的程咬金让我们的心比接吻时跳得更快了。
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="但是突然杀出的程咬金让我们的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 164)']
[cm]
我们只剩下「怎么会」这一种表达方法了，因为这个声音偏偏在这种时候出现。
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="我们只剩下「怎么会」这一种表"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3882.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 165)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「你、你、你你你你是……」
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「你、你、你你你你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "false"], "render" => false]], [])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:300:wipe_11:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg12a.png", "y" => "150"], "render" => true]], [%["fade" => "rule:300:wipe_11:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg12a.png", "y" => "150"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[font size="36:36"]
[faceimg file="朝日/ASA_F_5_0_35"]
[stopse buf="2"]
[playse storage="data5/効果音/se133.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "effect/廤拞慄1"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "M_", "file3" => "1_", "file4" => "2_", "file5" => "08", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_m_1_2_08.png"]]], [])']
[layopt layer=11 page=fore visible=false]
[eval exp='global.QActors.update(1, %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "M_", "file3" => "1_", "file4" => "2_", "file5" => "08", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_m_1_2_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_z000003.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 166)']
[cm]
[font size=20 color=0xffffff]【朝日＆尤希】[resetfont][r]「露娜（大人）！？」
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="【朝日＆尤希】「露娜（大人）"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[playbgm storage="data1/音楽/bgm23.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "none"], "render" => false]], [])']
[layopt layer=11 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 167)']
[cm]
　想不到居然是我的主人（带着遮阳伞）。
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="想不到居然是我的主人（带着遮"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 168)']
[cm]
　不……并不是想不到，露娜大人看到了全部过程，所以来找我和尤希也并不奇怪。
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="不……并不是想不到，露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file2" => "S_", "x" => "390", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"]], %["kind" => "actor", "id" => 2, "props" => %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "1_", "file4" => "1_", "file5" => "18", "x" => "890", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_18.png"]]], [])']
[eval exp='global.QActors.update(1, %["file2" => "S_", "x" => "390", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"], "avg")']
[eval exp='global.QActors.update(2, %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "1_", "file4" => "1_", "file5" => "18", "x" => "890", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_18.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["motion" => "傉傞傉傞"]]], [])']
[eval exp='global.QActors.update(2, %["motion" => "傉傞傉傞"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3883.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 169)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「的、的的、的说的说的说……」
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「的、的的、的说的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 170)']
[cm]
　多亏尤希惊慌失措……我才能留下少许的冷静。
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="多亏尤希惊慌失措……我才能留"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 171)']
[cm]
　即使如此，我还是惊讶到呼吸都快要停止的程度……居然偏偏被这个人看到。
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="即使如此，我还是惊讶到呼吸都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 172)']
[cm]
　总之，先从互相拥抱的姿势中分开……现在最大的问题是，她从何时开始看到何时结束的……
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="总之，先从互相拥抱的姿势中分"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "12", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_12.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "12", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_12.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5099.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 173)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那个，不好意思」
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那个，不好意"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 174)']
[cm]
　露娜大人先道歉了。
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="露娜大人先道歉了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "11", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_s_1_2_11.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "11", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_s_1_2_11.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5100.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 175)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我本来没打算打扰你们，不过即使是在这种谁也看不到的地方，继续做下去还是有些不正常。实际上，也怪我找到了你们」
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我本来没打算"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 176)']
[cm]
　露娜大人有些动摇了，身边伙伴的接吻让她想到了什么，导致她的脸微妙地变红了，毫无意义地拉拽自己的裙子，无法冷静下来。
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="露娜大人有些动摇了，身边伙伴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "11", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_s_1_0_11.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "11", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_s_1_0_11.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5101.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 177)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛、嘛，特别是我国，说不上对同性恋比较开放吧？被发现的话，说不定会传出流言蜚语……」
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘛、嘛，特别"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "12", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_12.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "12", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_12.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5102.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 178)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我个人比较宽容，所以不会有什么偏见。尤、尤希居然会这样，我完全不知道」
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我个人比较宽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 179)']
[cm]
　还不会被解雇，所以我和尤希没有说出「其实我是男人」这种话。
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="还不会被解雇，所以我和尤希没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "10", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_10.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "10", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_10.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5103.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 180)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛嘛，所以，我不会否定你们的恋爱。在不违反公共秩序和道德的范围内做自己喜欢的事吧。周六和周日要出门的时候给我说一声吧，我会向八千代保密并为你们安排好一切的」
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘛嘛，所以，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 181)']
[cm]
　有些动摇的露娜大人设法应对着眼前的局势，还留心照顾着我们。想必她现在已经一片混乱了吧，真是非常抱歉。
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="有些动摇的露娜大人设法应对着"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"]], %["kind" => "actor", "id" => 2, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"], "avg")']
[eval exp='global.QActors.update(2, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5104.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 182)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是话说回来」
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「但是话说回来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 183)']
[cm]
　她突然绷紧了脸，迄今为止的态度急转直下，声音也变得严厉了起来。
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="她突然绷紧了脸，迄今为止的态"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5105.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 184)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我想问一下朝日，你做衣服会拖延的原因，不会是因为和恋爱有关系吧」
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我想问一下朝"]
[eval exp="global.QReader.after()"]
[playbgm storage="data1/音楽/bgm30.ogg"]
[eval exp='global.QReader.unit("本編/u09_02c", 185)']
[cm]
　这个，我难以回答。
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="这个，我难以回答。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 186)']
[cm]
　虽然不是因为恋爱的关系，但是却和尤希有关。可是我又不想说这是因为尤希。
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="虽然不是因为恋爱的关系，但是"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3982.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 187)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，没有那回事。完全是因为我的技术不到家」
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不，没有那回事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5106.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 188)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「也就是说和尤希没有一点关系了？如果问心无愧的话，就看着我的眼睛再说一遍」
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「也就是说和尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 189)']
[cm]
　我真是笨蛋。
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="我真是笨蛋。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 190)']
[cm]
　我是一边对露娜大人有所愧疚，一边去帮尤希的。我既然知道这一点的话，就应该在这个场合下抓住要领来回答。
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="我是一边对露娜大人有所愧疚，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 191)']
[cm]
　可是，我知道自己做不到这点，甚至连避开露娜的视线都做不到。
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="可是，我知道自己做不到这点，"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3983.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 192)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
*__tsuki_read_192
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5107.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 193)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你怎么了」
*__tsuki_read_193
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你怎么了」"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_13"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3984.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 194)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「每天晚上，我们两人都会一起学习绘制服装设计图」
*__tsuki_read_194
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「每天晚上，我们"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_08.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3884.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 195)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这、这是我命令她来的！」
*__tsuki_read_195
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「这、这是我命令她"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5108.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 196)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我在和朝日说话。朝日，你继续」
*__tsuki_read_196
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我在和朝日说"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3985.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 197)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「因为晚上的学习会让我非常高兴，所以会持续到很晚，到了第二天就会变得很困。我也察觉到了，犯困那天的制作情况绝对会很差」
*__tsuki_read_197
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「因为晚上的学习"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3885.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 198)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是、是我不让她回去的！而且，朝日能恰当地分配好时间用来进行做衣服，本来朝日就没说过连晚上都要去做衣服吧？」
*__tsuki_read_198
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「是、是我不让她回"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5109.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 199)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「实际没有一点进展。对我来说，我只想知道朝日能否说自己之前是在信心十足地做衣服」
*__tsuki_read_199
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「实际没有一点"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5110.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 200)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「尤希，你如果在我和朝日说话的时候继续插嘴的话，我解雇朝日也在所不辞。我如果解雇朝日的话她就去不了学校了，这样好吗？」
*__tsuki_read_200
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「尤希，你如果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_03.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3886.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 201)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔……」
*__tsuki_read_201
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5111.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 202)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「然后，怎么样了朝日。你能问心无愧地对我说你已经为我竭尽全力了吗」
*__tsuki_read_202
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「然后，怎么样"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_12"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3986.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 203)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真是非常抱歉……」
*__tsuki_read_203
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「真是非常抱歉…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5112.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 204)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不是什么『真是非常抱歉』，我希望你能明确地回答我」
*__tsuki_read_204
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不是什么『真"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3987.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 205)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「尽管露娜大人说了进展缓慢，但是我还是怀着内疚的心情，去了她的房间」
*__tsuki_read_205
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「尽管露娜大人说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5113.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 206)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「而且这些服装设计图，是尤希为了和我竞争而画出来的吧？你为了打倒我，和尤希一起合作了吗」
*__tsuki_read_206
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「而且这些服装"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_13"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3988.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 207)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「就是这么一回事」
*__tsuki_read_207
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「就是这么一回事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 208)']
[cm]
　今天的设计比赛也是，在露娜大人参加之后，我最先想到的是尤希有没有受伤。
*__tsuki_read_208
[eval exp="global.QReader.arm()"]
[p page="今天的设计比赛也是，在露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 209)']
[cm]
　对露娜大人我无法辩解，也无言以对。
*__tsuki_read_209
[eval exp="global.QReader.arm()"]
[p page="对露娜大人我无法辩解，也无言"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5114.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 210)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼，看来已经很明确了。你对原本辅佐我的工作玩忽职守，比起我的事，你更优先选择了恋爱」
*__tsuki_read_210
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哼，看来已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 211)']
[cm]
　露娜大人列出了我的罪状，看来接下去就要审判我了。
*__tsuki_read_211
[eval exp="global.QReader.arm()"]
[p page="露娜大人列出了我的罪状，看来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5115.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 212)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，你在我这的工作干得很不错，但是这事关我的尊严问题，你今后不用再参加服装制作了」
*__tsuki_read_212
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，你在我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_07.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3887.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 213)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「怎么这样！」
*__tsuki_read_213
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「怎么这样！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 214)']
[cm]
　虽然尤希已经为我辩解了，但是这个决定无法改变，露娜大人正在气头上。
*__tsuki_read_214
[eval exp="global.QReader.arm()"]
[p page="虽然尤希已经为我辩解了，但是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5116.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 215)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「还有尤希，你也一样。我虽然少了朝日会很难过，不过之后的制作由我和凑以及瑞穗来做，你们就随便去画服装设计图好了」
*__tsuki_read_215
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「还有尤希，你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3888.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 216)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我想请你重新考虑一下！朝日做过那么过分的事吗？」
*__tsuki_read_216
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我想请你重新考虑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5117.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 217)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这是身为恋人的你给出的意见吗，这个场合下优先考虑的是作为总指挥的我的方针」
*__tsuki_read_217
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这是身为恋人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5118.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 218)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「话说，擅自和我的佣人交往的你，有和我堂堂正正论事的资格吗？虽然恋爱是自由的，但是一句招呼也不给我打，太随便过头了吧」
*__tsuki_read_218
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「话说，擅自和"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "1_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "1_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3889.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 219)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔……」
*__tsuki_read_219
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 220)']
[cm]
　说得很正确。先不论露娜大人认真到什么程度，尤希过去也劝诱过我。露娜大人已经站在可以与让梅尔家族正式交涉的立场上了。
*__tsuki_read_220
[eval exp="global.QReader.arm()"]
[p page="说得很正确。先不论露娜大人认"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5119.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 221)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「对凑和瑞穗正式说明的理由是……嘛，不能说啊。我就说你们两个人一起偷懒去玩耍好了」
*__tsuki_read_221
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「对凑和瑞穗正"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3890.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 222)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「都是因为我……朝日明明已经很认真地在做了……」
*__tsuki_read_222
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「都是因为我……朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"]], %["kind" => "actor", "id" => 2, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"], "avg")']
[eval exp='global.QActors.update(2, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 223)']
[cm]
　本来就很软弱的尤希，现在因为感觉到是自己的责任，后悔得脸都扭曲了。看到这一幕的露娜大人，嘴角微微上扬微笑着，跟尤希截然相反。
*__tsuki_read_223
[eval exp="global.QReader.arm()"]
[p page="本来就很软弱的尤希，现在因为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 224)']
[cm]
　然后，露娜大人向我们提出了一个意外的方案。
*__tsuki_read_224
[eval exp="global.QReader.arm()"]
[p page="然后，露娜大人向我们提出了一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5120.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 225)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「既然那么后悔，不如你们在一起再做一件衣服如何？」
*__tsuki_read_225
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「既然那么后悔"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_16"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3989.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 226)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
*__tsuki_read_226
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3891.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 227)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶？」
*__tsuki_read_227
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 228)']
[cm]
　我和尤希都没有理解露娜大人所说的话，愣在了那里，再做一件？衣服？
*__tsuki_read_228
[eval exp="global.QReader.arm()"]
[p page="我和尤希都没有理解露娜大人所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 229)']
[cm]
　露娜大人一脸嘲讽般的样子，然后这样继续说了下去。
*__tsuki_read_229
[eval exp="global.QReader.arm()"]
[p page="露娜大人一脸嘲讽般的样子，然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5121.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 230)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你们想和我一决胜负吧？那么就在十二月的时装展开始之前制作一件尤希设计的衣服给我看看」
*__tsuki_read_230
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你们想和我一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5122.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 231)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「当然，作为尤希仆从的萨莎也会回到你们那边。有朝日在，一共三个人，在时装展之前赶出来也不是那么难的事吧？但条件是你们不能离间我这边的人」
*__tsuki_read_231
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「当然，作为尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5123.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 232)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我看过菲利展的简介，上面并没有规定一个团队只能制作一件衣服上台。我虽然担心过时间上的问题，但是我这边就算没有你们，也能在十一月完成」
*__tsuki_read_232
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我看过菲利展"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5124.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 233)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛，本来只有我的服装会上舞台，但是如果你们来挑战，我这边也肯定会欣然接受挑战。我的衣服和尤希的衣服，让我们并肩登台亮相吧」
*__tsuki_read_233
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘛，本来只有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5125.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 234)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这可是你说的哦？到时候你的衣服做得不好，说不定还会出洋相的哦」
*__tsuki_read_234
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这可是你说的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 235)']
[cm]
　露娜大人在最后还发出了「啊哈哈哈哈」这种挑衅性的嘲笑，这个是……也就是说……
*__tsuki_read_235
[eval exp="global.QReader.arm()"]
[p page="露娜大人在最后还发出了「啊哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 236)']
[cm]
　在菲利展的舞台上，露娜大人给了尤希挑战她的机会吗？
*__tsuki_read_236
[eval exp="global.QReader.arm()"]
[p page="在菲利展的舞台上，露娜大人给"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_09"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3990.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 237)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这样好吗？」
*__tsuki_read_237
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这样好吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5126.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 238)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我单方面来说完全没有问题，如果有必要我会去和八千代商谈，在获奖的时候哪边获胜就让哪边去领奖好了，这样的话就能如尤希所愿，一清二楚地一决胜负了」
*__tsuki_read_238
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我单方面来说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 239)']
[cm]
　露娜大人的衣服是什么情况，我很清楚，完全没有敷衍了事的打算，我们这边必须要准备出非常优秀的作品才能够赢吧。
*__tsuki_read_239
[eval exp="global.QReader.arm()"]
[p page="露娜大人的衣服是什么情况，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 240)']
[cm]
　但是，如果考虑到近一段时间不会再有和露娜大人比试的机会，光是可以得到这个机会就已经有足够的理由去挑战了。
*__tsuki_read_240
[eval exp="global.QReader.arm()"]
[p page="但是，如果考虑到近一段时间不"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_10"]
[stopbgm]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3991.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 241)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我们去挑战吧……一起去做衣服吧！」
*__tsuki_read_241
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我们去挑战吧…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 242)']
[cm]
　我以尤希当然会去挑战为前提向她打气。
*__tsuki_read_242
[eval exp="global.QReader.arm()"]
[p page="我以尤希当然会去挑战为前提向"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 243)']
[cm]
　但是。
*__tsuki_read_243
[eval exp="global.QReader.arm()"]
[p page="但是。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm31.ogg"]
[eval exp='global.QReader.unit("本編/u09_02c", 244)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「…………」
*__tsuki_read_244
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 245)']
[cm]
　光是看到尤希用软弱不堪的眼神面朝地面，我就无法说出「去挑战露娜吧」。
*__tsuki_read_245
[eval exp="global.QReader.arm()"]
[p page="光是看到尤希用软弱不堪的眼神"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3992.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 246)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「尤希？」
*__tsuki_read_246
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「尤希？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_03.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3892.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 247)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我……」
*__tsuki_read_247
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 248)']
[cm]
　刚才，我已经看过尤希软弱的表情了，以及多次见过的那哭泣的脸庞。
*__tsuki_read_248
[eval exp="global.QReader.arm()"]
[p page="刚才，我已经看过尤希软弱的表"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 249)']
[cm]
　但是尤希的脸像现在这样子……如此胆怯我还是第一次见到。
*__tsuki_read_249
[eval exp="global.QReader.arm()"]
[p page="但是尤希的脸像现在这样子……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_02.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3893.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 250)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「如果……这次没能……赢的话……」
*__tsuki_read_250
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「如果……这次没能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "1_", "file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "1_", "file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3894.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 251)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「先不说那个……露娜的作品入选了最优秀奖，而我的作品连佳作都没有入围……」
*__tsuki_read_251
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「先不说那个……露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 252)']
[cm]
　那个既逞强又固执的尤希，现在连影子都看不到了。
*__tsuki_read_252
[eval exp="global.QReader.arm()"]
[p page="那个既逞强又固执的尤希，现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 253)']
[cm]
　在露娜大人面前……先不提这个，除了我和萨莎小姐之外，那个绝对不会在外人面前示弱的尤希，居然会在自己声明的对手露娜大人面前自暴自弃，把这种……不像样的姿态暴露出来。
*__tsuki_read_253
[eval exp="global.QReader.arm()"]
[p page="在露娜大人面前……先不提这个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 254)']
[cm]
　光是看到这个样子，我就已经感觉很痛苦了。
*__tsuki_read_254
[eval exp="global.QReader.arm()"]
[p page="光是看到这个样子，我就已经感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 255)']
[cm]
　仅仅一天的时间……要说这期间发生了什么变化的话，就只有和我交往这一件事了，这是尤希变得如此软弱的原因吗。
*__tsuki_read_255
[eval exp="global.QReader.arm()"]
[p page="仅仅一天的时间……要说这期间"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 256)']
[cm]
　我的存在，就只会让尤希变得软弱吗？
*__tsuki_read_256
[eval exp="global.QReader.arm()"]
[p page="我的存在，就只会让尤希变得软"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 257)']
[cm]
　我连鼓励尤希都做不到，对如此胆怯的少女做出鞭笞般的举动，无论是谁都做不到吧。
*__tsuki_read_257
[eval exp="global.QReader.arm()"]
[p page="我连鼓励尤希都做不到，对如此"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_12"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3993.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 258)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「尤希……」
*__tsuki_read_258
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「尤希……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 259)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「…………」
*__tsuki_read_259
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 260)']
[cm]
　连挑衅过尤希的露娜大人都无言以对了，她收回了嘲笑的面容，用想着什么的样子盯着尤希。
*__tsuki_read_260
[eval exp="global.QReader.arm()"]
[p page="连挑衅过尤希的露娜大人都无言"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 261)']
[cm]
　我虽然拼命地想着办法，但还是想不出对她有所帮助的话。
*__tsuki_read_261
[eval exp="global.QReader.arm()"]
[p page="我虽然拼命地想着办法，但还是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 262)']
[cm]
　这时候，应该有只有恋人才能做得到的事才对，但握住她的手和紧紧地抱住她，现在也无法做到。
*__tsuki_read_262
[eval exp="global.QReader.arm()"]
[p page="这时候，应该有只有恋人才能做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5127.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 263)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「……嘛啊，尤希是这种态度的话，也没有办法」
*__tsuki_read_263
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「……嘛啊，尤"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_16"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3994.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 264)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜大人？」
*__tsuki_read_264
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露、露娜大人？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 265)']
[cm]
　不行，被露娜大人拉住了。
*__tsuki_read_265
[eval exp="global.QReader.arm()"]
[p page="不行，被露娜大人拉住了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 266)']
[cm]
　在这之后我应该继续跟着露娜大人？还是说做好被责备的觉悟，跟着尤希？
*__tsuki_read_266
[eval exp="global.QReader.arm()"]
[p page="在这之后我应该继续跟着露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 267)']
[cm]
　各种各样的担心在我的脑海中翻来覆去，比起解决掉这些，还是应该在此之前——
*__tsuki_read_267
[eval exp="global.QReader.arm()"]
[p page="各种各样的担心在我的脑海中翻"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5128.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 268)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，给我跪下，趴在地上」
*__tsuki_read_268
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，给我跪"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 269)']
[cm]
　——露娜大人又抛出了一个非常意外的提案。
*__tsuki_read_269
[eval exp="global.QReader.arm()"]
[p page="——露娜大人又抛出了一个非常"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 270)']
[cm]
　不对，比起提案这种说法，不讲理应该更合适？还是说不合理？
*__tsuki_read_270
[eval exp="global.QReader.arm()"]
[p page="不对，比起提案这种说法，不讲"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5129.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 271)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，你没听见吗？给我跪下趴在地上，跪下趴在地上」
*__tsuki_read_271
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，你没听"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5130.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 272)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「跪——下——趴——在——地——上？」
*__tsuki_read_272
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「跪——下——"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se101.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/u09_02c", 273)']
[cm]
　露娜大人双臂交叉，用食指指着下方抽动着。
*__tsuki_read_273
[eval exp="global.QReader.arm()"]
[p page="露娜大人双臂交叉，用食指指着"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3995.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 274)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「为……什么要这样说？」
*__tsuki_read_274
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「为……什么要这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5131.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 275)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你不知道什么是跪下磕头？这是排在日本第二位的诚心实意的道歉方法，顺带一提，排在第一的叫切腹」
*__tsuki_read_275
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你不知道什么"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3996.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 276)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不……我知道做法是什么，但我现在为什么要做这个？」
*__tsuki_read_276
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不……我知道做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5132.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 277)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你承认了对我有所亏欠对吧，你以为光把你从制作人员中去掉就完了吗？本想让你们战胜我来抵消亏欠的，不过你们要拒绝的话，那也没有办法，老老实实地道歉吧」
*__tsuki_read_277
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你承认了对我"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3997.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 278)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不跪会怎么样？」
*__tsuki_read_278
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不跪会怎么样？"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se065.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"]], %["kind" => "actor", "id" => 2, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"], "avg")']
[eval exp='global.QActors.update(2, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5133.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 279)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「断头台」
*__tsuki_read_279
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「断头台」"]
[eval exp="global.QReader.after()"]
[playse storage="data9/効果音/se066.ogg" buf="2"]
[eval exp='global.QReader.unit("本編/u09_02c", 280)']
[cm]
　露娜大人把头一横，做了一个砍头的动作，也就是说辞退。
*__tsuki_read_280
[eval exp="global.QReader.arm()"]
[p page="露娜大人把头一横，做了一个砍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 281)']
[cm]
　在尤希的面前……在刚刚交往没多久的恋人面前做这种事……但是。
*__tsuki_read_281
[eval exp="global.QReader.arm()"]
[p page="在尤希的面前……在刚刚交往没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 282)']
[cm]
　我无法反抗，我在自己的恋人面前双膝跪地、双手撑地。看到这一幕的尤希，眼睛睁得好圆。
*__tsuki_read_282
[eval exp="global.QReader.arm()"]
[p page="我无法反抗，我在自己的恋人面"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3895.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 283)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「什……你让我的恋人做什么！？」
*__tsuki_read_283
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「什……你让我的恋"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/gravel_65.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg12a.png", "y" => "0", "time" => "500", "move" => "linear"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["show" => "false"]], %["kind" => "actor", "id" => 2, "props" => %["show" => "false"]]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg12a.png", "y" => "0", "time" => "500", "move" => "linear"])']
[eval exp='global.QActors.update(1, %["show" => "false"], "avg")']
[eval exp='global.QActors.update(2, %["show" => "false"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[faceimg file="朝日/ASA_F_5_0_03"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3998.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 284)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人，真是万分抱歉」
*__tsuki_read_284
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人，真是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 285)']
[cm]
　我让自己的额头贴近地面，几乎要擦在上面了。
*__tsuki_read_285
[eval exp="global.QReader.arm()"]
[p page="我让自己的额头贴近地面，几乎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "08", "show" => "true", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"]], %["kind" => "actor", "id" => 2, "props" => %["file4" => "1_", "file5" => "07", "show" => "true", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "08", "show" => "true", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"], "avg")']
[eval exp='global.QActors.update(2, %["file4" => "1_", "file5" => "07", "show" => "true", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5134.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 286)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「给我好好地把额头贴在地上」
*__tsuki_read_286
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「给我好好地把"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_03"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3999.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 287)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真是……万分抱歉」
*__tsuki_read_287
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「真是……万分抱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3896.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 288)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「在做什么……你在让她做些什么的说！？」
*__tsuki_read_288
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「在做什么……你在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 289)']
[cm]
　尤希似乎相当焦躁，连「做些什么的说」都说出来了，莫非在生气？
*__tsuki_read_289
[eval exp="global.QReader.arm()"]
[p page="尤希似乎相当焦躁，连「做些什"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["y" => "820", "time" => "500", "move" => "linear"]]], [])']
[eval exp='global.QActors.update(1, %["y" => "820", "time" => "500", "move" => "linear"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5135.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 290)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼」
*__tsuki_read_290
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哼」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:振動,value1:0,value2:30")']
[playse storage="data5/効果音/se002.ogg" buf="1" loop="2"]
[eval exp='global.QReader.unit("本編/u09_02c", 291)']
[cm]
　但是露娜大人无视尤希的声音，坐在了正跪下的我的背上，那只手还啪啪啪地拍打着我的屁股。
*__tsuki_read_291
[eval exp="global.QReader.arm()"]
[p page="但是露娜大人无视尤希的声音，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_07.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3897.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 292)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「……哈啊啊啊」
*__tsuki_read_292
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「……哈啊啊啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 293)']
[cm]
　这过于刺激的景象都让我听到了尤希张口结舌的惊讶声，我想我看到自己的恋人做了这种事也一样会吃惊的。
*__tsuki_read_293
[eval exp="global.QReader.arm()"]
[p page="这过于刺激的景象都让我听到了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5136.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 294)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼，怎么了？你对我自家的调教有什么不满吗？朝日是我的所有物。不对，她现在已经犯了错，应该叫『宠物』吗？嗯，让我揉下胸部」
*__tsuki_read_294
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哼，怎么了？"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se102.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/u09_02c", 295)']
[cm]
　真是非常抱歉，露娜大人，那个是胸垫。
*__tsuki_read_295
[eval exp="global.QReader.arm()"]
[p page="真是非常抱歉，露娜大人，那个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["motion" => "傇傞傇傞塱媣", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(2, %["motion" => "傇傞傇傞塱媣", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3898.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 296)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「干、干干、干、干什么……你，让我的恋人……我爱着的人……！干了什么……你让我的恋人干了些什么的说！？」
*__tsuki_read_296
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「干、干干、干、干"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["motion" => "0"]]], [])']
[eval exp='global.QActors.update(2, %["motion" => "0"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 297)']
[cm]
　尤希颤抖着身体，像用那颤栗的声音来阻止露娜大人。
*__tsuki_read_297
[eval exp="global.QReader.arm()"]
[p page="尤希颤抖着身体，像用那颤栗的"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se102.ogg" buf="1"]
[playse storage="data5/効果音/se002.ogg" buf="2" loop="2"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"]], %["kind" => "actor", "id" => 2, "props" => %["motion" => "0"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"], "avg")']
[eval exp='global.QActors.update(2, %["motion" => "0"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 298)']
[cm]
　但是露娜大人熟视无睹，非但如此，她还随意地想打我的屁股就打屁股，想揉假胸就揉假胸。
*__tsuki_read_298
[eval exp="global.QReader.arm()"]
[p page="但是露娜大人熟视无睹，非但如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5137.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 299)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？说起来朝日现在是尤希的男友呢。尤希，你男人是我的宠物。过来过来朝日，快给我认错。打屁屁哦」
*__tsuki_read_299
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？说起来朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5138.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 300)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊哈哈哈哈，真爽啊！朝日，我想骑马了。就这样背着我，然后四肢着地爬吧」
*__tsuki_read_300
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊哈哈哈哈，"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_03"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4000.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 301)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我明白了」
*__tsuki_read_301
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我明白了」"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["y" => "780", "time" => "500", "move" => "linear", "movepow" => "50"]]], [])']
[eval exp='global.QActors.update(1, %["y" => "780", "time" => "500", "move" => "linear", "movepow" => "50"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 302)']
[cm]
　我立起四肢，变成了露娜大人所要求的马。
*__tsuki_read_302
[eval exp="global.QReader.arm()"]
[p page="我立起四肢，变成了露娜大人所"]
[eval exp="global.QReader.after()"]
[playse storage="data9/効果音/se02_52.ogg" buf="1"]
[playse storage="data9/効果音/神輿（みこし）_01.ogg" buf="2" vol="200"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["motion" => "忋壓塱媣", "file5" => "09", "speed" => "50", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["motion" => "忋壓塱媣", "file5" => "09", "speed" => "50", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5139.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 303)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「快看，斯雷、雷普、尼尔！斯雷、雷普、尼尔！（注：斯雷普尼尔，Sleipnir，是北欧神话中奥丁的座骑，一匹有八只脚的神骏天马）」
*__tsuki_read_303
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「快看，斯雷、"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "1_", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "1_", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3899.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 304)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔咕咕咕咕咕咕咕……！」
*__tsuki_read_304
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「唔咕咕咕咕咕咕咕"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["motion" => "0"]]], [])']
[eval exp='global.QActors.update(1, %["motion" => "0"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 305)']
[cm]
　尤希脸上显露出与我接吻时天使般面容截然不同的表情。那样子活脱脱是印度佛教里血泪忿怒相的不动明王阿遮罗曩他。
*__tsuki_read_305
[eval exp="global.QReader.arm()"]
[p page="尤希脸上显露出与我接吻时天使"]
[eval exp="global.QReader.after()"]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_09.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3900.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 306)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不可原谅……那个人，和我互相接吻……是我最喜欢的人……是夸赞我的设计很棒的人……居然把那个人……当成马……坐在屁股下面……！」
*__tsuki_read_306
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「不可原谅……那个"]
[eval exp="global.QReader.after()"]
[font size="36:36"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3901.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 307)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我绝对……不会原谅！」
*__tsuki_read_307
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我绝对……不会原"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5140.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 308)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，怎么了？原希尔？原谅希尔？我没有听清楚啊。朝日，那孩子究竟是因为什么才那么生气啊？」
*__tsuki_read_308
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，怎么了？"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4001.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 309)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这个是因为……她喜欢我才会生气的……」
*__tsuki_read_309
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这个是因为……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5141.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 310)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我没有问你和你爱人的无聊事，你的洞是堵住了吗」
*__tsuki_read_310
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我没有问你和"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se103.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/u09_02c", 311)']
[cm]
　露娜大人的手指插入了我的耳洞。
*__tsuki_read_311
[eval exp="global.QReader.arm()"]
[p page="露娜大人的手指插入了我的耳洞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:振動,value1:5,value2:0")']
[font size="24:48"]
[faceimg file="朝日/ASA_F_5_0_33"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4002.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 312)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「　吓  」
*__tsuki_read_312
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「　吓  」"]
[eval exp="global.QReader.after()"]
[font size="48:48"]
[stopbgm]
[playse storage="data5/効果音/se029.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["motion" => "嬃偒", "file5" => "15", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_15.png"]]], [])']
[eval exp='global.QActors.update(2, %["motion" => "嬃偒", "file5" => "15", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_0_15.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3902.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 313)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「的说——！？」
*__tsuki_read_313
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「的说——！？」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5142.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 314)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「好，就这样回教室吧，朝日就这样载着我四脚着地爬回去」
*__tsuki_read_314
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「好，就这样回"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_13"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4003.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 315)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我明白了，露娜大人」
*__tsuki_read_315
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我明白了，露娜"]
[eval exp="global.QReader.after()"]
[playbgm storage="data1/音楽/bgm33.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "1_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "1_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3903.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 316)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「够、够了……！」
*__tsuki_read_316
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「够、够了……！」"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se131.ogg" buf="1"]
[faceimg file="朝日/ASA_F_5_0_15"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4004.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 317)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈！露娜大人危险，快逃！」
*__tsuki_read_317
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈！露娜大人危"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5143.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 318)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哇」
*__tsuki_read_318
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哇」"]
[eval exp="global.QReader.after()"]
[font size="29:29"]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:振動,value1:30,value2:30")']
[playse storage="data5/効果音/se023.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "x" => "103", "y" => "740", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_07.png"]], %["kind" => "actor", "id" => 2, "props" => %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "1_", "file4" => "1_", "file5" => "15", "x" => "640", "time" => "100", "move" => "linear", "movepow" => "50", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_15.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "x" => "103", "y" => "740", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_07.png"], "avg")']
[eval exp='global.QActors.update(2, %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "1_", "file4" => "1_", "file5" => "15", "x" => "640", "time" => "100", "move" => "linear", "movepow" => "50", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_15.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3904.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 319)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「真是不可原谅的说！」
*__tsuki_read_319
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「真是不可原谅的说"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.unit("本編/u09_02c", 320)']
[cm]
　千钧一发之际！尤希伸出双手冲了过来。在快要撞到露娜大人之前，露娜大人从我身上跳了下来，慌忙地离开了我的背。
*__tsuki_read_320
[eval exp="global.QReader.arm()"]
[p page="千钧一发之际！尤希伸出双手冲"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 321)']
[cm]
　但是我们都想错了。因为尤希并不是要撞倒露娜大人。
*__tsuki_read_321
[eval exp="global.QReader.arm()"]
[p page="但是我们都想错了。因为尤希并"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"]], %["kind" => "actor", "id" => 2, "props" => %["file2" => "L_", "file4" => "0_", "file5" => "13", "pri" => "560", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_0_13.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"], "avg")']
[eval exp='global.QActors.update(2, %["file2" => "L_", "file4" => "0_", "file5" => "13", "pri" => "560", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_0_13.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:振動,value1:5,value2:0")']
[playse storage="data5/効果音/se217.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3905.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 322)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我的……我的、恋人……！」
*__tsuki_read_322
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我的……我的、恋"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 323)']
[cm]
　伸出双手是为了抱紧我，她用胳膊缠住我的脖子，用柔软的脸颊蹭着我。
*__tsuki_read_323
[eval exp="global.QReader.arm()"]
[p page="伸出双手是为了抱紧我，她用胳"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 324)']
[cm]
　她纤细的手抚摸着我的后脑。终于，在充分地感受到我对她的爱后，尤希不舍地移开脸颊。
*__tsuki_read_324
[eval exp="global.QReader.arm()"]
[p page="她纤细的手抚摸着我的后脑。终"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "1_", "file5" => "06", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_1_06.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "1_", "file5" => "06", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_1_06.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3906.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 325)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「请不要，再做这种事了……不对，我不会再允许了。我会试着从露娜那里保护你……！」
*__tsuki_read_325
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「请不要，再做这种"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se125.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"]], %["kind" => "actor", "id" => 2, "props" => %["file5" => "05", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_1_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"], "avg")']
[eval exp='global.QActors.update(2, %["file5" => "05", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_1_05.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 326)']
[cm]
　那双眼睛突然一闪，然后盯住了她的对手。视线前方的露娜大人，用清爽的表情轻轻地掸着灰尘。
*__tsuki_read_326
[eval exp="global.QReader.arm()"]
[p page="那双眼睛突然一闪，然后盯住了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "effect/廤拞慄1"], "render" => false], %["kind" => "actor", "id" => 2, "props" => %["file4" => "0_", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_0_05.png"]]], [])']
[layopt layer=11 page=fore visible=false]
[eval exp='global.QActors.update(2, %["file4" => "0_", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3907.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 327)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「露娜……刚才的那场比赛，我接受了！我会准备我最优秀的设计以及朝日最杰出的纸样，在菲利展上让你见识见识最完美的衣服的！」
*__tsuki_read_327
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「露娜……刚才的那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"]], %["kind" => "actor", "id" => 2, "props" => %["file4" => "1_", "file5" => "09", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_1_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"], "avg")']
[eval exp='global.QActors.update(2, %["file4" => "1_", "file5" => "09", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_1_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3908.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 328)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「你就尽力做好我的后台工作，然后龟缩在角落里惭愧地红着脸坐在那就行了！笨——蛋 笨——蛋！」
*__tsuki_read_328
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「你就尽力做好我的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "none"], "render" => false]], [])']
[layopt layer=11 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 329)']
[cm]
　完全恢复往常的尤希，即使激动起来，手臂也是很温柔的，而且还强有力地抱紧了我。
*__tsuki_read_329
[eval exp="global.QReader.arm()"]
[p page="完全恢复往常的尤希，即使激动"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "05", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_1_05.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "05", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_1_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3909.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 330)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「只要是为了我所爱的人，我不会惧怕任何东西！我不会输给你的！」
*__tsuki_read_330
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「只要是为了我所爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 331)']
[cm]
　尤希得到了名为「爱」的全新力量。
*__tsuki_read_331
[eval exp="global.QReader.arm()"]
[p page="尤希得到了名为「爱」的全新力"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 332)']
[cm]
　虽然这话由日本人说出来实在有点羞人，但从她口中说出却不可思议坚毅。那美丽的金发和碧瞳中，有着慑人心魄的引力。
*__tsuki_read_332
[eval exp="global.QReader.arm()"]
[p page="虽然这话由日本人说出来实在有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 333)']
[cm]
　为了自尊而战的公主大人，变成了和深爱着我而共同战斗的骑士公主。那是同时具备「自尊」和「爱」并拥有强大的守护力量的公主。
*__tsuki_read_333
[eval exp="global.QReader.arm()"]
[p page="为了自尊而战的公主大人，变成"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5144.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 334)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼，那好啊。不过你要记住，我也没有要输掉的打算」
*__tsuki_read_334
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哼，那好啊。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5145.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 335)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「如果我的衣服在万分之一的几率下获得了比尤希的衣服更差的评价，那个时候我就把朝日送给你，你对自己的女仆想做什么都可以」
*__tsuki_read_335
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「如果我的衣服"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["x" => "390"]], %["kind" => "actor", "id" => 2, "props" => %["file2" => "S_", "x" => "890", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["x" => "390"], "avg")']
[eval exp='global.QActors.update(2, %["file2" => "S_", "x" => "890", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj3910.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 336)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这可是你说过的！女子一言为定，可以吧！？」
*__tsuki_read_336
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「这可是你说过的！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 337)']
[cm]
　虽然没有那样的日语，不过尤希的意思确确实实传达到了。这股灵魂的火热之劲，正是日本武士本身。
*__tsuki_read_337
[eval exp="global.QReader.arm()"]
[p page="虽然没有那样的日语，不过尤希"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se143.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5146.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 338)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「刚才的话我会当成宣战公告来接受的，从今天开始我和尤希就进入战争状态了」
*__tsuki_read_338
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「刚才的话我会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5147.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 339)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，虽然从立场上来看，你变成了我的敌人，不过你必须要照顾我最起码的生活，所以我们相互在该退让的地方就要退让」
*__tsuki_read_339
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，虽然从"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5148.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 340)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我们目前的关系和现状保持不变，然后朝日除了照顾我以外的家务都免掉，这样可以吗？」
*__tsuki_read_340
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我们目前的关"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_07"]
[stopbgm]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4005.ogg")']
[eval exp='global.QReader.unit("本編/u09_02c", 341)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的，真是万分感谢，温柔的露娜大人」
*__tsuki_read_341
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好的，真是万分"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun5149.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 342)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……还有，希望你在别人面前不要把『尤希尔大人』的称呼给忘了。那么我先回去了」
*__tsuki_read_342
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊……还有，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:振動,value1:5,value2:0")']
[playse storage="data5/効果音/se207.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file2" => "L_", "file3" => "1_", "file4" => "0_", "file5" => "18", "x" => "640", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_l_1_0_18.png"]]], [])']
[eval exp='global.QActors.update(2, %["file2" => "L_", "file3" => "1_", "file4" => "0_", "file5" => "18", "x" => "640", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_l_1_0_18.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 343)']
[cm]
　露娜大人刚走，尤希马上就盖住了我的嘴唇。
*__tsuki_read_343
[eval exp="global.QReader.arm()"]
[p page="露娜大人刚走，尤希马上就盖住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "1_", "file5" => "10", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_1_10.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "1_", "file5" => "10", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_1_1_10.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u09_02c", 344)']
[cm]
　这是我在人生中和恋人的第二次接吻。
*__tsuki_read_344
[eval exp="global.QReader.arm()"]
[p page="这是我在人生中和恋人的第二次"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u09_02c", 345)']
[cm]
　我们在这个地方互相拥抱了一会儿，在回到教室之前又接了一次吻。最后的接吻虽然也只是互相触碰嘴唇，不过这次嘴唇重合的时间比前面几次都要长。
*__tsuki_read_345
[eval exp="global.QReader.arm()"]
[p page="我们在这个地方互相拥抱了一会"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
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
[jump storage="scenario/本編/u09_02d.ks" target="*MAIN"]
