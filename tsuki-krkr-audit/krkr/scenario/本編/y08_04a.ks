; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/y08_04a", 0)']
[scenetitle arg="\"哈哈，嘻嘻，开始泼咯——\"|\"８月中旬\""]
[eval exp='global.SceneName = "哈哈，嘻嘻，开始泼咯——"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/y08_04a")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/y08_04a"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/y09_01a.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg22a.png"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "3_", "file4" => "0_", "file5" => "03", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg22a.png"])']
[eval exp='global.QActors.update(1, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "3_", "file4" => "0_", "file5" => "03", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm52.ogg"]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6241.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 0)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「七爱早上就和父亲大打出手了」
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「七爱早上就和父"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4390.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 1)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「怎么回事？」
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「怎么回事？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 2)']
[cm]
　即使是名波小姐，也应该是不会和自己的雇主打架的。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="即使是名波小姐，也应该是不会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6242.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 3)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「就是说，所以啊。今天小游不是回去了吗？」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「就是说，所以啊"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4391.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 4)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯。谢谢你来送我」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯。谢谢你来送"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6243.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 5)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「七爱呢，本来是想来送小游你的」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「七爱呢，本来是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 6)']
[cm]
　绝对是说谎，她是想监视我和凑，可能还会找个时机把我从月台上推下去。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="绝对是说谎，她是想监视我和凑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "13", "storage" => "dpng_fixed/data14/立ち絵/柳ヶ瀬湊/min_s_3_0_13.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "13", "storage" => "dpng_fixed/data14/立ち絵/柳ヶ瀬湊/min_s_3_0_13.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6244.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 7)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「但是父亲，怎么说呢，说要成全两个人离别送行的动人场景什么的」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「但是父亲，怎么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 8)']
[cm]
　是，嗯，这我想象得出来。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="是，嗯，这我想象得出来。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "1_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "1_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6245.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 9)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「然后，无论如何都想送小游的七爱，和无论如何都想阻止她的父亲大打出手。七爱说这次是堵上性命也不会让步的」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「然后，无论如何"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 10)']
[cm]
　但是既然她没有来，看来是那个体力充沛的父亲尽力阻止了吧。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="但是既然她没有来，看来是那个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 11)']
[cm]
　但是接下来会有一段时间见不到名波小姐了，没和她打招呼真是很遗憾……
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="但是接下来会有一段时间见不到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "1_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "1_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6246.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 12)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「就是这样，变成只有我一个人来送行了，抱歉了啊」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「就是这样，变成"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4392.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 13)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「没这回事，不如说有劳你来送行真不好意思啊，而且还得等上一个小时」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「没这回事，不如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6247.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 14)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶？奇怪？新干线不是10点到这里吗？」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶？奇怪？新干"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4393.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 15)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呃，是11点」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呃，是11点」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_2_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_2_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6248.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 16)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶诶诶诶诶。母亲说不早点过来就赶不上和小游见面了！难怪我看着时间明明很紧张，小游怎么还很悠哉……是这样啊！」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶诶诶诶诶。母"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 17)']
[cm]
　倒是不清楚母亲是不是故意的。
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="倒是不清楚母亲是不是故意的。"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4394.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 18)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我一人也没事，去新干线的车站看看有些什么，比如书店什么的……」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我一人也没事，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_2_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_2_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6249.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 19)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「别小看滋贺的车站。虽说是新干线的车站但是什么都没有，书店的什么简直做梦」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「别小看滋贺的车"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 20)']
[cm]
　我觉得她说得有些夸张，但她的眼神是认真的。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="我觉得她说得有些夸张，但她的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6250.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 21)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「而且现在在这里说再见太让人遗憾了！让我等时间差不多再送你去吧！」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「而且现在在这里"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4395.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 22)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，凑这么说的话就这样吧。谢谢你」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，凑这么说的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 23)']
[cm]
　也稍微理解了下凑想给我送行的心情。
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="也稍微理解了下凑想给我送行的"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4396.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 24)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是，这样的话，干什么好呢？去哪里的咖啡店吗？」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但是，这样的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "1_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "1_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6251.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 25)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊……但这里都是认识的人啊。左邻右舍的老爷爷老奶奶都聚集在这里，他们问长问短的话，估计要超过一小时了」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊……但这里都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6252.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 26)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「而且高中棒球和相扑什么的，虽然已经不是这个年代了的了，但也是不错的话题」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「而且高中棒球和"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4397.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 27)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「原来如此，你这么清楚，过去是不是常有的事啊」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「原来如此，你这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 28)']
[cm]
　凑是讨年长的人喜欢的类型。顺便一提，我对于能否被年长的人所喜欢，也是略有自信的。
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="凑是讨年长的人喜欢的类型。顺"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_12"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4398.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 29)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是这么热的天，在外面的话」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但是这么热的天"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6253.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 30)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯？啊、啊……外面吗。这样啊，外面也不错，重点是要在凉快的地方嘛」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯？啊、啊……"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4399.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 31)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「有这种地方吗？」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「有这种地方吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 32)']
[cm]
　这里是凑的家乡，既然是她推荐的，就完全听她的好了。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="这里是凑的家乡，既然是她推荐"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6254.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 33)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯，是我以前玩过的地方。小游你一定也会喜欢的」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯，是我以前玩"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4400.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 34)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶？」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6255.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 35)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不过是山路，没关系吧？不如说只是车站附近的山路，抱歉啊」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「不过是山路，没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 36)']
[cm]
　从车站到那里只步行了10分钟而已。我跟在凑的后面，走在烈日下的山路上。
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="从车站到那里只步行了10分钟"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min06a.png"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]]], [%["fade" => "anime:1500:アニメーション/シャッター昼_縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min06a.png"])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[font size="30:30"]
[playbgm storage="data1/音楽/bgm02.ogg"]
[playse storage="data5/効果音/se755.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6256.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 37)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘿哟！」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嘿哟！」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4401.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 38)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊——」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊——」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 39)']
[cm]
　原来如此，是这么回事啊。
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="原来如此，是这么回事啊。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 40)']
[cm]
　凑带我来到的地方是山间的小溪。
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="凑带我来到的地方是山间的小溪"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 41)']
[cm]
　小时候凑告诉过我的。春天樱花绽放，夏天鲶鱼戏水，秋天红叶飘舞，冬天萧索冷清的日本原始风景。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="小时候凑告诉过我的。春天樱花"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 42)']
[cm]
　那个时候的我，仅仅停留在知识层面的「有水流动的地方」，并没有亲眼见过，很憧憬凑所说的地方。
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="那个时候的我，仅仅停留在知识"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 43)']
[cm]
　真的，虽然是不值一提、不足为外人道也的往事。但是我真的是很憧憬。而且希望有一天能去看看。
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="真的，虽然是不值一提、不足为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 44)']
[cm]
　但只是「希望」，没说出口，因为我知道，那是即使说出口也无法实现的愿望。
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="但只是「希望」，没说出口，因"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 45)']
[cm]
　但是凑，不管我说没说出口，就认定我想来这里看看。
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="但是凑，不管我说没说出口，就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 46)']
[cm]
　这份心意没有改变，希望我能为此而高兴。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="这份心意没有改变，希望我能为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 47)']
[cm]
　一点也没错，凑，谢谢你。
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="一点也没错，凑，谢谢你。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 48)']
[cm]
　那个时候没有说出口的愿望，你比我记得更清楚，我很感动。
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="那个时候没有说出口的愿望，你"]
[eval exp="global.QReader.after()"]
[font size="30:30"]
[playse storage="data5/効果音/se755.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6257.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 49)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘿哟！」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嘿哟！」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[faceimg file="大蔵遊星/ASA_F_6_1_08"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4402.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 50)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊哈哈」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊哈哈」"]
[eval exp="global.QReader.after()"]
[font size="30:30"]
[playse storage="data5/効果音/se755.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6258.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 51)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘿哟！」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嘿哟！」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4403.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 52)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「凉飕飕的，好舒服」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「凉飕飕的，好舒"]
[eval exp="global.QReader.after()"]
[font size="36:36"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min06c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min06c.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6259.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 53)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「躲开啊你！」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「躲开啊你！」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.unit("本編/y08_04a", 54)']
[cm]
　凑很是生气。
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="凑很是生气。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6260.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 55)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「一般来说应该躲开的啊！像这样『快住手，好冷的呀☆』，这样！」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「一般来说应该躲"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4404.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 56)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「为啥男的还要加『呀☆』这种句尾啊？」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「为啥男的还要加"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6261.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 57)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「举个例子啦。比起这种事，还是多来享受享受河边的惯例剧情吧！」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「举个例子啦。比"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4405.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 58)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「还有别的什么吗？」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「还有别的什么吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6262.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 59)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘛，本来应该是烧烤啊、放焰火啊什么的！可惜没时间，啊哈哈哈哈！」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嘛，本来应该是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 60)']
[cm]
　烧烤和焰火，好厉害，我都没想像过这些好玩的东西。
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="烧烤和焰火，好厉害，我都没想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 61)']
[cm]
　如果是露娜大人和尤希尔大人的话，想必会对此无语的。瑞穗大人估计会勉强一笑，但是不像是能烤肉的样子啊。
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="如果是露娜大人和尤希尔大人的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 62)']
[cm]
　真有凑的作风，因为这些小玩意，我也非常憧憬，确实很有凑的作风。
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="真有凑的作风，因为这些小玩意"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6263.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 63)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「因此——钓到鲶鱼当场现烤是很好吃的，撒上盐啊什么的——」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「因此——钓到鲶"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4406.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 64)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「明年再来吧」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「明年再来吧」"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se755.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min06b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min06b.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6264.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 65)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊？」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊？」"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4407.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 66)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「明年，也一起来吧」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「明年，也一起来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 67)']
[cm]
　大概这话说得太过意外，凑的动作停了下来。
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="大概这话说得太过意外，凑的动"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 68)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「…………」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「…………」"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4408.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 69)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「凑？」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「凑？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6265.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 70)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘛，这当然……在同一所学校里，当然到二年级的时候也是如此」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嘛，这当然……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min06d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min06d.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6266.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 71)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「只是会再到这个地方来吗？」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「只是会再到这个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 72)']
[cm]
　相当认真的口吻，对凑而言是非常少见的。
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="相当认真的口吻，对凑而言是非"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 73)']
[cm]
　说起来，没做过什么一年后的约定啊，记得之前就跟现在一样。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="说起来，没做过什么一年后的约"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6267.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 74)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我再邀请你，你就会来吗？」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我再邀请你，你"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4409.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 75)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「没错……嗯，和凑一起的话」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「没错……嗯，和"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6268.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 76)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「和凑一起的话？」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「和凑一起的话？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 77)']
[cm]
　不和你一起的话，应该是不会到这种偏僻的地方来的。
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="不和你一起的话，应该是不会到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 78)']
[cm]
　知道是二人独处还到这种偏僻的地方来，就是让她能有所期待的意思了。
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="知道是二人独处还到这种偏僻的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 79)']
[cm]
　不能让凑抱有着半信半疑的期待，所以我在这里，就代表已经在很多方面都做出觉悟了。
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="不能让凑抱有着半信半疑的期待"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 80)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「…………」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6269.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 81)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊、啊哈哈！就好像只有我一个人很特别似的！这样啊这样啊！来这里让你这么开心啊！」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊、啊哈哈！就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6270.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 82)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，那么！那么……那个，我这么兴奋不太好！嘛嗯，那个，稍微问个厚脸皮的问题……那个」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊，那么！那么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6271.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 83)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「你，对我是怎么想的？」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「你，对我是怎么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 84)']
[cm]
　这是在某方面留着退路的质问。
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="这是在某方面留着退路的质问。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 85)']
[cm]
　接受比自己期待的要程度低的回答，轻声笑着失落着放下心中的石头，这是为了让自己向下一个目的地前进的基础，也是确认现状的仪式。
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="接受比自己期待的要程度低的回"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 86)']
[cm]
　那个凑大概就是这么胆小的吧。
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="那个凑大概就是这么胆小的吧。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 87)']
[cm]
　但是毫无疑问，我是孤注一掷的。
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="但是毫无疑问，我是孤注一掷的"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_02"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4410.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 88)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「和以前不同了」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「和以前不同了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 89)']
[cm]
　因此，相比凑那个模糊的期待值的范围，我做出了更加含糊的回答。
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="因此，相比凑那个模糊的期待值"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 90)']
[cm]
　凑也困惑于这种回答，这是好事情吗，还是单纯地高兴更好呢。
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="凑也困惑于这种回答，这是好事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 91)']
[cm]
　但是无论如何，好像并没有朝着不好的方向前进。
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="但是无论如何，好像并没有朝着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6272.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 92)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这样啊！」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这样啊！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 93)']
[cm]
　似乎是比最初的期待值要高，她露出了喜悦的笑容。
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="似乎是比最初的期待值要高，她"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 94)']
[cm]
　总之，我觉得现在这样就可以了。我自己对凑的恋爱太过健全，离开自己的环境的心情和现实的距离都太大了。
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="总之，我觉得现在这样就可以了"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se755.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min06a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min06a.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6273.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 95)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「真是，小游你别让我太心动啊，呵呵！嘿哟！」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「真是，小游你别"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_04a", 96)']
[cm]
　但因为那种回答就如此高兴，凑的期待值到底有多低呢。
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="但因为那种回答就如此高兴，凑"]
[eval exp="global.QReader.after()"]
[font size="30:30"]
[playse storage="data5/効果音/se755.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6274.ogg")']
[eval exp='global.QReader.unit("本編/y08_04a", 97)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘿哟！」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嘿哟！」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.unit("本編/y08_04a", 98)']
[cm]
　这几天要与凑分开了，回到公馆以后，为了今后的生活，还是稍微约束一下自己的思念吧。
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="这几天要与凑分开了，回到公馆"]
[eval exp="global.QReader.after()"]
[font size="36:36"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min06c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min06c.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6275.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_04a", 99)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「倒是躲开啊你！」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「倒是躲开啊你！"]
[eval exp="global.QReader.after()"]
[stopbgm]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "false", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "motion/僔儍僢僞ー廲", "pri" => "900", "rep0" => "bg/EC02"], "render" => false]], [%["fade" => "cut"]])']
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
[jump storage="scenario/本編/y09_01a.ks" target="*MAIN"]
