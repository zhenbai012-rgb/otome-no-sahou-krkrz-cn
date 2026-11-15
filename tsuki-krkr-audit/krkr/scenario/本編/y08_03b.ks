; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/y08_03b", 0)']
[scenetitle arg="\"本姑娘是城镇的公主（开玩笑的）（《我们没有翅膀》明日香口头禅）\"|\"8月中旬\""]
[eval exp='global.SceneName = "本姑娘是城镇的公主（开玩笑的）（《我们没有翅膀》明日香口头禅）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/y08_03b")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/y08_03b"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/y08_04a.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg22b.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg22b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopbgm]
[playbgm storage="data1/音楽/bgm53.ogg"]
[eval exp='global.QReader.unit("本編/y08_03b", 0)']
[cm]
　然后我们所抵达的地方，宛如欢迎柳之濑家的小凑凯旋的阅兵式一般（注：本章节标题中的“开玩笑的”来自Navel作品《我们没有翅膀》里渡来明日香的口头禅，恰好明日香和凑两人的CV都是森谷实园）。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="然后我们所抵达的地方，宛如欢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x026001.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 1)']
[cm]
[font size=20 color=0xffffff]【精肉店的主人】[resetfont][r]「哟，凑！回来了吗。都市生活怎么样，嗯？到联谊会的时候也叫上大叔我一个吧」
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="【精肉店的主人】「哟，凑！回"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 2)']
[cm]
　虽然以前听说她在商业街的熟人很多，果然如此。凑仅仅路过下，大家都很热情地从店里向她打招呼。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="虽然以前听说她在商业街的熟人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y116001.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 3)']
[cm]
[font size=20 color=0xffffff]【鲜魚店的老板娘】[resetfont][r]「哎呀，小凑，欢迎回来啊！想死我了，还好吗？有联谊会的时候也叫上大妈我哦」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【鲜魚店的老板娘】「哎呀，小"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 4)']
[cm]
　这样的凑让我感到骄傲。能让周围都露出笑容，这就是我的青梅竹马。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="这样的凑让我感到骄傲。能让周"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x146001.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 5)']
[cm]
[font size=20 color=0xffffff]【蔬果店的老人】[resetfont][r]「啊，柳之濑家最小的孩子啊。好久不见，变漂亮了嘛。联谊的话叫上老夫我一个啊」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="【蔬果店的老人】「啊，柳之濑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 6)']
[cm]
　凑也挥舞着双手，三步并作两步地跑来跑去，和别人谈话时的表现，可以说是完全停不下来。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="凑也挥舞着双手，三步并作两步"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "3_", "file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]]], [])']
[eval exp='global.QActors.update(2, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "3_", "file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6196.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 7)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我回来了，大叔！大妈，我精神着呢！大爷，谢谢！另外大家联谊联谊的，好烦啊！」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我回来了，大叔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 8)']
[cm]
　这才是凑。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="这才是凑。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 9)']
[cm]
　我怀念起了过去。
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="我怀念起了过去。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 10)']
[cm]
　对啊，虽然凑在菲利亚学院在意着那些小肚鸡肠的同学们的眼光，在教室角落忍受着，连口大气都不敢喘，但眼前的才是柳之濑凑本来的样子啊。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="对啊，虽然凑在菲利亚学院在意"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 11)']
[cm]
　是以前的我曾经追逐过的，那个可爱帅气的背影。
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="是以前的我曾经追逐过的，那个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "名波七愛/", "file1" => "NAN_", "file2" => "S_", "file3" => "1_", "file4" => "0_", "file5" => "00", "x" => "390", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_00.png"]], %["kind" => "actor", "id" => 2, "props" => %["x" => "890"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "名波七愛/", "file1" => "NAN_", "file2" => "S_", "file3" => "1_", "file4" => "0_", "file5" => "00", "x" => "390", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_00.png"], "avg")']
[eval exp='global.QActors.update(2, %["x" => "890"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6073.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 12)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「大藏游星……你在看什么」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「大藏游星……你"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4362.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 13)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，凑果然很厉害啊，这么多人喜欢她。凑也有走着走着就碰到熟人的感觉吧」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，凑果然很厉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6074.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 14)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「啊？你居然胆敢把我家的大小姐当成狗，你这公狗。当心我把你那短小包茎的小鸡鸡变成香肠喂给杜伯曼犬」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「啊？你居然胆敢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "1_", "file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_02.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "1_", "file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6197.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 15)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「七爱——？怎么了——？」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「七爱——？怎么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6075.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 16)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「没啥，有个用暧昧的眼光盯着大小姐的色狼，稍微警告了他一下」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「没啥，有个用暧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 17)']
[cm]
　谁，她说谁啊。
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="谁，她说谁啊。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_04.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6198.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 18)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「小游，今天想吃什么？如果你有什么想吃的话，我买菜」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「小游，今天想吃"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4363.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 19)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶？什么都行」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶？什么都行」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 20)']
[cm]
　香肠除外。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="香肠除外。"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4364.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 21)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「……咦？难道说，凑给我做吗？」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「……咦？难道说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "0_", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "0_", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6199.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 22)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「好不容易回到自己家的厨房了。不在此刻大展身手，那女人味要到什么时候才所有长进啊，不是吗？」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「好不容易回到自"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4365.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 23)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哇，好期待啊」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哇，好期待啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6076.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 24)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「不好意思。能给我猪肉吗」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「不好意思。能给"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x026002.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 25)']
[cm]
[font size=20 color=0xffffff]【精肉店的主人】[resetfont][r]「啊，哦哦，柳之濑小姐家的仆从啊。打算怎么办，红烧？咖喱？」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【精肉店的主人】「啊，哦哦，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6077.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 26)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「仪式」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「仪式」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 27)']
[cm]
　名波小姐，没有叫这名字的料理。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="名波小姐，没有叫这名字的料理"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_y116002.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 28)']
[cm]
[font size=20 color=0xffffff]【鲜魚店的老板娘】[resetfont][r]「话说回来，小凑，那个人是你男朋友？」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【鲜魚店的老板娘】「话说回来"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4366.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 29)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "10", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_10.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "10", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_10.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6200.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 30)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这、这个人是……以前我说过的青梅竹马……」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这、这个人是…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y116003.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 31)']
[cm]
[font size=20 color=0xffffff]【鲜魚店的老板娘】[resetfont][r]「啊啊！这个人就是那个？初恋的？」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【鲜魚店的老板娘】「啊啊！这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "1_", "file5" => "17", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_17.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "1_", "file5" => "17", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_17.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6201.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 32)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「大、大妈、大妈，声音！声、声音太大了！」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「大、大妈、大妈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x146002.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 33)']
[cm]
[font size=20 color=0xffffff]【蔬果店的老人】[resetfont][r]「什么，这男孩就是柳之濑的那个继承人吗？」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="【蔬果店的老人】「什么，这男"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6202.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 34)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不，不是啦！不是啊，还没到那地步！
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「不，不是啦！不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "0_", "file5" => "15", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_15.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "0_", "file5" => "15", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_15.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6202a.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 35)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「等、等下，停，不要把事情闹大！现在还是很关键的时候！静静地看着我们就好啊！」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「等、等下，停，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]], %["kind" => "actor", "id" => 2, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp='global.QActors.update(2, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 36)']
[cm]
　手忙脚乱。
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="手忙脚乱。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 37)']
[cm]
　相比拘泥于通常礼节的我们而言，对老人都能视如朋友的凑，更像个大人。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="相比拘泥于通常礼节的我们而言"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y166001.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 38)']
[cm]
[font size=20 color=0xffffff]【女学生】[resetfont][r]「诶……？凑……？」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【女学生】「诶……？凑……？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 39)']
[cm]
　让现场更加混乱的，是裙子比东京的长十厘米的当地的学生们。
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="让现场更加混乱的，是裙子比东"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y166002.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 40)']
[cm]
[font size=20 color=0xffffff]【女学生】[resetfont][r]「诶诶！不会吧，真的是凑！你回来了！？」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【女学生】「诶诶！不会吧，真"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_3_0_04"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6203.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 41)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哦哦哦，小清！啊，海保——！哇啊啊，雨森也在——！诶，你们怎么都晒得这么黑啊——！喂，社团活动真积极啊，诶，什么社团？软式什么部？」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哦哦哦，小清！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y166003.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 42)']
[cm]
[font size=20 color=0xffffff]【女学生】[resetfont][r]「不是软式啦，我们不是拿着曲棍球棒吗，除曲棍球部以外还能是啥啊？」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【女学生】「不是软式啦，我们"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_3_2_04"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6204.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 43)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我知道——！曲棍球是这样的吧！像这样，然后这样，哗一下打出去的是吧！」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我知道——！曲"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_y166004.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 44)']
[cm]
[font size=20 color=0xffffff]【女学生】[resetfont][r]「凑，还是一如既往地随便啊。喂，你在这里呆多久？叫上大家一起玩吧，另外开联谊啊」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【女学生】「凑，还是一如既往"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 45)']
[cm]
　为啥这个街上的人不论男女老幼都执迷于联谊，这个问题先放一边。
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="为啥这个街上的人不论男女老幼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 46)']
[cm]
　那个同学兴奋地拉住凑的手，甚至能看到她闪闪发亮的眼睛。很容易想象到朴素的乡间和热闹的教室。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="那个同学兴奋地拉住凑的手，甚"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4367.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 47)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「凑在这里的学校也很有人气啊」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「凑在这里的学校"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "名波七愛/", "file1" => "NAN_", "file2" => "S_", "file3" => "1_", "file4" => "0_", "file5" => "05", "x" => "640", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "名波七愛/", "file1" => "NAN_", "file2" => "S_", "file3" => "1_", "file4" => "0_", "file5" => "05", "x" => "640", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6078.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 48)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「是『只』在这里的学校」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「是『只』在这里"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4368.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 49)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 50)']
[cm]
　名波小姐自言自语地嘟囔道。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="名波小姐自言自语地嘟囔道。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 51)']
[cm]
　因为是自言自语，所以我没法回答。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="因为是自言自语，所以我没法回"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 52)']
[cm]
　在现在的学校有些离群的凑，被这些旧友们知道的话，他们会怎么想呢。
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="在现在的学校有些离群的凑，被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 53)']
[cm]
　如果不是为了追上我的身影，凑现在也在这条街上，被所有人喜爱得闪闪发光吧。
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="如果不是为了追上我的身影，凑"]
[eval exp="global.QReader.after()"]
[playbgm storage="data1/音楽/bgm32.ogg" time="5000"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "x" => "640", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "x" => "640", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6079.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 54)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「你这天真的脑子总算是稍微理解了吧？」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「你这天真的脑子"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4369.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 55)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 56)']
[cm]
　突然就对我发问。名波小姐现在直视着我，原来刚才那不是自言自语啊。
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="突然就对我发问。名波小姐现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6080.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 57)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「为什么，我对于大藏游星的存在不能欣然接受」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「为什么，我对于"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_11"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4370.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 58)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 59)']
[cm]
　明白了，我理解了，只要在这条街上总能意识到的。
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="明白了，我理解了，只要在这条"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 60)']
[cm]
　我自己，现在也是设身处地能感受到。
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="我自己，现在也是设身处地能感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_02.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6081.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 61)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「我也知道这只是嫉妒而已。说实话，凑大小姐一直倾慕的对象不可能是低劣的人，我的脑子还是能理解的」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「我也知道这只是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6082.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 62)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「但是不能接受，不甘心。如果没有被名为大藏游星的偶像所迷惑的话，大小姐至今都不会暴晒于无聊的嫉妒和蔑视之下，而是心平气和地生活着」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「但是不能接受，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6083.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 63)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「那帮卑劣、趾高气扬的人……！哼，上流阶级什么的就是一坨屎。凑大小姐就应该一直在这里。我只希望她能一直做我们的灰姑娘」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「那帮卑劣、趾高"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6084.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 64)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「为了大藏游星穿上玻璃鞋，飞到城内的社交圈里真是错误」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「为了大藏游星穿"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4371.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 65)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「名波小姐……我……」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「名波小姐……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6085.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 66)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「你还道歉？伪娘加阳痿的家伙。如果你道歉的话，大小姐最大的愿望就终于到达空虚的悲惨结局了。只有这我是绝对不能原谅的」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「你还道歉？伪娘"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6086.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 67)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「七爱很讨厌大藏游星。杀七回都不够。但是──」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「七爱很讨厌大藏"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6087.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 68)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「——我已经明白了。其实是很久以前就明白了」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「——我已经明白"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6088.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 69)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「思念着你时的大小姐，是最光彩照人的」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「思念着你时的大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 70)']
[cm]
　这句话，名波小姐是咬牙切齿说出口的。
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="这句话，名波小姐是咬牙切齿说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6089.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 71)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「渣渣！」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「渣渣！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 72)']
[cm]
　然后把无处发泄的愤怒集中在脚上，踩上刚刚碎裂的地砖。
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="然后把无处发泄的愤怒集中在脚"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4372.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 73)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「……同感」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「……同感」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 74)']
[cm]
　因为禁止我道歉，所以至少称赞了下凑的美丽。
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="因为禁止我道歉，所以至少称赞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6090.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 75)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「这样啊，好巧……原来你也讨厌大藏游星……」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「这样啊，好巧…"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[stopbgm]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4373.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 76)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「…………」"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4374.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 77)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不、不对啊？我同意的不是那句，是凑最光彩照人那句哦？」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不、不对啊？我"]
[eval exp="global.QReader.after()"]
[playbgm storage="data1/音楽/bgm22.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_09.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6091.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 78)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「哈～啊？就凭你这新来的天真吉娃娃混蛋，知道我家大小姐什么啊？别蹬鼻子上脸了，我砍了你啊，把你的菊花用蛤蜊堵上沉到琵琶湖底去啊」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「哈～啊？就凭你"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_14"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4375.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 79)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「请、请手下留情啊，前辈」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「请、请手下留情"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["x" => "390"]], %["kind" => "actor", "id" => 2, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "3_", "file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["x" => "390"], "avg")']
[eval exp='global.QActors.update(2, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "3_", "file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6205.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 80)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「久等了——！呀，曲棍球很难啊……」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「久等了——！呀"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6206.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 81)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……嗯？怎么了，你们俩。这什么气氛」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……嗯？怎么了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 82)']
[cm]
　疑问之下，我和名波小姐一瞬间互相看了一眼。
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="疑问之下，我和名波小姐一瞬间"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 83)']
[cm]
　这可能也是世间眼神交流的一种。
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="这可能也是世间眼神交流的一种"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4376.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 84)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「也没什么，稍微说了些关于凑的话题」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「也没什么，稍微"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6207.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 85)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶？诶？什么话题？我，难道被人搞恶作剧贴纸条了？」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶？诶？什么话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_1_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6092.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 86)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「不值一提的事罢了。来，大小姐，继续走吧」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「不值一提的事罢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "1_", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_07.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "1_", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_1_07.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6208.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 87)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶诶诶诶诶，等等！哪？喂，到底贴哪了！七爱——！小游——！」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶诶诶诶诶，等"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]], %["kind" => "actor", "id" => 2, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp='global.QActors.update(2, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 88)']
[cm]
　步行在黄昏时分的商业街，我再一次觉得来这里真好。
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="步行在黄昏时分的商业街，我再"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 89)']
[cm]
　比以前更加喜欢凑和名波小姐了。
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="比以前更加喜欢凑和名波小姐了"]
[eval exp="global.QReader.after()"]
[font size="5:5"]
[faceimg file="名波七愛/NAN_F_1_0_08"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6093.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 90)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「哇，好恶心。总觉得短小包茎的童贞男在看着这边，那家伙是不是误会了什么。糟糕，在看在看在看胸部，恶心恶心恶心。啊——皮肤要烂了，啊——好想报警啊——」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「哇，好恶心。总"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.unit("本編/y08_03b", 91)']
[cm]
　嗯，嘛，似乎对方对我的看法和我的不一样。
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="嗯，嘛，似乎对方对我的看法和"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg22c.png"], "render" => true]], [%["fade" => "anime:1500:アニメーション/シャッター昼_縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg22c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm11.ogg"]
[eval exp='global.QReader.unit("本編/y08_03b", 92)']
[cm]
　这之后到了医院，与柳之濑的主人──凑家的大叔相隔数年的再会。
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="这之后到了医院，与柳之濑的主"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 93)']
[cm]
　我们受到了热烈欢迎，一直到会面时间结束为止，大概连着谈了两个小时。
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="我们受到了热烈欢迎，一直到会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 94)']
[cm]
　拿出一升的瓶装酒，让名波小姐换上女仆装，痛心于父亲的痴态而不断发出悲鸣的凑，几乎热闹得让人忘了这里是医院了。
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="拿出一升的瓶装酒，让名波小姐"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4377.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 95)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「大叔，好精神啊」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「大叔，好精神啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "名波七愛/", "file1" => "NAN_", "file2" => "S_", "file3" => "0_", "file4" => "0_", "file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_0_0_06.png"]], %["kind" => "actor", "id" => 2, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "3_", "file4" => "0_", "file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "名波七愛/", "file1" => "NAN_", "file2" => "S_", "file3" => "0_", "file4" => "0_", "file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_0_0_06.png"], "avg")']
[eval exp='global.QActors.update(2, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "3_", "file4" => "0_", "file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6209.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 96)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我已经不堪回首了……」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我已经不堪回首"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 97)']
[cm]
　听说是心力交瘁，原本健健康康的凑倒是更显得憔悴。
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="听说是心力交瘁，原本健健康康"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "17", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_0_0_17.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "17", "storage" => "dpng_fixed/data3/立ち絵/名波七愛/nan_s_0_0_17.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6094.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 98)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「因为凑大人的笑容，是比化学品更好的极品提神剂啊。凑大人笑的话，哭泣的孩子会乐上天的」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「因为凑大人的笑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "2_", "file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_2_08.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "2_", "file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_3_2_08.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6210.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 99)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我几乎没怎么笑啊」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我几乎没怎么笑"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_08"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4378.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 100)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊哈哈」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊哈哈」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 101)']
[cm]
　说起来，凑只是在不断摆手否定而已。
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="说起来，凑只是在不断摆手否定"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]], %["kind" => "actor", "id" => 2, "props" => %["file0" => "none", "storage" => ""]]], [%["fade" => "rule:500:wipe_07:$02"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp='global.QActors.update(2, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm20.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30c.png"], "render" => true]], [%["fade" => "rule:500:wipe_07"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30c.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_x156001.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 102)']
[cm]
[font size=20 color=0xffffff]【凑的父亲】[resetfont][r]「哦哦哦，游星君！好久不见啊，你还真的来啦！呀，这真是可喜可贺啊，开酒」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【凑的父亲】「哦哦哦，游星君"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 103)']
[cm]
　大叔躺在病床上，但是气色出乎意外的好，看上去相当壮健。
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="大叔躺在病床上，但是气色出乎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x156002.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 104)']
[cm]
[font size=20 color=0xffffff]【凑的父亲】[resetfont][r]「呀啊，从女儿那听说了和大藏家的儿子再会的事情。我想无论如何都得和你交个朋友啊。可喜可贺可喜可贺，开酒开酒」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="【凑的父亲】「呀啊，从女儿那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 105)']
[cm]
　不如说精神一如既往。
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="不如说精神一如既往。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x156003.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 106)']
[cm]
[font size=20 color=0xffffff]【凑的父亲】[resetfont][r]「啊哈哈，病人的要求果然还是容易被满足的啊，幸好我说了要把你带过来见一面这无理的要求。来，开酒开酒」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="【凑的父亲】「啊哈哈，病人的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 107)']
[cm]
　不如说精神好得过头了。
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="不如说精神好得过头了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x156004.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 108)']
[cm]
[font size=20 color=0xffffff]【凑的父亲】[resetfont][r]「喂，孩子他妈在吗？今天大藏家的公子要来住，大家准备个盛大的派对给他接风洗尘。不过机会难得，先开了酒喝吧」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【凑的父亲】「喂，孩子他妈在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 109)']
[cm]
　不如说大概只是想喝酒而已。
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="不如说大概只是想喝酒而已。"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_3_0_15"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6211.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 110)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊啊啊真好难为情！小游，还是回去吧。父亲，明天我一个人来吧！」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊啊啊真好难为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 111)']
[cm]
　凑把大叔的一升瓶装酒夺走，拽拉着我的手，她一直都被这场闹剧弄得手足无措。
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="凑把大叔的一升瓶装酒夺走，拽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x156005.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 112)']
[cm]
[font size=20 color=0xffffff]【凑的父亲】[resetfont][r]「哈……我家只有三个女儿，所以总想找个能一起宿醉的[ruby text="年轻人"]家伙啊。瞄一眼？」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="【凑的父亲】「哈……我家只有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 113)']
[cm]
　大叔抱着酒瓶，不知道为啥几次三番往这边看。
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="大叔抱着酒瓶，不知道为啥几次"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x156006.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 114)']
[cm]
[font size=20 color=0xffffff]【凑的父亲】[resetfont][r]「话说回来，游星君，咱换个话题。你如果将来结婚，打算怎么叫妻子的父亲呢。爸爸？Daddy？武藏？哎呀漏嘴了，武藏不就是我的名字吗，啊哈哈！」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="【凑的父亲】「话说回来，游星"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_3_1_05"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6212.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 115)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「七爱，让那大叔闭嘴」
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「七爱，让那大叔"]
[eval exp="global.QReader.after()"]
[faceimg file="名波七愛/NAN_F_0_0_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6095.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 116)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「在七爱的心里，七爱一直都是凑大小姐的仆人……但论正式而言，七爱是老爷的仆人。如果被老爷解雇了，七爱就不能待在大小姐的身边了……」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「在七爱的心里，"]
[eval exp="global.QReader.after()"]
[faceimg file="名波七愛/NAN_F_0_0_07"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6096.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 117)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「啊老爷，老爷。晚饭时喝酒的话，就让我这卑劣的母狗陪着你吧。烟灰缸放两个怎么样」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「啊老爷，老爷。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 118)']
[cm]
　名波小姐擦着手迎合着权力阶级。
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="名波小姐擦着手迎合着权力阶级"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x156007.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 119)']
[cm]
[font size=20 color=0xffffff]【凑的父亲】[resetfont][r]「话说回来，游星君，和我家女儿进展到什么程度了」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="【凑的父亲】「话说回来，游星"]
[eval exp="global.QReader.after()"]
[font size="30:30"]
[eval exp='global.QFx.deferEffect("motion:振動")']
[faceimg file="柳ヶ瀬湊/MIN_F_3_1_05"]
[playse storage="data5/効果音/se105.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6213.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 120)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「喂！」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「喂！」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x156008.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 121)']
[cm]
[font size=20 color=0xffffff]【凑的父亲】[resetfont][r]「话说回来，游星君，凑房间的备用钥匙给你」
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="【凑的父亲】「话说回来，游星"]
[eval exp="global.QReader.after()"]
[font size="30:30"]
[eval exp='global.QFx.deferEffect("motion:振動")']
[faceimg file="柳ヶ瀬湊/MIN_F_3_0_05"]
[playse storage="data5/効果音/se105.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6214.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 122)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「喂！」
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「喂！」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x156009.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 123)']
[cm]
[font size=20 color=0xffffff]【凑的父亲】[resetfont][r]「话说回来，游星君，如果有联谊的预定的话，叫上我一个」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="【凑的父亲】「话说回来，游星"]
[eval exp="global.QReader.after()"]
[font size="30:30"]
[eval exp='global.QFx.deferEffect("motion:振動継続")']
[faceimg file="柳ヶ瀬湊/MIN_F_3_2_05"]
[playse storage="data5/効果音/se106.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6215.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 124)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「Ondoria！（注：本是假面骑士剑里一句胡话，后成为网络流行语，用于各种说胡话的场合）」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「Ondoria"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[eval exp='global.QReader.unit("本編/y08_03b", 125)']
[cm]
　然后我们被护士训斥了，说安静一点。
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="然后我们被护士训斥了，说安静"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QReader.unit("本編/y08_03b", 126)']
[cm]
　但笑了很多。
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="但笑了很多。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 127)']
[cm]
　如果这个人成为我的义父，每天回家也会很开心的吧。
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="如果这个人成为我的义父，每天"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 128)']
[cm]
　等我成年的时候，用博纳的葡萄酒跟他干一杯吧。
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="等我成年的时候，用博纳的葡萄"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min05a.png", "imgfilter" => "none"], "render" => true]], [%["fade" => "anime:1500:アニメーション/シャッター昼_縦:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min05a.png", "imgfilter" => "none"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm23.ogg"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4379.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 129)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是，嗯，这房间也那个了」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但是，嗯，这房"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6097.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 130)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「确实」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「确实」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min05b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min05b.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6216.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 131)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「对不起」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「对不起」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 132)']
[cm]
　位于柳之濑家的凑的房间，有着如同洞房一般的室内装饰。
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="位于柳之濑家的凑的房间，有着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 133)']
[cm]
　怎么看都觉得是大叔一手打造的装潢啊。
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="怎么看都觉得是大叔一手打造的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6098.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 134)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「老爷对女儿的过度保护真让人头疼」
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「老爷对女儿的过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 135)']
[cm]
　等等，名波小姐。过度保护的意思是保护过了度。但是这真的可以称为「保护」吗？
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="等等，名波小姐。过度保护的意"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min05b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min05b.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6217.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 136)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我可不想碰这些东西。七爱，抱歉能收拾一下吗」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我可不想碰这些"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6099.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 137)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「喀拉喀拉喀拉喀拉……！」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「喀拉喀拉喀拉喀"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 138)']
[cm]
　名波小姐一边咬牙切齿，一边用指甲抓着自己，无视凑的指示而拼死抵抗着。
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="名波小姐一边咬牙切齿，一边用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 139)']
[cm]
　啊啊，原来如此……柳之濑的老爷，特地吩咐过不能收拾是吧……
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="啊啊，原来如此……柳之濑的老"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min05d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min05d.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6218.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 140)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哇啊——嗯，武藏这没品的！在青春期的女儿的房间里，不要扔这种东西啊」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「哇啊——嗯，武"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4380.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 141)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊哈哈……我觉得是很令人高兴的父亲啊」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊哈哈……我觉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6219.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 142)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这是因为你只是围观群众所以才这么说的，你试试成为那个人的孩子看看」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这是因为你只是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6220.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 143)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊！不！不是那种，没什么别的意思！不是爸爸或者daddy或者武藏什么这种意思！」
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊！不！不是那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 144)']
[cm]
　我还什么都没说，凑就自言自语地辩解起来。
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="我还什么都没说，凑就自言自语"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min05a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min05a.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6221.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 145)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「但是，嗯……小游和父亲一起吃早饭的场景，稍微想象一下就很好笑啊。我盯」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「但是，嗯……小"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4381.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 146)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，这，就算你看我……」
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不，这，就算你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6100.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 147)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「喀拉喀拉喀拉喀拉！」
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「喀拉喀拉喀拉喀"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 148)']
[cm]
　名波小姐咬牙切齿，而矛头所指能让人微妙地感觉到有些变了。
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="名波小姐咬牙切齿，而矛头所指"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 149)']
[cm]
　沉浸在两种完全不同的视线下，从很多意义而言是一种煎熬。
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="沉浸在两种完全不同的视线下，"]
[eval exp="global.QReader.after()"]
[font size="5:5"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6101.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 150)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「你脸红个什么劲。难道是难为情？啊？明明是个无能别卖弄风骚了童贞男。什么啊，你这扭扭捏捏的。你是不是自以为很可爱啊。别蹬鼻子上脸，丑人国的丑王子」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「你脸红个什么劲"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4382.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 151)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是，说真的，我觉得真是个好父亲啊」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但是，说真的，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 152)']
[cm]
　因为我没有本质意义上的父亲，所以大概没有那种可以做评价的立场。
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="因为我没有本质意义上的父亲，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6222.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 153)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「是吗？那，小游这么说，大概就是这样吧」
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「是吗？那，小游"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 154)']
[cm]
　在我坚持己见的态度下，凑终于认同了。
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="在我坚持己见的态度下，凑终于"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 155)']
[cm]
　本来不需要这么麻烦地说服她的，她返乡这件事本身就是重视亲人的最大的证明。
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="本来不需要这么麻烦地说服她的"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min05b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min05b.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6223.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 156)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……谢谢……」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯……谢谢……"]
[eval exp="global.QReader.after()"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min05c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min05c.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6224.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 157)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「谢谢啊，小游。总觉得……这么说让我很高兴……」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「谢谢啊，小游。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4383.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 158)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「……凑？」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「……凑？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 159)']
[cm]
　怎么了。
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="怎么了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 160)']
[cm]
　因家人被称赞而感到高兴，大概谁都会这样。
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="因家人被称赞而感到高兴，大概"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 161)']
[cm]
　但刚累趴下的凑的这句「我很高兴」，和一般的那句话似乎有些不同。
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="但刚累趴下的凑的这句「我很高"]
[eval exp="global.QReader.after()"]
[font size="30:30"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6102.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 162)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「……！……！」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「……！……！」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[msgshow]
[eval exp='global.QReader.unit("本編/y08_03b", 163)']
[cm]
　名波小姐似乎是看出了事情的内因。用左右不对称的扭曲的不良少年一样的脸看着我，然后用甩下巴命令着我。
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="名波小姐似乎是看出了事情的内"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 164)']
[cm]
　于是试了下在曼切斯特时，帕朵拉老师教的略懂一些的读唇术。
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="于是试了下在曼切斯特时，帕朵"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 165)']
[cm]
（上啊，上啊混蛋。就是你，别这里发呆，真是派不上用处。赶紧安慰凑大小姐啊，你这废物）
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="（上啊，上啊混蛋。就是你，别"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 166)']
[cm]
　安慰？呃……是什么呢。虽然不太明白，我还是向凑发问了。
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="安慰？呃……是什么呢。虽然不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4384.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 167)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「没什么精神啊，发生什么事了吗？」
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「没什么精神啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min05a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min05a.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6225.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 168)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶，怎么了？没啥啊？」
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「诶，怎么了？没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 169)']
[cm]
　凑抬起头予以否定。
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="凑抬起头予以否定。"]
[eval exp="global.QReader.after()"]
[font size="30:30"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6103.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 170)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「呲！  呲！  呲！  呲！」
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「呲！  呲！ "]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[msgshow]
[eval exp='global.QReader.unit("本編/y08_03b", 171)']
[cm]
　这之后名波小姐的汗终于飞了过来，头剧烈地摇晃着。
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="这之后名波小姐的汗终于飞了过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 172)']
[cm]
（上啊！上啊童贞！我虽然安慰过不少次了，但也太多了，说实话没新鲜感了。今天轮到你了，上啊童贞！）
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="（上啊！上啊童贞！我虽然安慰"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4385.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 173)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那，个……」
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那，个……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4386.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 174)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「凑……难道说，大叔虽然看上去很精神……其实很危险吗……？」
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「凑……难道说，"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se023.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6104.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 175)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「（译：我是说安慰她！怎么把武藏说死了你这白痴！）」
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「（译：我是说安"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:横衝撃")']
[playse storage="data5/効果音/se105.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/y08_03b", 176)']
[cm]
　从名波小姐那飞来了一个纸巾盒，看来不对。
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="从名波小姐那飞来了一个纸巾盒"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min05d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min05d.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6226.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 177)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不是不是不是！当然不是这样！」
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「不是不是不是！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 178)']
[cm]
　不知何时低下头的凑，再次抬起头来予以否定。
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="不知何时低下头的凑，再次抬起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min05c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min05c.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6227.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 179)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊哈哈，让你误会了，抱歉抱歉」
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊哈哈，让你误"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min05b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min05b.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6228.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 180)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不是这样的，嗯就是，嗯……」
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「不是这样的，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 181)']
[cm]
　凑收起了微笑，似乎在寻找不是很深刻的话语。
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="凑收起了微笑，似乎在寻找不是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6229.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 182)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我家的武藏，最近似乎不太被人尊重。我听说这件事情以后，总觉得心里不是很爽」
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我家的武藏，最"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6105.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 183)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「……」
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 184)']
[cm]
　名波小姐默默点头。没错，似乎这才是凑的问题所在。
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="名波小姐默默点头。没错，似乎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 185)']
[cm]
　说起来，最近有传闻说柳之濑运输的经营状况不佳，逐渐受到来自内外不小的压力。
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="说起来，最近有传闻说柳之濑运"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6230.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 186)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我还以为像他那种个性的人是与心力交瘁无缘的呢，没想到这么纤细啊。也就是──」
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我还以为像他那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 187)']
[cm]
　──也就是，有可能，像他那种豪迈的人也到了胃痛的程度，柳之濑运输被逼到了危机的状況。
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="──也就是，有可能，像他那种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 188)']
[cm]
　但是，这谁都说不出口。
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="但是，这谁都说不出口。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 189)']
[cm]
　好久不见的大叔，大概瘦了不少。
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="好久不见的大叔，大概瘦了不少"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 190)']
[cm]
　但是这也没怎么说。
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="但是这也没怎么说。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6231.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 191)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「景气什么的，股票什么的，这种复杂的事情，说实在的，真的是不知道」
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「景气什么的，股"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 192)']
[cm]
　因为大家沉默不语，凑絮絮叨叨自言自语起来。
*__tsuki_read_192
[eval exp="global.QReader.arm()"]
[p page="因为大家沉默不语，凑絮絮叨叨"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6232.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 193)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我所知道的父亲，是每天早出晚归把企业做大做强，让地区经济更活跃，并且被某地的人们爱戴着的……父亲，是个这样的人」
*__tsuki_read_193
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我所知道的父亲"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6233.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 194)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「当然，我不知道，因为父亲的经营而受到损失下场糟糕的人，应该也是有的」
*__tsuki_read_194
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「当然，我不知道"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6234.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 195)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「被这种人心怀怒火说些闲话，嘛，也是没有办法的吧？但是啊」
*__tsuki_read_195
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「被这种人心怀怒"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6235.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 196)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「明明班里的孩子跟这事一点都没有关系，却不只对我，对父亲的公司也半开玩笑地说着坏话……」
*__tsuki_read_196
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「明明班里的孩子"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 197)']
[cm]
　凑在这里停了下来，叹了口气。
*__tsuki_read_197
[eval exp="global.QReader.arm()"]
[p page="凑在这里停了下来，叹了口气。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 198)']
[cm]
　像喜剧演员一样沉下肩，又马上直了起来。
*__tsuki_read_198
[eval exp="global.QReader.arm()"]
[p page="像喜剧演员一样沉下肩，又马上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min05a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min05a.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6236.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 199)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「算了不说了，这种抑郁沉闷的话题。对了，肚子饿了吗？」
*__tsuki_read_199
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「算了不说了，这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 200)']
[cm]
　然后她自己把话题结束了。
*__tsuki_read_200
[eval exp="global.QReader.arm()"]
[p page="然后她自己把话题结束了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6237.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 201)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「姐姐们，应该还在下面吃饭呢──」
*__tsuki_read_201
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「姐姐们，应该还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4387.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 202)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「凑真的成长了不少啊」
*__tsuki_read_202
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「凑真的成长了不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 203)']
[cm]
　所以我并没有结束话题。
*__tsuki_read_203
[eval exp="global.QReader.arm()"]
[p page="所以我并没有结束话题。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4388.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 204)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「『不幸和不合理，总是会根据它的大小成为一个人的养料的』。所以，生活中遭受的困难越大，我们自己也越会成长起来的」
*__tsuki_read_204
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「『不幸和不合理"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 205)']
[cm]
　依然从以前的友人那里现学现卖。
*__tsuki_read_205
[eval exp="global.QReader.arm()"]
[p page="依然从以前的友人那里现学现卖"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 206)']
[cm]
　过去他馈赠给了我，我也想把这种心情带给谁。
*__tsuki_read_206
[eval exp="global.QReader.arm()"]
[p page="过去他馈赠给了我，我也想把这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4389.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 207)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「努力成长中的凑，我会一直守护着的」
*__tsuki_read_207
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「努力成长中的凑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6238.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 208)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「…………」
*__tsuki_read_208
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min05c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min05c.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_min6239.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 209)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……嗯。你看着吧，我会加油的」
*__tsuki_read_209
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……嗯。你看着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg22d.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg22d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y08_03b", 210)']
[cm]
　这之后不久，我们终于睡着了。
*__tsuki_read_210
[eval exp="global.QReader.arm()"]
[p page="这之后不久，我们终于睡着了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 211)']
[cm]
　新鲜的感动与兴奋纷至沓来，这一天发生了很多事，也攒了不少旅途的疲劳。
*__tsuki_read_211
[eval exp="global.QReader.arm()"]
[p page="新鲜的感动与兴奋纷至沓来，这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 212)']
[cm]
　虽然也想熬夜不睡觉，但今天早点睡的话，明天就会长一点——
*__tsuki_read_212
[eval exp="global.QReader.arm()"]
[p page="虽然也想熬夜不睡觉，但今天早"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QReader.unit("本編/y08_03b", 213)']
[cm]
　──晚安，对面夜色中的伟大之人。
*__tsuki_read_213
[eval exp="global.QReader.arm()"]
[p page="──晚安，对面夜色中的伟大之"]
[eval exp="global.QReader.after()"]
[faceimg file="名波七愛/NAN_F_0_0_09"]
[playse storage="data5/効果音/se124.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6106.ogg")']
[eval exp='global.QReader.unit("本編/y08_03b", 214)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「喀拉喀拉喀拉喀拉……！」
*__tsuki_read_214
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「喀拉喀拉喀拉喀"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y08_03b", 215)']
[cm]
　顺便一提，这是名波小姐掐着睡着的我的脖子的声音。
*__tsuki_read_215
[eval exp="global.QReader.arm()"]
[p page="顺便一提，这是名波小姐掐着睡"]
[eval exp="global.QReader.after()"]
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
[jump storage="scenario/本編/y08_04a.ks" target="*MAIN"]
