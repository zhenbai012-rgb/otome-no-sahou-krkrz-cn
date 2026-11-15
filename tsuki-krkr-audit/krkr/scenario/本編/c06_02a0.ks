; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/c06_02a0", 0)']
[scenetitle arg="\"最喜欢陪睡的瑞穗大人的奇袭\"|\"6月上旬\""]
[eval exp='global.SceneName = "最喜欢陪睡的瑞穗大人的奇袭"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/c06_02a0")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/c06_02a0"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp='Q.copy(Q, "sys", "\\lk,0")']
[qlie tag="syssub" name="Avg_Create"]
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
[eval exp="1"]
[jump target="*SecneBack"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07c.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm00.ogg"]
[eval exp='global.QReader.unit("本編/c06_02a0", 0)']
[cm]
　泡完今天的治愈澡，打扫过卫生，一天就结束了
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="泡完今天的治愈澡，打扫过卫生"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 1)']
[cm]
　今天对于露娜大人来说会是美好的一天吧，虽然也有各种遗憾，但希望这天能成为对她将来可以大展身手不可或缺的一天。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="今天对于露娜大人来说会是美好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 2)']
[cm]
　我取下假发，把它戴到人台上，一边梳理一边想着这些。今天一天也辛苦了。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="我取下假发，把它戴到人台上，"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_4_1_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1167.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 3)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 4)']
[cm]
　话说那个，虽然找借口说每天都稍微要剪点头发，但是周围的人看到头发不会变长的我会怎么想啊。因此，我每天都真的要去剪短刘海。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="话说那个，虽然找借口说每天都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 5)']
[cm]
　哈啊，头发变轻后真是舒服。而且仔细看的话，后脑勺的头发也已经不短了。之后要多少个月才能长得和假发一样长啊。留长发还不到4个月，根本还不够。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="哈啊，头发变轻后真是舒服。而"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 6)']
[cm]
　如果留成齐颈短发不知道能不能蒙混过去。嗯，再过半年就说自己痛快地「剪发」了，用那个时候真头发留成的发型吧。太长的话感觉后好像会显得过于浓密。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="如果留成齐颈短发不知道能不能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 7)']
[cm]
　所以，还有半年的时间，拜托假发君陪伴在我身边吧。双手合十！
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="所以，还有半年的时间，拜托假"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 8)']
[cm]
　面对除了凑的那次，一直都很好地隐瞒了我的性别的伙伴，我恭敬地双手合十拜了拜。明天也拜托了。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="面对除了凑的那次，一直都很好"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se1014.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopbgm]
[playse storage="data5/効果音/se207.ogg" buf="2"]
[eval exp='global.QReader.unit("本編/c06_02a0", 9)']
[cm]
　谢谢假发君了，晚安。
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="谢谢假发君了，晚安。"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se228.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "花之宮瑞穂/", "file1" => "MIZ_", "file2" => "S_", "file3" => "5_", "file4" => "0_", "file5" => "00", "show" => "false", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "花之宮瑞穂/", "file1" => "MIZ_", "file2" => "S_", "file3" => "5_", "file4" => "0_", "file5" => "00", "show" => "false", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3027.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 10)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日？半夜打扰真是对不起，能不能开一下门？」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「朝日？半夜打"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se207.ogg" buf="2"]
[playse storage="data5/効果音/se1014.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 11)']
[cm]
　早上好。
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="早上好。"]
[eval exp="global.QReader.after()"]
[playbgm storage="data1/音楽/bgm04.ogg"]
[eval exp='global.QReader.unit("本編/c06_02a0", 12)']
[cm]
　啊哇哇哇是瑞穗大人。这可不能无视，必须马上带上假发。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="啊哇哇哇是瑞穗大人。这可不能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["show" => "false", "hide" => "true", "x" => "1100", "file0" => "朝日/", "file1" => "ASA_", "file2" => "S_", "file3" => "4_", "file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_05.png"]]], [])']
[eval exp='global.QActors.update(7, %["show" => "false", "hide" => "true", "x" => "1100", "file0" => "朝日/", "file1" => "ASA_", "file2" => "S_", "file3" => "4_", "file4" => "0_", "file5" => "05", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1168.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 13)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「马上就开门，请稍等一下」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「马上就开门，请"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 14)']
[cm]
　没办法了，只能把假发先凑合戴上，虽然应该不会掉下来，但还是稍微有点担心。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="没办法了，只能把假发先凑合戴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 15)']
[cm]
　还有胸罩……当然不能不穿啊。呜呜，明明跟瑞穗大人就隔着一扇门的距离，还必须要脱掉睡衣然后偷偷摸摸地穿上胸罩，真是羞人。
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="还有胸罩……当然不能不穿啊。"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se234.ogg" buf="1"]
[stopse buf="2"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "cutin/CUT014", "x" => "1600", "time" => "0"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "show" => "true", "storage" => "dpng_fixed/data12/立ち絵/花之宮瑞穂/miz_s_5_0_04.png"]], %["kind" => "actor", "id" => 7, "props" => %["file5" => "00", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_00.png"]]], [])']
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore left=1600 top=0]
[image layer=13 page=fore storage="dpng_fixed/data2/画像/cutin/cut014.png"]
[eval exp='global.QActors.update(1, %["file5" => "04", "show" => "true", "storage" => "dpng_fixed/data12/立ち絵/花之宮瑞穂/miz_s_5_0_04.png"], "avg")']
[eval exp='global.QActors.update(7, %["file5" => "00", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1169.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 16)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「久等了……穿着睡衣和您见面真是非常对不起」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「久等了……穿着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["x" => "640", "time" => "300"], "render" => false]], [])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 17)']
[cm]
　诶，瑞穗大人正在拿着枕头？
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="诶，瑞穗大人正在拿着枕头？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["x" => "-320", "time" => "300"], "render" => false]], [])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3028.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 18)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「唔嗯，穿着什么的我不在意的，是这个时间来找你的我不对」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「唔嗯，穿着什"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none", "x" => "640", "time" => "0"], "render" => false], %["kind" => "actor", "id" => 7, "props" => %["file5" => "01", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_01.png"]]], [])']
[layopt layer=13 page=fore visible=false]
[eval exp='global.QActors.update(7, %["file5" => "01", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1170.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 19)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「怎么了？有什么事吗」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「怎么了？有什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/花之宮瑞穂/miz_s_5_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/花之宮瑞穂/miz_s_5_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3029.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 20)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「嗯，我想和朝日说说话」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「嗯，我想和朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "00", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_00.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "00", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1171.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 21)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，好的，如果我可以的话。快请进」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，好的，如果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 22)']
[cm]
　话虽如此，但我的房间是供佣人住的，进来两个人显得稍微有些窄。
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="话虽如此，但我的房间是供佣人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_06.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_06.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1172.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 23)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「难道是有什么事要商量吗？」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「难道是有什么事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_0_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3030.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 24)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「谈不上是商量啦，最近，在帮露娜做衣服的朝日很忙对吧？」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「谈不上是商量"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "00", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_00.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "00", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1173.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 25)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……是的。因为那时候制作已经不剩多少时间了……但现在没有期限，可以慢慢来做了」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊……是的。因"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/花之宮瑞穂/miz_s_5_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/花之宮瑞穂/miz_s_5_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3031.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 26)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「是吗……感觉朝日光顾着衣服，好像把我都给忘了。所以有些寂寞的我来找你玩了」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「是吗……感觉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "16", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_16.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "16", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_16.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1174.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 27)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，不是的，我怎么可能会忘记瑞穗大人呢。在吃饭的时候我们不是一直都在见面吗」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不，不是的，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_2_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_2_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3032.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 28)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「但是朝日连吃饭的时候都一直在想着衣服的事吧？向你搭话也是心不在焉地应付着。朝日完全不理我，好寂寞啊」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「但是朝日连吃"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 29)']
[cm]
　这种说辞就好像是恋人……朋友是这样的吗？
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="这种说辞就好像是恋人……朋友"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se132.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/c06_02a0", 30)']
[cm]
　哈！仔细想想，在来这个公馆之前，我根本就没有什么朋友！也就是说跟我相比，更有社会经验的瑞穗大人的见解才是正确的吗？
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="哈！仔细想想，在来这个公馆之"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_2_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_2_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3033.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 31)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「我们是挚友吧？那么今晚可以一起睡吗？」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「我们是挚友吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 32)']
[cm]
　嗯，瑞穗大人错了。在『因为是挚友』之后如果还有解释那么姑且不论，但『因为是挚友所以可以一起睡』这个理论太奇怪了。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="嗯，瑞穗大人错了。在『因为是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 33)']
[cm]
　明确地说，一起睡是非常不好的。假发掉落的危险太高了，胸罩也会脱落下来。因为睡衣比女仆装更加单薄，所以一不小心被紧紧贴住的话，会暴露出我是男的。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="明确地说，一起睡是非常不好的"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/c06_02a0", 34)']
[cm]
　所以道歉婉拒吧，但是，要说听起来像那么回事的理由的话……
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="所以道歉婉拒吧，但是，要说听"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "00", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_00.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "00", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1175.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 35)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我房间的床比大家的要简陋，恐怕瑞穗大人会睡不惯，弄不好会影响到明天的课程。我可以稍微陪您聊聊天，所以今天就这样算了好吗？」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我房间的床比大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_2_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_2_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3034.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 36)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「但是我想和朝日试试一直聊到天亮是什么感觉嘛」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「但是我想和朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "09", "storage" => ""]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "09", "storage" => ""], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1176.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 37)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这样是不行的，我会被露娜大人和北斗小姐责备的」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这样是不行的，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_2_05.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "05", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_2_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3035.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 38)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「只是让我任性一次而已，有什么不行嘛。真是的，那我自己去睡到朝日的床上好了」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「只是让我任性"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "16", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_16.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "16", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_16.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1177.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 39)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶，不行啊瑞穗大人，今天请您听我的话吧，不要这样」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶，不行啊瑞穗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_2_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_2_01.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3036.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 40)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「如果我说，仅限今天要利用自己的身份让你听我的话呢？」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「如果我说，仅"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_04.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1178.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 41)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜。这、这样我会困扰的。但是拜托您放过我吧。这也会给北斗小姐带来麻烦的」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呜。这、这样我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/花之宮瑞穂/miz_s_5_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/花之宮瑞穂/miz_s_5_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3037.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 42)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「呵呵，从『听我的话吧』变成『拜托您放过我』了呢。那样的话，只要北斗允许了就可以吗？」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「呵呵，从『听"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "05", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_05.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "05", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_05.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1179.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 43)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶，难道说……」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶，难道说……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_0_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3038.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 44)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「嗯没错，已经得到北斗的许可了，她说只要不给朝日添麻烦的话就行了」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「嗯没错，已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 45)']
[cm]
　哇啊，露出了满意的微笑。也就是说，北斗小姐是已经预测到了我会拒绝，所以给了许可吗。
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="哇啊，露出了满意的微笑。也就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 46)']
[cm]
　「只要不给我添麻烦」，听她用这种说法，从立场上来说我很不好拒绝啊。但是我这边也事关人生未来，所以，只有一起睡是一定要避免的。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="「只要不给我添麻烦」，听她用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "13", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_13.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "13", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_13.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1180.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 47)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那个」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那、那个」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "1_", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_1_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "1_", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_1_00.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3039.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 48)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「嗯」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_04.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "04", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1181.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 49)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我明白了，一起睡吧」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我明白了，一起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data14/立ち絵/花之宮瑞穂/miz_s_5_1_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data14/立ち絵/花之宮瑞穂/miz_s_5_1_04.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3040.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 50)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「真的！？谢谢你，朝日」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「真的！？谢谢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "03", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_03.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "03", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_4_0_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1182.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 51)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但不是『睡觉』，只是一起在床上『躺着』而已。稍微聊聊天之后，今天就请回到自己的房间去吧。再说露娜大人也有规矩，所以请就这样放过我吧」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但不是『睡觉』"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_1_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/花之宮瑞穂/miz_s_5_1_03.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3041.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 52)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「嗯嗯，有些遗憾……但是，嗯，朝日愿意包容我的任性，这样就已经够了。只要能聊天就行了」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「嗯嗯，有些遗"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se1014.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07d.png"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["file0" => "none", "storage" => ""]], %["kind" => "actor", "id" => 7, "props" => %["file0" => "none", "storage" => ""]]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07d.png"])']
[eval exp='global.QActors.update(1, %["file0" => "none", "storage" => ""], "avg")']
[eval exp='global.QActors.update(7, %["file0" => "none", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 53)']
[cm]
　结果，还是一起躺在了床上。一定要注意，不能不小心睡着了。
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="结果，还是一起躺在了床上。一"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:1000:wipe_14:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm11.ogg"]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz04a.png"], "render" => true]], [%["fade" => "rule:1000:wipe_14:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz04a.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3042.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 54)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日好温柔」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「朝日好温柔」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 55)']
[cm]
　我们两个人并排横躺在狭窄的床上，瑞穗大人高兴地微笑了起来。
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="我们两个人并排横躺在狭窄的床"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3043.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 56)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「虽然我说了这么多任性话，但却感觉你完全没有嫌弃。明明是用了很强硬的方法来拜托你，最终你还是欣然答应了」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「虽然我说了这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1183.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 57)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「和瑞穗大人聊天我很喜欢。之所以说不要太晚，只是因为我在意瑞穗大人的生活规律会不会被打乱而已」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「和瑞穗大人聊天"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz04b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz04b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3044.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 58)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「真狡猾。嘴上这么说，朝日不也是，制作衣服的时候，每天都忙到很晚不睡，一直在逞强吧？」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「真狡猾。嘴上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1184.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 59)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜，被这么说我真是无言以对呢」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呜，被这么说我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3045.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 60)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「即使我担心地问你，你也只会回答『没事的』……朝日才是，总觉得只有自己没问题，那可不行哦？」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「即使我担心地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1185.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 61)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜呜。老实说，我的确是觉得只有自己没问题了。真是对不起」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呜呜。老实说，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3046.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 62)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「还有，你完全不理我，我好寂寞」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「还有，你完全"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1186.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 63)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这、这个即使道歉也不知道会不会被原谅，不过真是抱歉。下次有机会的时候，我会聚精会神地与瑞穗大人聊天的」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这、这个即使道"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz04c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz04c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 64)']
[cm]
　确实说的有些夸张了，这让最先提出话题的瑞穗大人噗嗤地笑了出来。
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="确实说的有些夸张了，这让最先"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 65)']
[cm]
　而且还轻轻地碰到我的额头了，那个，太近了。我好害怕假发会不会露馅。
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="而且还轻轻地碰到我的额头了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3047.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 66)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「呵呵，对不起，说了些坏心眼的话。因为朝日即使很困惑但还是在认真地回应我，让我非常高兴」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「呵呵，对不起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3048.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 67)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「还有……到时间了的话，我会好好回房间睡觉的」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「还有……到时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 68)']
[cm]
　瑞穗大人的脚慢慢地和我的脚重叠在一起。我慌乱地让身体俯卧，贴太紧会有露馅的危险，这很不好。
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="瑞穗大人的脚慢慢地和我的脚重"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz04a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz04a.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3049.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 69)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「但是太好了，朝日说很喜欢和我聊天，谢谢你一直都对我那么好」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「但是太好了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1187.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 70)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，是您一直对我那么好。从当初相遇开始就对我那么亲近，时常直爽地和我说话，时常又来帮助我……」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不，是您一直对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 71)']
[cm]
　对了，这是个好机会，试着问一下吧。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="对了，这是个好机会，试着问一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1188.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 72)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我想，时至今日您也应该在教室里交到东京的朋友了吧，但即使如此您还是对我特别亲密，理由是什么呢？」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我想，时至今日"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3050.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 73)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「理由？我认为友情是没有什么理由的」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「理由？我认为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "bg/BG_wh"], "render" => false]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "ev/MIZ01A", "imgfilter" => "mono"], "render" => false]], [])']
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/miz01a.png"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1189.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 74)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「因为我是在东京第一个和瑞穗大人说话的人吗？」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「因为我是在东京"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "bg/BG_wh"], "render" => false]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["file" => "none", "imgfilter" => "none"], "render" => false]], [])']
[layopt layer=11 page=fore visible=false]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3051.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 75)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「嗯……时机，也是成为好朋友的条件之一。但是不光是这个，不知为何，与其他朋友相比，我和朝日说话的时候胸口时常会发热」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「嗯……时机，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1190.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 76)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶？」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3052.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 77)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「并没有什么奇怪的意思……虽然这么说，但现在心也在砰砰地跳呢。对不起，我现在还没有真心想要和女孩子交往的打算」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「并没有什么奇"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3053.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 78)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「但是朝日在女孩子中是不是很有人气啊？和全是女性的歌剧团也不同，你身上有某种不可思议的吸引力……是眼睛？还是声音……？」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「但是朝日在女"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se134a.ogg" buf="1" loop="true"]
[eval exp='global.QReader.unit("本編/c06_02a0", 79)']
[cm]
　哇、唔哇哇。虽然以前我曾经想过「瑞穗大人难道会在无意识间察觉出我是男的么，啊哈哈」这种程度的事，难道说，这种可能其实很大？
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="哇、唔哇哇。虽然以前我曾经想"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/c06_02a0", 80)']
[cm]
　瑞穗大人很不擅长应对男性，在本家那边几乎没有和男性说过话。可是如果和自己没有认为是异性的异性说话，她会不会意识到些什么呢？
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="瑞穗大人很不擅长应对男性，在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 81)']
[cm]
　我因为最近一直都是这个打扮，所以没有怎么特别考虑过男女关系之类的事。但想到可能已经被怀疑，而且之前还发生过凑那样的事，我可不能太过乐观啊。
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="我因为最近一直都是这个打扮，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 82)']
[cm]
　真是头疼啊。至少要是能知道瑞穗大人讨厌男性的理由，而自己身上也有那样的部分的话，我说不定就能去自己极力去抑制了……
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="真是头疼啊。至少要是能知道瑞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3054.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 83)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日？难道说，你以为我是搞百合的人所以有点对我敬而远之了？」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「朝日？难道说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1191.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 84)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶？没这回事。即使您是百合，我也能和现在一样与瑞穗大人友好相处。如果您是认真的话，我也会认真地面对您做出回答的」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶？没这回事。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3055.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 85)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日还是太夸张了。但是好高兴，太好了，没有连朝日都讨厌我」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「朝日还是太夸"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 86)']
[cm]
「连？」瑞穗大人说了「连」？
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="「连？」瑞穗大人说了「连」？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3056.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 87)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「如果被朝日讨厌的话，我可能会真的一蹶不振」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「如果被朝日讨"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1192.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 88)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个，在这三个月里，我变得非常喜欢大家。即使我被从背后推到海里，也不会讨厌大家的」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个，在这三个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3057.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 89)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「谢谢你，我也不会讨厌朝日。就算你对我做了什么，我也会先去找自己的错」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「谢谢你，我也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 90)']
[cm]
　在被窝里，我感觉到自己的袖子被紧紧地抓住了。虽然开着空调，但被这样紧紧贴着，感觉还是有点热啊。
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="在被窝里，我感觉到自己的袖子"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3058.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 91)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「今后也做好朋友吧」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「今后也做好朋"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1193.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 92)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的，我也是。虽然现在立场不同，但是毕业后能一个人独立的话，我就能和瑞穗大人平等地聊天了」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好的，我也是。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3059.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 93)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「哈，真高兴！太好了，原来朝日不对我用敬语的一天总会到来啊，我很期待那一天」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「哈，真高兴！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 94)']
[cm]
　问题是毕业后还会不会和我关系这么好。只靠电话能不能继续蒙混过去呢……
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="问题是毕业后还会不会和我关系"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3060.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 95)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「今后三年间，肯定也会对朝日倾诉各种各样的事……」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「今后三年间，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1194.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 96)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的，没问题。但是我觉得您也可以去依靠露娜大人和其他的大小姐们呢」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好的，没问题。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3061.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 97)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「虽然跟露娜、凑和尤希也都很好说话，但是商量事情以及坦露烦恼的时候，还是最喜欢说给朝日听」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「虽然跟露娜、"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 98)']
[cm]
　说到这儿，瑞穗大人一副充满歉意的样子看着我。
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="说到这儿，瑞穗大人一副充满歉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3062.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 99)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「对不起。我说不定平常嘴上说想和朝日平等地说话，但其实却在内心依赖着现在的身份立场向朝日撒娇。因为，我知道朝日不会去讨厌也不会去否定我」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「对不起。我说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1195.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 100)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呵呵呵」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呵呵呵」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3063.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 101)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「诶？什么？」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「诶？什么？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1196.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 102)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呵呵呵呵」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呵呵呵呵」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3064.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 103)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「什、什么？为什么要笑？」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「什、什么？为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 104)']
[cm]
　她好像对我的反应感到很意外。是想要我更加明确地否定吗。
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="她好像对我的反应感到很意外。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 105)']
[cm]
　但是，就算想要否定瑞穗大人所说的「现在的立场」，之后还有三年要保持这种关系，所以就这样对她笑会比较好。
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="但是，就算想要否定瑞穗大人所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1197.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 106)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「因为瑞穗大人说了正在向我撒娇」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「因为瑞穗大人说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3065.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 107)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「嗯，我是说过」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「嗯，我是说过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1198.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 108)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真的能够让您对我撒娇吗？我只是觉得，印象中总是笑嘻嘻地劝告大家，调解矛盾的瑞穗大人，现在就像小孩子一样，很有趣呢」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「真的能够让您对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3066.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 109)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「唔」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「唔」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1199.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 110)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「说起来，除了我们两个人独处时以外，我还没有见过瑞穗大人对谁去撒娇啊。所以如果瑞穗大人能对我撒娇，那我就要好好欣赏一下别人所不知道的瑞穗大人。请再多对我撒些娇吧」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「说起来，除了我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz04c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz04c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.deferEffect("motion:頷き")']
[playse storage="data5/効果音/se216.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3067.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 111)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日欺负人」
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「朝日欺负人」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 112)']
[cm]
　她双手紧紧抱着我的腰，用柔弱的力量全力偎依到了我的怀里。自然地，瑞穗大人的额头碰到了我的假胸。
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="她双手紧紧抱着我的腰，用柔弱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 113)']
[cm]
　那个，不行啊，这很不妙啊。那里是胸垫啊，贴的太近的话会有暴露的危险。该怎么办啊。
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="那个，不行啊，这很不妙啊。那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3068.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 114)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「没错，要是在朝日面前，我也许可以变成小孩子呢。在其他人面前，这种事我是做不到的……其实，之前不能和朝日说话真的很寂寞，我可能很早就想要像这样对你撒娇了」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「没错，要是在"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/c06_02a0", 115)']
[cm]
　瑞穗大人的额头咕噜咕噜地摇晃着我的胸垫。感觉假胸马上就要暴露了，好害怕。
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="瑞穗大人的额头咕噜咕噜地摇晃"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 116)']
[cm]
　必须想办法，要想办法打破现状。如果换成稍微严肃一点的话题，说不定就可以摆脱这种撒娇的气氛……
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="必须想办法，要想办法打破现状"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3069.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 117)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「我感觉可以对朝日说任何事，想把我心中的全部都说给你听」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「我感觉可以对"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se132.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/c06_02a0", 118)']
[cm]
　哈！机会难得换个话题吧！既然瑞穗大人特意说了什么都可以说，我就试着问下我想到的事吧。
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="哈！机会难得换个话题吧！既然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 119)']
[cm]
　这是一件与我和瑞穗大人毕业后的关系也紧密相关的事。
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="这是一件与我和瑞穗大人毕业后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1200.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 120)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「如果什么都能问的话，有件事我从前就很在意了。为什么瑞穗大人会那么不擅长应对男性？」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「如果什么都能问"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3070.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 121)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「诶？男性？」
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「诶？男性？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 122)']
[cm]
　啊，大获成功。瑞穗大人撒娇的气氛烟消云散，表情虽然还很平静，但似乎是想起了不愉快的回忆，可以从眉毛那儿看到小小的阴翳。
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="啊，大获成功。瑞穗大人撒娇的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3071.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 123)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「不擅长应对男性的理由……虽然没有特别肯定的明确契机，但说不定是因为小的时候被男性骗过很多次……」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「不擅长应对男"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1201.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 124)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「骗……吗？像小孩子无心的玩笑那样的？」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「骗……吗？像小"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 125)']
[cm]
　瑞穗大人摇了摇头，表情并不是很高兴。
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="瑞穗大人摇了摇头，表情并不是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3072.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 126)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「上幼儿园的时候，有个老是找我麻烦的男孩子。他有时拽我的裙子，有时拿着我最讨厌的蜘蛛和蜈蚣靠近我……我非常讨厌这样」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「上幼儿园的时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 127)']
[cm]
　呃，瑞穗大人上的幼儿园应该也是有入园考试的、等级比较高的地方才对啊。即便是那种地方也有爱捉弄人的男孩子啊。不过这样看的话，应该是那个男孩子喜欢瑞穗大人吧？
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="呃，瑞穗大人上的幼儿园应该也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3073.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 128)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「那个男孩子在毕业典礼那天对我说要让我当他的新娘，完全搞不懂什么意思。为什么我一定要成为那个总是把我捉弄得很惨的人的新娘呢。所以，我明确地告诉他说，我非常讨厌他」
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「那个男孩子在"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se826.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/c06_02a0", 129)']
[cm]
　哇啊，虽然是自食其果，但那幼小的恋心被击沉了。
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="哇啊，虽然是自食其果，但那幼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz04b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz04b.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3074.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 130)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「不会有人被捉弄了之后还能一副高兴的样子吧？为什么男生会做那样的事情呢？那时我第一次产生了这样的疑问。我，很讨厌这种连谎话都算不上的，表里不一的言行举止」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「不会有人被捉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 131)']
[cm]
　万分抱歉。装扮成女孩子的我，是个非常表里不一的男人。
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="万分抱歉。装扮成女孩子的我，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3075.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 132)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「在之后的学校里也是，很多人明明跟我不怎么熟，就找到我家里，明明连话都没有聊过几句，就给我打电话。自顾自地把我牵扯进来，不加考虑就说喜欢我的人都不知道有多少了」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「在之后的学校"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3076.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 133)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「学习和服设计的时候，有个人明明对我说过自己没有恋爱感情，但我在竞赛中获得文部科学大臣奖的那天还是向我告白了，说是太过激动，抑制不住自己的感情了」
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「学习和服设计"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3077.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 134)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「虽然他觉得这时候告白不错，但我当时高兴的心情就像瞬间被泼了冷水一样。所以我在他告白到一半的时候，就明确地说了『之前一起学习真的很高兴，但我是绝对不会跟你交往的』」
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「虽然他觉得这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 135)']
[cm]
　好强，瑞穗大人好强。光是听着，我就能想到那些被发卡的人们的心情了，胸口好痛。
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="好强，瑞穗大人好强。光是听着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3078.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 136)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「在这样的经历重复过多次之后，我心里就开始认定男人都会说谎了。还有……第一次见面就看我的胸的人也不行……总是遇到那样的人，很讨厌呢」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「在这样的经历"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1202.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 137)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我已经明白了。问了这种难以启齿的事情，真是非常抱歉」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我已经明白了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 138)']
[cm]
　瑞穗大人似乎是心意已决，不会再动摇了。虽然很寂寞，不过毕业后还是互相打电话来保持联系吧。
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="瑞穗大人似乎是心意已决，不会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 139)']
[cm]
　不管怎么说，光是在她的话里，瑞穗大人就已经在毫不留情地甩掉所有接近的男人了。如果知道我是男人的话，一定会再也不理我的。
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="不管怎么说，光是在她的话里，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3079.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 140)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「啊，但是我现在也是，又给朝日打电话，又闯进你房间里……不是等于在做同样的事吗？」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「啊，但是我现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1203.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 141)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，不是，完全不一样。瑞穗大人情况是，明明自己很讨厌，却还有人会不请自来，但瑞穗大人能来我这儿玩，我感觉很高兴，所以是两码事」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，不是，完全"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz04a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz04a.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3080.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 142)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「谢谢，最喜欢你了。果然只要朝日在我身边的话，感觉一辈子单身也不错」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「谢谢，最喜欢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:横衝撃")']
[playse storage="data5/効果音/se207.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/c06_02a0", 143)']
[cm]
　她又紧紧地抱住了我。这已经不是理我不理我的程度了，现在的瑞穗大人纯粹是在向我撒娇。
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="她又紧紧地抱住了我。这已经不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 144)']
[cm]
　嗯，想象一下如此亲近我的人，态度发生180度转变，变得很讨厌我的场景，光是这样我的心就受不了啊……
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="嗯，想象一下如此亲近我的人，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3081.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 145)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「感觉如果是朝日的话，不管做出什么事，我都会接受的」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「感觉如果是朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 146)']
[cm]
　哪怕有一天挑明自己性别，大家说不定还能和我继续友好相处下去。这么天真的事我也想过，但唯独在瑞穗大人身上，是没这个可能性的。
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="哪怕有一天挑明自己性别，大家"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3082.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 147)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日？」
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「朝日？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1204.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 148)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呃？啊，是，真是对不起，我居然在瑞穗大人面前陷入沉思了」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呃？啊，是，真"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3083.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 149)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「唔嗯，不要在意。比起这个，我也有想问朝日的事，可以吗？」
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「唔嗯，不要在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1205.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 150)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「可以。只要是我能够回答的问题，不管什么都可以问」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「可以。只要是我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3084.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 151)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「嗯。那么我问了，朝日长得又可爱又有才能，有没有想过让这个实力为自己所用呢？」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「嗯。那么我问"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1206.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 152)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「为了自己吗。是的，我为了实现梦想，现在正在进行服装方面的学习」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「为了自己吗。是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz04c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz04c.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3085.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 153)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「唔嗯，不是那件事，那个……比如说演艺圈？之类的」
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「唔嗯，不是那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1207.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 154)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈啊」
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 155)']
[cm]
　娱乐界？因为这个词与我实在无缘，所以我发出茫然的声音作为回应。
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="娱乐界？因为这个词与我实在无"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1208.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 156)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那是指日本舞蹈之类的技艺吗？如果是那个的话，我多少有些心得」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那是指日本舞蹈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3086.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 157)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「虽然那个也能成一种武器，不过不是那个，而是更接近身边的……偶像？什么的」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「虽然那个也能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1209.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 158)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「偶像，这个离自己太远了，具体的想象不来。我想那种华丽的世界和我很不相称」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「偶像，这个离自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz04b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz04b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.deferEffect("motion:横衝撃")']
[playse storage="data5/効果音/se208.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3087.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 159)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「我觉得没有这回事！」
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「我觉得没有这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1210.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 160)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是，没有那回事」
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是，没有那回事"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/c06_02a0", 161)']
[cm]
　她抓住了我的肩摇晃了起来，不是胸真是太好了。差点就因为胸部密度不够大而暴露了。
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="她抓住了我的肩摇晃了起来，不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3088.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 162)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日有着足以通往娱乐界的外貌，也练习过技艺的话，说不定能以此为卖点。我想一定会很有人气的」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「朝日有着足以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1211.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 163)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这个实在是您太高看我了」
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这个实在是您太"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz04a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz04a.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3089.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a0", 164)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「不，我是真心这么想的，其实从我们第一次见面开始我就那么想了……」
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「不，我是真心"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 165)']
[cm]
　从第一次见面开始？
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="从第一次见面开始？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 166)']
[cm]
　难道说，这和瑞穗大人对我异常友好的原因有关吗？我也觉得她一直以来对我抱有的亲近之情已经有点过剩了。
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="难道说，这和瑞穗大人对我异常"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3090.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a0", 167)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日完全没有兴趣吗？女孩子的话，应该都向往过自己能够出现在电视屏幕上吧，你没有这么想过吗？」
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「朝日完全没有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a0", 168)']
[cm]
　我的话，不如说是在害怕自己的形象会作为罪犯呈现在荧屏上。
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="我的话，不如说是在害怕自己的"]
[eval exp="global.QReader.after()"]

*SecneBack
[msgshow]
[eval exp='global.QChoice.open("本編/c06_02a0", 1, ["对偶像有兴趣", "对偶像没兴趣"], "avg")']
[s]
*Qseldone_1
[eval exp='global.QFx.prepareUnit("avg", [], [%["fade" => "cut"]])']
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
[jump storage="scenario/本編/c06_02a1.ks" target="*MAIN"]

*Qsel1_0
[call storage="scenario/select.ks" target="*C06_02A0_sel1_0"]
[jump target="*Qseldone_1"]

*Qsel1_1
[call storage="scenario/select.ks" target="*C06_02A0_sel1_1"]
[jump target="*Qseldone_1"]
