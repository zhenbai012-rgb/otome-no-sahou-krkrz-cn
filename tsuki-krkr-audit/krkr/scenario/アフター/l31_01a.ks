; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("アフター/l31_01a", 0)']
[scenetitle arg="\"扫墓\"|\"1月上旬\""]
[eval exp='global.SceneName = "扫墓"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("アフター/l31_01a")']
[if exp="Q.ResultInt==1"]
[qscene file="アフター/l31_01a"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/l31_02a.ks" target="*MAIN"]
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
[playbgm storage="data1/音楽/bgm40.ogg"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_01a", 0)']
[cm]
　母亲大人。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="母亲大人。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 1)']
[cm]
　亲爱的母亲大人，您的身体还好吗？
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="亲爱的母亲大人，您的身体还好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg33a.png", "y" => "720", "imgfilter" => "mono"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg33a.png", "y" => "720", "imgfilter" => "mono"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_01a", 2)']
[cm]
　在那照亮夜空的星星之上，是一个很舒适，比我所在的现世好很多的地方吧——我一边做着这样幼稚的幻想，一边祈祷着母亲大人的健康。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="在那照亮夜空的星星之上，是一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 3)']
[cm]
　我所在的曼彻斯特，最近一周持续多云。今天也是绝好的天气，如画一般的扫墓好日子。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="我所在的曼彻斯特，最近一周持"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 4)']
[cm]
　亲爱的母亲大人，您还记得曾经的约定吗？
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="亲爱的母亲大人，您还记得曾经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 5)']
[cm]
　很久没有尽孝了，把这作为道歉也有点风马牛不相及，但是我和您约好了给您介绍我正在交往的人。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="很久没有尽孝了，把这作为道歉"]
[eval exp="global.QReader.after()"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_01a", 6)']
[cm]
　不。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="不。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["y" => "360", "time" => "0"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["y" => "360", "time" => "0"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_01a", 7)']
[cm]
　您不可能记得。因为我，并没有和母亲大人说过。
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="您不可能记得。因为我，并没有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/lun09a.png", "x" => "1280", "y" => "0", "scalex" => "200", "scaley" => "200"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/lun09a.png", "x" => "1280", "y" => "0", "scalex" => "200", "scaley" => "200"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_01a", 8)']
[cm]
　在疲劳困倦的末尾，我失去了意识，梦见了心爱的人。关于梦的内容我无法详说，但那是打开我内心壁垒的重要告白。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="在疲劳困倦的末尾，我失去了意"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_01a", 9)']
[cm]
　重新向您报告。即使是我，也找到了可以称之为恋人的人。
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="重新向您报告。即使是我，也找"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "time" => "0"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "time" => "0"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_01a", 10)']
[cm]
　您会惊讶也是当然的，从我还是幼儿的那天以来，我们就再没有相见过。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="您会惊讶也是当然的，从我还是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 11)']
[cm]
　我虽然是个不孝之子，却也遇到了一个好恋人。就像那些甜蜜的爱情故事一样，我和最好的人结合了。
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="我虽然是个不孝之子，却也遇到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 12)']
[cm]
　今天我和那个人一起过来了，现在就在这里。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="今天我和那个人一起过来了，现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 13)']
[cm]
　我仅报告她的名字，虽然也想亲口讲述我们相识的故事，不过我希望您先听听她的问候。
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="我仅报告她的名字，虽然也想亲"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 14)']
[cm]
　向您介绍，她就是我的恋人，是我发誓为其献身、并与其一起生活下去的心爱之人——
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="向您介绍，她就是我的恋人，是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/lun09a.png", "x" => "0", "y" => "640", "scalex" => "200", "scaley" => "200", "texfilter" => "linear"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/lun09a.png", "x" => "0", "y" => "640", "scalex" => "200", "scaley" => "200", "texfilter" => "linear"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_01a", 15)']
[cm]
　——樱小路露娜。
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="——樱小路露娜。"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "time" => "0", "imgfilter" => "none"], "render" => true]], [%["fade" => "overlap:2000", "wait" => "click:3000"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "time" => "0", "imgfilter" => "none"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun31a.png"], "render" => true]], [%["fade" => "overlap:2000", "wait" => "click:2000"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun31a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31001.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 16)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜，没事吧？阳光不厉害吧？」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜，没事吧？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31001.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 17)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我已经涂了防晒霜，又有特制的遮阳伞。况且今天还是阴天，一天的话是没问题的」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我已经涂了防"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31002.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 18)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但我还是很担心啊。你连太阳镜都摘掉了」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「但我还是很担心"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31002.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 19)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「和恋人的母亲初次见面，怎么可能戴着太阳镜打招呼？凡事第一印象都很重要」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「和恋人的母亲"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31003.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 20)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那你冷吗？也有点担心这个」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那你冷吗？也有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31003.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 21)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「冬天冷是当然的。而且这里可是纬度高出东京很多的曼彻斯特啊，不可能不冷」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「冬天冷是当然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31004.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 22)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不过，假如我说太冷了，拜托给我单独取暖，谁又能改变气温呢？你、你的母亲大人正承受着同样的寒冷，我可没打算一个人享受特殊待遇」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不过，假如我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31005.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 23)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你可别说这是自己家人的原因啊。听你讲述母亲大人的故事时，是我自己说要过来问候的」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你可别说这是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31006.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 24)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不管方不方便，只有这件事必须优先对待，我当时就是这么想的」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不管方不方便"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31004.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 25)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……谢谢」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……谢谢」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "overlap:1200"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30f.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30f.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm40.ogg"]
[eval exp='global.QReader.unit("アフター/l31_01a", 26)']
[cm]
　我现在和露娜一起来到了母亲长眠的故乡。
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="我现在和露娜一起来到了母亲长"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 27)']
[cm]
　年末年初的这段时期，光是弄到飞机票就已经很不容易了。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="年末年初的这段时期，光是弄到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 28)']
[cm]
　但是她说错过寒假的话就只能等春假了，于是用她持有的财力全部解决了（为了及时取得护照似乎花费了相当大的一笔钱）。
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="但是她说错过寒假的话就只能等"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 29)']
[cm]
　母亲长眠的地点是向哥哥大人问来的。
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="母亲长眠的地点是向哥哥大人问"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 30)']
[cm]
条件为「暂时不接受你和其他亲戚见面」，哥哥把这个地点告诉我了。我觉得现在不见面也无所谓，于是向他道谢之后领取了地图。
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="条件为「暂时不接受你和其他亲"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 31)']
[cm]
　那时，哥哥还好心地告诉我「这个墓地不允许夜间进入」，他是在担心露娜的身体吧。我也抱着同样的心情，向她反复确认。
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="那时，哥哥还好心地告诉我「这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 32)']
[cm]
　但是露娜一次也没有犹豫过。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="但是露娜一次也没有犹豫过。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 33)']
[cm]
　在我讲述了母亲的故事以后，露娜说，自己必须要去见她一面。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="在我讲述了母亲的故事以后，露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/lun24c.png", "imgfilter" => "mono"], "render" => true]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/lun24c.png", "imgfilter" => "mono"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_01a", 34)']
[cm]
　在实现我们愿望的菲利展那天晚上，我和露娜裹在毛毯里说了母亲的故事。
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="在实现我们愿望的菲利展那天晚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07c.png"], "render" => true]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_01a", 35)']
[cm]
　和母亲一起度过的日子，和母亲分开后的日子，和母亲永远分别之后的日子，以及我脱胎换骨之后的日子，全部对她坦白了。
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="和母亲一起度过的日子，和母亲"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 36)']
[cm]
　一直听我讲到最后的她，说了一句简短的话，「我能遇见你真是太好了」。
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="一直听我讲到最后的她，说了一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 37)']
[cm]
　这场邂逅的根源，我出生的理由。为了对其献上祝福，她说她想见我的母亲。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="这场邂逅的根源，我出生的理由"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 38)']
[cm]
　对于讨厌阳光的她来说，这等同于无理的请求，但是她自己毫不犹豫地提出来了。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="对于讨厌阳光的她来说，这等同"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 39)']
[cm]
　她和我抱有同样的愿望，对此我感激不已。但是在恋人面前哭鼻子太难看了，我只好忍住眼泪向她道谢。
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="她和我抱有同样的愿望，对此我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun31a.png", "imgfilter" => "none"], "render" => true]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun31a.png", "imgfilter" => "none"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_01a", 40)']
[cm]
　然后我们在新年尚未到来时赶往英国，在跨年的瞬间到达了曼彻斯特。又选择了一个天气不好的日子，如此这般，终于来到了母亲长眠的地方。
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="然后我们在新年尚未到来时赶往"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31005.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 41)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜，注意脚下。和日本不同，这里真的有蛇出没哦」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜，注意脚下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31007.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 42)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不管是蛇是鬼还是八千代，在日本该出来的时候也一样会出来。比起这个，先和你的母亲大人打个招呼怎么样」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不管是蛇是鬼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31006.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 43)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，没错呢——母亲大人，好久不见，我是游星」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，没错呢——"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 44)']
[cm]
　虽然之前也并非没有意识到，然而从口中发出声音之后，和她分别以来的日子忽然涌上心头。
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="虽然之前也并非没有意识到，然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 45)']
[cm]
　这样不行，想聊的回忆堆积如山，但是今天来此的目的不是说这些。
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="这样不行，想聊的回忆堆积如山"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 46)']
[cm]
　让人眼眶发热的事情，我想一个人来的时候做，因为我觉得在恋人面前流泪太丢脸了。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="让人眼眶发热的事情，我想一个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31007.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 47)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「母亲大人，犬子不孝，但在为久别道歉之前，我想先向您介绍一个人。请开心点吧，我交到了一位可以让我挺起胸膛称赞对方的恋人」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「母亲大人，犬子"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31008.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 48)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「她是日本的名门望族、樱小路家的人。虽然还没有和对方的父母打过招呼，但是她说她想先见见我最喜欢的母亲大人，于是不远万里从日本来到这里」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「她是日本的名门"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31009.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 49)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「她就是我的恋人，樱小路露娜」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「她就是我的恋人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun31b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun31b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31008.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 50)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「初次见面，我就是游星刚刚介绍的樱小路露娜」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「初次见面，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31009.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 51)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我和游星相遇快一年了。在樱花花蕾膨胀的季节，我们在同一个学校上学，为了共同的梦想而努力，因此互相认识了」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我和游星相遇"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31010.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 52)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「母亲大人做过衣服吗？我做设计，游星做版型，打好衣服的纸样，裁剪布料，用自己的双手缝制出来」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「母亲大人做过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31011.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 53)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我们做的衣服，在我们最初目标所指的比赛上获得了最优秀奖而大放光彩。虽然只是学校内的事，但是我们从中感受到了切实的自信和反响」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我们做的衣服"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31012.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 54)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「今后，我想在更大的舞台上参加比赛，游星也说过他会和我在同样的道路上前进。那时互相确认了彼此的梦想和心意，我们就开始交往了」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「今后，我想在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31013.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 55)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「虽然难免会非常辛苦，但是我们会互相扶持、互相帮助，从现在的学校毕业以后，打算在这条道路上作为职业人士生存下去」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「虽然难免会非"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31014.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 56)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「时装界是个充满流行和过时的世界。即使并非如此，而我也是这副样子」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「时装界是个充"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31015.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 57)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「对于心爱的孩子的将来抱有不安，我想这是理所当然的，但是恳请您认可我们的交往，守护我们的未来——」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「对于心爱的孩"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun31a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun31a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31010.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 58)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「她很有才」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「她很有才」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 59)']
[cm]
　在露娜打招呼的途中，我插话了。因为我想把她给予我的东西告诉母亲大人。
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="在露娜打招呼的途中，我插话了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31011.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 60)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「她拥有谁都承认的才能。那样的她，对我说了她需要我」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「她拥有谁都承认"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31012.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 61)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不仅仅是技术，她还为我们的相遇感到高兴，祝福我的过去，引导我的未来」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不仅仅是技术，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31013.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 62)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我曾经盼望成为对别人有用的人，而她对我说了『谢谢你留在我身边』。不只是给了我一个容身之处，还告诉了我一个可以自由选择一切的世界」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我曾经盼望成为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31014.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 63)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因此我至今从心里感谢您。谢谢，母亲大人」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「因此我至今从心"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31015.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 64)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我出生在那个公馆里真是太好了，非常感谢」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我出生在那个公"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31016.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 65)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我能生为母亲大人的孩子真是太好了，至今以来非常感谢」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我能生为母亲大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 66)']
[cm]
　我说出来了。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="我说出来了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 67)']
[cm]
　一直、一直、没能说出的话，现在终于说出口了。
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="一直、一直、没能说出的话，现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 68)']
[cm]
　眼角又变热了，不过现在不要紧，我不会哭的。
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="眼角又变热了，不过现在不要紧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 69)']
[cm]
　因为我想让母亲大人看见笑着的我，我想让她看到我活得很幸福。
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="因为我想让母亲大人看见笑着的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 70)']
[cm]
　「您给与我的生命，现在正受到如此之多的祝福」，我是来挺起胸膛对她说告别的。
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="「您给与我的生命，现在正受到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_lun31016.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 71)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「他是我想要抓住梦想的必不可少之人，我也是游星为了笑着活下去的必不可少之人」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「他是我想要抓"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31017.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 72)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「所以我会继续前进，下次来访时，再向您禀报我的幸福。我已经不会再回首过去了，所以——」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「所以我会继续前"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun31c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun31c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_01a", 73)']
[cm]
　为了献上祝福和感谢，我们闭上眼睛。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="为了献上祝福和感谢，我们闭上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31018.ogg")']
[eval exp='global.QReader.unit("アフター/l31_01a", 74)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「请安息」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「请安息」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 75)']
[cm]
　这就是所谓的诀别吧，早就知道这会让人留恋不已，如今第一次有了现实感。
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="这就是所谓的诀别吧，早就知道"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "overlap:1000"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_01a", 76)']
[cm]
　再见，母亲大人，我要和这个人生活下去。
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="再见，母亲大人，我要和这个人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_01a", 77)']
[cm]
　为了能永远深深地、深深地感谢您，我发誓会和她幸福地继续走下去。
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="为了能永远深深地、深深地感谢"]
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
[jump storage="scenario/アフター/l31_02a.ks" target="*MAIN"]
