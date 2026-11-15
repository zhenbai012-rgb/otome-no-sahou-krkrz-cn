; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/c04_03b", 0)']
[scenetitle arg="\"沐浴时光（续）\"|\"4月下旬\""]
[eval exp='global.SceneName = "沐浴时光（续）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/c04_03b")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/c04_03b"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/c04_03c.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30c.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playse storage="data5/効果音/se1010.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0540.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 0)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……（注：关于本章节的标题名称注释参考之前的章节《沐浴时光》）」
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈……（注：关"]
[eval exp="global.QReader.after()"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[playse storage="data5/効果音/se756.ogg" buf="2"]
[eval exp='global.QReader.unit("本編/c04_03b", 1)']
[cm]
　我的一天结束了，现在是沐浴时间。被温暖的热水所浸没，连灵魂都被治愈了。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="我的一天结束了，现在是沐浴时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 2)']
[cm]
　偷偷地在自己入浴的时候加了点入浴剂（自掏腰包）……沐浴真是太棒了。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="偷偷地在自己入浴的时候加了点"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/c04_03b", 3)']
[cm]
　哈啊。今天虽然肉体不怎么疲劳，但精神上受到了不小打击。果然集体生活时，维持人际关系是最难的。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="哈啊。今天虽然肉体不怎么疲劳"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 4)']
[cm]
　虽然无视是最好的方法，但被说坏话的并不是我自己，而是自己亲近的人，这使我的负面感情忍不住上涌。我还真是不成熟啊。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="虽然无视是最好的方法，但被说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 5)']
[cm]
　由于这个原因，整整一天我都心不在焉，但一入浴，内心凝结的芥蒂立刻在温暖的水中溶解了。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="由于这个原因，整整一天我都心"]
[eval exp="global.QReader.after()"]
[stopse buf="2"]
[eval exp='global.QReader.unit("本編/c04_03b", 6)']
[cm]
　明天就会忘记吧，一边抚摸着变得轻松的脑袋一边如此祈祷着。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="明天就会忘记吧，一边抚摸着变"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_5_0_00"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0396.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 7)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「朝日——」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「朝日——」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:振動")']
[playse storage="data5/効果音/se207.ogg" buf="1"]
[font size="29:29"]
[playse storage="data5/効果音/se108.ogg" buf="2"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0541.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 8)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「咦！」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「咦！」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.unit("本編/c04_03b", 9)']
[cm]
　凑在更衣室。我立刻把假发+毛巾穿上裹好，同时调整自己混乱的气息。
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="凑在更衣室。我立刻把假发+毛"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/3dtile"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "ev/ZZZ03C", "imgfilter" => "mono"], "render" => false]], [%["fade" => "anime:300:アニメーション/3dtile"]])']
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/zzz03c.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c04_03b", 10)']
[cm]
　明明在凑和瑞穂大人和我一同沐浴的第二天，我对她们说过「因为对自己没有信心，被他人看到身体会很害羞」之后，她们就再也没有来过了。时隔好久又来了啊。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="明明在凑和瑞穂大人和我一同沐"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "none", "imgfilter" => "none"], "render" => false]], [%["fade" => "anime:300:アニメーション/3dtile"]])']
[layopt layer=11 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopse buf="2"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/zzz03b.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/3dtile"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/zzz03b.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0397.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c04_03b", 11)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我想这个时候正是朝日沐浴的时间，于是我也来洗了。无论如何都想跟你两人单独谈谈……不行吗？」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我想这个时候正"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 12)']
[cm]
　虽然有确认的意思，但感觉她在说的同时也一直在行动。想必衣服已经脱掉了，完全是一副想要一起洗的样子啊。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="虽然有确认的意思，但感觉她在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0542.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 13)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「有话想说的话我会在房间里听，这样不行吗？」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「有话想说的话我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0398.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 14)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……虽然是喝茶时的那件事，但自己想说的事还没有完全整理好该怎么说。所以我想，在沐浴的时说的话，应该就不用刻意在意表达，都够完全说出来吧……」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……虽然是喝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0399.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 15)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「如果是朝日，因为当时也在场，不用说明应该也能明白，所以拜托了」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「如果是朝日，因"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 16)']
[cm]
　虽然考虑到自身的危险和伦理的问题，这时候应该拒绝，但凑如同小狗一般的声音，与自己心中所抱有的芥蒂互相作用，以猛烈的气势紧紧揪住了我的心。
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="虽然考虑到自身的危险和伦理的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 17)']
[cm]
　而且在之后，凑一直都保持着微笑。一想到她明明像现在这样心中不安却只字不提，我就……而且现在拒绝的话，只是想象一下凑之后回到房间时的心情，我心里就非常难受。
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="而且在之后，凑一直都保持着微"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0543.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 18)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「明白了……如果我可以的话，就让我来倾听凑大人的话吧」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「明白了……如果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 19)']
[cm]
　用毛巾紧紧包好自己的身体之后，我回应了她。与之前不同，假发我也准备好了，没有问题。
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="用毛巾紧紧包好自己的身体之后"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se854.ogg" buf="1"]
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/zzz03e.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/zzz03e.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0400.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c04_03b", 20)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「谢谢你，朝日。抱歉呢，我提了任性的要求」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「谢谢你，朝日。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 21)']
[cm]
「凑大人也请严严实实遮掩好」这种话很难说出口。所以只能尽可能把眼睛向下瞅，作为对凑的关照。
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="「凑大人也请严严实实遮掩好」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0401.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 22)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「虽然有时也会说给七爱听，但那孩子一旦遇到关系到我的事，有时就会向过激的方向钻牛角尖。今天的事就难以对她开口」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「虽然有时也会说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0402.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 23)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「而在这点上，朝日就是个很好的倾诉对象……现在又是单独两人，如果能让你更加放松不用顾虑身份的话，敬语也不需要说哟？」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「而在这点上，朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0544.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 24)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，措辞的话……非常抱歉，就请保持原样。绝不是不想与凑大人加深友情，但是……」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不，措辞的话…"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/c04_03b", 25)']
[cm]
　以平等的身份谈话的话，一不小心就会说出以前的措辞。
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="以平等的身份谈话的话，一不小"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0403.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 26)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「没事没事。因为是我硬要来跟说过不太喜欢让人看见身体的朝日一起来泡澡的嘛」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「没事没事。因为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0545.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 27)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「凑大人……看上去比平日要没精神。果然那时候，听到了龙造寺大人和圆城寺大人的话了吗？」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「凑大人……看上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0404.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 28)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……果然，听到别人说自己亲人的坏话还是觉得很讨厌呢，听到露娜坏话的时候也是这样……」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……果然，听"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 29)']
[cm]
　凑从小就是个无忧无虑的乐天派。对她而言，露出这样混合着苦闷的笑容本身就很少见。
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="凑从小就是个无忧无虑的乐天派"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0405.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 30)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「并不是希望她们道歉。但是，我是看着父亲每天都是抱着什么样的信念在工作的……然而，尽管不情愿，我也听说过，有很多人是完全不认同父亲的做法的」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「并不是希望她们"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0406.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 31)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「朝日，你也听说过我们公司的一两句坏话吧？」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「朝日，你也听说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 32)']
[cm]
　无法回答这个问题。既然对方已经认定了这个事实，那么简单的安慰式否定就没有任何意义。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="无法回答这个问题。既然对方已"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0546.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 33)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我认为这是没办法的。公司发展壮大，也就意味着要去抢夺别的公司的工作。会受到嫉妒和羡慕，不论哪个世界都是一样的」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我认为这是没办"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0407.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 34)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我明白的哦。虽然明白，但却无法像小时候一样去否定了。以前能非常单纯地认为『不是父亲的错！』，但现在考虑到对方也有自己的理由，就觉得这也是没办法的事了」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我明白的哦。虽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0408.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 35)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「明明不管发生了什么，不管有什么样的理由，家人都必须站在父亲这边才对。我真是不孝啊」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「明明不管发生了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 36)']
[cm]
　没有那样的事。我认识那个在儿时，得意洋洋地夸耀自己父亲的凑。而现在，我也不认为这份心意发生过丝毫改变。
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="没有那样的事。我认识那个在儿"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 37)']
[cm]
　但这个话却说不出口，所以我只能沉默，把头撇开。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="但这个话却说不出口，所以我只"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0409.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 38)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯——嘛，变得沮丧的理由并不仅仅是这个」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯——嘛，变得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0410.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 39)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「课程又难，与樱公馆的大家的差距越来越大，在教室里也交不到除樱公馆以外的朋友，理由之一就是现在我在说的老家的事。各种让人沮丧的事啊，这算是五月病吗」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「课程又难，与樱"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se757.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/c04_03b", 40)']
[cm]
　低下头的凑，把嘴浸没到水下。好像还在说些什么似的，噗噗地吐着泡泡。
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="低下头的凑，把嘴浸没到水下。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 41)']
[cm]
　对这样的凑，使其恢复精神的方法……正因为知道她以前的心情，所以我没有办法向她搭话吧。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="对这样的凑，使其恢复精神的方"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0547.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 42)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「游星大人……」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「游星大人……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0411.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 43)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶？」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶？」"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0548.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 44)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「游星大人，看到如此烦恼的凑大人的话，一定会来鼓励您的」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「游星大人，看到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0412.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 45)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶？诶诶？突、突然间说些什么啊，为什么会冒出小游的名字。朝日，明明平时都不怎么说小游的事」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶？诶诶？突、"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0549.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 46)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「凑大人，您的脸好红」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「凑大人，您的脸"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0413.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 47)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这、这是当然的嘛，提到自己喜欢的人肯定会脸红啊。什么嘛，好狡猾啊朝日。这么说的话，我，绝对会很开心的啊」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这、这是当然的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 48)']
[cm]
　仅仅是提到我的名字便能恢复精神，我很开心。看着慌慌张张的凑，我自然地露出了笑容。
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="仅仅是提到我的名字便能恢复精"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0414.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 49)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「但、但是，刚刚的话是为了给我打气才说的吧？等时隔许久再会时，看到烦恼缠身一肚子抱怨的我，小游不要说为我打气了，肯定会很失望吧」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「但、但是，刚刚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0550.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 50)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「没有这回事，烦恼自然会伴随着成长而增加，重要的是烦恼的出发点是什么，不是么？」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「没有这回事，烦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0551.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 51)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「凑大人并不仅只考虑自己，而是在思考着能让自己所处的一切环境也都向积极方向发展的方法」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「凑大人并不仅只"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0552.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 52)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「要怎么做才能让目之所及的所有人都获得幸福，听到这等伟大的烦恼，我认为游星大人是不会失望的」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「要怎么做才能让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0553.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 53)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「至少对我来说，听到凑大人的内心想法之后，感到非常幸福」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「至少对我来说，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0415.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 54)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「朝日真的很温柔呢」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「朝日真的很温柔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0554.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 55)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「要说温柔，凑大人也是一样的。先前您家庭的话题中，凑大人您说自己无法跟小时候一样，以单纯的心情站在父亲这边。但是成为大人的话，就会顾及到人际关系以及与其相关的事，这是理所当然的」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「要说温柔，凑大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0555.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 56)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不会觉得麻烦而半途而废，一直能为对方着想的心意我认为是非常可贵的。与谁都不在意自己的恐怖相比，有谁在关注着自己肯定要幸福得多」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不会觉得麻烦而"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0556.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 57)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「为了父亲着想而想要保持积极心态的凑大人的心灵出发点，我认为无论到了何时都有其纯粹而又纯真的部分哦」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「为了父亲着想而"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0416.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 58)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「是……吗？」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「是……吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0557.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 59)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是的。我之所以会这么想，是因为凑大人平常就已经将自己的开朗和温柔展现出来了」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是的。我之所以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0558.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 60)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「看到不管是家庭，还是朋友都想去珍惜的凑大人，我想游星大人会跟我一样很开心的」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「看到不管是家庭"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 61)']
[cm]
　我有如此断言的自信，因为游星大人就是我，自己不可能搞错自己的心意。
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="我有如此断言的自信，因为游星"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0417.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 62)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「朝日……真、真——真是的！把我夸得像个大好人一般啊。不要啦，会害羞的！啊哈哈，啊哈哈哈哈！」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「朝日……真、真"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0418.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 63)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「但是那个，那个啥啊？你说一直能为对方着想的心意很可贵，可我现在却一直想着小游的事哦？果然我是个不孝子呢，啊哈哈」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「但是那个，那个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0559.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 64)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但这样的话，被凑大人选为最重要的人的游星大人就会更加高兴了」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但这样的话，被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0419.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 65)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，是吗……他能这么认为就好了呢……嗯，果真如此我会很高兴」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊，是吗……他"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 66)']
[cm]
　是在想着我的事吗，凑的脸颊染上了红晕，陶醉地眯起了眼睛。那表情，是那样充满少女的情怀，让人根本联想不到过去她假小子的样子。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="是在想着我的事吗，凑的脸颊染"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 67)']
[cm]
　好可爱呀。凑真的，越发有女性气质，成长得越来越可爱了。
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="好可爱呀。凑真的，越发有女性"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0420.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 68)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「话说，那个、那个哦。朝日在说有关小游的事的时候，有着奇怪的说服力呢」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「话说，那个、那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0560.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 69)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0421.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 70)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这是为什么呢，听着朝日所说的会产生一种『啊，小游说不定也这么认为呢』的感觉呀。好厉害，真亏你能这么清楚小游的事呢」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这是为什么呢，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 71)']
[cm]
　因为我就是本人……
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="因为我就是本人……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0561.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 72)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那是因为？那个，在家里我们就相处得非常好，就跟今天的凑大人一样，多次被搭话」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那、那是因为？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0422.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 73)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊……话说，真的没关系吗？如此理解小游，也就是说果然朝日也是……喜欢小游的吧？不用顾虑我也行哦？」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊……话说，真"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0423.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 74)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「如果真是这样的话，每当我说喜欢小游的时候，朝日会很痛苦吧……」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「如果真是这样的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:横衝撃")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0562.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 75)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「没、没那回事！那个，是兄妹一般的感觉！对于只有姐妹的凑大人可能有点难以理解，但在兄妹之间是不会有恋爱这种感情的！」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「没、没那回事！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0424.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 76)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯？」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 77)']
[cm]
　凑大幅度地探过身子，相对的，虽然我想向后退去，但很不巧我所在的地方已经是最角落里了。
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="凑大幅度地探过身子，相对的，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0425.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 78)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「朝日，真是越看越有小游小时候的影子。嗯，跟我喜欢的人相似，刚才那温柔微笑的脸庞简直一模一样」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「朝日，真是越看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 79)']
[cm]
　唔，不行。太过接近的话，在伦理性上……就算是同性，也不会紧紧贴住肌肤的吧……
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="唔，不行。太过接近的话，在伦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0426.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 80)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0427.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 81)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊哈，要把无法见到小游的寂寞用朝日来排遣一下吗！那个那个，一次就好，让我紧紧抱一下可以吗？」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊哈，要把无法"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:振動,value0:1000,value1:20,value2:-20,value3:30")']
[playse storage="data5/効果音/se753.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_07:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[font size="36:36"]
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30c.png"], "render" => true]], [%["fade" => "rule:500:wipe_07:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30c.png"])']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0563.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c04_03b", 82)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不可以――！」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不可以――！」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0428.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 83)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哇！」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哇！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 84)']
[cm]
　我半转身站了起来。一面背对着凑，前面用毛巾完全遮掩住，用双手紧紧遮住胸部和两腿之间。
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="我半转身站了起来。一面背对着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 85)']
[cm]
　唔唔唔，屁股被凑看到了……超级害羞。
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="唔唔唔，屁股被凑看到了……超"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 86)']
[cm]
　但是，考虑到强行一起沐浴的凑的性格，就算言语上拒绝了，不知何时也会有她一边说着「让我抱抱」之类的话，一边飞扑过来的危险。
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="但是，考虑到强行一起沐浴的凑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa0564.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 87)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个！妨碍到您的兴致我很抱歉。但是那个，我并不是讨厌拥抱，只是泡的时间太长了！在泡晕过去之前我先失礼了！」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个！妨碍到您"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se797.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/c04_03b", 88)']
[cm]
　不给凑说话的时间，向着更衣室全力飞奔。因为有着被凑追上的危险，所以得飞速换衣。
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="不给凑说话的时间，向着更衣室"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se854.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/c04_03b", 89)']
[cm]
　再说凑已经从负面状态恢复过来了，就算被认为是个冷酷无情的人，现在自身的安全也是应该优先考虑的。飞奔至更衣室，慌慌张张把门关上。
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="再说凑已经从负面状态恢复过来"]
[eval exp="global.QReader.after()"]
[font size="29:29"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0429.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 90)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「喂——朝日——！」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「喂——朝日——"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.unit("本編/c04_03b", 91)']
[cm]
　结果没有慌张的必要。凑就这么泡在浴池里，一点动作也没有。她呼呼笑着挥着手，跟平时一样，露出让人觉得心情舒畅的笑容。
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="结果没有慌张的必要。凑就这么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0430.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 92)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「难得那么舒服的在泡澡，打扰到你真是抱歉啦！没事的哦，我对女性没有那种兴趣！」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「难得那么舒服的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min0431.ogg")']
[eval exp='global.QReader.unit("本編/c04_03b", 93)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘛，虽然有点心动就是了！后背实在太漂亮了！」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嘛，虽然有点心"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 94)']
[cm]
　我从更衣室探出头来，对她点了点头。凑好像还要再泡一会儿，在浴池里目送我离开。
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="我从更衣室探出头来，对她点了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_01:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg03d.png"], "render" => true]], [%["fade" => "rule:500:wipe_01:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg03d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c04_03b", 95)']
[cm]
　哈啊……凑能恢复精神是好事，但一起洗澡还真要命……
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="哈啊……凑能恢复精神是好事，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_03b", 96)']
[cm]
　今天回到房间就立刻睡吧。
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="今天回到房间就立刻睡吧。"]
[eval exp="global.QReader.after()"]
[stopbgm]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "motion/僔儍僢僞ー廲", "rep0" => "bg/EC02"], "render" => false]], [%["fade" => "cut", "wait" => "click:2000"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "none"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["file" => "none", "rep0" => "none"], "render" => false]], [%["fade" => "catch"]])']
[eval exp='global.QImages.update(1, %["file" => "none"])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/c04_03c.ks" target="*MAIN"]
