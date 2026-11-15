; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/h08_01b", 0)']
[scenetitle arg="\"游泳时的维纳斯\"|\"8月上旬\""]
[eval exp='global.SceneName = "游泳时的维纳斯"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/h08_01b")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/h08_01b"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/h08_02a.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30a.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm04.ogg"]
[eval exp='global.QReader.unit("本編/h08_01b", 0)']
[cm]
　之前大家一起去过的游泳池，瑞穗大人在同我们学习之前，已经预约了两小时的包场。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="之前大家一起去过的游泳池，瑞"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se_プールの環境音01.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/h08_01b", 1)']
[cm]
　第二次的泳装……虽说已经习惯了，不过被别人注视着果然很不好意思。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="第二次的泳装……虽说已经习惯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0374.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 2)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日，来这边。我来说明几个基本的Pose」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「朝日，来这边"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1556.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 3)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「Pose……的话，果然是偶像的那种？」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「Pose……的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0375.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 4)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「嗯，写真集之类的已经是常规内容的了，我想你应该看过吧」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「嗯，写真集之"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 5)']
[cm]
　瑞穗大人边说边在泳池旁坐了下来。说实话，我已经无法直视了。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="瑞穗大人边说边在泳池旁坐了下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 6)']
[cm]
　倒不如说在我们公馆里，没有人能够平静地直视穿泳装的姿态，其中瑞穗大人……
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="倒不如说在我们公馆里，没有人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0376.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 7)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「虽然……有些让人害羞，但这是偶像的基本。朝日等会也要做同样的动作哦」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「虽然……有些"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz05a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz05a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playse storage="data5/効果音/se_キラキラ.ogg" buf="2"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "effect/白加算"], "render" => false]], [])']
[layopt layer=11 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/MIZ05A", "x" => "400", "y" => "320", "scalex" => "200", "scaley" => "200"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore left=400 top=320]
[image layer=12 page=fore storage="data2/画像/ev/miz05a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 8)']
[cm]
　瑞穗大人咚地摆出女生的坐姿，面带微笑看着我。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="瑞穗大人咚地摆出女生的坐姿，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "none"], "render" => false], %["kind" => "image", "id" => 3, "props" => %["file" => "ev/MIZ05A", "x" => "1280", "y" => "600", "scalex" => "200", "scaley" => "200", "time" => "5000"], "render" => false]], [])']
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore left=1280 top=600]
[image layer=12 page=fore storage="data2/画像/ev/miz05a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopse buf="2"]
[eval exp='global.QReader.unit("本編/h08_01b", 9)']
[cm]
　实在是过于耀眼了，有那么一瞬间我连思考都停滞了。拥有不输于真正偶像的容貌，水边的维纳斯就在此处。
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="实在是过于耀眼了，有那么一瞬"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "none"], "render" => false]], [])']
[layopt layer=12 page=fore visible=false]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0377.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 10)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「这种视线上移的姿态是固有的……怎么样？」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「这种视线上移"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1557.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 11)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那个……那个……那个」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那、那个……那"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/h08_01b", 12)']
[cm]
　人在感动不已时难以开口，想赞赏也找不到足够的词汇。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="人在感动不已时难以开口，想赞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0378.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 13)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「我也是现学现卖……所以要是觉得奇怪的话，别笑话我哦」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「我也是现学现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1558.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 14)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不、不会。那个……比起我来，瑞穗更有偶像的天赋，就是那么的厉害」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不、不会。那个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0379.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 15)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「呵呵……谢谢，不对我用敬语」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「呵呵……谢谢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0380.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 16)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日也摆个同样的Pose看看？我们来研究怎么能看起来更可爱吧」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「朝日也摆个同"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 17)']
[cm]
　在可爱之前……我为了能穿泳装，还有很多被束缚的地方。
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="在可爱之前……我为了能穿泳装"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0381.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 18)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「这种角度怎么样呢……有些害羞啊，不过不挑战下的话……」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「这种角度怎么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 19)']
[cm]
　瑞穗大人一手拢着头发，然后咬住了发丝。我不敢直视她的双眼，将视线向下移去。
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="瑞穗大人一手拢着头发，然后咬"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 20)']
[cm]
　而视线所及之处，则是露娜大人认为能够挑起情欲的凸起。从下颌到雪白的丘陵之处的曲线，优美得让人叹为观止。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="而视线所及之处，则是露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1559.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 21)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔……唔……」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「唔……唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 22)']
[cm]
　怎么也抑制不住身体上的变化……就算强制压抑着，也疼得快要蹲下了。
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="怎么也抑制不住身体上的变化…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0382.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 23)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日也在意吗……？」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「朝日也在意吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 24)']
[cm]
　像是感受到了停在胸部的视线，瑞穗大人询问道。我条件反射般地移开了视线。
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="像是感受到了停在胸部的视线，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0383.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 25)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「不是那方面，那你指的是腰围吗。被尤希说了之后一直努力束腰，好不容易缩短了几厘米了哦」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「不是那方面，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1560.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 26)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……是、是。非常优美的曲线……不、不是，该怎么说好呢……」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊……是、是。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 27)']
[cm]
　一想到来这里的目的就无法移开视线，但一旦将视线放在瑞穗大人身上，就会被她女性的那部分给吸引过去。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="一想到来这里的目的就无法移开"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0384.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 28)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「我想尽可能地选些可爱的，但尺寸太少了……是不是有些普通呢？」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「我想尽可能地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1561.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 29)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「没、没有那回事。非常适合」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「没、没有那回事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0385.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 30)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「是吗？谢谢你……朝日也很可爱哦，非常地」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「是吗？谢谢你"]
[eval exp="global.QReader.after()"]
[stopbgm]
[playse storage="data5/効果音/se828.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/h08_01b", 31)']
[cm]
　看着和我亲密交谈的瑞穗大人，我的胸口也隐隐作痛起来。
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="看着和我亲密交谈的瑞穗大人，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 32)']
[cm]
　明明是挚友……可我却早已、深深地背叛了她……这样，真的好吗。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="明明是挚友……可我却早已、深"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 33)']
[cm]
　瑞穗大人让我看到如此没有防备的姿态，都是源于对我的信任。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="瑞穗大人让我看到如此没有防备"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 34)']
[cm]
　再者说……这是多不符合学生的体型啊，胸部居然这么大……
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="再者说……这是多不符合学生的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0386.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 35)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝……朝日？你的脸好像很红啊……」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「朝……朝日？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1562.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 36)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「对、对不起……我还没有适应这种场景……虽说大家都是女生，但还是会感到害羞」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「对、对不起……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0387.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 37)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「是吗？朝日明明很完美……不用那么害羞哦？」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「是吗？朝日明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 38)']
[cm]
　对话有些微妙地跑题了……瑞穗大人以为我对穿泳装感到害羞吗。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="对话有些微妙地跑题了……瑞穗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 39)']
[cm]
　实际上，无法言语的疼痛向我袭来时，还得尽量保持心平气和。在这里暴露的话我就只有死路一条了……
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="实际上，无法言语的疼痛向我袭"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0388.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 40)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「觉得热的话，还是到水里来比较好哦。我们一起进去吧」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「觉得热的话，"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/h08_01b", 41)']
[cm]
　瑞穗大人直起身子，向我伸出手。那一瞬间，她那被比基尼包裹着的胸部，像是要弹开般啪啪啪地摇晃着。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="瑞穗大人直起身子，向我伸出手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["file" => "ev/MIZ05B", "scalex" => "1", "scaley" => "1", "rotz" => "180"], "render" => false]], [%["fade" => "rule:500:wipe_08"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/miz05b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.deferEffect("motion:振動")']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "ev/MIZ05B", "x" => "800", "y" => "400", "scalex" => "200", "scaley" => "200", "rotx" => "0", "roty" => "0", "rotz" => "360", "time" => "300"], "render" => false]], [])']
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore left=800 top=400]
[image layer=11 page=fore storage="data2/画像/ev/miz05b.png"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0389.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 42)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「哎呀……！」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「哎呀……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:振動")']
[playse storage="data5/効果音/se135.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1563.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 43)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「（呀啊啊！）」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「（呀啊啊！）」"]
[eval exp="global.QReader.after()"]
[playbgm storage="data1/音楽/bgm20.ogg"]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "none"], "render" => false], %["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz05b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz05b.png"])']
[layopt layer=11 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 44)']
[cm]
　发出女生般的悲鸣太失礼了，总算是咽了回去。脑海中一片空白的我，死死地盯着睁开眼后的景色。
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="发出女生般的悲鸣太失礼了，总"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 45)']
[cm]
　居然，因为胸部过大导致比基尼脱落……无法想象。绷得太紧，包在里面富有弹力的胸部也会发生这种事情吗……
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="居然，因为胸部过大导致比基尼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz05c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz05c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0390.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 46)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「对、对不起……我没想到会这么突然脱落，明明系得很紧的……」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「对、对不起…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1564.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 47)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「没、没关系！请请、请不要在意……不、不对」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「没、没关系！请"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0391.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 48)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「怎、怎么办呢……朝日，能帮我打个结吗？我得这么捂着它」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「怎、怎么办呢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1565.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 49)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「看看……看、看……」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「看看……看、看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 50)']
[cm]
　看到了……这种话说不出口。穿着女式泳装的痛苦，早就飞到九霄云外了。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="看到了……这种话说不出口。穿"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 51)']
[cm]
　已经跨越了疼痛……只要度过这尴尬的窘境，就没有什么可怕的了。从各种方面来说，我迎来了最大的危机。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="已经跨越了疼痛……只要度过这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0392.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 52)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「怎、怎么了？怎么把身子弯得那么低……肚子疼吗？  」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「怎、怎么了？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1566.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 53)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「抱歉，麻烦稍微等会……唔唔……」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「抱歉，麻烦稍微"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 54)']
[cm]
　简直就是地狱之景……太悲惨了。映入视野的情色部位，深深地刻在了脑海里挥之不去。
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="简直就是地狱之景……太悲惨了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 55)']
[cm]
　忍耐住，我现在是小仓朝日。我是女生所以不会疼，不存在的东西就不会疼。
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="忍耐住，我现在是小仓朝日。我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 56)']
[cm]
　我是女生、女生、女生……女生！
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="我是女生、女生、女生……女生"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ")']
[playse storage="data5/効果音/se131.ogg" buf="1"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1567.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 57)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「瑞穗，请别不动，我马上给你重新系好」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「瑞穗，请别不动"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0393.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 58)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「拜、拜托了……虽然我想这么说，不过朝日，你的脸色好像很差。不用勉强，平静下来再来帮我吧」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「拜、拜托了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1568.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 59)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，必须尽快重新系好」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不，必须尽快重"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 60)']
[cm]
　自我催眠成功的我，使命感爆棚中。既然北斗小姐拜托我照顾好瑞穗大人，就不能说什么悲惨。
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="自我催眠成功的我，使命感爆棚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "anime:500:アニメーション/3drot"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 61)']
[cm]
　我绕到瑞穗大人的身后，握住泳装的松紧带后便闭上了双眼，开始重新系结。
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="我绕到瑞穗大人的身后，握住泳"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1569.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 62)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「蝴蝶结可以吧……我，很拿手的」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「蝴蝶结可以吧…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0394.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 63)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「嗯……再系紧些也没关系。不然，又会松开了」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「嗯……再系紧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1570.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 64)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是……这种程度就……」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是……这种"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se103.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [], [%["wait" => "click:500"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [], [%["wait" => "click:500"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:縦揺れ")']
[playse storage="data5/効果音/se138.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/h08_01b", 65)']
[cm]
　拉住泳装的松紧带，弹力间接地传了过来，这时我的理性已经出现了一丝崩裂。
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="拉住泳装的松紧带，弹力间接地"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/h08_01b", 66)']
[cm]
　只要和瑞穗大人在一起，我都会无意识地想起自己的性别。变得像个女生什么的，简直是痴人说梦。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="只要和瑞穗大人在一起，我都会"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QReader.unit("本編/h08_01b", 67)']
[cm]
　过度的紧张麻痹了我双手的触觉。我尽力活动着失去知觉的手指，总算是系好了蝴蝶结。
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="过度的紧张麻痹了我双手的触觉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz05a.png"], "render" => true]], [%["fade" => "anime:500:アニメーション/クリット"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz05a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm52.ogg"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0395.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 68)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「谢谢你，朝日。我想，这样的话就不会掉下来了」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「谢谢你，朝日"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1571.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 69)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不、不用谢……瑞穗，去海边的时候还是穿连衣裙比较好呢」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不、不用谢……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0396.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 70)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「本来在人多且不是特定的地方，我都不好意思穿泳装，有男性在的话就不用说了」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「本来在人多且"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 71)']
[cm]
　这么害羞的瑞穗大人，为了指导我的偶像心得而献身……我究竟做了什么啊。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="这么害羞的瑞穗大人，为了指导"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 72)']
[cm]
　说实在话……我是何等的幸福啊。不喜欢穿泳装的女生，这种男人不可能存在吧（破罐子破摔）。
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="说实在话……我是何等的幸福啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0397.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 73)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「那么，朝日也来试试。就算感受到他人的视线，也不要让表情僵硬……偶像必须时刻面带微笑」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「那么，朝日也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1572.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 74)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是……那么，容我失礼了，是这样吗」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是……那么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 75)']
[cm]
　在瑞穗大人的面前，我准备摆出同样的Pose……但是女生的坐姿，以我的身形来说过于困难了。
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="在瑞穗大人的面前，我准备摆出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0398.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 76)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「嘛……朝日的身体意外地很僵硬啊。今后每天和我一起做柔软体操吧」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「嘛……朝日的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0399.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 77)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「身体柔软些的话比较容易摆Pose，比较好哦，而且也不会容易受伤」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「身体柔软些的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1573.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 78)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「对不起，硬邦邦的……听说喝醋会对这种有所帮助，是真的吗」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「对不起，硬邦邦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0400.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 79)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「虽然饮醋有利于健康，不过并不会让身体直接变柔软哦，每天的积累很重要的」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「虽然饮醋有利"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0401.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 80)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「那么……事不宜迟，我们试着从基本的柔软体操开始吧。朝日，伸开双脚坐在那边」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「那么……事不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:縦衝撃")']
[playse storage="data5/効果音/se135.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1574.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 81)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「伸开双脚……！？」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「伸开双脚……！"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/h08_01b", 82)']
[cm]
　要是摆出那样的姿势，实在是……不管怎样，都已经是极限了吧。啊，我有点想哭了。
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="要是摆出那样的姿势，实在是…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0402.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 83)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「没关系啦，一点点地增加负重，不会让你觉得疼的」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「没关系啦，一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 84)']
[cm]
　看到泪眼婆娑的我，瑞穗大人完全误会了。虽然那样会很疼，但是暴露真身会更疼。
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="看到泪眼婆娑的我，瑞穗大人完"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_07:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30a.png"], "render" => true]], [%["fade" => "rule:500:wipe_07:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 85)']
[cm]
　突然间，瑞穗大人站起身来，走到我的身后，接着推着我，让我撑开了双脚，摆出了劈叉的姿势。可双脚只能撑开到120度。
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="突然间，瑞穗大人站起身来，走"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:振動")']
[playse storage="data5/効果音/se124.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1575.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 86)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「瑞、瑞穗……不行，再继续下去……不行了」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「瑞、瑞穗……不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0403.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 87)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「这还没有完全撑开呢……再试着加把劲吧。慢慢来」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「这还没有完全"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 88)']
[cm]
　瑞穗大人从我的身后，扶着我左右大腿的内侧慢慢地撑开了双腿。疼是当然的，不过这个姿势……
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="瑞穗大人从我的身后，扶着我左"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se103.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1576.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 89)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔……啊，碰到了……碰到了，瑞穗，胸部……」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「唔……啊，碰到"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0404.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 90)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「因为是伸展运动，没办法嘛。再撑开一点，我们就结束吧」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「因为是伸展运"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:横揺れ")']
[playse storage="data5/効果音/se124.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1577.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 91)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔……唔……已……已经……」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「唔……唔……已"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 92)']
[cm]
　已经到极限了……胯关节发出了悲鸣，而且遮掩的部位也到了极限。达到顶点的时候，人会怎样呢，已经事不关己了。
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="已经到极限了……胯关节发出了"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se103.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0405.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 93)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝、朝日……你的身体在发抖啊，没事吗？还有一会，忍住哦……诶」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「朝、朝日……"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QFx.deferEffect("motion:縦揺れ")']
[playse storage="data5/効果音/se103.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1578.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 94)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「咿……咿呀……」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「咿……咿呀……"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0406.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 95)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「咿呀？」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「咿呀？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:縦衝撃")']
[playse storage="data5/効果音/se027.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1579.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 96)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「……咿呀咿咿咿咿！」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「……咿呀咿咿咿"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "rule:500:僋儘僗:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [], [%["wait" => "click:500"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm11.ogg" vol="100"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg02b.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg02b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 97)']
[cm]
　那团柔软从后方压了过来，抵在背上。我因为前方被按住，胯部被撑开而疼得晕了过去。
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="那团柔软从后方压了过来，抵在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 98)']
[cm]
　我做了那样的梦……不，不是梦。
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="我做了那样的梦……不，不是梦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "北斗/", "file1" => "HOK_", "file2" => "S_", "file3" => "0_", "file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/北斗/hok_s_0_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "北斗/", "file1" => "HOK_", "file2" => "S_", "file3" => "0_", "file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/北斗/hok_s_0_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0088.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 99)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「朝日，你从回来之后一直都是这副模样……怎么了？」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「朝日，你从回来"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1580.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 100)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……没、没事。瑞穗大人，怎么样了？」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊……没、没事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 101)']
[cm]
　我疼得晕了过去，所以记不太清楚了，但依稀地记得瑞穗大人温柔的模样。另外，总算以没有以暴露真身来结束一切。
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="我疼得晕了过去，所以记不太清"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/北斗/hok_s_0_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/北斗/hok_s_0_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0089.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 102)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「没想到朝日的身体那么僵硬，想着逐渐让她变得柔软些……热情就燃起来了」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「没想到朝日的身"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1581.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 103)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是这样吗……对不起，给您添麻烦了」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是这样吗……对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0090.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 104)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「柔软也得看个人的体质的呢，瑞穗大人柔软到能够把腿笔直地抬起来，不过并没有经过专门的训练」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「柔软也得看个人"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1582.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 105)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真厉害啊……我果然还是觉得瑞穗大人更适合当偶像」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「真厉害啊……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/北斗/hok_s_0_0_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/北斗/hok_s_0_0_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0091.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 106)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「花之宫属于秉承旧贵族血统的名门，所以让大小姐当偶像这种事情，按实际情况是不被允许的」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「花之宫属于秉承"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0092.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 107)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「就连瑞穗大人以这边的服装设计师学校为志愿，也因为对偶像抱有兴趣而遭到了父母的反对呢」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「就连瑞穗大人以"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_11"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1583.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 108)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「原来是这样啊……」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「原来是这样啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 109)']
[cm]
　虽然我知道瑞穗大人对偶像的喜爱也属于兴趣的一环……但为此离家出走这种事情，的确是抱着不一般的觉悟。
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="虽然我知道瑞穗大人对偶像的喜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0093.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 110)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「瑞穗大人在偶像服装中加入了和服的要素，并且精彩地得了奖」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「瑞穗大人在偶像"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/北斗/hok_s_0_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/北斗/hok_s_0_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0094.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 111)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「即便如此也没能够的到父母的理解，不要做有损花之宫名声的事情，他们对瑞穗大人如是说道」
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「即便如此也没能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 112)']
[cm]
　露娜大人也遭到了家里人的反对……对于时尚这种概念，保守的家庭很难理解吧。
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="露娜大人也遭到了家里人的反对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0095.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 113)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「瑞穗大人说，希望能够再给她一些时间，虽然最后还是会遵从家族的旨意，但希望在此之前能给她点时间」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「瑞穗大人说，希"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1584.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 114)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是希望在校期间能得出些成果，来说服父母吗？」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是希望在校期间"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0096.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 115)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「我没有问到那种程度……我只是一介仆从罢了」
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「我没有问到那种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0097.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 116)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「改变大小姐父母的想法是很难的。所谓传统，就是不能在一代人之间轻易改变的东西」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「改变大小姐父母"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 117)']
[cm]
　家世悠久的花之宫家，瑞穗大人被给予厚望，去继承这些历史与传统。
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="家世悠久的花之宫家，瑞穗大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 118)']
[cm]
　而且，她最后还是不会辜负那份期待吧，即使她的梦想已经不再是原来的梦想。
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="而且，她最后还是不会辜负那份"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0098.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 119)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「但是瑞穗大人的热情，或许总有一天会打动父母的心吧，人生总是变幻无常嘛」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「但是瑞穗大人的"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1585.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 120)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「北斗小姐……这该如何是好呢？虽然我知道这不合规矩，但请告诉我」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「北斗小姐……这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/北斗/hok_s_0_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/北斗/hok_s_0_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0099.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 121)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「尝试全新的事物压力会很大……但如果是瑞穗大人的话，我相信她一定能渡过难关」
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「尝试全新的事物"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1586.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 122)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我也这么认为，因为瑞穗大人已经登上了第一层台阶」
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我也这么认为，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/北斗/hok_s_0_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/北斗/hok_s_0_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0100.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 123)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「是的。从现在开始，还会和大家一同更上一层楼哦……至少，到12月的菲利展为止」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「是的。从现在开"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1587.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 124)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是啊，已经不能再说自己没有信心这种话了呢」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是啊，已经不能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/北斗/hok_s_0_0_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/北斗/hok_s_0_0_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0101.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 125)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「就是这股劲头。举行菲利展的时候，电视台的人也会来，有可能会让你闻名全国的」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「就是这股劲头。"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1588.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 126)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「总、总而言之……我想让身体变得更柔软些，言谈举止也想更加端庄一些」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「总、总而言之…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0102.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 127)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「角色性也是偶像的武器之一哦。怎么样？土著民系的偶像」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「角色性也是偶像"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1589.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 128)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「怎么办……日本有先例吗」
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「怎么办……日本"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/北斗/hok_s_0_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/北斗/hok_s_0_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0103.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 129)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「不介意的话我可以去你房间打扰下，用一晚上的时间告诉你我们部落的事情哦。感觉和你说话，能聊个通宵呢」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「不介意的话我可"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1590.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 130)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好、好的……北斗小姐有空的时候，请务必说给我听」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好、好的……北"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0104.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 131)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「事不宜迟就让我教你一句吧，我们部落离别时的问候，Hakone！」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「事不宜迟就让我"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_16"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1591.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 132)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「箱根？明明是外国部落，却说箱根吗？（注：箱根的发音即为hakone）」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「箱根？明明是外"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0105.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 133)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「呵呵……我想要是你的话肯定会这么说。很巧嘛，与我国的箱根发音相同哦（注：箱根位于神奈川县西南部，距东京90千米，是日本的温泉之乡、疗养胜地）」
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「呵呵……我想要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 134)']
[cm]
　不知到是不是对我的反应感到满意，北斗小姐看起来一副很愉快的样子，hakone么……
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="不知到是不是对我的反应感到满"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_23"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1592.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 135)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「谢谢你教我这些，我也差不多该回到露娜大人那儿了呢，那个……Hakone！」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「谢谢你教我这些"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0106.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 136)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「虽然还略显羞涩，不过能够感受到充分的荒野气息。就是这股劲头哦，朝日」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「虽然还略显羞涩"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 137)']
[cm]
　不光是瑞穗大人，连北斗小姐也很顺利地混熟了啊……按这势头，一定会惹露娜大人生气的。
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="不光是瑞穗大人，连北斗小姐也"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["show" => "false"]]], [%["fade" => "rule:500:wipe_14:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp='global.QActors.update(1, %["show" => "false"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm12.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg08a.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg08a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 138)']
[cm]
　露娜大人好像正从公馆的窗户看着庭院这边，我和北斗小姐愉快地谈笑着的样子似乎被她看到了。
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="露娜大人好像正从公馆的窗户看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "ルナ/", "file1" => "LUN_", "file3" => "3_", "file5" => "01", "show" => "true", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "ルナ/", "file1" => "LUN_", "file3" => "3_", "file5" => "01", "show" => "true", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0836.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 139)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「今天从现在开始到晚餐为止我都要考虑设计图。朝日，脱衣服」
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「今天从现在开"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_16"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1593.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 140)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「什么？」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「什么？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0837.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 141)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「用不着回答，快脱，现在立刻马上脱，就算害羞也给我脱，倒不如给我害羞点」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「用不着回答，"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_17"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1594.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 142)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那种事情！这不是乱来吗！」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那、那种事情！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0838.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 143)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我说过我是正常人吗？几时几分几秒？回答不了的话就脱」
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我说过我是正"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0839.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 144)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「瑞穗把你当做偶像调教过了吧，那就快点让我见见你脱衣服的女优范儿」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「瑞穗把你当做"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_17"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1595.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 145)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「虽、虽然偶像和女优看起来很接近，但不是只凭一朝一夕就能够学会的！」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「虽、虽然偶像和"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_2_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_2_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0840.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 146)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「还在嘴硬……我在心情不好的时候最讨厌听大道理了。够了，我亲自帮你脱」
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「还在嘴硬……"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_17"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file2" => "M_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_3_2_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file2" => "M_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_3_2_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1596.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 147)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「为为、为什么想让我脱啊！」
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「为为、为什么想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_3_2_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_3_2_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0841.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 148)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「当然是因为朝日你在啊，里想奈应该也说过吧」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「当然是因为朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 149)']
[cm]
　虽然我不知道露娜大人和里想奈互相给对方展示了怎样的本性……但里想奈的确也会说这种不讲道理的话。
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="虽然我不知道露娜大人和里想奈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0842.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 150)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「有件事情我很在意，你的胸部究竟比我大不大，因为外表看起来实在是有些微妙啊」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「有件事情我很"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_15"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1597.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 151)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我、我、就算小，也和露娜大人的身材非常相配，平衡……」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我、我、就算小"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_3_2_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_m_3_2_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0843.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 152)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你是想说符合身份吗，现在你不管说什么，都是在自掘坟墓哦」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你是想说符合"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:横衝撃")']
[faceimg file="朝日/ASA_F_5_0_14"]
[playse storage="data5/効果音/se136.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1598.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 153)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我说过那种话吗啊啊！」
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我说过那种话吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file2" => "S_", "file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file2" => "S_", "file4" => "0_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0844.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 154)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼……算了，我明白了。把裙边稍微掀起一点，露出大腿，让我进行设计」
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哼……算了，"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_22"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1599.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 155)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜呜……我明白了，那种程度的话」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呜呜……我明白"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0845.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 156)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「给我看内裤还这点程度啊，你这个婊子，果然被瑞穗调教了吧？」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「给我看内裤还"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_14"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1600.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 157)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「您、您再这么说我就哭了哦！本来今天泪腺就很湿润！」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「您、您再这么说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0846.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 158)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真、真是……奇怪的威胁啊，发生了差点泪崩的事情了吗？」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「真、真是……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_2_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_2_08.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 159)']
[cm]
　我想起了和瑞穗大人一同去泳池时发生的事情，太不好意思了……我真想挖个洞钻进去。
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="我想起了和瑞穗大人一同去泳池"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0847.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 160)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我知道得很清楚了……别在那垂头丧气了，塞翁失马焉知非福，我安慰你算个什么事儿」
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我知道得很清"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0848.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 161)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「看起来你一副情绪不定的样子，总之你先回房间休息吧，还能准备晚餐吗？」
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「看起来你一副"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1601.ogg")']
[eval exp='global.QReader.unit("本編/h08_01b", 162)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是的……没关系。我在考虑今天的菜单要不要做防中暑的超辣料理」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是的……没关系"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_3_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun0849.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_01b", 163)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「就算情绪低落，和料理相关的事还是值得信赖嘛。说了那么多对不起了，你是个很优秀的女仆」
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「就算情绪低落"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_01b", 164)']
[cm]
　被露娜大人安慰后，我总算重新振作起来了。看来用晚餐时，我才能见到瑞穗大人……
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="被露娜大人安慰后，我总算重新"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "900", "file" => "motion/僔儍僢僞ー廲", "rep0" => "bg/EC02"], "render" => false]], [%["fade" => "cut", "wait" => "click:2000"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "none"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]]], [%["fade" => "catch"]])']
[eval exp='global.QImages.update(1, %["file" => "none"])']
[layopt layer=13 page=fore visible=false]
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/h08_02a.ks" target="*MAIN"]
