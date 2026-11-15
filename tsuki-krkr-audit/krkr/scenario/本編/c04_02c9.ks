; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/c04_02c9", 0)']
[scenetitle arg="\"IN  THE  WC\"|\"4月上旬\""]
[eval exp='global.SceneName = "IN  THE  WC"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/c04_02c9")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/c04_02c9"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/c04_02d.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg14a.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg14a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm22.ogg"]
[eval exp='global.QReader.unit("本編/c04_02c9", 0)']
[cm]
　我现在，站在人生的十字路口上。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="我现在，站在人生的十字路口上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 1)']
[cm]
　露娜大人不在身边。本来时刻都必须在她身边的我，现在却离开教室而单独行动着。这是有原因的。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="露娜大人不在身边。本来时刻都"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se811.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/c04_02c9", 2)']
[cm]
　我想去厕所……！
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="我想去厕所……！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 3)']
[cm]
　为什么说这是人生的十字路口呢，因为这是女校。虽然我想过不会到那种地步吧，但教室所在的楼层确实只有女厕所。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="为什么说这是人生的十字路口呢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 4)']
[cm]
　虽然去教员室估计会有男厕所，但以这姿态进去很危险。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="虽然去教员室估计会有男厕所，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 5)']
[cm]
　虽说可以的话，我是尽可能想去找个没什么人去的男厕所，可实际上现在时间已经迫在眉睫了。量尺寸之前就已经有一波大浪袭来，让我都要哭出来了。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="虽说可以的话，我是尽可能想去"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 6)']
[cm]
　要是现在开始在各个楼层寻找，结果怎么都找不到的话……又或者，在别的楼层，有更多女性的话……
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="要是现在开始在各个楼层寻找，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 7)']
[cm]
　在教室里，露娜大人她们还在等我一起回家，总之不管是时间方面还是身体状况方面，都快到极限了。
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="在教室里，露娜大人她们还在等"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 8)']
[cm]
　现在这层楼的厕所谁都不在……呜、呜呜呜呜……！
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="现在这层楼的厕所谁都不在……"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se711.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/c04_02c9", 9)']
[cm]
　只能丢车保帅了。我一边践踏着自己做为男性的尊严一边迈步进入了女厕所。
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="只能丢车保帅了。我一边践踏着"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/ASA03A"], "render" => false]], [%["fade" => "rule:500:wipe_14:$00"]])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/asa03a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[playbgm storage="data1/音楽/bgm23.ogg"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y010006.ogg")']
[eval exp='global.QReader.unit("本編/c04_02c9", 10)']
[cm]
[font size=20 color=0xffffff]【女学生A】[resetfont][r]「这个学校的厕所真漂亮啊。不愧是新建的，而且还很豪华哦」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【女学生A】「这个学校的厕所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y020007.ogg")']
[eval exp='global.QReader.unit("本編/c04_02c9", 11)']
[cm]
[font size=20 color=0xffffff]【女学生B】[resetfont][r]「这个学校的建筑，江里口金属也参加了吧？真厉害呢，我们成松重工集团也分到了工程」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【女学生B】「这个学校的建筑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y010007.ogg")']
[eval exp='global.QReader.unit("本編/c04_02c9", 12)']
[cm]
[font size=20 color=0xffffff]【女学生A】[resetfont][r]「这么一想就觉得用起来更顺手了呢，哦呵呵」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【女学生A】「这么一想就觉得"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se811.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/c04_02c9", 13)']
[cm]
　为什么会变成这样……！
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="为什么会变成这样……！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 14)']
[cm]
　进来的时候就只有我一个人。但当我把单间门关上之后，马上就有人接踵而来，两边的单间也都有人了，在洗手台边的两个女学生也闲聊得非常开心。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="进来的时候就只有我一个人。但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 15)']
[cm]
　呜呜呜……虽说这里是密室，只要沉浸在自己的世界里就可以了，但这个地方已经不只是让人觉得待着尴尬的程度了。用一句话来说就是害羞。
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="呜呜呜……虽说这里是密室，只"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 16)']
[cm]
　明明是男的……却在女厕所……而且，要是在这里露馅的话……
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="明明是男的……却在女厕所……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 17)']
[cm]
　出去的时候要怎么办。女孩子是要擦一下的吧？即便是假装，弄出点声响会比较好吧。啊啊怎么办啊，脸好烫，已经什么都不知道了。
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="出去的时候要怎么办。女孩子是"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/c04_02c9", 18)']
[cm]
　我想赶紧解决完早点出去……拜托了大家，请留我一个人在这里吧。
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="我想赶紧解决完早点出去……拜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y010008.ogg")']
[eval exp='global.QReader.unit("本編/c04_02c9", 19)']
[cm]
[font size=20 color=0xffffff]【女学生A】[resetfont][r]「哈，话说回来，好累啊。那个樱小路怎么回事，稍稍有那么点钱和才能就一副高人一等的样子么？」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【女学生A】「哈，话说回来，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 20)']
[cm]
　嗯？
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="嗯？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y020008.ogg")']
[eval exp='global.QReader.unit("本編/c04_02c9", 21)']
[cm]
[font size=20 color=0xffffff]【女学生B】[resetfont][r]「真是的。明明人家在跟她打招呼却一点都不热情，连一句寒暄都不会说吗？还是说是不打算与我们友好相处么？」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【女学生B】「真是的。明明人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y010009.ogg")']
[eval exp='global.QReader.unit("本編/c04_02c9", 22)']
[cm]
[font size=20 color=0xffffff]【女学生A】[resetfont][r]「哈～啊，不知道我的父亲能不能再努力一下，把那骄傲自大的樱小路家收作部下呢。嘛，即便是那样，我也可以和她友好相处哦？」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【女学生A】「哈～啊，不知道"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y020009.ogg")']
[eval exp='global.QReader.unit("本編/c04_02c9", 23)']
[cm]
[font size=20 color=0xffffff]【女学生B】[resetfont][r]「不愧是江里口同学，真是温柔啊。也请和我友好相处吧，这三年间请多多指教了呢」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【女学生B】「不愧是江里口同"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/ASA03B"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/asa03b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.unit("本編/c04_02c9", 24)']
[cm]
　…………
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="…………"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 25)']
[cm]
　那声音，是在教室里最先和露娜大人打招呼的……
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="那声音，是在教室里最先和露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 26)']
[cm]
　这种事不管在哪个世界都有，本来我觉得并不需要特别去在意。但是，如此明显的嫉妒，就有些考验我的忍耐力了。
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="这种事不管在哪个世界都有，本"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 27)']
[cm]
　要是冲着自己来的话倒无所谓，但对象如果是自己所仰慕的人的话，原来会这么让人难过啊……
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="要是冲着自己来的话倒无所谓，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y040001.ogg")']
[eval exp='global.QReader.unit("本編/c04_02c9", 28)']
[cm]
[font size=20 color=0xffffff]【女学生D】[resetfont][r]「话说，那少白头算什么嘛。还有那皮肤，很像个幽灵吧？眼睛又红，像个兔子似的！」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【女学生D】「话说，那少白头"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y050001.ogg")']
[eval exp='global.QReader.unit("本編/c04_02c9", 29)']
[cm]
[font size=20 color=0xffffff]【女学生E】[resetfont][r]「感觉好像没朋友哦？像是那种把周围都用自己人填满的感觉？一个人逞什么强嘛，啊哈哈」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【女学生E】「感觉好像没朋友"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 30)']
[cm]
　…………
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="…………"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 31)']
[cm]
　露娜大人……我，没有办法说出自己能保护您这样的大话。
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="露娜大人……我，没有办法说出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 32)']
[cm]
　但是，我发誓我很喜欢露娜大人。只要在您的身边，我一定是您的伙伴。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="但是，我发誓我很喜欢露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 33)']
[cm]
　真想尽快见到露娜大人，现在不是害羞的时候了，赶紧回去吧。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="真想尽快见到露娜大人，现在不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y040002.ogg")']
[eval exp='global.QReader.unit("本編/c04_02c9", 34)']
[cm]
[font size=20 color=0xffffff]【女学生D】[resetfont][r]「但是那个佣人真是不妙啊，那么高的素质是怎么回事，简直像是偶像啊，那孩子绝对很受欢迎。男人就喜欢那种言听计从的类型嘛，我要是男人的话都想侵犯她了」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【女学生D】「但是那个佣人真"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y050002.ogg")']
[eval exp='global.QReader.unit("本編/c04_02c9", 35)']
[cm]
[font size=20 color=0xffffff]【女学生E】[resetfont][r]「啊，那种才糟糕吧。越是那种外表纯洁的人，内在才越像婊子啊。绝对是个把男人们吃干抹净的肉食系，20人对她来说是小菜一碟吧。如果她不是腹黑而是原装处女的话，那我实在是差的太远，干脆别做女人了」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【女学生E】「啊，那种才糟糕"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 36)']
[cm]
　…………
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="…………"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 37)']
[cm]
　那个，对不起，我是处女。不如说，我根本不想失去自己的处女，一生都不想。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="那个，对不起，我是处女。不如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 38)']
[cm]
　但是请放心，我是男的，本来就不在女性社会之中，所以跟你们没什么女性阶级差距啦。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="但是请放心，我是男的，本来就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 39)']
[cm]
　…………
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="…………"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 40)']
[cm]
　呼……好想回到露娜大人的身边……
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="呼……好想回到露娜大人的身边"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0382.ogg")']
[eval exp='global.QReader.unit("本編/c04_02c9", 41)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日在吗？要让我等到什么时候，已经过了20分钟了哦。算了，我就在这儿等你！」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日在吗？要"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se812.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/c04_02c9", 42)']
[cm]
　哇啊啊啊啊啊，本人来了！
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="哇啊啊啊啊啊，本人来了！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c04_02c9", 43)']
[cm]
　果然暂时还不想见面！总觉得你在身旁会很不好意思！
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="果然暂时还不想见面！总觉得你"]
[eval exp="global.QReader.after()"]
[stopbgm]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "motion/僔儍僢僞ー廲", "rep0" => "bg/EC01"], "render" => false]], [%["fade" => "cut", "wait" => "click:2000"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "none"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["file" => "none"], "render" => false], %["kind" => "image", "id" => 4, "props" => %["file" => "none", "rep0" => "none"], "render" => false]], [%["fade" => "catch"]])']
[eval exp='global.QImages.update(1, %["file" => "none"])']
[layopt layer=12 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/c04_02d.ks" target="*MAIN"]
