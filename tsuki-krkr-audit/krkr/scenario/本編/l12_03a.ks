
*MAIN
[eval exp='global.QChapter.enter("avg")']
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/l12_03a", 0, 0)']
[scenetitle arg="\"如今最想见到的人\"|\"12月下旬\""]
[eval exp='global.SceneName = "如今最想见到的人"']
[eval exp='global.QSystem.sceneCheckpoint("本編/l12_03a")']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/l12_03a")']
[if exp='Q.ResultInt==1']
[qscene file="本編/l12_03a"]
[if exp='Q.ResultBtnInt[0]==1']
[eval exp='global.QRoutes.advance("本編/l12_03a")']
[s]
[endif]
[endif]
[cm]
[position layer=message0 page=fore frame="" opacity=0 left=0 top=0 width=1280 height=720 marginl=300 margint=562 marginr=60 marginb=22 visible=true]
[eval exp='global.QReader.setFrame("window")']
[qop name="env" arg="$base_bg,pri:900"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["loop" => "true", "time" => "800", "vol" => "100"]], %["name" => "se01", "props" => %["loop" => "true", "time" => "800", "vol" => "200"]], %["name" => "se02", "props" => %["loop" => "true", "time" => "800", "vol" => "200"]]])']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "700"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "800"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "560", "show" => "true", "storage" => ""]], %["kind" => "actor", "id" => 2, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "550", "show" => "true", "storage" => ""]], %["kind" => "actor", "id" => 3, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "540", "show" => "true", "storage" => ""]], %["kind" => "actor", "id" => 4, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "530", "show" => "true", "storage" => ""]], %["kind" => "actor", "id" => 5, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "520", "show" => "true", "storage" => ""]], %["kind" => "actor", "id" => 6, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "510", "show" => "true", "storage" => ""]], %["kind" => "actor", "id" => 7, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "500", "show" => "true", "storage" => ""]]], [%["autowait" => "true"]])']
[eval exp='global.QReader.applyMessage([%["mode" => "cls", "file" => "WindowFrame_Window", "textarea" => "920:300", "x" => "0", "y" => "0", "pri" => "1100", "fontno" => "0", "fontsize" => "fontsize:24:24:fontsize:24:24"]], false)']
[eval exp='global.QImages.update(1, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"])']
[eval exp='global.QImages.update(2, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"])']
[eval exp='global.QImages.update(3, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "700"])']
[eval exp='global.QImages.update(4, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "800"])']
[eval exp='global.QFx.effectUpdate(%["file" => "effect/effect01", "motion" => "def", "show" => "true", "x" => "0", "y" => "0", "pri" => "-10"],"effect")']
[eval exp='global.QActors.update(1, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "560", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QActors.update(2, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "550", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QActors.update(3, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "540", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QActors.update(4, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "530", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QActors.update(5, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "520", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QActors.update(6, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "510", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QActors.update(7, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "500", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QFaces.refresh([%["mode" => "auto", "disp" => "once", "show" => "true", "x" => "188", "y" => "720", "pri" => "1510", "align" => "center:bottom"]], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "BGM34", "storage" => "data1/音楽/bgm34.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03a", 0)']
[cm]
　前略。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="前略。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 1)']
[cm]
　十二月也接近尾声了，英国已经下雪了吧。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="十二月也接近尾声了，英国已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 2)']
[cm]
　大概一个月没有外出，听说这边也很冷的样子。虽然没有下雪，围巾、手套之类的防寒用品也是必不可少的。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="大概一个月没有外出，听说这边"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 3)']
[cm]
　想起曾几何时两个人互相依偎取暖的日子，我很担心我不在身边，您有没有被冻坏。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="想起曾几何时两个人互相依偎取"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 4)']
[cm]
　现在您在一个人发抖吗？
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="现在您在一个人发抖吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 5)']
[cm]
　我想见您，有很多很多话想对您说。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="我想见您，有很多很多话想对您"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 6)']
[cm]
　我怀揣着泫然的爱情，叱咤着自己无限激情，想要把好多好多事情全都告诉您。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="我怀揣着泫然的爱情，叱咤着自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 7)']
[cm]
　我想再次见到您，您现在也盼望着和我相见吗？
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="我想再次见到您，您现在也盼望"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 8)']
[cm]
　您想回到和我一起度过的那些日子吗？
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="您想回到和我一起度过的那些日"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03a", 9)']
[cm]
　…………
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="…………"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "BGM40", "storage" => "data1/音楽/bgm40.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03a", 10)']
[cm]
　骗人的。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="骗人的。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 11)']
[cm]
　我撒了个大谎，对不起。可能无论道歉多少次都不够。
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="我撒了个大谎，对不起。可能无"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 12)']
[cm]
　我现在最想见到的人并不是您。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="我现在最想见到的人并不是您。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 13)']
[cm]
　我现在最想说话的人并不是您。
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="我现在最想说话的人并不是您。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 14)']
[cm]
　因为和您相见的愿望已经无法实现了。假如能够实现的话，我无论舍弃什么也必须祈求与您再会。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="因为和您相见的愿望已经无法实"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 15)']
[cm]
　可是，并非如此。
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="可是，并非如此。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 16)']
[cm]
　无论如何，我也想见到她。
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="无论如何，我也想见到她。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 17)']
[cm]
　泫然的爱情，无限的激情，现在全都是为她奉献的感情。
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="泫然的爱情，无限的激情，现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 18)']
[cm]
　我想再次见到她，我想见她。如果她正在一个人发抖的话，我想立刻跑过去抱住她。
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="我想再次见到她，我想见她。如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 19)']
[cm]
　回到过去什么的已经不再去想了。即使您会对我说出感谢的话语，即使可以回到和她离别的一个月前，我也不再想要回到过去了。
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="回到过去什么的已经不再去想了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 20)']
[cm]
　所以我想立刻见到明天的她，我想见到她，告诉她我现在很幸福。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="所以我想立刻见到明天的她，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 21)']
[cm]
　您的笑容改变了我的世界。过去改变了，世界开始闪耀，我深切地感受到被您生下来的幸福。
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="您的笑容改变了我的世界。过去"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 22)']
[cm]
　她的笑容再次改变了我的世界。明天改变了，未来光辉灿烂，我深切地感受到活着的幸福。
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="她的笑容再次改变了我的世界。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 23)']
[cm]
　她说过我是「不可或缺的」，彼此不可或缺真是一种美好的关系呢。
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="她说过我是「不可或缺的」，彼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 24)']
[cm]
　您在我小的时候，对于我想要为谁做点什么的行为，说「这是非常好的事」。
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="您在我小的时候，对于我想要为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 25)']
[cm]
　那个教诲一定没有错，因为想要为她效力的我现在感到非常幸福。
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="那个教诲一定没有错，因为想要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 26)']
[cm]
　所以我现在必须马上到她身边去。她虽然很坚强，但是还有点涉世未深，所以我必须支撑起她。
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="所以我现在必须马上到她身边去"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 27)']
[cm]
　万一她正在泄气、正在哭泣的话，我想立刻去做「好事」。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="万一她正在泄气、正在哭泣的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 28)']
[cm]
　我想见她，我现在很想立刻冲到她身边。
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="我想见她，我现在很想立刻冲到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_10"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 29)']
[cm]
　我想马上见到露娜大人！
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="我想马上见到露娜大人！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 30)']
[cm]
　妈妈，谢谢您！我很幸福！
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="妈妈，谢谢您！我很幸福！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 31)']
[cm]
　所以无需掩饰，说出我最大的愿望。
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="所以无需掩饰，说出我最大的愿"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 32)']
[cm]
　我想见她。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="我想见她。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 33)']
[cm]
　我想见露娜大人。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="我想见露娜大人。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 34)']
[cm]
　我想和我最喜欢的人再次相见。
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="我想和我最喜欢的人再次相见。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 35)']
[cm]
　我最喜欢你了，我爱你。
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="我最喜欢你了，我爱你。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 36)']
[cm]
　请让我梦见两个人再次展望未来的日子。
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="请让我梦见两个人再次展望未来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 37)']
[cm]
　舞台是世界，梦还是大一点比较好吧？就算取笑我也无所谓，我也要尽情大笑。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="舞台是世界，梦还是大一点比较"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 38)']
[cm]
　我想要在你身边、和你一边欢笑、一边做出很多衣服，这样生活下去。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="我想要在你身边、和你一边欢笑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 39)']
[cm]
　我喜欢你。
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="我喜欢你。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 40)']
[cm]
　我喜欢露娜大人……
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="我喜欢露娜大人……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 41)']
[cm]
　我爱你……
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="我爱你……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "樱小路露娜＠", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4354.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03a", 42)']
[cm]
「我也爱你」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="「我也爱你」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 43)']
[cm]
　我也……爱你……
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="我也……爱你……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 44)']
[cm]
　爱你……
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="爱你……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "BGM14", "storage" => "data1/音楽/bgm14.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "data2/画像/ev/lun09a.png"], "render" => true]], [%["fade" => "rule:1000:wipe_10:$00"]])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(2, %["file" => "data2/画像/ev/lun09a.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0538.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 45)']
[cm]
「露娜大人……？」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4355.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 46)']
[cm]
「你看，又见面了吧？」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="「你看，又见面了吧？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4356.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 47)']
[cm]
「我一直认为我们绝对还能再次相见。因为我们约好了嘛，我不会破坏和你之间的约定的」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="「我一直认为我们绝对还能再次"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0539.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 48)']
[cm]
「露娜大人……」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 49)']
[cm]
　我的头枕在某种柔软的东西上面，这是露娜大人的身体……？
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="我的头枕在某种柔软的东西上面"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4357.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 50)']
[cm]
「但是你却破坏了一个约定。明明说了要保重身体，你怎么有点瘦了」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="「但是你却破坏了一个约定。明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 51)']
[cm]
　露娜大人就像揶揄似地责备我。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="露娜大人就像揶揄似地责备我。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 52)']
[cm]
　但是她的手非常温柔地抚摸着我的额头，真是舒服极了。
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="但是她的手非常温柔地抚摸着我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0540.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 53)']
[cm]
「露娜大人……为什么在这里……」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……为什么在这里…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4358.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 54)']
[cm]
「你不是说过在展会的前一天到这个房间来取衣服吗」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="「你不是说过在展会的前一天到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0541.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 55)']
[cm]
「说过……但是，没想到露娜大人会亲自过来」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="「说过……但是，没想到露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4359.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 56)']
[cm]
「除了我还能有谁来，而且你不是说了现在想马上见到我吗」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="「除了我还能有谁来，而且你不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0542.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 57)']
[cm]
「我说了……梦话吗？」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="「我说了……梦话吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4360.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 58)']
[cm]
「你说了，还用令人害羞的话倾诉爱情」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="「你说了，还用令人害羞的话倾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 59)']
[cm]
　被她听到了。从自己口中说出这些话已经很震惊了，此外还被她本人听到了，真是非常丢人。
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="被她听到了。从自己口中说出这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 60)']
[cm]
　好像说了无数次「我爱你」什么的……
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="好像说了无数次「我爱你」什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 61)']
[cm]
　我因为害羞而暂时不知道该说什么了。露娜大人低头看着这样的我，似乎很开心的样子。
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="我因为害羞而暂时不知道该说什"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 62)']
[cm]
　但是羞耻之心使我的意识变得清醒，想起了现实世界中残留的重要问题。
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="但是羞耻之心使我的意识变得清"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0543.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 63)']
[cm]
「啊……」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="「啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4361.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 64)']
[cm]
「怎么了？」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="「怎么了？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0544.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 65)']
[cm]
「衣服……还没有完成。还剩下最后一项工作……我在途中睡着了……而且还是在缝到最中间的时候」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="「衣服……还没有完成。还剩下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 66)']
[cm]
　千鸟缝的裙裾，因为选择了比暗缝更费工夫的千鸟缝，所以要让露娜大人等一会儿了。这不是一个小时就能完成的工作。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="千鸟缝的裙裾，因为选择了比暗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4362.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 67)']
[cm]
「完成了」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="「完成了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0545.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 68)']
[cm]
「诶？」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4363.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 69)']
[cm]
「已经完成了。你睡了大概三个小时，在此期间我把最后的裙裾完成了」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="「已经完成了。你睡了大概三个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 70)']
[cm]
　三个小时？我竟然睡了那么久，露娜大人在此期间为了不吵醒我而一直用手缝？
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="三个小时？我竟然睡了那么久，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0546.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 71)']
[cm]
「竟然让露娜大人做那么费时费力的事……」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="「竟然让露娜大人做那么费时费"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4364.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 72)']
[cm]
「你是想自己做吧？而且你还想自己把它做完不是吗」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="「你是想自己做吧？而且你还想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4365a.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 73)']
[cm]
「如果使用暗缝，裙摆被鞋子踩到的时候有可能会拉开，考虑到这一点，宁可自己多费点事也要先考虑到我，所以才选择了更加困难的千鸟缝吧？」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="「如果使用暗缝，裙摆被鞋子踩"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4366.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 74)']
[cm]
「在这种状况下还为穿的人……为我着想，而不嫌麻烦对吧？」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="「在这种状况下还为穿的人……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 75)']
[cm]
　露娜大人的手放在我的脸颊上，大拇指的指尖抚摸我的唇边。
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="露娜大人的手放在我的脸颊上，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "data2/画像/ev/lun09b.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(2, %["file" => "data2/画像/ev/lun09b.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4367.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 76)']
[cm]
「你还是一点都没变啊」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="「你还是一点都没变啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4368.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 77)']
[cm]
「为了我而绝不偷工减料，不知道妥协，不半途而废」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="「为了我而绝不偷工减料，不知"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4369.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 78)']
[cm]
「只要一看你做的衣服就明白了。真的一点让人怀疑的余地都没有，饱含对我的诚意和爱情」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="「只要一看你做的衣服就明白了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0547.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 79)']
[cm]
「不，露娜大人才是……总是感谢我……需要着我」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="「不，露娜大人才是……总是感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0548.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 80)']
[cm]
「虽然很想为您尽力，但是只要想起露娜大人高兴时的样子，再苦再累也值，结果却成了自私的行为」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="「虽然很想为您尽力，但是只要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0549.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 81)']
[cm]
「这不是诚意，请让我为了露娜大人……更加尽力吧」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="「这不是诚意，请让我为了露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4370.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 82)']
[cm]
「你早晚会被自己的爱给击溃哦？」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="「你早晚会被自己的爱给击溃哦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0550.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 83)']
[cm]
「不要紧，因为露娜大人很擅长控制我」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="「不要紧，因为露娜大人很擅长"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4371.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 84)']
[cm]
「哼」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="「哼」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 85)']
[cm]
　脸颊被拧了一下。不过好像不是故意的，只是手上单纯地用了点力而已。
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="脸颊被拧了一下。不过好像不是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4372.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 86)']
[cm]
「你真的很喜欢我啊」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="「你真的很喜欢我啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0551.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 87)']
[cm]
「是的，非常喜欢，我爱慕着您」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="「是的，非常喜欢，我爱慕着您"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4373.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 88)']
[cm]
「我也喜欢你」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="「我也喜欢你」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0552.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 89)']
[cm]
「我爱您」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="「我爱您」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4374.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 90)']
[cm]
「我也爱你」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="「我也爱你」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4375.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 91)']
[cm]
「想死你了」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="「想死你了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0553.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 92)']
[cm]
「我也是……仅仅一个月却好像分别了多年一样……」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="「我也是……仅仅一个月却好像"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0554.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 93)']
[cm]
「明明知道还能再次相见……我一直不停地盼望着见到您……！」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="「明明知道还能再次相见……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "data2/画像/ev/lun09c.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(2, %["file" => "data2/画像/ev/lun09c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4376.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 94)']
[cm]
「谢谢……！」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="「谢谢……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0555.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 95)']
[cm]
「露娜大人……！」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 96)']
[cm]
　我握住了她的手，她也回握了我的手。
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="我握住了她的手，她也回握了我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0556.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 97)']
[cm]
「因为知道还能相见……所以想微笑着度过这段日子，但是在想见您的时候却听不到您的声音，内心十分痛苦……」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="「因为知道还能相见……所以想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0557.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 98)']
[cm]
「见到您真是太幸福了……我喜欢您……！」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="「见到您真是太幸福了……我喜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4377.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 99)']
[cm]
「我也喜欢你……最喜欢你了……希望你一直待在我身边……！」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="「我也喜欢你……最喜欢你了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4378.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 100)']
[cm]
「我爱你……因为我爱你……！」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="「我爱你……因为我爱你……！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0558.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 101)']
[cm]
「露娜大人……！」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4379.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 102)']
[cm]
「现在……我不是你的主人，就这样爱我也可以……！」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="「现在……我不是你的主人，就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0559.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 103)']
[cm]
「露娜……」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="「露娜……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0560.ogg")']
[eval exp='global.QReader.unit("本編/l12_03a", 104)']
[cm]
「露娜！」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="「露娜！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE207", "storage" => "data5/効果音/se207.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["file" => "none"], "render" => true]], [%["fade" => "rule:300:wipe_09:$00"]])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp='global.QImages.update(2, %["file" => "none"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg32d.png"], "render" => true]], [%["fade" => "rule:300:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg32d.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 105)']
[cm]
　直呼其名使得爱意更加高涨，再也抑制不住，我们互相拥抱，用最大力气互相拥抱。
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="直呼其名使得爱意更加高涨，再"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03a", 106)']
[cm]
　无数次唇齿相接，互相渴望的心情将我们引向更深的行为。
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="无数次唇齿相接，互相渴望的心"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "none"]], %["name" => "se01", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "false", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "@abmp:1be2e8efa5133184d067155f", "pri" => "900", "rep0" => "dpng_fixed/data2/画像/bg/ec02.png"], "render" => true]], [%["fade" => "cut"]])']
[eval exp='global.QImages.update(4, %["show" => "false", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "@abmp:1be2e8efa5133184d067155f", "pri" => "900", "rep0" => "dpng_fixed/data2/画像/bg/ec02.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "true"], "render" => true]], [%["fade" => "cut", "wait" => "click:2000"]])']
[eval exp='global.QCleanup.refresh("avg", ["シャッターエンド"], false)']
[eval exp='global.QImages.update(4, %["show" => "true"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["clear" => "def"], "render" => false], %["kind" => "image", "id" => 2, "props" => %["clear" => "def"], "render" => false], %["kind" => "image", "id" => 3, "props" => %["clear" => "def"], "render" => false], %["kind" => "image", "id" => 4, "props" => %["clear" => "def"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["clear" => "def", "storage" => ""], "render" => false], %["kind" => "actor", "id" => 2, "props" => %["clear" => "def", "storage" => ""], "render" => false], %["kind" => "actor", "id" => 3, "props" => %["clear" => "def", "storage" => ""], "render" => false], %["kind" => "actor", "id" => 4, "props" => %["clear" => "def", "storage" => ""], "render" => false], %["kind" => "actor", "id" => 5, "props" => %["clear" => "def", "storage" => ""], "render" => false], %["kind" => "actor", "id" => 6, "props" => %["clear" => "def", "storage" => ""], "render" => false], %["kind" => "actor", "id" => 7, "props" => %["clear" => "def", "storage" => ""], "render" => false]], [%["fade" => "catch"]])']
[eval exp='global.QCleanup.refresh("avg", ["シャッターエンド2"], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QChapter.leave("avg")']
[eval exp='global.QRoutes.advance("本編/l12_03a")']
[s]
