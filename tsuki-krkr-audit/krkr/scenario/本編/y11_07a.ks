; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/y11_07a", 0)']
[scenetitle arg="\"稻草专职\"|\"11月下旬\""]
[eval exp='global.SceneName = "稻草专职"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/y11_07a")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/y11_07a"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/y11_08a.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30f.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30f.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm10.ogg"]
[eval exp='global.QReader.unit("本編/y11_07a", 0)']
[cm]
　两周之后，工作和生活终于安定下来了。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="两周之后，工作和生活终于安定"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 1)']
[cm]
　开始总是给我发短信的东京的大家知道我们一切顺利后似乎很安心，晚上的回复短信狂潮也安定了下来。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="开始总是给我发短信的东京的大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 2)']
[cm]
　名波小姐似乎是因为凑发过短信的缘故，满是杀意的短信再也没有出现过。即使哪天回到东京，估计也不太会出现刚见面头上就挨一刀的情况了。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="名波小姐似乎是因为凑发过短信"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 3)']
[cm]
　但是，出现了另外的问题。我只是穿着围裙，作为一个普通的男的在勤奋工作而已……男性粉丝却在不断増加……
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="但是，出现了另外的问题。我只"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:300:wipe_06:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg22f.png"], "render" => true]], [%["fade" => "rule:300:wipe_06:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg22f.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 4)']
[cm]
　今天是星期天。我和凑都不上班，两人一起出门买东西。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="今天是星期天。我和凑都不上班"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 5)']
[cm]
　凑买内衣的时候，我在外面走廊上等待着……一个路过的男人，似乎是发现了什么似的回过头来。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="凑买内衣的时候，我在外面走廊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x036001.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 6)']
[cm]
[font size=20 color=0xffffff]【青年男性】[resetfont][r]「那、那个……你，现在在干什么？如果你有空的话，和我……」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="【青年男性】「那、那个……你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 7)']
[cm]
　这已经是第25个人了……我差不多也快受够这些了。虽然在东京被搭话很让我为难，到这里居然变本加厉……
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="这已经是第25个人了……我差"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_11"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1587.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 8)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，不好意思，我有伴了。而且，我是男的」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，不好意思，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x036002.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 9)']
[cm]
[font size=20 color=0xffffff]【青年男性】[resetfont][r]「抱、抱歉，我打个招呼而已。你是来我们食堂的人吧？小游，大妈是这么称呼你的吧」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【青年男性】「抱、抱歉，我打"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:縦衝撃")']
[playse storage="data5/効果音/se135.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/y11_07a", 10)']
[cm]
　诶诶……我明明是男的。明知道我是男的还向我搭话……
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="诶诶……我明明是男的。明知道"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x036003.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 11)']
[cm]
[font size=20 color=0xffffff]【青年男性】[resetfont][r]「在我们大学已经成话题人物了，你。虽然也有人知道你是男的，但是你实在太漂亮了……」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【青年男性】「在我们大学已经"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_17"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1588.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 12)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱抱抱抱歉，我还有别的事情要办……」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「抱抱抱抱歉，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x036004.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 13)']
[cm]
[font size=20 color=0xffffff]【青年男性】[resetfont][r]「啊，等等……是，是不是男的让我确认一下！我这样就能死心了！」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【青年男性】「啊，等等……是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:300:wipe_01:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30f.png"], "render" => true]], [%["fade" => "rule:300:wipe_01:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30f.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 14)']
[cm]
　我跑出那里，然后从别的路走回来。光买个东西都这么费力……真是让人头疼。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="我跑出那里，然后从别的路走回"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg22f.png"], "render" => true]], [%["fade" => "anime:1500:アニメーション/シャッター昼_縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg22f.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.unit("本編/y11_07a", 15)']
[cm]
　但是回家的时候，情况更加恶化了。在我前面走的三个人突然回过头来，露出像是发现猎物一样的表情。
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="但是回家的时候，情况更加恶化"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x106008.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 16)']
[cm]
[font size=20 color=0xffffff]【男学生A】[resetfont][r]「大藏！大藏在这里！果然是住在这附近啊！」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【男学生A】「大藏！大藏在这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x106009.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 17)']
[cm]
[font size=20 color=0xffffff]【男学生B】[resetfont][r]「和我说几句话吧！在食堂第一次见到你的，那一天、那个时间、那个地方！」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【男学生B】「和我说几句话吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x116008.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 18)']
[cm]
[font size=20 color=0xffffff]【男学生C】[resetfont][r]「啊，跑了！喂，等一下啊啊啊啊！」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【男学生C】「啊，跑了！喂，"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_09"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1589.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 19)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我说过了我是男的！就算抓到我，也不会发生什么有意思的事情的！」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我说过了我是男"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_01:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30f.png"], "render" => true]], [%["fade" => "rule:500:wipe_01:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30f.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 20)']
[cm]
　自古以来的确有男宠之类的存在，还有boy's love，这种也是有的……
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="自古以来的确有男宠之类的存在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 21)']
[cm]
　我看上去就这样，让别人有这种想法也无可奈何。但这应该只是一部分人的性质而已吧……
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="我看上去就这样，让别人有这种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 22)']
[cm]
　……如果长了胡子他们就该放弃了吧。我这时候真心想给里想奈打电话，让她帮我弄一个能粘贴的胡子。
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="……如果长了胡子他们就该放弃"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg22f.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$00", "wait" => "click:500"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg22f.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.unit("本編/y11_07a", 23)']
[cm]
　凑买完内衣以后，好像还要买些东西。她发了条短信，似乎还要一个小时。
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="凑买完内衣以后，好像还要买些"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 24)']
[cm]
　如果提前汇合，可能会连累凑。刚才一被别人发现就得跑开，真的感觉有些累了。
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="如果提前汇合，可能会连累凑。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 25)']
[cm]
　凑曾经无视过大量的情书，工厂的人已经死心了。这件事干得不错。
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="凑曾经无视过大量的情书，工厂"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 26)']
[cm]
　商业街的人都站在凑的一边，即使一个人走也不会有男的去骚扰她……也就是说，危机重重的只有我而已。
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="商业街的人都站在凑的一边，即"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 27)']
[cm]
　虽然说过会守护凑，但现在的我真想做被守护的那个。不，不能说这种丧气话……断然拒绝的话，一定会让他们明白的。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="虽然说过会守护凑，但现在的我"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_09"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1590.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 28)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……所以就是这么回事，你怎么想？」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……所以就是这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 29)']
[cm]
　我躲在角落的阴影里，向着电话那边的妹妹问道。期待从她那里可以得到一些真知灼见。
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="我躲在角落的阴影里，向着电话"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6008.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 30)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「哥哥在男人里很受欢迎，那是以前开始就有的了……不过穿回男人的服装都这样，还是有些意外」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「哥哥在男人里"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6009.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 31)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「我能想到的，只是你一直在穿女装的过程中不断增加了自己的色相……嘛，辛苦你了」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「我能想到的，"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_11"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1591.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 32)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「说、说什么辛苦……我希望你能帮我增加点男子气概」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「说、说什么辛苦"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_04"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6010.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 33)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「不要。你在那里越是待不下去，就越是可能哭着回东京来」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「不要。你在那"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_12"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6011.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 34)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「虽然我抽时间去你那里也是可以的，但我也很忙。我很高兴你打电话来找我帮忙」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「虽然我抽时间"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_11"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6012.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 35)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「哥哥还是会向我求助，我真的很高兴。我可以确定自己还没有被忘掉」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「哥哥还是会向"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1592.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 36)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「绝对不会忘的，不要担心。虽然现在和你相距很远……」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「绝对不会忘的，"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6013.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 37)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「……你不要就这样走掉。我简直想在你身上装个GPS信号发射器了」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「……你不要就"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1593.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 38)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「没关系，我哪里都不会去，也绝对不会不给你打电话」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「没关系，我哪里"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6014.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 39)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「我也是，一直都希望能为你做些什么事。不能就这么轻易就把哥哥让出去了」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「我也是，一直"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_19"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6015.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 40)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「因为我是个兄控」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「因为我是个兄"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1594.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 41)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……作为我的妹妹，我也是一直都在想念里想奈你的」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……作为我的"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6016.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 42)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「……好羡慕小凑。从小就喜欢哥哥你，现在能独占你。完全就是一个现充」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「……好羡慕小"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_06"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6017.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 43)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「唉，算了，如果太纠缠你，你就真的会逃掉的」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「唉，算了，如"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6018.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 44)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「即使没有长胡子，穿上西服戴上方框眼镜就好了嘛。要我送过来吗？」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「即使没有长胡"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1595.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 45)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不用……虽然这话说出来不太好意思。只要把现状况告诉里想奈，就很安心了」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不用……虽然这"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6019.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 46)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「原来哥哥受到男性欢迎觉得困扰，只是发个牢骚而已。下次说些让我也高兴的话题吧」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「原来哥哥受到"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1596.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 47)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，我最喜欢里想奈了，你能接电话，真的太谢谢你了」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，我最喜欢里"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_12"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6020.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 48)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「……我马上开电话留言，你把刚才那句话再说一遍吧。你妹妹是很单纯的」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「……我马上开"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res6021.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 49)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「哥哥大人，请多多保重。代我向小凑也问声好」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「哥哥大人，请"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se649b.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/y11_07a", 50)']
[cm]
　向我提出了一个意外的请求……虽然很想再说一遍，但让我突然再说一遍实在是难为情。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="向我提出了一个意外的请求……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136001.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 51)']
[cm]
[font size=20 color=0xffffff]【穿西服的男性】[resetfont][r]「那个……电话打完了吗？能占用下你的时间吗」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【穿西服的男性】「那个……电"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 52)']
[cm]
　又有人找我搭话了……怎么向他赔罪，才能轻易让我从这里逃跑呢……
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="又有人找我搭话了……怎么向他"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1597.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 53)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱歉，我是男的……」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「抱歉，我是男的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136002.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 54)']
[cm]
[font size=20 color=0xffffff]【穿西服的男性】[resetfont][r]「……诶诶？这、这可真是……厉害啊，简直和女孩子一样。呀呀，真的是让我大吃一惊」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【穿西服的男性】「……诶诶？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 55)']
[cm]
　咦……似乎不是一般来搭讪的人，看着我的目光也没有诡异的热情。
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="咦……似乎不是一般来搭讪的人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136003.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 56)']
[cm]
[font size=20 color=0xffffff]【穿西服的男性】[resetfont][r]「啊啊，忘了自我介绍了……我是在大阪开女仆咖啡店的，叫广桥。你听说过吗？女仆咖啡店」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【穿西服的男性】「啊啊，忘了"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1598.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 57)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「女仆咖啡店……吗？那里的店长，找我有什么事吗……？」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「女仆咖啡店……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136004.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 58)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「呃，这个嘛……嘛，你的话就算是男的也没关系啦。你这么漂亮，店里的孩子应该会很高兴的」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【广桥】「呃，这个嘛……嘛，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136005.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 59)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「我的店最近走了一个主力孩子，有些缺人手。真的想要一个能填补空缺的好材料」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【广桥】「我的店最近走了一个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136006.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 60)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「然后，我的老家在这里，最近不就听说这里来了两个大美女吗？就是她们了，于是这么决定后就过来了」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【广桥】「然后，我的老家在这"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1599.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 61)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈啊……但是，我是个男的而已啊……」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈啊……但是，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136007.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 62)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「不，有这般身材和容貌真的没问题，我给你拍板保证。而且条件应该也不差……差不多是这样」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【广桥】「不，有这般身材和容"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 63)']
[cm]
　广桥先生给我看了看单子，每周上班五天，一天最长8小时，平均月收入……比大学的食堂要高出5万。
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="广桥先生给我看了看单子，每周"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 64)']
[cm]
　虽然乘车要花不少时间，但是工作内容不算辛苦……这样的话，还能多赚点钱给凑的父亲寄过去。
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="虽然乘车要花不少时间，但是工"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136008.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 65)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「我的店待遇也算不错，而且还有明文规定的，完全不会有猥琐的事情」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【广桥】「我的店待遇也算不错"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 66)']
[cm]
　……还没有和凑商量，因此没法决定。条件真的很好，只是……
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="……还没有和凑商量，因此没法"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1600.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 67)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个……我现在的工作，是商会为我安排来的。所以，让我找他们确认一下」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那个……我现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136009.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 68)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「嗯，我也觉得有很多事情需要考虑的，所以我不勉强你。但我觉得你要是来我们店的话，一定会很有人气的」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【广桥】「嗯，我也觉得有很多"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136010.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 69)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「而且其实是个男孩子，那不是太经典了吗？刚才就被人到处追赶，简直就像偶像。真是物以稀为贵啊」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【广桥】「而且其实是个男孩子"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 70)']
[cm]
　与其说他能说会道，不如说他有些夸夸其谈了……他只是把想到的话直白地说出来而已，我觉得是个信得过的人。
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="与其说他能说会道，不如说他有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136011.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 71)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「那我就此告辞了，这件事请你考虑一下。我期待你的佳音」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="【广桥】「那我就此告辞了，这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 72)']
[cm]
　广桥先生把介绍我工作内容的单子给我以后，走入了商业街的人潮中。我把资料小心放进包里，打算和凑商量一下这件事。
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="广桥先生把介绍我工作内容的单"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg21a.png"], "render" => true]], [%["fade" => "anime:500:アニメーション/シャッター昼_縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg21a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm11.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "2_", "file4" => "1_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "2_", "file4" => "1_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_01.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.unit("本編/y11_07a", 73)']
[cm]
　和凑回到家中汇合后，我把被女仆咖啡店的人相中的事情告诉了凑。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="和凑回到家中汇合后，我把被女"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1601.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 74)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「就是这么一回事……我觉得这真的不错。我查了一下店铺的介绍，虽然是私人经营但还算不错」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「就是这么一回事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 75)']
[cm]
　凑仔细看完单子后，抬起头望着我。
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="凑仔细看完单子后，抬起头望着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6847.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 76)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……我也想干这个，行吗？这个工作」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……我也想干这"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1602.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 77)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……大概没问题吧。我觉得大概广桥先生他本来就打算挖我和凑你才来的」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……大概没问"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6848.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 78)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这样吗？为、为什么啊……因为小游你在这里大受好评吗？」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这样吗？为、为"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1603.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 79)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑也是深受好评啊」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑也是深受好评"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 80)']
[cm]
　虽然广桥先生知道我们在大众中的评价这事很偶然……但如果不是缘分，事情也不会这样。
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="虽然广桥先生知道我们在大众中"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1604.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 81)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那我问一下能不能两个人一起工作……只是在这之前，得向商会的会长打声招呼」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那我问一下能不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "1_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "1_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6849.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 82)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「没错，两周就放弃实在是太早了……我明白了，我给他打电话」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「没错，两周就放"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 83)']
[cm]
　凑拿出手机，按照商会会长给的名片上的号码打了过去。
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="凑拿出手机，按照商会会长给的"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6850.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 84)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……喂，我是柳之濑。啊，是，我有一个不情之请……」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……喂，我是柳"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 85)']
[cm]
　凑说明了被别人相中的事，问他能不能这时候换工作。然后……
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="凑说明了被别人相中的事，问他"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6851.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 86)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊……这、这样啊。真的太感谢你了」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊……这、这样"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_07"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6852.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 87)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶……？原来还有这么一回事吗。不不，这我不敢当」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶……？原来还"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_04"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6853.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 88)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「真的是太感谢了。嗯，父亲那里我会转达的，不好意思」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「真的是太感谢了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 89)']
[cm]
　凑挂了电话，像是安心了一样按着胸口……然后，嘻嘻一笑。
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="凑挂了电话，像是安心了一样按"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "2_", "file4" => "0_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "2_", "file4" => "0_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6854.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 90)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「虽然给我介绍了工作，但会长一直都觉得让我在工厂里工作是大材小用了」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「虽然给我介绍了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6855.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 91)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「本来还给我争取在彦根城导游的工作。但是，既然已经找到了更好的工作，那就是锦上添花了」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「本来还给我争取"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1605.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 92)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「太好了……那，接下来轮到我了。等一下」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「太好了……那，"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se640.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 93)']
[cm]
　我按着广桥先生给的那张单子的号码打了过去。嘟嘟响了几声以后……
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="我按着广桥先生给的那张单子的"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se642.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136012.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 94)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「喂，我是广桥」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="【广桥】「喂，我是广桥」"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1606.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 95)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……你，你好。我是之前见过面的大藏」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……你，你好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136013.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 96)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「啊，是刚才的孩子啊。从电话里听就觉得印象很不一般啊，很有男子气概啊。啊，本来就是男孩子啊」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="【广桥】「啊，是刚才的孩子啊"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1607.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 97)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊哈哈……被说成像个男的，我也是很高兴」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊哈哈……被说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136014.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 98)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「这样啊，在那里工作还是需要相当的觉悟啊，果然还是太勉强了吗」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="【广桥】「这样啊，在那里工作"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_09"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1608.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 99)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不，不……如果可以的话，请务必让我在那里工作。我，还有另一个人也是……」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不，不……如果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136015.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 100)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「……你觉得那个孩子可爱吗？作为一个女仆店员会有人气吗？」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="【广桥】「……你觉得那个孩子"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1609.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 101)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，非常可爱……其实，她就是我的恋人」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，非常可爱…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136016.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 102)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「哦哦……这可真是。呀，前所未见啊。本来是男孩子的女仆，和恋人在一起工作」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【广桥】「哦哦……这可真是。"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1610.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 103)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那，那……也就是说……」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那，那……也就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136017.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 104)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「两人一起完全没问题啊，帮大忙了。我一开始就是为了挖两个大美女而来的」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="【广桥】「两人一起完全没问题"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136018.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 105)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「……那个？难道说你的恋人，是叫柳之濑的孩子吗？」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="【广桥】「……那个？难道说你"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1611.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 106)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，叫柳之濑凑。我叫大藏游星」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，叫柳之濑凑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136019.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 107)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「哈啊，果然啊。居然是这么一回事……柳之濑运输的女儿，是出了名的漂亮啊。能来我们这里简直太好了」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【广桥】「哈啊，果然啊。居然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 108)']
[cm]
　凑在这里居然这么有名啊……只是她没有自知之明罢了。我都怀疑自己能否被这样的人喜欢上。
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="凑在这里居然这么有名啊……只"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136020.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 109)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「大藏君，你那个，有没有假名啊。因为要当女仆，你要从事的是女性的工作」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="【广桥】「大藏君，你那个，有"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1612.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 110)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……那个，早就决定好了」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……那个，早"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136021.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 111)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「是吗？真周到。那就明天来吧，我上午就会回店里的」
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="【广桥】「是吗？真周到。那就"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_08"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1613.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 112)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是，请多多关照！」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「是，请多多关照"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136022.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 113)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「啊，我忘了。我们这里有制服，如果现在开始订做还得需要一段时间」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="【广桥】「啊，我忘了。我们这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136023.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 114)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「虽然可以从我们女仆那里借衣服，但我想的是你们俩的制服可以换个花样……可是这个样式也还没决定好。啊，怎么办好呢」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="【广桥】「虽然可以从我们女仆"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 115)']
[cm]
　这完全是走一步算一步……不如说，根本就没想到我和凑两个人当天就决定跳槽过去了吧。
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="这完全是走一步算一步……不如"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1614.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 116)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，对了……我们这里有女仆装，可以穿它工作吗？」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，对了……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136024.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 117)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「诶，这样吗？咦，也就是说是有经验的老手咯……？难怪给人这种感觉啊」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="【广桥】「诶，这样吗？咦，也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 118)']
[cm]
　其实只是伺候大小姐的工作而已……但这话从某种意义而言，比女仆咖啡店的还要正式了。
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="其实只是伺候大小姐的工作而已"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x136025.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 119)']
[cm]
[font size=20 color=0xffffff]【广桥】[resetfont][r]「我明白了，上班时能带来就最好不过了。当然不是一定要带，最好是能带来」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="【广桥】「我明白了，上班时能"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se649b.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "2_", "file4" => "1_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "2_", "file4" => "1_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6856.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 120)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……怎、怎样？虽然听刚才说过了，还是想知道个大概」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……怎、怎样？"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1615.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 121)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，没问题。可以带我们的女仆装过去。因为穿习惯了，所以刚刚好」
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，没问题。可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6857.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 122)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊啊，这个啊。露娜估计是预计到这点，所以给我们的吧」
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊啊，这个啊。"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1616.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 123)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「应该绝对没有预想到这回事」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「应该绝对没有预"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6858.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 124)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「也是啊。这一定是露娜为了我们同居生活考虑的结果啦，谢谢你露娜。我的女仆装大受小游的好评，基本一周会穿一次」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「也是啊。这一定"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[faceimg file="大蔵遊星/ASA_F_6_1_13"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1617.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 125)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「为了不纯洁的目的而使用，真的很对不起露娜大人。不对，我一次都没有说过让她穿这种话」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「为了不纯洁的目"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1618.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 126)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑只是因为刚好手头有，所以穿了这件，原本是当作普通的换洗衣服的。真的非常抱歉，善良温柔的露娜大人」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑只是因为刚好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "6_", "file4" => "0_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "6_", "file4" => "0_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6859.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 127)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这家伙还是一如既往地对露娜忠义有加啊。喂看过来，我又穿上了。合身吗？」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这家伙还是一如"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1619.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 128)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯」
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯」"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se137.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6860.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 129)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「对我的女仆装的感想只有一个字！」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「对我的女仆装的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6861.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 130)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那怎么说，既然对我的感想只有一个字，小游穿上会怎么样啊。你赶紧也去换上吧」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「那怎么说，既然"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_16"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1620.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 131)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶……为什么我明明称赞很合身了都还要纠缠不清啊」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶……为什么我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "03", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "03", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6862.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 132)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呀，只是想见见好久不见的朝日罢了」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呀，只是想见见"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_02"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1621.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 133)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「现在在你眼前的就是朝日啊，现在就见见吧。你好，我是朝日，最喜欢的朝日是元旦的朝日」
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「现在在你眼前的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6863.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 134)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「你不就是小游吗。首先发型就不对，另外朝日更加直率，不会用那种像露娜一样的口吻说话」
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「你不就是小游吗"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_10"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1622.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 135)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不要这么说。露娜大人说话更加亲切，你这么看不起露娜我可是会生气的」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不要这么说。露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6864.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 136)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我才生气了呢，你在自己的女朋友面前怎么叫别的女人大人啊。如果一定要称呼露娜为大人的话，现在就赶紧变成朝日再来，你这混蛋」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我才生气了呢，"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_09"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1623.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 137)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「行，为了露娜大人，我换个衣服也没事。因为我无论如何都无法直呼露娜大人的名字」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「行，为了露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 138)']
[cm]
　就这样，我被凑激将成功，顺着她的意思换了衣服，戴上了假发。
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="就这样，我被凑激将成功，顺着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg21c.png"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "6_", "file4" => "0_", "file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_02.png"]]], [%["fade" => "anime:1500:アニメーション/シャッター昼_縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg21c.png"])']
[eval exp='global.QActors.update(1, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "6_", "file4" => "0_", "file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_02.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6865.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 139)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「可爱」
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「可爱」"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4547.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 140)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是吗？因为好久没这样了，有些不适应」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是吗？因为好久"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6866.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 141)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不，完全就是比我可爱啦，你这混蛋」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「不，完全就是比"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 142)']
[cm]
　我已经成了出气包了。
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="我已经成了出气包了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6867.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 143)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，真是，为什么会这么可爱啊？哇啊，就算是作为女生的我，走上台阶看见你的时候都会赶紧跑到你下面的」
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊，真是，为什"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4548.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 144)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这可是犯罪哦？」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这可是犯罪哦？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6868.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 145)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「喂朝日，来这里。我想摸摸朝日」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「喂朝日，来这里"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4549.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 146)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我是游星啊」
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我是游星啊」"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se648.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_02"]
[eval exp='global.QReader.unit("本編/y11_07a", 147)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「…………」
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「…………」"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_05"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6869.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 148)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，喂露娜？你家出来的女仆是怎么回事啊，居然敢和我顶嘴。该不会你那里的女仆前辈没教育好吧。让八千代接电话，八千代」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊，喂露娜？你"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_10"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1624.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 149)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不要啊！」
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不要啊！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 150)']
[cm]
　其实我也想和露娜通话，赶紧换我啊！
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="其实我也想和露娜通话，赶紧换"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_03"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6870.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 151)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，山吹老师，好久不见。嗯，我是凑。呀，老师还是那么精神啊……诶？没教育好？你说的事情我怎么没听说过」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊，山吹老师，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 152)']
[cm]
　然后八千代真的来接电话了，反过来训得凑眼泪都快流了出来。
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="然后八千代真的来接电话了，反"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[faceimg file="朝日/ASA_F_5_0_00"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg21c.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg21c.png"])']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4550.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 153)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，我精神着呢。现在天气很冷，露娜大人也请多保重身体……嗯，嗯。非常感谢你，善良温柔的露娜大人。我和那时候在东京时一样，一点都没变」
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，我精神着呢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 154)']
[cm]
　然后换过来接听电话的我，和露娜久违地通了一次话。
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="然后换过来接听电话的我，和露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "6_", "file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "6_", "file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6871.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 155)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这可真的完全是朝日模式啊。哼，反正对露娜就是比对我温柔是吧」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这可真的完全是"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4551.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 156)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，凑吗？嗯，非常和睦，每天都很高兴，都开开心心地笑着」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，凑吗？嗯，"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_06"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4552.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 157)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「非常感谢。露娜大人能这么说，我就觉得生活非常幸福了。下次相会的时候，希望您一切安好。晚安，露娜大人」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「非常感谢。露娜"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se649b.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/y11_07a", 158)']
[cm]
　露娜大人担心着我和凑，对我们嘘寒问暖，真的非常温柔善良。
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="露娜大人担心着我和凑，对我们"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4553.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 159)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个，凑，露娜大人问我和你过得是否开心——」
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个，凑，露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6872.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 160)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呜呜、呜、呜呜～……露娜，露娜啊啊……她真的好善良啊」
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呜呜、呜、呜呜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 161)']
[cm]
　哇啊。
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="哇啊。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 162)']
[cm]
　容易被感动的凑突然就簌簌地流下了眼泪。这难道是真的哭了？
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="容易被感动的凑突然就簌簌地流"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "15", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_15.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "15", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_15.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6873.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 163)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「另外我也被小游的朝日式话语感动了……！我太喜欢小游了！而且也太喜欢朝日了！」
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「另外我也被小游"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4554.ogg")']
[eval exp='global.QReader.unit("本編/y11_07a", 164)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呃，嗯，谢谢。我也喜欢凑」
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呃，嗯，谢谢。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "16", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_16.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "16", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_16.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6874.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 165)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哇啊啊，刚才说那些话真的很抱歉！现在就想让朝日的小游开心！我、我，现在就抱你们俩！」
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哇啊啊，刚才说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:縦揺れ")']
[faceimg file="朝日/ASA_F_5_0_15"]
[playse storage="data5/効果音/se018.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4555.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_07a", 166)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哇啊」
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哇啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_07a", 167)']
[cm]
　我和朝日被推倒看。从气氛上来说很难拒绝，最近每天都这样真的没关系吗。
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="我和朝日被推倒看。从气氛上来"]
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
[jump storage="scenario/本編/y11_08a.ks" target="*MAIN"]
