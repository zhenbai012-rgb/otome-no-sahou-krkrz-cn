; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/y11_08a", 0)']
[scenetitle arg="\"蜂蜜☆百合女仆\"|\"11月下旬\""]
[eval exp='global.SceneName = "蜂蜜☆百合女仆"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/y11_08a")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/y11_08a"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/y12_01a.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg21c.png"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "6_", "file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg21c.png"])']
[eval exp='global.QActors.update(1, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "6_", "file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm53.ogg"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6875.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 0)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我已经领悟真谛了——」
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我已经领悟真谛"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 1)']
[cm]
　不知怎么，凑似乎上位了。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="不知怎么，凑似乎上位了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6876.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 2)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「H就应该开开心心的才是！」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「H就应该开开心"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4556.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 3)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这种想法本身我不反对，为什么现在突然说这事呢？」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这种想法本身我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6877.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 4)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「因为我想调戏小游，疼爱朝日！」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「因为我想调戏小"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 5)']
[cm]
　嘛，在我穿着这身行头的时候，我就预想到这样的展开了。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="嘛，在我穿着这身行头的时候，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6878.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 6)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「所以今天就开始玩角色扮演吧！我！还对秋叶原这块土地的规矩一概不知，是第一次到女仆咖啡店来的性格恶劣的大哥混混！」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「所以今天就开始"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4557.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 7)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「情绪高涨啊……」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「情绪高涨啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6879.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 8)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「朝日！本店人气第一女仆！好开始！」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「朝日！本店人气"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4558.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 9)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「别说没法阻止，连说些意见的空隙都不给啊」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「别说没法阻止，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6880.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 10)']
[cm]
[font size=20 color=0xffffff]【混混】[resetfont][r]「喂喂大姐，你是叫女仆来着吧。女仆的话，那就是啥子要求都听从的呗」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【混混】「喂喂大姐，你是叫女"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6881.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 11)']
[cm]
[font size=20 color=0xffffff]【混混】[resetfont][r]「给我脱」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【混混】「给我脱」"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4559.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 12)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「店长，要不要叫警察来——」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「店长，要不要叫"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6882.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 13)']
[cm]
[font size=20 color=0xffffff]【不混了】[resetfont][r]「这么一来角色扮演就结束了喂！」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【不混了】「这么一来角色扮演"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 14)']
[cm]
　混混大哥慌慌张张地拉住我，这混混大哥太不争气了。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="混混大哥慌慌张张地拉住我，这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6883.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 15)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「小游？这种就是两个人都进角色才有意思啊？要两个人配合才做得成啊？你对于共同生活这件事——」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「小游？这种就是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 16)']
[cm]
　不知为何我被说教了。
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="不知为何我被说教了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6884.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 17)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那就改一下设定吧。我是特喜欢下流词汇的饭店的工口店长。朝日是本店人气第一的女仆。这样行吗？」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「那就改一下设定"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4560.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 18)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「人气第一是必要条件吗？」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「人气第一是必要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6885.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 19)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「因为这样才够萌啊。好了开始！啊嗯哼嗯哼。小仓君，能过来一下吗」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「因为这样才够萌"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4561.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 20)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，店长有何吩咐」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，店长有何吩"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 21)']
[cm]
　看上去凑还很乐在其中，我试着配合她看看。
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="看上去凑还很乐在其中，我试着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6886.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 22)']
[cm]
[font size=20 color=0xffffff]【店长】[resetfont][r]「你成为本店的人气NO.1，而且自己也很清楚这一点」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【店长】「你成为本店的人气N"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6887.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 23)']
[cm]
[font size=20 color=0xffffff]【店长】[resetfont][r]「既然有了人气，那也需要与之相当的觉悟才是。你一直被人追赶，估计就你的立场而言也有许多不安吧。所以我想打烊后给你准备特别的课程」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【店长】「既然有了人气，那也"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4562.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 24)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「明白」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「明白」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6888.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 25)']
[cm]
[font size=20 color=0xffffff]【店长】[resetfont][r]「学习内容是对待一些比较麻烦的客人的方法。一流的女仆需要一流的接客法。不管什么样的难题，都要从容不迫冷静对待」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【店长】「学习内容是对待一些"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6889.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 26)']
[cm]
[font size=20 color=0xffffff]【店长】[resetfont][r]「总而言之，我接下来要扮演一个小混混了」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【店长】「总而言之，我接下来"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_10"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4563.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 27)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「又是混混！」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「又是混混！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6890.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 28)']
[cm]
[font size=20 color=0xffffff]【混混】[resetfont][r]「给我脱」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【混混】「给我脱」"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_10"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4564.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 29)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「而且说的话和刚才一个样！」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「而且说的话和刚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6891.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 30)']
[cm]
[font size=20 color=0xffffff]【混混】[resetfont][r]「我为这个店想了个新的菜单，大姐能不能给我做个看呢」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【混混】「我为这个店想了个新"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 31)']
[cm]
　看来今天无论如何都逃不掉这样的展开了……我放弃抵抗，遵从她的意思。
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="看来今天无论如何都逃不掉这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6892.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 32)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那，把裙子掀起来」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「那，把裙子掀起"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4565.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 33)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶，现在开始就来真的……？而且连否决权都没有吗？」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶，现在开始就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6893.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 34)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘛嘛，就听我的吧。我会让你舒服的，来坐下」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嘛嘛，就听我的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 35)']
[cm]
　总之，先在凑的劝说下坐在了椅子上。
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="总之，先在凑的劝说下坐在了椅"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopbgm]
[qlie tag="savefilter" arg="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min19a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min19a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm42.ogg"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6894.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 36)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「好了，那么，我装扮一下」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「好了，那么，我"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se137.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4566.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 37)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「你在干啥！？」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「你在干啥！？」"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/y11_08a", 38)']
[cm]
　凑不知道从哪里拿出一个装有新鲜奶油的挤奶油袋，开始对我身体的一部分装扮起来。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="凑不知道从哪里拿出一个装有新"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 39)']
[cm]
　而且不仅是新鲜奶油，连巧克力笔，巧克力喷罐都准备齐全了，完全是一心玩到底的样子。
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="而且不仅是新鲜奶油，连巧克力"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6895.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 40)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「其实今天，我认识的一个大妈似乎因为买的材料太多了，所以分给我了一点」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「其实今天，我认"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4567.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 41)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不要啊……浪费食物可不好啊？」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不要啊……浪费"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6896.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 42)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不会浪费，我会全部都舔干净的」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「不会浪费，我会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4568.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 43)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 44)']
[cm]
　是这个问题吗，这……
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="是这个问题吗，这……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min19b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min19b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6897.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 45)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「好，我开动了，我舔」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「好，我开动了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4569.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 46)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「唔」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 47)']
[cm]
　嗯……虽然行为本身我不能太赞同，但被舔着真的很舒服……
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="嗯……虽然行为本身我不能太赞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6898.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 48)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呀，这主意还不错啊？我之前就一直觉得这玩意不怎么好舔来着！」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呀，这主意还不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min19a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min19a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6899.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 49)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这么做的话大脑就会很兴奋吧。我再涂一次」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这么做的话大脑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4570.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 50)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔，这真不道德。还是不要了吧……」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「唔，这真不道德"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min19b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min19b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6900.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 51)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……舔」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……舔」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4571.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 52)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 53)']
[cm]
　好舒服……
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="好舒服……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6901.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 54)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唉喽……噼加，唉喽……嗯，啾唔……唉喽，嗯，唉喽」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唉喽……噼加，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6902.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 55)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哇哈，好甜……唉喽，唉喽，呸咯……唉喽，啾唔……唉喽」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哇哈，好甜……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6903.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 56)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯哼哼……最初否定这种玩法的朝日酱，露出很舒服的表情了啊？是不是？」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯哼哼……最初"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4572.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 57)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「又是新角色？这次是啥？」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「又是新角色？这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6904.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 58)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「如果舒服就老老实实说出来，这样我会让你更舒服的哦？来吧，呸喽呸喽」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「如果舒服就老老"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4573.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 59)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔……凑是不是熟练了？」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「唔……凑是不是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6905.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 60)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「因为我做了好多次了啊。小游感到舒服的地方也都知道了。嗯，唉喽……唉喽唉喽，噜喽喽……唉喽」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「因为我做了好多"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6906.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 61)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唉喽嗯，唉喽……唉喽，噜喽喽……唉喽，唉喽，嗯，唉喽……鲜奶油，好像不够用了」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唉喽嗯，唉喽…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4574.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 62)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……那现在已经是普通玩法了？」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊……那现在已"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 63)']
[cm]
　太好了……虽然很舒服，但一直都玩些不正常的可能会上瘾的……
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="太好了……虽然很舒服，但一直"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 64)']
[cm]
　嘛生奶油这种容易变质的食物也不是一直都能备着的。
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="嘛生奶油这种容易变质的食物也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min19c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min19c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6907.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 65)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「好，接下来是蜂蜜嘉年华了！噼哈——！」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「好，接下来是蜂"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se137.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4575.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 66)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「喂喂！？」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「喂喂！？」"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/y11_08a", 67)']
[cm]
　这次我身体的一部分被糖色盖住了。
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="这次我身体的一部分被糖色盖住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4576.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 68)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，不要啊，蜂蜜嘉年华这种就算了吧……」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不，不要啊，蜂"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6908.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 69)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「Honey——Sunrise·Festival的开场！」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「Honey——"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4577.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 70)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不要说英语了……」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不要说英语了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6909.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 71)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「小游的性欲到底在哪里？到底做什么才好呢？应该是蜂蜜吧？一般都是这个吧？应该会高兴的吧？」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「小游的性欲到底"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4578.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 72)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「一般的就行了」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「一般的就行了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min19d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min19d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6910.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 73)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唉喽嗯」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唉喽嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4579.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 74)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哇啊……」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哇啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 75)']
[cm]
　像顺滑液一样的液体包裹着的舌头，这感觉很滑腻。
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="像顺滑液一样的液体包裹着的舌"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6911.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 76)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唉喽……唉喽哦，啾啵……啊哈哈，好甜啊。唉喽哦……嗯唔，唉喽……」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唉喽……唉喽哦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6912.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 77)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呸喽，唉喽……嗯啾唔……唉喽，唉喽，唉喽……啾啵」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呸喽，唉喽……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4580.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 78)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……唔，唔……虽然，很舒服……」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈……唔，唔…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6913.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 79)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「而且因为是蜂蜜，所以还有让皮肤柔滑的效果」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「而且因为是蜂蜜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4581.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 80)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这种地方皮肤柔滑有什么意义……停下来啊」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这种地方皮肤柔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6914.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 81)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊哈哈。抱歉，你用这么可爱的表情说停手，就像以前的小游一样」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊哈哈。抱歉，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min19c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min19c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6915.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 82)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「所以起的是反效果啊。简直想让人更加疼爱你啊」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「所以起的是反效"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 83)']
[cm]
　又把蜂蜜浇上去了……这家伙完全没有停手的打算。
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="又把蜂蜜浇上去了……这家伙完"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4582.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 84)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不过是不是做出反应的我也有责任啊。嗯。我明白了我承认。这很舒服」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不过是不是做出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6916.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 85)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「太好了小游承认了！那我可得让你好好爽爽，期待一下吧」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「太好了小游承认"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min19d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min19d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6917.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 86)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘞喽……嗯，嘞喽……」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嘞喽……嗯，嘞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4583.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 87)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯……好舒服」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯……好舒服」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6918.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 88)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈，哈啊……嘞喽……嗯啾，嘞喽……嘞喽」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈，哈啊……嘞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6919.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 89)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾，啾，咯喽……咯喽，咯喽……嗯唔，咯喽……哈，哈……嗯啾」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾，啾，咯喽…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6920.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 90)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唉喽，嗯，唉喽，嗯嗯……美味……好甜……嘿嘿」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唉喽，嗯，唉喽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4584.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 91)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「凑一直都在努力让我开心的」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「凑一直都在努力"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6921.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 92)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「是吗？我一直都是这样的哦」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「是吗？我一直都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6922.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 93)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「其实也没有想太多，既然已经住在一起了就开心地过每一天吧……」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「其实也没有想太"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4585.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 94)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，每天」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，每天」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6923.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 95)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「每天……从此一直都在一起。每天都要过得开心点」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「每天……从此一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6924.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 96)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「谢谢你小游。谢谢你和我在一起。真的」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「谢谢你小游。谢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 97)']
[cm]
　到刚才为止一直笑嘻嘻的凑突然停下来了。
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="到刚才为止一直笑嘻嘻的凑突然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6925.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 98)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊……为啥说这些有些忧郁的话题呢……也不算是了。只是说每天都快乐的生活而已啊」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊……为啥说这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4586.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 99)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「说起来我也曾梦想着每天快乐地生活的」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「说起来我也曾梦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6926.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 100)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶？」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4587.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 101)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「本来遗书都写好了。能和凑在一起真的太好了。真的，每天都很快乐」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「本来遗书都写好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6927.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 102)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「喂，身上吐了这么多蜂蜜在说些什么啊」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「喂，身上吐了这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6928.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 103)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「什么啊，你是计划缓和气氛让我中途停下来吧。切，差点就中你的计了。就这么讨厌蜂蜜吗？」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「什么啊，你是计"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4588.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 104)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，是不怎么喜欢。只是被凑弄上去的时候一点都不讨厌，不过鲜奶油和蜂蜜还是算了吧」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，是不怎么喜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6929.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 105)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「还亏我特地准备了以为小游会喜欢的东西」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「还亏我特地准备"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4589.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 106)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我倒是想问问你怎么会觉得我喜欢这些东西的……」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我倒是想问问你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6930.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 107)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我生气了。接下来我要认真欺负你你就看着吧！」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我生气了。接下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 108)']
[cm]
　凑把蜂蜜瓶子丢走，然后一点一点地钻到我两脚间。明显就是想做到最后。
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="凑把蜂蜜瓶子丢走，然后一点一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 109)']
[cm]
　既然如此，我也，嗯，就让凑帮我做吧。我的恋人如此可爱。
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="既然如此，我也，嗯，就让凑帮"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min20a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min20a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.unit("本編/y11_08a", 110)']
[cm]
　这次凑像是要把剩下的蜂蜜舔完一样，一口含了进去。
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="这次凑像是要把剩下的蜂蜜舔完"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 111)']
[cm]
　舌头缠绕舔舐。虽然刚才是开玩笑的，但凑真的很熟练。
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="舌头缠绕舔舐。虽然刚才是开玩"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6931.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 112)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唉喽……啾」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唉喽……啾」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6932.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 113)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯——唉喽唉喽唉喽……唉喽……啾，啾啪」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯——唉喽唉喽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6933.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 114)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯唔……啾啪，啾噗，啾噗……嗯啾……呼哈」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯唔……啾啪，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6934.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 115)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈啊……嗯果然舔甜的东西的时候舌头的缠绕得更紧了吧？我觉得这是个好主意的」
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哈啊……嗯果然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4590.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 116)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「你最开始绝对不是这么想的吧？只是带着玩玩的心态的吧？」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「你最开始绝对不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6935.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 117)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哼，小游你怎么了嘛。摆出一副朝日的样子」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哼，小游你怎么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4591.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 118)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我明明就是朝日啊」
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我明明就是朝日"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6936.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 119)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「在我还不知道这个人身份的时候，觉得这个人太可爱了，将来一定能找到优秀的对象的，现在想起来，真是羞愧得要死了」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「在我还不知道这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4592.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 120)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我倒是没想到自己会被人这么想，有这回事？」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我倒是没想到自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6937.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 121)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「你看你来这里都这么受男生欢迎？被男生告白了多少次？被女孩子告白了多少次？」
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「你看你来这里都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4593.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 122)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真的不能比啊……」
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「真的不能比啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 123)']
[cm]
　用客观的数字比较就一目了然。
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="用客观的数字比较就一目了然。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6938.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 124)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「能独占这么有人气的女孩子，我真是幸福。来小游，叫两声」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「能独占这么有人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4594.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 125)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「绝对不要」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「绝对不要」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6939.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 126)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那我就让你叫。阿姆……啾噗，啾……」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「那我就让你叫。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4595.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 127)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔……嗯，哈啊……」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「唔……嗯，哈啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 128)']
[cm]
　总觉得被诱导到了奇怪的地方。
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="总觉得被诱导到了奇怪的地方。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 129)']
[cm]
　声音……应该是不太发的吧？虽然凑经常叫得很响，但我不知道别人是不是这样，也不知道出声本身是不是正常。
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="声音……应该是不太发的吧？虽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6940.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 130)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾呼，啾，啾噜噜……啾啪，嗯啾，啾……啾噜，啾啪」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾呼，啾，啾噜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6941.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 131)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啪，啵啾，嗯啾噜噜……啾噗，啾噜，嗯啾噜……啾噗嗯！」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾啪，啵啾，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4596.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 132)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔……」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 133)']
[cm]
　好舒服……从刚才开始一直在被舔，已然兴奋起来了。
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="好舒服……从刚才开始一直在被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6942.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 134)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哇啊……朝日露出这么寂寞的表情，真的像是和女孩子做一样。原来蕾丝和百合是这样的感觉的啊」
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哇啊……朝日露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 135)']
[cm]
　即使在说着话，凑也在用手上下摩擦着我身体的那里。
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="即使在说着话，凑也在用手上下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6943.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 136)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「朝日这个表情，应该有很多人想看上一眼的吧」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「朝日这个表情，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4597.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 137)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不要说了……真的会伤心的」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不要说了……真"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6944.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 138)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊啊，抱歉抱歉。我的倾向也有些奇怪了。那么，继续帮你做」
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊啊，抱歉抱歉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 139)']
[cm]
　再一次把我身体的那里含到嘴里，把我追逼到了高潮的临界点。
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="再一次把我身体的那里含到嘴里"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4598.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 140)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈啊……」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，哈啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6945.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 141)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯啾！啾噜！啾啵，嗯啾……咯喽喽喽……咯喽喽喽，咯喽，啾噜！」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯啾！啾噜！啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6946.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 142)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啵，啾啵，嗯啾！嗯啾呜呜……啾啪，啾啵，嗯啾！」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾啵，啾啵，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6947.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 143)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啪，啾噜……啾噗！啾，啾噜，啾啪，啾啵……嗯啾唔！」
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾啪，啾噜……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4599.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 144)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，要，要射了……！」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，要，要射了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6948.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 145)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啵！啾啵！啾啵嗯！啾啵，啾啵！啾啵嗯！」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾啵！啾啵！啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => false]], [%["fade" => "cut"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "effect/フラッシュH2"], "render" => false]], [%["fade" => "cut"]])']
[layopt layer=13 page=fore visible=false]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4600.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 146)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呀——哈啊啊……唔！」
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呀——哈啊啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => false]], [%["fade" => "cut"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "effect/フラッシュH"], "render" => false], %["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min20b.png"], "render" => true]], [%["fade" => "cut"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min20b.png"])']
[layopt layer=13 page=fore visible=false]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4601.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 147)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呼啊啊啊……啊啊啊啊啊……！」
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呼啊啊啊……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6949.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 148)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯姆！？嗯唔！嗯唔，嗯唔唔……嗯，咕嘟……呼哈……呼……」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯姆！？嗯唔！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_04"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg21c.png"], "render" => true]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg21c.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6950.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 149)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼呼……哈哈哈哈……太棒了……一下子就让朝日发出叫声了」
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼呼……哈哈哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 150)']
[cm]
　凑就这样看着露出一脸享受的表情的我。
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="凑就这样看着露出一脸享受的表"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 151)']
[cm]
　因为太过丢脸，我真心是不愿意承认。没错，我刚没出过声。
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="因为太过丢脸，我真心是不愿意"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_20"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4602.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 152)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不是哦。刚才，刚才只是面前有只蚊子飞过来有些惊讶了而已」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不是哦。刚才，"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_07"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6951.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 153)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶，不是吧？」
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶，不是吧？」"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4603.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 154)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真的。所以完全不是被凑弄出来的」
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「真的。所以完全"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 155)']
[cm]
　我装傻否认着。承认这点的话，感觉就像是自己的心被侵犯一样。
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="我装傻否认着。承认这点的话，"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_05"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6952.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 156)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「话说，冬天根本不可能有蚊子啊？」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「话说，冬天根本"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_09"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4604.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 157)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「有啊。一年就见一回。超高速飞的」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「有啊。一年就见"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_09"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6953.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 158)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哇啊，朝日居然说得这么一本正经……明明在公馆里绝对不会这么样子的」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哇啊，朝日居然"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_03"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4605.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 159)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哼——」
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哼——」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 160)']
[cm]
　但那也只是投下了新的战斗的火种而已。
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="但那也只是投下了新的战斗的火"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6954.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 161)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「明白了……那就再来一回」
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「明白了……那就"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_16"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4606.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 162)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶……」"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_05"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6955.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 163)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「再来一回。如果这次朝日你不发声的话就算你赢」
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「再来一回。如果"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_35"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4607.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 164)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真是……」
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「真是……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 165)']
[cm]
　还来吗。明明刚射完，还很敏感呢。
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="还来吗。明明刚射完，还很敏感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:300:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min20c.png"], "render" => true]], [%["fade" => "rule:300:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min20c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6956.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 166)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啵！啾啵！啾噜，嗯啾！啾噜，啾噜噜！」
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾啵！啾啵！啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4608.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 167)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「咿！我、我说了不行……不要，凑，等等……唔！哇，啊！」
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「咿！我、我说了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6957.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 168)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼……啾噗！啾噗，啾喽！嗯啾，啾，哈……嗯啾喽！啾啪！」
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼……啾噗！啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4609.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 169)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「抱，抱歉，还是不行……哈，不……！嗯要……嗯嗯」
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「抱，抱歉，还是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6958.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 170)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯呼……啾啵啾啵啾啵！嗯啾，啾，啾啪！」
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯呼……啾啵啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4610.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 171)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，不，抱歉，抱歉……哈，哈啊，嗯……啊」
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，不，抱歉，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6959.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 172)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾噗！啾噗！啾噜……唉喽唉喽……嗯啾，啾」
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾噗！啾噗！啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6960.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 173)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啵，啾噜，嗯啾……啾啪，啾啵，嗯啾」
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾啵，啾噜，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4611.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 174)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不行……声音停不下……所以，等等……」
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不行……声音停"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min20d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min20d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[msgshow]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6961.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 175)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唔……呼啊，咦，投降了？朝日，居然投降了耶」
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「唔……呼啊，咦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4612.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 176)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但这，我输的条件很明显，凑输的要素却是没有的吧……不行，这根本赢不了……」
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但这，我输的条"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 177)']
[cm]
　身体使不上劲，我慢慢放弃抵抗的时候，凑眼睛突然闪闪发光。
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="身体使不上劲，我慢慢放弃抵抗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 178)']
[cm]
　诶……不是吧，明明我都投降了……？
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="诶……不是吧，明明我都投降了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6962.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 179)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「朝日真可爱啊……这可是，即使女的也会迷上你啊。我本来还以为自己是性取向正常的，有些怪啊，啊哈哈……」
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「朝日真可爱啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4613.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 180)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呃，嗯……既然迷上我了就放过我行吗？」
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呃，嗯……既然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6963.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 181)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「但是刚才一直都在说谎，必须得惩罚一下」
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「但是刚才一直都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6964.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 182)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「所以现在我要把手指伸进去」
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「所以现在我要把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4614.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 183)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「住手！」
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「住手！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 184)']
[cm]
　但是凑的行动非常快。不是那种拖拖拉拉让人欲罢不能的样子，而是秒杀的那种神速，把自己的唾液涂到了我的后面。
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="但是凑的行动非常快。不是那种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6965.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 185)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「没关系没关系，放心前面也会给你弄的」
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「没关系没关系，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4615.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 186)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶，等等，舔上去很紧的，所以明明让你住手的……嗯！」
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶，等等，舔上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 187)']
[cm]
　一滑。凑的手指侵入了我的体内。
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="一滑。凑的手指侵入了我的体内"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6966.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 188)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呜哇……小游的里面，好暖和……」
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呜哇……小游的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4616.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 189)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜呜，呜……从来没有想过会被凑做这种事情……」
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呜呜，呜……从"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6967.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 190)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呀，抱歉，看到朝日的脸不由得就觉醒了来着。但是没关系，我只给朝日做这种事情而已」
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呀，抱歉，看到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4617.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 191)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我是男的」
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我是男的」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6968.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 192)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这样啊，男孩子吗。那半途而废，朝日应该也很不爽，我帮你做到最后吧」
*__tsuki_read_192
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这样啊，男孩子"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 193)']
[cm]
　已经够了……但我觉得自己只能说「没关系没关系」，所以还是放弃了抵抗。
*__tsuki_read_193
[eval exp="global.QReader.arm()"]
[p page="已经够了……但我觉得自己只能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min20c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min20c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6969.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 194)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啵！嗯啾，啾啪！啾呜呜，嗯啾……啾啵，嗯啾噜！」
*__tsuki_read_194
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾啵！嗯啾，啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6970.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 195)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯啾！啾呜呜……嗯？啾啪，啾……嗯呼呼，虽然有些累但是还是很带感啊」
*__tsuki_read_195
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯啾！啾呜呜…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6971.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 196)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾噜，啾啪，啾唔，嗯啾……啾，嗯啾，啾叭，啾叭！」
*__tsuki_read_196
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾噜，啾啪，啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4618.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 197)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈啊……啊，呼啊……又，又要……」
*__tsuki_read_197
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，哈啊……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 198)']
[cm]
　慢慢渗上来的射精感。手已经使不上劲，我只能不断发出娇喘声。
*__tsuki_read_198
[eval exp="global.QReader.arm()"]
[p page="慢慢渗上来的射精感。手已经使"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6972.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 199)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾噗！啾啵！啾噜！啾噜噜……嗯啾！」
*__tsuki_read_199
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾噗！啾啵！啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4619.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 200)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，不，不行了……哈，哈啊，嗯，咕……！」
*__tsuki_read_200
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，不，不行了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6973.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 201)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啪！啾啵！啾啪，啾啪，啾噜噜」
*__tsuki_read_201
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾啪！啾啵！啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6974.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 202)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啵！啾噗噗！啾噜噜！啾唔唔！」
*__tsuki_read_202
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啾啵！啾噗噗！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => false]], [%["fade" => "cut"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "effect/フラッシュH2"], "render" => false], %["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min20d.png"], "render" => true]], [%["fade" => "cut"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min20d.png"])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4620.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 203)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「射、射了……啊，呼啊啊啊啊啊！」
*__tsuki_read_203
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「射、射了……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 204)']
[cm]
　冲击的瞬间，我懊悔自己（第二次）让凑看到了自己本世纪罕见的享受的表情。
*__tsuki_read_204
[eval exp="global.QReader.arm()"]
[p page="冲击的瞬间，我懊悔自己（第二"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => false]], [%["fade" => "cut"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min20e.png"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["file" => "effect/フラッシュH"], "render" => false]], [%["fade" => "cut"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min20e.png"])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4621.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 205)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呀，嗯！嗯，呀啊……！啊，啊啊啊啊啊！」
*__tsuki_read_205
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呀，嗯！嗯，呀"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6975.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 206)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「咕嘟……啾噜噜……咕嘟！咕嘟，咕嘟……咕嘟嗯……啾……」
*__tsuki_read_206
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「咕嘟……啾噜噜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 207)']
[cm]
　凑吸吮已经第二次超过临界点的我的部分，直到把最后一滴抽了出来。
*__tsuki_read_207
[eval exp="global.QReader.arm()"]
[p page="凑吸吮已经第二次超过临界点的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6976.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 208)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼啊……朝日，这次量怎么这么少？」
*__tsuki_read_208
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「呼啊……朝日，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4622.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 209)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这当然了……已经不行了……」
*__tsuki_read_209
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这当然了……已"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="savefilter" arg="0"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg21c.png"], "render" => true]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg21c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y11_08a", 210)']
[cm]
　不如说一时半会不行了……即使明天凑要求再来，只能对不起了……
*__tsuki_read_210
[eval exp="global.QReader.arm()"]
[p page="不如说一时半会不行了……即使"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_14"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6977.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 211)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「朝日，能做我的女朋友吗？」
*__tsuki_read_211
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「朝日，能做我的"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_06"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4623.ogg")']
[eval exp='global.QReader.unit("本編/y11_08a", 212)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「凑大人一直都是我的朋友……」
*__tsuki_read_212
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「凑大人一直都是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y11_08a", 213)']
[cm]
　被凑做了人生第三次的告白，但这次我只能敬谢不敏了。
*__tsuki_read_213
[eval exp="global.QReader.arm()"]
[p page="被凑做了人生第三次的告白，但"]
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
[jump storage="scenario/本編/y12_01a.ks" target="*MAIN"]
