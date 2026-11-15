; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/y08_03a", 0)']
[scenetitle arg="\"是的 出发 去滋贺吧（JR东海标语：是的 出发 去京都吧）\"|\"8月中旬\""]
[eval exp='global.SceneName = "是的 出发 去滋贺吧（JR东海标语：是的 出发 去京都吧）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/y08_03a")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/y08_03a"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/y08_03b.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg27a.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg27a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm51.ogg"]
[eval exp='global.QReader.unit("本編/y08_03a", 0)']
[cm]
　择日不如撞日。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="择日不如撞日。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 1)']
[cm]
　凑返乡之日，就定在了第二天。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="凑返乡之日，就定在了第二天。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 2)']
[cm]
　由于特快列车的预约状況紧张，我们的车次在稍晚一些的当天下午。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="由于特快列车的预约状況紧张，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 3)']
[cm]
　发车前，我在商场和超市里逛着，补充着不够用的旅行用品。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="发车前，我在商场和超市里逛着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 4)']
[cm]
　所以，虽然是在同一个屋檐下生活，我们今天碰头的地点却定在了外面。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="所以，虽然是在同一个屋檐下生"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 5)']
[cm]
　不过话说回来。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="不过话说回来。"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4342.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 6)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「总觉得……静不下心来啊……」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「总觉得……静不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 7)']
[cm]
　我现在是大藏游星，以男人的样子站立在繁华的街道正中央。假发也没戴，如果遇到认识的人该怎么办啊。
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="我现在是大藏游星，以男人的样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 8)']
[cm]
　不是小仓朝日的样子反而紧张起来，估计我已经没救了。本来用「男人的样子」来区分说法的这一行为，已经不是健全的男人的想法了。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="不是小仓朝日的样子反而紧张起"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4343.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 9)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯……」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 10)']
[cm]
　我胡乱挠着感觉格外短的头发，等待着两人的到来。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="我胡乱挠着感觉格外短的头发，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "3_", "file4" => "0_", "file5" => "03", "x" => "390", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]], %["kind" => "actor", "id" => 3, "props" => %["file0" => "名波七愛/", "file1" => "NAN_", "file2" => "S_", "file3" => "1_", "file4" => "0_", "file5" => "05", "x" => "890", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(2, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "3_", "file4" => "0_", "file5" => "03", "x" => "390", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"], "avg")']
[eval exp='global.QActors.update(3, %["file0" => "名波七愛/", "file1" => "NAN_", "file2" => "S_", "file3" => "1_", "file4" => "0_", "file5" => "05", "x" => "890", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6185.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 11)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「抱歉，我迟到了」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「抱歉，我迟到了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 12)']
[cm]
　集合前的几十秒钟，凑和名波小姐滚着一个超大的旅行包出现了。似乎已经厌倦了歉抱歉抱的说法。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="集合前的几十秒钟，凑和名波小"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4344.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 13)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「没关系，时间刚刚好，是我来得稍微早了一些而已」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「没关系，时间刚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 14)']
[cm]
　因为太过期待，所以根本静不下来。这话可是不会说出口的。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="因为太过期待，所以根本静不下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "1_", "file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_08.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "1_", "file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6186.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 15)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不，虽然刚好但也太赶了，真的很抱歉。昨晚一直都睡不着啊，七爱说她也是」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「不，虽然刚好但"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_04.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4345.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 16)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶、诶——」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶、诶——」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 17)']
[cm]
　但是睡不着的理由，凑和名波小姐应该不一样的吧。
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="但是睡不着的理由，凑和名波小"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 3, "props" => %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_04.png"]]], [])']
[eval exp='global.QActors.update(3, %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6059.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 18)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「七爱不会道歉的。她……哦不，他，把我投入恶梦般的现实，让我无法安然入眠的就是这个人」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「七爱不会道歉的"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4346.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 19)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「果然……」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「果然……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 20)']
[cm]
　名波小姐仇恨的目光，比起昨日之前更犀利了一层。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="名波小姐仇恨的目光，比起昨日"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 21)']
[cm]
　但是这次我觉得是合情合理的。
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="但是这次我觉得是合情合理的。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 22)']
[cm]
　如果名波小姐愿意，至少可以用性犯罪的罪名告发我。和这个相比，她一个人的白眼已经是宽大的处置了。
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="如果名波小姐愿意，至少可以用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 3, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_02.png"]]], [])']
[eval exp='global.QActors.update(3, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6060.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 23)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「说实话，我思绪一片混乱。一辈子都不一定能理清楚」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「说实话，我思绪"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 3, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_08.png"]]], [])']
[eval exp='global.QActors.update(3, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6061.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 24)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「这实在是太脱离常规了，是应该感到羞耻的行为。七爱会永远地讨厌你，一味地轻蔑你的」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「这实在是太脱离"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 25)']
[cm]
　相对的，我就要永远地反省，一味地谢罪了。
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="相对的，我就要永远地反省，一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 3, "props" => %["file5" => "17", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_17.png"]]], [])']
[eval exp='global.QActors.update(3, %["file5" => "17", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_17.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6062.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 26)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「但是大慈大悲的凑大小姐拜托七爱要原谅你，凑大人的愿望是比任何事情都要优先的」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「但是大慈大悲的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 3, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_08.png"]]], [])']
[eval exp='global.QActors.update(3, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6063.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 27)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「因此，七爱从今以后，表面上会赦免这个男人，装出能接受这稀世罕见的情况的态度」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「因此，七爱从今"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 28)']
[cm]
　那、那个，这时候应该向她道谢吗。
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="那、那个，这时候应该向她道谢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "2_", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_2_04.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "2_", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_2_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6187.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 29)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我家的七爱，很善良吧。言语上还是一点都不让步，但真心原谅他了吧？」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我家的七爱，很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 30)']
[cm]
　不，我觉是永远不会真心原谅我的。因为主人下命令了，所以没说话而已。
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="不，我觉是永远不会真心原谅我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "0_", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "0_", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6188.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 31)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「喂喂，出发前别板着脸。打起精神来，男子汉！」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「喂喂，出发前别"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4347.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 32)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，嗯，说得对」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，嗯，说得对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 33)']
[cm]
　后背突然被拍了几下。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="后背突然被拍了几下。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 34)']
[cm]
　这是受了大家的好意的休假。虽说主要目的是去探望病人，机会难得，还是好好享受吧。
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="这是受了大家的好意的休假。虽"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4348.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 35)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好咯，打起兴致向车站进发——」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好咯，打起兴致"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["motion" => "桴偔", "file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_08.png"]]], [])']
[eval exp='global.QActors.update(2, %["motion" => "桴偔", "file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6189.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 36)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哦——！」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哦——！」"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se143.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "effect/フラッシュ"], "render" => false], %["kind" => "actor", "id" => 3, "props" => %["file2" => "M_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_m_1_0_05.png"]]], [])']
[eval exp="global.QFx.playFlash()"]
[eval exp='global.QActors.update(3, %["file2" => "M_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_m_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6064.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 37)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「……！」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「……！」"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_17"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4349.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 38)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「对、对不起！」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「对、对不起！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 39)']
[cm]
　名波小姐用严厉的目光看向我这里，我不由自主哆嗦了下。
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="名波小姐用严厉的目光看向我这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 40)']
[cm]
　但是，她眼睛所看着的似乎并不是我。
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="但是，她眼睛所看着的似乎并不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 3, "props" => %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_m_1_0_03.png"]]], [])']
[eval exp='global.QActors.update(3, %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_m_1_0_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6065.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 41)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「那个是……我们班级的……」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「那个是……我们"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6190.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 42)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯？有谁在吗？」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯？有谁在吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 3, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_m_1_0_01.png"]]], [])']
[eval exp='global.QActors.update(3, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_m_1_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6066.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 43)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「是。虽然记不得叫什么，但确实是凑大小姐班上的粪妓女和渣滓女……不，是班上的小姐们，在对面的人行道上」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「是。虽然记不得"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_15"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4350.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 44)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶诶」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶诶」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 45)']
[cm]
　凑的同学，当然也就是我的同学了。
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="凑的同学，当然也就是我的同学"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4351.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 46)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「怎、怎么办，会不会暴露呢……」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「怎、怎么办，会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "0_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "0_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6191.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 47)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这个距离没事的，发型不一样的」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这个距离没事的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 3, "props" => %["file2" => "S_", "file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_06.png"]]], [])']
[eval exp='global.QActors.update(3, %["file2" => "S_", "file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_06.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6067.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 48)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「这种小事就狼狈不堪，别逞强自己不用男人的样子来不就好了吗」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「这种小事就狼狈"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_31"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4352.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 49)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哪、哪里逞强了，这才是我自然的样子啊」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哪、哪里逞强了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 50)']
[cm]
　刚才有些紧张，还是不说为好。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="刚才有些紧张，还是不说为好。"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_10"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4353.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 51)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哦，赶紧走吧。跟上，伙计们」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哦，赶紧走吧。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 52)']
[cm]
　我为了强调自己是男的，把手插进口袋，迈着外八字昂首阔步地走着。
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="我为了强调自己是男的，把手插"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 3, "props" => %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_03.png"]]], [])']
[eval exp='global.QActors.update(3, %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6068.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 53)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「啊，露娜大人」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「啊，露娜大人」"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_35"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4354.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 54)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呀啊！不是、不是，这不是我」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呀啊！不是、不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 3, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_07.png"]]], [])']
[eval exp='global.QActors.update(3, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6069.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03a", 55)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「恶心——」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「恶心——」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 56)']
[cm]
　对用内八字小心翼翼走路的我，名波小姐用发自内心的蔑视目光盯着。
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="对用内八字小心翼翼走路的我，"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30a.png"], "render" => true], %["kind" => "actor", "id" => 2, "props" => %["file0" => "none", "storage" => ""]], %["kind" => "actor", "id" => 3, "props" => %["file0" => "none", "storage" => ""]]], [%["fade" => "anime:1500:アニメーション/シャッター昼_縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30a.png"])']
[eval exp='global.QActors.update(2, %["file0" => "none", "storage" => ""], "avg")']
[eval exp='global.QActors.update(3, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm52.ogg"]
[playse storage="data5/効果音/se415.ogg" buf="1" vol="200" loop="true"]
[eval exp='global.QReader.unit("本編/y08_03a", 57)']
[cm]
　正是旅行的好天气。
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="正是旅行的好天气。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 58)']
[cm]
　窗外的景色跳上跳下，似乎也兴奋地静不下来。
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="窗外的景色跳上跳下，似乎也兴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 59)']
[cm]
　已经有了开始旅行的感觉了。
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="已经有了开始旅行的感觉了。"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4355.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 60)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个，凑你所说的乡下是哪里？」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个，凑你所说"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_3_0_00"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6192.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 61)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「滋贺，湖边」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「滋贺，湖边」"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_11"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4356.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 62)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，嗯」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 63)']
[cm]
　大概问得太笼统了点。
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="大概问得太笼统了点。"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4357.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 64)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「凑的家在什么地方呢？」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「凑的家在什么地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 65)']
[cm]
　难不成是湖的正中央这种地方吧。
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="难不成是湖的正中央这种地方吧"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_5_1_04"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6193.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 66)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯？商业街那里，普普通通的房子，有些不好意思」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯？商业街那里"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4358.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 67)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶——」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶——」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 68)']
[cm]
　有些被当地人说成平常的土地对于别人而言可能并非如此，很期待凑所说的「普通的商业街」。
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="有些被当地人说成平常的土地对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 69)']
[cm]
　与聚集着酒店和旅馆的观光地不同，也许能感受到生活在这片土地上的人们的日常生活的味道。
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="与聚集着酒店和旅馆的观光地不"]
[eval exp="global.QReader.after()"]
[faceimg file="名波七愛/NAN_F_1_0_05"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6070.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 70)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「顺便说下老爷的柳之濑运输，在办公区有幢很气派的公司办公楼。为了避免你可能不知道这件事」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「顺便说下老爷的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 71)']
[cm]
　名波小姐似乎是在炫耀柳之濑家的威望一样追述道。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="名波小姐似乎是在炫耀柳之濑家"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_3_0_03"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6194.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 72)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那个办公楼说是找到了买家，就放手了——」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「那个办公楼说是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 73)']
[cm]
　也是谦逊的一种吧，凑把值得自满的话题说成了笑话。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="也是谦逊的一种吧，凑把值得自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 74)']
[cm]
　虽说也可以笑，但是却很微妙。
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="虽说也可以笑，但是却很微妙。"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_3_1_09"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6195.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 75)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「真不景气啊这混蛋——！真想这么向外喊，最近的电车，窗户都打不开啊」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「真不景气啊这混"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4359.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 76)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「现代化太混账了——这类」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「现代化太混账了"]
[eval exp="global.QReader.after()"]
[faceimg file="名波七愛/NAN_F_1_0_07"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6071.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 77)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「大藏游星是混蛋」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「大藏游星是混蛋"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 78)']
[cm]
　享用着车站便当，我们哈哈哈地大笑──
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="享用着车站便当，我们哈哈哈地"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se149.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/y08_03a", 79)']
[cm]
　──得出来才怪！？
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="──得出来才怪！？"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4360.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 80)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个，名波小姐……仅凭刚才的话题就推断出大藏游星是混蛋，是不是完全没有逻辑啊？」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个，名波小姐"]
[eval exp="global.QReader.after()"]
[faceimg file="名波七愛/NAN_F_1_0_00"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6072.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 81)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「是的，没有。我就是想说这句话而已」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「是的，没有。我"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_08"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4361.ogg")']
[eval exp='global.QReader.unit("本編/y08_03a", 82)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哇啊，既然想说，那就算了吧！」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哇啊，既然想说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 83)']
[cm]
　啊哈哈哈。
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="啊哈哈哈。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03a", 84)']
[cm]
　电车带着我们的欢笑飞奔着。
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="电车带着我们的欢笑飞奔着。"]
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
[jump storage="scenario/本編/y08_03b.ks" target="*MAIN"]
