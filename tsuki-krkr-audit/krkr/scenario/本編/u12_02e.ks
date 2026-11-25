
*MAIN
[eval exp='global.QChapter.enter("avg")']
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/u12_02e", 0, 0)']
[scenetitle arg="\"撒娇公主（PS2游戏《暴走公主》）\"|\"12月下旬\""]
[eval exp='global.SceneName = "撒娇公主（PS2游戏《暴走公主》）"']
[eval exp='global.QSystem.sceneCheckpoint("本編/u12_02e")']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/u12_02e")']
[if exp='Q.ResultInt==1']
[qscene file="本編/u12_02e"]
[if exp='Q.ResultBtnInt[0]==1']
[eval exp='global.QRoutes.advance("本編/u12_02e")']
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj16a.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj16a.png"])']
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
[eval exp='global.QReader.unit("本編/u12_02e", 0)']
[cm]
　明明知道不要显眼会比较好，为什么还让我把制服脱了放在桌子上。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="明明知道不要显眼会比较好，为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 1)']
[cm]
　话虽这么说，在床上和尤希睡也还是有点犹豫。衬衫又白，而且我们还穿着鞋子。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="话虽这么说，在床上和尤希睡也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 2)']
[cm]
　和她睡的话又会弄脏……这么想着让她坐在了桌子上……
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="和她睡的话又会弄脏……这么想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1237.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 3)']
[cm]
「桌子上的话很难保持平衡？没关系吗？」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="「桌子上的话很难保持平衡？没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6250.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 4)']
[cm]
「嗯，没关系。腰部下面多少有点害怕，希望你能好好支撑我」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="「嗯，没关系。腰部下面多少有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6251.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 5)']
[cm]
「那么，你能为我做点什么呢？能吻我吻个够吗？」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="「那么，你能为我做点什么呢？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 6)']
[cm]
　尤希非常积极……总之因为被催促快点快点，我吻了她的唇。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="尤希非常积极……总之因为被催"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1238.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 7)']
[cm]
「虽然门已经锁上了……没有人来就好了呢」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="「虽然门已经锁上了……没有人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6252.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 8)']
[cm]
「这种时候能锁上的门真是太好了呢」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="「这种时候能锁上的门真是太好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1239.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 9)']
[cm]
「嗯，这种情况可不多见哦。今天可是非常难得的紧急情况哦」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="「嗯，这种情况可不多见哦。今"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6253.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 10)']
[cm]
「哈啊……在平时生活的地方进行，心情比平时更加激动」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="「哈啊……在平时生活的地方进"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6254.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 11)']
[cm]
「明天开始……啊，已经是寒假了呢，明年，每次看到这个桌子好像都会想起今天的事，稍稍有点害怕。如果想接吻了怎么办？」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="「明天开始……啊，已经是寒假"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1240.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 12)']
[cm]
「能怎么办，在别人面前可是不能接吻的哦？」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="「能怎么办，在别人面前可是不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6255.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 13)']
[cm]
「我倒是觉得无所谓啊」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="「我倒是觉得无所谓啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 14)']
[cm]
　嗯哼，尤希一脸得意。今天的尤希比平日更自信更爱撒娇，简直就是无敌模式。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="嗯哼，尤希一脸得意。今天的尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 15)']
[cm]
　顺便一提，桌子用的是尤希的。别人的桌子肯定不敢用啊。
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="顺便一提，桌子用的是尤希的。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6256.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 16)']
[cm]
「哈！对了，这么难得就把露娜的桌子当成床，就在这里报了过去的旧恨吧……！」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="「哈！对了，这么难得就把露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1241.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 17)']
[cm]
「这可不行哦」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="「这可不行哦」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 18)']
[cm]
　为了让她不再做出奇怪的发言，我吻了上去。刚这么做，脑后就被双手缠绕了上来，有一段时间无法分离了。
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="为了让她不再做出奇怪的发言，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1242.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 19)']
[cm]
「噗哈……抱、抱得这么紧的话就不好接吻了哦」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="「噗哈……抱、抱得这么紧的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6257.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 20)']
[cm]
「那就赶快来爱我。身体中翻滚的心意已经无法抑制，好像现在就要爆发出来一般」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="「那就赶快来爱我。身体中翻滚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 21)']
[cm]
　不知是不是拽出了她获奖时的兴奋，尤希的脸一片火热。如果慢慢进行的话，这边说不定会被反推。
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="不知是不是拽出了她获奖时的兴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj16b.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj16b.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6258.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 22)']
[cm]
「呼呼，好害羞。但现在这种高昂的情绪也令人非常舒畅」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="「呼呼，好害羞。但现在这种高"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 23)']
[cm]
　尤希真的是状态非常好，内裤几乎都被看光了也一点都不在意。
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="尤希真的是状态非常好，内裤几"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6259.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 24)']
[cm]
「希望你快点来爱我。来爱我」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="「希望你快点来爱我。来爱我」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1243.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 25)']
[cm]
「当然是打算从现在开始好好疼爱你哦」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="「当然是打算从现在开始好好疼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6260.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 26)']
[cm]
「呀」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="「呀」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 27)']
[cm]
　刚一吻脖子，尤希就发出了非常甜美的声音。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="刚一吻脖子，尤希就发出了非常"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 28)']
[cm]
　而且如果把脸凑近头部的话，尤希就使劲把胸部压了过来。像是要把这巨大之物嵌入我的体内一般。
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="而且如果把脸凑近头部的话，尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 29)']
[cm]
　是想让我做的事吗……因为还不习惯，如果尤希寻求的话，我也就能松口气了。
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="是想让我做的事吗……因为还不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 30)']
[cm]
　我试着用力揉了揉。
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="我试着用力揉了揉。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6261.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 31)']
[cm]
「嗯……呼……」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="「嗯……呼……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 32)']
[cm]
　好软。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="好软。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 33)']
[cm]
　虽然知道，但真的好柔软。不管是从内衣的上面，还是向左向右都能自由地变形。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="虽然知道，但真的好柔软。不管"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6262.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 34)']
[cm]
「嗯，呼……哈……哈啊……」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="「嗯，呼……哈……哈啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6263.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 35)']
[cm]
「嗯……嗯，哈……嗯，嗯嗯……」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="「嗯……嗯，哈……嗯，嗯嗯…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6264.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 36)']
[cm]
「嗯……总觉得今天比上次更……」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="「嗯……总觉得今天比上次更…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1244.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 37)']
[cm]
「嗯？」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="「嗯？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6265.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 38)']
[cm]
「不……没什么……」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="「不……没什么……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 39)']
[cm]
　尤希一边小声嘀咕一边移开了眼睛，一脸绯红。
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="尤希一边小声嘀咕一边移开了眼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 40)']
[cm]
　比上一次反应更好吗……？
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="比上一次反应更好吗……？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6266.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 41)']
[cm]
「胸……很大吧……」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="「胸……很大吧……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 42)']
[cm]
　像是要把话题糊弄过去似的，尤希把话题扯开了。
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="像是要把话题糊弄过去似的，尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6267.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 43)']
[cm]
「现在说有点那啥……虽然自己也没有办法，但我还是觉得没有胸部更好……」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="「现在说有点那啥……虽然自己"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1245.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 44)']
[cm]
「因为制作服装时够呛？」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="「因为制作服装时够呛？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6268.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 45)']
[cm]
「是的……没有比这一个月来更恨自己的体型了……」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="「是的……没有比这一个月来更"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 46)']
[cm]
　胸部大也不好受呢。如果想要看起来好点，那么在画纸样的时候就会要画上多余的线条，如果线条需要画得比较微妙，改起来也很麻烦。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="胸部大也不好受呢。如果想要看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1246.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 47)']
[cm]
「是啊，像露娜那种大小就好了吧」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="「是啊，像露娜那种大小就好了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6269.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 48)']
[cm]
「真的是对女性的身体没有性趣啊。普通男性都好像喜欢大的哦？我的这个大小可是你的东西哦？」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="「真的是对女性的身体没有性趣"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1247.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 49)']
[cm]
「但是制作衬衫时就很麻烦了」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="「但是制作衬衫时就很麻烦了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6270.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 50)']
[cm]
「比起我胸部的魅力更向往服饰……有点屈辱。明明希望你能疼爱我」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="「比起我胸部的魅力更向往服饰"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1248.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 51)']
[cm]
「啊，对不起。我没有恶意」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="「啊，对不起。我没有恶意」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6271.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 52)']
[cm]
「那么这样如何」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="「那么这样如何」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj16c.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj16c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 53)']
[cm]
　尤希自己解开衬衫的扣子，拉起内衣，啪地露出了整个乳房。压迫力迎面而来。
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="尤希自己解开衬衫的扣子，拉起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6272.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 54)']
[cm]
「顺便一说，我希望你明白这是件多么奢侈的事」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="「顺便一说，我希望你明白这是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1249.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 55)']
[cm]
「嗯。我很明白，因为尤希的脸一片通红」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="「嗯。我很明白，因为尤希的脸"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 56)']
[cm]
　我很清楚，尤希努力地想让我对她的身体产生兴趣。
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="我很清楚，尤希努力地想让我对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 57)']
[cm]
　突然吻了起来，然后唇齿不断纠缠。
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="突然吻了起来，然后唇齿不断纠"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6273.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 58)']
[cm]
「嗯，呼……哈啊……嗯！嗯，咕……」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="「嗯，呼……哈啊……嗯！嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6274.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 59)']
[cm]
「哈啊，呀……呼，哈……嗯！嗯，嗯嗯……！」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="「哈啊，呀……呼，哈……嗯！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6275.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 60)']
[cm]
「呼啊……胸，胸部会这么……敏感什么的，真是没想到……嗯！」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="「呼啊……胸，胸部会这么……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1250.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 61)']
[cm]
「舒服吗？如果尤希希望的话，不管做什么都可以」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="「舒服吗？如果尤希希望的话，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6276.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 62)']
[cm]
「哈啊，说得……让人，这么开心……爱我……更加……爱我……」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="「哈啊，说得……让人，这么开"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6277.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 63)']
[cm]
「唔唔，已经……胸部，不够了……还有，另一个地方也……嗯！」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="「唔唔，已经……胸部，不够了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 64)']
[cm]
　亲吻已经脱光的大腿根部，继续保持这样，在大腿内侧用舌头描绘了起来。
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="亲吻已经脱光的大腿根部，继续"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6278.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 65)']
[cm]
「哈……！呀，唔唔……好痒……！」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="「哈……！呀，唔唔……好痒…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 66)']
[cm]
　手指一边描绘，舌头小心仔细地舔着。唾液的痕迹非常下流。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="手指一边描绘，舌头小心仔细地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6279.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 67)']
[cm]
「哈，呼……哈，嗯……呼呼，好像就是在侍奉一样……」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="「哈，呼……哈，嗯……呼呼，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1251.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 68)']
[cm]
「没准就是这样，今天我想满足尤希想做的所有事」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="「没准就是这样，今天我想满足"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1252.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 69)']
[cm]
「因为获得了第一名，所以我想应该给予这种程度的奖励」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="「因为获得了第一名，所以我想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6280.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 70)']
[cm]
「那么现在做的事……后续的……请继续下去」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="「那么现在做的事……后续的…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1253.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 71)']
[cm]
「嗯」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="「嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 72)']
[cm]
　一上来就想要直捣黄龙，而内裤则像是产生了阴影一般湿了一片。
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="一上来就想要直捣黄龙，而内裤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 73)']
[cm]
　用嘴印在内裤的上方，试着活动舌头刺激一下。当然嘴里都是布的味道。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="用嘴印在内裤的上方，试着活动"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6281.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 74)']
[cm]
「呀……！呀，啊……比刚才，更有感觉……」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="「呀……！呀，啊……比刚才，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6282.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 75)']
[cm]
「哈，哈啊……嗯，哈，嗯嗯……呀，更加……哈啊，嗯，哈呜……」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="「哈，哈啊……嗯，哈，嗯嗯…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6283.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 76)']
[cm]
「哈啊，嗯！呀……嗯，呼……嗯呼，哈……啊，呀……嗯嗯嗯……嗯呜！」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="「哈啊，嗯！呀……嗯，呼……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6284.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 77)']
[cm]
「那，么……玩弄身体的核心的话，这样马上……哈啊，哈……」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="「那，么……玩弄身体的核心的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 78)']
[cm]
　桌子上的尤希混乱了。紧紧地抱住她的腰，舌头的爱抚逐渐接近她敏感的地方。
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="桌子上的尤希混乱了。紧紧地抱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6285.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 79)']
[cm]
「嗯！嗯嗯……哈，那里，再继续下去的话……哈啊，哈……嗯嗯嗯！」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="「嗯！嗯嗯……哈，那里，再继"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6286.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 80)']
[cm]
「哈……啊，呼啊……嗯！嗯，呼……哈啊！啊，哈……嗯，嗯嗯！」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="「哈……啊，呼啊……嗯！嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6287.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 81)']
[cm]
「哈啊……喜欢……喜欢……疼爱……和喜欢的人……哈，嗯嗯！哈，呀，哈啊嗯！」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="「哈啊……喜欢……喜欢……疼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6288.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 82)']
[cm]
「更加……嗯！请更加激烈点……哈啊！啊，呼啊！呀，呀啊……呀嗯！」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="「更加……嗯！请更加激烈点…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 83)']
[cm]
　好敏感……直接舔会比较喜欢吗？
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="好敏感……直接舔会比较喜欢吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 84)']
[cm]
　错开内裤探入舌头。在直接接触到的时候，尤希的屁股猛地摇晃了起来。
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="错开内裤探入舌头。在直接接触"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6289.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 85)']
[cm]
「啊，呀……！怎，怎么这样……呀！哈啊，啊，啊啊！哈嗯！哈嗯！」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="「啊，呀……！怎，怎么这样…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6290.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 86)']
[cm]
「啊，啊啊，怎，怎么这样，哈呀！呀，唔唔，嗯咕，哈！呀！」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="「啊，啊啊，怎，怎么这样，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6291.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 87)']
[cm]
「已经，又要……还没，怎么做就……哈，唔唔，呀……哈嗯！」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="「已经，又要……还没，怎么做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 88)']
[cm]
　好，好厉害……就好像要滴落下来一般落了下来，明明只是用舌头接触而已。
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="好，好厉害……就好像要滴落下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 89)']
[cm]
　果然，貌似是引发出了今天兴奋的感觉。不然不会这样……到现在为止……还是说迄今为止一直在抑制着自己，现在这样才是正常情况？
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="果然，貌似是引发出了今天兴奋"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6292.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 90)']
[cm]
「哈！呀！已、已经！仅仅这样……呀！哈！已经，啊啊！」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="「哈！呀！已、已经！仅仅这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6293.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 91)']
[cm]
「哈啊，好难受……啊，啊啊啊啊！呀，身体，好奇怪……呀，呼啊！啊，啊啊，不够……啊啊！」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="「哈啊，好难受……啊，啊啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 92)']
[cm]
　用舌尖不断进攻尤希的敏感部分。
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="用舌尖不断进攻尤希的敏感部分"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6294.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 93)']
[cm]
「啊啊，啊！哈！嗯嗯，啊……啊啊！再，来……啊啊！」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="「啊啊，啊！哈！嗯嗯，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 94)']
[cm]
　哇啊啊。桌子上慢慢形成了一个水洼。而尤希的姿势，在我看来也变得越来越下流。
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="哇啊啊。桌子上慢慢形成了一个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 95)']
[cm]
　尤希开始把脚张大到连这边看来都觉得害羞的地步。当然想必不是自己的意愿吧，偶尔会像是注意到一般慌慌张张把腿合上。
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="尤希开始把脚张大到连这边看来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 96)']
[cm]
　但是在舌尖碰到尤希阴核的瞬间，又马上变成不像样的双腿敞开的状态。
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="但是在舌尖碰到尤希阴核的瞬间"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6295.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 97)']
[cm]
「呀啊，我，我……居然会……这么丢人……呀……！贵族的，女儿……这么……」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="「呀啊，我，我……居然会……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6296.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 98)']
[cm]
「哈啊，啊，呀……啊啊！嗯，哈啊，啊，嗯嗯！呼啊，哈，嗯，咕……！」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="「哈啊，啊，呀……啊啊！嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6297.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 99)']
[cm]
「呀……里，里面……也，也要……啊，哈啊！」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="「呀……里，里面……也，也要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 100)']
[cm]
　虽然被要求了，就这么把手指插进去的话，我很清楚会变成不得了的事。
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="虽然被要求了，就这么把手指插"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 101)']
[cm]
　但尤希高兴的话……带着这种心态插入了手指。
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="但尤希高兴的话……带着这种心"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6298.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 102)']
[cm]
「啊……啊啊，啊……啊啊……！」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="「啊……啊啊，啊……啊啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 103)']
[cm]
　仍保持着舌头的动作，一边不停地刺激阴核，一边把插入的手指转了一圈。
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="仍保持着舌头的动作，一边不停"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6299.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 104)']
[cm]
「已经……！啊，啊啊，哈……！啊啊，啊，啊啊……！」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="「已经……！啊，啊啊，哈……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 105)']
[cm]
　尤希突然开始大幅度地颤抖，我配合着用手指捏住了尤希的那里。
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="尤希突然开始大幅度地颤抖，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj16d.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj16d.png"])']
[eval exp='global.QFx.effectUpdate(%["motion" => "フラッシュ"],"effect")']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [], [%["fade" => "cut"]])']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6300.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u12_02e", 106)']
[cm]
「啊啊啊啊啊啊啊啊——！」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="「啊啊啊啊啊啊啊啊——！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6301.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 107)']
[cm]
「呼啊，啊，啊啊啊啊啊……！哈啊啊啊！」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="「呼啊，啊，啊啊啊啊啊……！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 108)']
[cm]
　不断颤抖的尤希发出了一声格外响亮的娇喘。她的脚像是僵直了一般，用力绷直了脚尖。
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="不断颤抖的尤希发出了一声格外"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6302.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 109)']
[cm]
「啊，啊啊，啊……哈啊……」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="「啊，啊啊，啊……哈啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6303.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 110)']
[cm]
「哈啊……啊……呼啊……啊，啊……我……」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="「哈啊……啊……呼啊……啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 111)']
[cm]
　没、没事吧，声音传到外面……稍微有点担心。
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="没、没事吧，声音传到外面……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1254.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 112)']
[cm]
「好厉害啊……尤希，没事吧？」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="「好厉害啊……尤希，没事吧？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj16c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj16c.png"])']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6304.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u12_02e", 113)']
[cm]
「唔……唔唔，哈，不要问我这么害羞的问题……我……居然会变成这样……」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="「唔……唔唔，哈，不要问我这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6305.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 114)']
[cm]
「但是这也是……因为我喜欢你的原因……真的……喜欢……好喜欢……」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="「但是这也是……因为我喜欢你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1255.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 115)']
[cm]
「我知道。我也喜欢尤希」
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="「我知道。我也喜欢尤希」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6306.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 116)']
[cm]
「吻我……」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="「吻我……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1256.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 117)']
[cm]
「嗯」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="「嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 118)']
[cm]
　接吻了之后，尤希稍稍冷静了一点，好像非常羞于自己的痴态。
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="接吻了之后，尤希稍稍冷静了一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6307.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 119)']
[cm]
「仅仅只是嘴和手指就这么……明明……更想用肌肤去感觉……」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="「仅仅只是嘴和手指就这么……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1257.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 120)']
[cm]
「抱歉，做过头了吗？」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="「抱歉，做过头了吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6308.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 121)']
[cm]
「不，不是，我是在说我好害羞……我……」
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="「不，不是，我是在说我好害羞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6309.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 122)']
[cm]
「我，也想为你做……还是说，想更进一步……」
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="「我，也想为你做……还是说，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1258.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 123)']
[cm]
「嗯……我没关系，尤希可以吗？」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="「嗯……我没关系，尤希可以吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6310.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 124)']
[cm]
「可以，我想更深入的……到最后都紧紧连在一起……」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="「可以，我想更深入的……到最"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6311.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 125)']
[cm]
「为我做了这么多……我也想为你做更多……想到什么都不想去考虑的地步……」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="「为我做了这么多……我也想为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1259.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 126)']
[cm]
「嗯，嗯——？」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="「嗯，嗯——？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 127)']
[cm]
　有点难的要求呢。在做到最后一步前，尤希好像想要为我做我刚给她做的事。
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="有点难的要求呢。在做到最后一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$00"]])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj17a.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj17a.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 128)']
[cm]
　由此自然而然地形成了现在这种体位。
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="由此自然而然地形成了现在这种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 129)']
[cm]
　两人互相舔舐，不知不觉姿势就崩溃了，目标对方的秘密之地，不久之后躺倒的我们开始互相寻求起对方。姑且算是在床上，至少也先把制服脱了。
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="两人互相舔舐，不知不觉姿势就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 130)']
[cm]
　真的，刚停下不久，直到尤希自然而然地亲吻上那个的时候我吃了一惊……我吃惊于她什么都没说就含住了那个。
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="真的，刚停下不久，直到尤希自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 131)']
[cm]
　没关系吗……虽然尤希凭借气势这么做了，我反而感到害羞了吧……？
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="没关系吗……虽然尤希凭借气势"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6312.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 132)']
[cm]
「姆，哈，啾啪，嗯……嗯姆，嗯，啾……嗯姆，哈，哈啊，嗯姆……」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="「姆，哈，啾啪，嗯……嗯姆，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6313.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 133)']
[cm]
「哈，啾啪，啾迫……啾碰，啾露……啾迫，啾迫……！嗯，哈啊……」
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="「哈，啾啪，啾迫……啾碰，啾"]
[eval exp="global.QReader.after()"]
[font size="29"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE127", "storage" => "data5/効果音/se127.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "29:29"]], true)']
[eval exp='global.QFx.effectUpdate(%["motion" => "フラッシュ点滅2"],"effect")']
[eval exp='global.QFx.deferEffect(%["motion" => "フラッシュ点滅2"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u12_02e", 134)']
[cm]
　我无法回应！
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="我无法回应！"]
[eval exp="global.QReader.after()"]
[font size="24"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "24:24"]], true)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u12_02e", 135)']
[cm]
　唔唔唔～尤希现在很热衷所以无所谓……干脆什么都不要想就好了。
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="唔唔唔～尤希现在很热衷所以无"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 136)']
[cm]
　我一旦认识到羞耻，稍微有些动摇。虽然继续用舌头插入着，但自己也被这么做着，反而无法集中精神。
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="我一旦认识到羞耻，稍微有些动"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6314.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 137)']
[cm]
「嗯姆，哈，啾啪……啾迫，啾迫！嗯姆，啾，嗯啾露，露露……」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="「嗯姆，哈，啾啪……啾迫，啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6315.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 138)']
[cm]
「啾……哈，哈啊，嗯，啾……嗯姆，哈……喜欢……嗯姆」
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="「啾……哈，哈啊，嗯，啾……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 139)']
[cm]
　呜哇，让尤希为我口交，好舒服……
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="呜哇，让尤希为我口交，好舒服"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 140)']
[cm]
　唔……做这种事，是可以的吗……让身为贵族的女儿的尤希做这种事……而且我也对尤希做了……而且私处就在眼前。
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="唔……做这种事，是可以的吗…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6316.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 141)']
[cm]
「嗯姆，哈……不对……我这么做不对吗……？」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="「嗯姆，哈……不对……我这么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1260.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 142)']
[cm]
「啊……对不起，尤希为我做的实在太舒服了，脑中一片空白了……」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="「啊……对不起，尤希为我做的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6317.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 143)']
[cm]
「嗯姆！啾噗！啾啪！啾露露露露！啾啪！啾啪！」
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="「嗯姆！啾噗！啾啪！啾露露露"]
[eval exp="global.QReader.after()"]
[font size="29"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE127", "storage" => "data5/効果音/se127.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "29:29"]], true)']
[eval exp='global.QFx.effectUpdate(%["motion" => "フラッシュ点滅2"],"effect")']
[eval exp='global.QFx.deferEffect(%["motion" => "フラッシュ点滅2"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u12_02e", 144)']
[cm]
　有干劲了！
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="有干劲了！"]
[eval exp="global.QReader.after()"]
[font size="24"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "24:24"]], true)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u12_02e", 145)']
[cm]
　虽然很高兴她能为我竭尽全力，但我很担心尤希之后会很害羞……不过现在再说也已经太迟了吧。
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="虽然很高兴她能为我竭尽全力，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 146)']
[cm]
　她也在寻求着我，我也想对尤希做……
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="她也在寻求着我，我也想对尤希"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 147)']
[cm]
　用双手拨开了尤希最重要的地方，向那里慢慢地探入了舌头。
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="用双手拨开了尤希最重要的地方"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6318.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 148)']
[cm]
「嗯姆，啾啪……嗯姆？」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="「嗯姆，啾啪……嗯姆？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u12_02e", 149)']
[cm]
　舌头不断快速地在蜜穴口运动着。一会儿如同蠕动一般，一会儿如同刺进去一般，不断改变模式进攻着。
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="舌头不断快速地在蜜穴口运动着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6319.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 150)']
[cm]
「哈……嗯，呼哈……啊啊……」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="「哈……嗯，呼哈……啊啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6320.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 151)']
[cm]
「嗯姆，啾……啊，啊啊……呀，嗯姆……啾……呼啊」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="「嗯姆，啾……啊，啊啊……呀"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6321.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 152)']
[cm]
「哈啊，好舒，服……啊……哈啊啊……呼……我，我，也要……」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="「哈啊，好舒，服……啊……哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 153)']
[cm]
　总觉得……自己就像是野兽一般。但一边让尤希这么做着，一边自己也在对她这么做，逐渐越发投入了……
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="总觉得……自己就像是野兽一般"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6322.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 154)']
[cm]
「嗯姆，啾，啾啪……哈啊，哈啊……嗯！嗯嗯……哈啊，啊！」
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="「嗯姆，啾，啾啪……哈啊，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6323.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 155)']
[cm]
「喜欢……像现在这样会觉得人是如此可爱什么的……啊姆……啾，啾露……」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="「喜欢……像现在这样会觉得人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6324.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 156)']
[cm]
「啾啪！啾噗，嗯姆，嗯姆姆……呼啊，啊……嗯姆……啾噗！啾啪，啾露！」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="「啾啪！啾噗，嗯姆，嗯姆姆…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 157)']
[cm]
　由于太舒服了，整个人都陷入到想要完全交给尤希的感觉里去了。但是……我也想要侍奉她。
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="由于太舒服了，整个人都陷入到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 158)']
[cm]
　尤希的入口充斥着我的唾液和她的爱液，变得黏糊糊。
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="尤希的入口充斥着我的唾液和她"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 159)']
[cm]
　两根手指抵住那里，滑入她的体内，结果被毫无抵抗地吞了进去。
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="两根手指抵住那里，滑入她的体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj17b.png"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["file" => "@abmp:1ac81465631f953bcd762639"], "render" => true]], [%["fade" => "cut"]])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj17b.png"])']
[eval exp='global.QImages.update(3, %["file" => "@abmp:1ac81465631f953bcd762639"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6325.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 160)']
[cm]
「哈啊啊啊……！」
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="「哈啊啊啊……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 161)']
[cm]
　不知是不是对插入的感觉起了反应，尤希发出了充满快感的声音。我很清楚她的脚猛地增加了力量。
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="不知是不是对插入的感觉起了反"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 162)']
[cm]
　被尤希吞入到深处的手指在她体内如同蠕动般运动着。不知是不是因为快感太强烈了，尤希的爱抚停止了。
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="被尤希吞入到深处的手指在她体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6326.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 163)']
[cm]
「哈，啊啊！啊……呀……库……嗯，呼啊……嗯，呼……」
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="「哈，啊啊！啊……呀……库…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6327.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 164)']
[cm]
「唔唔……哈，呼啊……嗯！哈啊……啊，唔，呀……」
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="「唔唔……哈，呼啊……嗯！哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 165)']
[cm]
　不断地从她体内插进拔出。不知是不是因为溢出来的爱液的原因，就好像是完全放弃了抵抗一般，任凭我的手运动着。
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="不断地从她体内插进拔出。不知"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6328.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 166)']
[cm]
「啊啊！啊！啊啊啊……哈，啊啊……唔唔，哈……啊」
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="「啊啊！啊！啊啊啊……哈，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6329.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 167)']
[cm]
「再这么做的话……啊啊……这个，可爱的地方……哈啊……」
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="「再这么做的话……啊啊……这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6330.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 168)']
[cm]
「呼啊啊！啊……呀，这么激烈的话，我就要……唔唔，稍，稍微等下……！」
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="「呼啊啊！啊……呀，这么激烈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 169)']
[cm]
　因为她说等下，所以我停止了手指的动作，改成了用舌头爱抚她的阴核。
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="因为她说等下，所以我停止了手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6331.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 170)']
[cm]
「哈，唔唔，怎……么这样……啊！哈，唔唔……这么欺负人……」
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="「哈，唔唔，怎……么这样……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6332.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 171)']
[cm]
「唔，唔唔……嗯，舔……啾……」
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="「唔，唔唔……嗯，舔……啾…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 172)']
[cm]
　尤希的进攻方式跟之前的稍稍有点改变。不再含住，改成用舌头舔舐爱抚。
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="尤希的进攻方式跟之前的稍稍有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 173)']
[cm]
　其范围慢慢扩大，渐渐远离了原来一直在弄的部位。
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="其范围慢慢扩大，渐渐远离了原"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1261.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 174)']
[cm]
「呃……」
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="「呃……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 175)']
[cm]
　尤希的舌头舔过本体，接着舔过两颗鼓起之物，再舔过大腿根部……
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="尤希的舌头舔过本体，接着舔过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6333.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 176)']
[cm]
「嗯噗，嗯，嗯嗯嗯……舔，舔……嗯，舔，舔……」
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="「嗯噗，嗯，嗯嗯嗯……舔，舔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 177)']
[cm]
　忍耐着不发出声音，最终她的舌头到达了我最不想被触碰的部位。
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="忍耐着不发出声音，最终她的舌"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 178)']
[cm]
　也就是菊花。
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="也就是菊花。"]
[eval exp="global.QReader.after()"]
[font size="29"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE811", "storage" => "data5/効果音/se811.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "29:29"]], true)']
[eval exp='global.QFx.effectUpdate(%["motion" => "振動"],"effect")']
[eval exp='global.QFx.deferEffect(%["motion" => "振動"])']
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1262.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u12_02e", 179)']
[cm]
「唔诶诶诶！？」
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="「唔诶诶诶！？」"]
[eval exp="global.QReader.after()"]
[font size="24"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "24:24"]], true)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u12_02e", 180)']
[cm]
　而且不知道是不是因为察觉到了我的反应呢，舌头的动作变得更加激烈。沾上更多的唾液，不断来回舔舐着。
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="而且不知道是不是因为察觉到了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1263.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 181)']
[cm]
「呀，这不行……！不能让尤希……这种……！」
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="「呀，这不行……！不能让尤希"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 182)']
[cm]
　而且比想象中的更加痒，完全无力了。注意到我的手和舌头停止的尤希以温柔的声音说道……
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="而且比想象中的更加痒，完全无"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6334.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 183)']
[cm]
「刚我都说等等了，太过分了……这是报复」
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="「刚我都说等等了，太过分了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj17c.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj17c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFx.effectUpdate(%["motion" => "横揺れ"],"effect")']
[eval exp='global.QFx.deferEffect(%["motion" => "横揺れ"])']
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1264.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u12_02e", 184)']
[cm]
「咦咦咦咦咦咦唔唔唔！？」
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="「咦咦咦咦咦咦唔唔唔！？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 185)']
[cm]
　向着舔到现在为止的那儿，唰地插入了手指。
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="向着舔到现在为止的那儿，唰地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 186)']
[cm]
　根本、完全没有、想到会被做这种事。
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="根本、完全没有、想到会被做这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 187)']
[cm]
　老实说一点都不疼……但是却非常恐怖。特别是「为什么我会被做这种事啊」的不安之心最可怕。
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="老实说一点都不疼……但是却非"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 188)']
[cm]
　加之估计是为了报刚才的一箭之仇，尤希的手指不断动着。虽然不痛苦但好屈辱。
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="加之估计是为了报刚才的一箭之"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1265.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 189)']
[cm]
「尤、尤希……这种事……」
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="「尤、尤希……这种事……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6335.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 190)']
[cm]
「但是……我也被这么做了……没关系的，指甲已经弄掉了……」
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="「但是……我也被这么做了……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 191)']
[cm]
　不不，不是贴在上面的指甲的问题……唔唔！？
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="不不，不是贴在上面的指甲的问"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 192)']
[cm]
　保持着手指插入的状态，尤希张大嘴含住了我的前方之物。接着舌头缠绕了上来舔舐了起来。
*__tsuki_read_192
[eval exp="global.QReader.arm()"]
[p page="保持着手指插入的状态，尤希张"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 193)']
[cm]
　这么一做，奇怪的快感奔走了起来。与迄今为止不一样的感觉，使得那部位在尤希的口中可悲地变大了。
*__tsuki_read_193
[eval exp="global.QReader.arm()"]
[p page="这么一做，奇怪的快感奔走了起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 194)']
[cm]
　尤希把插入的手指如同蚯蚓一般不断摆弄着。同时前方被嘴含住，这就好像自己正在被开发一般。
*__tsuki_read_194
[eval exp="global.QReader.arm()"]
[p page="尤希把插入的手指如同蚯蚓一般"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 195)']
[cm]
　虽然我认为至今为止都只做过正常向的，但这。
*__tsuki_read_195
[eval exp="global.QReader.arm()"]
[p page="虽然我认为至今为止都只做过正"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 196)']
[cm]
　就算尤希是正在交往的恋人，但我完全被支配了……
*__tsuki_read_196
[eval exp="global.QReader.arm()"]
[p page="就算尤希是正在交往的恋人，但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6336.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 197)']
[cm]
「啾……啾露，啾唔……啾啪」
*__tsuki_read_197
[eval exp="global.QReader.arm()"]
[p page="「啾……啾露，啾唔……啾啪」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1266.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 198)']
[cm]
「哈……嗯库……！」
*__tsuki_read_198
[eval exp="global.QReader.arm()"]
[p page="「哈……嗯库……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6337.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 199)']
[cm]
「啊……那呼吸，好可爱……呼呼」
*__tsuki_read_199
[eval exp="global.QReader.arm()"]
[p page="「啊……那呼吸，好可爱……呼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1267.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 200)']
[cm]
「太过分了……与其说这个，这也太……」
*__tsuki_read_200
[eval exp="global.QReader.arm()"]
[p page="「太过分了……与其说这个，这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6338.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 201)']
[cm]
「明明对我做了同样的事……嗯嗯姆，啾……」
*__tsuki_read_201
[eval exp="global.QReader.arm()"]
[p page="「明明对我做了同样的事……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1268.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 202)']
[cm]
「但，男女完全是不同的吧……嗯嗯咕！」
*__tsuki_read_202
[eval exp="global.QReader.arm()"]
[p page="「但，男女完全是不同的吧……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 203)']
[cm]
　使不上力气啊……但是在这里怂的话，就会被尤希任意摆布，所以即使赌气也要向她进攻。
*__tsuki_read_203
[eval exp="global.QReader.arm()"]
[p page="使不上力气啊……但是在这里怂"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj17d.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj17d.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1269.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 204)']
[cm]
「嗯嗯，姆，舔……哈，呼啊……哈，嗯……库」
*__tsuki_read_204
[eval exp="global.QReader.arm()"]
[p page="「嗯嗯，姆，舔……哈，呼啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6339.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 205)']
[cm]
「啾露，啾噗！啾啪，嗯，啾唔唔……啾噗！啾唔唔！」
*__tsuki_read_205
[eval exp="global.QReader.arm()"]
[p page="「啾露，啾噗！啾啪，嗯，啾唔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6340.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 206)']
[cm]
「嗯姆，啾，啾露露……啾噗！啾噗，嗯迫……哈啊，哈……嗯」
*__tsuki_read_206
[eval exp="global.QReader.arm()"]
[p page="「嗯姆，啾，啾露露……啾噗！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 207)']
[cm]
　尤希是……明知故犯的吗。
*__tsuki_read_207
[eval exp="global.QReader.arm()"]
[p page="尤希是……明知故犯的吗。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 208)']
[cm]
　不，一定是无意识的。虽然她会跟别人一样上网，但我无法想象她会主动去调查现在这只手所做的举动。
*__tsuki_read_208
[eval exp="global.QReader.arm()"]
[p page="不，一定是无意识的。虽然她会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 209)']
[cm]
　好害羞……但如果被做了这种事的话，至少我不会去别的女人的身边了。
*__tsuki_read_209
[eval exp="global.QReader.arm()"]
[p page="好害羞……但如果被做了这种事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 210)']
[cm]
　已经无法离开尤希了……虽然一开始就没打算离开过……
*__tsuki_read_210
[eval exp="global.QReader.arm()"]
[p page="已经无法离开尤希了……虽然一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6341.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 211)']
[cm]
「啤啾，啾啪……嗯啾唔……啾啪！啾叭，嗯啾，舔……」
*__tsuki_read_211
[eval exp="global.QReader.arm()"]
[p page="「啤啾，啾啪……嗯啾唔……啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6342.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 212)']
[cm]
「哈，呼啊，嗯……好舒服……再……」
*__tsuki_read_212
[eval exp="global.QReader.arm()"]
[p page="「哈，呼啊，嗯……好舒服……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6343.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 213)']
[cm]
「嗯啾！啾露，啾啪……啾迫，嗯啾露……啾啪！啾唔」
*__tsuki_read_213
[eval exp="global.QReader.arm()"]
[p page="「嗯啾！啾露，啾啪……啾迫，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 214)']
[cm]
　尤希猛地抱住了我的下半身，抱住的力量真的传达了她想要去疼爱的想法。
*__tsuki_read_214
[eval exp="global.QReader.arm()"]
[p page="尤希猛地抱住了我的下半身，抱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6344.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 215)']
[cm]
「呼哈，哈……啊！啊啊，唔唔唔……这种事……我居然，会做出这种事，完全无法相信……」
*__tsuki_read_215
[eval exp="global.QReader.arm()"]
[p page="「呼哈，哈……啊！啊啊，唔唔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1270.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 216)']
[cm]
「噗哈……诶……？嗯，我也是……我以为尤希讨厌做这种事」
*__tsuki_read_216
[eval exp="global.QReader.arm()"]
[p page="「噗哈……诶……？嗯，我也是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6345.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 217)']
[cm]
「真是的……太让人喜爱了，所以一点都不害怕了」
*__tsuki_read_217
[eval exp="global.QReader.arm()"]
[p page="「真是的……太让人喜爱了，所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1271.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 218)']
[cm]
「所以我们都是彼此彼此啦。现在也是，一辈子都不想离开尤希」
*__tsuki_read_218
[eval exp="global.QReader.arm()"]
[p page="「所以我们都是彼此彼此啦。现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6346.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 219)']
[cm]
「好开心……！」
*__tsuki_read_219
[eval exp="global.QReader.arm()"]
[p page="「好开心……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 220)']
[cm]
　啊，不……并不是什么浪漫的话，也有一点现在正在被做这种事的含义在里面。
*__tsuki_read_220
[eval exp="global.QReader.arm()"]
[p page="啊，不……并不是什么浪漫的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 221)']
[cm]
　但是如果尤希能高兴的话，就算被误会了就这么放任下去也是可以的吧。
*__tsuki_read_221
[eval exp="global.QReader.arm()"]
[p page="但是如果尤希能高兴的话，就算"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1272.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 222)']
[cm]
「尤希……」
*__tsuki_read_222
[eval exp="global.QReader.arm()"]
[p page="「尤希……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6347.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 223)']
[cm]
「是……？」
*__tsuki_read_223
[eval exp="global.QReader.arm()"]
[p page="「是……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1273.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 224)']
[cm]
「要做到最后吗？如果尤希不觉得累的话……」
*__tsuki_read_224
[eval exp="global.QReader.arm()"]
[p page="「要做到最后吗？如果尤希不觉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6348.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 225)']
[cm]
「不累，我想做……还留有做到最后的体力」
*__tsuki_read_225
[eval exp="global.QReader.arm()"]
[p page="「不累，我想做……还留有做到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 226)']
[cm]
　其实因为哭过了，所以想必很累了。
*__tsuki_read_226
[eval exp="global.QReader.arm()"]
[p page="其实因为哭过了，所以想必很累"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 227)']
[cm]
　但是我也想更加紧密地合为一体，所以希望她再努力一下吧。
*__tsuki_read_227
[eval exp="global.QReader.arm()"]
[p page="但是我也想更加紧密地合为一体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj18a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj18a.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1274.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 228)']
[cm]
「半途如果觉得很疼的话，就不要顾虑，说出来」
*__tsuki_read_228
[eval exp="global.QReader.arm()"]
[p page="「半途如果觉得很疼的话，就不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6349.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 229)']
[cm]
「好的，没关系的……只要紧紧抓住这个的话，大致上就没问题了」
*__tsuki_read_229
[eval exp="global.QReader.arm()"]
[p page="「好的，没关系的……只要紧紧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 230)']
[cm]
　尤希以爬在桌子上的姿势，把最重要的部位展现在我眼前。
*__tsuki_read_230
[eval exp="global.QReader.arm()"]
[p page="尤希以爬在桌子上的姿势，把最"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 231)']
[cm]
　而且用这个姿势的话，从后面来看就一览无余了……腿好长呢，尤希。
*__tsuki_read_231
[eval exp="global.QReader.arm()"]
[p page="而且用这个姿势的话，从后面来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 232)']
[cm]
　腰也很细……屁股超小。是偶然吗，是让梅尔家美女很多吗，还是瑞士美女多呢。
*__tsuki_read_232
[eval exp="global.QReader.arm()"]
[p page="腰也很细……屁股超小。是偶然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1275.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 233)']
[cm]
「那么我来了」
*__tsuki_read_233
[eval exp="global.QReader.arm()"]
[p page="「那么我来了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6350.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 234)']
[cm]
「是。请多多指教」
*__tsuki_read_234
[eval exp="global.QReader.arm()"]
[p page="「是。请多多指教」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 235)']
[cm]
　因为一直做到现在了，也说不定是等不及了吧……
*__tsuki_read_235
[eval exp="global.QReader.arm()"]
[p page="因为一直做到现在了，也说不定"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 236)']
[cm]
　一边看着尤希美丽的肌肤和体型，一边好像是把体重自上压在她身上一般插入了尤希的体内。
*__tsuki_read_236
[eval exp="global.QReader.arm()"]
[p page="一边看着尤希美丽的肌肤和体型"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj18b.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj18b.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6351.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 237)']
[cm]
「哈啊……！唔，嗯唔……！果，果然和手指不一样……呢」
*__tsuki_read_237
[eval exp="global.QReader.arm()"]
[p page="「哈啊……！唔，嗯唔……！果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1276.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 238)']
[cm]
「是这样吗？」
*__tsuki_read_238
[eval exp="global.QReader.arm()"]
[p page="「是这样吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6352.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 239)']
[cm]
「是的……应该说是安心感呢，还是说很温暖呢……说不定是因为知道对方是谁的原因吧」
*__tsuki_read_239
[eval exp="global.QReader.arm()"]
[p page="「是的……应该说是安心感呢，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1277.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 240)']
[cm]
「嗯……这么说起来的话，是有那么一种安心感。像是整个都被包裹起来一般」
*__tsuki_read_240
[eval exp="global.QReader.arm()"]
[p page="「嗯……这么说起来的话，是有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6353.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 241)']
[cm]
「你这么说我很高兴。请用我的身体一直做到最后的尽头」
*__tsuki_read_241
[eval exp="global.QReader.arm()"]
[p page="「你这么说我很高兴。请用我的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1278.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 242)']
[cm]
「尽头吗」
*__tsuki_read_242
[eval exp="global.QReader.arm()"]
[p page="「尽头吗」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 243)']
[cm]
　是知道还这么说吗，还是单纯地不擅长日语呢。很微妙的界线。
*__tsuki_read_243
[eval exp="global.QReader.arm()"]
[p page="是知道还这么说吗，还是单纯地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 244)']
[cm]
　我微微吐了一口气，开始在尤希的体内动了起来。最初是缓慢的，像是确认着一般。
*__tsuki_read_244
[eval exp="global.QReader.arm()"]
[p page="我微微吐了一口气，开始在尤希"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6354.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 245)']
[cm]
「哈……嗯，呼唔……哈，啊啊，哈……啊，啊啊啊，啊，呼啊……！」
*__tsuki_read_245
[eval exp="global.QReader.arm()"]
[p page="「哈……嗯，呼唔……哈，啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6355.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 246)']
[cm]
「嗯，嗯唔……嗯！啊，啊啊，啊唔……！啊，啊啊，啊……啊，啊啊啊！」
*__tsuki_read_246
[eval exp="global.QReader.arm()"]
[p page="「嗯，嗯唔……嗯！啊，啊啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 247)']
[cm]
　在确定非常顺畅之后，便有节奏地开始加快速度动起来。
*__tsuki_read_247
[eval exp="global.QReader.arm()"]
[p page="在确定非常顺畅之后，便有节奏"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6356.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 248)']
[cm]
「呼啊！啊！啊啊，呼，哈啊……呀！啊啊，咕，哈……啊，啊啊啊，啊……！」
*__tsuki_read_248
[eval exp="global.QReader.arm()"]
[p page="「呼啊！啊！啊啊，呼，哈啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6357.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 249)']
[cm]
「好、好、好棒……舒服……好舒服！啊啊，啊，哈啊……啊，啊啊啊！」
*__tsuki_read_249
[eval exp="global.QReader.arm()"]
[p page="「好、好、好棒……舒服……好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 250)']
[cm]
　唔……果然，立刻变得很高亢了……尤希的体内非常舒服。
*__tsuki_read_250
[eval exp="global.QReader.arm()"]
[p page="唔……果然，立刻变得很高亢了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1279.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 251)']
[cm]
「尤希……夹得这么紧，总觉得马上……我想坚持不了多久了……！」
*__tsuki_read_251
[eval exp="global.QReader.arm()"]
[p page="「尤希……夹得这么紧，总觉得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6358.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 252)']
[cm]
「我，我也是……因为做了很多……已经很兴奋了……」
*__tsuki_read_252
[eval exp="global.QReader.arm()"]
[p page="「我，我也是……因为做了很多"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 253)']
[cm]
　如同为了证明尤希所说的不假一般，接合的部位在多次搅拌之下，黏液不断溢出。
*__tsuki_read_253
[eval exp="global.QReader.arm()"]
[p page="如同为了证明尤希所说的不假一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6359.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 254)']
[cm]
「啊啊！啊，呀……嗯！嗯嗯，哈，已经，啊啊……啊，呀啊……！」
*__tsuki_read_254
[eval exp="global.QReader.arm()"]
[p page="「啊啊！啊，呀……嗯！嗯嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6360.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 255)']
[cm]
「呼啊，啊，咕……啊，啊啊啊啊……喜欢……唔唔，啊，喜欢……喜欢这觉得如此怜爱的瞬间……」
*__tsuki_read_255
[eval exp="global.QReader.arm()"]
[p page="「呼啊，啊，咕……啊，啊啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj18c.png"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj18c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6361.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 256)']
[cm]
「哈啊，啊，啊啊啊……呀！啊唔，啊，嗯嗯……嗯，咕唔！」
*__tsuki_read_256
[eval exp="global.QReader.arm()"]
[p page="「哈啊，啊，啊啊啊……呀！啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 257)']
[cm]
　双方的呼吸都变得混乱而更加激烈，马上就要到达极限了。
*__tsuki_read_257
[eval exp="global.QReader.arm()"]
[p page="双方的呼吸都变得混乱而更加激"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6362.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 258)']
[cm]
「唔啊啊，啊，嗯……啊啊，哈，已经……啊啊，我……啊啊！」
*__tsuki_read_258
[eval exp="global.QReader.arm()"]
[p page="「唔啊啊，啊，嗯……啊啊，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6363.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 259)']
[cm]
「我……是多么的、幸福啊……哈，啊啊，终于在烦恼了之后自己迈出了第一步……嗯嗯，库……也站上了光荣的舞台」
*__tsuki_read_259
[eval exp="global.QReader.arm()"]
[p page="「我……是多么的、幸福啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6364.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 260)']
[cm]
「在胸中仍然残留着那份感动之时……像这样，被最爱的人爱着什么的……！」
*__tsuki_read_260
[eval exp="global.QReader.arm()"]
[p page="「在胸中仍然残留着那份感动之"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6365.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 261)']
[cm]
「真的好幸福……喜欢……请，一直做我的搭档……嗯，唔唔……」
*__tsuki_read_261
[eval exp="global.QReader.arm()"]
[p page="「真的好幸福……喜欢……请，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1280.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 262)']
[cm]
「我也是……最喜欢尤希的设计了，我想看更多不同的梦……如果能一直在一起的话会非常高兴！」
*__tsuki_read_262
[eval exp="global.QReader.arm()"]
[p page="「我也是……最喜欢尤希的设计"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6366.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 263)']
[cm]
「啊啊……唔，库，我……已，已经……就凭这句话……！」
*__tsuki_read_263
[eval exp="global.QReader.arm()"]
[p page="「啊啊……唔，库，我……已，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 264)']
[cm]
　的确夹得更紧了，我也接近极限了。
*__tsuki_read_264
[eval exp="global.QReader.arm()"]
[p page="的确夹得更紧了，我也接近极限"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1281.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 265)']
[cm]
「尤希……我想，就差……一点点了……！」
*__tsuki_read_265
[eval exp="global.QReader.arm()"]
[p page="「尤希……我想，就差……一点"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6367.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 266)']
[cm]
「是、是……到最后……到最后也要……热烈地爱我……！」
*__tsuki_read_266
[eval exp="global.QReader.arm()"]
[p page="「是、是……到最后……到最后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 267)']
[cm]
　与尤希的肌肤互相碰撞的声音如同在教室内产生回响一般逐渐变大。距离攀上顶点还差一点点。
*__tsuki_read_267
[eval exp="global.QReader.arm()"]
[p page="与尤希的肌肤互相碰撞的声音如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6368.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 268)']
[cm]
「啊啊啊，啊，呼啊，啊啊啊……啊！呀，呼，嗯嗯……啊，啊啊，啊啊啊……！」
*__tsuki_read_268
[eval exp="global.QReader.arm()"]
[p page="「啊啊啊，啊，呼啊，啊啊啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6369.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 269)']
[cm]
「呼啊，哈……嗯嗯嗯！啊，哈，啊啊啊！啊，啊啊，嗯唔……啊，啊啊！啊啊！」
*__tsuki_read_269
[eval exp="global.QReader.arm()"]
[p page="「呼啊，哈……嗯嗯嗯！啊，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1282.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 270)']
[cm]
「抱歉尤希，我已经忍不住了……！」
*__tsuki_read_270
[eval exp="global.QReader.arm()"]
[p page="「抱歉尤希，我已经忍不住了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6370.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 271)']
[cm]
「可、可以……在这，已经……我也，现在就可以……！」
*__tsuki_read_271
[eval exp="global.QReader.arm()"]
[p page="「可、可以……在这，已经……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 272)']
[cm]
　之后只剩射精的冲动依靠着本能在抽插着。
*__tsuki_read_272
[eval exp="global.QReader.arm()"]
[p page="之后只剩射精的冲动依靠着本能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6371.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 273)']
[cm]
「啊，啊啊啊，呼啊，啊，啊啊啊……嗯，哈啊，哈，啊啊啊……！」
*__tsuki_read_273
[eval exp="global.QReader.arm()"]
[p page="「啊，啊啊啊，呼啊，啊，啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6372.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 274)']
[cm]
「呼啊，哈，啊啊啊，嗯唔，嗯……！库，哈，啊啊啊，啊……！」
*__tsuki_read_274
[eval exp="global.QReader.arm()"]
[p page="「呼啊，哈，啊啊啊，嗯唔，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6373.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 275)']
[cm]
「呀啊啊……啊啊啊，啊，哈……啊啊，啊！啊啊啊，啊啊啊啊啊！」
*__tsuki_read_275
[eval exp="global.QReader.arm()"]
[p page="「呀啊啊……啊啊啊，啊，哈…"]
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
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1283.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 276)']
[cm]
「嗯……！」
*__tsuki_read_276
[eval exp="global.QReader.arm()"]
[p page="「嗯……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 277)']
[cm]
　在要射的瞬间，我拔出了在尤希体内无法抑制的那个。
*__tsuki_read_277
[eval exp="global.QReader.arm()"]
[p page="在要射的瞬间，我拔出了在尤希"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj18d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj18d.png"])']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6374.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u12_02e", 278)']
[cm]
「啊啊啊啊啊啊！啊，啊啊啊啊啊啊啊——！！」
*__tsuki_read_278
[eval exp="global.QReader.arm()"]
[p page="「啊啊啊啊啊啊！啊，啊啊啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 279)']
[cm]
　与尤希发出的格外响亮的声音一起喷射出来的液体，落到了她美丽的身体上，弄脏了她的肌肤。
*__tsuki_read_279
[eval exp="global.QReader.arm()"]
[p page="与尤希发出的格外响亮的声音一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6375.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 280)']
[cm]
「哈，啊啊，啊啊……啊，啊啊……」
*__tsuki_read_280
[eval exp="global.QReader.arm()"]
[p page="「哈，啊啊，啊啊……啊，啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1284.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 281)']
[cm]
「哈，哈啊……对不起……太舒服了……」
*__tsuki_read_281
[eval exp="global.QReader.arm()"]
[p page="「哈，哈啊……对不起……太舒"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6376.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 282)']
[cm]
「为什么要道歉……？我可是觉得非常幸福哦？」
*__tsuki_read_282
[eval exp="global.QReader.arm()"]
[p page="「为什么要道歉……？我可是觉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 283)']
[cm]
　虽然尤希的身体已经筋疲力尽，气息也很混乱，但声音却很清晰。
*__tsuki_read_283
[eval exp="global.QReader.arm()"]
[p page="虽然尤希的身体已经筋疲力尽，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1285.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 284)']
[cm]
「最后那个时候……真的是，身体它自己动了起来……」
*__tsuki_read_284
[eval exp="global.QReader.arm()"]
[p page="「最后那个时候……真的是，身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6377.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 285)']
[cm]
「没事的，那样反而更高兴」
*__tsuki_read_285
[eval exp="global.QReader.arm()"]
[p page="「没事的，那样反而更高兴」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6378.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 286)']
[cm]
「谢谢你在名为今天的日子里为它追加的幸福……呼呼」
*__tsuki_read_286
[eval exp="global.QReader.arm()"]
[p page="「谢谢你在名为今天的日子里为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1286.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 287)']
[cm]
「唔……但是，我很愧疚，这么难得的日子却在这种地方」
*__tsuki_read_287
[eval exp="global.QReader.arm()"]
[p page="「唔……但是，我很愧疚，这么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6379.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 288)']
[cm]
「因为是我们熟悉的地方，这里就可以。只是明天以后，说不定在学习的时候想起今天的事，会变得非常害羞……」
*__tsuki_read_288
[eval exp="global.QReader.arm()"]
[p page="「因为是我们熟悉的地方，这里"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 289)']
[cm]
　不知是玩笑还是真心话，尤希窃笑了起来。明明是刚做完这种事，却展露出使人联想到天使的天真烂漫的笑容。
*__tsuki_read_289
[eval exp="global.QReader.arm()"]
[p page="不知是玩笑还是真心话，尤希窃"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6380.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 290)']
[cm]
「之后，直到体力恢复为止……我想两个人贴在一起坐一会儿……」
*__tsuki_read_290
[eval exp="global.QReader.arm()"]
[p page="「之后，直到体力恢复为止……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1287.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 291)']
[cm]
「嗯，就这么做吧……」
*__tsuki_read_291
[eval exp="global.QReader.arm()"]
[p page="「嗯，就这么做吧……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 292)']
[cm]
　话虽如此，其实我很期待这段时间，想和尤希谈各种话题……
*__tsuki_read_292
[eval exp="global.QReader.arm()"]
[p page="话虽如此，其实我很期待这段时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6381.ogg")']
[eval exp='global.QReader.unit("本編/u12_02e", 293)']
[cm]
「另外在途中没有说，这个桌子与最初躺下的那张不同，是露娜的桌子」
*__tsuki_read_293
[eval exp="global.QReader.arm()"]
[p page="「另外在途中没有说，这个桌子"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE149", "storage" => "data5/効果音/se149.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[font size="29"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "29:29"]], true)']
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1288.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u12_02e", 294)']
[cm]
「诶诶！？」
*__tsuki_read_294
[eval exp="global.QReader.arm()"]
[p page="「诶诶！？」"]
[eval exp="global.QReader.after()"]
[font size="24"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "24:24"]], true)']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6382.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u12_02e", 295)']
[cm]
「哦呵呵呵……加上今天的胜利，我终于做到了反击了露娜迄今为止欺负我哭的份……这样就没有遗憾了」
*__tsuki_read_295
[eval exp="global.QReader.arm()"]
[p page="「哦呵呵呵……加上今天的胜利"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u12_02e", 296)']
[cm]
　这个事如果被她知道的话，我觉得会遭到迄今为止不曾有过的等级的报复……我还是把这件事带进坟墓吧。
*__tsuki_read_296
[eval exp="global.QReader.arm()"]
[p page="这个事如果被她知道的话，我觉"]
[eval exp="global.QReader.after()"]
[qlie tag="savefilter" arg="0"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "none"]], %["name" => "se01", "props" => %["file" => "none"]]])']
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
[eval exp='global.QRoutes.advance("本編/u12_02e")']
[s]
