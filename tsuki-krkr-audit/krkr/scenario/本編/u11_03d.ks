
*MAIN
[eval exp='global.QChapter.enter("avg")']
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/u11_03d", 0, 0)']
[scenetitle arg="\"真·成熟\"|\"11月中旬\""]
[eval exp='global.SceneName = "真·成熟"']
[eval exp='global.QSystem.sceneCheckpoint("本編/u11_03d")']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/u11_03d")']
[if exp='Q.ResultInt==1']
[qscene file="本編/u11_03d"]
[if exp='Q.ResultBtnInt[0]==1']
[eval exp='global.QRoutes.advance("本編/u11_03d")']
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
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "BGM41", "storage" => "data1/音楽/bgm41.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj13a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj13a.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u11_03d", 0)']
[cm]
「只要她期望的是「热烈的」，那不能就这么结束了。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="「只要她期望的是「热烈的」，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 1)']
[cm]
　与其这么说，我自己也喜欢尤希的吻，想要她的吻。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="与其这么说，我自己也喜欢尤希"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1114.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 2)']
[cm]
「嗯……」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6146.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 3)']
[cm]
「嗯」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="「嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 4)']
[cm]
　从自然轻触的吻，慢慢发展到舌头伸入尤希的嘴里面。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="从自然轻触的吻，慢慢发展到舌"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6147.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 5)']
[cm]
「嗯嗯……」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="「嗯嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj13b.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj13b.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6148.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 6)']
[cm]
「嗯……咻……」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="「嗯……咻……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6149.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 7)']
[cm]
「嗯……嗯嗯，呼……嗯姆……啾」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="「嗯……嗯嗯，呼……嗯姆……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6150.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 8)']
[cm]
「嗯姆……呼呼，嗯，姆姆……嗯……」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="「嗯姆……呼呼，嗯，姆姆……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1115.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 9)']
[cm]
「嗯……」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 10)']
[cm]
　一边吻着一边在笑。尤希好像很开心。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="一边吻着一边在笑。尤希好像很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1116.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 11)']
[cm]
「嗯……呼呼呼」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="「嗯……呼呼呼」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6151.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 12)']
[cm]
「嗯呼呼呼……嗯呼，啾，波，波……」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="「嗯呼呼呼……嗯呼，啾，波，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1117.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 13)']
[cm]
「哈……嗯姆，哈，嗯姆……嗯啾……」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="「哈……嗯姆，哈，嗯姆……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6152.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 14)']
[cm]
「啾，波，嗯，哈啊……嗯，嗯嗯……」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="「啾，波，嗯，哈啊……嗯，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 15)']
[cm]
　放在我脸上的手，以怜爱的动作，如同挠痒一般抚摸着我。
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="放在我脸上的手，以怜爱的动作"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1118.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 16)']
[cm]
「哈，哈啊……嗯啾……哈，尤希，真的很喜欢接吻呢」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="「哈，哈啊……嗯啾……哈，尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6153.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 17)']
[cm]
「哈……呼……你，不喜欢吗……？」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="「哈……呼……你，不喜欢吗…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj13a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj13a.png"])']
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1119.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u11_03d", 18)']
[cm]
「不，最喜欢了。但是与尤希这么做的话，稍稍有点害怕」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="「不，最喜欢了。但是与尤希这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6154.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 19)']
[cm]
「害怕？」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="「害怕？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1120.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 20)']
[cm]
「嗯。想要一直像现在这样……一点一点堕落下去的感觉」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="「嗯。想要一直像现在这样……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6155.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 21)']
[cm]
「哼哼，能把那个认真的你变成我的俘虏，我可以认为我的爱情就是有这么强大吗？」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="「哼哼，能把那个认真的你变成"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1121.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 22)']
[cm]
「该说是天使呢，还是小恶魔一些好呢……」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="「该说是天使呢，还是小恶魔一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6156.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 23)']
[cm]
「因为我诱惑了你，所以是坏的一方。你是十分单纯的人哦」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="「因为我诱惑了你，所以是坏的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1122.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 24)']
[cm]
「单纯……」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="「单纯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 25)']
[cm]
　这是表扬的话？
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="这是表扬的话？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6157.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 26)']
[cm]
「现在也是，你看……接吻之后就没有任何动静了……向我索求任何东西都是可以的哦？」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="「现在也是，你看……接吻之后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 27)']
[cm]
　尤希抓住我的手，放在了她的胸上。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="尤希抓住我的手，放在了她的胸"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1123.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 28)']
[cm]
「啊……」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="「啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj13c.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj13c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 29)']
[cm]
　尤希的丰满之物就在我的手中。而且因为是自上而下施加力道，所以手深深地陷了进去。
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="尤希的丰满之物就在我的手中。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 30)']
[cm]
　虽然尤希很大胆……但这也是，嗯，我不够主动的问题也说不定。
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="虽然尤希很大胆……但这也是，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 31)']
[cm]
　我也觉得老让女孩子主动不太好，因为我们是恋人，在被一方需求的时候另一方也要努力回应。
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="我也觉得老让女孩子主动不太好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 32)']
[cm]
　因为我对恋爱也是第一次，隐隐约约也明白了些什么。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="因为我对恋爱也是第一次，隐隐"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1124.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 33)']
[cm]
「嗯姆……」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="「嗯姆……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6158.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 34)']
[cm]
「嗯嗯嗯……哈姆……嗯」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="「嗯嗯嗯……哈姆……嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 35)']
[cm]
　舌与舌再次纠缠，触碰到丰满之物的手也慢慢注入力量。
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="舌与舌再次纠缠，触碰到丰满之"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6159.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 36)']
[cm]
「嗯……嗯，嗯呼……啾……哈啊……」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="「嗯……嗯，嗯呼……啾……哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 37)']
[cm]
　试着注入足够的力量用力地揉着尤希的胸。她的喘息越发激烈了。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="试着注入足够的力量用力地揉着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6160.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 38)']
[cm]
「哈……嗯呼……呼，哈啊……」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="「哈……嗯呼……呼，哈啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6161.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 39)']
[cm]
「嗯，呼……哈……嗯……啾……波……哈」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="「嗯，呼……哈……嗯……啾…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 40)']
[cm]
　如同画圆一般试着抓住整个胸部。
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="如同画圆一般试着抓住整个胸部"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 41)']
[cm]
　因为尺寸有点大，与其说非常有触感……倒不如说手中的质感非常充满诱惑力。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="因为尺寸有点大，与其说非常有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6162.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 42)']
[cm]
「嗯姆，姆……啾，哈，啊姆……哈啊，波……」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="「嗯姆，姆……啾，哈，啊姆…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6163.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 43)']
[cm]
「波，波……啊姆，啾……嗯姆，哈……嗯，姆唔……嗯」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="「波，波……啊姆，啾……嗯姆"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6164.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 44)']
[cm]
「哈啊……唔，更多……今天，我想更被需要……」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="「哈啊……唔，更多……今天，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1125.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 45)']
[cm]
「嗯……」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 46)']
[cm]
　咽了一下口水表示肯定之后，尤希的手如同倾注了所有的爱一般，环绕过我的头后用力抱住了。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="咽了一下口水表示肯定之后，尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6165.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 47)']
[cm]
「哈……嗯姆，哈啊……呼……嗯，姆姆……嗯」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="「哈……嗯姆，哈啊……呼……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6166.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 48)']
[cm]
「波……哈啊……啊，呼唔唔……嗯姆，啾……波，啾……」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="「波……哈啊……啊，呼唔唔…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6167.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 49)']
[cm]
「嗯姆，波，哈，哈啊……波，波 波……嗯，吞咽……嗯姆」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="「嗯姆，波，哈，哈啊……波，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 50)']
[cm]
　尤希兴奋的程度以很相当明显的等级增加着。舌头的动作越来越激烈，对我的手做出的反应也很巨大。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="尤希兴奋的程度以很相当明显的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 51)']
[cm]
　姑且活用了前一次失败后的反省内容，也稍稍去学习了一下。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="姑且活用了前一次失败后的反省"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 52)']
[cm]
　归根结底是自学的，所以无法断言是正确的，曾找过女仆前辈谈过，也听了她们的经验之谈。
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="归根结底是自学的，所以无法断"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 53)']
[cm]
　因为立场是完全相反的，所以虽然用头脑揣摩过，但完全没用。还差点贪心过头把自己也搭进去。
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="因为立场是完全相反的，所以虽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 54)']
[cm]
　这里……上次，把对尤希的注意还不够的部分……
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="这里……上次，把对尤希的注意"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 55)']
[cm]
　我把没有触碰胸部的另一只手伸向了她的下半身。
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="我把没有触碰胸部的另一只手伸"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6168.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 56)']
[cm]
「嗯姆……！？」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="「嗯姆……！？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 57)']
[cm]
　把手插入裙子里，伸向内裤。在那个布料上用两只手指来回按摩。
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="把手插入裙子里，伸向内裤。在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6169.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 58)']
[cm]
「嗯嗯……！哈，噗哈……那，那儿……！？」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="「嗯嗯……！哈，噗哈……那，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 59)']
[cm]
　啊……动摇的很厉害。还是太早了吗……还是说她讨厌这样？
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="啊……动摇的很厉害。还是太早"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6170.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 60)']
[cm]
「太好了……能够对我的身体有兴趣……！」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="「太好了……能够对我的身体有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 61)']
[cm]
　尤希的动摇来自更加根源的部分。
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="尤希的动摇来自更加根源的部分"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6171.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 62)']
[cm]
「呜，呜呜……我还担心对我的身体没有反应呢，终于……！」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="「呜，呜呜……我还担心对我的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1126.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 63)']
[cm]
「那个，对不起。但是真的，尤希太漂亮了，我难进入那种状态。我想以珍重的心情去对待哦？」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="「那个，对不起。但是真的，尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1127.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 64)']
[cm]
「也有自己本身的原因，比如这个打扮之类的……至少把假发拿掉会比较好吧」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="「也有自己本身的原因，比如这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6172.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 65)']
[cm]
「但是拿掉假发、却穿着女性衣物的样子，我也很不习惯」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="「但是拿掉假发、却穿着女性衣"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 66)']
[cm]
　就是啊。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="就是啊。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6173.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 67)']
[cm]
「那个，请吧。虽然有点害怕，但现在是比那个更重要的时候。请好好疼爱我的身体？」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="「那个，请吧。虽然有点害怕，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1128.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 68)']
[cm]
「嗯……」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 69)']
[cm]
　让拥有这么一流身材的女性产生「太好了，能对我的身体有兴趣」这种反应，我认识到了自己有很大的问题。
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="让拥有这么一流身材的女性产生"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 70)']
[cm]
　但是有着更应优先要做的事，要把精神集中到那里……！
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="但是有着更应优先要做的事，要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 71)']
[cm]
　我的手伸入了尤希的内裤里，手指插入了她的体内。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="我的手伸入了尤希的内裤里，手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6174.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 72)']
[cm]
「啊咕……！？疼……！？」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="「啊咕……！？疼……！？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1129.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 73)']
[cm]
「呃」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="「呃」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 74)']
[cm]
　发出了如同悲鸣一般的声音。怎么了。
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="发出了如同悲鸣一般的声音。怎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1130.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 75)']
[cm]
「疼，疼吗？是应该会痛的呢，对不起！」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="「疼，疼吗？是应该会痛的呢，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6175.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 76)']
[cm]
「不，没事，这种程度……只，只是，手指一口气进来，有点害怕自己最重要的东西会不会就这么没了……」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="「不，没事，这种程度……只，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 77)']
[cm]
　啊啊，我是不是又搞砸了。明明女仆前辈犬塚说过「手指在里面动起来会比较舒服」。
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="啊啊，我是不是又搞砸了。明明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6176.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 78)']
[cm]
「请，请继续……如果是为了爱的话，没有任何问题……！」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="「请，请继续……如果是为了爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1131.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 79)']
[cm]
「嗯，那么……」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="「嗯，那么……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 80)']
[cm]
　手指在尤希的体内开始动了起来，滋溜滋溜地上下起伏。
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="手指在尤希的体内开始动了起来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6177.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 81)']
[cm]
「嗯咕……太激烈……！对，对不起，请稍微再慢一点……」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="「嗯咕……太激烈……！对，对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1132.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 82)']
[cm]
「对、对不起！」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="「对、对不起！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 83)']
[cm]
　对不起啊……因为女仆前辈上泷说过「虽然男性拘泥于抽插，但其实搅拌的动作会更有感觉呢」……
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="对不起啊……因为女仆前辈上泷"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 84)']
[cm]
　她们一定是更高级的人士，对于第一次做这种事的尤希做出同样的举动，真是对不起……
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="她们一定是更高级的人士，对于"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6178.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 85)']
[cm]
「但，但是……说不定有点习惯了……」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="「但，但是……说不定有点习惯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1133.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 86)']
[cm]
「诶？」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6179.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 87)']
[cm]
「请……继续，把手指放在里面……」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="「请……继续，把手指放在里面"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 88)']
[cm]
　尤希对我说出了鼓舞的话。
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="尤希对我说出了鼓舞的话。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 89)']
[cm]
　我一边对自己的不中用感到羞愧，一边尽可能缓慢地在她体内做着波浪运动。
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="我一边对自己的不中用感到羞愧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj13d.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj13d.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6180.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 90)']
[cm]
「哈……哈，呼……嗯，嗯咕……」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="「哈……哈，呼……嗯，嗯咕…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6181.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 91)']
[cm]
「哈啊……呼，嗯，嗯嗯……！嗯，好，好棒……一定……嗯，嗯唔唔唔唔……！」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="「哈啊……呼，嗯，嗯嗯……！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1134.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 92)']
[cm]
「没关系吗？疼的话不要勉强自己」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="「没关系吗？疼的话不要勉强自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6182.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 93)']
[cm]
「没有问题……请再，继续……」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="「没有问题……请再，继续……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1135.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 94)']
[cm]
「嗯……如果感到不舒服了要说哦，如果弄错了还这么继续下去很不好……」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="「嗯……如果感到不舒服了要说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6183.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 95)']
[cm]
「不，不是的……因为跟上次进行的方式不一样……我想你是不是，还特意地去学习了一番呢……」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="「不，不是的……因为跟上次进"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6184.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 96)']
[cm]
「为了能和我结合而努力的举动，让我很开心……所以疼痛什么的才感觉不到呢……」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="「为了能和我结合而努力的举动"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1136.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 97)']
[cm]
「尤希……」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="「尤希……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 98)']
[cm]
　连这种事都注意到了啊。欢喜的心情不断涌现，想跟她再次好好地接一次吻。
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="连这种事都注意到了啊。欢喜的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6185.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 99)']
[cm]
「嗯姆……嗯，呼……嗯嗯，嗯，嗯嗯嗯……嗯唔……」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="「嗯姆……嗯，呼……嗯嗯，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6186.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 100)']
[cm]
「嗯，哈啊……嗯嗯……嗯！嗯，啊……现，现在的感觉有点舒服……嗯！」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="「嗯，哈啊……嗯嗯……嗯！嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6187.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 101)']
[cm]
「嗯嗯……嗯！嗯，哈……啊，呼唔……嗯！嗯，嗯咕！」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="「嗯嗯……嗯！嗯，哈……啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 102)']
[cm]
　因为手指进入体内而一直绷紧着的尤希，渐渐地放松了下来。
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="因为手指进入体内而一直绷紧着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 103)']
[cm]
　不仅这样，反而为了更加靠近我似的，紧紧地贴了上来。
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="不仅这样，反而为了更加靠近我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6188.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 104)']
[cm]
「哈，哈啊，呼……嗯，咕……嗯！」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="「哈，哈啊，呼……嗯，咕……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6189.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 105)']
[cm]
「唔唔……嗯嗯！嗯，哈，呼啊……啊，啊啊，嗯，呀！」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="「唔唔……嗯嗯！嗯，哈，呼啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6190.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 106)']
[cm]
「啊，啊啊……唔唔……啊，那里……嗯！」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="「啊，啊啊……唔唔……啊，那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1137.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 107)']
[cm]
「什么？又弄疼你了吗？」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="「什么？又弄疼你了吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6191.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 108)']
[cm]
「不，不是的，正好相反……大概我的身体已经习惯了……」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="「不，不是的，正好相反……大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6192.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 109)']
[cm]
「那个，请继续上次没做成的事……」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="「那个，请继续上次没做成的事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1138.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 110)']
[cm]
「嗯」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="「嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 111)']
[cm]
　如果尤希期望的话，那现在正是时候吧。
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="如果尤希期望的话，那现在正是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 112)']
[cm]
　我慢慢地把她推倒，让她的身体躺下。
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="我慢慢地把她推倒，让她的身体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj14a.png"], "render" => true]], [%["fade" => "rule:1000:wipe_08:$00"]])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj14a.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1139.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 113)']
[cm]
「那么，趁着尤希的身体准备就绪的时候……」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="「那么，趁着尤希的身体准备就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6193.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 114)']
[cm]
「是」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="「是」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 115)']
[cm]
　虽然对采取跟上次一样的姿势有点不安，但由于没有更好的方案，眼下也就只能这么办了。
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="虽然对采取跟上次一样的姿势有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 116)']
[cm]
　因为犬塚说过，也有让尤希采用上体位，或是背入式什么的方法，但这才是最基本的姿势。我打算试着遵从她所说的，基础是最重要的。
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="因为犬塚说过，也有让尤希采用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1140.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 117)']
[cm]
「这次也没有什么好焦急的，如果无法忍受的话，请不要勉强自己」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="「这次也没有什么好焦急的，如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6194.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 118)']
[cm]
「是，我会这么做。一直坚信这之后我们会一直在一起，所以一点都不焦急」
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="「是，我会这么做。一直坚信这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 119)']
[cm]
　是的。因为哥哥给予了我们机会，这之后我们仍然还有时间。
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="是的。因为哥哥给予了我们机会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 120)']
[cm]
　但是仍有一丝的不安。想把它消除掉的心情与爱情互相重叠，感情无止境的涌出。
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="但是仍有一丝的不安。想把它消"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 121)']
[cm]
　珍视和爱意互相重叠，深爱着尤希到无法自己。
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="珍视和爱意互相重叠，深爱着尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1141.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 122)']
[cm]
「那么，现在开始……」
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="「那么，现在开始……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6195.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 123)']
[cm]
「是」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="「是」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 124)']
[cm]
　手放在入口处，腰猛地一挺。
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="手放在入口处，腰猛地一挺。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj14b.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj14b.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6196.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 125)']
[cm]
「嗯咕……！进，进来了……！」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="「嗯咕……！进，进来了……！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1142.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 126)']
[cm]
「知道我进来了吗？」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="「知道我进来了吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6197.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 127)']
[cm]
「当然……感觉触碰到了……」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="「当然……感觉触碰到了……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1143.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 128)']
[cm]
「那么，我想触碰到最里面」
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="「那么，我想触碰到最里面」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6198.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 129)']
[cm]
「好，好的……嗯咕……嗯咕咕……！」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="「好，好的……嗯咕……嗯咕咕"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 130)']
[cm]
　在她体内不断挤压撕裂的感觉，与上次一样。
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="在她体内不断挤压撕裂的感觉，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 131)']
[cm]
　但不知是不是我的错觉，进入的过程很顺畅。不是上次那种「这已经不行了」的感觉。
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="但不知是不是我的错觉，进入的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 132)']
[cm]
　腰不断向前挺进，蜜穴不断挤压撕开。尤希的表情变得非常苦闷。
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="腰不断向前挺进，蜜穴不断挤压"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6199.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 133)']
[cm]
「嗯咕，咕……！哈，嗯咕……怎、怎么样……？」
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="「嗯咕，咕……！哈，嗯咕……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1144.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 134)']
[cm]
「感觉不错……现在进入了一半」
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="「感觉不错……现在进入了一半"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6200.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 135)']
[cm]
「才一半……？那么还差一点呢……！」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="「才一半……？那么还差一点呢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 136)']
[cm]
　前端已近进入。这回换成我了，想要不顾一切地与尤希紧密结合在一起的心情非常强烈。
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="前端已近进入。这回换成我了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 137)']
[cm]
　尤希也已经做好了接受我进入的状态，狠下心往里推进了。
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="尤希也已经做好了接受我进入的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6201.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 138)']
[cm]
「唔咕……！嗯，库……啊，库……啊，啊，啊……」
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="「唔咕……！嗯，库……啊，库"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6202.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 139)']
[cm]
「啊，啊啊，啊……啊，啊啊……请，请，请进到我里面来……」
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="「啊，啊啊，啊……啊，啊啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6203.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 140)']
[cm]
「啊啊啊……嗯，哈……啊，啊啊……疼……库……嗯唔唔唔唔！」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="「啊啊啊……嗯，哈……啊，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj14c.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj14c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 141)']
[cm]
　伴随着尤希格外痛苦的声音，我的那个全部进入了她的体内。
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="伴随着尤希格外痛苦的声音，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 142)']
[cm]
　吻上了那张快要贴近我的脸。尤希带着痛苦的表情看向这边，看着一脸拼命的我的态度变化。
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="吻上了那张快要贴近我的脸。尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6204.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 143)']
[cm]
「啊……难道……」
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="「啊……难道……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1145.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 144)']
[cm]
「嗯……进到最里面了。和尤希在一起了」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="「嗯……进到最里面了。和尤希"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6205.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 145)']
[cm]
「真的吗……？好开心……」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="「真的吗……？好开心……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 146)']
[cm]
　从我们结合的部位，流出了看上去好像很疼的一抹鲜红。
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="从我们结合的部位，流出了看上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 147)']
[cm]
　即便如此，尤希很高兴自己失去了处子之身。看着她的表情就知道，她在精神上也已经完全接纳了我。
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="即便如此，尤希很高兴自己失去"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1146.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 148)']
[cm]
「我也很高兴能够和尤希合为一体」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="「我也很高兴能够和尤希合为一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 149)']
[cm]
　感觉我们能就这么一直在一起下去。如果说了这样的话，只会对难得的喜悦上泼冷水，所以没有说出口。
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="感觉我们能就这么一直在一起下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1147.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 150)']
[cm]
「感觉疼吗？」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="「感觉疼吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6206.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 151)']
[cm]
「有点。但还是针刺到手指更加疼」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="「有点。但还是针刺到手指更加"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1148.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 152)']
[cm]
「是这样吗？这个疼痛还在不断持续着吗？」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="「是这样吗？这个疼痛还在不断"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6207.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 153)']
[cm]
「是啊，不断的刺痛感……如果这样的话，我认为更要动起来让身体早点习惯」
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="「是啊，不断的刺痛感……如果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1149.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 154)']
[cm]
「如果尤希已经准备好了的话」
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="「如果尤希已经准备好了的话」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 155)']
[cm]
　我按照听来的基本动作，先暂时退出到出口处，之后再一口气插入。
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="我按照听来的基本动作，先暂时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj14d.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj14d.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6208.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 156)']
[cm]
「嗯咕……！」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="「嗯咕……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 157)']
[cm]
　直插到底，猛烈地撞击仍然残留着血液的结合处。虽然尤希发出了悲鸣，但再次重复上一次的动作时，伴随着引发疼痛的因素变得越来越少了。
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="直插到底，猛烈地撞击仍然残留"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6209.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 158)']
[cm]
「嗯，咕……库，哈……嗯，嗯嗯……！」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="「嗯，咕……库，哈……嗯，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6210.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 159)']
[cm]
「啊……库呜，哈，嗯唔……啊，啊啊……啊！」
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="「啊……库呜，哈，嗯唔……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1150.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 160)']
[cm]
「嗯……虽然还有点紧，但渐渐变得可以来回活动了……」
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="「嗯……虽然还有点紧，但渐渐"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6211.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 161)']
[cm]
「好，好的……请，做到最后……嗯！」
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="「好，好的……请，做到最后…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6212.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 162)']
[cm]
「呼，哈……嗯，嗯嗯……嗯嗯嗯嗯……哈，呼哈……」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="「呼，哈……嗯，嗯嗯……嗯嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6213.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 163)']
[cm]
「唔，库……还有点疼，但……但爱，更胜一筹……」
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="「唔，库……还有点疼，但……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 164)']
[cm]
　尤希的手寻求着我。我握住她的手，十指相交。
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="尤希的手寻求着我。我握住她的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 165)']
[cm]
　实际上我想拥抱她。不顾一切地紧贴在一起，吻她，互相确认着我们的爱情。
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="实际上我想拥抱她。不顾一切地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 166)']
[cm]
　但是要改变现在的体位，必然需要现在正在忍受疼痛的尤希的协助……
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="但是要改变现在的体位，必然需"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6214.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 167)']
[cm]
「嗯嗯，哈，嗯……哈啊，嗯库！哈啊，哈……」
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="「嗯嗯，哈，嗯……哈啊，嗯库"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6215.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 168)']
[cm]
「更加……紧密地合为一体……想要身体内也感受到你……嗯库，啊，啊啊」
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="「更加……紧密地合为一体……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6216.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 169)']
[cm]
「好寂寞……嗯！啊啊，哈……喜欢……喜欢你，我爱你……！」
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="「好寂寞……嗯！啊啊，哈……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 170)']
[cm]
　真的是非常积极的爱情呢。
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="真的是非常积极的爱情呢。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1151.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 171)']
[cm]
「尤希……」
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="「尤希……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6217.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 172)']
[cm]
「是……嗯，什，什么事……嗯嗯……！」
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="「是……嗯，什，什么事……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1152.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 173)']
[cm]
「我想抱你」
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="「我想抱你」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6218.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 174)']
[cm]
「诶……以现在这样……？」
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="「诶……以现在这样……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 175)']
[cm]
　肯定的回应，像是在对她积极的爱情撒娇一般。
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="肯定的回应，像是在对她积极的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 176)']
[cm]
　听了这个之后，如果尤希也期望的话……我刚这么一想，她就一边小心翼翼地不让结合处滑出来，一边坐起身。
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="听了这个之后，如果尤希也期望"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6219.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 177)']
[cm]
「如果可以互相触碰到对方……在近处看着对方的话，我也认为这样会比较好」
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="「如果可以互相触碰到对方……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6220.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 178)']
[cm]
「请一直做到最后……不管是以什么体位都没关系……」
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="「请一直做到最后……不管是以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 179)']
[cm]
　撤回互相紧扣的手抱住了她的身体，以尤希坐在膝上的体位由下而上开始做起活塞运动。
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="撤回互相紧扣的手抱住了她的身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj15a.png"], "render" => true]], [%["fade" => "rule:1000:wipe_08:$00"]])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj15a.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6221.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 180)']
[cm]
「哈啊……！哈，啊……嗯……啊啊……」
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="「哈啊……！哈，啊……嗯……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 181)']
[cm]
　有点不方便做动作，但没有比尤希的脸近在咫尺更幸福的事了。
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="有点不方便做动作，但没有比尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1153.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 182)']
[cm]
「已经不疼了吗？」
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="「已经不疼了吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6222.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 183)']
[cm]
「是，是啊，疼痛……消退的差不多了……哈，啊啊……」
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="「是，是啊，疼痛……消退的差"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6223.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 184)']
[cm]
「所以请更加按你喜欢的去动就行了……如果我的身体能让你满足的话……嗯！」
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="「所以请更加按你喜欢的去动就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1154.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 185)']
[cm]
「与其说满足……我已经充分感受到你的爱……」
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="「与其说满足……我已经充分感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6224.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 186)']
[cm]
「不可以……已，已经……嗯！爱到不想分开……如若不能任何时候都爱着我……嗯嗯！」
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="「不可以……已，已经……嗯！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1155.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 187)']
[cm]
「都说不会离开你的」
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="「都说不会离开你的」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6225.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 188)']
[cm]
「不管是爱情还是肉体，两方面都俘获你的话……嗯，更加保险吧……？」
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="「不管是爱情还是肉体，两方面"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 189)']
[cm]
　肉欲……虽然我认为自己对性欲与周围的人相比一点都不弱……。
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="肉欲……虽然我认为自己对性欲"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 190)']
[cm]
　现在很舒服……与其这么说，倒不如是完全不想停下来，不想在这结束。
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="现在很舒服……与其这么说，倒"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1156.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 191)']
[cm]
「尤希……」
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="「尤希……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 192)']
[cm]
　接吻，如同发誓自己就是你的东西一般。
*__tsuki_read_192
[eval exp="global.QReader.arm()"]
[p page="接吻，如同发誓自己就是你的东"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6226.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 193)']
[cm]
「嗯，嗯姆……嗯！嗯姆，嗯，哈……嗯姆，啾」
*__tsuki_read_193
[eval exp="global.QReader.arm()"]
[p page="「嗯，嗯姆……嗯！嗯姆，嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6227.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 194)']
[cm]
「哈，哈啊，啾，嗯！嗯姆……啾，哈……」
*__tsuki_read_194
[eval exp="global.QReader.arm()"]
[p page="「哈，哈啊，啾，嗯！嗯姆……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6228.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 195)']
[cm]
「哈啊，哈……接吻，喜欢……啊啊，更多……给我更多……！」
*__tsuki_read_195
[eval exp="global.QReader.arm()"]
[p page="「哈啊，哈……接吻，喜欢……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 196)']
[cm]
　听着尤希的声音更加高亢了，这……难道是……
*__tsuki_read_196
[eval exp="global.QReader.arm()"]
[p page="听着尤希的声音更加高亢了，这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj15b.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj15b.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6229.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 197)']
[cm]
「嗯！唔唔，啊，啊啊啊！呀，啊嗯……啊，呼啊，哈！」
*__tsuki_read_197
[eval exp="global.QReader.arm()"]
[p page="「嗯！唔唔，啊，啊啊啊！呀，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6230.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 198)']
[cm]
「唔啊，啊，唔唔……嗯！啊呼……啊，啊啊啊！啊嗯！呀，啊啊，呀！」
*__tsuki_read_198
[eval exp="global.QReader.arm()"]
[p page="「唔啊，啊，唔唔……嗯！啊呼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 199)']
[cm]
　感觉身体内有什么东西要射出到尤希的体内。
*__tsuki_read_199
[eval exp="global.QReader.arm()"]
[p page="感觉身体内有什么东西要射出到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 200)']
[cm]
　这是什么，稍稍有点害怕。知道了这个感觉之后内心也不想停下来，对方如果是尤希的话那就无所谓了。
*__tsuki_read_200
[eval exp="global.QReader.arm()"]
[p page="这是什么，稍稍有点害怕。知道"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6231.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 201)']
[cm]
「哈，啊啊啊啊……啊！呀，更加激烈了……嗯！？啊，啊啊」
*__tsuki_read_201
[eval exp="global.QReader.arm()"]
[p page="「哈，啊啊啊啊……啊！呀，更"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1157.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 202)']
[cm]
「对，对不起……有什么东西……好像要出来了……！」
*__tsuki_read_202
[eval exp="global.QReader.arm()"]
[p page="「对，对不起……有什么东西…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6232.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 203)']
[cm]
「可，可以的……请继续……请不要在半路停下来……！」
*__tsuki_read_203
[eval exp="global.QReader.arm()"]
[p page="「可，可以的……请继续……请"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1158.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 204)']
[cm]
「我也是这么想的……想就这样，做到最后……尤希……！」
*__tsuki_read_204
[eval exp="global.QReader.arm()"]
[p page="「我也是这么想的……想就这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 205)']
[cm]
　互相用力地抱住对方，向着最后的瞬间全力抽动腰部。
*__tsuki_read_205
[eval exp="global.QReader.arm()"]
[p page="互相用力地抱住对方，向着最后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6233.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 206)']
[cm]
「啊啊，啊，啊啊啊……啊嗯！呀，哈，啊啊啊啊，啊……啊！」
*__tsuki_read_206
[eval exp="global.QReader.arm()"]
[p page="「啊啊，啊，啊啊啊……啊嗯！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6234.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 207)']
[cm]
「哈啊啊……就，就是这个……就是想要，这种热烈……想要火热的……！」
*__tsuki_read_207
[eval exp="global.QReader.arm()"]
[p page="「哈啊啊……就，就是这个……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6235.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 208)']
[cm]
「啊啊，啊！呀……啊啊，哈……嗯！啊嗯！啊，啊啊啊啊！啊嗯！」
*__tsuki_read_208
[eval exp="global.QReader.arm()"]
[p page="「啊啊，啊！呀……啊啊，哈…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 209)']
[cm]
　已经无法抑制了，肯定就会这么出来吧。虽然知道那是什么，但不知道原来是这么不听理性的东西。
*__tsuki_read_209
[eval exp="global.QReader.arm()"]
[p page="已经无法抑制了，肯定就会这么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1159.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 210)']
[cm]
「哈……要射了……！」
*__tsuki_read_210
[eval exp="global.QReader.arm()"]
[p page="「哈……要射了……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6236.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 211)']
[cm]
「啊，啊啊，啊，请，射进来……我听说就是要这样的……！」
*__tsuki_read_211
[eval exp="global.QReader.arm()"]
[p page="「啊，啊啊，啊，请，射进来…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6237.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 212)']
[cm]
「啊啊啊，啊！啊！呀，哈，嗯库，哈啊啊……呀，啊，啊啊啊，啊啊！」
*__tsuki_read_212
[eval exp="global.QReader.arm()"]
[p page="「啊啊啊，啊！啊！呀，哈，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6238.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 213)']
[cm]
「呀啊！呀，啊啊！啊，啊，呼啊，啊！啊啊，呀！呀啊啊啊！」
*__tsuki_read_213
[eval exp="global.QReader.arm()"]
[p page="「呀啊！呀，啊啊！啊，啊，呼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1160.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 214)']
[cm]
「啊，啊啊，啊啊啊啊……！」
*__tsuki_read_214
[eval exp="global.QReader.arm()"]
[p page="「啊，啊啊，啊啊啊啊……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 215)']
[cm]
　无法停止的感觉让我的精神集中到了那个地方上去，要把体内那憋着的什么东西迸发出来。
*__tsuki_read_215
[eval exp="global.QReader.arm()"]
[p page="无法停止的感觉让我的精神集中"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFx.effectUpdate(%["motion" => "フラッシュ点滅2"],"effect")']
[eval exp='global.QFx.deferEffect(%["motion" => "フラッシュ点滅2"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1161.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 216)']
[cm]
「啊，啊……对不起，要射出来了……！」
*__tsuki_read_216
[eval exp="global.QReader.arm()"]
[p page="「啊，啊……对不起，要射出来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6239.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 217)']
[cm]
「啊啊，啊，啊啊啊啊，哈，呼啊啊啊啊……！」
*__tsuki_read_217
[eval exp="global.QReader.arm()"]
[p page="「啊啊，啊，啊啊啊啊，哈，呼"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj15c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj15c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6240.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 218)']
[cm]
「啊啊啊啊啊，啊，啊啊啊啊啊——！啊啊，啊啊啊啊啊……！」
*__tsuki_read_218
[eval exp="global.QReader.arm()"]
[p page="「啊啊啊啊啊，啊，啊啊啊啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 219)']
[cm]
　尤希到了最后依然很大胆，一边好似要把自己的身体硬塞入我的体内一般一坐到底，一边发出了高亢的声音。
*__tsuki_read_219
[eval exp="global.QReader.arm()"]
[p page="尤希到了最后依然很大胆，一边"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 220)']
[cm]
　全部射在了尤希的体内，还插在她体内的我的一部分仍不断地喷发着。
*__tsuki_read_220
[eval exp="global.QReader.arm()"]
[p page="全部射在了尤希的体内，还插在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6241.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 221)']
[cm]
「哈啊，啊，好厉害……啊啊，好，好激烈……」
*__tsuki_read_221
[eval exp="global.QReader.arm()"]
[p page="「哈啊，啊，好厉害……啊啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1162.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 222)']
[cm]
「啊啊，啊……哈……啊啊，这个……哈，太舒服了……」
*__tsuki_read_222
[eval exp="global.QReader.arm()"]
[p page="「啊啊，啊……哈……啊啊，这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 223)']
[cm]
　好可怕。
*__tsuki_read_223
[eval exp="global.QReader.arm()"]
[p page="好可怕。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 224)']
[cm]
　这种感觉一旦品尝过一次的话，貌似就会不断的想去索求，所以有点可怕。我被尤希牢牢地抓住了。
*__tsuki_read_224
[eval exp="global.QReader.arm()"]
[p page="这种感觉一旦品尝过一次的话，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj15d.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj15d.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6242.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 225)']
[cm]
「啊啊，好开心……！第一次看到，游星如此这般激烈地沉溺在其中的表情……！」
*__tsuki_read_225
[eval exp="global.QReader.arm()"]
[p page="「啊啊，好开心……！第一次看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 226)']
[cm]
　但是如同无视了我的可怕之处一般，尤希发出欢快的声音，表明她很高兴。
*__tsuki_read_226
[eval exp="global.QReader.arm()"]
[p page="但是如同无视了我的可怕之处一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1163.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 227)']
[cm]
「诶？诶，那个……」
*__tsuki_read_227
[eval exp="global.QReader.arm()"]
[p page="「诶？诶，那个……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6243.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 228)']
[cm]
「至今为止一直保持着冷静，又很温柔……就算说着非常热血的话语，仍不忘保持绅士风度的游星……」
*__tsuki_read_228
[eval exp="global.QReader.arm()"]
[p page="「至今为止一直保持着冷静，又"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6244.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 229)']
[cm]
「完全，沉溺在其中……不顾一切地需求着我……好开心……」
*__tsuki_read_229
[eval exp="global.QReader.arm()"]
[p page="「完全，沉溺在其中……不顾一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1164.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 230)']
[cm]
「…………」
*__tsuki_read_230
[eval exp="global.QReader.arm()"]
[p page="「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 231)']
[cm]
　是啊……虽然尤希所说的正是我害怕的，但她能够高兴的话，说不定这也是被允许的吧。
*__tsuki_read_231
[eval exp="global.QReader.arm()"]
[p page="是啊……虽然尤希所说的正是我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 232)']
[cm]
　没关系，只要和尤希在一起我就不会变，就算变也不会向坏的方向改变。
*__tsuki_read_232
[eval exp="global.QReader.arm()"]
[p page="没关系，只要和尤希在一起我就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 233)']
[cm]
　被她拥抱着，打消了我内心诸多的不安。
*__tsuki_read_233
[eval exp="global.QReader.arm()"]
[p page="被她拥抱着，打消了我内心诸多"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1165.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 234)']
[cm]
「啊……话说回来有一件事……有点担心……」
*__tsuki_read_234
[eval exp="global.QReader.arm()"]
[p page="「啊……话说回来有一件事……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6245.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 235)']
[cm]
「诶？什么事……？」
*__tsuki_read_235
[eval exp="global.QReader.arm()"]
[p page="「诶？什么事……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1166.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 236)']
[cm]
「那个，说是沉溺其中呢，还是过于顺势……保持着与尤希相交的姿势，我就……」
*__tsuki_read_236
[eval exp="global.QReader.arm()"]
[p page="「那个，说是沉溺其中呢，还是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 237)']
[cm]
　射了出来。
*__tsuki_read_237
[eval exp="global.QReader.arm()"]
[p page="射了出来。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 238)']
[cm]
　这意味着什么，就连我这个多么不在乎性行为的人也知道这代表了什么。
*__tsuki_read_238
[eval exp="global.QReader.arm()"]
[p page="这意味着什么，就连我这个多么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1167.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 239)']
[cm]
「不管之后发生了什么，我都会负起责任的」
*__tsuki_read_239
[eval exp="global.QReader.arm()"]
[p page="「不管之后发生了什么，我都会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6246.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 240)']
[cm]
「是、是啊，我也觉得有点过于着急了……但是，如果真的有了，到那个时候……」
*__tsuki_read_240
[eval exp="global.QReader.arm()"]
[p page="「是、是啊，我也觉得有点过于"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6247.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 241)']
[cm]
「先不管有没有，如果能用这个说服家里人的话，我想这样做也不坏」
*__tsuki_read_241
[eval exp="global.QReader.arm()"]
[p page="「先不管有没有，如果能用这个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1168.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 242)']
[cm]
「嗯……」
*__tsuki_read_242
[eval exp="global.QReader.arm()"]
[p page="「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 243)']
[cm]
　这样不太好……吧。对于自己所做的事，不能露出不安的表情，所以我用开朗的笑容点头应和。
*__tsuki_read_243
[eval exp="global.QReader.arm()"]
[p page="这样不太好……吧。对于自己所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 244)']
[cm]
　到了那个时候，就必须搬出樱公馆去找份工作做。嗯，向着光明的未来努力吧。
*__tsuki_read_244
[eval exp="global.QReader.arm()"]
[p page="到了那个时候，就必须搬出樱公"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6248.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 245)']
[cm]
「啊啊，今天是个非常棒的日子……我喜欢你……喜欢你，再也不想和你分开」
*__tsuki_read_245
[eval exp="global.QReader.arm()"]
[p page="「啊啊，今天是个非常棒的日子"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1169.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 246)']
[cm]
「嗯，缔结了如此之深的关系，想要分开也做不到了呢」
*__tsuki_read_246
[eval exp="global.QReader.arm()"]
[p page="「嗯，缔结了如此之深的关系，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6249.ogg")']
[eval exp='global.QReader.unit("本編/u11_03d", 247)']
[cm]
「是」
*__tsuki_read_247
[eval exp="global.QReader.arm()"]
[p page="「是」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u11_03d", 248)']
[cm]
　这份温暖将化作武器。看着眼前爱人的脸庞，我如此想到。
*__tsuki_read_248
[eval exp="global.QReader.arm()"]
[p page="这份温暖将化作武器。看着眼前"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "false", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "@abmp:1be2e8efa5133184d067155f", "pri" => "900", "rep0" => "dpng_fixed/data2/画像/bg/ec01.png"], "render" => true]], [%["fade" => "cut"]])']
[eval exp='global.QImages.update(4, %["show" => "false", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "@abmp:1be2e8efa5133184d067155f", "pri" => "900", "rep0" => "dpng_fixed/data2/画像/bg/ec01.png"])']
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
[eval exp='global.QRoutes.advance("本編/u11_03d")']
[s]
