; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/y11_06a", 0)']
[scenetitle arg="\"浴室水汽中的妖艳身姿\"|\"11月中旬\""]
[eval exp='global.SceneName = "浴室水汽中的妖艳身姿"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/y11_06a")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/y11_06a"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/y11_07a.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg21c.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg21c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm41.ogg"]
[eval exp='global.QReader.unit("本編/y11_06a", 0)']
[cm]
　我先让凑进去，然后开始脱衣服……因为浴室的换衣间只能容下一个人。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="我先让凑进去，然后开始脱衣服"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6778.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 1)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「小游——还没好吗？要感冒了——」
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「小游——还没好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1543.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 2)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「已经准备好了……那个，毛巾是卷着比较好吗？」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「已经准备好了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6779.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 3)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……反正马上就拿走的，随便啦」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……反正马上就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 4)']
[cm]
　随便啦？这么说来……是要马上拿走的。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="随便啦？这么说来……是要马上"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se854.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/y11_06a", 5)']
[cm]
　真是，已经不是需要害羞的关系了……我转过念头的同时，还是挡着前面进到了洗澡间。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="真是，已经不是需要害羞的关系"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopse buf="1"]
[playbgm storage="data1/音楽/bgm42.ogg"]
[qlie tag="savefilter" arg="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min17a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00", "wait" => "click:500"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min17a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_06a", 6)']
[cm]
　二人互相洗背，泡入浴缸……然后。我名副其实被凑抓住了。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="二人互相洗背，泡入浴缸……然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1544.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 7)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……虽然很高兴，但是也很不安啊。不知道做这种事情好不好？」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……虽然很高兴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6780.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 8)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊——到这时候还逞强。明明刚才开始洗的时候，就变得这么大了」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊——到这时候"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6781.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 9)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这孩子这么诚实，小游却一点都不够坦诚啊。啊，这老公很让人头疼啊」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这孩子这么诚实"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 10)']
[cm]
　凑向我的那个搭话……然后没有得到回答的同时，用指尖戳了它。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="凑向我的那个搭话……然后没有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1545.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 11)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呀啊……」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呀啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6782.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 12)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哇，小游的声音好可爱……这就戳到你的穴道了？我戳戳」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哇，小游的声音"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1546.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 13)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃……这，这附近有些……啊，唔……」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃……这，这附"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 14)']
[cm]
　用剪过指甲的手指，抚摸着里面筋的部分……每当这个时候快感涌来，我坐在洗澡用的椅子上向后仰着。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="用剪过指甲的手指，抚摸着里面"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 15)']
[cm]
　虽然刚才自己洗过，那里很干净……但在明亮的地方给别人看还是难为情啊。
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="虽然刚才自己洗过，那里很干净"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6783.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 16)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这个昨天，进到我那里了吧……不敢相信。这么大的一个……」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这个昨天，进到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1547.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 17)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「你，你再这么说……那个……呃……」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「你，你再这么说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6784.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 18)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……虽然最初觉得样子很奇怪，这么看还是很可爱的啊。好孩子好孩子……」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……虽然最初觉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 19)']
[cm]
　凑很怜爱的样子摸着我的那个……虽然很H，但却是很可爱的动作。
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="凑很怜爱的样子摸着我的那个…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 20)']
[cm]
　这么一来就忘了工作的劳累。我也不得不承认自己喜欢上了这种行为了。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="这么一来就忘了工作的劳累。我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6785.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 21)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那，我用嘴给你做了。你可以先射一回哦……啊呜」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「那，我用嘴给你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min17b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min17b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.unit("本編/y11_06a", 22)']
[cm]
　凑张开大口把我的那个含进嘴里。果然，因为太粗全部进去有些辛苦。
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="凑张开大口把我的那个含进嘴里"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6786.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 23)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯姆……啊呜。啾……啾噗……啾，嗯呜……呼……啊」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯姆……啊呜。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6787.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 24)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……小游，舒服吗？」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……小游，舒服"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1548.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 25)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……抱，抱歉。太过舒服了，沉浸其中了……」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……抱，抱歉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6788.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 26)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……既然舒服就好，没什么。我舔……已经流出淫水了……」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……既然舒服"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 27)']
[cm]
　给凑洗身体的时候，我就已经相当兴奋了……所以凑说要给我做的时候，感激之情无以言表。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="给凑洗身体的时候，我就已经相"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1549.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 28)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃……嗯……嗯……变得熟练了啊，凑……已经快要射了……」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃……嗯……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6789.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 29)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾……啾……这就……？小游，是不是太快了？」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾……啾……这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1550.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 30)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是不是该再忍一会呢……呃啊……！」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「是不是该再忍一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 31)']
[cm]
　凑因为我的哭叫，爱抚的手缓了下来，然后再次张大嘴，把我的那个一半吞了进去。然后，手撑着地板，慢慢地上下移动自己的下巴。
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="凑因为我的哭叫，爱抚的手缓了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6790.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 32)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼……嗯，咕……啾。啾呼……呼唔唔……嗯唔……啾呼……」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼……嗯，咕…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 33)']
[cm]
　生暖的口内，粘膜紧紧地贴着我敏感的地方……凑嘴边滴下唾液，执着于深喉口交之中。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="生暖的口内，粘膜紧紧地贴着我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6791.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 34)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯咕……呼唔。嗯咕……嗯唔……呼啊。下巴累了……」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯咕……呼唔。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 35)']
[cm]
　被放开的时候我差点就射了，努力忍着停了下来……但是，凑的手不让我休息，从根一直捏到头一直在撸。
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="被放开的时候我差点就射了，努"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1551.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 36)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……啊啊……要，射了……真的要射了……」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……啊啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6792.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 37)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……射出来吧。忍了这么久，真是好孩子……啊呜……啾……」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……射出来吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 38)']
[cm]
　一边撸着硬邦邦翘起的肉棒，一边吸吮着前端，一边爱抚舔舐……这波状的快乐，终于让抑制射精的意志屈服了。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="一边撸着硬邦邦翘起的肉棒，一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1552.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 39)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔……啊啊……咕……哇啊……！」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「唔……啊啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min17c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min17c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6793.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 40)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊……」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 41)']
[cm]
　热东西从下半身冲出，猛地从肉棒前端喷吐出来。凑张大原本眯着的眼睛，凝视着这个瞬間。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="热东西从下半身冲出，猛地从肉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6794.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 42)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「出来了……好厉害，一跳一跳地……呀……」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「出来了……好厉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1553.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 43)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃……哈啊，哈啊……」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃……哈啊，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 44)']
[cm]
　像是对凑说的话作出了反应，沉静下来的我的肉棒忽然又流出精液。就像凑说的那样一跳一跳的，然后终于停止了跳动。
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="像是对凑说的话作出了反应，沉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6795.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 45)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……幸好是在浴室里，果然没用嘴接住就全部飞出去了」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……幸好是在浴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1554.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 46)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊哈哈……一直，谢谢你了……」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊哈哈……一直"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 47)']
[cm]
　感受无力感的同时，慰劳凑一直以来的付出。有很多次直接就颜射了，也有几次凑见到要射的瞬间用嘴接住了。
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="感受无力感的同时，慰劳凑一直"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6796.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 48)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……接下来就用嘴接吧。还会射出来的吧，这个」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……接下来就用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1555.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 49)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「马，马上再来一发是不太可能的……要稍微休息一会……」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「马，马上再来一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6797.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 50)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「是这样吗……这还是大着啊。射了一次以后，难道一时半会是不行了吗」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「是这样吗……这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 51)']
[cm]
　……倒是没有什么不行，但这样好吗。抱歉，这东西上面都是精液还让你舔。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="……倒是没有什么不行，但这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 52)']
[cm]
　因为是在浴室里做的，所以先洗洗干净吧……这主意怎么样。有这点时间，我也能恢复了……就在我想这么说时候。
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="因为是在浴室里做的，所以先洗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6798.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 53)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……算了。等着太麻烦」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……算了。等着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min17d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min17d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6799.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 54)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼……啊呜。嗯……嗯姆姆。啾……啾噗……」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼……啊呜。嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1556.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 55)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑，凑……太快了……让我稍微考虑一下……嗯啊……」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑，凑……太快"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 56)']
[cm]
　被精液润湿的我的那个，被再次含进了凑的嘴里。怎么想都不是那么容易习惯的味道……她似乎完全不介意。
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="被精液润湿的我的那个，被再次"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6800.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 57)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼嗯嗯……嗯嗯唔。啾……咕……」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼嗯嗯……嗯嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 58)']
[cm]
　喉咙发出声响，唾液和精液一起吞了下去……没关系吧。
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="喉咙发出声响，唾液和精液一起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 59)']
[cm]
　但是还没等我担心，凑只是一瞬皱了皱眉，口中的爱抚完全没有中断下来。
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="但是还没等我担心，凑只是一瞬"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6801.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 60)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「说不出来的味道……但如果这都喝不下去的话，爱情就令人怀疑啦。啊姆……」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「说不出来的味道"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1557.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 61)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「咕……呀，不要啊，你的心意我很感激，但吐出来……我觉得，也可以……」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「咕……呀，不要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 62)']
[cm]
　凑头不动，舔着口腔中的肉棒的快感让人窒息。她的爱是毫无疑问的。
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="凑头不动，舔着口腔中的肉棒的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6802.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 63)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唔……嗯……咕……咳，咳咳……戳到了喉咙了……」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唔……嗯……咕"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1558.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 64)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱，抱歉……已经够干净了，差不多……」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「抱，抱歉……已"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 65)']
[cm]
　虽然是非常舒服，总是让她用嘴做实在是不太合适……我开始这么想。只不过，更坦白说，我现在就想进到凑的里面。
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="虽然是非常舒服，总是让她用嘴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6803.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 66)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……做得稍微有些不够，所以要做到最后……阿姆。啾……啾噗……啾噗……」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……做得稍微有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 67)']
[cm]
　凑的嘴里，我的东西再次进出着。有时牙齿会碰到让我颤一下，但只是插抽就让我足够舒服了。
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="凑的嘴里，我的东西再次进出着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1559.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 68)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……凑，凑……已经……已经忍不住了……额」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……凑，凑…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 69)']
[cm]
　我用手碰上凑的肩膀向她控诉道。凑点点头，握住我的肉棒的根部，开始了最后的加速。
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="我用手碰上凑的肩膀向她控诉道"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6804.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 70)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼姆……嗯姆。啾，啾噗……啾呜……嗯……啾噗……啾噗……」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼姆……嗯姆。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 71)']
[cm]
　凑的嘴每次抽吸收拢的瞬间，都突破着快乐的临界点……然后就在一次次的冲击下，这个瞬间到来了。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="凑的嘴每次抽吸收拢的瞬间，都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1560.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 72)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「去……去了……！」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「去……去了……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [], [%["wait" => "click:300"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min17e.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min17e.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.unit("本編/y11_06a", 73)']
[cm]
　被快感麻痹，被湿润的粘膜毫无余地地爱抚这的肉棒前端，迸发出了灼热的精液。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="被快感麻痹，被湿润的粘膜毫无"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6805.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 74)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「…………」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 75)']
[cm]
　凑什么都没说，接住了我的射精……虽然有些难过的样子，但看起来并没有被吓到。
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="凑什么都没说，接住了我的射精"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1561.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 76)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……凑……没事吧……？」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……凑……没事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6806.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 77)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「恩恩……嗯咕……」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「恩恩……嗯咕…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 78)']
[cm]
　刚才才喝下去，现在的也全部……凑的喉咙动了几次，看出来她还是咽下去了。
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="刚才才喝下去，现在的也全部…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6807.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 79)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……啾咻」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……啾咻」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1562.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 80)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……呃，啊……」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……呃，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 81)']
[cm]
　凑像是要把最后一滴抽干一样极力吸吮……这个瞬间，就像是把全身的力量抽干一样的，战栗的快感扩散开来。
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="凑像是要把最后一滴抽干一样极"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 82)']
[cm]
　就像是眼前白色火花散开一般的快感……看来我的身上还有很多我不知道的事情。
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="就像是眼前白色火花散开一般的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 83)']
[cm]
　而这些全被凑抽吸了出来……男女的行为，真的很深奥。
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="而这些全被凑抽吸了出来……男"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1563.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 84)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢，凑……现在还有精神吗？」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「谢谢，凑……现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6808.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 85)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……嗯……」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 86)']
[cm]
　凑点头的同时，已经射了两次的我的东西重获新生，再次开始变硬……。
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="凑点头的同时，已经射了两次的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 87)']
[cm]
　难道说我和凑，都是精力旺盛的类型……还是说，是因为年轻呢。
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="难道说我和凑，都是精力旺盛的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_07:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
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
[msgshow]
[eval exp='global.QReader.unit("本編/y11_06a", 88)']
[cm]
　一起在浴室里，经过多少时间了呢……让她用嘴做的时间，是不是已经超过15分钟了呢。
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="一起在浴室里，经过多少时间了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 89)']
[cm]
　用什么姿势好呢……这么想的时候，不自觉得就让凑用手撑住浴缸，让她屁股朝向我了。
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="用什么姿势好呢……这么想的时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1564.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 90)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑，腿再张开一点……啊……」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑，腿再张开一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 91)']
[cm]
　腿才张开一点，就有爱液啪嗒啪嗒掉了下来……凑也注意到了，有点难为情地朝这里瞄来。
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="腿才张开一点，就有爱液啪嗒啪"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6809.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 92)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……因为小游的声音太可爱了。你要负……责任哦……」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……因为小游的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 93)']
[cm]
　如果说对这负责……对了，想都不用想。我变得更加硬的那个，对准了已经湿润的凑的阴裂。
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="如果说对这负责……对了，想都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1565.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 94)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 95)']
[cm]
　咻，卑劣的动作下，肉棒滑动，碰到了上面的小穴。
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="咻，卑劣的动作下，肉棒滑动，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6810.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 96)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，喂……啊，哪里不是……」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊，喂……啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1566.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 97)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱歉，滑了一下……但是，总觉得是能进去的样子」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「抱歉，滑了一下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6811.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 98)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊啊啊……要，要是真的想进去我也不阻止你……」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊啊啊……要，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6812.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 99)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，果然还是不行。不行不行不行……这真的不行……」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊，果然还是不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 100)']
[cm]
　进那里去吗……虽然一瞬有些被诱惑，但要挑战那里还是有些早。在我常识中，菊花不是性交使用的部分。
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="进那里去吗……虽然一瞬有些被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 101)']
[cm]
　……但是，好可爱的屁股。很认真地这么想着，我用手指张开腔口，这次为了不插歪用手把住肉棒。
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="……但是，好可爱的屁股。很认"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1567.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 102)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「要进去了哦……凑。放松……」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「要进去了哦……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6813.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 103)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呃，嗯……啊……啊」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呃，嗯……啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min18a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min18a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_06a", 104)']
[cm]
　手放上凑的小蛮腰，一口气把它拉过来的同时，我的肉棒压入了凑里面的最深处。
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="手放上凑的小蛮腰，一口气把它"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6814.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 105)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈啊……啊……进，进来了……小游的……啊」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈啊……啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1568.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 106)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「额……果，果然缠得好紧……好厉害……」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「额……果，果然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 107)']
[cm]
　最初进来的时候有些紧张吗，一阵阵缠得我简直发疼……舒服得我一动不敢动。
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="最初进来的时候有些紧张吗，一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6815.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 108)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……肚子里面，碰到了……小游，对进来已经很熟练了啊」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……肚子里面，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1569.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 109)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「确实里面顶到了……刚好到那个地方……」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「确实里面顶到了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 110)']
[cm]
　这就是凑的子宮吗……比起昨天更有肌肤之亲的密着感，我的骨盆和凑的屁股压紧到要弯曲的程度。
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="这就是凑的子宮吗……比起昨天"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6816.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 111)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「疼，疼的同时也很爽……真是舒服……」
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「疼，疼的同时也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1570.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 112)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……我也是，凑。我开始动了哦……」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……我也是，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 113)']
[cm]
　把手放上凑漂亮的屁股，慢慢地抽回腰。腔内十分湿润，拔出的肉棒露出的部分有沾湿的爱液闪闪发亮。
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="把手放上凑漂亮的屁股，慢慢地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6817.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 114)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「咕……嗯……嗯……嗯，嗯……嗯……」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「咕……嗯……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 115)']
[cm]
　抽回腰，然后进去。压上腰推向最深处的时候，凑漏出含糊的声音。
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="抽回腰，然后进去。压上腰推向"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 116)']
[cm]
　虽然本来是想再多感受一点……但一旦加速，我估计就马上射出来的。肉襞缠绕着男性器的敏感的部分，持续着让人无法忍受的刺激。
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="虽然本来是想再多感受一点……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6818.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 117)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「怎么办……太舒服了……」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「怎么办……太舒"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1571.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 118)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「太好了……我本来还有点担心，会不会还有点疼什么的」
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「太好了……我本"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 119)']
[cm]
　昨天让凑高潮了一次……今天想再来一次。
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="昨天让凑高潮了一次……今天想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 120)']
[cm]
　我射了两次，凑也……女孩子一次能高潮几次呢。虽然我寡闻不知，但如果也能高潮很多次的话……
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="我射了两次，凑也……女孩子一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6819.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 121)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈，啊啊……再快一点……我，完全……没事……哈，刚才……刚才的地方，舒服……」
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈，啊啊……再"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 122)']
[cm]
　凑里面的肚子的部分……摩擦着肉棒的里筋不平滑的地方。那里似乎是敏感点。瞄准那个点，腰的移动加上了轻重缓急。
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="凑里面的肚子的部分……摩擦着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6820.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 123)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊啊……啊……不行……要，要去了……咕……」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊啊……啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 124)']
[cm]
　凑喘着气身体后仰，极力忍耐着……不知道怎么样了。我抚摸她的腰，缓下动作问了过去。
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="凑喘着气身体后仰，极力忍耐着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 125)']
[cm]
　……虽然这么说，浴室里持续着腰撞击的啪啪声，回响着湿润的肉发出的淫靡的水声……如果这么舒服的话，根本停不下来。
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="……虽然这么说，浴室里持续着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1572.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 126)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「凑……怎么了？刚才，明明差一点高潮了……」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「凑……怎么了？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6821.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 127)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯，咕……明明，说小游射得太早……我才3分钟就要高潮……呃，啊啊……」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯，咕……明明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 128)']
[cm]
　凑现在也是在高潮的临界点和我说话……我即使如此也没无情地持续着运动。
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="凑现在也是在高潮的临界点和我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1573.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 129)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……你不忍着高潮的话我会更高兴的……那，这样怎样……？」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……你不忍着高"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6822.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 130)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「即使，你这么说……哈……咕……你，你真的好过分啊……啊，哈啊……！」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「即使，你这么说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 131)']
[cm]
　我知道进到凑的里面的时候摸胸会让她舒服……我伸出手，一边揉着乳房一边戳着乳头，尽可能地加着速。
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="我知道进到凑的里面的时候摸胸"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1574.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 132)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「高潮几次都没关系哦……凑……」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「高潮几次都没关"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6823.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 133)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊呜……嗯……啊，啊……舒服……舒服，小游……」
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊呜……嗯……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 134)']
[cm]
　我身体倒下亲着凑的背，集中得动着腰。手指深陷凑白色的双臀，一心持续着活塞运动……
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="我身体倒下亲着凑的背，集中得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6824.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 135)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼……啊……哈哈……啊啊……！」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼……啊……哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min18a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min18a.png"])']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1575.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_06a", 136)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃……」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呃……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 137)']
[cm]
　凑身体后仰，发出忍不住的声音。这个瞬间，进入深处的东西从根部到尖端，从所未有的腔压缠绕上来。
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="凑身体后仰，发出忍不住的声音"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 138)']
[cm]
　就像是催促着射精一般，感觉想要被吸进去一样……极力忍耐的同时，筋肉弛缓把我的半身解放了。
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="就像是催促着射精一般，感觉想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6825.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 139)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……高，高潮了……途中还是逞强，忍耐着……」
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……高，高潮了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1576.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 140)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「对了……好厉害啊，凑。居然这么能忍……」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「对了……好厉害"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 141)']
[cm]
　是我赢了……如果这么说了，凑会更加不服气的吧。交换爱意的时候，如果不能把该说的说出口就没有意义。
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="是我赢了……如果这么说了，凑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6826.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 142)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这样子的话，看来还会高潮更多次……会比小游更多的……」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这样子的话，看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 143)']
[cm]
　如果用次数来当作评判依据……数一下的话，我已经被她的手弄射了10次以上。
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="如果用次数来当作评判依据……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 144)']
[cm]
　……这才第二次，看来要追上还远。必须继续努力才行。
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="……这才第二次，看来要追上还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1577.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 145)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……差不多，可以动起来了吗？」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……差不多，可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6827.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 146)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯，嗯……慢点。才刚高潮过很……唔，又到那么深的地方……」
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯，嗯……慢点"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 147)']
[cm]
　是不是稍微回过劲来了……嗯，努力试试看能让她高潮几次吧。我这么想着，手放上凑的腰继续着抽动。
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="是不是稍微回过劲来了……嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min18a.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$00", "wait" => "click:500"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min18a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6828.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 148)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，那个……又，又要去了……不行不行，真的不行……」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊，那个……又"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 149)']
[cm]
　凑五分钟就到了快高潮的状态了，而我也是反复于将射不射的状态……虽然很舒服，但是腰差不多……
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="凑五分钟就到了快高潮的状态了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6829.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 150)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼，要，要去了……等等等等……这次要是再去就……就……」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼，要，要去了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1578.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 151)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这下……差不多是第4次了吧……」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这下……差不多"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min18b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min18b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6830.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 152)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……哈啊啊……啊……要，要去了……！」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……哈啊啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min18a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min18a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.unit("本編/y11_06a", 153)']
[cm]
　凑的里面突然收紧……我停下了运动，抚摸着她的腰，等她慢慢冷静下来。
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="凑的里面突然收紧……我停下了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 154)']
[cm]
　每到达一次绝顶都用了不少体力……我差不多也快了。得让凑坚持5分钟以上才行……
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="每到达一次绝顶都用了不少体力"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6831.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 155)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈啊，哈啊……差不多要变奇怪了……H居然这么厉害啊……」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈啊，哈啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1579.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 156)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……虽然一直继续这样我也不会厌倦……不过，也差不多是要一起的时候」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……虽然一直"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6832.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 157)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唔……哇，我去得太多了……虽然是知道的，但完全忍不住……」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唔……哇，我去"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1580.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 158)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果你再忍一会，我应该也能去了。好，开始咯……」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「如果你再忍一会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6833.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 159)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「小，小游……啊嗯，难道变成体育系……的了……，咕……唔……」
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「小，小游……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 160)']
[cm]
　为了不被突然冲击来的快感冲垮，我慎重地开始缓慢运动。肉棒一挺一挺地到达最深的地方，保持龟头在里面来回抽动。
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="为了不被突然冲击来的快感冲垮"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6834.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 161)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「咕……那，那个……这个，还是很舒服的……啊，哈……呃！」
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「咕……那，那个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 162)']
[cm]
　凑的敏感的部分，无意就碰到了……瞄准这里的话，凑刚才就真的已经去了。
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="凑的敏感的部分，无意就碰到了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6835.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 163)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊……唔，咕……去了……不行不行，我还不能去……呃，哈啊……！」
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊……唔，咕…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 164)']
[cm]
　不断摇动着头，凑极力忍耐着我的突刺……托这个福，我也开始有要射精的感觉了。
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="不断摇动着头，凑极力忍耐着我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1581.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 165)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我再过一会就射了……加油，凑」
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我再过一会就射"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6836.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 166)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呜……一只羊，两只羊……哈啊……咕……一，一只羊……啊啊……」
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呜……一只羊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 167)']
[cm]
　连数到第三只都不行吗……好可爱。让我不禁有些施虐的变态心理了……不太好的倾向。
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="连数到第三只都不行吗……好可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6837.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 168)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「已经……已经可以了吧……我，已经很努力了吧……唔，啊……咕……要，要去了……」
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「已经……已经可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 169)']
[cm]
　一震，一震凑的里面开始断续地收缩。不断穿过里面，快感一下子冲过堤坝漫延上来。
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="一震，一震凑的里面开始断续地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 170)']
[cm]
　肉棒被麻痹，完全不听使唤……想忍住射精的意志，被乳白的冲动带走。
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="肉棒被麻痹，完全不听使唤……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1582.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 171)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……我也……我也射了，凑……！」
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……我也……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6838.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 172)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼啊，啊……呜，已经……已经不行了……！」
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼啊，啊……呜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [], [%["wait" => "click:300"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min18c.png"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["file" => "effect/フラッシュH"], "render" => false]], [%["fade" => "cut"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min18c.png"])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1583.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 173)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「咕……！」
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「咕……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => false]], [])']
[layopt layer=13 page=fore visible=false]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6839.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_06a", 174)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「咕哈……啊啊……」
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「咕哈……啊啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 175)']
[cm]
　二人身体同时震颤，到达绝顶。我在第一次脉动后抽回腰，把肉棒抵着有些发红的屁股……在那里开始射精。
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="二人身体同时震颤，到达绝顶。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6840.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 176)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈，哈……射出了好多……小游的……」
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈，哈……射出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 177)']
[cm]
　在和凑结合的这半刻期间，似乎又生成了不少精液……本能是说不了谎的。
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="在和凑结合的这半刻期间，似乎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1584.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 178)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……谢谢你，忍了这么久。让你高潮了那么多次不好意思了」
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……谢谢你，忍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6841.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 179)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……没什么需要……道歉的……嗯，已经不行了……」
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……没什么需要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 180)']
[cm]
　看起来长时间保持一个姿势是太累了……我带着慰劳她的心情，爱抚着她的屁股。
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="看起来长时间保持一个姿势是太"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 181)']
[cm]
　……不，不是屁股，一般这是腰吧。都已经干完了还这样，我果然是不知收手……
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="……不，不是屁股，一般这是腰"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min18d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min18d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6842.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 182)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……总觉得是完全输了……被小游全部都赢走了……」
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……总觉得是完"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1585.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 183)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈哈……没这回事。我是赢不了凑的」
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈哈……没这回"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6843.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 184)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呃……你这语气总感觉是安慰我让人不太舒服……」
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呃……你这语气"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6844.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 185)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「明明在我给你做的时候，小游是那么可爱……」
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「明明在我给你做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 186)']
[cm]
　在公馆的时候我被爱抚，被凑的口和手不知道弄射多少次……因为这个有时也会精疲力尽，现在想起来还是恍如昨日。
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="在公馆的时候我被爱抚，被凑的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_06a", 187)']
[cm]
　……H完了名符其实地累得像剥一层皮。啊啊，我脑子不行了……早上必须得转换过来才是。
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="……H完了名符其实地累得像剥"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6845.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 188)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……我绝对要卷土重来。这么一直输下去我就不是我了……咕，没力气了」
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……我绝对要卷"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1586.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 189)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊哈哈……这么看来，我们像是刚打了一仗似的」
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊哈哈……这么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6846.ogg")']
[eval exp='global.QReader.unit("本編/y11_06a", 190)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「每天都是决斗啊，真的。男和女，赌上自己的荣誉的……哈，好舒服。今晚看来能睡个好觉」
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「每天都是决斗啊"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se650.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_07:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="savefilter" arg="0"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30h.png"], "render" => true]], [%["fade" => "rule:500:wipe_07:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30h.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_06a", 191)']
[cm]
　如果这是最终结论，也没什么问题……总之我想先放洗澡水，把凑的身体弄干净再说。
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="如果这是最终结论，也没什么问"]
[eval exp="global.QReader.after()"]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "900", "file" => "motion/僔儍僢僞ー廲", "rep0" => "bg/EC01"], "render" => false]], [%["fade" => "cut", "wait" => "click:2000"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/y11_07a.ks" target="*MAIN"]
