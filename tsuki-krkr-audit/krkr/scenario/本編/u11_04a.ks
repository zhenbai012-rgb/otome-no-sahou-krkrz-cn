; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/u11_04a", 0)']
[scenetitle arg="\"好像有两个里想奈在吃饭！\"|\"11月中旬\""]
[eval exp='global.SceneName = "好像有两个里想奈在吃饭！"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/u11_04a")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/u11_04a"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/u12_01a.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07c.png"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "2_", "file4" => "1_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"]]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07c.png"])']
[eval exp='global.QActors.update(1, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "2_", "file4" => "1_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm12.ogg"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min3455.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 0)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那么，事实上变得怎么样了？」
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「那么，事实上变"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1170.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 1)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「指什么？」
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「指什么？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 2)']
[cm]
　突然前来拜访的凑在没有说明主语的情况下担心起我们来了。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="突然前来拜访的凑在没有说明主"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 3)']
[cm]
　因为向哥哥发出了一决胜负的挑战，服装制作也陷入了危机之中。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="因为向哥哥发出了一决胜负的挑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 4)']
[cm]
　本来人手不足就已经很赶了，现在紧张感也增加了。所以最近的我，除了吃饭和洗澡以外都把自己关在房间里闭门不出。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="本来人手不足就已经很赶了，现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 5)']
[cm]
　面对到访的凑的提问，我光动嘴回答，手上的活一刻也没停下来。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="面对到访的凑的提问，我光动嘴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min3456.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u11_04a", 6)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「因为这肯定很奇怪啊，哥哥和小游约会又能得到什么呢？」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「因为这肯定很奇"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_03"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1171.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 7)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。是啊」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯。是啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 8)']
[cm]
　上周哥哥说明了参赛的条件。知道我的男性身份，也知道我和哥哥有着血缘关系的凑不可能不觉得奇怪。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="上周哥哥说明了参赛的条件。知"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min3457.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u11_04a", 9)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那个时候以为你们有着某种苦衷，所以我保持了沉默，难道说发生了很不得了的事？」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「那个时候以为你"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_03"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1172.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 10)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……比如输了就搬出公馆之类的感觉」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……比如输了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_05.png"]]], [%["fade" => "cut"]])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_05.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["motion" => "傉傞傉傞", "speed" => "200"]]], [])']
[eval exp='global.QActors.update(1, %["motion" => "傉傞傉傞", "speed" => "200"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min3458.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u11_04a", 11)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶诶——！这可不行！」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶诶——！这可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 12)']
[cm]
　凑把头摇得跟拨浪鼓似的，扎好的头发前后左右晃动着。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="凑把头摇得跟拨浪鼓似的，扎好"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1173.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 13)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「虽然我也觉得不好，但只有这一个选项。相反，如果能获得最优秀奖的话，说是可以一直待到毕业为止」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「虽然我也觉得不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "1_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "1_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min3459.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u11_04a", 14)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶——那么跟露娜商量一下比较好吧？比如说让她故意输掉之类的……」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶——那么跟露"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1174.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 15)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这种事办不到的啦。而且换成露娜大人的话，我认为她是不会去修改服装，故意放水的哦？」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这种事办不到的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min3460.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u11_04a", 16)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「就算是这样！但是但是，我也不愿意小游离开这里！」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「就算是这样！但"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1175.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 17)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，但是，我不会和大家失去联系的哦。只是多少隐居一下，用目前赚来的钱一个人生活下去之类的」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，但是，我不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min3461.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u11_04a", 18)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯？一个人生活？小游吗？」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯？一个人生活"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1176.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 19)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是的。反正当我是男生这点被发现的时候，就注定了要退学的，那样的话还不如自由地生活下去」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「是的。反正当我"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_03"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1177.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 20)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「只是，在事情的余波平息之前，必须让哥哥无法找到我，要不就去关西吧？」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「只是，在事情的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_2_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_2_0_01.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u11_04a", 21)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「…………」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min3462.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u11_04a", 22)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「在尤希不在的期间强势上位……看来可以啊」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「在尤希不在的期"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 23)']
[cm]
　凑不断点着头领会了什么。
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="凑不断点着头领会了什么。"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_09"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1178.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 24)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，我并不觉得自己会输哦，我会拼尽全力赢得胜利的」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，我并不觉得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min3463.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u11_04a", 25)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「你现在正在做的就是尤希的服装吧？嗯，确实很可爱！我觉得能明白小游为什么这么自信了」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「你现在正在做的"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1179.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 26)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「老实说，感觉怎么样？如果让看过双方服装的凑当评委的话，是会把票投给露娜大人呢，还是尤希的服装呢？」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「老实说，感觉怎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "03", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_2_0_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "03", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_2_0_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min3464.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u11_04a", 27)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶？我、我吗？怎怎怎么办。心里也想为尤希打气，可能会选……尤希吧？」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶？我、我吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_2_2_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min3465.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u11_04a", 28)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「但心情不同，也可能会选露娜。不管哪件都真的好可爱！」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「但心情不同，也"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1180.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 29)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「感谢你的宝贵意见，能得到差不多的评价就足以使人放心了」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「感谢你的宝贵意"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_03"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1181.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 30)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为尤希的设计真的很不错，我还担心如果自己缝制得不够好，结果糟蹋了尤希的设计要怎么办才好呢」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「因为尤希的设计"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min3466.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/u11_04a", 31)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「没有的事哦，顺便问一句，这个的主题是什么？」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「没有的事哦，顺"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1182.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 32)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，主题是――」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，主题是――"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm11.ogg"]
[eval exp='global.QReader.unit("本編/u11_04a", 33)']
[cm]
　我们之后又互相交流了一会儿，凑便回到了自己的房间。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="我们之后又互相交流了一会儿，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 34)']
[cm]
　虽然为她在我着担心而感到很高兴，但能够得到宝贵的意见比任何事都要开心。
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="虽然为她在我着担心而感到很高"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 35)']
[cm]
　单从凑的印象来看，反响果然不一般，我想对尤希说恭喜。
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="单从凑的印象来看，反响果然不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 36)']
[cm]
　但是与我的想法如出一辙，凑给出的感想也是「两件差不多好」。
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="但是与我的想法如出一辙，凑给"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 37)']
[cm]
　即使这样也不能稳操胜券，当然胜负本身就是变化莫测的，没有绝对可言，如果势均力敌的话，这边有一个很不利的因素。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="即使这样也不能稳操胜券，当然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 38)']
[cm]
　就是——哥哥是评委之一。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="就是——哥哥是评委之一。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 39)']
[cm]
　他明确表示会支持露娜大人。虽然不知道会造成多大的影响，如果是以投票表决的话，那就已经确定失去一票了。
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="他明确表示会支持露娜大人。虽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 40)']
[cm]
　评委是十人，不，五人……如果是三个人的话，一票之差犹如天上地下。
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="评委是十人，不，五人……如果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 41)']
[cm]
　哪里还能再下点工夫呢……这是从一周前就开始烦恼的问题。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="哪里还能再下点工夫呢……这是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 42)']
[cm]
　纸样已经做好，服装本身已经没有任何可以修改的地方了，所以想在装饰品上下点工夫。
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="纸样已经做好，服装本身已经没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 43)']
[cm]
　话虽如此，但要制作装饰品的话又很花时间……如果能有既不花时间又能提升服装档次的方法的话……
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="话虽如此，但要制作装饰品的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 44)']
[cm]
　又要切合作品的主题……
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="又要切合作品的主题……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 45)']
[cm]
　…………
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="…………"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 46)']
[cm]
　一旦下定了决心，我便着手用电脑开始搜索。但是并不如我想象的那样顺利。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="一旦下定了决心，我便着手用电"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 47)']
[cm]
　期间我也试过其他各种各样的办法，但看来也都行不通。都那么不切实际。
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="期间我也试过其他各种各样的办"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 48)']
[cm]
　真的让人惊艳的创意确实能打动一个人的心……特别是哥哥还特别好这口。
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="真的让人惊艳的创意确实能打动"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 49)']
[cm]
　我需要的是钱还有别的什么东西……钱的话，至今我侍奉露娜大人得到的工资还一分钱都没用。九个月的工资已经膨胀到了很大的数字。
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="我需要的是钱还有别的什么东西"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 50)']
[cm]
　那个除钱以外的东西，必须是一个脱离一般人的常识，能帮我实现不切实际的愿望的东西……在我看来，离这个标准最接近的就是「大藏家」。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="那个除钱以外的东西，必须是一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 51)']
[cm]
　去拜托一下吧，试着拨通了家里唯一的伙伴，妹妹的手机。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="去拜托一下吧，试着拨通了家里"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res3104.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 52)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「喂喂，我是妹妹，请来救我」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「喂喂，我是妹"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1183.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 53)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「喂喂，上个星期真对不起。我是哥哥，怎么了？」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「喂喂，上个星期"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_06"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res3105.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 54)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「大哥在日本逗留的这段期间会和我住在同一个公寓里……万一撞上的话，估计要死翘翘了」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「大哥在日本逗"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_13"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1184.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 55)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个是……因为帮助我上学的原因吧，真的对不起」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那个是……因为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 56)']
[cm]
　与里想奈取得联系，是自上周性别被哥哥发现以来的第一次。
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="与里想奈取得联系，是自上周性"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 57)']
[cm]
　虽然里想奈嘴上说「没事啦，本来也是我提出来的」，但想必被骂得很惨吧，而且对方还是那个哥哥。
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="虽然里想奈嘴上说「没事啦，本"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1185.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 58)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「最近没被哥哥说过什么吧？」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「最近没被哥哥说"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res3106.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 59)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「没呢，他似乎对我没什么兴趣。倒是对二哥你的事情很在意的样子」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「没呢，他似乎"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res3107.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 60)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「好像还高兴地说什么要把谁带回英国，这是真的吗？你不要紧吧？」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「好像还高兴地"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_13"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1186.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 61)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是啊，其实我现在确实很困扰，根据哥哥大人开出的条件，我很有可能会被带回英国老家的阁楼」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「是啊，其实我现"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_07"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res3108.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 62)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「这、这样我才不干呢。有什么妹妹我可以帮得上的」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「这、这样我才"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_2_0_09"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu1187.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 63)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，其实我也正好有事拜托。希望你能跟大藏家旗下的某家贸易公司提一个非分之请……嗯」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，其实我也正"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_06"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res3109.ogg")']
[eval exp='global.QReader.unit("本編/u11_04a", 64)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「这、感觉真的会是个非常非分的要求……这样真的好吗？要我做无用功也不能这么乱来啊」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「这、感觉真的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 65)']
[cm]
　这也是为了不留下遗憾才做的，输给哥哥就会退学，如果还有没做完的事就会后悔终生的。
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="这也是为了不留下遗憾才做的，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/u11_04a", 66)']
[cm]
　如果因为输给哥哥而身无分文的话，我就去住狭小的出租屋过逃亡生活。即便这样，我也一定可以笑对失败快乐的活下去。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="如果因为输给哥哥而身无分文的"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "false", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "motion/僔儍僢僞ー廲", "pri" => "900", "rep0" => "bg/EC01"], "render" => false]], [%["fade" => "cut"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "true"], "render" => false]], [%["fade" => "cut", "wait" => "click:2000"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/u12_01a.ks" target="*MAIN"]
