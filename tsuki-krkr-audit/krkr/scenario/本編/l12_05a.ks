; engine include skipped: AVG/header.s

*MAIN
[qlie tag="savefilter" arg="0"]
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/l12_05a", 0)']
[scenetitle arg="\"夜想曲\"|\"12月下旬\""]
[eval exp='global.SceneName = "夜想曲"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/l12_05a")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/l12_05a"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp='Q.ResultStr[0] + "_skip"']
[jump storage="scenario/本編/l99_01a.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_05a", 0)']
[cm]
　我好像睡着了一会儿。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="我好像睡着了一会儿。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 1)']
[cm]
　醒过来的原因，我想只是因为睡得很浅。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="醒过来的原因，我想只是因为睡"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 2)']
[cm]
　明明盖着被子却感觉好冷啊。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="明明盖着被子却感觉好冷啊。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 3)']
[cm]
　好奇怪啊，露娜应该在这里才对。本来床就很窄，不应该这么冷……
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="好奇怪啊，露娜应该在这里才对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 4)']
[cm]
　然后，眼睛还没有睁开就感觉好耀眼啊。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="然后，眼睛还没有睁开就感觉好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 5)']
[cm]
　这么深的夜晚却很亮……？
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="这么深的夜晚却很亮……？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "bg/BG_wh"], "render" => false]], [%["fade" => "overlap:1000"]])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm01.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN24A"], "render" => false]], [%["fade" => "overlap:1000"]])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun24a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_05a", 6)']
[cm]
　把脸转向光亮的方向，发现露娜坐在窗边的椅子上。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="把脸转向光亮的方向，发现露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 7)']
[cm]
　看样子还没有察觉我已经醒来。
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="看样子还没有察觉我已经醒来。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 8)']
[cm]
　我仰望窗外，光亮就是从那里进来的吧，但是我觉得月光应该没有那么明亮才对……
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="我仰望窗外，光亮就是从那里进"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 9)']
[cm]
　不过更令人惊讶的是，窗户开着……？
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="不过更令人惊讶的是，窗户开着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0824.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 10)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜……可能有点冷」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜……可能有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN24B"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun24b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4943.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 11)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，醒了吗」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，醒了吗」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 12)']
[cm]
　向她搭话之后立刻就收到了回答，但是她并没有关上窗户。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="向她搭话之后立刻就收到了回答"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0825.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 13)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「你不冷吗？明明是十二月」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「你不冷吗？明明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4944.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 14)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「抱歉，我正在冷却白天兴奋之后的残火，让我再稍微这样多待一会儿」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「抱歉，我正在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0826.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 15)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……好吧」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……好吧」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 16)']
[cm]
　虽然确实有点冷，不过既然露娜希望这样，那就无所谓了。
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="虽然确实有点冷，不过既然露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0827.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 17)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「你在赏月吗？」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「你在赏月吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4945.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 18)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不，我只是随便看着天空。但是月亮进入了视野，所以可能确实在赏月」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不，我只是随"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0828.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 19)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「好看吗？」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「好看吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN24A"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun24a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4946.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 20)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「云稍微有点碍事。啊，但是现在看起来很漂亮呢」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「云稍微有点碍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 21)']
[cm]
　露娜的意识又回到了天空，还是没有关上窗户的意思。
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="露娜的意识又回到了天空，还是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 22)']
[cm]
　不说话就会感到冷，至少陪我说说话吧。
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="不说话就会感到冷，至少陪我说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0829.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 23)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「你在想什么呢？」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「你在想什么呢？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN24B"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun24b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4947.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 24)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？啊……本来想考虑点别的事情，但是无论如何，今天的……已经是昨天了吗，一想起白天的事情就陷入烦恼」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？啊……本"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4948.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 25)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「直到现在每当脑海里浮现出展会的情景，身体里面就逐渐变热。明明正在冷却大脑和身体，却完全没有意义呢」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「直到现在每当"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0830.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 26)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「毕竟是那么热烈的事件哦，我想我也短时间内无法忘记，每次梦见都会很开心」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「毕竟是那么热烈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4949.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 27)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是那对我来说其实并不好」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「但是那对我来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0831.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 28)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4950.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 29)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「说的难听一点，所谓的展会也只是学院内的规模吧？就算在这里是最优秀的，和世界性的竞赛相比不可能有什么知名度」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「说的难听一点"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4951.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 30)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「如果就这样满足了，那么下个目标不就没有动力了吗，我是这么想的」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「如果就这样满"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4952.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 31)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我们的最终目标是成为专业设计师，开一家自己的店，片刻也不能浪费」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我们的最终目"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4953.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 32)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「……刚才一直在质问自己这些事情」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「……刚才一直"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 33)']
[cm]
　不愧是……或者说，露娜真有露娜的风范。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="不愧是……或者说，露娜真有露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4954.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 34)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，万一听了之后让你心情不好那就抱歉了，难得这么高兴，我也不想泼冷水，我只是在担心自己而已」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，万一听了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4955.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 35)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以我没有叫醒你。我自己也在想，不管怎样至少今天开心一点」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「所以我没有叫"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0832.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 36)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不，我认为保持那种居安思危的状态也很重要，我也必须慢慢习惯」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不，我认为保持"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 37)']
[cm]
　我好像总是在被动地等待露娜的行动，即使有着「没有设计就做不了衣服」这个理由。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="我好像总是在被动地等待露娜的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0833.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 38)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「而且，那么认真的露娜，就算之前一直紧绷着神经严格要求自己，昨天也还是笑逐颜开了，一想到这些，我就觉得努力终于有价值了」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「而且，那么认真"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4956.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 39)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，昨天的事情比较特别，因为那是我第一次正式得到某个『奖』哦」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，昨天的事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4957.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 40)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「而且还是和你的合作作品，喜悦就更上一层了，已经快要无法自已，所以更加烦恼了」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「而且还是和你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 41)']
[cm]
　露娜大人有些自重似地微笑了，但那并不是否定性的微笑。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="露娜大人有些自重似地微笑了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4958.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 42)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「在怀抱这份喜悦的同时，也不要被昨天的事情影响……从明天开始继续努力做出新的设计吧」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「在怀抱这份喜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4959.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 43)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「为此，你的协助是不可缺少的，希望以后也助我一臂之力」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「为此，你的协"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0834.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 44)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「当然了。不过我只能在设计定下之后方可发挥作用，在露娜辛苦画服装设计图期间什么也做不了哦？」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「当然了。不过我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4960.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 45)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你忘记了吗？我不是说过我在玩弄朝日的时候创作欲望会增加吗」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你忘记了吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0835.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 46)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃……那个、还在继续啊。就是说和露娜单独相处的时候变成朝日？」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃……那个、还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4961.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 47)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「仅仅在画服装设计图的时候就行。但是那个时候，要配合我做各种各样的事情哦，为了我的设计」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「仅仅在画服装"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0836.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 48)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，好吧……尽量手下留情」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，好吧……尽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN24C"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun24c.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_05a", 49)']
[cm]
　看见我露出苦笑，露娜大人很开心地微笑了。
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="看见我露出苦笑，露娜大人很开"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 50)']
[cm]
　或许现在看见我困扰的表情，又冒出了一两个好设计也说不定。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="或许现在看见我困扰的表情，又"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 51)']
[cm]
　尽管是个坏心眼的公主大人，现在我所凝望的笑容只能用天使来形容。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="尽管是个坏心眼的公主大人，现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 52)']
[cm]
　我迷上了一个麻烦的人啊，可是我太喜欢她了。
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="我迷上了一个麻烦的人啊，可是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4962.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 53)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我没有你是不行的，各种意义上」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我没有你是不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4963.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 54)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「反之，有你支持的话我就能发出更强大的光辉。在这个业内，如果我变得更加耀眼，迟早你也会自然地闪光吧」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「反之，有你支"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4964.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 55)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「即使只有我作为太阳在外面露脸，现在这么看来月亮也足够美丽，希望我们之间也形成太阳和月亮一样的关系」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「即使只有我作"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0837.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 56)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我当然也是这种打算，不过太阳和月亮反了哦？因为作为朝日的我是月亮，让月亮有意义的露娜是太阳」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我当然也是这种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4965.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 57)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「只是打个比方而已，不要太纠结」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「只是打个比方"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 58)']
[cm]
　尽管语气有点不满，露娜的表情还是微笑。
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="尽管语气有点不满，露娜的表情"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 59)']
[cm]
　看着她的笑容，就连寒冷也变得无所谓了。但是感冒了也很麻烦，所以我把被子卷在身上。
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="看着她的笑容，就连寒冷也变得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0838.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 60)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也想赏月了，去你身边哦」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我也想赏月了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4966.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 61)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那就把被子脱了怎么样？你看起来就像竹席卷一样哦」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那就把被子脱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0839.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 62)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为很冷啊。不介意的话，露娜也一起卷进来取暖吧？」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「因为很冷啊。不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4967.ogg")']
[eval exp='global.QReader.unit("本編/l12_05a", 63)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，真是的，看着冬天的夜空，才刚有点沉浸其中就被你糟蹋了。没办法，一边赏月一边拥抱吧」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，真是的，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["show" => "false"], "render" => false]], [%["fade" => "rule:500:wipe_07:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30h.png"], "render" => true]], [%["fade" => "rule:500:wipe_07:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30h.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_05a", 64)']
[cm]
　我们在月亮的守护下互相拥抱。
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="我们在月亮的守护下互相拥抱。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 65)']
[cm]
　就像在冬天的空气中通过互相倚靠身体来确认存在感一样。
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="就像在冬天的空气中通过互相倚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_05a", 66)']
[cm]
　互相深入追求，直到月光被云遮住为止，我们微笑着继续相拥。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="互相深入追求，直到月光被云遮"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[qop name="env" arg="clear:def"]
[qlie tag="ev01" raw="clear:def"]
[qlie tag="ev02" raw="clear:def"]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["clear" => "def"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["clear" => "def"], "render" => false], %["kind" => "image", "id" => 3, "props" => %["clear" => "def"], "render" => false], %["kind" => "image", "id" => 4, "props" => %["clear" => "def"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 2, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 3, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 4, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 5, "props" => %["clear" => "def", "storage" => ""]]], [%["fade" => "overlap:2500"]])']
[eval exp='global.QImages.update(1, %["show" => "false", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "0", "addpri" => "0", "alignx" => "left", "aligny" => "top", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "file" => "none", "rep0" => "pass", "rep1" => "pass", "rep2" => "pass", "rep3" => "pass", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "vol" => "100", "voltype" => "se", "value0" => "pass", "value1" => "pass", "value2" => "pass", "value3" => "pass", "value4" => "pass", "value5" => "pass", "value6" => "pass", "value7" => "pass", "clear" => "def"])']
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[eval exp='global.QActors.update(1, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(2, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(3, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(4, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(5, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/l99_01a.ks" target="*MAIN"]
