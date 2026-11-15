; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/y11_03a", 0)']
[scenetitle arg="\"乡村爱情故事（柴门文漫画/电视剧《东京爱情故事》）\"|\"11月上旬\""]
[eval exp='global.SceneName = "乡村爱情故事（柴门文漫画/电视剧《东京爱情故事》）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/y11_03a")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/y11_03a"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/y11_04a.ks" target="*MAIN"]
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
[qlie tag="savefilter" arg="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min14a.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min14a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm42.ogg"]
[msgshow]
[eval exp='global.QReader.unit("本編/y11_03a", 0)']
[cm]
　在榻榻米上铺上棉被，凑躺了上去。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="在榻榻米上铺上棉被，凑躺了上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 1)']
[cm]
　在樱公馆的床上也见过几次她这个样子……我和凑，似乎都是一旦喜欢上彼此就再也不能阻止的类型。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="在樱公馆的床上也见过几次她这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 2)']
[cm]
　但是，今天和以往不同……不会再中途停止了。凑的眼睛湿润着，略有些紧张。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="但是，今天和以往不同……不会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6609.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 3)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……抱歉，一直以来都只能做到一半」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……抱歉，一直"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1433.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 4)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不……那已经非常满足了。凑逐渐变得熟练起来了」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不……那已经非"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6610.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 5)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「因为，很开心啊……小游的反应太可爱了」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「因为，很开心啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 6)']
[cm]
　为了尽量不发出太大的响声，我只能像个少女一样忍耐着……而这些，在凑看来似乎都是可爱的举止。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="为了尽量不发出太大的响声，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6611.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 7)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「虽然我很喜欢帅气的小游……但这种可爱也不赖。我这种兴趣似乎也已经觉醒了」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「虽然我很喜欢帅"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1434.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 8)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑也同时具有双面性啊。今天，可以让我看到你可爱的一面吗」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑也同时具有双"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6612.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 9)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哦，哦哦……我也希望这样。如果太难为情，有可能用粗嗓门喊出来的」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哦，哦哦……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 10)']
[cm]
　不管什么时候，凑的女孩子的声音都很可爱。但我没有纠正她的玩笑，只是笑着……
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="不管什么时候，凑的女孩子的声"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min14b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min14b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.unit("本編/y11_03a", 11)']
[cm]
　将手放在她的衣服上，慢慢脱下来，直至最后一件……凑则自己脱了下了可爱的内裤。
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="将手放在她的衣服上，慢慢脱下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1435.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 12)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「很漂亮，凑」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「很漂亮，凑」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6614.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 13)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呀……这种话，现在好难为情……」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呀……这种话，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 14)']
[cm]
　虽然凑想极力遮掩，但没有把手盖上去，而是任由我欣赏……形状美丽的乳房，纤细而又显出一些腹部肌肉的腹部曲线。她的身体完全没有赘肉。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="虽然凑想极力遮掩，但没有把手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6615.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 15)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「原以为不盖上被子会有些冷……明明没干什么却很热。好想洗澡……」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「原以为不盖上被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1436.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 16)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不用太在意……嗯，凑一直都散发着香味」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不用太在意……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6616.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 17)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶……你是气味控？小游，你难道还藏着这种兴趣？」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶……你是气味"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1437.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 18)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊哈哈……没这回事。我是说凑让我太喜欢了」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊哈哈……没这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6617.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 19)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那也不至于嗅来嗅去吧……啊……」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「那也不至于嗅来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 20)']
[cm]
　我探过头去，像是把她盖住一样，将脸埋在她脖子上……非常安心。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="我探过头去，像是把她盖住一样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6618.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 21)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……耳、耳……耳朵还是第一次。以前都没有做过这种……嗯唔唔……」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……耳、耳……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 22)']
[cm]
　脸保持埋着的状态，我把嘴唇贴近凑的耳朵，伸出舌头舐了一口。总觉得就是想要这么做而已。
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="脸保持埋着的状态，我把嘴唇贴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6619.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 23)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「好痒……唔。连耳朵都有感觉了……唔……嗯唔……」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「好痒……唔。连"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 24)']
[cm]
　我摸着凑的脸，沿着耳朵，一直舔到她脖子，不断吻着爱抚下去。
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="我摸着凑的脸，沿着耳朵，一直"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 25)']
[cm]
　公寓中，回响着啾啾的水声。因为紧张而不能抑制的热情，渐渐地亢奋了起来……
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="公寓中，回响着啾啾的水声。因"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 26)']
[cm]
　我吻了一下锁骨附近的地方，抬起了头。然后，再次近距离盯着她的乳房。
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="我吻了一下锁骨附近的地方，抬"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6620.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 27)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……可以舔哦？小游，似乎挺喜欢舔的」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……可以舔哦？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 28)']
[cm]
　凑用着有些不太直白的说法，看起来还是有些期待的样子……这份可爱简直要击溃我的理性。
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="凑用着有些不太直白的说法，看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1438.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 29)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那，我就恭敬不如从命了……」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那，我就恭敬不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 30)']
[cm]
　我把手放在凑的衣服上，开始顺滑地脱了起来。像是抱住她一样，从背后绕过去，用指尖挑开了胸罩的扣子。
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="我把手放在凑的衣服上，开始顺"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min14c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min14c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1439.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 31)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「开始啦……啊姆」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「开始啦……啊姆"]
[eval exp="global.QReader.after()"]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6621.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 32)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼啊……啊，啊姆什么……这样子……嗯，嗯啊……」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼啊……啊，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 33)']
[cm]
　手放在凑的乳房上，嘴巴含着乳头不停吸吮着。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="手放在凑的乳房上，嘴巴含着乳"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 34)']
[cm]
　将乳房吸过来的时候，它像水球一样弹力十足地伸长了。这时嘴唇的力量一松，乳房马上就回到了原来的位置。
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="将乳房吸过来的时候，它像水球"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1440.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 35)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「接下来是另一边……要好好看着哦」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「接下来是另一边"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6622.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 36)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唔……看、看不下去啊这……呼……咕，唔……」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唔……看、看不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 37)']
[cm]
　吸住另一边的乳头，看着有感觉的了凑的表情，伸出舌头转着舔乳头。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="吸住另一边的乳头，看着有感觉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 38)']
[cm]
　凑桃色的尖塔立刻就竖了起来……反射着艳丽湿润的光芒，让我更加地想爱抚她。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="凑桃色的尖塔立刻就竖了起来…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6623.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 39)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈……啊……胸，净是胸……小游，你居然这么喜欢这吗」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈……啊……胸"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1441.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 40)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我是忍到现在的。凑不太喜欢净是被玩弄胸部吗？」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我是忍到现在的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 41)']
[cm]
　询问她的同时停止了爱抚。虽然知道凑不讨厌这样，集中爱抚一个地方可能确实不太好。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="询问她的同时停止了爱抚。虽然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6624.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 42)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「看着你舔舐我，该说是有些情不自禁……虽然感觉很舒服……」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「看着你舔舐我，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1442.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 43)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……难为情吗？」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……难为情吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 44)']
[cm]
　问下之后，凑把双手放在我头上，温柔地梳着我的头发……然后一把抓住我，但没有弄疼我。
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="问下之后，凑把双手放在我头上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6625.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 45)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……像这样，想要把小游舒服地拽住」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……像这样，想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1443.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 46)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这样啊……那，你稍微忍一忍吧。啾……啊姆……」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这样啊……那，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6626.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 47)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……唔……好舒服。小游，真的很擅长舔啊……」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……唔……好舒"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 48)']
[cm]
　凑像是认输般摸着我的头。我则越发专注地抓住凑的胸。
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="凑像是认输般摸着我的头。我则"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6627.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 49)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈……啊……嗯……嗯……唔……」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈……啊……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 50)']
[cm]
　手放在乳房上，温柔地压住，以便于吸吮，唇和舌尽情地爱抚着。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="手放在乳房上，温柔地压住，以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 51)']
[cm]
　舔到嘴唇和凑的乳房都黏糊糊的时候，开始用手指玩弄……凑的反应渐渐奇怪起来。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="舔到嘴唇和凑的乳房都黏糊糊的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6628.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 52)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「总觉会被隔壁的人听见，还是不要发出声音……」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「总觉会被隔壁的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1444.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 53)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……没错。你最好还是克制住……抱歉，我这么为所欲为」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……没错。你最"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6629.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 54)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「就是啊……如果真的这样我觉得会脱层皮的」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「就是啊……如果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 55)']
[cm]
　也是……虽然胸部确实变舒服了，爱抚也已经差不多了。我已经很满足了。
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="也是……虽然胸部确实变舒服了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 56)']
[cm]
　……每次的交合，做的都是类似前戏一般的事情，不急不躁地前进着。我觉得对我和凑而言已经是时候了……然后，眼睛看向了至今以来都一直回避的地方。
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="……每次的交合，做的都是类似"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6630.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 57)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……脸上都快着火了……想死……」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……脸上都快着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 58)']
[cm]
　让凑分开脚，然后贴近看那里。这里就是凑的……
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="让凑分开脚，然后贴近看那里。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 59)']
[cm]
　原本听说第一次看这里会吓一跳，但我完全没有这种情况……花瓣一样的阴唇紧紧地闭着。
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="原本听说第一次看这里会吓一跳"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 60)']
[cm]
　……接下来该怎么办呢。这里全部都很敏感吗……不试试看还是不知道。
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="……接下来该怎么办呢。这里全"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6631.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 61)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「喂……唔，唔……有、有什么暖暖的……」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「喂……唔，唔…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1445.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 62)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……抱歉，我要舔了哦」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……抱歉，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6632.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 63)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊啊～……还没洗澡哦你就突然……呜，虽然是弄干净过的……嗯，嗯嗯……？」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊啊～……还没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 64)']
[cm]
　伸出舌头，从阴裂口自下而上勾着舔了上去。凑的反应……还不是很清楚，但是确实变湿了。
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="伸出舌头，从阴裂口自下而上勾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6633.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 65)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……太难为情，不知道怎么回事……但隔着内裤碰的感觉要更好」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……太难为情，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1446.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 66)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔嗯……嘛，别这么说。我这么做，怎样？」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「唔嗯……嘛，别"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 67)']
[cm]
　我用嘴堵住花瓣，试着张口闭口。瞄见粉红的蜜穴口，渗出了半透明的爱液。
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="我用嘴堵住花瓣，试着张口闭口"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6634.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 68)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯、嗯？……稍等一下……总、总觉得……总觉得……」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯、嗯？……稍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 69)']
[cm]
　似乎阴唇也是有感觉的……我决定还是再进一步。用两手食指打开花瓣，像狗一样开始一下一下舔起颤动的柔肉。
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="似乎阴唇也是有感觉的……我决"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min14d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min14d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6635.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 70)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唔……嗯、嗯……唔……啊，哈……啊啊……」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唔……嗯、嗯…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 71)']
[cm]
　不能发出太大的声音……凑担心着这种事情，发出甜美的声音，渐渐有了感觉。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="不能发出太大的声音……凑担心"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 72)']
[cm]
　我舔的时候，发现舌头碰到某个部位时，凑的反应特别大……这里大概就是，被皮所包裹着的阴蒂了。
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="我舔的时候，发现舌头碰到某个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 73)']
[cm]
　阴裂上一个小豆。只要调戏这个就会不断有舒服的浪袭去，我一言不发继续爱抚着这里。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="阴裂上一个小豆。只要调戏这个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6636.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 74)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈……啊啊……啊……小、小游……好舒服……」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈……啊啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1447.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 75)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……太好了。因为听说一开始会很疼，我先尽力玩弄一番吧」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……太好了。因"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6637.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 76)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「就，就算说什么尽力……呃，嗯啊……」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「就，就算说什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 77)']
[cm]
　凑把手放到了我的头上，仰着弓起身体感觉着……爱液已经和我的唾液一起，一直流向了屁股。
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="凑把手放到了我的头上，仰着弓"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 78)']
[cm]
　被褥都弄湿了啊……从现在开始，屁股下面还是垫一块毛巾吧。女孩子比我预想的要湿得厉害啊。
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="被褥都弄湿了啊……从现在开始"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 79)']
[cm]
　凑差不多要到极限了……我也快要忍不住了。
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="凑差不多要到极限了……我也快"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 80)']
[cm]
　我把裹着爱液的食指再次舔湿，小心插入了她的蜜穴里。
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="我把裹着爱液的食指再次舔湿，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6638.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 81)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唔……什、什么……手指……？嗯，嗯嗯……！」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唔……什、什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 82)']
[cm]
　在凑黏黏皱皱蠕动着的里面，手指摩擦着缝隙慢慢前进……明明只是一个食指，也被狭窄地紧紧地包裹着。
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="在凑黏黏皱皱蠕动着的里面，手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 83)']
[cm]
　进到一定程度后，手指转了一下。然后，浅浅地拔出插入地动了起来。
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="进到一定程度后，手指转了一下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6639.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 84)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唔……不、不要……这，会有声音的……呜唔……」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唔……不、不要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 85)']
[cm]
　凑大概觉得这种啪啾啪啾很难为情，让我的手停了下来……爱液已经沿着手指，流到了手心里了。
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="凑大概觉得这种啪啾啪啾很难为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1448.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 86)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那……这是最后了。这个做完，接下来……就把我的放进去」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那……这是最后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6640.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 87)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯，嗯……唔……嗯啊……」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯，嗯……唔…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 88)']
[cm]
　虽然比我的细……事前还是尽量让她习惯起来。这么想的时候，两手指一起张开她的蜜穴。
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="虽然比我的细……事前还是尽量"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6641.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 89)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……比刚才更舒服……快去了……」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……比刚才更舒"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 90)']
[cm]
　快……去了，如果是这么舒服，凑也和我『会去』吗。
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="快……去了，如果是这么舒服，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 91)']
[cm]
　为了不发出淫荡的水声，慢慢把手指进出……凑黏黏的蜜穴，有时会忍不住一般一跳一跳地振动着。
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="为了不发出淫荡的水声，慢慢把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6642.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 92)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……小游，我想已经差不多了……再这么做下去就要去了……」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……小游，我想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1449.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 93)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「对啊……嗯，我明白了」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「对啊……嗯，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min15a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min15a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_03a", 94)']
[cm]
　抽出手指，粘稠地拉出爱液的线。抽出手指的时候，阴裂少许打开，蜜汁流了下来。
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="抽出手指，粘稠地拉出爱液的线"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6643.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 95)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……好、好大……进得来吗，这……」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……好、好大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 96)']
[cm]
　我的先端抵住蜜穴口，想用爱液让它更加顺滑一点。即使这样，凑还是露出了不安的表情。
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="我的先端抵住蜜穴口，想用爱液"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 97)']
[cm]
　两只手指都显得狭隘的那里，似乎不是那么容易让我的那个穿过的……第一次似乎是有些辛苦了。
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="两只手指都显得狭隘的那里，似"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1450.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 98)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果太疼了，我会中途拔出来的。凑的身体最重要」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「如果太疼了，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6644.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 99)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……即使很疼，也不用停下来。我，今天想和小游……做……」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……即使很疼，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6645.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 100)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我一直都等着这时候……不要停下来，直到最后」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我一直都等着这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1451.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 101)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……谢谢。我要上了，凑」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……谢谢。我要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6646.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 102)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唔……就算很痛，也只觉得高兴。H真的不容易，从很多方面来说」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唔……就算很痛"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6647.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 103)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……我曾经用嘴做过的那个，就要进入了啊。好厉害」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……我曾经用嘴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1452.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 104)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……你为我做了这么多，谢谢。抱歉，我至今都没有让你高潮过一次」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……你为我做了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6648.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 105)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不用，明明是处女却高潮，是很奇怪的。现在开始要痛快地……还是不说了」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「不用，明明是处"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 106)']
[cm]
　在紧张到极点的同时，我们在迎接那个时刻之前，微笑着聊着天……然后。
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="在紧张到极点的同时，我们在迎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min15b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min15b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6649.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 107)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……啊……啊啊……！」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……啊……啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 108)']
[cm]
　把腰往前送，我的东西推开阴裂侵入进去。
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="把腰往前送，我的东西推开阴裂"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 109)']
[cm]
　温暖的蜜穴，把我的东西慢慢吞了进去……之前放进过手指，不知道有没有效果，凑的里面还是很狭窄。
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="温暖的蜜穴，把我的东西慢慢吞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1453.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 110)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……呃……！」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……呃……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 111)']
[cm]
　中途是不是该抽回来，有没有伤到凑的里面……是不是应该进到更深的地方才好呢。
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="中途是不是该抽回来，有没有伤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6650.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 112)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「痛……痛痛……呃，呼呼哈……呵呵……这不对……」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「痛……痛痛……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1454.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 113)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……唔……！」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……唔……！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 114)']
[cm]
　凑开始使用拉玛泽呼吸法，然后自己笑了下……这一瞬间，凑的紧张缓和下来，我的东西一口气进到了深处。
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="凑开始使用拉玛泽呼吸法，然后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6651.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 115)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈、哈……这，是进去了吧……？虽……然很痛……」
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈、哈……这，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1455.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 116)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……进、进去了……」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……进、进去"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 117)']
[cm]
　往结合部看去，蜜穴里，我的东西有9成埋没了进去。因为包得太紧，肉棒的感觉都要麻痹了。
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="往结合部看去，蜜穴里，我的东"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 118)']
[cm]
　……如果太疼，还是多少会出血的。就这样继续动起来吗……
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="……如果太疼，还是多少会出血"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6652.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 119)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那、那么……这样下去怎么办。小游，这个很舒服吗……？」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「那、那么……这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 120)']
[cm]
　凑因疼痛而失神的时候，我问了下……慢慢地，凑的里面的感触清晰起来，肉棒开始有着阵阵快感。
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="凑因疼痛而失神的时候，我问了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1456.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 121)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……如果继续做下去就会感觉去了……凑的里面，很温暖，很舒服」
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……如果继续做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6653.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 122)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我的里面，很暖什么的……不是说这个的时候。嗯……肠子要扭过去了……」
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我的里面，很暖"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1457.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 123)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「内、内脏……坏了。医院这时候还开着吗」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「内、内脏……坏"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6654.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 124)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不、不是……不是这个，现在笑起来，就要真正意义上的肚子疼的意思」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「不、不是……不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1458.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 125)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……不管怎么说我还是担心啊，之后会好好看看有没有受伤的」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……不管怎么说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6655.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 126)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「行了，放着不管自然会治好的。这种地方被看太难为情……」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「行了，放着不管"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 127)']
[cm]
　似乎紧张感已经缓和到了能好好说话的程度……那么紧的里面，也稍微缓和了下来。
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="似乎紧张感已经缓和到了能好好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6656.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 128)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……小游，差不多可以了。虽然还有点疼，但还是可以忍耐的」
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……小游，差不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1459.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 129)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……我明白了。我慢慢动哦，凑……」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……我明白了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min15d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min15d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6657.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 130)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唔……咕，嗯嗯……啊……嗯……」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唔……咕，嗯嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 131)']
[cm]
　慢慢抽出，再放进去……湿润的皱褶摩擦着我的东西，强烈的快感开始扩散开来。
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="慢慢抽出，再放进去……湿润的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1460.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 132)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哇……啊啊……厉害……凑的，里面……缠着我……绕着我……」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哇……啊啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6658.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 133)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不、不用客气……嗯……呃……啊……嗯，嗯……」
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「不、不用客气…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 134)']
[cm]
　刚开始每次动的时候，快感太过强烈，根本无法抑制……马上就射也不奇怪。
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="刚开始每次动的时候，快感太过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 135)']
[cm]
　打算要这样的时候，迷茫地动几下，算是能忍住射精的冲动。
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="打算要这样的时候，迷茫地动几"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1461.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 136)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑……继续也没关系吧……」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑……继续也没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min15c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min15c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6659.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 137)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯、嗯……我完全……没事……呃，啊……嗯……」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯、嗯……我完"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 138)']
[cm]
　正如凑所说的那样，话语里混有甜美的感觉……意识到要让疼痛略微偏移，我一只手伸向摇动的乳房。
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="正如凑所说的那样，话语里混有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6660.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 139)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼……啊，啊……嗯……呃，小游……」
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼……啊，啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 140)']
[cm]
　将自己的手放在我的手上，凑发热的眼瞳看着我。我的手继续爱抚，不断抽送着硬起的肉棒，深入到灼热得快融化的内部。
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="将自己的手放在我的手上，凑发"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 141)']
[cm]
　……明明是这样靠本能在动，我的头脑中，总想着要对她更加纤细，更加小心。
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="……明明是这样靠本能在动，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 142)']
[cm]
　如果只是跟从本能，这么下去……第一次时，大概也会在强烈持续的快感中，让理性的思索被欲望埋没。
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="如果只是跟从本能，这么下去…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1462.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 143)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑……快……射了……」
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑……快……射"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min15d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min15d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6661.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 144)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈，哈啊……啊，啊……随时……随时来吧……啊」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈，哈啊……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6662.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 145)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我的……啊，里面……小游……嗯，啊……！」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我的……啊，里"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 146)']
[cm]
　我的肉棒有了射精前兆炎热的脉动。这个瞬间，凑的里面像是回应一般，像是想要吸进去一样缠住了肉棒。
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="我的肉棒有了射精前兆炎热的脉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 147)']
[cm]
　生物般的里面的肉摩擦着肉棒，未曾体味过的强烈快感来袭……我像是意识远去了一般，手放上凑的腰开始最后有节奏的抽动。
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="生物般的里面的肉摩擦着肉棒，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1463.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 148)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……啊……，凑……啊！」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……啊……，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min15e.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min15e.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6663.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 149)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼啊……啊……哈啊啊……」
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼啊……啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 150)']
[cm]
　在凑的里面迎来了最开始的一次脉动。虽然觉得迟了但拔去肉棒的瞬间，被快感融化的肉棒剧烈震动，迸发出炎热的精液。
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="在凑的里面迎来了最开始的一次"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6664.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 151)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……好暖和……小游的……出了好多……」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……好暖和……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1464.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 152)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃……啊……呃」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃……啊……呃"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "effect/フラッシュH"], "render" => false]], [])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_03a", 153)']
[cm]
　看到凑的身体沾满精液的光景，浪又再次袭来，产生激烈的脉动……同时，感觉到面前的景色变得迷糊，有了无力感。
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="看到凑的身体沾满精液的光景，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => false]], [])']
[layopt layer=13 page=fore visible=false]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6665.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_03a", 154)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈啊……哈啊……小游，舒服吗……？」
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈啊……哈啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1465.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 155)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……抱歉，里面……」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……抱歉，里面"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6666.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 156)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不……没关系。做的时候，就一直想要你在里面射出来的……」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「不……没关系。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1466.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 157)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……可，可以吗？」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……可，可以吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6667.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 158)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 159)']
[cm]
　如果有了孩子，那就真的是要穿上正装去拜访凑的双亲了，虽然中间还有曲折……
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="如果有了孩子，那就真的是要穿"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 160)']
[cm]
　不，这是我已经做出的觉悟。而且凑也允许了，完全没有问题……呃，是不是太乐观向上了。
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="不，这是我已经做出的觉悟。而"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6668.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 161)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「如果太在意这种事情寿命可是会变短的哦？一秒也是浪费啊」
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「如果太在意这种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1467.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 162)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……谢谢你，凑」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……谢谢你，凑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6669.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 163)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……啊哈哈，不用担心。啊……流出来了……」
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……啊哈哈，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 164)']
[cm]
　灌满了凑的里面的我的精液，慢慢溢了出来……我拿来纸巾，想要擦掉。
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="灌满了凑的里面的我的精液，慢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6670.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 165)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「自，自己能办到的……不用给我擦，好难为情」
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「自，自己能办到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1468.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 166)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，但是如果凑来的话就来不及了」
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，但是如果凑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6671.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 167)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呃……小游，是不是太高兴了……？啊啊，已经不能嫁人了……虽然已经嫁了……」
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呃……小游，是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 168)']
[cm]
　在我擦拭凑的时候，身体一抖一抖地颤动着……似乎是非常舒服。
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="在我擦拭凑的时候，身体一抖一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg21d.png"], "render" => true]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg21d.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6672.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_03a", 169)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……小游，是不是变大了？难道说是刚才的……？」
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……小游，是不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1469.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 170)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱，抱歉……我居然在做这么H的事情，我只是这么想了」
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「抱，抱歉……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6673.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 171)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……夜还很长哦？」
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……夜还很长哦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1470.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 172)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶……凑，凑？」
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶……凑，凑？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 173)']
[cm]
　我明白了她想要说什么。既然我还精神，就想一直把我榨到站不起来为止……也不是没有过这种过激的事情。
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="我明白了她想要说什么。既然我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6674.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 174)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「就算小游不想做，我就在上面。疼痛缓解了以后，我有些精神了」
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「就算小游不想做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1471.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 175)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃，嗯……」
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃，嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6675.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 176)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「如果小游想做，我随便什么姿势都可以。喂喂」
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「如果小游想做，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 177)']
[cm]
　真的是敌不过凑啊……看来将来，我就会被她操控于股掌之间了。
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="真的是敌不过凑啊……看来将来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1472.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 178)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那……四，四脚趴着吧」
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那……四，四脚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6676.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 179)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哇……小游露出本性了。好有男子汉气概啊」
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哇……小游露出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 180)']
[cm]
　果然让她四脚趴着就有这种说法吗……因为从后面进去更方便，只是这个理由而已。
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="果然让她四脚趴着就有这种说法"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 181)']
[cm]
　……进去更方便什么的，我刚夺去人的处女就想着这种事情。脑子里除了H还有啥啊……
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="……进去更方便什么的，我刚夺"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6677.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 182)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……那个，这很难为情啊。已经看光了吧？」
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……那个，这很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 183)']
[cm]
　凑四脚趴在被褥上，已经准备就绪……这样下去身体会变冷着凉，不应该让她等太久。
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="凑四脚趴在被褥上，已经准备就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min16a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min16a.png"])']
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1473.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_03a", 184)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我来了……凑。呃……」
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我来了……凑。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6678.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 185)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……还要再上面一点……嗯，这里……啊，哈啊……！」
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……还要再上面"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 186)']
[cm]
　抓着凑柔软的屁股，腰挺向前一口气进到了深处……比第一次顺滑，所以到了更加深处的地方。
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="抓着凑柔软的屁股，腰挺向前一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1474.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 187)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……好，好紧……凑，再放……放松一些……」
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……好，好紧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 188)']
[cm]
　缠得简直是要把根部的血止住一样，我不由得就说出了示弱的话……为什么这么舒服呢。
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="缠得简直是要把根部的血止住一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6679.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 189)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「就，就算你这么说……已经放松不下来了……咕，啊唔……」
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「就，就算你这么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 190)']
[cm]
　尽力地把腰抽回，凑敏感地反应发出了声音……不好，这样来个3回估计就到终点了。
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="尽力地把腰抽回，凑敏感地反应"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 191)']
[cm]
　总之先得忍住。动起来方便是因为这姿势方便……只能尽量不要太在意……
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="总之先得忍住。动起来方便是因"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1475.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 192)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「咕……嗯……啊……」
*__tsuki_read_192
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「咕……嗯……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6680.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 193)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……嗯……难为情啊……屁股，有没看……？」
*__tsuki_read_193
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……嗯……难"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 194)']
[cm]
　确实……菊花就在阴裂附近。但是我已经连这都无法注意，被爱液润湿的腔壁包住的肉棒在快感中喘息着。
*__tsuki_read_194
[eval exp="global.QReader.arm()"]
[p page="确实……菊花就在阴裂附近。但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1476.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 195)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……啊……射，射了……」
*__tsuki_read_195
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……啊……射"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6681.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 196)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼……不，不行……还不能射。太快了，小游……」
*__tsuki_read_196
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼……不，不行"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1477.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 197)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「就，就算你这么说……唔……呃……」
*__tsuki_read_197
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「就，就算你这么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 198)']
[cm]
　太过舒服已经是舒服到想哭了……肉棒每次脉动的时候，都必须停下来挺住。
*__tsuki_read_198
[eval exp="global.QReader.arm()"]
[p page="太过舒服已经是舒服到想哭了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 199)']
[cm]
　但是，这样的话凑就不会舒服了吧。只能做好射的觉悟，连续动而已。
*__tsuki_read_199
[eval exp="global.QReader.arm()"]
[p page="但是，这样的话凑就不会舒服了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min16b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min16b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6682.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 200)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊……啊嗯……啊……小游……好舒服……就这样动……啊」
*__tsuki_read_200
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊……啊嗯……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 201)']
[cm]
　粘膜互相擦动，发出咕嘟咕嘟的水声。凑圆圆的臀部撞到我的腰，发出啪啪啪的水声。
*__tsuki_read_201
[eval exp="global.QReader.arm()"]
[p page="粘膜互相擦动，发出咕嘟咕嘟的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 202)']
[cm]
　品味着要融化内心的灼热快感，我边忍边动……做爱就是忍耐，我相当认真地考虑着。
*__tsuki_read_202
[eval exp="global.QReader.arm()"]
[p page="品味着要融化内心的灼热快感，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6683.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 203)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈……咕……嗯……深处……碰到了，小游的……呼嗯……」
*__tsuki_read_203
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈……咕……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 204)']
[cm]
　几次穿过深处都湿润了的肉壁，缠紧的感觉略有些减弱……在预想的紧度下，我有了一边动腰一边说话的余力。
*__tsuki_read_204
[eval exp="global.QReader.arm()"]
[p page="几次穿过深处都湿润了的肉壁，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1478.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 205)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑……没事吧？疼吗……？」
*__tsuki_read_205
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑……没事吧？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6684.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 206)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……嗯，没事……呼啊……！」
*__tsuki_read_206
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……嗯，没事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 207)']
[cm]
　我动着腰，身体向前倒去伸出手，揉起凑抖动着的乳房。
*__tsuki_read_207
[eval exp="global.QReader.arm()"]
[p page="我动着腰，身体向前倒去伸出手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6685.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 208)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈啊……嗯……小游，好厉害……再抱紧点……抱紧我……」
*__tsuki_read_208
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈啊……嗯……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1479.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 209)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「明，明明我做得这么激烈……没事吗……？」
*__tsuki_read_209
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「明，明明我做得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 210)']
[cm]
　我膝盖用力，像是要抱紧两边乳房一样缠住凑，玩弄着乳头突着腰……传达到手上的肉感，让快感更加强烈。
*__tsuki_read_210
[eval exp="global.QReader.arm()"]
[p page="我膝盖用力，像是要抱紧两边乳"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6686.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 211)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈……要，去了……小游，你要去了吗……」
*__tsuki_read_211
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈……要，去了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1480.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 212)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……我也……我也，已经……」
*__tsuki_read_212
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……我也……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 213)']
[cm]
　在专注揉摸完乳房后，我像是按摩凑的腰一样抚摸了上去，尽可能快的动起了腰。
*__tsuki_read_213
[eval exp="global.QReader.arm()"]
[p page="在专注揉摸完乳房后，我像是按"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6687.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 214)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，啊嗯……哈啊啊啊……嗯啊啊啊啊……！」
*__tsuki_read_214
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊，啊嗯……哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1481.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 215)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……呃，去了……啊！」
*__tsuki_read_215
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……呃，去了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min16c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min16c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_03a", 216)']
[cm]
　最后把腰推向颤抖着的凑的屁股，辛苦地抽回……然后，我的肉棒抖动着，放出了大量的乳白色液体。
*__tsuki_read_216
[eval exp="global.QReader.arm()"]
[p page="最后把腰推向颤抖着的凑的屁股"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6688.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 217)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯唔……嗯，嗯嗯……又，又来了……厉害……」
*__tsuki_read_217
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯唔……嗯，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 218)']
[cm]
　凑弓起身体颤抖着，身体接住我的射精。她泛出红潮的皮肤上，粘稠的精液慢慢流了下来。
*__tsuki_read_218
[eval exp="global.QReader.arm()"]
[p page="凑弓起身体颤抖着，身体接住我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 219)']
[cm]
　第二次的射精，果然比第一次要消耗更多的体力……回过神来，我已经浑身都是汗了。
*__tsuki_read_219
[eval exp="global.QReader.arm()"]
[p page="第二次的射精，果然比第一次要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1482.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 220)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈啊……哈啊……好厉害……呃……」
*__tsuki_read_220
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈啊……哈啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6689.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 221)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……还在出来啊……小游的……」
*__tsuki_read_221
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……还在出来啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_03a", 222)']
[cm]
　凑知道身体被浇满精液，一副恍惚的样子往背上伸出手，擦下一块沾上的精液。
*__tsuki_read_222
[eval exp="global.QReader.arm()"]
[p page="凑知道身体被浇满精液，一副恍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6690.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 223)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……味道好厉害……小游，果然还这么精神……」
*__tsuki_read_223
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……味道好厉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min16d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min16d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1483.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 224)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我已经极限了……凑里面，太过舒服了。要忍着实在是辛苦」
*__tsuki_read_224
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我已经极限了…"]
[eval exp="global.QReader.after()"]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6691.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 225)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「原来这么厉害吗……小游忍着的样子，好想看……」
*__tsuki_read_225
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「原来这么厉害吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1484.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 226)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊哈哈……估计是很丢脸的，不会给你看的」
*__tsuki_read_226
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊哈哈……估计"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6692.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 227)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「和我做的时候，小游就这样……似乎赢了的感觉……哎嘿嘿」
*__tsuki_read_227
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「和我做的时候，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1485.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 228)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……凑好厉害」
*__tsuki_read_228
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……凑好厉害"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6693.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 229)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……下回小游你赢可以啊……？今天射了两回……下一次，我来……」
*__tsuki_read_229
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……下回小游你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1486.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 230)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「话说回来……太好了。凑，刚才你也高潮了」
*__tsuki_read_230
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「话说回来……太"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6694.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 231)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……被你弄高潮了。我似乎是喜欢做得激烈的那种……」
*__tsuki_read_231
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……被你弄高"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6695.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 232)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「想要被小游你很厉害地搞……如果我这么说，你会笑吗？」
*__tsuki_read_232
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「想要被小游你很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1487.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 233)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不会……能让凑舒服的事情，我什么都愿意做」
*__tsuki_read_233
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不会……能让凑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6696.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 234)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这之后要做许多，一起适应吧……小游，好喜欢」
*__tsuki_read_234
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这之后要做许多"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1488.ogg")']
[eval exp='global.QReader.unit("本編/y11_03a", 235)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也喜欢你，凑……」
*__tsuki_read_235
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我也喜欢你，凑"]
[eval exp="global.QReader.after()"]
[qlie tag="savefilter" arg="0"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg21d.png"], "render" => true]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg21d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_03a", 236)']
[cm]
　舒适的疲劳感，以及更为强烈的充足感，我们在甜言蜜语中接吻。
*__tsuki_read_236
[eval exp="global.QReader.arm()"]
[p page="舒适的疲劳感，以及更为强烈的"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se799.ogg" buf="1" loop="true"]
[eval exp='global.QReader.unit("本編/y11_03a", 237)']
[cm]
　那之后我们一起洗了澡。虽然面积连樱公馆的浴室的十分之一都不到，但对这个身体能够互相接触的空间，我们感到很舒心。
*__tsuki_read_237
[eval exp="global.QReader.arm()"]
[p page="那之后我们一起洗了澡。虽然面"]
[eval exp="global.QReader.after()"]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "900", "file" => "motion/僔儍僢僞ー廲", "rep0" => "bg/EC02"], "render" => false]], [%["fade" => "cut", "wait" => "click:2000"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/y11_04a.ks" target="*MAIN"]
