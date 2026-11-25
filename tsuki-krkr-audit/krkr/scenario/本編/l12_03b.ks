
*MAIN
[eval exp='global.QChapter.enter("avg")']
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/l12_03b", 0, 0)']
[scenetitle arg="\"敬语废除令发布（二十分钟内撤回）\"|\"12月下旬\""]
[eval exp='global.SceneName = "敬语废除令发布（二十分钟内撤回）"']
[eval exp='global.QSystem.sceneCheckpoint("本編/l12_03b")']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/l12_03b")']
[if exp='Q.ResultInt==1']
[qscene file="本編/l12_03b"]
[if exp='Q.ResultBtnInt[0]==1']
[eval exp='global.QRoutes.advance("本編/l12_03b")']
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
[qlie tag="savefilter" arg="1"]
[eval exp='global.QFx.prepareUnit("avg", [], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun12a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun12a.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "BGM42", "storage" => "data1/音楽/bgm42.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 0)']
[cm]
　我让露娜横躺在床上，然后从上面凝视着她。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="我让露娜横躺在床上，然后从上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 1)']
[cm]
　如果以膝枕的样子把露娜推倒的话，会被抱怨「背好痛」吧，所以我就把露娜抱到了柔软的床上。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="如果以膝枕的样子把露娜推倒的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 2)']
[cm]
　我不知道在这之后该做什么，之后想着「就是这种事吧」，很自然地先解开了纽扣。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="我不知道在这之后该做什么，之"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 3)']
[cm]
　说实话我自己从来没有想过这种事，所以我也不知道该怎么办，但是把露娜抱到床上的是我……
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="说实话我自己从来没有想过这种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 4)']
[cm]
　在我暂时思考的时候，一直看着旁边的露娜大人向我这边看了过来。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="在我暂时思考的时候，一直看着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4380.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 5)']
[cm]
「你……」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="「你……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0561.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 6)']
[cm]
「啊，在」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="「啊，在」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4381.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 7)']
[cm]
「……为什么要用敬语？」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="「……为什么要用敬语？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0562.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 8)']
[cm]
「刚才我用敬语了？啊，是真的。真是敬语啊」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="「刚才我用敬语了？啊，是真的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4382.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 9)']
[cm]
「已经知道的话就改过来吧」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="「已经知道的话就改过来吧」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0563.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 10)']
[cm]
「诶，我做不到啊。用了快十个月敬语了」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="「诶，我做不到啊。用了快十个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4383.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 11)']
[cm]
「该不会……你稍微叫下我的名字看看」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="「该不会……你稍微叫下我的名"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0564.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 12)']
[cm]
「露娜」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="「露娜」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 13)']
[cm]
　我把大人咽了下去，D的发音从嘴里漏了出来，是因为在那一瞬间我被瞪了一眼。
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="我把大人咽了下去，D的发音从"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4384.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 14)']
[cm]
「只是让你叫下我的名字而已，没问题吗。即使保持着这种关系，我和你之间应该不需要用敬语吧」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="「只是让你叫下我的名字而已，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0565.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 15)']
[cm]
「是这样的吗」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="「是这样的吗」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4385.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 16)']
[cm]
「你啊，才刚说完你就又来了。我从里想奈那听说了，你是那个傲慢男人的弟弟吧？虽说是旁系，不过既然是大藏家的人，在面对我的时候应该没有必要顾虑我。而且你我还是同龄人，不要再用敬语了」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="「你啊，才刚说完你就又来了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0566.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 17)']
[cm]
「是，我已经明白了」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="「是，我已经明白了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4386.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 18)']
[cm]
「你现在非要这样是吧，就是这幅用着敬语的口吻，像是在瞧不起我啊。这已经是在戏弄我的身份了，让我们平等地对话吧」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="「你现在非要这样是吧，就是这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0567.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 19)']
[cm]
「做不到啊，我从见到您开始就一直作为您的佣人在服侍着您」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="「做不到啊，我从见到您开始就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4387.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 20)']
[cm]
「唔，我虽然真的很喜欢你，不过根深蒂固到这种程度让我也感到不安啊。到底是什么样的教育才会让那个傲慢男人的弟弟如此谦虚」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="「唔，我虽然真的很喜欢你，不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0568.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 21)']
[cm]
「关于我的成长经历早晚会说的，因为比一般的经历而言，这会让气氛变得沉重不已，所以我想现在还是优先说轻松的话题」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="「关于我的成长经历早晚会说的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4388.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 22)']
[cm]
「强行命令你的话，的确可以让你不要用敬语，不过这样一来就没什么意义了……」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="「强行命令你的话，的确可以让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 23)']
[cm]
　露娜唠唠叨叨地考虑了对策后，嘟囔了句「真是没办法啊」。
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="露娜唠唠叨叨地考虑了对策后，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 24)']
[cm]
　这是怎么了，我虽然没有感到露娜在生气，不过……呃，脸好像很红？
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="这是怎么了，我虽然没有感到露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4389.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 25)']
[cm]
「直说吧，你是我的恋人吧」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="「直说吧，你是我的恋人吧」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0569.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 26)']
[cm]
「啊，是的，是这样」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="「啊，是的，是这样」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 27)']
[cm]
　真是直截了当啊，面对面说话，感觉非常不好意思。我明白了露娜脸红的理由。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="真是直截了当啊，面对面说话，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4390.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 28)']
[cm]
「今后向各种各样的人介绍的机会会逐步增加，那个时候对我用敬语会给我带来麻烦的。你要有作为我樱小路露娜恋人的自觉性，然后去接触包括我在内的社会」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="「今后向各种各样的人介绍的机"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 29)']
[cm]
　原来如此，如果要成为露娜的恋人，从今往后就必须要锻炼自己的气魄和胆量啊。
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="原来如此，如果要成为露娜的恋"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0570.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 30)']
[cm]
「唔嗯，知道了。以后会注意的，虽然可能会在刹那间自然而然地说出来」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="「唔嗯，知道了。以后会注意的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4391.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 31)']
[cm]
「嗯。不错啊，这不是改过来了吗，今后也要保持这个调子」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="「嗯。不错啊，这不是改过来了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 32)']
[cm]
　在我当佣人的时候，自己作为露娜的恋人而使用敬语向他人介绍的话，会感到不安的。今后即使我以朝日的身份见人，也要为了做得像一个配得上露娜的男人而将其谨记在心。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="在我当佣人的时候，自己作为露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4392.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 33)']
[cm]
「那么，第一阶段已经结束了，我还有一个要求」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="「那么，第一阶段已经结束了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0571.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 34)']
[cm]
「唔嗯，好啊，什么都可以说」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="「唔嗯，好啊，什么都可以说」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4393.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 35)']
[cm]
「虽然从你那个哥哥那听过名字，不过我还没有收到你正式的自我介绍」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="「虽然从你那个哥哥那听过名字"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0572.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 36)']
[cm]
「啊」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="「啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 37)']
[cm]
　是真的，因为至今为止还没有遇到过露娜一次，所以这件事完全给忘了。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="是真的，因为至今为止还没有遇"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4394.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 38)']
[cm]
「作为你的恋人，我想从你那得到正式的寒暄啊」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="「作为你的恋人，我想从你那得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0573.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 39)']
[cm]
「如你所说，迟到了真是抱歉，那么再次介绍一次。我是大藏家的次子游星。出生在曼彻斯特，喜欢的人是樱小路露娜小姐，尊敬的是让我的世界发生改变的让」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="「如你所说，迟到了真是抱歉，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4395.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 40)']
[cm]
「樱小路家的小女露娜，将来的梦想是当一名设计师。虽然对除了服装以外的东西没什么兴趣，不过最近觉得试着陷入恋爱其中也不错。其它的爱好是比起我自己，更明白你那边的事」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="「樱小路家的小女露娜，将来的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0574.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 41)']
[cm]
「还有，我想再重新告白一次，我想和露娜你交往」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="「还有，我想再重新告白一次，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4396.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 42)']
[cm]
「我接受了，我喜欢你」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="「我接受了，我喜欢你」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 43)']
[cm]
　互相自我介绍结束后，我们扑哧地微笑着，这样就算是做了正式交往的申请了。
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="互相自我介绍结束后，我们扑哧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0575.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 44)']
[cm]
「真开心，因为在公馆的时候连续以『不纯洁的行为非我所求』为理由被拒绝，所以我也没能说出喜欢这样的言辞」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="「真开心，因为在公馆的时候连"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4397.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 45)']
[cm]
「因为你知道可以正式交往了，这不是很好吗。我发现自己喜欢同性后，你知道我一个人苦恼到了什么程度了吗」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="「因为你知道可以正式交往了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0576.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 46)']
[cm]
「啊。是，是啊，我可能真是做了对不起你的事。要陷入与同性交往当中，真是要有相当的勇气才行啊」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="「啊。是，是啊，我可能真是做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4398.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 47)']
[cm]
「即便如此，你还是我所认可的人，那个时候我有多紧张你应该很清楚」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="「即便如此，你还是我所认可的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0577.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 48)']
[cm]
「抱歉」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="「抱歉」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 49)']
[cm]
　我老实道歉了，因为那天的露娜实在是太可爱了。
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="我老实道歉了，因为那天的露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 50)']
[cm]
　但是如果说了这样的话，露娜说不定会生气，不过被说了「想要不纯洁的关系」之类的话，所以等同于做了同样忐忑不安的事啊。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="但是如果说了这样的话，露娜说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4399.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 51)']
[cm]
「比、比起这个啊……」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="「比、比起这个啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0578.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 52)']
[cm]
「诶？」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4400.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 53)']
[cm]
「如果光是嘴上说『不纯洁的行为』，那么现在正在做的就是……」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="「如果光是嘴上说『不纯洁的行"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0579.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 54)']
[cm]
「啊……是、是这样啊」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="「啊……是、是这样啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 55)']
[cm]
　这种事被说出来了，心情很激动，所以希望露娜不要再说了。
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="这种事被说出来了，心情很激动"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 56)']
[cm]
　啊，不……变激动才比较好。在作为朝日的时候，感觉差点就要献身于露娜了，现在献身的立场倒是反过来了。
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="啊，不……变激动才比较好。在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0580.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 57)']
[cm]
「那么那个……现在让我们继续下去吧」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="「那么那个……现在让我们继续"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4401.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 58)']
[cm]
「虽然这么直白感觉很困扰，不过也不会拒绝，随你喜欢好了」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="「虽然这么直白感觉很困扰，不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 59)']
[cm]
　露娜错开了目光，我想这一定相当不好意思。
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="露娜错开了目光，我想这一定相"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0581.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 60)']
[cm]
「向这种心理状态下的露娜问那种事真是不好意思……」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="「向这种心理状态下的露娜问那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4402.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 61)']
[cm]
「嗯，怎么了？我说过不要客气了吧，正面上我吧」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="「嗯，怎么了？我说过不要客气"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0582.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 62)']
[cm]
「你知道在这之后要怎么继续吗？我在曼彻斯特时没有上过保健体育的短期课程……因为没有兴趣，所以自己也没有去学习」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="「你知道在这之后要怎么继续吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4403.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 63)']
[cm]
「你对着年少纯真的少女问了些什么，而且还要让没有经验的我给你启蒙？」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="「你对着年少纯真的少女问了些"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0583.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 64)']
[cm]
「只有这个现在没有时间去调查，真是抱歉」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="「只有这个现在没有时间去调查"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4404.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 65)']
[cm]
「嘛，我也不知道你的成长经历，为了彼此我也不抱怨什么了……其他女性怎样我也不知道，但我的心情还算不错」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="「嘛，我也不知道你的成长经历"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0584.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 66)']
[cm]
「是那样吗？」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="「是那样吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4405.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 67)']
[cm]
「我想要成为朝日你第一次的对象」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="「我想要成为朝日你第一次的对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 68)']
[cm]
　这是……怎么回事，明明希望我成为游星的人就是露娜。
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="这是……怎么回事，明明希望我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4406.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 69)']
[cm]
「那么，首先试着脱掉衣服如何，不要说『自己脱吧』这种话」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="「那么，首先试着脱掉衣服如何"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0585.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 70)']
[cm]
「……可以吗」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="「……可以吗」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4407.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 71)']
[cm]
「明明是自己说出来的话，现在你要闹哪样，我可要剥光你的衣服了」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="「明明是自己说出来的话，现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE208", "storage" => "data5/効果音/se208.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFx.effectUpdate(%["motion" => "振動"],"effect")']
[eval exp='global.QFx.deferEffect(%["motion" => "振動"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 72)']
[cm]
　露娜猛地抓住了我的衬衫，但是一定是觉得自己搞错了什么，不停地摇着头。
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="露娜猛地抓住了我的衬衫，但是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0586.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 73)']
[cm]
「我只是想确认一下，能否看看对这个一无所知的露娜的肌肤」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="「我只是想确认一下，能否看看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 74)']
[cm]
　果然，露娜有些出乎预料，眼睛都瞪圆了
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="果然，露娜有些出乎预料，眼睛"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 75)']
[cm]
　露娜一直对在他人面前露出自己的肌肤很抵触，就连穿泳装也仅仅是因为想要穿给我看，如果我一下子太过主动或许会吓着她吧。
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="露娜一直对在他人面前露出自己"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 76)']
[cm]
　难道她是在嫌我啰嗦吗，能否把我的举动理解成好意，要看她本人怎么想了……
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="难道她是在嫌我啰嗦吗，能否把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4408.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 77)']
[cm]
「别人看的话我肯定很讨厌。说实话，如果只是纯粹对此抱着兴趣来看我的话，我光看见那个人的脸就会感觉很讨厌」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="「别人看的话我肯定很讨厌。说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4409.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 78)']
[cm]
「但如果是你的话就没事了，我的身心对你毫无保留」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="「但如果是你的话就没事了，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0587.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 79)']
[cm]
「露娜……」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="「露娜……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 80)']
[cm]
　露娜对于我说的话并没有表示反对。
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="露娜对于我说的话并没有表示反"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0588.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 81)']
[cm]
「那么就借你这句话，就凭露娜发自内心向我敞开一切的心意」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="「那么就借你这句话，就凭露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4410.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 82)']
[cm]
「嗯，我这边已经准备好了」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="「嗯，我这边已经准备好了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0589.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 83)']
[cm]
「我要掀开了」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="「我要掀开了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun12b.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun12b.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 84)']
[cm]
　掀开衬衫，露娜比布料更白皙的肌肤显露了出来。
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="掀开衬衫，露娜比布料更白皙的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 85)']
[cm]
　真漂亮啊……没有一点晒过的痕迹，就像是还没沾染过别人的足迹的雪原一样。
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="真漂亮啊……没有一点晒过的痕"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4411.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 86)']
[cm]
「啊……」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="「啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 87)']
[cm]
　露娜的目光一边微妙地移动着，一边想要用手掩盖住，但似乎想到了这样不行，所以马上就把手放回了原来的位置。
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="露娜的目光一边微妙地移动着，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4412.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 88)']
[cm]
「不过，你是因为那个吧，果然对于脱衣服已经很熟练了」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="「不过，你是因为那个吧，果然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0590.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 89)']
[cm]
「为什么是『果然』？」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="「为什么是『果然』？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4413.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 90)']
[cm]
「因为自己也穿过，所以知道具体脱衣服的方法吧」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="「因为自己也穿过，所以知道具"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0591.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 91)']
[cm]
「唔嗯，现在说出穿过女装的话题，气氛可能会变得很微妙」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="「唔嗯，现在说出穿过女装的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4414.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 92)']
[cm]
「很适合你」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="「很适合你」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 93)']
[cm]
　我对此并不高兴。她是想要改变话题，而我看着她的身体，也找到了合适的话题开头。
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="我对此并不高兴。她是想要改变"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0592.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 94)']
[cm]
「这个内衣，难道说很合你的口味？因为洗衣服的时候经常轮到这个内衣」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="「这个内衣，难道说很合你的口"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4415.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 95)']
[cm]
「即使是你弄错了，也不要对公馆的大伙说这样的话。我还会原谅你的，要是你被起诉的话肯定会输的哦？」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="「即使是你弄错了，也不要对公"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE826", "storage" => "data5/効果音/se826.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 96)']
[cm]
　是这样……因为是露娜，所以我才会无所顾忌地这样说道，有点太不小心了。
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="是这样……因为是露娜，所以我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4416.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 97)']
[cm]
「嘛，不过现在因为这个已经不怎么害羞了。好了，来吧」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="「嘛，不过现在因为这个已经不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 98)']
[cm]
　趁着露娜做好觉悟的期间……我试着把手放在了内衣上。
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="趁着露娜做好觉悟的期间……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4417.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 99)']
[cm]
「原来如此，你的第一手就是这个吗。哼，和我预想的一样啊」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="「原来如此，你的第一手就是这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0593.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 100)']
[cm]
「就像将棋一样」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="「就像将棋一样」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4418.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 101)']
[cm]
「这也像是一种胜负吧，我给你一些声音好了」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="「这也像是一种胜负吧，我给你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 102)']
[cm]
　声音会出现吗……
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="声音会出现吗……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0594.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 103)']
[cm]
「那么接下来……对了，我要摸你的肌肤了」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="「那么接下来……对了，我要摸"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4419.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 104)']
[cm]
「肌肤？」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="「肌肤？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0595.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 105)']
[cm]
「嗯，就像露娜说了想要成为我的第一次的对象一样——」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="「嗯，就像露娜说了想要成为我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4420.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 106)']
[cm]
「不是你，是朝日」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="「不是你，是朝日」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0596.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 107)']
[cm]
「嗯，那么，就像说过想要做得到朝日第一次的人一样，我也会因为自己是第一个抚摸露娜肌肤的人而感到高兴」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="「嗯，那么，就像说过想要做得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4421.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 108)']
[cm]
「……嘛，的确是第一次啊。如果除了量尺寸的时候紧贴着摸过我的八千代的话」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="「……嘛，的确是第一次啊。如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0597.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 109)']
[cm]
「不要在恋人的面前说别的女人」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="「不要在恋人的面前说别的女人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4422.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 110)']
[cm]
「少女吗，你对八千代的嫉妒心还是那么强烈啊」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="「少女吗，你对八千代的嫉妒心"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 111)']
[cm]
　嗯，很强烈。即使是现在，对于自己能否胜过她，还是感到不安。
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="嗯，很强烈。即使是现在，对于"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 112)']
[cm]
　因为后悔，我带着露娜正式允许我触摸她的这份自信，用手指摸了下她的脖子。
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="因为后悔，我带着露娜正式允许"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4423.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 113)']
[cm]
「嗯……」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 114)']
[cm]
　虽然说不怎么了解这类知识，不过为了让男人和女人高兴该怎么做才好之类的，尽管曾经在课上学过，可惜没记住多少罢了。
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="虽然说不怎么了解这类知识，不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 115)']
[cm]
　不过这不是恋人之间的枕边话，所以并没有教过如何脱衣服之类的东西，作为知识的一角，剩下的只有爱抚的方法了。
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="不过这不是恋人之间的枕边话，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 116)']
[cm]
　我继续着手指的动作，然后用舌头舔向露娜的脖颈。
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="我继续着手指的动作，然后用舌"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4424.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 117)']
[cm]
「哼嗯……」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="「哼嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 118)']
[cm]
　沿着锁骨，肩部的线条，闭合的腋下，一路舔下去。
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="沿着锁骨，肩部的线条，闭合的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4425.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 119)']
[cm]
「嗯嗯，哼嗯……哈，嗬……好痒」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="「嗯嗯，哼嗯……哈，嗬……好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 120)']
[cm]
　每当我舔到胸部附近时，她的呼吸就会微微地紊乱起来，身体也会随之轻微地颤抖。
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="每当我舔到胸部附近时，她的呼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 121)']
[cm]
　肌肤变红了……说是露娜的特征，其实把这种兴奋感当作视觉比较易懂。
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="肌肤变红了……说是露娜的特征"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 122)']
[cm]
　虽然感觉有点可怜，不过这对于现在的我来说难得一见。不管怎样，这毕竟是我的第一次，我并不知道怎样做才算对。
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="虽然感觉有点可怜，不过这对于"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 123)']
[cm]
　虽然考虑过内衣很碍事要不要脱掉，不过现在还没有得到她的允许，所以我继续舔着正在露出部分的肌肤。我抱着要把她露出的肌肤全部都舔一遍的想法，用舌头舔来舔去。
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="虽然考虑过内衣很碍事要不要脱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4426.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 124)']
[cm]
「啊，嗯，啊……啊，哈……哈，哈哈，你在这种时候都很细心啊……小心地对待着我的身体的心意，正在向我传递着……」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="「啊，嗯，啊……啊，哈……哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4427.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 125)']
[cm]
「嗯……嗯啊，唔……像这样一心一意的舔着我啊……你简直就像一只温顺的狗……呵呵，这不是很可爱吗……嗯啊」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="「嗯……嗯啊，唔……像这样一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 126)']
[cm]
　肌肤现在相当的红，露娜越来越兴奋了。
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="肌肤现在相当的红，露娜越来越"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 127)']
[cm]
　虽然不怎么明白，不过只是舔着上半身就有这种反应吗？还是说这个就是正确的做法？露娜现在很高兴吗？
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="虽然不怎么明白，不过只是舔着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0598.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 128)']
[cm]
「你现在舒服吗？这个做法正确吗？」
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="「你现在舒服吗？这个做法正确"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4428.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 129)']
[cm]
「你……不要来问我……凭你自己的感觉继续做……」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="「你……不要来问我……凭你自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0599.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 130)']
[cm]
「嗯……」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 131)']
[cm]
　我本来就是打算要顺从主人的，既然露娜都说了我像狗一样，那么我就用这个形象继续吧。我文雅且顺从地像是只为了让主人高兴那样用舌头舔着肌肤……
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="我本来就是打算要顺从主人的，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4429.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 132)']
[cm]
「嗯……唔，总觉得……比你更加具有黏性……」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="「嗯……唔，总觉得……比你更"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 133)']
[cm]
　我充分地向胸部顶端粘附唾液，比起舔来，更像有意识地去描……还多次一边确认她的反应，一边去寻找使她气息紊乱的地方。
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="我充分地向胸部顶端粘附唾液，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4430.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 134)']
[cm]
「嗯，嗯嗯……啊！住，住手，越来越痒了……嗯，哈……哈啊，嗯……」
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="「嗯，嗯嗯……啊！住，住手，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4431.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 135)']
[cm]
「唔，咕啊……嗯，这是什么……嗯嗯，啊……呀，你……等，哈……嗯嗯！」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="「唔，咕啊……嗯，这是什么…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4432.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 136)']
[cm]
「哈啊，啊啊……我，我的肌肤好像……有点奇怪，这么痒是怎……唔啊，啊哈啊」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="「哈啊，啊啊……我，我的肌肤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 137)']
[cm]
　让女性兴奋就是这样吗，还是说露娜的身体很容易有反应？
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="让女性兴奋就是这样吗，还是说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 138)']
[cm]
　不管怎样，目前好像很成功。那么下一个阶段是……
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="不管怎样，目前好像很成功。那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0600.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 139)']
[cm]
「我还想要舔别的地方」
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="「我还想要舔别的地方」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4433.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 140)']
[cm]
「原、原来如此……全交给你吧」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="「原、原来如此……全交给你吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0601.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 141)']
[cm]
「所以，我想要脱掉你的制服」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="「所以，我想要脱掉你的制服」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4434.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 142)']
[cm]
「啊，我明明打算要先一步脱掉朝日的制服……！」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="「啊，我明明打算要先一步脱掉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 143)']
[cm]
　露娜依旧对朝日恋恋不舍啊，稍微感到了一丝不安。
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="露娜依旧对朝日恋恋不舍啊，稍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun12c.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun12c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4435.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 144)']
[cm]
「哼哼，哼哼哼……这可真是让我感觉到害羞了啊？」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="「哼哼，哼哼哼……这可真是让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 145)']
[cm]
　不要紧吧。虽然看上去是在笑，不过我相信她不是在生气。为了遮羞而笑的话我会感觉很高兴。
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="不要紧吧。虽然看上去是在笑，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0602.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 146)']
[cm]
「那么接下来……」
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="「那么接下来……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4436.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 147)']
[cm]
「等下等下等下，等下等下等下等下」
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="「等下等下等下，等下等下等下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 148)']
[cm]
　我把脸贴向露娜的腹部，结果被露娜用手按住了头。我的头被牢牢抓着，虽然力量很弱，不过这认真的感情传达到了我这，所以我没办法抵抗。
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="我把脸贴向露娜的腹部，结果被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0603.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 149)']
[cm]
「放弃会比较好吗？露娜讨厌的事情我不会做的」
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="「放弃会比较好吗？露娜讨厌的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4437a.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 150)']
[cm]
「并不是讨厌。对象是你的话我就不会拒绝，不过如果这里被舔的话，我会因为不知道会变成什么样而感到……害怕，我想要先做一下心理准备……」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="「并不是讨厌。对象是你的话我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0604.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 151)']
[cm]
「啊，话说在我揭露性别的时候，你好像也让我等你做好心理准备来着？露娜你难道是」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="「啊，话说在我揭露性别的时候"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun12d.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun12d.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4438.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 152)']
[cm]
「难道你想说我是怕了吗」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="「难道你想说我是怕了吗」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 153)']
[cm]
　很难把话说得太直接，所以我轻轻地点了点头，露娜一脸通红地瞪着我。
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="很难把话说得太直接，所以我轻"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4439.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 154)']
[cm]
「平常我才不会觉得害怕。只是，如果允许我作解释的话，那就是因为我也是第一次恋爱」
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="「平常我才不会觉得害怕。只是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0605.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 155)']
[cm]
「嗯。我非常的高兴」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="「嗯。我非常的高兴」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4440.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 156)']
[cm]
「我也很高兴。如果你能稍微了解我的感受的话，我就会想让你察觉到那份因为是初恋，而且对方还是同性，以在不知道你是异性的情况下，抱着不知如何是好而感到不安并且无可奈何的心情」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="「我也很高兴。如果你能稍微了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0606.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 157)']
[cm]
「没关系的，我从一开始就没有要责备你」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="「没关系的，我从一开始就没有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4441.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 158)']
[cm]
「能听到你那么说真是帮了大忙。说实话，关于你要对我坦白的时候我反省过，如果要是我选择那时候听你坦白，可能就不会像这次这样被分开了」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="「能听到你那么说真是帮了大忙"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0607.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 159)']
[cm]
「我们彼此在与人的交际方面还有很多不成熟的地方，没什么要反省的」
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="「我们彼此在与人的交际方面还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun12c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun12c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 160)']
[cm]
　因为感觉到了满满地爱意，所以我抱紧着露娜的肚子，亲吻了她的肚脐。甜甜的气息从露娜的嘴里溢了出来。
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="因为感觉到了满满地爱意，所以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4442.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 161)']
[cm]
「现在做的事……感觉有点舒服」
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="「现在做的事……感觉有点舒服"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0608.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 162)']
[cm]
「心理准备做好了？」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="「心理准备做好了？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4443.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 163)']
[cm]
「正面来上吧」
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="「正面来上吧」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 164)']
[cm]
　既然说了感觉舒服，那么我就继承这份好意吧。我用舌头舔着露娜的整个腹部，唾液形成的道路就像是蜗牛爬过的痕迹一样。
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="既然说了感觉舒服，那么我就继"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4444.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 165)']
[cm]
「嗯，呵呵，哈哈啊……好，好痒。哈哈，嗯，呼啊……嗯嗯，呼……」
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="「嗯，呵呵，哈哈啊……好，好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4445.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 166)']
[cm]
「哈哈，哈哈哈……不要舔腋下，嗯……停，停下……嗯，哈啊，嗯嗯……！等，等……嗯嗯，嗯啊！」
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="「哈哈，哈哈哈……不要舔腋下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 167)']
[cm]
　露娜的肚子好漂亮啊……居然没有一点赘肉。其实，看起来让人很担心它会折断……
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="露娜的肚子好漂亮啊……居然没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4446.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 168)']
[cm]
「嗯，等等，我变得好奇怪……嗯，哈啊，嗯嗯，呀……奇，奇怪的声音漏了出来……呀啊！」
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="「嗯，等等，我变得好奇怪……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4447.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 169)']
[cm]
「嗯，呼啊，哈啊……嗯，嗯嗯，嗯啊，啊……住，住手……嗯，嗯啊……唔，唔唔……」
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="「嗯，呼啊，哈啊……嗯，嗯嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4448.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 170)']
[cm]
「我，我说了等等就给我等一等……嗯嗯，啊……唔嗯……嗯嗯！」
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="「我，我说了等等就给我等一等"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0609.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 171)']
[cm]
「可是，我们已经不是主从关系了」
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="「可是，我们已经不是主从关系"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4449.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 172)']
[cm]
「唔唔，我的朝日不可能那么狂妄……嗯啊，嗯嗯嗯……哈，哈啊」
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="「唔唔，我的朝日不可能那么狂"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 173)']
[cm]
　虽然露娜在一直抱怨，不过我不是朝日，所以无视了。
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="虽然露娜在一直抱怨，不过我不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 174)']
[cm]
　作为无视的替代，我盯上了穿在吊带袜上的内裤。布料中心部分的颜色变浓了起来。
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="作为无视的替代，我盯上了穿在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 175)']
[cm]
　霍普特曼老师曾说过，可以确认女性的真心一共有两种方法。一个是鞋跟发出的声音有多大，另一个就是内衣的颜色是什么。
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="霍普特曼老师曾说过，可以确认"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 176)']
[cm]
　一想到老师的脸，我就想起了那从来没有认真地听过上课的内容。如果想让女性的身体舒服起来，就必须要确认她的反应并温柔的对待她，然后时常给予她激情的爱就可以了。
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="一想到老师的脸，我就想起了那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 177)']
[cm]
　我试着用两根手指慢慢地压在了露娜的内裤上。
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="我试着用两根手指慢慢地压在了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4450.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 178)']
[cm]
「嗯，啊啊……！摸，摸之前我希望你能说一声……」
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="「嗯，啊啊……！摸，摸之前我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0610.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 179)']
[cm]
「用一句话来概括，就是不要向少女问这样的问题」
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="「用一句话来概括，就是不要向"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4451.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 180)']
[cm]
「回答正确……不过我的朝日从来不会说这种耍小聪明的话……嗯，嗯嗯，嗯嗯……嗯啊！」
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="「回答正确……不过我的朝日从"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 181)']
[cm]
　随着我不断扭动着手指，露娜的声音也慢慢地高涨了起来。
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="随着我不断扭动着手指，露娜的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 182)']
[cm]
　不止如此，缠绕在手指上的粘液量也增加了。这也算是好事吧。
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="不止如此，缠绕在手指上的粘液"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4452.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 183)']
[cm]
「嗯，呼……嗯嗯，呼，呵呵……这种笨拙的手法也不错……因为很像朝日，所以我很放心」
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="「嗯，呼……嗯嗯，呼，呵呵…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 184)']
[cm]
　我明明不是朝日，扭动扭动。
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="我明明不是朝日，扭动扭动。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4453a.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 185)']
[cm]
「哈啊，呀……声音漏出来……嗯！唔唔……呀！ 呀，哈啊，嗯嗯……！」
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="「哈啊，呀……声音漏出来……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4454.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 186)']
[cm]
「虽、虽然不怎么明白……不过这、这个已经够了……嗯嗯……继续到下一步吧」
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="「虽、虽然不怎么明白……不过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0611.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 187)']
[cm]
「下一步？」
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="「下一步？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun12c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun12c.png"])']
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4455.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 188)']
[cm]
「让你的身体有的而我没有的东西，进入到只有我有的地方，才是最终目标吧……好了来吧」
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="「让你的身体有的而我没有的东"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 189)']
[cm]
　就这样可以脱掉她的内裤吗，露娜好像很生气的样子。
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="就这样可以脱掉她的内裤吗，露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 190)']
[cm]
　不过，作为在这之前要处理的问题是……
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="不过，作为在这之前要处理的问"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0612.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 191)']
[cm]
「那个，我已经知道你的意思了，我想我也能理解要干些什么了」
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="「那个，我已经知道你的意思了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4456.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 192)']
[cm]
「不理解的话会让我很困扰，我今天强烈希望和你合为一体」
*__tsuki_read_192
[eval exp="global.QReader.arm()"]
[p page="「不理解的话会让我很困扰，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0613.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 193)']
[cm]
「但是说不定最后我会不得不放弃，总觉得我没办法做好准备」
*__tsuki_read_193
[eval exp="global.QReader.arm()"]
[p page="「但是说不定最后我会不得不放"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4457.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 194)']
[cm]
「准备？你不愿意吗」
*__tsuki_read_194
[eval exp="global.QReader.arm()"]
[p page="「准备？你不愿意吗」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0614.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 195)']
[cm]
「完全没有不愿意的想法。只是那个，指的是身体方面的准备」
*__tsuki_read_195
[eval exp="global.QReader.arm()"]
[p page="「完全没有不愿意的想法。只是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4458.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 196)']
[cm]
「不明白。那种东西百闻不如一见，让我看看吧」
*__tsuki_read_196
[eval exp="global.QReader.arm()"]
[p page="「不明白。那种东西百闻不如一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0615.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 197)']
[cm]
「太不好意思了，不行的」
*__tsuki_read_197
[eval exp="global.QReader.arm()"]
[p page="「太不好意思了，不行的」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun12d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun12d.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 198)']
[cm]
　露娜的表情变固执了。我很明白她想要说什么，但是到目前为止的流程都很自然，我没办法在没有情调的情况下脱衣服。
*__tsuki_read_198
[eval exp="global.QReader.arm()"]
[p page="露娜的表情变固执了。我很明白"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4459.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 199)']
[cm]
「也就是说你想要看我的身体，却不愿意让我看你的身体……虽然我很想批评你几句，但是现在更在意你的身体。总之先商量一下你那边的问题吧」
*__tsuki_read_199
[eval exp="global.QReader.arm()"]
[p page="「也就是说你想要看我的身体，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0616.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 200)']
[cm]
「不，那个，没有起来」
*__tsuki_read_200
[eval exp="global.QReader.arm()"]
[p page="「不，那个，没有起来」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4460.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 201)']
[cm]
「什么没有起来？」
*__tsuki_read_201
[eval exp="global.QReader.arm()"]
[p page="「什么没有起来？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0617.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 202)']
[cm]
「…………」
*__tsuki_read_202
[eval exp="global.QReader.arm()"]
[p page="「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 203)']
[cm]
　虽然我知道周围没有任何人，不过我害怕这么普通地说出来，所以在她耳边悄悄说道。
*__tsuki_read_203
[eval exp="global.QReader.arm()"]
[p page="虽然我知道周围没有任何人，不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4461.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 204)']
[cm]
「什么，勃起？」
*__tsuki_read_204
[eval exp="global.QReader.arm()"]
[p page="「什么，勃起？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE811", "storage" => "data5/効果音/se811.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 205)']
[cm]
　但是我所担心的情况被她完全粉碎了。还以为露娜可能会比较讨厌这类的单词，所以我才小声说给她听。
*__tsuki_read_205
[eval exp="global.QReader.arm()"]
[p page="但是我所担心的情况被她完全粉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4462.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 206)']
[cm]
「我也没什么经验，并不知道相对应的处理方法，你之前有没有勃起过？」
*__tsuki_read_206
[eval exp="global.QReader.arm()"]
[p page="「我也没什么经验，并不知道相"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0618.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 207)']
[cm]
「我不想听到露娜你说那个单词……从下次开始请用指示代词好吗……」
*__tsuki_read_207
[eval exp="global.QReader.arm()"]
[p page="「我不想听到露娜你说那个单词"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 208)']
[cm]
　虽然我心里很清楚把话说成这样是我不好，不过不用书面语恐怕露娜无法理解吧……
*__tsuki_read_208
[eval exp="global.QReader.arm()"]
[p page="虽然我心里很清楚把话说成这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4463.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 209)']
[cm]
「不，你把我过于神圣化了。虽然这让我觉得很光荣」
*__tsuki_read_209
[eval exp="global.QReader.arm()"]
[p page="「不，你把我过于神圣化了。虽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0619.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 210)']
[cm]
「啊，我想这才是主要问题。对我来说，我恐怕不会把露娜作为性欲对象吧」
*__tsuki_read_210
[eval exp="global.QReader.arm()"]
[p page="「啊，我想这才是主要问题。对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4464.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 211)']
[cm]
「我现在感觉心情很不爽啊。那算什么，你从来没有把我当成一个正常的女孩子来交往吗，那么我到底是怎么样的对象」
*__tsuki_read_211
[eval exp="global.QReader.arm()"]
[p page="「我现在感觉心情很不爽啊。那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0620.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 212)']
[cm]
「我把露娜看作一个我所尊敬和憧憬的对象，而且你的身体非常漂亮，所以把露娜看作一件艺术品的想法也比较强烈」
*__tsuki_read_212
[eval exp="global.QReader.arm()"]
[p page="「我把露娜看作一个我所尊敬和"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4465.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 213)']
[cm]
「心情大好」
*__tsuki_read_213
[eval exp="global.QReader.arm()"]
[p page="「心情大好」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 214)']
[cm]
　露娜横卧在床上，心满意足地向后仰了仰背，然后保持着这个姿势，指示我从制服口袋里拿出手机给她。
*__tsuki_read_214
[eval exp="global.QReader.arm()"]
[p page="露娜横卧在床上，心满意足地向"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4466.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 215)']
[cm]
「你说的不仅很有道理，而且还让我的心里充满了爱意，让我非常满意。好吧，我赌上樱小路露娜之名，一定会想办法解决你身体上的问题」
*__tsuki_read_215
[eval exp="global.QReader.arm()"]
[p page="「你说的不仅很有道理，而且还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 216)']
[cm]
　能做到吗。这时候已经让我有了「这个身体没有反应的话会给露娜带来耻辱」的巨大压力，我心中的兴奋感已经朝着反方向下降了。
*__tsuki_read_216
[eval exp="global.QReader.arm()"]
[p page="能做到吗。这时候已经让我有了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE649B", "loop" => "4", "storage" => "data5/効果音/se649b.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4467.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 217)']
[cm]
「只要用手机查询一下这个单词的话……咕，看到多余的图像了。我现在心情非常不爽……不过问题倒是解决了」
*__tsuki_read_217
[eval exp="global.QReader.arm()"]
[p page="「只要用手机查询一下这个单词"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4468.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 218)']
[cm]
「看起来是因为性兴奋而且引起的现象，也就是说只要能够调查清楚你的性嗜好就能解决。目前为止你的身体在什么场合下反应过？」
*__tsuki_read_218
[eval exp="global.QReader.arm()"]
[p page="「看起来是因为性兴奋而且引起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0621.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 219)']
[cm]
「我没、没有注意过这种事啊……女性的裸体在素描图上倒是见得不少，在此之前也没有想过想要得到这样的经验……」
*__tsuki_read_219
[eval exp="global.QReader.arm()"]
[p page="「我没、没有注意过这种事啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE649B", "storage" => "data5/効果音/se649b.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4469.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 220)']
[cm]
「你可以感到荣幸了，居然让我忍受耻辱查询那么猥琐的图像，看看这个就可以解决了」
*__tsuki_read_220
[eval exp="global.QReader.arm()"]
[p page="「你可以感到荣幸了，居然让我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0622.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 221)']
[cm]
「迷人的外国小姐啊」
*__tsuki_read_221
[eval exp="global.QReader.arm()"]
[p page="「迷人的外国小姐啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE649B", "storage" => "data5/効果音/se649b.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4470.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 222)']
[cm]
「因为你是在外国长大的，所以这个方法应该会很好用才对，外国人的图像不行吗……那么日本人如何」
*__tsuki_read_222
[eval exp="global.QReader.arm()"]
[p page="「因为你是在外国长大的，所以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0623.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 223)']
[cm]
「或许这个身体要去做手术才行」
*__tsuki_read_223
[eval exp="global.QReader.arm()"]
[p page="「或许这个身体要去做手术才行"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE649B", "storage" => "data5/効果音/se649b.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4471.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 224)']
[cm]
「真是冷静……那么二次元的如何」
*__tsuki_read_224
[eval exp="global.QReader.arm()"]
[p page="「真是冷静……那么二次元的如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0624.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 225)']
[cm]
「眼睛和胸部好大」
*__tsuki_read_225
[eval exp="global.QReader.arm()"]
[p page="「眼睛和胸部好大」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun12d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun12d.png"])']
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4472.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 226)']
[cm]
「让你产生性兴奋似乎相当麻烦啊……嗯，等等，也就是说能让你感觉到羞耻心的话就可以了吧？就连我在被脱光衣服的时候也是害羞地无法正视你的脸」
*__tsuki_read_226
[eval exp="global.QReader.arm()"]
[p page="「让你产生性兴奋似乎相当麻烦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0625.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 227)']
[cm]
「是……这回事吗？」
*__tsuki_read_227
[eval exp="global.QReader.arm()"]
[p page="「是……这回事吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 228)']
[cm]
　被要求脱掉衣服的话，的确会感到很不好意思，但是感觉过一段时间之后就会跟露娜一样习以为常。
*__tsuki_read_228
[eval exp="global.QReader.arm()"]
[p page="被要求脱掉衣服的话，的确会感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4473.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 229)']
[cm]
「我已经想象到你那羞涩的脸了，现在马上给我把假发戴上」
*__tsuki_read_229
[eval exp="global.QReader.arm()"]
[p page="「我已经想象到你那羞涩的脸了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0626.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 230)']
[cm]
「诶？」
*__tsuki_read_230
[eval exp="global.QReader.arm()"]
[p page="「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 231)']
[cm]
　现在这个情况是出乎我意料之外的选择，这让我不由得呆住了。
*__tsuki_read_231
[eval exp="global.QReader.arm()"]
[p page="现在这个情况是出乎我意料之外"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 232)']
[cm]
　露娜似乎不打算要放弃，看起来是认真的。
*__tsuki_read_232
[eval exp="global.QReader.arm()"]
[p page="露娜似乎不打算要放弃，看起来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0627.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 233)']
[cm]
「呃，假发的话就在那边……现在就戴？为什么？」
*__tsuki_read_233
[eval exp="global.QReader.arm()"]
[p page="「呃，假发的话就在那边……现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4474.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 234)']
[cm]
「你难道不相信我吗，现在给我好好听话，毫无疑问，我有自信能让你兴奋起来」
*__tsuki_read_234
[eval exp="global.QReader.arm()"]
[p page="「你难道不相信我吗，现在给我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 235)']
[cm]
　我想不会兴奋起来……比起这个，我可不想以这种事兴奋起来。
*__tsuki_read_235
[eval exp="global.QReader.arm()"]
[p page="我想不会兴奋起来……比起这个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 236)']
[cm]
　但是露娜的眼神中没有开玩笑的色彩，所以我不情愿地把假发戴了上去。
*__tsuki_read_236
[eval exp="global.QReader.arm()"]
[p page="但是露娜的眼神中没有开玩笑的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE153", "storage" => "data5/効果音/se153.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4475.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 237)']
[cm]
「朝日」
*__tsuki_read_237
[eval exp="global.QReader.arm()"]
[p page="「朝日」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 238)']
[cm]
　这是像樱花盛开那样充满着欣喜的声音。
*__tsuki_read_238
[eval exp="global.QReader.arm()"]
[p page="这是像樱花盛开那样充满着欣喜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4476.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 239)']
[cm]
「我好想你……可以的话，我更想见到穿着女仆装以及制服的你，只有现在我允许你保持这个样子。我心爱的朝日」
*__tsuki_read_239
[eval exp="global.QReader.arm()"]
[p page="「我好想你……可以的话，我更"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0628.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 240)']
[cm]
「大、大藏游星的存在意义是不是变弱了？」
*__tsuki_read_240
[eval exp="global.QReader.arm()"]
[p page="「大、大藏游星的存在意义是不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4477.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 241)']
[cm]
「朝日在和我说话的时候不会用这种平等的说话方式，给我好好地用敬语，给我做回朝日」
*__tsuki_read_241
[eval exp="global.QReader.arm()"]
[p page="「朝日在和我说话的时候不会用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 242)']
[cm]
　我呆住了，这孩子究竟在说些什么啊。
*__tsuki_read_242
[eval exp="global.QReader.arm()"]
[p page="我呆住了，这孩子究竟在说些什"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0629.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 243)']
[cm]
「不要用敬语，叫我要有做恋人的自觉的是露娜你啊？」
*__tsuki_read_243
[eval exp="global.QReader.arm()"]
[p page="「不要用敬语，叫我要有做恋人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4478.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 244)']
[cm]
「这是个一个很普通的问题。取下假发状态下的你，连日常会话都会用敬语吧。因为这非常有问题所以我让你注意下」
*__tsuki_read_244
[eval exp="global.QReader.arm()"]
[p page="「这是个一个很普通的问题。取"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4479.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 245)']
[cm]
「但是通过到目前为止与你的对话来看，你那个坏毛病已经改掉了吧。我只是不想连轻松聊天都要让你如此郑重其事。也就是说现在还是做回朝日吧」
*__tsuki_read_245
[eval exp="global.QReader.arm()"]
[p page="「但是通过到目前为止与你的对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 246)']
[cm]
　说得好像有道理又好像没有道理，我无法说出过于不满的话。
*__tsuki_read_246
[eval exp="global.QReader.arm()"]
[p page="说得好像有道理又好像没有道理"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4480.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 247)']
[cm]
「那么关于约定好的性兴奋问题，首先……」
*__tsuki_read_247
[eval exp="global.QReader.arm()"]
[p page="「那么关于约定好的性兴奋问题"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0630.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 248)']
[cm]
「诶？」
*__tsuki_read_248
[eval exp="global.QReader.arm()"]
[p page="「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4481.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 249)']
[cm]
「让我看看你的胸部」
*__tsuki_read_249
[eval exp="global.QReader.arm()"]
[p page="「让我看看你的胸部」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0631.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 250)']
[cm]
「哈？」
*__tsuki_read_250
[eval exp="global.QReader.arm()"]
[p page="「哈？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4482.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 251)']
[cm]
「就是字面上的意思，把衬衫卷起来，我想看你的胸部」
*__tsuki_read_251
[eval exp="global.QReader.arm()"]
[p page="「就是字面上的意思，把衬衫卷"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 252)']
[cm]
　露娜现在的语调和当主人时用的语调一样
*__tsuki_read_252
[eval exp="global.QReader.arm()"]
[p page="露娜现在的语调和当主人时用的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0632.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 253)']
[cm]
「不，那个。总感觉以这个打扮去执行这个命令好害羞」
*__tsuki_read_253
[eval exp="global.QReader.arm()"]
[p page="「不，那个。总感觉以这个打扮"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4483.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 254)']
[cm]
「我说了给我用敬语，还有快让我看胸部」
*__tsuki_read_254
[eval exp="global.QReader.arm()"]
[p page="「我说了给我用敬语，还有快让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0633.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 255)']
[cm]
「好，好害羞」
*__tsuki_read_255
[eval exp="global.QReader.arm()"]
[p page="「好，好害羞」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 256)']
[cm]
　我不由得别开了目光。然后在这时，我注意到了一个非常不得了的事实在侵袭着我的身体。
*__tsuki_read_256
[eval exp="global.QReader.arm()"]
[p page="我不由得别开了目光。然后在这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE812", "storage" => "data5/効果音/se812.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 257)']
[cm]
　我的那个正在慢慢变大……！
*__tsuki_read_257
[eval exp="global.QReader.arm()"]
[p page="我的那个正在慢慢变大……！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 258)']
[cm]
　这非常糟糕，我越是想不能这样，身体就越是有反应，而且这种情况被发现的话……！
*__tsuki_read_258
[eval exp="global.QReader.arm()"]
[p page="这非常糟糕，我越是想不能这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4484.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 259)']
[cm]
「胸部不愿意的话腿也可以，把裤子脱了」
*__tsuki_read_259
[eval exp="global.QReader.arm()"]
[p page="「胸部不愿意的话腿也可以，把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE134A", "storage" => "data5/効果音/se134a.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0634.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 260)']
[cm]
「诶诶！？」
*__tsuki_read_260
[eval exp="global.QReader.arm()"]
[p page="「诶诶！？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4485.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 261)']
[cm]
「没看到我现在是什么样子吗？我说脱就快脱」
*__tsuki_read_261
[eval exp="global.QReader.arm()"]
[p page="「没看到我现在是什么样子吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0635.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 262)']
[cm]
「不、不行。我办不到」
*__tsuki_read_262
[eval exp="global.QReader.arm()"]
[p page="「不、不行。我办不到」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4486.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 263)']
[cm]
「为什么，今后我们也要做『连理枝』吧？而且不把衣服脱掉不就没办法携手并进了吗」
*__tsuki_read_263
[eval exp="global.QReader.arm()"]
[p page="「为什么，今后我们也要做『连"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0636.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 264)']
[cm]
「正如我刚才所说，我的那个还没有勃起，所以不行的」
*__tsuki_read_264
[eval exp="global.QReader.arm()"]
[p page="「正如我刚才所说，我的那个还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE021", "storage" => "data5/効果音/se021.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4487.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 265)']
[cm]
「哦哦」
*__tsuki_read_265
[eval exp="global.QReader.arm()"]
[p page="「哦哦」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE103", "storage" => "data5/効果音/se103.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFx.effectUpdate(%["motion" => "振動"],"effect")']
[eval exp='global.QFx.deferEffect(%["motion" => "振動"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 266)']
[cm]
　下一个瞬间，一只手以非常不合常理的速度抓住了我的那个。我连抵抗和害羞的时间都没有。
*__tsuki_read_266
[eval exp="global.QReader.arm()"]
[p page="下一个瞬间，一只手以非常不合"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0637.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 267)']
[cm]
「呀啊」
*__tsuki_read_267
[eval exp="global.QReader.arm()"]
[p page="「呀啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 268)']
[cm]
　啊。而且在这十个月间我进行了彻底的练习，现在已经在不经意间就会从嘴中发出女孩子版的悲鸣。
*__tsuki_read_268
[eval exp="global.QReader.arm()"]
[p page="啊。而且在这十个月间我进行了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4488.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 269)']
[cm]
「朝日，那里变的很大了吧？」
*__tsuki_read_269
[eval exp="global.QReader.arm()"]
[p page="「朝日，那里变的很大了吧？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 270)']
[cm]
　我的那个被露娜用手温柔地握住。第一次被摸着，而且还被肆意地玩弄着，使我的那个变得越来越大了。
*__tsuki_read_270
[eval exp="global.QReader.arm()"]
[p page="我的那个被露娜用手温柔地握住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0638.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 271)']
[cm]
「那、那种地方，不可以用手去抓……露娜大人」
*__tsuki_read_271
[eval exp="global.QReader.arm()"]
[p page="「那、那种地方，不可以用手去"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4489.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 272)']
[cm]
「你称呼我为『大人』了吧？」
*__tsuki_read_272
[eval exp="global.QReader.arm()"]
[p page="「你称呼我为『大人』了吧？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 273)']
[cm]
　露娜非常高兴，我的心完全变回了朝日。
*__tsuki_read_273
[eval exp="global.QReader.arm()"]
[p page="露娜非常高兴，我的心完全变回"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4490.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 274)']
[cm]
「用了强硬的手段真是抱歉。但是为了让你兴奋起来以及让你认同的方法，只有这一个了」
*__tsuki_read_274
[eval exp="global.QReader.arm()"]
[p page="「用了强硬的手段真是抱歉。但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4491.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 275)']
[cm]
「看到这样的你，连我好像都兴奋了起来。看，这样不就能插进来了吗？」
*__tsuki_read_275
[eval exp="global.QReader.arm()"]
[p page="「看到这样的你，连我好像都兴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0639.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 276)']
[cm]
「唔唔……是」
*__tsuki_read_276
[eval exp="global.QReader.arm()"]
[p page="「唔唔……是」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4492.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 277)']
[cm]
「似乎还在抵抗，试着说下自己的名字吧。如果错了我就用手捏你的那个」
*__tsuki_read_277
[eval exp="global.QReader.arm()"]
[p page="「似乎还在抵抗，试着说下自己"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3269.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 278)']
[cm]
「小仓朝日……」
*__tsuki_read_278
[eval exp="global.QReader.arm()"]
[p page="「小仓朝日……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4493.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 279)']
[cm]
「好像很不满啊」
*__tsuki_read_279
[eval exp="global.QReader.arm()"]
[p page="「好像很不满啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 280)']
[cm]
　我那个的前端被露娜用手指捏住了，身体无意识地振动了起来。
*__tsuki_read_280
[eval exp="global.QReader.arm()"]
[p page="我那个的前端被露娜用手指捏住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3270.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 281)']
[cm]
「小仓朝日」
*__tsuki_read_281
[eval exp="global.QReader.arm()"]
[p page="「小仓朝日」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4494.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 282)']
[cm]
「嗯，不错。那么我们开始干吧」
*__tsuki_read_282
[eval exp="global.QReader.arm()"]
[p page="「嗯，不错。那么我们开始干吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 283)']
[cm]
　露娜渴望着与我融为一体。虽然我对既高兴又复杂的心情感到困惑，但还是把姿势变成了容易结合的样子。
*__tsuki_read_283
[eval exp="global.QReader.arm()"]
[p page="露娜渴望着与我融为一体。虽然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4495.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 284)']
[cm]
「还有，可能的话，穿上女仆装就更好了」
*__tsuki_read_284
[eval exp="global.QReader.arm()"]
[p page="「还有，可能的话，穿上女仆装"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3271.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 285)']
[cm]
「是，我会服从露娜大人所说的话……」
*__tsuki_read_285
[eval exp="global.QReader.arm()"]
[p page="「是，我会服从露娜大人所说的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun13a.png"], "render" => true]], [%["fade" => "rule:800:wipe_08:$00"]])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun13a.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4496.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 286)']
[cm]
「朝日的身上长着一个奇怪的东西……」
*__tsuki_read_286
[eval exp="global.QReader.arm()"]
[p page="「朝日的身上长着一个奇怪的东"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 287)']
[cm]
　虽然是自己说出来的，但露娜大人还是盯着顶在自己入口处的那个并皱起了眉头。
*__tsuki_read_287
[eval exp="global.QReader.arm()"]
[p page="虽然是自己说出来的，但露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3272.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 288)']
[cm]
「那个，我感觉还是不要看比较好」
*__tsuki_read_288
[eval exp="global.QReader.arm()"]
[p page="「那个，我感觉还是不要看比较"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4497.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 289)']
[cm]
「就保持这样吧。说实话，看着有异物要进入自己的身体里，感觉还是很恐怖的」
*__tsuki_read_289
[eval exp="global.QReader.arm()"]
[p page="「就保持这样吧。说实话，看着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 290)']
[cm]
　换成不容易让露娜大人看见的体位会比较好吗。但是裙子有点碍事，而且我们都认为这个姿势是最容易能插进去的，所以希望露娜大人能够原谅我。
*__tsuki_read_290
[eval exp="global.QReader.arm()"]
[p page="换成不容易让露娜大人看见的体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4498.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 291)']
[cm]
「嘛，而且一想到要和朝日合为一体，我就不知道能不能忍得住了」
*__tsuki_read_291
[eval exp="global.QReader.arm()"]
[p page="「嘛，而且一想到要和朝日合为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3273.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 292)']
[cm]
「那个，我从刚才开始就有一个疑问。露娜大人你在我是朝日的时候经常叫名字，但是在我是游星的时候却从来没有叫过我的名字吧？」
*__tsuki_read_292
[eval exp="global.QReader.arm()"]
[p page="「那个，我从刚才开始就有一个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4499.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 293)']
[cm]
「是这样吗，我不记得了」
*__tsuki_read_293
[eval exp="global.QReader.arm()"]
[p page="「是这样吗，我不记得了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3274.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 294)']
[cm]
「我还记得。请不要在叫我『你』了，请叫我『游星』」
*__tsuki_read_294
[eval exp="global.QReader.arm()"]
[p page="「我还记得。请不要在叫我『你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4500.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 295)']
[cm]
「我现在还很害羞」
*__tsuki_read_295
[eval exp="global.QReader.arm()"]
[p page="「我现在还很害羞」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 296)']
[cm]
　露娜大人把脸朝一边扭了过去。
*__tsuki_read_296
[eval exp="global.QReader.arm()"]
[p page="露娜大人把脸朝一边扭了过去。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4501.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 297)']
[cm]
「我在心里把大藏游星放在了自己未婚夫的位置上。就像是我从以前就听说过很多次的，热恋已久的未婚夫一样」
*__tsuki_read_297
[eval exp="global.QReader.arm()"]
[p page="「我在心里把大藏游星放在了自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3275.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 298)']
[cm]
「这真是，感觉有点高兴啊。好害羞」
*__tsuki_read_298
[eval exp="global.QReader.arm()"]
[p page="「这真是，感觉有点高兴啊。好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4502.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 299)']
[cm]
「而相对的，朝日则是我的恋人」
*__tsuki_read_299
[eval exp="global.QReader.arm()"]
[p page="「而相对的，朝日则是我的恋人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3276.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 300)']
[cm]
「我不明白是什么意思」
*__tsuki_read_300
[eval exp="global.QReader.arm()"]
[p page="「我不明白是什么意思」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 301)']
[cm]
　之前凑也说过类似的话，有必要这样把身份分成两个吗。
*__tsuki_read_301
[eval exp="global.QReader.arm()"]
[p page="之前凑也说过类似的话，有必要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4503.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 302)']
[cm]
「我打算长大以后再正式和大藏游星这个角色交往，所以先当好朋友好了。在长大之前我更想和朝日过那种笨蛋情侣日子，我是绝对不会把她让出去的。超喜欢，我爱你」
*__tsuki_read_302
[eval exp="global.QReader.arm()"]
[p page="「我打算长大以后再正式和大藏"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3277.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 303)']
[cm]
「我虽然很高兴不过请醒一醒，那两个是同一个人。游星也好朝日也好，都是同一个人」
*__tsuki_read_303
[eval exp="global.QReader.arm()"]
[p page="「我虽然很高兴不过请醒一醒，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4504.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 304)']
[cm]
「不对，绝对不对。这分明是一举两得」
*__tsuki_read_304
[eval exp="global.QReader.arm()"]
[p page="「不对，绝对不对。这分明是一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3278.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 305)']
[cm]
「现在让我把假发取下来好吗」
*__tsuki_read_305
[eval exp="global.QReader.arm()"]
[p page="「现在让我把假发取下来好吗」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4505.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 306)']
[cm]
「绝对不能取，这是命令。好，这样就行了，我从来不认为朝日会违抗我的命令」
*__tsuki_read_306
[eval exp="global.QReader.arm()"]
[p page="「绝对不能取，这是命令。好，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 307)']
[cm]
　虽然很不甘心，不过我的确不会违抗露娜大人，我作为朝日的心已经完全成形了。
*__tsuki_read_307
[eval exp="global.QReader.arm()"]
[p page="虽然很不甘心，不过我的确不会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4506.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 308)']
[cm]
「我还很想和朝日谈恋爱。我还在恋慕着我们的第一次接吻还有在空教室里互相拥抱时的兴奋。我们两人独处的时候，我希望你是朝日」
*__tsuki_read_308
[eval exp="global.QReader.arm()"]
[p page="「我还很想和朝日谈恋爱。我还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3279.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 309)']
[cm]
「哈啊」
*__tsuki_read_309
[eval exp="global.QReader.arm()"]
[p page="「哈啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4507.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 310)']
[cm]
「有气无力的回答啊。给我干脆点！」
*__tsuki_read_310
[eval exp="global.QReader.arm()"]
[p page="「有气无力的回答啊。给我干脆"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3280.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 311)']
[cm]
「是」
*__tsuki_read_311
[eval exp="global.QReader.arm()"]
[p page="「是」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 312)']
[cm]
　要实话我真想不穿女装。比起这个，事情变成这样，不仅仅是我，希望露娜大人也能认识到自己也是个变态。
*__tsuki_read_312
[eval exp="global.QReader.arm()"]
[p page="要实话我真想不穿女装。比起这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 313)']
[cm]
　但是露娜大人现在很高兴，好像无论如何都想让我当朝日，而且即使我反驳也一定听不进去，所以我放弃抵抗了。
*__tsuki_read_313
[eval exp="global.QReader.arm()"]
[p page="但是露娜大人现在很高兴，好像"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3281.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 314)']
[cm]
「啊。话说我注意到了一件很不得了的事」
*__tsuki_read_314
[eval exp="global.QReader.arm()"]
[p page="「啊。话说我注意到了一件很不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4508.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 315)']
[cm]
「这次又怎么了，如果在这个状态下还说没有勃起的话，下次我就用脚踩了」
*__tsuki_read_315
[eval exp="global.QReader.arm()"]
[p page="「这次又怎么了，如果在这个状"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 316)']
[cm]
　不，我不是M，毫无疑问。
*__tsuki_read_316
[eval exp="global.QReader.arm()"]
[p page="不，我不是M，毫无疑问。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3282.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 317)']
[cm]
「我在换衣服的时候想着，如果露娜大人能穿下明天比赛的衣服就好了，难得现在只穿着内衣」
*__tsuki_read_317
[eval exp="global.QReader.arm()"]
[p page="「我在换衣服的时候想着，如果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4509.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 318)']
[cm]
「我从一开始就注意到了，看来你缺少正处在性行为当中的意识呢」
*__tsuki_read_318
[eval exp="global.QReader.arm()"]
[p page="「我从一开始就注意到了，看来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 319)']
[cm]
　说的很对，不过也有更加重要的事在。
*__tsuki_read_319
[eval exp="global.QReader.arm()"]
[p page="说的很对，不过也有更加重要的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3283.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 320)']
[cm]
「这种行为做完我好像会筋疲力尽……明明我还需要作细微调整」
*__tsuki_read_320
[eval exp="global.QReader.arm()"]
[p page="「这种行为做完我好像会筋疲力"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4510.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 321)']
[cm]
「嗯，在担心明天的事吗。没问题的」
*__tsuki_read_321
[eval exp="global.QReader.arm()"]
[p page="「嗯，在担心明天的事吗。没问"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 322)']
[cm]
　我的手腕「嘭」地一声被轻轻地拍了一下，不知为何露娜大人这样拍我的手腕，让我感觉很安心。
*__tsuki_read_322
[eval exp="global.QReader.arm()"]
[p page="我的手腕「嘭」地一声被轻轻地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4511.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 323)']
[cm]
「你牺牲睡觉时间赶制出来的衣服吓人地合身」
*__tsuki_read_323
[eval exp="global.QReader.arm()"]
[p page="「你牺牲睡觉时间赶制出来的衣"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3284.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 324)']
[cm]
「但是，不管多么合身都需要调整吧？」
*__tsuki_read_324
[eval exp="global.QReader.arm()"]
[p page="「但是，不管多么合身都需要调"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4512.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 325)']
[cm]
「我试着在镜子面前转了一圈，完全没问题，简直是爱的神技啊。嘛，相信我吧」
*__tsuki_read_325
[eval exp="global.QReader.arm()"]
[p page="「我试着在镜子面前转了一圈，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 326)']
[cm]
　多少有些放心了，如果在展览会上的杰作有问题的话，露娜大人应该会先说出来吧。
*__tsuki_read_326
[eval exp="global.QReader.arm()"]
[p page="多少有些放心了，如果在展览会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4513.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 327)']
[cm]
「还有，也为明天要站在舞台上的我想一下吧。我在目前为止的一生当中，一直被禁止站到舞台上」
*__tsuki_read_327
[eval exp="global.QReader.arm()"]
[p page="「还有，也为明天要站在舞台上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3285.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 328)']
[cm]
「啊……」
*__tsuki_read_328
[eval exp="global.QReader.arm()"]
[p page="「啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4514.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 329)']
[cm]
「本来在我孤身一人的时候是不打算去当模特的。不和你融为一体的话我没办法鼓起勇气，希望你能借给我力量」
*__tsuki_read_329
[eval exp="global.QReader.arm()"]
[p page="「本来在我孤身一人的时候是不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 330)']
[cm]
　是啊……明天，露娜大人光辉般的未来就会开始。
*__tsuki_read_330
[eval exp="global.QReader.arm()"]
[p page="是啊……明天，露娜大人光辉般"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 331)']
[cm]
　既然露娜大人说了，为了这个未来必需要有勇气……也说了与我结合会获得勇气，那么我就倾注至今为止的全部思念与她融为一体吧。
*__tsuki_read_331
[eval exp="global.QReader.arm()"]
[p page="既然露娜大人说了，为了这个未"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3286.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 332)']
[cm]
「我明白了，那么开始吧。我最喜欢你了，露娜大人」
*__tsuki_read_332
[eval exp="global.QReader.arm()"]
[p page="「我明白了，那么开始吧。我最"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4515.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 333)']
[cm]
「嗯，我爱你」
*__tsuki_read_333
[eval exp="global.QReader.arm()"]
[p page="「嗯，我爱你」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 334)']
[cm]
　我用手用力地把贴在露娜大人私处的那个插了进去。
*__tsuki_read_334
[eval exp="global.QReader.arm()"]
[p page="我用手用力地把贴在露娜大人私"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun13b.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun13b.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4516.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 335)']
[cm]
「嗯……！」
*__tsuki_read_335
[eval exp="global.QReader.arm()"]
[p page="「嗯……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 336)']
[cm]
　虽然听说过这方面的事，不过果然还是会很疼。露娜大人的表情都痛苦地扭曲了。
*__tsuki_read_336
[eval exp="global.QReader.arm()"]
[p page="虽然听说过这方面的事，不过果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3287.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 337)']
[cm]
「露娜大人……」
*__tsuki_read_337
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4517.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 338)']
[cm]
「不要在意……因为疼就停下的话，可就没完没了了」
*__tsuki_read_338
[eval exp="global.QReader.arm()"]
[p page="「不要在意……因为疼就停下的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 339)']
[cm]
　的确，现在只有那个的前端插了进去，既然露娜大人说了不要在意的话……
*__tsuki_read_339
[eval exp="global.QReader.arm()"]
[p page="的确，现在只有那个的前端插了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 340)']
[cm]
　不仅仅是手，腰部也往上抬，以便我的那个进一步插入，向着那骑在我上面的那小小的身体靠过去。
*__tsuki_read_340
[eval exp="global.QReader.arm()"]
[p page="不仅仅是手，腰部也往上抬，以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4518.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 341)']
[cm]
「好，疼……不过，疼就说明现在正在深入。不错啊，朝日……」
*__tsuki_read_341
[eval exp="global.QReader.arm()"]
[p page="「好，疼……不过，疼就说明现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3288.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 342)']
[cm]
「是……但是，要是疼得受不了的话请马上说出来……疼得昏过去的话，明天就没办法上舞台了」
*__tsuki_read_342
[eval exp="global.QReader.arm()"]
[p page="「是……但是，要是疼得受不了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4519.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 343)']
[cm]
「真的会疼到让人昏过去吗……我现在似乎相信会昏过去……啊」
*__tsuki_read_343
[eval exp="global.QReader.arm()"]
[p page="「真的会疼到让人昏过去吗……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 344)']
[cm]
　我把那个满满地插进露娜的体内。
*__tsuki_read_344
[eval exp="global.QReader.arm()"]
[p page="我把那个满满地插进露娜的体内"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 345)']
[cm]
　现在确实是在往前插着。只是要想插到最后……只靠我一个人的力量……
*__tsuki_read_345
[eval exp="global.QReader.arm()"]
[p page="现在确实是在往前插着。只是要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3289.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 346)']
[cm]
「露、露娜大人……」
*__tsuki_read_346
[eval exp="global.QReader.arm()"]
[p page="「露、露娜大人……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4520.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 347)']
[cm]
「什……么？」
*__tsuki_read_347
[eval exp="global.QReader.arm()"]
[p page="「什……么？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3290.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 348)']
[cm]
「真是对不起……如果能把腰再降低一些的话……」
*__tsuki_read_348
[eval exp="global.QReader.arm()"]
[p page="「真是对不起……如果能把腰再"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4521.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 349)']
[cm]
「理所当然……这，这样……如何？」
*__tsuki_read_349
[eval exp="global.QReader.arm()"]
[p page="「理所当然……这，这样……如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 350)']
[cm]
　露娜大人亲自让异物插进自己的身体里，一边忍着疼痛一边沉着腰。
*__tsuki_read_350
[eval exp="global.QReader.arm()"]
[p page="露娜大人亲自让异物插进自己的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 351)']
[cm]
　肉被撕裂的触感传到了我这里。看到她痛苦的表情，我不由得背向了她的脸。
*__tsuki_read_351
[eval exp="global.QReader.arm()"]
[p page="肉被撕裂的触感传到了我这里。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4522.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 352)']
[cm]
「你觉得我很痛是吗……啊，好不容易硬起来的……嗯，哼……这样不就又会变回原来的样子了吗？」
*__tsuki_read_352
[eval exp="global.QReader.arm()"]
[p page="「你觉得我很痛是吗……啊，好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3291.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 353)']
[cm]
「诶……？」
*__tsuki_read_353
[eval exp="global.QReader.arm()"]
[p page="「诶……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4523.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 354)']
[cm]
「你看」
*__tsuki_read_354
[eval exp="global.QReader.arm()"]
[p page="「你看」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 355)']
[cm]
　露娜大人刚把手指伸出来，就把食指插到我的耳朵里开始玩弄。
*__tsuki_read_355
[eval exp="global.QReader.arm()"]
[p page="露娜大人刚把手指伸出来，就把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3292.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 356)']
[cm]
「啊，哇……嗯，好痒……」
*__tsuki_read_356
[eval exp="global.QReader.arm()"]
[p page="「啊，哇……嗯，好痒……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4524.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 357)']
[cm]
「是、是吧……？这样做你会很高兴吧……嗯！」
*__tsuki_read_357
[eval exp="global.QReader.arm()"]
[p page="「是、是吧……？这样做你会很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3293.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 358)']
[cm]
「露娜大人……」
*__tsuki_read_358
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4525.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 359)']
[cm]
「我会安抚着你……嗯，啊……所以你，在这期间赶快搞定」
*__tsuki_read_359
[eval exp="global.QReader.arm()"]
[p page="「我会安抚着你……嗯，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 360)']
[cm]
　虽然露娜忍着痛来关心我，让我感动不已……但是，现在不能让爱情占据心里，应该更加沉溺在爱欲之中。
*__tsuki_read_360
[eval exp="global.QReader.arm()"]
[p page="虽然露娜忍着痛来关心我，让我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 361)']
[cm]
　所以我把精神集中到了露娜大人的手指动作上……我试着把身体交给了这股快感。
*__tsuki_read_361
[eval exp="global.QReader.arm()"]
[p page="所以我把精神集中到了露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3294.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 362)']
[cm]
「呼啊，啊……好，好痒……露娜大人……」
*__tsuki_read_362
[eval exp="global.QReader.arm()"]
[p page="「呼啊，啊……好，好痒……露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4526.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 363)']
[cm]
「真可爱……非常的可爱，真是不错……嗯……！你看，似乎，那里又变硬了……」
*__tsuki_read_363
[eval exp="global.QReader.arm()"]
[p page="「真可爱……非常的可爱，真是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 364)']
[cm]
　就像露娜大人说的一样，我插在她体内的那个比起耳朵被玩弄之前变得更加硬了。
*__tsuki_read_364
[eval exp="global.QReader.arm()"]
[p page="就像露娜大人说的一样，我插在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 365)']
[cm]
　因为变得更硬了，所以我知道现在前进会容易些……还有我那个的前端稍微有点舒服……
*__tsuki_read_365
[eval exp="global.QReader.arm()"]
[p page="因为变得更硬了，所以我知道现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3295.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 366)']
[cm]
「露娜大人……」
*__tsuki_read_366
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4527.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 367)']
[cm]
「嗯……还差，一点……嗯啊，啊……！」
*__tsuki_read_367
[eval exp="global.QReader.arm()"]
[p page="「嗯……还差，一点……嗯啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3296.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 368)']
[cm]
「露娜大人……我爱，你……露娜大人……」
*__tsuki_read_368
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……我爱，你……露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4528.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 369)']
[cm]
「我，我会一口气把腰沉下去……你也，给我同时抬腰……知道吗？」
*__tsuki_read_369
[eval exp="global.QReader.arm()"]
[p page="「我，我会一口气把腰沉下去…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3297.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 370)']
[cm]
「好、好的……我会听从露娜大人的命令……！」
*__tsuki_read_370
[eval exp="global.QReader.arm()"]
[p page="「好、好的……我会听从露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4529.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 371)']
[cm]
「动手吧……嗯啊哈哈……一，二！」
*__tsuki_read_371
[eval exp="global.QReader.arm()"]
[p page="「动手吧……嗯啊哈哈……一，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun13c.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun13c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4530.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 372)']
[cm]
「啊，咕啊……！啊啊啊啊，嗯……！」
*__tsuki_read_372
[eval exp="global.QReader.arm()"]
[p page="「啊，咕啊……！啊啊啊啊，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 373)']
[cm]
　随着处女膜被捅破的声音响起，我和露娜合为了一体。
*__tsuki_read_373
[eval exp="global.QReader.arm()"]
[p page="随着处女膜被捅破的声音响起，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 374)']
[cm]
　可以靠视觉确认到，我们的身体紧贴到不留一丝缝隙。我还感觉到了她身体的重量。
*__tsuki_read_374
[eval exp="global.QReader.arm()"]
[p page="可以靠视觉确认到，我们的身体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4531.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 375)']
[cm]
「唔，咕……唔，唔唔嗯，唔嗯嗯……」
*__tsuki_read_375
[eval exp="global.QReader.arm()"]
[p page="「唔，咕……唔，唔唔嗯，唔嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3298.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 376)']
[cm]
「露娜大人……和我合为一体了，我感觉到了……露娜大人的体内」
*__tsuki_read_376
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……和我合为一体了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4532.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 377)']
[cm]
「这，这比什么都好……感觉，体力稍微有点用过头了……哈哈……」
*__tsuki_read_377
[eval exp="global.QReader.arm()"]
[p page="「这，这比什么都好……感觉，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4533.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 378)']
[cm]
「还有，非常的疼……虽然想要逞强撑过去，不过还是相当的疼啊……这种事，只会疼一次吧……」
*__tsuki_read_378
[eval exp="global.QReader.arm()"]
[p page="「还有，非常的疼……虽然想要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3299.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 379)']
[cm]
「我，我听说只会疼这一次。我想……以后应该不会疼了」
*__tsuki_read_379
[eval exp="global.QReader.arm()"]
[p page="「我，我听说只会疼这一次。我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4534.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 380)']
[cm]
「真的吗……？我听说导致疼痛的那层膜似乎会再生……一段时间内不做的话，好像会再次疼起来……？」
*__tsuki_read_380
[eval exp="global.QReader.arm()"]
[p page="「真的吗……？我听说导致疼痛"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3300.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 381)']
[cm]
「会、会怎样呢，详细的我也不知道。真是非常抱歉」
*__tsuki_read_381
[eval exp="global.QReader.arm()"]
[p page="「会、会怎样呢，详细的我也不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4535.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 382)']
[cm]
「我不知道做这种事的频率是多少……所以今后要一个月做一次，我可不想再有这种感觉了……」
*__tsuki_read_382
[eval exp="global.QReader.arm()"]
[p page="「我不知道做这种事的频率是多"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 383)']
[cm]
　一个月一次……这个次数对于我们这个年代的恋人来说，不知道是多了还是少了……
*__tsuki_read_383
[eval exp="global.QReader.arm()"]
[p page="一个月一次……这个次数对于我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4536.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 384)']
[cm]
「不过，先把肉体方面放在一边，我觉得精神方面变得很充实」
*__tsuki_read_384
[eval exp="global.QReader.arm()"]
[p page="「不过，先把肉体方面放在一边"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3301.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 385)']
[cm]
「诶？」
*__tsuki_read_385
[eval exp="global.QReader.arm()"]
[p page="「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4537.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 386)']
[cm]
「非常的可爱……我完全没想到和你在一起，心里会满足到这种程度」
*__tsuki_read_386
[eval exp="global.QReader.arm()"]
[p page="「非常的可爱……我完全没想到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3302.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 387)']
[cm]
「露娜大人……」
*__tsuki_read_387
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 388)']
[cm]
　我也一样，就这样在露娜大人的身体里，我的心也变得非常温暖。
*__tsuki_read_388
[eval exp="global.QReader.arm()"]
[p page="我也一样，就这样在露娜大人的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4538.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 389)']
[cm]
「不光是今天，以后我还想和你这样做，还想和你互相拥抱。想要许多许多」
*__tsuki_read_389
[eval exp="global.QReader.arm()"]
[p page="「不光是今天，以后我还想和你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3303.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 390)']
[cm]
「好的。这种机会以后应该还会有很多次，因为我不会再离开你了」
*__tsuki_read_390
[eval exp="global.QReader.arm()"]
[p page="「好的。这种机会以后应该还会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4539.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 391)']
[cm]
「是吗……那么继续下去吧，我不想再疼了。所以趁着今天多做几次，我想让自己习惯起来」
*__tsuki_read_391
[eval exp="global.QReader.arm()"]
[p page="「是吗……那么继续下去吧，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3304.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 392)']
[cm]
「啊是。啊，但是……请稍微等一下。那个，因为意识到了露娜大人的疼痛，所以身体又……」
*__tsuki_read_392
[eval exp="global.QReader.arm()"]
[p page="「啊是。啊，但是……请稍微等"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 393)']
[cm]
　我那个的硬度正在降低着。看到自己喜欢的人露出痛苦的表情，也是理所当然的。
*__tsuki_read_393
[eval exp="global.QReader.arm()"]
[p page="我那个的硬度正在降低着。看到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3305.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 394)']
[cm]
「这样下去会出来的……真是对不起，露娜大人能不能再玩弄玩弄我……那个，能不能再捉弄捉弄我……那个」
*__tsuki_read_394
[eval exp="global.QReader.arm()"]
[p page="「这样下去会出来的……真是对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4540.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 395)']
[cm]
「哈哈，没想到从你自己嘴里会说出这种话。你差不多也明白自己的嗜好是什么了吧」
*__tsuki_read_395
[eval exp="global.QReader.arm()"]
[p page="「哈哈，没想到从你自己嘴里会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 396)']
[cm]
　因为很害羞所以我没有回答。是的，真是对不起。
*__tsuki_read_396
[eval exp="global.QReader.arm()"]
[p page="因为很害羞所以我没有回答。是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4541.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 397)']
[cm]
「嘛，不过好不容易感觉到了对你的爱怜，不怎么想过于欺负你」
*__tsuki_read_397
[eval exp="global.QReader.arm()"]
[p page="「嘛，不过好不容易感觉到了对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3306.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 398)']
[cm]
「诶……是这样吗？」
*__tsuki_read_398
[eval exp="global.QReader.arm()"]
[p page="「诶……是这样吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4542.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 399)']
[cm]
「嗯。所以我会做我相应的努力……你也试着动起来吧」
*__tsuki_read_399
[eval exp="global.QReader.arm()"]
[p page="「嗯。所以我会做我相应的努力"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3307.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 400)']
[cm]
「努力、吗？」
*__tsuki_read_400
[eval exp="global.QReader.arm()"]
[p page="「努力、吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4543.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 401)']
[cm]
「来勇敢地创造羞耻吧，让你看看我的胸部」
*__tsuki_read_401
[eval exp="global.QReader.arm()"]
[p page="「来勇敢地创造羞耻吧，让你看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3308.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 402)']
[cm]
「诶」
*__tsuki_read_402
[eval exp="global.QReader.arm()"]
[p page="「诶」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun13d.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun13d.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4544.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 403)']
[cm]
「这个……怎么样？有没有，兴奋起来？」
*__tsuki_read_403
[eval exp="global.QReader.arm()"]
[p page="「这个……怎么样？有没有，兴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3309.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 404)']
[cm]
「啊……」
*__tsuki_read_404
[eval exp="global.QReader.arm()"]
[p page="「啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 405)']
[cm]
　又硬了，我心跳不由得加快了。
*__tsuki_read_405
[eval exp="global.QReader.arm()"]
[p page="又硬了，我心跳不由得加快了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 406)']
[cm]
　至今一直被露娜大人隐藏起来的肌肤，现在正在我的面前裸露着，因为这个原因使我更加兴奋了。
*__tsuki_read_406
[eval exp="global.QReader.arm()"]
[p page="至今一直被露娜大人隐藏起来的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4545.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 407)']
[cm]
「啊……我知道那个在我的体内变大了。看来是成功了」
*__tsuki_read_407
[eval exp="global.QReader.arm()"]
[p page="「啊……我知道那个在我的体内"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3310.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 408)']
[cm]
「啊，是……我好难为情啊」
*__tsuki_read_408
[eval exp="global.QReader.arm()"]
[p page="「啊，是……我好难为情啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4546.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 409)']
[cm]
「我也很难为情，所以这种程度你就忍耐一下吧……我想要继续下去」
*__tsuki_read_409
[eval exp="global.QReader.arm()"]
[p page="「我也很难为情，所以这种程度"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 410)']
[cm]
　这样的话动起来似乎就没有问题了，我尝试着在露娜大人体内做往返运动。
*__tsuki_read_410
[eval exp="global.QReader.arm()"]
[p page="这样的话动起来似乎就没有问题"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4547.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 411)']
[cm]
「嗯……！」
*__tsuki_read_411
[eval exp="global.QReader.arm()"]
[p page="「嗯……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 412)']
[cm]
　从这个声音里还是能够听出来很疼，但是我没有理睬继续做着。
*__tsuki_read_412
[eval exp="global.QReader.arm()"]
[p page="从这个声音里还是能够听出来很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4548.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 413)']
[cm]
「嗯唔，唔……唔，还、还有点疼……不过，就这样继续……！」
*__tsuki_read_413
[eval exp="global.QReader.arm()"]
[p page="「嗯唔，唔……唔，还、还有点"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3311.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 414)']
[cm]
「啊，是……我知道了」
*__tsuki_read_414
[eval exp="global.QReader.arm()"]
[p page="「啊，是……我知道了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 415)']
[cm]
　话虽如此，不过露娜大人的体内略显狭窄。
*__tsuki_read_415
[eval exp="global.QReader.arm()"]
[p page="话虽如此，不过露娜大人的体内"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 416)']
[cm]
　如果那个不具有相当的硬度，估计马上就会出来……说实话，听到这伴随着的疼痛声，我非常担心。
*__tsuki_read_416
[eval exp="global.QReader.arm()"]
[p page="如果那个不具有相当的硬度，估"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 417)']
[cm]
　这样的话，我想要接受露娜大人要帮助我的好意……
*__tsuki_read_417
[eval exp="global.QReader.arm()"]
[p page="这样的话，我想要接受露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3312.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 418)']
[cm]
「露娜大人……」
*__tsuki_read_418
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4549.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 419)']
[cm]
「嗯，呼唔，嗯嗯……什，什么……？」
*__tsuki_read_419
[eval exp="global.QReader.arm()"]
[p page="「嗯，呼唔，嗯嗯……什，什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小倉朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3313.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 420)']
[cm]
「请允许我玩弄您的身体」
*__tsuki_read_420
[eval exp="global.QReader.arm()"]
[p page="「请允许我玩弄您的身体」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4550.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 421)']
[cm]
「……诶……什、什么……？」
*__tsuki_read_421
[eval exp="global.QReader.arm()"]
[p page="「……诶……什、什么……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 422)']
[cm]
　我把手伸向了正在疼痛中的露娜大人，然后用手指捏住了她的乳头。
*__tsuki_read_422
[eval exp="global.QReader.arm()"]
[p page="我把手伸向了正在疼痛中的露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4551.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 423)']
[cm]
「呀啊……」
*__tsuki_read_423
[eval exp="global.QReader.arm()"]
[p page="「呀啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4552.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 424)']
[cm]
「你你你你……这是要做什么羞羞事……！？嗯，咕……唔唔……！」
*__tsuki_read_424
[eval exp="global.QReader.arm()"]
[p page="「你你你你……这是要做什么羞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3314.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 425)']
[cm]
「真、真是对不起……这个也是，那个，为了继续下去而必须要做的事……」
*__tsuki_read_425
[eval exp="global.QReader.arm()"]
[p page="「真、真是对不起……这个也是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4553.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 426)']
[cm]
「嗯嗯……那、那么我许可了……嗯，哼啊……！」
*__tsuki_read_426
[eval exp="global.QReader.arm()"]
[p page="「嗯嗯……那、那么我许可了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 427)']
[cm]
　我不断地用手指挑弄着她的乳头，这个行为让露娜大人的脸变得更加红了。
*__tsuki_read_427
[eval exp="global.QReader.arm()"]
[p page="我不断地用手指挑弄着她的乳头"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 428)']
[cm]
　但是这张害羞的脸让我更加兴奋了。
*__tsuki_read_428
[eval exp="global.QReader.arm()"]
[p page="但是这张害羞的脸让我更加兴奋"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3315.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 429)']
[cm]
「哈……哈，哈啊……这，这样……似乎就可以继续了……」
*__tsuki_read_429
[eval exp="global.QReader.arm()"]
[p page="「哈……哈，哈啊……这，这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 430)']
[cm]
　硬度继续增加的话就能好好地在露娜大人体内做活塞运动了，我慢慢地加快了运动速度。
*__tsuki_read_430
[eval exp="global.QReader.arm()"]
[p page="硬度继续增加的话就能好好地在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4554.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 431)']
[cm]
「是，是吗，太好了……嗯，哈啊……唔，唔唔，嗯……咕啊……」
*__tsuki_read_431
[eval exp="global.QReader.arm()"]
[p page="「是，是吗，太好了……嗯，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4555.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 432)']
[cm]
「最，最后……哈哈，最后一步是什么……嗯……嗯，嗯嗯……唔唔，嗯……！」
*__tsuki_read_432
[eval exp="global.QReader.arm()"]
[p page="「最，最后……哈哈，最后一步"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4556.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 433)']
[cm]
「不……我知道到了最后会是……嗯，哈啊……什么……我想看，朝日射出的瞬间……」
*__tsuki_read_433
[eval exp="global.QReader.arm()"]
[p page="「不……我知道到了最后会是…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3316.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 434)']
[cm]
「我，我是被看的那方吗……！？」
*__tsuki_read_434
[eval exp="global.QReader.arm()"]
[p page="「我，我是被看的那方吗……！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 435)']
[cm]
　其实在露娜大人说之前我就注意到了，每次在她身体内运动，我都会感觉到有什么东西在压迫着我。
*__tsuki_read_435
[eval exp="global.QReader.arm()"]
[p page="其实在露娜大人说之前我就注意"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 436)']
[cm]
　这个东西非常可怕……我每继续一次抽插，都会感觉到一种无法控制的冲动在不断地膨胀。
*__tsuki_read_436
[eval exp="global.QReader.arm()"]
[p page="这个东西非常可怕……我每继续"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4557.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 437)']
[cm]
「我虽然……知道得不是太过详细，不过听说过你们会有一种无法控制的欲望……」
*__tsuki_read_437
[eval exp="global.QReader.arm()"]
[p page="「我虽然……知道得不是太过详"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4558.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 438)']
[cm]
「到了那个瞬间……会很舒服吧？」
*__tsuki_read_438
[eval exp="global.QReader.arm()"]
[p page="「到了那个瞬间……会很舒服吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3317.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 439)']
[cm]
「唔……」
*__tsuki_read_439
[eval exp="global.QReader.arm()"]
[p page="「唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 440)']
[cm]
　这个我也听说过。所以很害怕。
*__tsuki_read_440
[eval exp="global.QReader.arm()"]
[p page="这个我也听说过。所以很害怕。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 441)']
[cm]
　但是我不得不认同露娜大人所说的话，实际上我身体的动作速度正在变快，现在已经完全停不下来了。
*__tsuki_read_441
[eval exp="global.QReader.arm()"]
[p page="但是我不得不认同露娜大人所说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4559.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 442)']
[cm]
「难道说……嗯嗯，呼唔……你现在也，很舒服吗……？」
*__tsuki_read_442
[eval exp="global.QReader.arm()"]
[p page="「难道说……嗯嗯，呼唔……你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3318.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 443)']
[cm]
「唔唔……啊，是……恐怕，是这么一回事……」
*__tsuki_read_443
[eval exp="global.QReader.arm()"]
[p page="「唔唔……啊，是……恐怕，是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4560.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 444)']
[cm]
「呵，呵呵，真期待啊……我……呼，哈啊……真想看到朝日你变得最舒服的那个瞬间……」
*__tsuki_read_444
[eval exp="global.QReader.arm()"]
[p page="「呵，呵呵，真期待啊……我…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 445)']
[cm]
　诶……
*__tsuki_read_445
[eval exp="global.QReader.arm()"]
[p page="诶……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4561.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 446)']
[cm]
「想必一定很可爱吧……呵呵，呵呵呵……我会好好地看着那个瞬间……嗯！嗯嗯，嗯……嗯嗯嗯！之后我会充分地疼爱你」
*__tsuki_read_446
[eval exp="global.QReader.arm()"]
[p page="「想必一定很可爱吧……呵呵，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 447)']
[cm]
　为什么要考虑这么过分的事……明明知道那种样子被看到的话，会让我很不好意思的。
*__tsuki_read_447
[eval exp="global.QReader.arm()"]
[p page="为什么要考虑这么过分的事……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 448)']
[cm]
　不过我也无法在这里停下……感觉自己的身体里有什么东西马上想要出来。
*__tsuki_read_448
[eval exp="global.QReader.arm()"]
[p page="不过我也无法在这里停下……感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4562.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 449)']
[cm]
「还有可能的话，我想听你的声音……骗人的也可以，希望你能娇喘……」
*__tsuki_read_449
[eval exp="global.QReader.arm()"]
[p page="「还有可能的话，我想听你的声"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3319.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 450)']
[cm]
「我做不到……还有不行的……请不要看，我那样的脸……」
*__tsuki_read_450
[eval exp="global.QReader.arm()"]
[p page="「我做不到……还有不行的……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4563.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 451)']
[cm]
「不要以为只有你一个人……？我的条件也一样……哈啊，嗯……现，现在也是正在被你看着……」
*__tsuki_read_451
[eval exp="global.QReader.arm()"]
[p page="「不要以为只有你一个人……？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3320.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 452)']
[cm]
「诶……那个是……？」
*__tsuki_read_452
[eval exp="global.QReader.arm()"]
[p page="「诶……那个是……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4564.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 453)']
[cm]
「我的疼痛也缓和了很多，总觉得……感觉有点变了……所以，你也……」
*__tsuki_read_453
[eval exp="global.QReader.arm()"]
[p page="「我的疼痛也缓和了很多，总觉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3321.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 454)']
[cm]
「啊，是……」
*__tsuki_read_454
[eval exp="global.QReader.arm()"]
[p page="「啊，是……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4565.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 455)']
[cm]
「就、就根据你的喜好来吧……想……怎么动都可以……」
*__tsuki_read_455
[eval exp="global.QReader.arm()"]
[p page="「就、就根据你的喜好来吧……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4566.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 456)']
[cm]
「哈，哈啊……啊，啊……嗯，嗯嗯嗯……我好……喜欢你」
*__tsuki_read_456
[eval exp="global.QReader.arm()"]
[p page="「哈，哈啊……啊，啊……嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3322.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 457)']
[cm]
「露娜大人……这样说的话，就像是立场和分寸都不考虑，单纯的欲求不满……」
*__tsuki_read_457
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……这样说的话，就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4567.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 458)']
[cm]
「我说了可以这样……嗯！」
*__tsuki_read_458
[eval exp="global.QReader.arm()"]
[p page="「我说了可以这样……嗯！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3323.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 459)']
[cm]
「咕唔……！」
*__tsuki_read_459
[eval exp="global.QReader.arm()"]
[p page="「咕唔……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 460)']
[cm]
　好舒服，不过这样下去的话是没办法插到底的，我觉得不从下方插会比较好。
*__tsuki_read_460
[eval exp="global.QReader.arm()"]
[p page="好舒服，不过这样下去的话是没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 461)']
[cm]
　这样考虑完之后，我一边把她的腿放在肩上，一边让她的身体横躺在床上。
*__tsuki_read_461
[eval exp="global.QReader.arm()"]
[p page="这样考虑完之后，我一边把她的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 462)']
[cm]
　然后我保持着插入的姿势让自己的上半身立了起来。
*__tsuki_read_462
[eval exp="global.QReader.arm()"]
[p page="然后我保持着插入的姿势让自己"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun14a.png"], "render" => true]], [%["fade" => "rule:800:wipe_08:$00"]])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun14a.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 463)']
[cm]
　这样的话……就可以按我自己的喜好来插了……
*__tsuki_read_463
[eval exp="global.QReader.arm()"]
[p page="这样的话……就可以按我自己的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4568.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 464)']
[cm]
「哈，哈哈……这个姿势真是让人难为情啊……在这种样子下，还把腿张开的那么大……」
*__tsuki_read_464
[eval exp="global.QReader.arm()"]
[p page="「哈，哈哈……这个姿势真是让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3324.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 465)']
[cm]
「真，真是对不起……但是，这种姿势似乎可以做到最后……」
*__tsuki_read_465
[eval exp="global.QReader.arm()"]
[p page="「真，真是对不起……但是，这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4569.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 466)']
[cm]
「我只是说一说很难为情，没有要停下来的打算……嗯，嗯啊……！我希望，就这样继续下去……」
*__tsuki_read_466
[eval exp="global.QReader.arm()"]
[p page="「我只是说一说很难为情，没有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3325.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 467)']
[cm]
「是……」
*__tsuki_read_467
[eval exp="global.QReader.arm()"]
[p page="「是……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 468)']
[cm]
　不知什么时候，我听到了与露娜大人结合处有粘液混杂在一起的声音。
*__tsuki_read_468
[eval exp="global.QReader.arm()"]
[p page="不知什么时候，我听到了与露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 469)']
[cm]
　汗和血液以及从露娜大人的私处流出的液体被搅拌着……是一种相当下流的声音。
*__tsuki_read_469
[eval exp="global.QReader.arm()"]
[p page="汗和血液以及从露娜大人的私处"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4570.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 470)']
[cm]
「嗯，唔唔，啊……嗯，嗯嗯，哈啊……呼嗯，哈啊，嗯……呼嗯」
*__tsuki_read_470
[eval exp="global.QReader.arm()"]
[p page="「嗯，唔唔，啊……嗯，嗯嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4571.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 471)']
[cm]
「哈，哈啊，啊……嗯！嗯嗯嗯……呼嗯，唔唔，哈，哈啊，哈啊……！」
*__tsuki_read_471
[eval exp="global.QReader.arm()"]
[p page="「哈，哈啊，啊……嗯！嗯嗯嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 472)']
[cm]
　露娜大人的声音已经让人联想不到疼痛了，作为代替，现在能够感觉到一种既妖艳又很甜蜜的色彩浓厚了起来。
*__tsuki_read_472
[eval exp="global.QReader.arm()"]
[p page="露娜大人的声音已经让人联想不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4572.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 473)']
[cm]
「啊，啊啊，啊啊……嗯，哈啊，啊啊……嗯！哼，哈，啊啊……嗯，呼……嗯嗯嗯！」
*__tsuki_read_473
[eval exp="global.QReader.arm()"]
[p page="「啊，啊啊，啊啊……嗯，哈啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4573.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 474)']
[cm]
「能和你……一起这么舒服真是好高兴……嗯，哈啊……想，好好看你的脸……嗯，嗯嗯，哈啊，哈啊」
*__tsuki_read_474
[eval exp="global.QReader.arm()"]
[p page="「能和你……一起这么舒服真是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3326.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 475)']
[cm]
「是……哈，哈啊……我也想，看露娜大人的脸……看我最重要的人……」
*__tsuki_read_475
[eval exp="global.QReader.arm()"]
[p page="「是……哈，哈啊……我也想，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4574.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 476)']
[cm]
「哈啊，啊啊，呼……嗯，嗯……嗯，嗯嗯，哈啊……你……」
*__tsuki_read_476
[eval exp="global.QReader.arm()"]
[p page="「哈啊，啊啊，呼……嗯，嗯…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4575.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 477)']
[cm]
「其实，一直为我尽心尽力……啊啊，如果没有你在的话……我就……啊，啊啊……我喜欢你……最喜欢了……」
*__tsuki_read_477
[eval exp="global.QReader.arm()"]
[p page="「其实，一直为我尽心尽力……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3327.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 478)']
[cm]
「露娜大人……我一直想念着您……爱着您，请让我一直留在你身边……我已经不想再离开您了……」
*__tsuki_read_478
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……我一直想念着您"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4576.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 479)']
[cm]
「我绝对不会放手……不会离开了……啊，啊啊……啊啊……啊，唔唔……嗯！」
*__tsuki_read_479
[eval exp="global.QReader.arm()"]
[p page="「我绝对不会放手……不会离开"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4577.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 480)']
[cm]
「我想……更多地感受你的心……更多……更多地、爱着你……爱着你……爱着你……」
*__tsuki_read_480
[eval exp="global.QReader.arm()"]
[p page="「我想……更多地感受你的心…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 481)']
[cm]
　互相渴望，并重合在一起的心已经再无法考虑任何其他的事了。
*__tsuki_read_481
[eval exp="global.QReader.arm()"]
[p page="互相渴望，并重合在一起的心已"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 482)']
[cm]
　我想和露娜大人一起生活，今后想一直留在露娜大人的身边，想一直为露娜大人尽心尽力，想要实现我们两人的梦想……这样的想法越来越强烈了。
*__tsuki_read_482
[eval exp="global.QReader.arm()"]
[p page="我想和露娜大人一起生活，今后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun14b.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun14b.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3328.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 483)']
[cm]
「露娜大人……露娜大人，露娜大人……最喜欢你了……请更多地感受我的心吧……」
*__tsuki_read_483
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……露娜大人，露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4578.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 484)']
[cm]
「啊，哈啊，呼嗯……啊啊……我，我明白了……为什么，大家都会做这种事了……」
*__tsuki_read_484
[eval exp="global.QReader.arm()"]
[p page="「啊，哈啊，呼嗯……啊啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3329.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 485)']
[cm]
「诶……？」
*__tsuki_read_485
[eval exp="global.QReader.arm()"]
[p page="「诶……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4579.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 486)']
[cm]
「可以让我无法自拔，越来越喜欢你……可以让我想要更多地感受你的心，想要像这样和你结合……」
*__tsuki_read_486
[eval exp="global.QReader.arm()"]
[p page="「可以让我无法自拔，越来越喜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4580.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 487)']
[cm]
「和你合为一体真是好高兴……非常的高兴……我希望你能不要停下坚持到最后……嗯，啊啊，呼，啊……」
*__tsuki_read_487
[eval exp="global.QReader.arm()"]
[p page="「和你合为一体真是好高兴……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4581.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 488)']
[cm]
「啊，哈啊，啊啊，嗯……啊，呼……嗯！嗯嗯，哈啊，啊啊啊……！」
*__tsuki_read_488
[eval exp="global.QReader.arm()"]
[p page="「啊，哈啊，啊啊，嗯……啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 489)']
[cm]
　虽然露娜大人说了希望我不要停下，不过事到如今我的速度似乎已经降不下去了。
*__tsuki_read_489
[eval exp="global.QReader.arm()"]
[p page="虽然露娜大人说了希望我不要停"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 490)']
[cm]
　非常得舒服，难以形容的舒服，舒服到身心，甚至我的全部都想释放到她的身体里一样。
*__tsuki_read_490
[eval exp="global.QReader.arm()"]
[p page="非常得舒服，难以形容的舒服，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3330.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 491)']
[cm]
「哈，哈啊……呼啊，啊……唔啊，唔唔……我，我……」
*__tsuki_read_491
[eval exp="global.QReader.arm()"]
[p page="「哈，哈啊……呼啊，啊……唔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4582.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 492)']
[cm]
「嗯，咕啊……啊啊啊，哈啊……啊啊啊……嗯……！嗯，呼，唔唔啊……」
*__tsuki_read_492
[eval exp="global.QReader.arm()"]
[p page="「嗯，咕啊……啊啊啊，哈啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4583.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 493)']
[cm]
「唔啊，啊，哈啊……哈！啊啊啊，唔唔，咕啊……嗯，嗯嗯，哈啊，啊啊啊……！」
*__tsuki_read_493
[eval exp="global.QReader.arm()"]
[p page="「唔啊，啊，哈啊……哈！啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4584.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 494)']
[cm]
「我也……好……啊啊，啊，哈啊……舒服……做到最后……」
*__tsuki_read_494
[eval exp="global.QReader.arm()"]
[p page="「我也……好……啊啊，啊，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3331.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 495)']
[cm]
「是……有什么，好像东西……快要……出来了，已经……忍不下去了……」
*__tsuki_read_495
[eval exp="global.QReader.arm()"]
[p page="「是……有什么，好像东西……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4585.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 496)']
[cm]
「说了可以一直做到最后……嗯，嗯嗯嗯……！啊，哈啊，啊啊啊啊……！」
*__tsuki_read_496
[eval exp="global.QReader.arm()"]
[p page="「说了可以一直做到最后……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4586.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 497)']
[cm]
「啊，啊啊啊，啊，啊……啊，嗯嗯嗯！咕啊，啊，呀啊，啊……啊，啊啊啊……呼啊啊」
*__tsuki_read_497
[eval exp="global.QReader.arm()"]
[p page="「啊，啊啊啊，啊，啊……啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4587.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 498)']
[cm]
「啊啊，呼啊，啊啊……出，出来的瞬间……要给我，说一声……？还有……嗯，绝对不可以，把脸藏住……嗯嗯！」
*__tsuki_read_498
[eval exp="global.QReader.arm()"]
[p page="「啊啊，呼啊，啊啊……出，出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3332.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 499)']
[cm]
「哈，是……我一定会，服从露娜大人的命令……」
*__tsuki_read_499
[eval exp="global.QReader.arm()"]
[p page="「哈，是……我一定会，服从露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 500)']
[cm]
　从刚才开始快要涌出来的欲望正被我全力的控制着，但是我的体力已经差不多到极限了。
*__tsuki_read_500
[eval exp="global.QReader.arm()"]
[p page="从刚才开始快要涌出来的欲望正"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3333.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 501)']
[cm]
「哈啊，呼……哈，哈啊，啊……啊啊……」
*__tsuki_read_501
[eval exp="global.QReader.arm()"]
[p page="「哈啊，呼……哈，哈啊，啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4588.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 502)']
[cm]
「哈啊，啊啊啊……啊，啊啊，唔唔……嗯！呼，这样……听着你的声音真是太棒了……」
*__tsuki_read_502
[eval exp="global.QReader.arm()"]
[p page="「哈啊，啊啊啊……啊，啊啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3334.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 503)']
[cm]
「唔，嗯呼……哈啊，哈，哈啊……」
*__tsuki_read_503
[eval exp="global.QReader.arm()"]
[p page="「唔，嗯呼……哈啊，哈，哈啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4589.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 504)']
[cm]
「啊……」
*__tsuki_read_504
[eval exp="global.QReader.arm()"]
[p page="「啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3335.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 505)']
[cm]
「哈……哈，啊……啊，呼嗯……嗯，唔唔……」
*__tsuki_read_505
[eval exp="global.QReader.arm()"]
[p page="「哈……哈，啊……啊，呼嗯…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4590.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 506)']
[cm]
「好……好舒服……嗯，哈啊……啊，啊啊……哈啊，啊啊啊……呼啊啊啊！」
*__tsuki_read_506
[eval exp="global.QReader.arm()"]
[p page="「好……好舒服……嗯，哈啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 507)']
[cm]
　为了让露娜高兴，我就试着让自己意识性发出这样的声音。
*__tsuki_read_507
[eval exp="global.QReader.arm()"]
[p page="为了让露娜高兴，我就试着让自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 508)']
[cm]
　但是这似乎比我想象中更加刺激我的情感，转眼间这种涌上心头的情感就膨胀到了极限。
*__tsuki_read_508
[eval exp="global.QReader.arm()"]
[p page="但是这似乎比我想象中更加刺激"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4591.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 509)']
[cm]
「啊，哈啊……啊，啊啊，啊，呼……啊啊，唔，嗯嗯……嗯，哈啊」
*__tsuki_read_509
[eval exp="global.QReader.arm()"]
[p page="「啊，哈啊……啊，啊啊，啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4592.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 510)']
[cm]
「哈，呼啊啊……哈，哈啊，呼……嗯咕，嗯！嗯，哈，哈啊，哈啊啊……呼唔」
*__tsuki_read_510
[eval exp="global.QReader.arm()"]
[p page="「哈，呼啊啊……哈，哈啊，呼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3336.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 511)']
[cm]
「露娜大人……真是，对不起……我已经，忍不住了！」
*__tsuki_read_511
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……真是，对不起…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4593.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 512)']
[cm]
「呼，呼啊……哈哈，哈哈，好孩子……好好地说出来了呢……那么最后，释放出来……的瞬间也要，好好地说出来……？」
*__tsuki_read_512
[eval exp="global.QReader.arm()"]
[p page="「呼，呼啊……哈哈，哈哈，好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3337.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 513)']
[cm]
「是……！」
*__tsuki_read_513
[eval exp="global.QReader.arm()"]
[p page="「是……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 514)']
[cm]
　现在我的脑子里只能想着这一件事了，朝着最后的瞬间冲刺。
*__tsuki_read_514
[eval exp="global.QReader.arm()"]
[p page="现在我的脑子里只能想着这一件"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4594.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 515)']
[cm]
「啊，啊啊，啊，哈啊，嗯嗯……！嗯，哈啊，啊……！啊啊啊，哈啊，呼啊，啊啊啊啊！」
*__tsuki_read_515
[eval exp="global.QReader.arm()"]
[p page="「啊，啊啊，啊，哈啊，嗯嗯…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4595.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 516)']
[cm]
「喜欢你……爱你，想一直这样……喜欢你……最喜欢你了！想要你献出全部……」
*__tsuki_read_516
[eval exp="global.QReader.arm()"]
[p page="「喜欢你……爱你，想一直这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4596.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 517)']
[cm]
「哈啊，呀啊，啊啊啊……嗯，呼……哈啊，啊，啊啊啊！呀啊，呼啊，哈啊，啊，啊啊啊！啊！啊啊啊啊！」
*__tsuki_read_517
[eval exp="global.QReader.arm()"]
[p page="「哈啊，呀啊，啊啊啊……嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 518)']
[cm]
　在快感要爆发起来的瞬间，我把自己的那个从她的身体里拔了出来。
*__tsuki_read_518
[eval exp="global.QReader.arm()"]
[p page="在快感要爆发起来的瞬间，我把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFx.effectUpdate(%["motion" => "フラッシュ"],"effect")']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3338.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 519)']
[cm]
「啊，咕，嗯嗯……露娜大人，已经，射出来了！」
*__tsuki_read_519
[eval exp="global.QReader.arm()"]
[p page="「啊，咕，嗯嗯……露娜大人，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4597.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 520)']
[cm]
「啊，啊啊，啊，哈啊，啊啊啊嗯，啊啊啊啊——」
*__tsuki_read_520
[eval exp="global.QReader.arm()"]
[p page="「啊，啊啊，啊，哈啊，啊啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFx.effectUpdate(%["motion" => "フラッシュ点滅2"],"effect")']
[eval exp='global.QFx.deferEffect(%["motion" => "フラッシュ点滅2"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFx.effectUpdate(%["motion" => "フラッシュ点滅2"],"effect")']
[eval exp='global.QFx.deferEffect(%["motion" => "フラッシュ点滅2"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun14c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun14c.png"])']
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4598.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 521)']
[cm]
「啊啊啊啊！啊，啊啊啊啊啊――！」
*__tsuki_read_521
[eval exp="global.QReader.arm()"]
[p page="「啊啊啊啊！啊，啊啊啊啊啊―"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3339.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 522)']
[cm]
「露娜大人……露娜大人啊啊啊啊啊！」
*__tsuki_read_522
[eval exp="global.QReader.arm()"]
[p page="「露娜大人……露娜大人啊啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 523)']
[cm]
　露娜大人美丽的肚脐和腿上沾满了我的体液（精液）。
*__tsuki_read_523
[eval exp="global.QReader.arm()"]
[p page="露娜大人美丽的肚脐和腿上沾满"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 524)']
[cm]
　我的那个上还在持续地涌出残余的体液（精液），之后慢慢停住了，只剩下数滴挂在那……硬度也在慢慢地消失，最后变回了原样。
*__tsuki_read_524
[eval exp="global.QReader.arm()"]
[p page="我的那个上还在持续地涌出残余"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 525)']
[cm]
　只不过……最可怕的是。
*__tsuki_read_525
[eval exp="global.QReader.arm()"]
[p page="只不过……最可怕的是。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 526)']
[cm]
　我为我弄脏了露娜大人而感到恐惧……还为自己体会到了这种快感到恐惧，这是种让人无法忍耐无法压抑在心中的快感。
*__tsuki_read_526
[eval exp="global.QReader.arm()"]
[p page="我为我弄脏了露娜大人而感到恐"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 527)']
[cm]
　但是露娜大人她，只是静静地看着已经沾染上了新的恶习的我……
*__tsuki_read_527
[eval exp="global.QReader.arm()"]
[p page="但是露娜大人她，只是静静地看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4599.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 528)']
[cm]
「朝日……」
*__tsuki_read_528
[eval exp="global.QReader.arm()"]
[p page="「朝日……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/lun14d.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/lun14d.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4600.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 529)']
[cm]
「舒服吗？」
*__tsuki_read_529
[eval exp="global.QReader.arm()"]
[p page="「舒服吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 530)']
[cm]
　她给了我一个非常温柔的微笑。
*__tsuki_read_530
[eval exp="global.QReader.arm()"]
[p page="她给了我一个非常温柔的微笑。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 531)']
[cm]
　我明明玷污了这位像天使一样的人，但是她还是对我笑了。我被拯救的同时，也感受到了强烈的爱意。
*__tsuki_read_531
[eval exp="global.QReader.arm()"]
[p page="我明明玷污了这位像天使一样的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4601.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 532)']
[cm]
「非常的可爱」
*__tsuki_read_532
[eval exp="global.QReader.arm()"]
[p page="「非常的可爱」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3340.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 533)']
[cm]
「我，我一点都高兴不起来」
*__tsuki_read_533
[eval exp="global.QReader.arm()"]
[p page="「我，我一点都高兴不起来」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4602.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 534)']
[cm]
「你只顾自己爽，都没时间看我的脸了吧？」
*__tsuki_read_534
[eval exp="global.QReader.arm()"]
[p page="「你只顾自己爽，都没时间看我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3341.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 535)']
[cm]
「这个……是。没有看露娜大人的脸」
*__tsuki_read_535
[eval exp="global.QReader.arm()"]
[p page="「这个……是。没有看露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4603.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 536)']
[cm]
「心情大好」
*__tsuki_read_536
[eval exp="global.QReader.arm()"]
[p page="「心情大好」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 537)']
[cm]
　露娜大人满面笑容，笑眯眯地盯着我，而且还把手伸向了不该触碰的地方
*__tsuki_read_537
[eval exp="global.QReader.arm()"]
[p page="露娜大人满面笑容，笑眯眯地盯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3342.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 538)']
[cm]
「露，露娜大人……请放过我吧。我今天已经不行了」
*__tsuki_read_538
[eval exp="global.QReader.arm()"]
[p page="「露，露娜大人……请放过我吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4604.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 539)']
[cm]
「啊啊不，我已经不想再来第二次了。现在相当的累，说实话我很想睡觉」
*__tsuki_read_539
[eval exp="global.QReader.arm()"]
[p page="「啊啊不，我已经不想再来第二"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE108", "storage" => "data5/効果音/se108.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 540)']
[cm]
　这样说的同时，露娜大人突然用力地握住了我的那个。
*__tsuki_read_540
[eval exp="global.QReader.arm()"]
[p page="这样说的同时，露娜大人突然用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFx.effectUpdate(%["motion" => "横揺れ"],"effect")']
[eval exp='global.QFx.deferEffect(%["motion" => "横揺れ"])']
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3343.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 541)']
[cm]
「吓啊……！」
*__tsuki_read_541
[eval exp="global.QReader.arm()"]
[p page="「吓啊……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4605.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 542)']
[cm]
「我只是想尽可能地多和你说会话……之前也暂时与你分离过一段时间，现在我真的想好好地爱怜你」
*__tsuki_read_542
[eval exp="global.QReader.arm()"]
[p page="「我只是想尽可能地多和你说会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4606.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 543)']
[cm]
「因此我很想做这样的恶作剧，本来我就不怎么清楚男人的身体所以……嗯，怎么了？」
*__tsuki_read_543
[eval exp="global.QReader.arm()"]
[p page="「因此我很想做这样的恶作剧，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3344.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 544)']
[cm]
「不，不知道怎么回事……现在碰的话，我感觉似乎敏感到受不了的地步……」
*__tsuki_read_544
[eval exp="global.QReader.arm()"]
[p page="「不，不知道怎么回事……现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4607.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 545)']
[cm]
「呵？」
*__tsuki_read_545
[eval exp="global.QReader.arm()"]
[p page="「呵？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 546)']
[cm]
　我知道说出这件事后会怎么样，但是为什么我会说出来呢。
*__tsuki_read_546
[eval exp="global.QReader.arm()"]
[p page="我知道说出这件事后会怎么样，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3345.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 547)']
[cm]
「露，露娜大人，这是那种没办法忍住的感觉。虽然我想不到其他更好的例子，不过还是可以描述一下，大概就是耳朵里进了蛞蝓或者嘴里痒地止不住之类的感觉」
*__tsuki_read_547
[eval exp="global.QReader.arm()"]
[p page="「露，露娜大人，这是那种没办"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3346.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 548)']
[cm]
「而且，我想和露娜大人互相交谈爱情的心情非常地强烈，我想和露娜大人互相拥抱着慢慢地消磨时间……」
*__tsuki_read_548
[eval exp="global.QReader.arm()"]
[p page="「而且，我想和露娜大人互相交"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4608.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 549)']
[cm]
「之后有时间再这样做吧。现在在解决掉你的身体异常之前，要让我心满意足地玩弄你的身体才是最优先事项」
*__tsuki_read_549
[eval exp="global.QReader.arm()"]
[p page="「之后有时间再这样做吧。现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3347.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 550)']
[cm]
「不，不行的……请原谅我」
*__tsuki_read_550
[eval exp="global.QReader.arm()"]
[p page="「不，不行的……请原谅我」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4609.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 551)']
[cm]
「让我的身体沾上那种东西，什么代价都不付出就想得到我的原谅？」
*__tsuki_read_551
[eval exp="global.QReader.arm()"]
[p page="「让我的身体沾上那种东西，什"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3348.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 552)']
[cm]
「这，这个……请饶恕我」
*__tsuki_read_552
[eval exp="global.QReader.arm()"]
[p page="「这，这个……请饶恕我」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4610.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 553)']
[cm]
「话说为什么你要射在外面，我本来想在初体验的时候让你射在里面的。初体验只有这一次吧你这笨蛋」
*__tsuki_read_553
[eval exp="global.QReader.arm()"]
[p page="「话说为什么你要射在外面，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3349.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 554)']
[cm]
「恐怖要是做了这种事的话，会像雄蕊和雌蕊那样发生不得了的事情，我想露娜大人也明白的，先成为设计师然后大获成功吧」
*__tsuki_read_554
[eval exp="global.QReader.arm()"]
[p page="「恐怖要是做了这种事的话，会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4611.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 555)']
[cm]
「嗯，我们现在是梦中的设计师与现实的版型师的差别啊。原来如此，你说得很对」
*__tsuki_read_555
[eval exp="global.QReader.arm()"]
[p page="「嗯，我们现在是梦中的设计师"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3350.ogg")']
[eval exp='global.QReader.unit("本編/l12_03b", 556)']
[cm]
「是。能够听完我说的话，真是万分感谢，我温柔的露娜大人」
*__tsuki_read_556
[eval exp="global.QReader.arm()"]
[p page="「是。能够听完我说的话，真是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 557)']
[cm]
　太好了……看起来我可以无罪释放了。其实我觉得她更像是没事找事，因为外射那件事而要玩弄我让我有点困扰。
*__tsuki_read_557
[eval exp="global.QReader.arm()"]
[p page="太好了……看起来我可以无罪释"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE102", "storage" => "data5/効果音/se102.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4612.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 558)']
[cm]
「但是你还没有解释让我沾上精液的原由，在有个前因后果之前，我要一直玩弄你敏感且重要的地方。看招看招看招」
*__tsuki_read_558
[eval exp="global.QReader.arm()"]
[p page="「但是你还没有解释让我沾上精"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFx.effectUpdate(%["motion" => "横衝撃"],"effect")']
[eval exp='global.QFx.deferEffect(%["motion" => "横衝撃"])']
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3351.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 559)']
[cm]
「吓啊啊啊啊啊！不行啊露娜大人，不要用您那可爱的手碰那种肮脏的地方……吓呀！请原谅我！」
*__tsuki_read_559
[eval exp="global.QReader.arm()"]
[p page="「吓啊啊啊啊啊！不行啊露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE102", "loop" => "5", "storage" => "data5/効果音/se102.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "樱小路露娜", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4613.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 560)']
[cm]
「变得相当敏感啊，啊啊好高兴」
*__tsuki_read_560
[eval exp="global.QReader.arm()"]
[p page="「变得相当敏感啊，啊啊好高兴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFx.effectUpdate(%["motion" => "横揺れ"],"effect")']
[eval exp='global.QFx.deferEffect(%["motion" => "横揺れ"])']
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3352.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 561)']
[cm]
「吓，呀，不要，呼啊啊啊……！」
*__tsuki_read_561
[eval exp="global.QReader.arm()"]
[p page="「吓，呀，不要，呼啊啊啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg32d.png"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["file" => "none"], "render" => true]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg32d.png"])']
[eval exp='global.QImages.update(3, %["file" => "none"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/l12_03b", 562)']
[cm]
　那之后的我，在露娜大人满足之前成为了她的玩具。不过上次被玩弄已经是一个月之前的事了，所以我非常高兴。
*__tsuki_read_562
[eval exp="global.QReader.arm()"]
[p page="那之后的我，在露娜大人满足之"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 563)']
[cm]
　还有……能够与她再会真是幸福。
*__tsuki_read_563
[eval exp="global.QReader.arm()"]
[p page="还有……能够与她再会真是幸福"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/l12_03b", 564)']
[cm]
　请露娜大人每天都能给予我……像这样快乐的生活。
*__tsuki_read_564
[eval exp="global.QReader.arm()"]
[p page="请露娜大人每天都能给予我……"]
[eval exp="global.QReader.after()"]
[qlie tag="savefilter" arg="0"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "none"]]])']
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
[eval exp='global.QRoutes.advance("本編/l12_03b")']
[s]
