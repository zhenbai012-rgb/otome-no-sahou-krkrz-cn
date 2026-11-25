
*MAIN
[eval exp='global.QChapter.enter("avg")']
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/h12_02c", 0, 0)']
[scenetitle arg="\"下雪初夜的礼仪\"|\"12月下旬\""]
[eval exp='global.SceneName = "下雪初夜的礼仪"']
[eval exp='global.QSystem.sceneCheckpoint("本編/h12_02c")']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/h12_02c")']
[if exp='Q.ResultInt==1']
[qscene file="本編/h12_02c"]
[if exp='Q.ResultBtnInt[0]==1']
[eval exp='Q.copy(Q, "sys", "\\lk,0")']
[eval exp='global.QChapter.enter("avg")']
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
[eval exp='Q.AVG_SceneOnSkip = 1']
[jump target="*SecneBack"]
[endif]
[endif]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07d.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07d.png"])']
[eval exp='global.QFaces.refresh([%["show" => "false"]], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 0)']
[cm]
　我一度离开瑞穗的身体，她在床上躺正。然后她用一种不知道该怎么办的表情一直盯着我。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="我一度离开瑞穗的身体，她在床"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2070.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 1)']
[cm]
「……这之后会很不好意思呢。我还是把衣服脱了吧？」
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="「……这之后会很不好意思呢。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0771.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 2)']
[cm]
「不用……虽然这房间挺暖和的，但朝日要是感冒了那就不好了。我先……」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="「不用……虽然这房间挺暖和的"]
[eval exp="global.QReader.after()"]
[qlie tag="savefilter" arg="1"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "BGM42", "storage" => "data1/音楽/bgm42.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "data2/画像/ev/miz14a.png", "x" => "1000", "y" => "0", "scalex" => "200", "scaley" => "200"], "render" => true], %["kind" => "image", "id" => 1, "props" => %["file" => "none"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "none"])']
[eval exp='global.QImages.update(4, %["file" => "data2/画像/ev/miz14a.png", "x" => "1000", "y" => "0", "scalex" => "200", "scaley" => "200"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["x" => "0", "y" => "720", "scalex" => "200", "scaley" => "200", "time" => "8000"], "render" => true]], [])']
[eval exp='global.QImages.update(4, %["x" => "0", "y" => "720", "scalex" => "200", "scaley" => "200", "time" => "8000"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 3)']
[cm]
　瑞穗脱到几乎全裸，露出了内衣。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="瑞穗脱到几乎全裸，露出了内衣"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 4)']
[cm]
　丰满的乳房被紧紧地包裹在可爱的胸罩里，像是要爆出来一样。虽然有说她瘦了些，但胸部倒没有缩水呢。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="丰满的乳房被紧紧地包裹在可爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 5)']
[cm]
　……春天帮忙测量尺寸的时候，我作为男性的部分已经有过反应了……不过，没想到会有这样让我看的一天到来。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="……春天帮忙测量尺寸的时候，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/miz14a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/miz14a.png"])']
[eval exp='global.QImages.update(4, %["file" => "none"])']
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0772.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/h12_02c", 6)']
[cm]
「……是不是该让你摸呢。我不太懂这些……」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="「……是不是该让你摸呢。我不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2071.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 7)']
[cm]
「嗯……我试试。这样可以么……」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="「嗯……我试试。这样可以么…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 8)']
[cm]
　我向瑞穗的胸部伸出手，碰到了左边的胸罩。接着，稍稍加大了力度。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="我向瑞穗的胸部伸出手，碰到了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0773.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 9)']
[cm]
「哈啊……啊……抱、抱歉……」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="「哈啊……啊……抱、抱歉……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 10)']
[cm]
　瑞穗发出了痛苦的喘息声。过于可爱的模样，让我不禁盯着瑞穗看。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="瑞穗发出了痛苦的喘息声。过于"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0774.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 11)']
[cm]
「……这么H的声音……太丢脸了……」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="「……这么H的声音……太丢脸"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2072.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 12)']
[cm]
「不……我还想再多听听啊。实在是太可爱了，我都不知道该从何下手了」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="「不……我还想再多听听啊。实"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 13)']
[cm]
　触碰到瑞穗胸部的手上，传来激烈的鼓动。手上的力气稍微放松些，鼓动也会平静许多。
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="触碰到瑞穗胸部的手上，传来激"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 14)']
[cm]
　我停下手上的动作，伸手分开贴在瑞穗颊边的头发。顺手摸了摸她的耳朵，接着手指滑到了脖子上。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="我停下手上的动作，伸手分开贴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0775.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 15)']
[cm]
「……嗯……好痒……」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="「……嗯……好痒……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2073.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 16)']
[cm]
「……心里准备好了吗？我要再摸一次哦，瑞穗的胸部」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="「……心里准备好了吗？我要再"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0776.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 17)']
[cm]
「嗯、嗯……这次我会忍住，不发出声音的……」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="「嗯、嗯……这次我会忍住，不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 18)']
[cm]
　果然还是想忍耐啊……会怎么样呢。我的手抚摸到瑞穗左右的胸部，像是爱抚般上下游走。
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="果然还是想忍耐啊……会怎么样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0777.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 19)']
[cm]
「……啊……唔唔……果然不行……一被触碰到，就忍不住了」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="「……啊……唔唔……果然不行"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2074.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 20)']
[cm]
「……也就是感觉很舒服了？这样的话，还想更过分些啊」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="「……也就是感觉很舒服了？这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0778.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 21)']
[cm]
「唔、嗯……再用些力也没关系……哈啊……唔、唔唔……」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="「唔、嗯……再用些力也没关系"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 22)']
[cm]
　细细抚摸，时不时地突然握紧。隔着胸罩这么揉捏的话，会不会让她感到痛苦呢。
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="细细抚摸，时不时地突然握紧。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2075.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 23)']
[cm]
「……我也很舒服。简直都想一直摸下去」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="「……我也很舒服。简直都想一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0779.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 24)']
[cm]
「要……要是做了那样的事情，没法安下心来……啊……唔……」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="「要……要是做了那样的事情，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 25)']
[cm]
　瑞穗认真地应答我说出的玩笑话。欲火在一瞬之间被点燃，我的手指向瑞穗的胸罩里伸去。
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="瑞穗认真地应答我说出的玩笑话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0780.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 26)']
[cm]
「……是不是该脱掉它？」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="「……是不是该脱掉它？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2076.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 27)']
[cm]
「嗯……我想看看。还感到害羞吗？」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="「嗯……我想看看。还感到害羞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0781.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 28)']
[cm]
「…………」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 29)']
[cm]
　看着想要点头的瑞穗，我笑了笑。虽然我也紧张得手直打颤，不过不想被她看出我的不安，而由我来引导她……就算我也是第一次。
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="看着想要点头的瑞穗，我笑了笑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 30)']
[cm]
　瑞穗把手伸到背后，解开了胸罩的搭扣。接着，灵巧地从手臂上卸下胸罩。
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="瑞穗把手伸到背后，解开了胸罩"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "data2/画像/ev/miz14b.png", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "time" => "0"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["file" => "none"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "none"])']
[eval exp='global.QImages.update(4, %["file" => "data2/画像/ev/miz14b.png", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "time" => "0"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 31)']
[cm]
　瑞穗慢慢地拿开了遮住胸部的双手，让一切暴露无遗。就算身体向上仰也没有变型的胸部，呈碗型，配合着呼吸一上一下。
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="瑞穗慢慢地拿开了遮住胸部的双"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0782.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 32)']
[cm]
「……不要那么看着我」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="「……不要那么看着我」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2077.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 33)']
[cm]
「……瑞穗的胸部，很漂亮哦。都让我羡慕了」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="「……瑞穗的胸部，很漂亮哦。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0783.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 34)']
[cm]
「……练习舞蹈的时候，非常讨厌它。因为不适合和服」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="「……练习舞蹈的时候，非常讨"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2078.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 35)']
[cm]
「也有过那种烦恼呢……抱歉，没有注意到」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="「也有过那种烦恼呢……抱歉，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0784.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 36)']
[cm]
「不……朝日喜欢的话，那才是最让我高兴的事情……」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="「不……朝日喜欢的话，那才是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 37)']
[cm]
　瑞穗一直都在紧张不知道什么时候被摸……不能让她受到惊吓。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="瑞穗一直都在紧张不知道什么时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 38)']
[cm]
　本来她就是从京都回来，才参加完展会。我想尽可能地慰劳她。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="本来她就是从京都回来，才参加"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 39)']
[cm]
　静静地探出手，将乳房包裹在手掌之中。手上感受到的让人沉醉的柔软触感，直接传到身体的深处。
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="静静地探出手，将乳房包裹在手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0785.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 40)']
[cm]
「啊……唔。唔唔……朝日……」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="「啊……唔。唔唔……朝日……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2079.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 41)']
[cm]
「啊……瑞穗，没关系吗？很痛吗？」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="「啊……瑞穗，没关系吗？很痛"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 42)']
[cm]
　瑞穗碰了碰我的手，又放开了……看样子是不痛。
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="瑞穗碰了碰我的手，又放开了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0786.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 43)']
[cm]
「……被抚摸的话，就会忍不住发出声音，有些害怕」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="「……被抚摸的话，就会忍不住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 44)']
[cm]
　已经是大家睡觉的时间了……或许会被听见声音，这一点的确需要注意。
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="已经是大家睡觉的时间了……或"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2080.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 45)']
[cm]
「……那就尽可能地忍耐……会不会很痛苦」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="「……那就尽可能地忍耐……会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0787.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 46)']
[cm]
「不、不会……我会努力的。再试一次，朝日」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="「不、不会……我会努力的。再"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 47)']
[cm]
　我按照瑞穗说的那样，伸出手覆上她的双峰。接着，手上暗暗使劲，压了上去。
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="我按照瑞穗说的那样，伸出手覆"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0788.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 48)']
[cm]
「唔……」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="「唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 49)']
[cm]
　瑞穗只是微微喘气。我就这样开始了手上的动作，揉捏起柔软的胸部。
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="瑞穗只是微微喘气。我就这样开"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0789.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 50)']
[cm]
「嗯……嗯嗯。唔嗯……唔、唔唔……唔哈……」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="「嗯……嗯嗯。唔嗯……唔、唔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 51)']
[cm]
　起初还在忍耐着，但渐渐地她的身体也颤抖起来……甜美的喘息声在耳边响起。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="起初还在忍耐着，但渐渐地她的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2081.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 52)']
[cm]
「……好可爱啊，瑞穗。不要忍着了，不会被听见的」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="「……好可爱啊，瑞穗。不要忍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 53)']
[cm]
　一边揉捏瑞穗的乳房，一边用食指玩弄着柔软的乳头。随着手上的动作，转眼间乳头就变得非常坚挺。
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="一边揉捏瑞穗的乳房，一边用食"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0790.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 54)']
[cm]
「哈啊、哈啊……啊……不行，那儿……啊唔唔……嗯、唔嗯……！」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="「哈啊、哈啊……啊……不行，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 55)']
[cm]
　手指在乳晕那打着圈儿。不紧不慢地用手指一边轻揉一边玩弄。
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="手指在乳晕那打着圈儿。不紧不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0791.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 56)']
[cm]
「……唔……朝日，太熟练了……自己摸的话，没有这种感觉……」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="「……唔……朝日，太熟练了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2082.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 57)']
[cm]
「诶……瑞穗，你自己摸过吗？」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="「诶……瑞穗，你自己摸过吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0792.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 58)']
[cm]
「……能不告诉别人么？」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="「……能不告诉别人么？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2083.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 59)']
[cm]
「嗯，我不会说的，所以告诉我吧」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="「嗯，我不会说的，所以告诉我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0793.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 60)']
[cm]
「那个……先前差点和朝日亲上去之后呢。睡觉的时候，身体也像烧着了一样……」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="「那个……先前差点和朝日亲上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0794.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 61)']
[cm]
「……曾经摸过自己的胸部……但感觉不太好。我还以为是自己没感觉呢」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="「……曾经摸过自己的胸部……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 62)']
[cm]
　……如此坦白地告诉我这些，我反而害羞起来……接着。
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="……如此坦白地告诉我这些，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 63)']
[cm]
　对现在自己触摸的、感受到的这些感到无比喜悦。居然会抚摸自己……从还是挚友那时开始，就如此喜欢我。
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="对现在自己触摸的、感受到的这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0795.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 64)']
[cm]
「对女生产生这种感情……感觉自己……很奇怪」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="「对女生产生这种感情……感觉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2084.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 65)']
[cm]
「……就结果来说，换做是我，男生也好女生也好，无论怎样都好吧」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="「……就结果来说，换做是我，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0796.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 66)']
[cm]
「……可、可是，正因为朝日是男人……才……」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="「……可、可是，正因为朝日是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 67)']
[cm]
　瑞穗的目光掠过我的下半身……虽然外表看不出来变化，但那都是为了女装而做的掩饰。
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="瑞穗的目光掠过我的下半身……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 68)']
[cm]
　观察她反应的同时，也渐渐兴奋起来……也不是疼痛的感觉，而是一种麻酥酥的状态。
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="观察她反应的同时，也渐渐兴奋"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0797.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 69)']
[cm]
「对、对不起……夏天在泳池让你做劈叉这种动作。那时很痛吧」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="「对、对不起……夏天在泳池让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2085.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 70)']
[cm]
「啊哈哈……那件事情，放在今天也成为了美好的回忆啦」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="「啊哈哈……那件事情，放在今"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 71)']
[cm]
　缓解了彼此的紧张后，我的手继续动作。虽然希望能再多抚摸会那对美丽的乳房，不过动作太慢的话会受凉感冒。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="缓解了彼此的紧张后，我的手继"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2086.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 72)']
[cm]
「瑞穗，这次能让我……看看这边么？」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="「瑞穗，这次能让我……看看这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/miz14c.png", "x" => "1000", "y" => "0", "scalex" => "200", "scaley" => "200"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/miz14c.png", "x" => "1000", "y" => "0", "scalex" => "200", "scaley" => "200"])']
[eval exp='global.QImages.update(4, %["file" => "none"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/miz14c.png", "x" => "0", "y" => "720", "scalex" => "200", "scaley" => "200", "time" => "8000"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/miz14c.png", "x" => "0", "y" => "720", "scalex" => "200", "scaley" => "200", "time" => "8000"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [], [%["wait" => "click:1000"]])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 73)']
[cm]
　我慢慢地褪下瑞穗的睡衣。露出了犹如丝绸般光滑细腻的大腿，和可爱的内衣。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="我慢慢地褪下瑞穗的睡衣。露出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0798.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 74)']
[cm]
「……被别人脱下衣服这种事情，只有小时候奶妈做过」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="「……被别人脱下衣服这种事情"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2087.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 75)']
[cm]
「我小的时候是怎样的呢……哇，好光滑」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="「我小的时候是怎样的呢……哇"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "none"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["file" => "data2/画像/ev/miz14c.png", "scalex" => "100", "scaley" => "100", "time" => "0"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "none"])']
[eval exp='global.QImages.update(4, %["file" => "data2/画像/ev/miz14c.png", "scalex" => "100", "scaley" => "100", "time" => "0"])']
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0799.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/h12_02c", 76)']
[cm]
「啊……唔……不要摸来摸去的……好痒……」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="「啊……唔……不要摸来摸去的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 77)']
[cm]
　抚摸了几下大腿，瑞穗却扭过身子想要避开我的抚摸。我则改变方向，向大腿内侧细细摸去。
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="抚摸了几下大腿，瑞穗却扭过身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0800.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 78)']
[cm]
「……嗯……嗯嗯。虽说感觉很好……不过有些不同」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="「……嗯……嗯嗯。虽说感觉很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2088.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 79)']
[cm]
「我想你是今天累了吧。按摩几下才不会影响到明天哦」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="「我想你是今天累了吧。按摩几"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0801.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 80)']
[cm]
「……嗯、嗯唔……嗯唔……」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="「……嗯、嗯唔……嗯唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 81)']
[cm]
　慢慢地，手指向内衣的方向靠近……最终在短裤的股间停住了。
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="慢慢地，手指向内衣的方向靠近"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 82)']
[cm]
　……这是叫阴阜么……有些鼓鼓的。这以下的地方……还有布料遮挡的部位，是瑞穗重要的地方。
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="……这是叫阴阜么……有些鼓鼓"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 83)']
[cm]
　在触碰那里之前，我稍稍挺身……一边亲吻着瑞穗的乳头，一边揉捏着另一边的乳房。
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="在触碰那里之前，我稍稍挺身…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2089.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 84)']
[cm]
「唔啊……啊唔。啊唔……」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="「唔啊……啊唔。啊唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0802.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 85)']
[cm]
「嗯……咕，唔……嗯，这边更，舒服……胸部那边……还差些……」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="「嗯……咕，唔……嗯，这边更"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 86)']
[cm]
　瑞穗像是在抱住我的头一样。我抬起头和瑞穗互相凝视之后，开始亲吻另一边的乳头，刺溜刺溜像猫一样去舔。
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="瑞穗像是在抱住我的头一样。我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0803.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 87)']
[cm]
「嗯，哈啊啊……唔唔……再用力点吸……」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="「嗯，哈啊啊……唔唔……再用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2090.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 88)']
[cm]
「……这样如何？啾……」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="「……这样如何？啾……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0804.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 89)']
[cm]
「没……没错，就是这样……哈啊……啊，唔嗯……朝日……」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="「没……没错，就是这样……哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 90)']
[cm]
　瑞穗越来越有了感觉……也慢慢地兴奋了起来。
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="瑞穗越来越有了感觉……也慢慢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 91)']
[cm]
　我专注于吸吮乳房，有时还会用嘴唇亲吻她的乳头。我夹住另一个乳头，用手指轻轻地爱抚，偶尔会连整个乳房一起揉捏。
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="我专注于吸吮乳房，有时还会用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0805.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 92)']
[cm]
「哈啊，哈啊……已经没问题了……该下面了……」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="「哈啊，哈啊……已经没问题了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2091.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 93)']
[cm]
「啾……嗯嗯。抱歉，有点入迷了……」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="「啾……嗯嗯。抱歉，有点入迷"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 94)']
[cm]
　在淡淡地灯光下，瑞穗的乳房闪烁着晶莹的光芒……由于吸得过于入迷，身体越来越热，我们两人都出了很多的汗。
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="在淡淡地灯光下，瑞穗的乳房闪"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 95)']
[cm]
　……然后。我朝瑞穗双腿张开的地方看去，发现内裤上出现了一点刚才没有的湿痕。
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="……然后。我朝瑞穗双腿张开的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2092.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 96)']
[cm]
「我要摸了……瑞穗。最初，会从这上面开始摸……」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="「我要摸了……瑞穗。最初，会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/miz14d.png", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "time" => "0"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/miz14d.png", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "time" => "0"])']
[eval exp='global.QImages.update(4, %["file" => "none"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0806.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 97)']
[cm]
「啊啊……唔，咕……嗯咕……嗯咕唔唔……！」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="「啊啊……唔，咕……嗯咕……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 98)']
[cm]
　发出很大的声音后，瑞穗大幅度得弄散了头发……有这么舒服啊。我不假思索得停下了抚摸内裤潮湿部分的手指，然后盯着那里看。
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="发出很大的声音后，瑞穗大幅度"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 99)']
[cm]
　即使隔着内裤的那层布，我也知道爱液正从裂缝之中渗出。瑞穗的那里非常的柔软，也非常的热。
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="即使隔着内裤的那层布，我也知"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0807.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 100)']
[cm]
「……不行……会听到声音的……」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="「……不行……会听到声音的…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2093.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 101)']
[cm]
「……嗯。但是，不忍一下的话就没办法继续了？」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="「……嗯。但是，不忍一下的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0808.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 102)']
[cm]
「……因为朝日太熟练了……如果不能再慢点的话，我会……」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="「……因为朝日太熟练了……如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 103)']
[cm]
　由于对第一次合体的期待，导致变得容易有感觉了吗……还是说瑞穗本来就那么敏感。
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="由于对第一次合体的期待，导致"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 104)']
[cm]
　……我很难想象自己自然而然的就熟练了。对于H的事情，我是不是很有才能……
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="……我很难想象自己自然而然的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2094.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 105)']
[cm]
「那么，我会慢慢来的……现在脱掉，还会很难为情吧？」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="「那么，我会慢慢来的……现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0809.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 106)']
[cm]
「这里……还是，被看到了会想去死的……」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="「这里……还是，被看到了会想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 107)']
[cm]
　是啊……即使是我，在自己男性的那个被瑞穗看到的时候，也会因为过于不好意思而不知所措。
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="是啊……即使是我，在自己男性"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 108)']
[cm]
　我再次慢慢地伸出了手指。然后在潮湿的内裤上，开始用手指上下擦动。
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="我再次慢慢地伸出了手指。然后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0810.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 109)']
[cm]
「……咕，呼……唔，嗯呼……哈啊啊……嗯，呀啊啊……」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="「……咕，呼……唔，嗯呼……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 110)']
[cm]
　瑞穗内裤上的湿痕越来越大……也越来越潮湿。我无法完全控制住自己的兴奋感，只好谨慎得把声音压到喉咙中。
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="瑞穗内裤上的湿痕越来越大……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2095.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 111)']
[cm]
「……瑞穗，你看起来很舒服。哪里最舒服？」
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="「……瑞穗，你看起来很舒服。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0811.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 112)']
[cm]
「……现在朝日正在摸的地方……哈啊嗯……嗯嗯……！」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="「……现在朝日正在摸的地方…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 113)']
[cm]
　为了不让瑞穗感觉到疼痛，我让中指和食指上下来回擦动。之后我感觉到瑞穗紧紧地抓住了床单。
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="为了不让瑞穗感觉到疼痛，我让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 114)']
[cm]
　由于越来越潮湿，差不多必须要脱下来了……这么想的同时，我刚用手指伸向内裤所在的腰部，瑞穗就摇着头说不行。
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="由于越来越潮湿，差不多必须要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0812.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 115)']
[cm]
「哈啊，哈啊……不行……被看的话还是会害羞……」
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="「哈啊，哈啊……不行……被看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2096.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 116)']
[cm]
「是，是吗……唔嗯……」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="「是，是吗……唔嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 117)']
[cm]
　只要能自热而然的脱掉就够了，但是我没有做到那种程度的技术。强行脱掉什么的，我绝对不能做……
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="只要能自热而然的脱掉就够了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0813.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 118)']
[cm]
「……差不多，我也想让……朝日舒服了」
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="「……差不多，我也想让……朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2097.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 119)']
[cm]
「呃……让，让我？」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="「呃……让，让我？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 120)']
[cm]
　我一下子惊慌了起来。自己来让瑞穗舒服还好说，但是反过来那就不一样了。
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="我一下子惊慌了起来。自己来让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2098.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 121)']
[cm]
「唔，嗯……我知道了。那么，我要脱了能不能转一下头不要看」
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="「唔，嗯……我知道了。那么，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07d.png"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["show" => "false"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07d.png"])']
[eval exp='global.QImages.update(4, %["show" => "false"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 122)']
[cm]
　瑞穗遵从了我，就这样在床上横躺着别过了头。不过，她悄悄偷看我的背后的样子很可爱。
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="瑞穗遵从了我，就这样在床上横"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0815.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 123)']
[cm]
「……这么说，虽然感觉有点怪。不过朝日，你的屁股好漂亮……」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="「……这么说，虽然感觉有点怪"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["show" => "false", "hide" => "true", "x" => "1100", "file0" => "朝日/", "file1" => "ASA_", "file2" => "S_", "file3" => "4_", "file4" => "0_", "file5" => "05", "storage" => ""]]], [])']
[eval exp='global.QActors.update(7, %["show" => "false", "hide" => "true", "x" => "1100", "file0" => "朝日/", "file1" => "ASA_", "file2" => "S_", "file3" => "4_", "file4" => "0_", "file5" => "05", "storage" => ""], "avg")']
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2099.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/h12_02c", 124)']
[cm]
「呃……咳，咳。瑞穗，你看得太仔细了……」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="「呃……咳，咳。瑞穗，你看得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 125)']
[cm]
　身为花之宫家的大小姐，让她说出屁股之类的话可以吗……不，虽然无忧无虑的样子很可爱，但是还是不可以。
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="身为花之宫家的大小姐，让她说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0816.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 126)']
[cm]
「……穿泳衣的时候我从后面看到后，也是那么想的。非常的有弹性，形状非常漂亮」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="「……穿泳衣的时候我从后面看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2100.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 127)']
[cm]
「是，是这样啊……啊哈哈……」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="「是，是这样啊……啊哈哈……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 128)']
[cm]
　把我当成女孩子的时候开始，就一直在观察我的体型吗……这样真亏能不被发现。
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="把我当成女孩子的时候开始，就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 129)']
[cm]
　里想奈也说过我的屁股很大，关于女孩子气的体型方面我很有自信……不，过剩的自信只会让自己走向毁灭。
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="里想奈也说过我的屁股很大，关"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 130)']
[cm]
　我脱下睡裤，把一直被抑制住的那个释放了出来。很久没有在房里这样盯着我的那个看了……我的那个正在勇敢地实行着它的功能。
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="我脱下睡裤，把一直被抑制住的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 131)']
[cm]
　……也就是说，我的那个彻底地膨胀了起来。由于那个的解放感和对接下来要做的事的期待，使一种缓慢的快感一直一跳一跳地游走在我的那个之上。
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="……也就是说，我的那个彻底地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 132)']
[cm]
　我再一次穿上睡裤后，刚一慢慢地上了床，瑞穗就起身看向了我这边。她慢慢地靠近了我，用颤动的手再一次跳掉了我的睡衣。
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="我再一次穿上睡裤后，刚一慢慢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0817.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 133)']
[cm]
「……这就是，朝日的……」
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="「……这就是，朝日的……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 134)']
[cm]
　即使是女性的内衣也不如这样更让人感到羞耻……膨胀到满满的裆部被瑞穗凝神注视着，之后终于脱下了我的内裤。
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="即使是女性的内衣也不如这样更"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png", "show" => "true"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png", "show" => "true"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/miz15a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/miz15a.png"])']
[eval exp='global.QFaces.refresh([%["show" => "false"]], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0818.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 135)']
[cm]
「啊……」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="「啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 136)']
[cm]
　看到那里的瑞穗，被吓得小声叫了一下。果然，瑞穗只有这里不善于对付啊……虽是那么想，不过我从她的视线里感觉不到厌恶。
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="看到那里的瑞穗，被吓得小声叫"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2101.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 137)']
[cm]
「……怎，怎么样啊……果然，和我的形象不符吧」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="「……怎，怎么样啊……果然，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0819.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 138)']
[cm]
「……唔，不……不是这样的。这么大，是怎么藏住的……？」
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="「……唔，不……不是这样的。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2102.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 139)']
[cm]
「这，这个……说明起来有点，会有很难受的成分在里面……」
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="「这，这个……说明起来有点，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 140)']
[cm]
　比起那个被看见，让她知道藏起来的方法会更羞耻。因为那个又是夹着又是按着。
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="比起那个被看见，让她知道藏起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0820.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 141)']
[cm]
「……这就是朝日……身为男人的那个……」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="「……这就是朝日……身为男人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2103.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 142)']
[cm]
「唔……这么盯着看的话……」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="「唔……这么盯着看的话……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 143)']
[cm]
　虽然我想要忍耐住，可是视线刺激着我的那个让我没办法忍住……已，已经不行了……
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="虽然我想要忍耐住，可是视线刺"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 144)']
[cm]
　我的那个突然跳了一下。看到这个的瞬间，瑞穗被吓了一跳。
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="我的那个突然跳了一下。看到这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0821.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 145)']
[cm]
「呀啊……」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="「呀啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2104.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 146)']
[cm]
「……抱，抱歉。吓到你了」
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="「……抱，抱歉。吓到你了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0822.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 147)']
[cm]
「……该，该说抱歉的是我这边。因为一直盯着看，突然就动了起来……」
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="「……该，该说抱歉的是我这边"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2105.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 148)']
[cm]
「它很会，自然而然地动起来……」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="「它很会，自然而然地动起来…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0823.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 149)']
[cm]
「……能摸一下看看吗？」
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="「……能摸一下看看吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2106.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 150)']
[cm]
「……唔，嗯。我在浴室好好地洗过了」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="「……唔，嗯。我在浴室好好地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0824.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 151)']
[cm]
「嗯……好香的气味。这是朝日的气味」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="「嗯……好香的气味。这是朝日"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2107.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 152)']
[cm]
「呃……啊……」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="「呃……啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 153)']
[cm]
　正因为没有自觉，即使是说出这么H的话她也不明白这是什么含义。
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="正因为没有自觉，即使是说出这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 154)']
[cm]
　明明还没有摸到，感觉像是已经提前摸到了一样……主要因为瑞穗过于纯真。
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="明明还没有摸到，感觉像是已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 155)']
[cm]
　瑞穗的指尖慢慢地靠近着我的那个……迄今为止从未被别人摸过的那个终于被我所爱的人摸到了。
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="瑞穗的指尖慢慢地靠近着我的那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2108.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 156)']
[cm]
「哈啊……啊……」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="「哈啊……啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 157)']
[cm]
　明明我的那个还包着皮，瑞穗用手指一滑直接把粉红色的龟头拉了出来。那一瞬间，我立刻有感觉地娇喘了一声。
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="明明我的那个还包着皮，瑞穗用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0825.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 158)']
[cm]
「……疼吗？」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="「……疼吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 159)']
[cm]
　瑞穗一边这样说着，一边用手指对我那缓慢搏动的肉棒，上下往返地运动着……膨胀过的茎根不断地充满着快感，我不由地抓紧了床单。
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="瑞穗一边这样说着，一边用手指"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2109.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 160)']
[cm]
「嗯……不要紧。很舒服……」
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="「嗯……不要紧。很舒服……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0826.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 161)']
[cm]
「……朝日也开始湿了。和我一样啊……」
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="「……朝日也开始湿了。和我一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2110.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 162)']
[cm]
「……嗯……是啊。因为非常的有感觉」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="「……嗯……是啊。因为非常的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0827.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 163)']
[cm]
「该如何做才会更舒服……？」
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="「该如何做才会更舒服……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 164)']
[cm]
　瑞穗的手指，缠绕在我的肉棒上……紧握着它。在这之后，瑞穗似乎不知道该怎么办了，她就这样困惑着。
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="瑞穗的手指，缠绕在我的肉棒上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 165)']
[cm]
　我把手放在她的手上，然后催使她帮我上下运动。
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="我把手放在她的手上，然后催使"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2111.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 166)']
[cm]
「就像这样做的话……啊，啊啊……！」
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="「就像这样做的话……啊，啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0828.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 167)']
[cm]
「……像这样摩擦就可以了吗？嗯……」
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="「……像这样摩擦就可以了吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 168)']
[cm]
　瑞穗的喉咙一边发出低鸣，一边用紧握肉棒的手开始上下运动。动作很生硬，紧紧地，紧紧地被摩擦着，被紧握着。
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="瑞穗的喉咙一边发出低鸣，一边"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2112.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 169)']
[cm]
「呼啊……咕……唔唔……」
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="「呼啊……咕……唔唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 170)']
[cm]
　瑞穗的手每上下往返一次，我都会感觉到无与伦比的快感。即使如此，我的眼神还是勉强没有从帮我做的瑞穗那移开。
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="瑞穗的手每上下往返一次，我都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0829.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 171)']
[cm]
「……想要更让你舒服，该怎么做？」
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="「……想要更让你舒服，该怎么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 172)']
[cm]
　瑞穗用炽热的眼神凝视着我并询问方法。在此期间，她的手还在生硬地帮我做着。
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="瑞穗用炽热的眼神凝视着我并询"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2113.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 173)']
[cm]
「……用嘴……可以吗。不愿意的话，就这样也够……」
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="「……用嘴……可以吗。不愿意"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 174)']
[cm]
　如我所说的那样，再稍微给我做做，我就会第一次往别人的手上射精。谁都没有见过的姿态，会让我的恋人见到……
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="如我所说的那样，再稍微给我做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0830.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 175)']
[cm]
「……就像这样？」
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="「……就像这样？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/miz15b.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/miz15b.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 176)']
[cm]
　瑞穗的嘴靠近我的肉棒后，伸出了桃色的舌头……滑滑的，像是要尝尝味道一样舔了一下表面。
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="瑞穗的嘴靠近我的肉棒后，伸出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2114.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 177)']
[cm]
「唔唔……啊……咕，嗯嗯……」
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="「唔唔……啊……咕，嗯嗯……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0831.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 178)']
[cm]
「……啾。啾……舒服吗……？」
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="「……啾。啾……舒服吗……？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 179)']
[cm]
　像是很爱惜地亲吻之后，瑞穗询问着我。我沉默地点了点头。
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="像是很爱惜地亲吻之后，瑞穗询"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0832.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 180)']
[cm]
「呵呵……朝日好可爱。连回答都做不到什么的」
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="「呵呵……朝日好可爱。连回答"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2115.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 181)']
[cm]
「……随便说话的话，不知道什么时候就会去……唔……」
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="「……随便说话的话，不知道什"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0833.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 182)']
[cm]
「啾……像这样光亲亲就会感觉很舒服？
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="「啾……像这样光亲亲就会感觉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2116.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 183)']
[cm]
「唔嗯……瑞穗的嘴唇，很柔软……呼啊……！」
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="「唔嗯……瑞穗的嘴唇，很柔软"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 184)']
[cm]
　在我打算要说明的时候，瑞穗开始用舌头催促着我的前端。虽然动作还很生硬，不过舌尖会偶然地挑逗我的龟头。
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="在我打算要说明的时候，瑞穗开"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2117.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 185)']
[cm]
「啊……要去，要去了。感觉要去了……抱歉，已经……」
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="「啊……要去，要去了。感觉要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0834.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 186)']
[cm]
「已经很湿了……朝日，这样继续下去会发生什么？ 啾……」
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="「已经很湿了……朝日，这样继"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 187)']
[cm]
　因为之前是频率比较低的爱抚，所以我还能勉强忍下来……继续这样下去的话，我怕是忍不住了。
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="因为之前是频率比较低的爱抚，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2118.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 188)']
[cm]
「……那个……在保健课上，我学习过这些。这个，为了造人的……」
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="「……那个……在保健课上，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0835.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 189)']
[cm]
「……啊。唔，嗯……我知道了。是快要出来了吧」
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="「……啊。唔，嗯……我知道了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 190)']
[cm]
　强烈的羞耻心让我脸上仿佛要喷出火了，我默默地点了点头。只是稍微点了下头就感觉快要去了……
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="强烈的羞耻心让我脸上仿佛要喷"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0836.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 191)']
[cm]
「忍不住也没关系啊……？太乱来的话，说不定对身体不好」
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="「忍不住也没关系啊……？太乱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2119.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 192)']
[cm]
「……唔，嗯。但是，在喜欢的人面前射出来……有点不好意思……」
*__tsuki_read_192
[eval exp="global.QReader.arm()"]
[p page="「……唔，嗯。但是，在喜欢的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0837.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 193)']
[cm]
「……不要觉得不好意思，尽情地让我看。朝日的可爱之处」
*__tsuki_read_193
[eval exp="global.QReader.arm()"]
[p page="「……不要觉得不好意思，尽情"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/miz15c.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/miz15c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 194)']
[cm]
　瑞穗说着说着就用手抓住我的那个……放进了她的小嘴里。
*__tsuki_read_194
[eval exp="global.QReader.arm()"]
[p page="瑞穗说着说着就用手抓住我的那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0838.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 195)']
[cm]
「啊……啊唔。嗯，嗯唔……好舒……」
*__tsuki_read_195
[eval exp="global.QReader.arm()"]
[p page="「啊……啊唔。嗯，嗯唔……好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2120.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 196)']
[cm]
「呼啊啊……啊，啊……瑞穗……」
*__tsuki_read_196
[eval exp="global.QReader.arm()"]
[p page="「呼啊啊……啊，啊……瑞穗…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 197)']
[cm]
　感觉都要忍不住哭出来了……瑞穗的嘴里很温暖，也很柔软。我最有感觉的部分，被她嘴里的粘膜彻底地包围住了。
*__tsuki_read_197
[eval exp="global.QReader.arm()"]
[p page="感觉都要忍不住哭出来了……瑞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0839.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 198)']
[cm]
「嗯……嗯唔……啾……啾唔。嗯，嗯咕……」
*__tsuki_read_198
[eval exp="global.QReader.arm()"]
[p page="「嗯……嗯唔……啾……啾唔。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 199)']
[cm]
　瑞穗的喉咙一边像是很难受似地发出着低鸣，一边含住我的那个动了起来……我的那个明明只是进一步深入了几毫米，但是却似乎已经到了极限。
*__tsuki_read_199
[eval exp="global.QReader.arm()"]
[p page="瑞穗的喉咙一边像是很难受似地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0840.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 200)']
[cm]
「嗯呼……嗯，嗯嗯……呼啊。对不起，我没办法全都含进去……」
*__tsuki_read_200
[eval exp="global.QReader.arm()"]
[p page="「嗯呼……嗯，嗯嗯……呼啊。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2121.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 201)']
[cm]
「唔唔嗯……这样就已经很舒服了。谢谢……」
*__tsuki_read_201
[eval exp="global.QReader.arm()"]
[p page="「唔唔嗯……这样就已经很舒服"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0841.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 202)']
[cm]
「太好了……那么，再来一次。哈……啊唔。啾嗯……啾……」
*__tsuki_read_202
[eval exp="global.QReader.arm()"]
[p page="「太好了……那么，再来一次。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2122.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 203)']
[cm]
「……啊……啊，对……就是这样……」
*__tsuki_read_203
[eval exp="global.QReader.arm()"]
[p page="「……啊……啊，对……就是这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0842.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 204)']
[cm]
「呼唔……嗯唔。啾……啾。啾唔……呼唔嗯唔……？」
*__tsuki_read_204
[eval exp="global.QReader.arm()"]
[p page="「呼唔……嗯唔。啾……啾。啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 205)']
[cm]
　我不知道她在说什么……但是，回过神来发现瑞穗的手正在从下方托着我的精囊。就这样开始轻柔地揉捏。
*__tsuki_read_205
[eval exp="global.QReader.arm()"]
[p page="我不知道她在说什么……但是，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2123.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 206)']
[cm]
「嗯啊……啊，哈啊啊……唔，瑞，瑞穗……那，那里是……」
*__tsuki_read_206
[eval exp="global.QReader.arm()"]
[p page="「嗯啊……啊，哈啊啊……唔，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0843.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 207)']
[cm]
「……嗯唔。啾……啾……啾唔……嗯，嗯咕……」
*__tsuki_read_207
[eval exp="global.QReader.arm()"]
[p page="「……嗯唔。啾……啾……啾唔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 208)']
[cm]
　明明一开始把龟头含在嘴里非常的勉强，不知何时变成了含着一半左右……虽然很难受，不过她没有放开继续动着。
*__tsuki_read_208
[eval exp="global.QReader.arm()"]
[p page="明明一开始把龟头含在嘴里非常"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2124.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 209)']
[cm]
「啊……啊……啊，咕……瑞穗，再继续一会……这样的话……啊，咕啊……！」
*__tsuki_read_209
[eval exp="global.QReader.arm()"]
[p page="「啊……啊……啊，咕……瑞穗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 210)']
[cm]
　瑞穗为了不让头发干扰到自己，把挂在脸颊上的头发挂回了耳朵上。瑞穗连眼睛都没有睁开，就这样集中精力继续爱抚着我的那个。
*__tsuki_read_210
[eval exp="global.QReader.arm()"]
[p page="瑞穗为了不让头发干扰到自己，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0844.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 211)']
[cm]
「嗯咕……嗯唔。啾唔……啾唔唔……啾呼。啾……呼啊……」
*__tsuki_read_211
[eval exp="global.QReader.arm()"]
[p page="「嗯咕……嗯唔。啾唔……啾唔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 212)']
[cm]
　把我的那个从嘴里放出来后，瑞穗不断地用舌尖舔着那个上的内筋。在这个瞬间，到那为止的炽热立刻决堤喷出。
*__tsuki_read_212
[eval exp="global.QReader.arm()"]
[p page="把我的那个从嘴里放出来后，瑞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2125.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 213)']
[cm]
「啊……啊啊……去……去了……！」
*__tsuki_read_213
[eval exp="global.QReader.arm()"]
[p page="「啊……啊啊……去……去了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [%["fade" => "cut"]])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "@abmp:dea47b18a5dac17a733523ca", "show" => "true"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/miz15d.png"], "render" => true]], [%["fade" => "cut"]])']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/miz15d.png"])']
[eval exp='global.QImages.update(4, %["file" => "@abmp:dea47b18a5dac17a733523ca", "show" => "true"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0845.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 214)']
[cm]
「呼啊……啊」
*__tsuki_read_214
[eval exp="global.QReader.arm()"]
[p page="「呼啊……啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 215)']
[cm]
　经过幅度较大的抽搐后，我的那个的前端，一下子猛烈地喷射出了精液。
*__tsuki_read_215
[eval exp="global.QReader.arm()"]
[p page="经过幅度较大的抽搐后，我的那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2126.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 216)']
[cm]
「咕啊……唔唔……还，还要……来……！」
*__tsuki_read_216
[eval exp="global.QReader.arm()"]
[p page="「咕啊……唔唔……还，还要…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => true]], [%["fade" => "cut"]])']
[eval exp='global.QImages.update(4, %["file" => "none"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "@abmp:1ac81465631f953bcd762639"], "render" => true]], [%["fade" => "cut"]])']
[eval exp='global.QImages.update(4, %["file" => "@abmp:1ac81465631f953bcd762639"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 217)']
[cm]
　在第一次的余韵之中，又到来了更大的波浪。在瑞穗的眼前，我又像喷泉一样再一次地射出乳白的液体。
*__tsuki_read_217
[eval exp="global.QReader.arm()"]
[p page="在第一次的余韵之中，又到来了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0846.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 218)']
[cm]
「居然那么多……看来忍了很久啊，朝日……」
*__tsuki_read_218
[eval exp="global.QReader.arm()"]
[p page="「居然那么多……看来忍了很久"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2127.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 219)']
[cm]
「……唔嗯……抱歉，都沾到你了……」
*__tsuki_read_219
[eval exp="global.QReader.arm()"]
[p page="「……唔嗯……抱歉，都沾到你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 220)']
[cm]
　我没有这样射精过的经历，所以自己也不知道是怎么射出的……
*__tsuki_read_220
[eval exp="global.QReader.arm()"]
[p page="我没有这样射精过的经历，所以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 221)']
[cm]
　……暂时把精液留在身上可以吗。看着瑞穗沾了精液的脸，感觉十分抱歉。
*__tsuki_read_221
[eval exp="global.QReader.arm()"]
[p page="……暂时把精液留在身上可以吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0847.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 222)']
[cm]
「……虽然沾了很多……不过是朝日的话，我不讨厌」
*__tsuki_read_222
[eval exp="global.QReader.arm()"]
[p page="「……虽然沾了很多……不过是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2128.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 223)']
[cm]
「……谢，谢谢。但是，早点擦掉会感觉好很多吧」
*__tsuki_read_223
[eval exp="global.QReader.arm()"]
[p page="「……谢，谢谢。但是，早点擦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0848.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 224)']
[cm]
「这个是，一直沾着最后会发炎吗？」
*__tsuki_read_224
[eval exp="global.QReader.arm()"]
[p page="「这个是，一直沾着最后会发炎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 225)']
[cm]
　这个谁知道……姑且成分是蛋白质，干了之后估计会很难闻。
*__tsuki_read_225
[eval exp="global.QReader.arm()"]
[p page="这个谁知道……姑且成分是蛋白"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2129.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 226)']
[cm]
「总，总之擦掉吧……稍微等我一下，瑞穗」
*__tsuki_read_226
[eval exp="global.QReader.arm()"]
[p page="「总，总之擦掉吧……稍微等我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07d.png"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["show" => "false"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["file" => "none"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07d.png"])']
[eval exp='global.QImages.update(3, %["file" => "none"])']
[eval exp='global.QImages.update(4, %["show" => "false"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 227)']
[cm]
　我从床上下来，开始寻找看起来能很好擦拭瑞穗的脸的东西……只找到了含有化妆水的棉布，不过这个正好可以用。
*__tsuki_read_227
[eval exp="global.QReader.arm()"]
[p page="我从床上下来，开始寻找看起来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0849.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 228)']
[cm]
「嗯……谢谢……之后我自己来擦，没关系的……」
*__tsuki_read_228
[eval exp="global.QReader.arm()"]
[p page="「嗯……谢谢……之后我自己来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 229)']
[cm]
　瑞穗在中途开始自己擦拭脸和手……实在是羞耻至极。
*__tsuki_read_229
[eval exp="global.QReader.arm()"]
[p page="瑞穗在中途开始自己擦拭脸和手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0850.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 230)']
[cm]
「……朝日，没事吧？累了吗？」
*__tsuki_read_230
[eval exp="global.QReader.arm()"]
[p page="「……朝日，没事吧？累了吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2130.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 231)']
[cm]
「唔，唔嗯……我十分精神。瑞穗呢？」
*__tsuki_read_231
[eval exp="global.QReader.arm()"]
[p page="「唔，唔嗯……我十分精神。瑞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 232)']
[cm]
　脸擦干净之后，瑞穗凝视着我……其视线，移动到了我的下面。
*__tsuki_read_232
[eval exp="global.QReader.arm()"]
[p page="脸擦干净之后，瑞穗凝视着我…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2131.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 233)']
[cm]
「啊……抱，抱歉。我马上，好好穿上裤子……」
*__tsuki_read_233
[eval exp="global.QReader.arm()"]
[p page="「啊……抱，抱歉。我马上，好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0851.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 234)']
[cm]
「……今天，不能继续吗？我和朝日，还没……」
*__tsuki_read_234
[eval exp="global.QReader.arm()"]
[p page="「……今天，不能继续吗？我和"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 235)']
[cm]
　还没做呢。我居然让瑞穗说到这种程度……别说去引导了，我根本就是不合格。
*__tsuki_read_235
[eval exp="global.QReader.arm()"]
[p page="还没做呢。我居然让瑞穗说到这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2132.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 236)']
[cm]
「……我，完全没问题。瑞穗要是觉得可以的话……今天，我想做到最后」
*__tsuki_read_236
[eval exp="global.QReader.arm()"]
[p page="「……我，完全没问题。瑞穗要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0852.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 237)']
[cm]
「……不是最后，请改成最次。听着好寂寞的」
*__tsuki_read_237
[eval exp="global.QReader.arm()"]
[p page="「……不是最后，请改成最次。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 238)']
[cm]
　……仅仅被爱抚着，然后被那样弄高潮了……明明这样的感觉就像只是见识到了乐园的一部分。
*__tsuki_read_238
[eval exp="global.QReader.arm()"]
[p page="……仅仅被爱抚着，然后被那样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 239)']
[cm]
　我们不断重复着像这样相爱的行为。这是至今为止我们不曾知道的，恋爱中非常重要的一部分。
*__tsuki_read_239
[eval exp="global.QReader.arm()"]
[p page="我们不断重复着像这样相爱的行"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2133.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 240)']
[cm]
「……之后请多指教呢，瑞穗」
*__tsuki_read_240
[eval exp="global.QReader.arm()"]
[p page="「……之后请多指教呢，瑞穗」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0853.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 241)']
[cm]
「嗯……我也是。为了让朝日高兴，我会努力的」
*__tsuki_read_241
[eval exp="global.QReader.arm()"]
[p page="「嗯……我也是。为了让朝日高"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 242)']
[cm]
　我的心中充满了感动……凭借这样的心情我们可以在一起。
*__tsuki_read_242
[eval exp="global.QReader.arm()"]
[p page="我的心中充满了感动……凭借这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 243)']
[cm]
　第一次，一生只有一次。我不会忘记的……在这个雪夜所发生的事，永远不会。
*__tsuki_read_243
[eval exp="global.QReader.arm()"]
[p page="第一次，一生只有一次。我不会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png", "show" => "true"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png", "show" => "true"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/miz16a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/miz16a.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 244)']
[cm]
　本想从正面上直接进去，不过这比想象中困难……身体重叠一起后，我无法确认瑞穗的入口的位置了。
*__tsuki_read_244
[eval exp="global.QReader.arm()"]
[p page="本想从正面上直接进去，不过这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 245)']
[cm]
　由于试了很多次都没能成功，所以我直接让瑞穗背对着我。
*__tsuki_read_245
[eval exp="global.QReader.arm()"]
[p page="由于试了很多次都没能成功，所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0854.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 246)']
[cm]
「……朝日，这样就可以了？」
*__tsuki_read_246
[eval exp="global.QReader.arm()"]
[p page="「……朝日，这样就可以了？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 247)']
[cm]
　瑞穗在床单上，向处在身后的我询问道。白皙如一个大桃子般的屁股，摇来摇去十分诱惑。
*__tsuki_read_247
[eval exp="global.QReader.arm()"]
[p page="瑞穗在床单上，向处在身后的我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 248)']
[cm]
　还有，因为重力，胸部比正常挺胸的时候看着还要大……只要稍微动一动，胸部就会大幅度摇晃。
*__tsuki_read_248
[eval exp="global.QReader.arm()"]
[p page="还有，因为重力，胸部比正常挺"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0855.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 249)']
[cm]
「……那个，总是这个姿势太让人害羞了……快点进来……」
*__tsuki_read_249
[eval exp="global.QReader.arm()"]
[p page="「……那个，总是这个姿势太让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2134.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 250)']
[cm]
「……嗯。先习惯下吧……我用手指了」
*__tsuki_read_250
[eval exp="global.QReader.arm()"]
[p page="「……嗯。先习惯下吧……我用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0856.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 251)']
[cm]
「嗯、嗯……能进来么……」
*__tsuki_read_251
[eval exp="global.QReader.arm()"]
[p page="「嗯、嗯……能进来么……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 252)']
[cm]
　瑞穗的那里，还没有接纳过什么……我想让她好好地放松下。
*__tsuki_read_252
[eval exp="global.QReader.arm()"]
[p page="瑞穗的那里，还没有接纳过什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 253)']
[cm]
　我把手指舔湿后，再次触碰到紧闭的蜜穴处，尝试慢慢地打开
*__tsuki_read_253
[eval exp="global.QReader.arm()"]
[p page="我把手指舔湿后，再次触碰到紧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0857.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 254)']
[cm]
「呼啊……不、不行……别这样」
*__tsuki_read_254
[eval exp="global.QReader.arm()"]
[p page="「呼啊……不、不行……别这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 255)']
[cm]
　渗出来的爱液，一丝丝地落下，用手指沾了些，我舔了舔想知道是什么味道。
*__tsuki_read_255
[eval exp="global.QReader.arm()"]
[p page="渗出来的爱液，一丝丝地落下，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 256)']
[cm]
　……该怎么形容呢。淡淡的咸味，或是说，一股H的味道。
*__tsuki_read_256
[eval exp="global.QReader.arm()"]
[p page="……该怎么形容呢。淡淡的咸味"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2135.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 257)']
[cm]
「……我要进去了，瑞穗。放松……」
*__tsuki_read_257
[eval exp="global.QReader.arm()"]
[p page="「……我要进去了，瑞穗。放松"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 258)']
[cm]
　受到微微颤抖的粉红色秘肉的诱惑，我轻轻地把手指插进瑞穗的蜜穴……非常的温暖，被爱液湿润后意外地滑润。
*__tsuki_read_258
[eval exp="global.QReader.arm()"]
[p page="受到微微颤抖的粉红色秘肉的诱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0858.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 259)']
[cm]
「嗯……进，进来了……朝日的……手指……，哈啊啊……」
*__tsuki_read_259
[eval exp="global.QReader.arm()"]
[p page="「嗯……进，进来了……朝日的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 260)']
[cm]
　第二关节左右进入后，我暂时停下了手指……每当瑞穗用力呼吸的时候，我的手指都会被紧紧勒住。
*__tsuki_read_260
[eval exp="global.QReader.arm()"]
[p page="第二关节左右进入后，我暂时停"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 261)']
[cm]
　……要进入到这里面吗……要是做这种事的话，无论多少我都感觉不会持久。我感觉到下腹部炽热的阵阵疼痛后，开始慢慢地用手指来回抽动。
*__tsuki_read_261
[eval exp="global.QReader.arm()"]
[p page="……要进入到这里面吗……要是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0859.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 262)']
[cm]
「呼啊……啊，啊嗯……嗯，嗯呼唔唔……，嗯唔唔……！」
*__tsuki_read_262
[eval exp="global.QReader.arm()"]
[p page="「呼啊……啊，啊嗯……嗯，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 263)']
[cm]
　那里不断冒着水声，为了不伤到那，我温柔地搅动着。瑞穗为了控制住声音，用手背堵住嘴发出了含混不清的声音。
*__tsuki_read_263
[eval exp="global.QReader.arm()"]
[p page="那里不断冒着水声，为了不伤到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0860.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 264)']
[cm]
「……啊唔唔……嗯嗯……朝，朝日……不，不行，那里……要是用舔的话……，哈啊啊……！」
*__tsuki_read_264
[eval exp="global.QReader.arm()"]
[p page="「……啊唔唔……嗯嗯……朝，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 265)']
[cm]
　手指进入瑞穗的阴裂后，我试着用舌头舔着周围……感觉爱液的味道，和刚才不一样了。
*__tsuki_read_265
[eval exp="global.QReader.arm()"]
[p page="手指进入瑞穗的阴裂后，我试着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2136.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 266)']
[cm]
「啾……嗯嗯。好好弄湿会比较好……再稍微继续一会」
*__tsuki_read_266
[eval exp="global.QReader.arm()"]
[p page="「啾……嗯嗯。好好弄湿会比较"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 267)']
[cm]
　我的手指一拔出，床单上就会有点点滴滴的露水落下。我毫不在意地把湿润的花瓣从下到上舔了个遍。
*__tsuki_read_267
[eval exp="global.QReader.arm()"]
[p page="我的手指一拔出，床单上就会有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0861.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 268)']
[cm]
「……啊……啊……啊，朝日……不行……刚才，我……」
*__tsuki_read_268
[eval exp="global.QReader.arm()"]
[p page="「……啊……啊……啊，朝日…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 269)']
[cm]
　不知为何我明白瑞穗想要说什么，不过我完全没有在意……如果是自己喜欢的人，什么都不会在意的。
*__tsuki_read_269
[eval exp="global.QReader.arm()"]
[p page="不知为何我明白瑞穗想要说什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2137.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 270)']
[cm]
「……请不要在意。瑞穗的这里，很美味……很滑。啾……嗯唔……啊唔……」
*__tsuki_read_270
[eval exp="global.QReader.arm()"]
[p page="「……请不要在意。瑞穗的这里"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0862.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 271)']
[cm]
「呼啊……啊唔唔……咕，咕唔唔嗯……嗯，嗯嗯……！」
*__tsuki_read_271
[eval exp="global.QReader.arm()"]
[p page="「呼啊……啊唔唔……咕，咕唔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 272)']
[cm]
　在我用嘴唇时而亲吻，时而舔阴唇时，知道了瑞穗最有感觉的地方……在阴裂靠近腹部处，有一个很小的凸起。那里似乎是瑞穗最有感觉的地方。
*__tsuki_read_272
[eval exp="global.QReader.arm()"]
[p page="在我用嘴唇时而亲吻，时而舔阴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 273)']
[cm]
　……好像是叫阴蒂吧。我开始用手指时而按住时而捏着玩弄。
*__tsuki_read_273
[eval exp="global.QReader.arm()"]
[p page="……好像是叫阴蒂吧。我开始用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0863.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 274)']
[cm]
「哈啊啊……啊，啊啊……不行……不要碰那里……！」
*__tsuki_read_274
[eval exp="global.QReader.arm()"]
[p page="「哈啊啊……啊，啊啊……不行"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 275)']
[cm]
　感受完全不同，瑞穗伸出手想要停止爱抚……果然，这是个很好的部位。
*__tsuki_read_275
[eval exp="global.QReader.arm()"]
[p page="感受完全不同，瑞穗伸出手想要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 276)']
[cm]
　……差不多，湿到这种程度没问题了吧。虽然我还想继续爱抚，不过瑞穗已经叫累了。
*__tsuki_read_276
[eval exp="global.QReader.arm()"]
[p page="……差不多，湿到这种程度没问"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2138.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 277)']
[cm]
「……差不多要上了，瑞穗。稍微再张一下腿」
*__tsuki_read_277
[eval exp="global.QReader.arm()"]
[p page="「……差不多要上了，瑞穗。稍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0864.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 278)']
[cm]
「……唔嗯。不用着急也没关系……慢慢来……」
*__tsuki_read_278
[eval exp="global.QReader.arm()"]
[p page="「……唔嗯。不用着急也没关系"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 279)']
[cm]
　刚才我没能好好进入，这种姿势的话……能够轻易地看到要进入的地方，插错什么的绝对不会有。
*__tsuki_read_279
[eval exp="global.QReader.arm()"]
[p page="刚才我没能好好进入，这种姿势"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 280)']
[cm]
　我用手抓着一直兴奋着且有些阵阵麻痹的那个，对着直到刚才手指还进入过的阴裂处，把前端慢慢地推进入。
*__tsuki_read_280
[eval exp="global.QReader.arm()"]
[p page="我用手抓着一直兴奋着且有些阵"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2139.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 281)']
[cm]
「嗯……啊，滑下来了……」
*__tsuki_read_281
[eval exp="global.QReader.arm()"]
[p page="「嗯……啊，滑下来了……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0865.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 282)']
[cm]
「那，那边不对……应该是这边……嗯……」
*__tsuki_read_282
[eval exp="global.QReader.arm()"]
[p page="「那，那边不对……应该是这边"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 283)']
[cm]
　瑞穗有些担心了吗，她亲自摸索着为我指出了入口……这是何等的H。
*__tsuki_read_283
[eval exp="global.QReader.arm()"]
[p page="瑞穗有些担心了吗，她亲自摸索"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 284)']
[cm]
　我就这样随着指引，再次把肉棒贴到蜜穴口。然后，为了不错过去用手抓着前端推了进去。
*__tsuki_read_284
[eval exp="global.QReader.arm()"]
[p page="我就这样随着指引，再次把肉棒"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/miz16b.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/miz16b.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0866.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 285)']
[cm]
「嗯……嗯嗯……进……来了，朝日……啊，嗯咕唔唔……！」
*__tsuki_read_285
[eval exp="global.QReader.arm()"]
[p page="「嗯……嗯嗯……进……来了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2140.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 286)']
[cm]
「咕唔唔……啊……啊啊……」
*__tsuki_read_286
[eval exp="global.QReader.arm()"]
[p page="「咕唔唔……啊……啊啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 287)']
[cm]
　这是何等的紧……像是虎钳之类的一样。但是和疼痛相等的，是被束缚住的那个挣扎于快乐之中。
*__tsuki_read_287
[eval exp="global.QReader.arm()"]
[p page="这是何等的紧……像是虎钳之类"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0867.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 288)']
[cm]
「好痛……好痛……」
*__tsuki_read_288
[eval exp="global.QReader.arm()"]
[p page="「好痛……好痛……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2141.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 289)']
[cm]
「瑞穗……咕，唔唔……」
*__tsuki_read_289
[eval exp="global.QReader.arm()"]
[p page="「瑞穗……咕，唔唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 290)']
[cm]
　我更进一步拉近瑞穗的腰，让肉棒更深入的时候……红色的液体从结合处渗了出来。
*__tsuki_read_290
[eval exp="global.QReader.arm()"]
[p page="我更进一步拉近瑞穗的腰，让肉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 291)']
[cm]
　……流血了。想到拔出来会比较好后，我想要拉动自己的腰。只是这么轻微的动作，我就有了猛烈到要射精程度的快感。
*__tsuki_read_291
[eval exp="global.QReader.arm()"]
[p page="……流血了。想到拔出来会比较"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2142.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 292)']
[cm]
「……瑞穗，抱歉……让你那么痛苦……」
*__tsuki_read_292
[eval exp="global.QReader.arm()"]
[p page="「……瑞穗，抱歉……让你那么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0868.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 293)']
[cm]
「……我才是……明明打算要忍住的……没想到会那么疼……」
*__tsuki_read_293
[eval exp="global.QReader.arm()"]
[p page="「……我才是……明明打算要忍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0869.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 294)']
[cm]
「但是，没关系……下次我可以忍住的。我会接受住朝日的……」
*__tsuki_read_294
[eval exp="global.QReader.arm()"]
[p page="「但是，没关系……下次我可以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2143.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 295)']
[cm]
「……谢谢。我会慢慢地，再来一次……」
*__tsuki_read_295
[eval exp="global.QReader.arm()"]
[p page="「……谢谢。我会慢慢地，再来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 296)']
[cm]
　看到流出了血，本打算不能再勉强继续的……但是瑞穗都这么说了的话，我也想要继续前进。
*__tsuki_read_296
[eval exp="global.QReader.arm()"]
[p page="看到流出了血，本打算不能再勉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0870.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 297)']
[cm]
「……咕唔……唔唔……唔咕……嗯，嗯嗯……！」
*__tsuki_read_297
[eval exp="global.QReader.arm()"]
[p page="「……咕唔……唔唔……唔咕…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 298)']
[cm]
　再次，肉棒慢慢地没入瑞穗的身体里……进入到一半的时候，肉棒开始感觉到了更加强烈的束缚感。
*__tsuki_read_298
[eval exp="global.QReader.arm()"]
[p page="再次，肉棒慢慢地没入瑞穗的身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0871.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 299)']
[cm]
「好疼……虽然很疼……好疼……啊，啊啊……！」
*__tsuki_read_299
[eval exp="global.QReader.arm()"]
[p page="「好疼……虽然很疼……好疼…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2144.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 300)']
[cm]
「嗯……！」
*__tsuki_read_300
[eval exp="global.QReader.arm()"]
[p page="「嗯……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 301)']
[cm]
　在瑞穗发出声音的时候，肉棒推开了狭小的地方到达了深处。直到刚才为止侵入时所受到的阻挡就像是假的一样，像是突然就到达了。
*__tsuki_read_301
[eval exp="global.QReader.arm()"]
[p page="在瑞穗发出声音的时候，肉棒推"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 302)']
[cm]
　……我认为疼的话坦率地说出来可能会比较好。这样会反过来让紧张得到舒缓……不对，这种事情到如今已经无所谓了。
*__tsuki_read_302
[eval exp="global.QReader.arm()"]
[p page="……我认为疼的话坦率地说出来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2145.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 303)']
[cm]
「瑞穗……全部都进去了。谢谢你……」
*__tsuki_read_303
[eval exp="global.QReader.arm()"]
[p page="「瑞穗……全部都进去了。谢谢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0872.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 304)']
[cm]
「……唔嗯……太好了……刚才，我都感觉快要不行了……」
*__tsuki_read_304
[eval exp="global.QReader.arm()"]
[p page="「……唔嗯……太好了……刚才"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 305)']
[cm]
　我也一样……很不安。像这样合为一体的我们，自己完全想象不出来。
*__tsuki_read_305
[eval exp="global.QReader.arm()"]
[p page="我也一样……很不安。像这样合"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 306)']
[cm]
　……我稍微涌现出了一些实感。像这样被瑞穗的身体接受着……是何等的幸运，是何等舒心的行为。
*__tsuki_read_306
[eval exp="global.QReader.arm()"]
[p page="……我稍微涌现出了一些实感。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0873.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 307)']
[cm]
「要动的话，稍微再等等……还很疼……」
*__tsuki_read_307
[eval exp="global.QReader.arm()"]
[p page="「要动的话，稍微再等等……还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2146.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 308)']
[cm]
「唔嗯……没问题的，不管多久我都会等的。太疼的话，什么时候我都可以停下……千万不要勉强」
*__tsuki_read_308
[eval exp="global.QReader.arm()"]
[p page="「唔嗯……没问题的，不管多久"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0874.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 309)']
[cm]
「……肚子像是被木桩刺入一样……虽然很疼，不过稍微有些适应了……」
*__tsuki_read_309
[eval exp="global.QReader.arm()"]
[p page="「……肚子像是被木桩刺入一样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 310)']
[cm]
　肚子被木桩……这哪里是疼。不过如瑞穗所说的那样，蜜穴内的紧张稍微舒缓了起来。
*__tsuki_read_310
[eval exp="global.QReader.arm()"]
[p page="肚子被木桩……这哪里是疼。不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 311)']
[cm]
　……这样的话，说不定可以动起来。不过我在得到瑞穗的许可之前，要抚摸她的腰来安慰她，并不断等待。
*__tsuki_read_311
[eval exp="global.QReader.arm()"]
[p page="……这样的话，说不定可以动起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "data2/画像/ev/miz16c.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(3, %["file" => "data2/画像/ev/miz16c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0875.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 312)']
[cm]
「……朝日……谢谢你，愿意等我」
*__tsuki_read_312
[eval exp="global.QReader.arm()"]
[p page="「……朝日……谢谢你，愿意等"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 313)']
[cm]
　瑞穗的声音稍微变得轻松了很多……虽然还应该很疼，不过她没有勉强自己，这点我明白。
*__tsuki_read_313
[eval exp="global.QReader.arm()"]
[p page="瑞穗的声音稍微变得轻松了很多"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 314)']
[cm]
　我慎重地用手抓住瑞穗那形状很漂亮的屁股……首先，稍微向后拉一下腰把肉棒拔出一半。
*__tsuki_read_314
[eval exp="global.QReader.arm()"]
[p page="我慎重地用手抓住瑞穗那形状很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2147.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 315)']
[cm]
「额……啊啊……瑞穗的里面，好舒服……」
*__tsuki_read_315
[eval exp="global.QReader.arm()"]
[p page="「额……啊啊……瑞穗的里面，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0876.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 316)']
[cm]
「嗯嗯……嗯……朝日……不要顾虑什么，动吧……」
*__tsuki_read_316
[eval exp="global.QReader.arm()"]
[p page="「嗯嗯……嗯……朝日……不要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2148.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 317)']
[cm]
「唔嗯……咕，唔唔……」
*__tsuki_read_317
[eval exp="global.QReader.arm()"]
[p page="「唔嗯……咕，唔唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 318)']
[cm]
　我再一次把肉棒插入深处……我的腰撞到瑞穗的屁股上，完全紧贴着。
*__tsuki_read_318
[eval exp="global.QReader.arm()"]
[p page="我再一次把肉棒插入深处……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 319)']
[cm]
　我的那个从根部到前端就这样被束缚住，然后慢慢地开始抽动。由于过于舒服，每次抽动都会让我感觉到恍惚。
*__tsuki_read_319
[eval exp="global.QReader.arm()"]
[p page="我的那个从根部到前端就这样被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 320)']
[cm]
　……感觉不能坚持太久。我的那个被粘滑且柔软的蜜穴襞缠绕着，紧紧地束缚着……短时间内，我不断感觉到快乐。
*__tsuki_read_320
[eval exp="global.QReader.arm()"]
[p page="……感觉不能坚持太久。我的那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa2149.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 321)']
[cm]
「……瑞穗……疼的地方，已经没事了吗……？」
*__tsuki_read_321
[eval exp="global.QReader.arm()"]
[p page="「……瑞穗……疼的地方，已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0877.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 322)']
[cm]
「嗯……现在已经，好了很多……适应了之后，渐渐地一点也不疼了……嗯嗯……」
*__tsuki_read_322
[eval exp="global.QReader.arm()"]
[p page="「嗯……现在已经，好了很多…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 323)']
[cm]
　有时瑞穗喘出的气，变得稍微带有很H的感觉……明明一开始只能感觉到疼，现在已经不一样了。
*__tsuki_read_323
[eval exp="global.QReader.arm()"]
[p page="有时瑞穗喘出的气，变得稍微带"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0878.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 324)']
[cm]
「……啊……嗯嗯……朝日，再稍微快一点……也可以……额，哈啊……嗯……」
*__tsuki_read_324
[eval exp="global.QReader.arm()"]
[p page="「……啊……嗯嗯……朝日，再"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 325)']
[cm]
　再稍微快一些……明明我现在都感觉快要去了，要是再快的话会无法持久的。
*__tsuki_read_325
[eval exp="global.QReader.arm()"]
[p page="再稍微快一些……明明我现在都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 326)']
[cm]
　但是为了回应瑞穗的话语，我挺起身不由得稳住腰提高了速度。「砰砰」，腰撞到屁股的声音响了起来。
*__tsuki_read_326
[eval exp="global.QReader.arm()"]
[p page="但是为了回应瑞穗的话语，我挺"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "花之宫瑞穗", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz0879.ogg")']
[eval exp='global.QReader.unit("本編/h12_02c", 327)']
[cm]
「嗯……嗯啊。咕，唔唔……嗯，嗯呼。哈啊，啊……嗯嗯……」
*__tsuki_read_327
[eval exp="global.QReader.arm()"]
[p page="「嗯……嗯啊。咕，唔唔……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 328)']
[cm]
　瑞穗渐渐地有了感觉……但是，初夜让她高潮说不定有些困难。
*__tsuki_read_328
[eval exp="global.QReader.arm()"]
[p page="瑞穗渐渐地有了感觉……但是，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 329)']
[cm]
　那样的话，我坦率地去感受快感，不忍耐直接高潮会比较好……而且，她还留有着破瓜之痛。
*__tsuki_read_329
[eval exp="global.QReader.arm()"]
[p page="那样的话，我坦率地去感受快感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 330)']
[cm]
　我渐渐地意识到想要射精……意识到之后，连稳住一次腰都需要很大的勇气。
*__tsuki_read_330
[eval exp="global.QReader.arm()"]
[p page="我渐渐地意识到想要射精……意"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/h12_02c", 331)']
[cm]
　我无法从将要达到的顶点上逃出来。之后要如何动起来，不得不考虑的岔路出现在了我的面前。
*__tsuki_read_331
[eval exp="global.QReader.arm()"]
[p page="我无法从将要达到的顶点上逃出"]
[eval exp="global.QReader.after()"]

*SecneBack
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "true"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QChoice.open("本編/h12_02c", 1, ["靠紧身体动起来", "挺起身动起来"], "avg")']
[s]
*Qseldone_1
[font size="24"]
[qop name="env" arg="clear:def"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "none"]], %["name" => "se01", "props" => %["file" => "none"]], %["name" => "se02", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["clear" => "def"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["clear" => "def"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["clear" => "def"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["clear" => "def"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 2, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 3, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 4, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 5, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 6, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 7, "props" => %["clear" => "def", "storage" => ""]]], [%["fade" => "overlap:500"]])']
[eval exp='global.QReader.applyMessage([%["show" => "false", "fontsize" => "24:24"]], false)']
[eval exp='global.QImages.update(1, %["show" => "false", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "0", "addpri" => "0", "alignx" => "left", "aligny" => "top", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "file" => "none", "rep0" => "pass", "rep1" => "pass", "rep2" => "pass", "rep3" => "pass", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "vol" => "100", "voltype" => "se", "value0" => "pass", "value1" => "pass", "value2" => "pass", "value3" => "pass", "value4" => "pass", "value5" => "pass", "value6" => "pass", "value7" => "pass", "clear" => "def"])']
[eval exp='global.QImages.update(2, %["show" => "false", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "0", "addpri" => "0", "alignx" => "left", "aligny" => "top", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "file" => "none", "rep0" => "pass", "rep1" => "pass", "rep2" => "pass", "rep3" => "pass", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "vol" => "100", "voltype" => "se", "value0" => "pass", "value1" => "pass", "value2" => "pass", "value3" => "pass", "value4" => "pass", "value5" => "pass", "value6" => "pass", "value7" => "pass", "clear" => "def"])']
[eval exp='global.QImages.update(3, %["show" => "false", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "0", "addpri" => "0", "alignx" => "left", "aligny" => "top", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "file" => "none", "rep0" => "pass", "rep1" => "pass", "rep2" => "pass", "rep3" => "pass", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "vol" => "100", "voltype" => "se", "value0" => "pass", "value1" => "pass", "value2" => "pass", "value3" => "pass", "value4" => "pass", "value5" => "pass", "value6" => "pass", "value7" => "pass", "clear" => "def"])']
[eval exp='global.QImages.update(4, %["show" => "false", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "0", "addpri" => "0", "alignx" => "left", "aligny" => "top", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "file" => "none", "rep0" => "pass", "rep1" => "pass", "rep2" => "pass", "rep3" => "pass", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "vol" => "100", "voltype" => "se", "value0" => "pass", "value1" => "pass", "value2" => "pass", "value3" => "pass", "value4" => "pass", "value5" => "pass", "value6" => "pass", "value7" => "pass", "clear" => "def"])']
[eval exp='global.QFx.effectUpdate(%["clear" => "def"],"effect")']
[eval exp='global.QActors.update(1, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(2, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(3, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(4, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(5, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(6, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(7, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QFaces.refresh([%["clear" => "def"]], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QChapter.leave("avg")']
[eval exp='global.QRoutes.advance("本編/h12_02c")']
[s]

*Qsel1_0
[call storage="scenario/select.ks" target="*H12_02C_sel1_0"]
[jump target="*Qseldone_1"]

*Qsel1_1
[call storage="scenario/select.ks" target="*H12_02C_sel1_1"]
[jump target="*Qseldone_1"]
