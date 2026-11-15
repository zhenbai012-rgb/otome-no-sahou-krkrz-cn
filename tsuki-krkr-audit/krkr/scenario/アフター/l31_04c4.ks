; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("アフター/l31_04c4", 0)']
[scenetitle arg="\"瑞穗不懂洋装\"|\"1月下旬\""]
[eval exp='global.SceneName = "瑞穗不懂洋装"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("アフター/l31_04c4")']
[if exp="Q.ResultInt==1"]
[qscene file="アフター/l31_04c4"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/l32_01a.ks" target="*MAIN"]
[endif]
[endif]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[stopse buf="3"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "0"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "0", "addpri" => "10"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true"]], %["kind" => "actor", "id" => 2, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "10"]], %["kind" => "actor", "id" => 3, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "20"]], %["kind" => "actor", "id" => 4, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "30"]], %["kind" => "actor", "id" => 5, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "40"]], %["kind" => "actor", "id" => 6, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "50"]], %["kind" => "actor", "id" => 7, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "60"]], %["kind" => "actor", "id" => 8, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "70"]], %["kind" => "actor", "id" => 9, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "80"]], %["kind" => "actor", "id" => 10, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "90"]]], [%["autowait" => "true"]])']
[eval exp='global.QImages.update(1, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "0"])']
[layopt layer=11 page=fore visible=false]
[eval exp='global.QActors.update(1, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true"], "avg2")']
[eval exp='global.QActors.update(2, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "10"], "avg2")']
[eval exp='global.QActors.update(3, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "20"], "avg2")']
[eval exp='global.QActors.update(4, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "30"], "avg2")']
[eval exp='global.QActors.update(5, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "40"], "avg2")']
[eval exp='global.QActors.update(6, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "50"], "avg2")']
[eval exp='global.QActors.update(7, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "60"], "avg2")']
[eval exp='global.QActors.update(8, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "70"], "avg2")']
[eval exp='global.QActors.update(9, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "80"], "avg2")']
[eval exp='global.QActors.update(10, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "100", "show" => "true", "addpri" => "90"], "avg2")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="savefilter" arg="1"]
[facehide]
[playbgm storage="data1/音楽/bgm42.ogg"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun34a.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun34a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 0)']
[cm]
　但还是感觉做得有点过分。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="但还是感觉做得有点过分。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 1)']
[cm]
　如此正式的S……行为还是第一次。在时装秀之后和曼彻斯特的宾馆里没有这么做，部分原因是没有准备时间。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="如此正式的S……行为还是第一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file0" => "朝日/", "file1" => "ASA_", "file2" => "S_", "file3" => "1_", "file4" => "0_", "file5" => "04", "show" => "false", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_04.png"]]], [])']
[eval exp='global.QActors.update(6, %["file0" => "朝日/", "file1" => "ASA_", "file2" => "S_", "file3" => "1_", "file4" => "0_", "file5" => "04", "show" => "false", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_04.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31759.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 2)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个……这些道具，果然是露娜大人……？」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个……这些道"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "S_", "file3" => "1_", "file4" => "0_", "file5" => "00", "show" => "false", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "S_", "file3" => "1_", "file4" => "0_", "file5" => "00", "show" => "false", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_00.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31615.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 3)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不管是侦探也好什么也好，依赖他人什么的，我樱小路露娜不可能做出那种让人抓住把柄的事」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不管是侦探也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "05", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_05.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "05", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_05.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31760.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 4)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「原、原来如此……不愧是露娜大人，行动非常慎重呢」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「原、原来如此…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 5)']
[cm]
　而且她说过不打算委托我去办……这也是没办法的事吧。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="而且她说过不打算委托我去办…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31616.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 6)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「另外我也不可能让别人去选择给朝日使用的道具吧。『这个这样用到朝日身上，那个那样使用……』，仅仅在想象这些事情的时候，就已经是至高无上的快乐时间了」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「另外我也不可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 7)']
[cm]
　那个才是真正的目的吧。看来她迟早会带我一起去，为了看我的反应。
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="那个才是真正的目的吧。看来她"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_04.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31617.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 8)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么朝日，让我玩弄吧。我想听朝日可爱的声音」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么朝日，让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "11", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_11.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "11", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_11.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31761.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 9)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好、好的……只是，那个」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好、好的……只"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_07.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31618.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 10)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「怎么了？」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「怎么了？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "12", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_12.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "12", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_12.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31762.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 11)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「羞耻、手不能动这些都可以忍耐。但是，看不到露娜大人的脸就有点……」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「羞耻、手不能动"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31619.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 12)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「就是说那也是惩罚的一部分。我知道你非常喜欢我，正是在深入理解这一点之后才做出这个惩罚的」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「就是说那也是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "13", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_13.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "13", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_13.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31763.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 13)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是。我最喜欢露娜大人了。看不见您的脸，大概比什么都难受……」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是。我最喜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_03.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31620.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 14)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「比什么都难受吗？」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「比什么都难受"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "11", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_11.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "11", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_11.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31764.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 15)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是的。现在要是连声音都听不见，我可能就忍受不住了。只要能感觉到露娜大人在我身边，我就会变得非常幸福」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是的。现在要是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31621.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 16)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也是。之前也分开过一个月，将来进入社会以后这种事情在所难免，不能不做好思想准备，但是现在我一天也不想和你分开」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我也是。之前"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "03", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_03.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "03", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_03.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31765.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 17)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 18)']
[cm]
　是的。我很幸福。就像现在这样，你我互相接触的每一天。
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="是的。我很幸福。就像现在这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31622.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 19)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是现在我要你接受说好的惩罚，这也是因为信赖你的感情才给予的惩罚。等下会摘掉眼罩，别担心」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「但是现在我要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "06", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31766.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 20)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是。非常感谢，温柔的露娜大人」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是。非常感谢，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_03.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31623.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 21)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「而且现在什么都看不见才比较好吧？要是亲眼看到自己现在这个样子，一定会感到非常羞耻吧？」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「而且现在什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31767.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 22)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个……是的。在露娜大人面前露出这种姿态，光是想象就已经很羞耻了」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个……是的。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 23)']
[cm]
　裙子被卷起来，制服被绷针定住了，这是服装学生才有的道具。
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="裙子被卷起来，制服被绷针定住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 24)']
[cm]
　而且内衣被脱掉了，在主人面前全部暴露了。或许正如露娜大人所言，不知道自己到底是什么姿态才是一种幸福。
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="而且内衣被脱掉了，在主人面前"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 25)']
[cm]
　另外在屁股上……顶着某个硬物，幸好尺寸似乎并不比以前的那个更大。
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="另外在屁股上……顶着某个硬物"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 26)']
[cm]
　然而最恐怖的是……我很清楚这个状况的结局。
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="然而最恐怖的是……我很清楚这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 27)']
[cm]
　上次虽然有点痛，但是恐怖的地方仅仅在于中途不知道结局是什么。但是现在，那时候所体验到的快感多少还残留在记忆中。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="上次虽然有点痛，但是恐怖的地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 28)']
[cm]
　不过，我想这是不能期待的。但是在内心某个角落，还是多少会想起那时所经历的快乐。
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="不过，我想这是不能期待的。但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 29)']
[cm]
　我没有那种想法——希望如此，我希望自己仍然懵懂无知，明明在现实中那种借口是不被允许的。
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="我没有那种想法——希望如此，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31624.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 30)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，正在变大」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，正在变"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 31)']
[cm]
　我听到露娜大人高兴的声音，但是实在无法回答，除了俯首低头什么做不到。
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="我听到露娜大人高兴的声音，但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31625.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 32)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么——」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么——」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 33)']
[cm]
　露娜大人好像从上一回学到了很多知识，她开始摩擦握着的东西。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="露娜大人好像从上一回学到了很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_03.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31626.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 34)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「开始吧，我想观看朝日忍耐不住的瞬间，抵抗也没关系」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「开始吧，我想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 35)']
[cm]
　咕嘶咕嘶的摩挲开始了。尽管现在还没有快感，也不被允许活动，但是很明显这样下去就会被露娜大人的手带走了。
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="咕嘶咕嘶的摩挲开始了。尽管现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 36)']
[cm]
　并非讨厌那样，但是我也有羞耻心，也知道害怕，无论如何也不能没有任何抵抗就全部接受。
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="并非讨厌那样，但是我也有羞耻"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "31", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_31.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "31", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_31.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31768.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 37)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜……呜」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呜……呜」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31627.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 38)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「怎么了？虽然希望你能抵抗一下，老实地发出声音也没关系」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「怎么了？虽然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "29", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_29.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "29", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_29.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31769.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 39)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我、不会……出声，除非像以前那样被您命令」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我、不会……出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_08.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31628.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 40)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那可真是屈辱，明明我想让朝日发出声音」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那可真是屈辱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31770.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 41)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「其他方法会出声吗……完全没有那种感觉」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「其他方法会出声"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31629.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 42)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嚯，不过那也没关系。以后我们每次实行这种活动时，我打算尝试各种各样的方式」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嚯，不过那也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 43)']
[cm]
　也就是说我基本上都是被动接受的一方呢，到了那时候，再好好地做吧。
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="也就是说我基本上都是被动接受"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_09.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31630.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 44)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵呵，上面这地方受到摩擦之后很舒服吧？从那次以来我也调查了很多知识，因为这次时间很充足呢」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呵呵，上面这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "31", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_31.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "31", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_31.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31771.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 45)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不太……明白」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不太……明白」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31631.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 46)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「知识方面不明白也没关系，把你现在的感想如实陈述出来就不好了」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「知识方面不明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31772.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 47)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个也不太清楚……因为我还没有习惯」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个也不太清楚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_08.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31632.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 48)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「自己的身体怎么可能不清楚」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「自己的身体怎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "29", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_29.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "29", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_29.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31773.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 49)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真的。被摩擦倒是知道，但是那本身并没有什么快感，现在就是这种状态」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「真的。被摩擦倒"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_03.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_03.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31633.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 50)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嚯。就是说我的手太轻了吗」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嚯。就是说我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 51)']
[cm]
　那个多少是有点轻，但是这好像伤害了她的自尊。她暂时停下了手上的动作。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="那个多少是有点轻，但是这好像"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "34", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_34.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "34", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_34.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31774.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 52)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人？」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31634.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 53)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日。你可能看不见吧，其实我还准备了这个东西。据说只要用了这个，就会舒服好几倍」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日。你可能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "33", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_33.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "33", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_33.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31775.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 54)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["show" => "false"]]], [])']
[eval exp='global.QActors.update(1, %["show" => "false"], "avg2")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun34b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun34b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31776.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 55)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶？诶？」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶？诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 56)']
[cm]
　我只感觉到我的前端被涂上了某种粘稠的液体。
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="我只感觉到我的前端被涂上了某"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 57)']
[cm]
　这个……是用来润滑的东西吗？我正在被涂上那种东西……
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="这个……是用来润滑的东西吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31635.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 58)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「中途用完了会很困扰，所以我准备了很多。首先试试这个会让你产生什么感觉」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「中途用完了会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31777.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 59)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那个，露娜大人……这个是液体吧？我的身体任您随心所欲也没关系，但是我担心把床弄脏了」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那、那个，露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31636.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 60)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「就算弄脏了，你会给我洗的对吧」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「就算弄脏了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 61)']
[cm]
　说的真对，这样就不会被任何人发现了呢。
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="说的真对，这样就不会被任何人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31778.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 62)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是今晚睡觉的时候……」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但是今晚睡觉的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31637.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 63)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「换新床单就好了。比起那个，你的紧张感还不够啊」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「换新床单就好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31638.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 64)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「怎么样？这样还是没有变化吗？」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「怎么样？这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 65)']
[cm]
　伴随着咕扭的声音，露娜大人的手握紧了我的前端。
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="伴随着咕扭的声音，露娜大人的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 66)']
[cm]
　那个瞬间，我的身体不由得一跳。强烈的快感向我袭来。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="那个瞬间，我的身体不由得一跳"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 67)']
[cm]
　我迅速理解了这是很难忍耐的。
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="我迅速理解了这是很难忍耐的。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31779.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 68)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜大人……」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露、露娜大人…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 69)']
[cm]
　『不能这样』，我想这么说，但是我很清楚说了也是没用的。
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="『不能这样』，我想这么说，但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31639.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 70)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31780.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 71)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「在」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「在」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31640.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 72)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「心情大好」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「心情大好」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 73)']
[cm]
　被她抓住了关键信息。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="被她抓住了关键信息。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 74)']
[cm]
　这是一种无法忍耐的快感，而且相当强烈。如果现在告诉露娜大人的话，她会手下留情吗？
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="这是一种无法忍耐的快感，而且"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 75)']
[cm]
　告诉她这个信息然后求饶吗？或者不告诉她，设法忍耐直到她厌倦为止呢？
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="告诉她这个信息然后求饶吗？或"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 76)']
[cm]
　当我正在犹豫应该选择哪边时，露娜大人又给我的前端滴了一些液体。
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="当我正在犹豫应该选择哪边时，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31641.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 77)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真的能够忍耐吗？首先彻底确认一下试试」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「真的能够忍耐"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 78)']
[cm]
　令人绝望的宣告。当我意识到「这是不行的，必须求饶」的时候已经晚了。
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="令人绝望的宣告。当我意识到「"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31781.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 79)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜大人――」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露、露娜大人―"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31642.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 80)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「来吧来吧来吧来吧来吧来吧来吧」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「来吧来吧来吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31782.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 81)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊啾——！？嗯，啊，嗯……！」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊啾——！？嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 82)']
[cm]
　发出了奇怪的声音。并不是有意识的，而是当我正想说话时被她用力摩擦了一下，于是发出了奇怪的气息。
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="发出了奇怪的声音。并不是有意"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31643.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 83)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，好厉害啊，感觉很好玩。你发出了非常下流的声音」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，好厉害"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31783.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 84)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，咕……嗯嗯……！」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，咕……嗯嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31644.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 85)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日。莫非你在忍耐吧？很遗憾，看到你腿上突然用力我就明白了。还有，我握着的东西也无法忍耐地跳动」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日。莫非你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31645.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 86)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「太好玩了。怎么样？前端很舒服吗？对前端咕啾咕啾、用力握住很舒服吗？你不说我就不明白」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「太好玩了。怎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31784.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 87)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，咕，嗯……！嗯，嗯，哈，哈……哈，哈，哈……」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，咕，嗯……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 88)']
[cm]
　不行。虽然没有出声，但是我明知道为了用力忍耐就要屏住呼吸，却还是在过度的快感冲击下无法长时间控制呼吸。
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="不行。虽然没有出声，但是我明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 89)']
[cm]
　气息以及紊乱了，越来越粗重。我知道这样一来就会被露娜大人弄得更爽，但是没有办法反抗。
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="气息以及紊乱了，越来越粗重。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31646.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 90)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，你在忍耐着不出来吗？我手里的东西正在哔吭哔吭地跳跃，从心里感到非常可爱」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，你在忍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31647.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 91)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我早就想这样做了。无法抵抗地被我的手引爆，在无尽的快感中，因耻辱和悔恨而垂下头，我用两手包住你的脸颊疼爱你」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我早就想这样"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se814.ogg" buf="1"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 92)']
[cm]
　虽然早就知道了，您真是个抖S呢！
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="虽然早就知道了，您真是个抖S"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31785.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 93)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，呼，咕……呜呜，呜……咕，哈……嗯，嗯……哼……！」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，呼，咕……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 94)']
[cm]
　不行，这样下去真的把持不住。就像露娜大人说的，抵抗失败之后再她的手里爆发，然后被她疼爱屈服之后的我。
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="不行，这样下去真的把持不住。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 95)']
[cm]
　但是我没有任何办法。不断迫近的爆发预感，就像要给我的身体带来我所害怕的感觉似的，从体内毫不留情地喷涌上来。
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="但是我没有任何办法。不断迫近"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 96)']
[cm]
　如果继续这样下去……恐怕一分钟也坚持不住……
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="如果继续这样下去……恐怕一分"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31648.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 97)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼哼，最后一击了。这里也戳一下」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哼哼，最后一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31786.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 98)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯咕！？痛、痛……稍微、有点痛，露娜大人……」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯咕！？痛、痛"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31649.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 99)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊。是那样吗？我本来想着比上次小多了所以没问题的，看来要想滑进去果然需要某些东西吗」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊。是那样吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31650.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 100)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么，既然也把你弄疼了，我来舔一舔……」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么，既然也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31787.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 101)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「要让露娜大人舔那里的话，我就从这里逃出去」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「要让露娜大人舔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31651.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 102)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，当真吗？以前不是也舔过吗？」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，当真吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31788.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 103)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「绝对不行，只有那个绝对不行」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「绝对不行，只有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31652.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 104)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「知、知道了。这里还有润滑液，那么先用这个吧」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「知、知道了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 105)']
[cm]
　前面姑且不论，让露娜大人舔那么脏的部位是绝对不行的。上次的事情我实际上反省了很久。
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="前面姑且不论，让露娜大人舔那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 106)']
[cm]
　虽然调整了心情，但是随着那个东西的滑入，我的气势瞬间消失了。
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="虽然调整了心情，但是随着那个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31789.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 107)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呵！？」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呵！？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31653.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 108)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，道具进入你的身体了，超好玩」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，道具进"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31790.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 109)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「请、请原谅，露娜大人……力量、好像失去了……」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「请、请原谅，露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31654.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 110)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这不是好事吗？来，我们继续」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这不是好事吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 111)']
[cm]
　在身体里埋入了某个东西的状态下，又开始被她咕嘶咕嘶地操作。我的身体完全被玩弄着。
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="在身体里埋入了某个东西的状态"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 112)']
[cm]
　那是和以前不同的感觉。正如露娜大人所说，上次放进去的东西太大，疼痛的感觉占了大部分。
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="那是和以前不同的感觉。正如露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 113)']
[cm]
　但是这次的感觉不同。从放进道具的后面到被握着的前端被一根芯给贯穿了，而那个芯正在受到摩擦，就是这种感觉。
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="但是这次的感觉不同。从放进道"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 114)']
[cm]
　和之前不同，每次前端受到摩擦后体会到快感时力量就流失了，弯腰的状态也快要支撑不住了。
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="和之前不同，每次前端受到摩擦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 115)']
[cm]
　然后终于不受自己的意志控制，嘴里发出了声音。
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="然后终于不受自己的意志控制，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31791.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 116)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，嗯……啊，嗯……呵！啊，啊，哈……」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，嗯……啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31792.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 117)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，啊……呵，啊，哈……！啊，哈……啊，啊，啊……」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，啊……呵，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31655.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 118)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，正在出声，不是吗」
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，正在出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 119)']
[cm]
　令人绝望的宣告。明明我最不想被她指出这一点，然而露娜大人就像理所当然似的陈述了事实。
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="令人绝望的宣告。明明我最不想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31656.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 120)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「可爱的声音。我就是想听这个。这样一来，心已经完全是女孩子了呢」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「可爱的声音。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 121)']
[cm]
　我奋力摇头，但是后面插入了东西之后被玩弄，还是无法抵抗地漏出了声音。
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="我奋力摇头，但是后面插入了东"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31657.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 122)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「现在你是女人，身体是男的也没关系。这样一来我那天的愿望就实现了，想谋求不纯洁的关系不是吗？」
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「现在你是女人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 123)']
[cm]
　后面被「滋布滋布」地插入，被握着的前端发出「咕啾咕啾」的摩擦声。
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="后面被「滋布滋布」地插入，被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31793.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 124)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呵，啊，哈……露娜、大人……啊，哈，啊，啊……」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呵，啊，哈……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31658.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 125)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么，实现朝日的愿望吧」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么，实现朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31794.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 126)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31659.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 127)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你不是说过想看我的脸吗？那就取下眼罩吧」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你不是说过想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31795.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 128)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，啊……现在、不行……露娜大人」
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不，啊……现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31660.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 129)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我拒绝」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我拒绝」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun34c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun34c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 130)']
[cm]
　前端还在继续摩擦的同时，露娜大人取下了我的眼罩。但是因为她在背后，所以没有目光相接。
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="前端还在继续摩擦的同时，露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31661.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 131)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，看着我的眼睛」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，看着我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 132)']
[cm]
　但是被她这样说了以后，我没办法反抗。尽可能把头转向后面，和露娜大人四目相对。
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="但是被她这样说了以后，我没办"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 133)']
[cm]
　除了屈服已经别无选择，面对那美丽的绯色，我无力地移开了视线。
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="除了屈服已经别无选择，面对那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31662.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 134)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「很——好，朝日变得更可爱了。这样我就得到了大大的满足，心情大好」
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「很——好，朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31796.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 135)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是……嗯！嗯！咕……」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是……嗯！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31663.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 136)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，你在忍耐什么？你不是已经向我屈服了吗？现在不听我的话真让人困扰」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，你在忍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31797.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 137)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我、我应该……嗯！怎么做、才好呢……？」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我、我应该……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31664.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 138)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「首先给我承认吧，你现在是女孩子对吧？」
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「首先给我承认"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31798.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 139)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，不，我是……」
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不，不，我是…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31665.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 140)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我喜欢女孩子」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我喜欢女孩子"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31799.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 141)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好、好的……仅仅现在，如露娜大人所愿……把自己的心、变成女孩子……」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好、好的……仅"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31666.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 142)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那就没必要忍住声音了吧？你忍耐的理由是『男孩子不能漏出声音』这种固定概念吧。丢弃那种东西吧，我想听朝日的声音」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那就没必要忍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31800.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 143)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我、我没有那种意识，但是如果发出声音的话……我就不忍耐了……咦呀！？」
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我、我没有那种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 144)']
[cm]
　我刚刚做出回答，露娜大人两手的动作就加快了。贯穿身体前后的芯开始剧烈震动，无法想象的快感袭遍全身。
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="我刚刚做出回答，露娜大人两手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 145)']
[cm]
　不行，已经抵抗不住了。现在，就像曾经的那天一样，只剩下『做女孩子也挺好』这种思维的自己。
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="不行，已经抵抗不住了。现在，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31801.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 146)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，啊，啊……嘿啊，啊，啊，呀……」
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，啊，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31802.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 147)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，呼，啊……啊，啊……露娜大人，太、激烈了……」
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，呼，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31667.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 148)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，那我就温柔一点，所以说我想听到朝日的声音」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，那我就温"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31803.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 149)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，啊，啊……啊，哈，啊……啊，啊……嗯！啊，啊，啊……」
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，啊，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31804.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 150)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，啊，啊，啊……啊，啊，呵……啊，啊，呀……啊，啊，呜……啊」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，啊，啊，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 151)']
[cm]
　到了这个份儿上明明屈服就好了，却还在想自己是男生什么的，我很自己。
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="到了这个份儿上明明屈服就好了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31805.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 152)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈，啊，啊，呀，露娜大人，啊，啊，啊，啊！」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，哈，啊，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31806.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 153)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呀，哈，哈，啊……啊，啊，露娜大人，露娜大人……啊，我很、幸福……」
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呀，哈，哈，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31807.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 154)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「被露娜大人的手、这样对待……很幸福，露娜大人……我喜欢您……啊，啊，啊……」
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「被露娜大人的手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31668.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 155)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「好可爱，太可爱了。我的朝日，不管谁说什么，都是世界第一可爱」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「好可爱，太可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 156)']
[cm]
　露娜大人的手开始高速运动，我已经忍耐不住了，恐怕再过一小会儿就会完全屈服吧。
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="露娜大人的手开始高速运动，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 157)']
[cm]
　但是那并不讨厌，为了露娜大人，我放弃抵抗，我想快点让她高兴。
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="但是那并不讨厌，为了露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31808.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 158)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，啊，啊，呼，啊……啊，啊，嗯，咕，哈……」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，啊，啊，呼"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31809.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 159)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……啊，我爱慕您……露娜大人，啊，哈，嗯……露娜、露娜大人……我喜欢您……露娜大人……」
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31810.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 160)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊——！啊，已经……要、出来了……露娜大人，我爱您……啊，哈，哈……！」
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊——！啊，已"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31669.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 161)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，可爱得要人命。已经快到终点了吧？」
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，可爱得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31811.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 162)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是的……已经、快到终点了，把持不住……啊」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是的……已"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31670.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 163)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「舒服吗？被我的手操弄，感受良深吗？」
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「舒服吗？被我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31812.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 164)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是……这、样、太舒服了，感觉自己好可怕……这样、已经无所追求……嗯，哈，啊」
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是……这、样、"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31671.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 165)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「心情大好。那么最后的瞬间应该怎么做，知道吧？」
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「心情大好。那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 166)']
[cm]
　我点了点头，因为她总是想自己决定我的那个瞬间。
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="我点了点头，因为她总是想自己"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31813.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 167)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜大人――」
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露、露娜大人―"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31672.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 168)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「去吧」
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「去吧」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅")']
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun34d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun34d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31814.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 169)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊！哈……哈，呵啊——！哈――！」
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊！哈……哈，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 170)']
[cm]
　道具插入到最里面，前端像要捏碎似的被用力握住，我发出下流的声音同时射精了。
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="道具插入到最里面，前端像要捏"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 171)']
[cm]
　这是和以前不在一个级别的快感。射啊射啊停不下来，就像这种错觉一样，射精断断续续地持续了很久，每次我的身体都会随之震动。
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="这是和以前不在一个级别的快感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 172)']
[cm]
　露娜大人的手还在操弄我的前端，就像屈服于那个快乐一样，我屈膝跪倒。
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="露娜大人的手还在操弄我的前端"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:300:wipe_07:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[faceimg show="true"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg08c.png"], "render" => true]], [%["fade" => "rule:300:wipe_07:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg08c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[quake time=500 timemode=ms hmax=0 vmax=30]
[playse storage="data5/効果音/se020.ogg" buf="2"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31673.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 173)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「很——好，你努力了。朝日是真真正正的、我的可爱的仆从，一度背叛我的惩罚就这样结束了」
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「很——好，你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "29", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_29.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "29", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_29.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31815.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 174)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是……非常感谢，温柔的露娜大人。但是很抱歉，我已经累了……无法实现满足的谢礼」
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是……非常"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31674.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 175)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不，这种行为之后，别在意其他事情。只要你现在被我的爱包围下的充实感填满就好」
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不，这种行为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31816.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 176)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……」
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 177)']
[cm]
　多么爱心泛滥的人啊，我的主人真的很温柔。
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="多么爱心泛滥的人啊，我的主人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "14", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_1_0_14.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "14", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_1_0_14.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31675.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 178)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你真的好可爱啊。中途也有了一些相当过分的玩笑，没有生气吧」
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你真的好可爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "23", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_23.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "23", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_23.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31817.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 179)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不、不，因为那是在爱的行为过程中发生的事情……而且，现在想回起来，并不是那么讨厌」
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不、不，因为那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_07.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31676.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 180)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，是那样吗？被看作女孩子也不讨厌吗？」
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，是那样吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "21", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_21.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "21", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_21.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31818.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 181)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「曾几何时，觉得那样也不错。只要能待在您的身边，就算被当成女性一直到毕业也没关系……」
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「曾几何时，觉得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "25", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_25.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "25", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_25.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31819.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 182)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「只要能得到露娜大人的爱，不管自己变成什么样都没关系。我发誓就算世界或者我自己都变了，我爱的人依然只有露娜大人」
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「只要能得到露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "14", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_1_0_14.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "14", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_1_0_14.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31677.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 183)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「谢谢。不管我是不是你的主人，我的身体已经离不开你了」
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「谢谢。不管我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 184)']
[cm]
　露娜大人握住我的手。尽管我还想在这个气氛中多沉浸一会儿，但是继续保持这副模样果然太愚蠢了。
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="露娜大人握住我的手。尽管我还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 185)']
[cm]
　先去冲个澡，把身体洗干净之后，再次进行爱的确认。
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="先去冲个澡，把身体洗干净之后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "22", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_22.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "22", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_22.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31820.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 186)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人，非常感谢您满溢的爱情。如果您暂时不休息的吧，我们再稍微互相确认一下爱可以吗？」
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人，非常"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_01.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31678.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 187)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那个倒是没关系，但是你不累吗？」
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那个倒是没关"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "21", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_21.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "21", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_21.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31821.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 188)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「体力方面我有自信。只是，身体有点脏了，我去洗个淋浴。这段时间，一边画服装设计图一边等我好吗？」
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「体力方面我有自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_07.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31679.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 189)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，糟了，刚才明明发现了可以匹敌朝日初体验的想法，已经全忘了」
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，糟了，刚"]
[eval exp="global.QReader.after()"]
[quake time=500 timemode=ms hmax=20 vmax=20]
[font size="32:32"]
[playse storage="data5/効果音/se811.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "17", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_17.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "17", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_17.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31822.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 190)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶诶诶诶诶诶诶诶――！」
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶诶诶诶诶诶诶"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 191)']
[cm]
　怎么能这样……只是稍微嬉戏了一下，刚刚产生的那么好的设计就忘记了吗……按照这次的规模，到底产生了多么异想天开的设计呢……
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="怎么能这样……只是稍微嬉戏了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "12", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_12.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "12", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_12.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31823.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 192)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「顺便问一下，上次是大宇宙的真理，这里是什么样的……？」
*__tsuki_read_192
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「顺便问一下，上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31680.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 193)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「纳斯卡线条解析完成（注：纳斯卡线条是位于秘鲁纳斯卡沙漠上的巨大地面图形，由古代纳斯卡人所创作，包括数以百计的几何图形和动植物画）」
*__tsuki_read_193
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「纳斯卡线条解"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "13", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_13.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "13", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_13.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31824.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 194)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……多么可惜……」
*__tsuki_read_194
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊……多么可惜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 195)']
[cm]
　虽然也有和露娜大人进行爱的活动的目的，但同时我也想为她的设计提供一些灵感……
*__tsuki_read_195
[eval exp="global.QReader.arm()"]
[p page="虽然也有和露娜大人进行爱的活"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_02.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31681.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 196)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，抱歉。我被朝日的可爱给迷住了，完全忘掉了」
*__tsuki_read_196
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，抱歉。我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "00", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_00.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "00", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_00.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31825.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 197)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……」
*__tsuki_read_197
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31682.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 198)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
*__tsuki_read_198
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "03", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_03.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "03", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_03.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31826.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 199)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我还能帮上露娜大人的忙吗？」
*__tsuki_read_199
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我还能帮上露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31683.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 200)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你已经为我充分尽力了」
*__tsuki_read_200
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你已经为我充"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "22", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_22.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "22", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_22.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31827.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 201)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不、不是那样。要是能帮住露娜大人的话，再来一次……那个，就算是同样的待遇也没关系」
*__tsuki_read_201
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不、不是那样。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_07.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_07.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31684.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 202)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……我倒是没问题，你不要紧吗？刚才消耗了相当多的体力吧」
*__tsuki_read_202
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……我倒是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "18", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_18.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "18", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_18.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31828.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 203)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不要紧。要是对我们的将来有益的话，就更加如此了」
*__tsuki_read_203
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不要紧。要是对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_06.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_06.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31685.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 204)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……既然你都说到这个份儿上了，我也想那样做，但是无论如何我一看到你可爱的表情就会迷失」
*__tsuki_read_204
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯……既然你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "02", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_02.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31686.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 205)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「要怎么做才能把想象力开放到最大限度、把设计具象化呢？」
*__tsuki_read_205
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「要怎么做才能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "21", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_21.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "21", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_21.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31829.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 206)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个……我是无法想到的，因为那取决于露娜大人想要如何对待我」
*__tsuki_read_206
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个……我是无"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 207)']
[cm]
　但是，『请一边画图一边用单手虐待我』这么说的话也有点强人所难。
*__tsuki_read_207
[eval exp="global.QReader.arm()"]
[p page="但是，『请一边画图一边用单手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "22", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_22.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "22", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_22.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31830.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 208)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「要是能一边画图一边进行这种行为就好了」
*__tsuki_read_208
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「要是能一边画图"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_06.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_06.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31687.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 209)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「就算你这么说，我也只有两只手啊。嗯？等等。也就是说只要我的手能自由活动就行了吗？」
*__tsuki_read_209
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「就算你这么说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_04.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_04.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31688.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 210)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，我想到了一个好方法，但是那需要你的协助」
*__tsuki_read_210
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，我想到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "25", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_25.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "25", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_25.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31831.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 211)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶，真的吗？好的，为了露娜大人的设计，只要不太痛的话这个身体就奉献给您了」
*__tsuki_read_211
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶，真的吗？好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_00.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31689.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 212)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「可爱的家伙。那么，可以躺在桌子前面吗？」
*__tsuki_read_212
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「可爱的家伙。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "16", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_16.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "16", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_16.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31832.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 213)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
*__tsuki_read_213
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "2_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "2_", "file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31690.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 214)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我想让你在桌子前面，把脚对着我仰面朝天躺下来，就用现在这副样子。把桌子移动到宽阔的地方吧」
*__tsuki_read_214
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我想让你在桌"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "31", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_31.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "31", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_31.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31833.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 215)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那个，把脚对着露娜大人什么的……」
*__tsuki_read_215
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那、那个，把脚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_00.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31691.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 216)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这是为了我的设计，些许无礼也没关系。还是说，对你来说客气更重要一些吗？」
*__tsuki_read_216
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这是为了我的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "22", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_22.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "22", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_22.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31834.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 217)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，不……既然露娜大人这么说，那我就在失礼的同时遵循您的意思」
*__tsuki_read_217
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，不……既然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 218)']
[cm]
　我遵从露娜大人的指示，在她面前伸开腿躺下。虽然以前也从低处仰视过露娜大人，但是这么低的位置还是第一次也说不定。
*__tsuki_read_218
[eval exp="global.QReader.arm()"]
[p page="我遵从露娜大人的指示，在她面"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_2_01.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31692.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 219)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，很好。我要你从现在开始，在我面前实行自慰行为」
*__tsuki_read_219
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，很好。我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "34", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_34.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "34", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_34.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31835.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 220)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈」
*__tsuki_read_220
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "19", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_1_2_19.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "19", "storage" => "dpng_fixed/data12/立ち絵/ルナ/lun_s_1_2_19.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31693.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 221)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「在我面前实行。从这里的话，那个样子，以及朝日的表情都可以完全看到，你困惑的样子和快感瞬间的表情都能看得一清二楚」
*__tsuki_read_221
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「在我面前实行"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31836.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 222)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶，诶诶诶诶诶……」
*__tsuki_read_222
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶，诶诶诶诶诶"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 223)']
[cm]
　我终于明白了露娜大人想说的话。
*__tsuki_read_223
[eval exp="global.QReader.arm()"]
[p page="我终于明白了露娜大人想说的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 224)']
[cm]
　为了让自己的手自由，就要使用我的手。确实，这样就能让她一边画设计图一边愉悦……但是。
*__tsuki_read_224
[eval exp="global.QReader.arm()"]
[p page="为了让自己的手自由，就要使用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "31", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_31.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "31", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_31.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31837.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 225)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我没有那种行为的经验」
*__tsuki_read_225
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我没有那种行为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "11", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_s_1_0_11.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "11", "storage" => "dpng_fixed/data9/立ち絵/ルナ/lun_s_1_0_11.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31694.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 226)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「放心吧，我会发出指示的。我樱小路露娜可以一边搜索关于那个的方法一边解说，你只要服从我的指示就好了」
*__tsuki_read_226
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「放心吧，我会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "29", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_29.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "29", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_29.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31838.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 227)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好、好的。但是，那个」
*__tsuki_read_227
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好、好的。但是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file4" => "0_", "file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_08.png"]]], [])']
[eval exp='global.QActors.update(1, %["file4" => "0_", "file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_08.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31695.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 228)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，怎么了？不相信我吗？」
*__tsuki_read_228
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，怎么了？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31839.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 229)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不是。那个，太羞耻了」
*__tsuki_read_229
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不是。那个，太"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "09", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_09.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31696.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 230)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「心情大好。朝日，我的心情马上就要兴奋起来了。很想画服装设计图，已经快要忍不住了」
*__tsuki_read_230
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「心情大好。朝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "21", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_21.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "21", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_21.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31840.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 231)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个……非常令人高兴。为了露娜大人的才能，能够献出这个身体的话」
*__tsuki_read_231
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个……非常令"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 232)']
[cm]
　我说过「就连羞耻和恐惧也奉献给您」，现在让您见识一下，那句话并非谎言。
*__tsuki_read_232
[eval exp="global.QReader.arm()"]
[p page="我说过「就连羞耻和恐惧也奉献"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "30", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_30.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31841.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 233)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那么首先，怎么开始好呢？」
*__tsuki_read_233
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那么首先，怎么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_00.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_1_0_00.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31697.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 234)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯。首先躺在那里，用自己的手握住。『握住哪里好呢』之类的，别让我说出口哦」
*__tsuki_read_234
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯。首先躺在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file5" => "21", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_21.png"]]], [])']
[eval exp='global.QActors.update(6, %["file5" => "21", "storage" => "dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_21.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31842.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 235)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我明白了，露娜大人」
*__tsuki_read_235
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我明白了，露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 236)']
[cm]
　我不想从露娜大人口中直接听到那个词语。在她面前张开腿，用手握住了刚刚释放过爱的契约的身体部位。
*__tsuki_read_236
[eval exp="global.QReader.arm()"]
[p page="我不想从露娜大人口中直接听到"]
[eval exp="global.QReader.after()"]
[facehide]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["show" => "false"]]], [])']
[eval exp='global.QActors.update(1, %["show" => "false"], "avg2")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun35a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun35a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31843.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 237)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个，这种方式……可以吗？」
*__tsuki_read_237
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个，这种方式"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31698.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 238)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，看得很清楚」
*__tsuki_read_238
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，看得很清"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 239)']
[cm]
　露娜大人的声音充满幸福，能够被她爱到这种程度，我感到很开心。
*__tsuki_read_239
[eval exp="global.QReader.arm()"]
[p page="露娜大人的声音充满幸福，能够"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31844.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 240)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「只是，我不知道接下来应该怎么做」
*__tsuki_read_240
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「只是，我不知道"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31699.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 241)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「像我刚才做过的那样做就好，握着的手上下活动就好」
*__tsuki_read_241
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「像我刚才做过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31845.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 242)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这……种方式吗」
*__tsuki_read_242
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这……种方式吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 243)']
[cm]
　一度抵达终点的那个部位，在露娜大人的注视下，多少又取回了一些硬度。
*__tsuki_read_243
[eval exp="global.QReader.arm()"]
[p page="一度抵达终点的那个部位，在露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 244)']
[cm]
　但是我也预感到那个可能会因为恐惧而萎缩。尽管我不否认这是为了露娜大人，但是说实话这种行为很可怕。
*__tsuki_read_244
[eval exp="global.QReader.arm()"]
[p page="但是我也预感到那个可能会因为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 245)']
[cm]
　虽然生活在净是女性的环境中，我也进入社会听到了很多东西。这种行为对于同样年纪的男子来说，好像是特别普遍的。
*__tsuki_read_245
[eval exp="global.QReader.arm()"]
[p page="虽然生活在净是女性的环境中，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 246)']
[cm]
　明显不是日常性的行为。不但消耗体力，还要在生活中分出一定比例的时间，除了快感以外我不认为这有什么好处。
*__tsuki_read_246
[eval exp="global.QReader.arm()"]
[p page="明显不是日常性的行为。不但消"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 247)']
[cm]
　如果说那是经常性的，那么肯定有相当强的快感吧，理智无法阻止的程度。
*__tsuki_read_247
[eval exp="global.QReader.arm()"]
[p page="如果说那是经常性的，那么肯定"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 248)']
[cm]
　我也会变成那样吗？如果是那样的话就太可怕了。我不就失去了露娜大人所喜欢的纯情吗？
*__tsuki_read_248
[eval exp="global.QReader.arm()"]
[p page="我也会变成那样吗？如果是那样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 249)']
[cm]
　但愿在这个行为结束以后，我还能保持她理想中的样子，所以请不要过于逼迫我……露娜大人。
*__tsuki_read_249
[eval exp="global.QReader.arm()"]
[p page="但愿在这个行为结束以后，我还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31700.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 250)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不要做出那么不安的表情，你并没有一个人沉溺于那种快乐」
*__tsuki_read_250
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不要做出那么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31846.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 251)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶？」
*__tsuki_read_251
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 252)']
[cm]
　贤明的主人看透了我的想法。
*__tsuki_read_252
[eval exp="global.QReader.arm()"]
[p page="贤明的主人看透了我的想法。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31701.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 253)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「原因是，如果你那么做的话，应该是逃不出我的眼睛的」
*__tsuki_read_253
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「原因是，如果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31702.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 254)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你很坦率。要是有内疚的事情，马上会在脸上表现出来。晚上一个人做那种行为，第二天还能用和平常一样的举止在我面前出现吗？」
*__tsuki_read_254
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你很坦率。要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31703.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 255)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「要是发生那种情况，早上就会被我欺负，『昨天晚上干了什么事』，那种羞耻你不可能承受得了」
*__tsuki_read_255
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「要是发生那种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31704.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 256)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「必要的话，现在就在这里给你洗脑。今后，一个人做那种行为时，一定要回想起我的脸。如果还能做到的话，那就去做吧」
*__tsuki_read_256
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「必要的话，现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 257)']
[cm]
　突然，我手里握着的东西失去了力量。
*__tsuki_read_257
[eval exp="global.QReader.arm()"]
[p page="突然，我手里握着的东西失去了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31705.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 258)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，现在就不用了，现在不用想也可以。现在只要考虑这是我和你的爱的时间就好」
*__tsuki_read_258
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊，现在就不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31706.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 259)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛，这样就明白了吧。只要有我在，你就不要紧的。要是万一出现什么事，我就来管理你哦，比如每天晚上都要向我报告」
*__tsuki_read_259
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘛，这样就明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31707.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 260)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「或者同住一个房间吧，可能这样更好一些」
*__tsuki_read_260
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「或者同住一个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 261)']
[cm]
　我越来越深感这个人真的非常理解我，甚至到了令人感叹的程度。
*__tsuki_read_261
[eval exp="global.QReader.arm()"]
[p page="我越来越深感这个人真的非常理"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31708.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 262)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「接下来，继续行动吧……虽然想这样，但是你的兴致好像已经分散了」
*__tsuki_read_262
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「接下来，继续"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31709.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 263)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么我来让你兴奋吧。放心吧，我很清楚你会对哪种话语产生反应。就用这个状态听我说话……啊，腿稍微分开一点」
*__tsuki_read_263
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么我来让你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 264)']
[cm]
　这是什么啊，如此异乎寻常的被支配感，完全不觉得自己可以违逆她说的话。
*__tsuki_read_264
[eval exp="global.QReader.arm()"]
[p page="这是什么啊，如此异乎寻常的被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31710.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 265)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「说点只能现在说的话，我最近在想，仅限于这个行为而言，你是男性真是太好了」
*__tsuki_read_265
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「说点只能现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31847.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 266)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
*__tsuki_read_266
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31711.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 267)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「很好理解不是吗？你有什么样的感觉、有多么愉悦，你的反应就像亲手触摸一样传达过来，这真是太有趣了」
*__tsuki_read_267
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「很好理解不是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31712.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 268)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你身体上带着的那个东西，我以前还稍微有点抵抗，但是现在的感觉完全变成了可爱。太可爱了。虽然那是你身体的一部分，但那已经是我的东西了。这么想的话，就特别喜爱」
*__tsuki_read_268
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你身体上带着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31848.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 269)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是的。只要是这个身体的一部分，就全都是露娜大人的东西」
*__tsuki_read_269
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是的。只要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31713.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 270)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「最好的还是抵达终点的瞬间你的表情。表露快乐的肌肤颜色、抵抗快乐的痛苦表情、以及沉醉状态下眼角泪光，全部都能感受到爱」
*__tsuki_read_270
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「最好的还是抵"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31714.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 271)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那个时间点由我来决定，还能亲眼确认你忍耐不住而溢出的样子，这不就是压倒性的支配感吗？我是主，你是从。这就是很好的证明」
*__tsuki_read_271
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那个时间点由"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31715.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 272)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「也就是说你的那个东西，是个通过快感来表明你我关系的非常优秀的器官」
*__tsuki_read_272
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「也就是说你的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 273)']
[cm]
　这句一般会令人败兴的话，不知为何让我的身体开始反应了。
*__tsuki_read_273
[eval exp="global.QReader.arm()"]
[p page="这句一般会令人败兴的话，不知"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31716.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 274)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「来吧，说说看。那是谁的东西？」
*__tsuki_read_274
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「来吧，说说看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31849.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 275)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜大人的东西」
*__tsuki_read_275
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露、露娜大人的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31717.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 276)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「被注视下的羞耻呢？意识到这一点而感到兴奋的下流呢？那个全部被手握住的从属感呢？」
*__tsuki_read_276
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「被注视下的羞"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31850.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 277)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「全都是露娜大人的东西」
*__tsuki_read_277
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「全都是露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31718.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 278)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「高兴吧，朝日。你现在如我所愿，身体好像有反应了。我认可这份爱的至高无上」
*__tsuki_read_278
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「高兴吧，朝日"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun35b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun35b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 279)']
[cm]
　正如她指出的一样，我握着的东西竟然变得如此肥大。虽然没有直接受到惩罚，然而这就是所谓的语言惩罚吧。
*__tsuki_read_279
[eval exp="global.QReader.arm()"]
[p page="正如她指出的一样，我握着的东"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 280)']
[cm]
　像露娜大人做过的那样摩擦前端之后，或许是因为一度抵达之后变得敏感的原因，现在马上又感觉到快感了。就这样继续下去好吗。
*__tsuki_read_280
[eval exp="global.QReader.arm()"]
[p page="像露娜大人做过的那样摩擦前端"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31851.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 281)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜、大人……逐渐、慢慢地、感觉身体正在反应……」
*__tsuki_read_281
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜、大人……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31719.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 282)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那样正好。我就想看那个表情。高兴吧，我刚刚画完了一张」
*__tsuki_read_282
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那样正好。我"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se134.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31852.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 283)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶！」
*__tsuki_read_283
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31720.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 284)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「出乎意料的高兴呢。但是这个设计果然也没法使用，太性感了」
*__tsuki_read_284
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「出乎意料的高"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 285)']
[cm]
　露娜抓着设计图的上边给我看，确实是个色气满溢的作品。
*__tsuki_read_285
[eval exp="global.QReader.arm()"]
[p page="露娜抓着设计图的上边给我看，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 286)']
[cm]
　不过就算这个作品本身无法参加比赛，但是如果能够帮助她产生前所未有的创意的话，这个作品的意义就会变得特别大吧。
*__tsuki_read_286
[eval exp="global.QReader.arm()"]
[p page="不过就算这个作品本身无法参加"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 287)']
[cm]
　好开心，在我的协助下，露娜大人的想象加入了新的一面。我让主人的才能开花了，作为一个仆从，还有比这更开心的事吗？
*__tsuki_read_287
[eval exp="global.QReader.arm()"]
[p page="好开心，在我的协助下，露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31721.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 288)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「一边看设计图一边带着开心的表情做那种行为，果然找遍全世界也就只有你一个吧……就算是强制要求这个行为的我，也会觉得对自己的衣服兴奋的你太变态了」
*__tsuki_read_288
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「一边看设计图"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 289)']
[cm]
　作为仆从我为此感到高兴，然而露娜大人却觉得恶心。她的我行我素的部分我也很喜欢。
*__tsuki_read_289
[eval exp="global.QReader.arm()"]
[p page="作为仆从我为此感到高兴，然而"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31853.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 290)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈……啊，啊……露娜、大人……」
*__tsuki_read_290
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，哈……啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31722.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 291)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「非常可爱，按照那个势头继续吧。这边现在进展也非常顺利」
*__tsuki_read_291
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「非常可爱，按"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31854.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 292)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好、好的……！」
*__tsuki_read_292
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好、好的……！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 293)']
[cm]
　心情越来越兴奋。
*__tsuki_read_293
[eval exp="global.QReader.arm()"]
[p page="心情越来越兴奋。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 294)']
[cm]
　然而如果我到达终点的话，露娜大人的设计也就到此结束了。所以我想尽可能延长时间。
*__tsuki_read_294
[eval exp="global.QReader.arm()"]
[p page="然而如果我到达终点的话，露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31855.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 295)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，咕……哈，啊……啊，呜……」
*__tsuki_read_295
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，咕……哈，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 296)']
[cm]
　注意分寸，慢慢的……小心别让露娜大人发现……
*__tsuki_read_296
[eval exp="global.QReader.arm()"]
[p page="注意分寸，慢慢的……小心别让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 297)']
[cm]
　露娜大人向我的手上瞥了一眼。虽然是为了让她观看才这么做的，当然，还是不太希望被她凝视。
*__tsuki_read_297
[eval exp="global.QReader.arm()"]
[p page="露娜大人向我的手上瞥了一眼。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 298)']
[cm]
　另外，因为中途停手是不行的，我只能估计好一张设计图完成的时间，在那个时候迎接最后的瞬间……
*__tsuki_read_298
[eval exp="global.QReader.arm()"]
[p page="另外，因为中途停手是不行的，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31723.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 299)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你还是不明白啊」
*__tsuki_read_299
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你还是不明白"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31856.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 300)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……？」
*__tsuki_read_300
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31724.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 301)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「当你做好了被观察的觉悟之后，即使抵达终点也无法得到最好的表情。不变得更加下流的话我会困扰的」
*__tsuki_read_301
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「当你做好了被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31725.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 302)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「没办法，我帮你吧。你看」
*__tsuki_read_302
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「没办法，我帮"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31857.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 303)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……」
*__tsuki_read_303
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 304)']
[cm]
　就算她说要帮忙，但是现在她的两手都没闲着。
*__tsuki_read_304
[eval exp="global.QReader.arm()"]
[p page="就算她说要帮忙，但是现在她的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 305)']
[cm]
　露娜大人想说的话，基于这个位置的关系，稍微想想就明白了。
*__tsuki_read_305
[eval exp="global.QReader.arm()"]
[p page="露娜大人想说的话，基于这个位"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun35c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun35c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31858.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 306)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……！？」
*__tsuki_read_306
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊……！？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 307)']
[cm]
　露娜大人把脚伸了过来，用脚趾头摩擦我的前端。
*__tsuki_read_307
[eval exp="global.QReader.arm()"]
[p page="露娜大人把脚伸了过来，用脚趾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31726.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 308)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这样就能一边保持手上的活动一边玩弄你呢，心情不错」
*__tsuki_read_308
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这样就能一边"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31859.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 309)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，啊，怎么能这样……露娜大人……」
*__tsuki_read_309
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，啊，怎么能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31727.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 310)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你觉得你能够按照自己的想法操作我的快乐吗？想把我玩弄于股掌之中，真是了不起啊，朝日」
*__tsuki_read_310
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你觉得你能够"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31860.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 311)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「没有、那种……想法……嗯！嗯！露、露娜大人，请停下……哈……」
*__tsuki_read_311
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「没有、那种……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31728.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 312)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嚯，只是摩擦就足够了吗？快感已经充分提高了不是吗。再挤压一下就出来了吧？」
*__tsuki_read_312
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嚯，只是摩擦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31729.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 313)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「一边抵抗着我的视线，一边承受着无法抑制的快感，用自己的手演绎出自己最羞耻的姿态，我想观看的是这样的朝日啊」
*__tsuki_read_313
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「一边抵抗着我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31730.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 314)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「试图自己计算时机什么的，厚颜无耻也是有限度的。你不是说过要把羞耻心奉献给我吗？你只能在我看准了你最困扰的瞬间然后说出『可以释放了』的时候结束」
*__tsuki_read_314
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「试图自己计算"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31861.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 315)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是……非常、抱歉……！」
*__tsuki_read_315
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是……非常"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31731.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 316)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「作为惩罚，暂时加大摩擦力度。当然，不多忍耐一会儿就不原谅你」
*__tsuki_read_316
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「作为惩罚，暂"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31862.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 317)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，哈，哈……嗯，呵……哈……」
*__tsuki_read_317
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，哈，哈……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31732.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 318)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「因为这是惩罚呢，有意识地发出声音也没关系，当然并不强制」
*__tsuki_read_318
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「因为这是惩罚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 319)']
[cm]
　当然拒绝也是不被允许的吧。
*__tsuki_read_319
[eval exp="global.QReader.arm()"]
[p page="当然拒绝也是不被允许的吧。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31863.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 320)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊哈，哈，啊……哈，嗯，咕……啊，啊，呵……啊，啊……」
*__tsuki_read_320
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊哈，哈，啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31733.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 321)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「现在是什么状态？我想听你解说一下」
*__tsuki_read_321
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「现在是什么状"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31864.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 322)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「已经变得非常敏感……如果我手上的活动和露娜大人脚上的活动一起咬合的话，马上就要喷出来了一样的临界状态……」
*__tsuki_read_322
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「已经变得非常敏"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31865.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 323)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「感、感觉很爽……被露娜大人抚摸以后，变得更加舒服了」
*__tsuki_read_323
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「感、感觉很爽…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31734a.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 324)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是吗。我并不打算避开，射到我的脚上吧」
*__tsuki_read_324
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「是吗。我并不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31866.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 325)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是……」
*__tsuki_read_325
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 326)']
[cm]
　我发现那对我来说是强烈的背德行为，明明我最不想弄脏露娜大人的身体。
*__tsuki_read_326
[eval exp="global.QReader.arm()"]
[p page="我发现那对我来说是强烈的背德"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31867.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 327)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「已经、不行了……嗯，呜呜，哈……出、出来……出来了……」
*__tsuki_read_327
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「已经、不行了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31868.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 328)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「非常抱歉，温柔的露娜大人，我很想更多、更多地帮助露娜大人的设计……呜呜」
*__tsuki_read_328
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「非常抱歉，温柔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31735.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 329)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么我来告诉这样的朝日，到底做什么才能让我高兴」
*__tsuki_read_329
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么我来告诉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31869.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 330)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……？」
*__tsuki_read_330
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31736.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 331)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「实际上我想让清纯的朝日说出不好的话语，为此我记录了一些有名的句子」
*__tsuki_read_331
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「实际上我想让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 332)']
[cm]
　露娜大人用喜不自禁的样子从抽屉里取出纸片。虽然这人有时也说一些好话，但是基本上总喜欢提出各种违背常识的要求，我有一种不好的预感。
*__tsuki_read_332
[eval exp="global.QReader.arm()"]
[p page="露娜大人用喜不自禁的样子从抽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31737.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 333)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，从现在开始复读我说的话，我想看到一边吼叫这些句子一边结束的你」
*__tsuki_read_333
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，从现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31738.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 334)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「『在里面射出那么多会怀孕的』」
*__tsuki_read_334
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「『在里面射出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31870.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 335)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我不愿意」
*__tsuki_read_335
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我不愿意」"]
[eval exp="global.QReader.after()"]
[font size="36:36"]
[playse storage="data5/効果音/se810.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31739.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 336)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「怎么会！」
*__tsuki_read_336
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「怎么会！」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 337)']
[cm]
　虽然气息越来越弱，我还是冷静地彻底拒绝了。我是射出的一方，不明白“里面”指的是什么，而且我的身体本来就不能怀孕。
*__tsuki_read_337
[eval exp="global.QReader.arm()"]
[p page="虽然气息越来越弱，我还是冷静"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31871.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 338)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「就、就算是露娜大人的要求……嗯，我不能对露娜大人说谎……」
*__tsuki_read_338
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「就、就算是露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31740.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 339)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，我非常期待这个。你很不情愿的说出这句话，然后我一边说着『没办法呢』，一边强制使你结束的那个瞬间……」
*__tsuki_read_339
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，我非常"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31872.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 340)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不愿意的事情……就是不愿意……！」
*__tsuki_read_340
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不愿意的事情…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 341)']
[cm]
　只有这件事要坚决拒绝，就算这个行为可以接受，我还是不愿意说出这句话。
*__tsuki_read_341
[eval exp="global.QReader.arm()"]
[p page="只有这件事要坚决拒绝，就算这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31741.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 342)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我知道了，那就不说谎话了。『朝日酱的牛奶出来了』，可以说这句话吗？」
*__tsuki_read_342
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我知道了，那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31873.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 343)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「要是露娜大人再说这种下流的话……我就终止这个行为……」
*__tsuki_read_343
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「要是露娜大人再"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31742.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 344)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜、呜呜……朝日竟然、不接受……明明我那么期待……」
*__tsuki_read_344
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呜、呜呜……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 345)']
[cm]
　虽然让露娜大人失望了，但是只有这件事无法接受。因为如果一度同意了，今后露娜大人可能还会准备那种句子并从她的嘴里念出来，太危险了。
*__tsuki_read_345
[eval exp="global.QReader.arm()"]
[p page="虽然让露娜大人失望了，但是只"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 346)']
[cm]
　这个就让它赶快结束吧，尽管心情十分羞耻，为了到达绝顶我开始高速操弄自己的一部分。
*__tsuki_read_346
[eval exp="global.QReader.arm()"]
[p page="这个就让它赶快结束吧，尽管心"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31874.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 347)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，呵……哈……已经……快要、出来了……控制不了了……」
*__tsuki_read_347
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，呵……哈…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31743.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 348)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，这么快！朝日，到达界限的时候告诉我」
*__tsuki_read_348
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哈，这么快！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31875.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 349)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「已、已经……剩下只是时间的问题……稍微再受到一点刺激的话……」
*__tsuki_read_349
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「已、已经……剩"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31744.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 350)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼」
*__tsuki_read_350
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「哼」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 351)']
[cm]
　露娜大人的脚指头在我的前端挠了一下。
*__tsuki_read_351
[eval exp="global.QReader.arm()"]
[p page="露娜大人的脚指头在我的前端挠"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31876.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 352)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嘿呀！？」
*__tsuki_read_352
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嘿呀！？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31745.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 353)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，刚才的声音很可爱……噢」
*__tsuki_read_353
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，刚才的声"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31877.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 354)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嘿呀，啊，哈，停不下来，已经……！」
*__tsuki_read_354
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嘿呀，啊，哈，"]
[eval exp="global.QReader.after()"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅")']
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun35d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun35d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31878.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 355)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈！啊，啊……啊，啊……！」
*__tsuki_read_355
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈！啊，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 356)']
[cm]
　在某种程度上我是故意发出声音的。虽然有点担心会不会太造作，但是伴随着混乱的呼吸，好像还是让露娜大人满足了。
*__tsuki_read_356
[eval exp="global.QReader.arm()"]
[p page="在某种程度上我是故意发出声音"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31746.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 357)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「心情实在太好了。虽然没有说出我准备的句子令人遗憾，但是刚才的声音充分包含了痛苦、焦躁和爱情」
*__tsuki_read_357
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「心情实在太好"]
[eval exp="global.QReader.after()"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun35e.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun35e.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31879.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 358)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嘿呜！露、露娜大人，刚出来之后就玩弄，那个……请停下」
*__tsuki_read_358
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嘿呜！露、露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31747.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 359)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？啊，抱歉，稍微失去平衡了，脚滑了一下」
*__tsuki_read_359
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？啊，抱歉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31880.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 360)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个……知道了，我相信露娜大人」
*__tsuki_read_360
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个……知道了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 361)']
[cm]
　虽然比第一次少，露娜大人的脚被我身体里射出的东西弄脏了。
*__tsuki_read_361
[eval exp="global.QReader.arm()"]
[p page="虽然比第一次少，露娜大人的脚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 362)']
[cm]
　所以露娜大人的脚和我的前端都黏糊糊的。不理会这个状态，露娜大人用脚尖玩弄变得敏感的部位。
*__tsuki_read_362
[eval exp="global.QReader.arm()"]
[p page="所以露娜大人的脚和我的前端都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 363)']
[cm]
　敏感的地方被沾着高粘度液体的脚玩弄之后，我的前端又哔库哔库地喷出少量液体。但因为是第二次，而且力气已尽，逐渐萎缩变小了。
*__tsuki_read_363
[eval exp="global.QReader.arm()"]
[p page="敏感的地方被沾着高粘度液体的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31881.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 364)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈……」
*__tsuki_read_364
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，哈……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31748.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 365)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「累坏了吧，但是我很开心。我一直想看到这样的你，我希望你也能开心，前所未有的设计诞生了」
*__tsuki_read_365
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「累坏了吧，但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31882.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 366)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哇……哇」
*__tsuki_read_366
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哇……哇」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31749.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 367)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你也竭尽全力了吧。不过这是我的自信之作，也是你服务的结果，我表示感谢」
*__tsuki_read_367
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你也竭尽全力"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31883.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 368)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是……能得到露娜大人这句话，我就觉得自己已经尽力了……」
*__tsuki_read_368
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是……能得到露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31750.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 369)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛，还剩下一个愿望没有被你接受，要说留恋的话确实有点留恋……」
*__tsuki_read_369
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嘛，还剩下一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31884.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 370)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那个……非常抱歉」
*__tsuki_read_370
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那、那个……非"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 371)']
[cm]
　在主人面前我本想摆正姿势道歉，但是身体使不上劲，只能保持这个姿势说话。
*__tsuki_read_371
[eval exp="global.QReader.arm()"]
[p page="在主人面前我本想摆正姿势道歉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 372)']
[cm]
　啊，太丢脸了。就算是刚刚结束那种行为，作为露娜大人的仆从，我想把自己弄整齐。
*__tsuki_read_372
[eval exp="global.QReader.arm()"]
[p page="啊，太丢脸了。就算是刚刚结束"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31885.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 373)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「非常抱歉……我马上起来」
*__tsuki_read_373
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「非常抱歉……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 374)']
[cm]
　露娜大人用微笑的目光看着我。
*__tsuki_read_374
[eval exp="global.QReader.arm()"]
[p page="露娜大人用微笑的目光看着我。"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se018.ogg" buf="1" vol="50"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31751.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 375)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「想做到最后吗」
*__tsuki_read_375
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「想做到最后吗"]
[eval exp="global.QReader.after()"]
[quake time=500 timemode=ms hmax=0 vmax=10]
[eval exp='global.QReader.unit("アフター/l31_04c4", 376)']
[cm]
　为了起身而振奋出来的力气，因为这一句话而全部流失了。
*__tsuki_read_376
[eval exp="global.QReader.arm()"]
[p page="为了起身而振奋出来的力气，因"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31886.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 377)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜大人刚刚说了什么……最后？是吗？」
*__tsuki_read_377
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露、露娜大人刚"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31752.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 378)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「最后就是最后，我想给你的身体里面插入某个不好的东西」
*__tsuki_read_378
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「最后就是最后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31887.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 379)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但、但是我已经到了极限……不能再做更多了」
*__tsuki_read_379
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但、但是我已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31753.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 380)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我并不是说想让你到达最后，我说的是想给你的身体里插入某个东西」
*__tsuki_read_380
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我并不是说想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31754.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 381)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「当然我并不强求。但是如果你道歉的话，又会怎么样」
*__tsuki_read_381
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「当然我并不强"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 382)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
*__tsuki_read_382
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 383)']
[cm]
　一天两次太辛苦了吗，刚刚射出的那个地方有点痛，另外也有一种疲劳的感觉。
*__tsuki_read_383
[eval exp="global.QReader.arm()"]
[p page="一天两次太辛苦了吗，刚刚射出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 384)']
[cm]
　但是我夺走了她的一项乐趣……我不希望这个人的嘴里说出那种词语，所以今后也会继续拒绝吧。
*__tsuki_read_384
[eval exp="global.QReader.arm()"]
[p page="但是我夺走了她的一项乐趣……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 385)']
[cm]
　精神层面无法让步的部分，在身体上宽容一些比较好吗？我如此考虑。
*__tsuki_read_385
[eval exp="global.QReader.arm()"]
[p page="精神层面无法让步的部分，在身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 386)']
[cm]
　即便如此，身体还是起不来。我只能横着翻过身，为了不弄疼下巴而把胳膊垫在脸下面，立起膝盖把腰向上挺。
*__tsuki_read_386
[eval exp="global.QReader.arm()"]
[p page="即便如此，身体还是起不来。我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31755.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 387)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？怎么变成了非常下流的姿势」
*__tsuki_read_387
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？怎么变成"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31888.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 388)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我想被露娜大人为所欲为」
*__tsuki_read_388
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我想被露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 389)']
[cm]
　我并没有勉强。为了传达这个意思，我用鲜明的声音说。
*__tsuki_read_389
[eval exp="global.QReader.arm()"]
[p page="我并没有勉强。为了传达这个意"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31756.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 390)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「累了就说出来」
*__tsuki_read_390
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「累了就说出来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31889.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 391)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，第一次是惩罚，第二次是为了画设计图，我想露娜大人可能还没有得到纯粹的享受」
*__tsuki_read_391
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不，第一次是惩"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31890.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 392)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「所以在今天这个活动的最后……请用这种方式满足吧」
*__tsuki_read_392
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「所以在今天这个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31757.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 393)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「谢谢，我已经心满意足了」
*__tsuki_read_393
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「谢谢，我已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 394)']
[cm]
　露娜大人伸手拿起道具，绕到我的后侧，这样一定又会变得幸福吧。
*__tsuki_read_394
[eval exp="global.QReader.arm()"]
[p page="露娜大人伸手拿起道具，绕到我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun36a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun36a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 395)']
[cm]
　虽说如此，我已经累了，体力也到了极限。
*__tsuki_read_395
[eval exp="global.QReader.arm()"]
[p page="虽说如此，我已经累了，体力也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 396)']
[cm]
　没有力气活动身体，正因为自己动不了……
*__tsuki_read_396
[eval exp="global.QReader.arm()"]
[p page="没有力气活动身体，正因为自己"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31891.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 397)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「请原谅我把屁股朝向露娜大人……」
*__tsuki_read_397
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「请原谅我把屁股"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31758.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 398)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「反正就算我说我是因为喜欢才这样做的，你的罪责意识还是不会消失吧。那么这样说吧，我知道了，原谅你，全方位地原谅你，原谅你的一切」
*__tsuki_read_398
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「反正就算我说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31892.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 399)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「非常感谢，温柔的露娜大人」
*__tsuki_read_399
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「非常感谢，温柔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 400)']
[cm]
　我的心情很像获得了救赎一样。
*__tsuki_read_400
[eval exp="global.QReader.arm()"]
[p page="我的心情很像获得了救赎一样。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31759.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 401)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你没有感到体内放入异物的恐惧吗？全是抱歉啊、累了啊之类的」
*__tsuki_read_401
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你没有感到体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31893.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 402)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「都已经经历过了」
*__tsuki_read_402
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「都已经经历过了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31760.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 403)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「已经不害怕了吗」
*__tsuki_read_403
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「已经不害怕了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31894.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 404)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那种感情无论经历多少次还是不会消失，但是说出疼痛或者恐惧的话，只会让露娜大人有所顾虑，那可不是我的本意」
*__tsuki_read_404
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那种感情无论经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31761.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 405)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日」
*__tsuki_read_405
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31895.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 406)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「在」
*__tsuki_read_406
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「在」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31762.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 407)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「下周休息的时候，我们两个待在工作室里吧。把今天画的服装设计图做成衣服也不错呢，还能帮助你复习」
*__tsuki_read_407
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「下周休息的时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31896.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 408)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好、好的！我很期待，温柔的露娜大人！」
*__tsuki_read_408
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好、好的！我很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 409)']
[cm]
　啊，下周又能度过美好的一天，想象着两人一起做衣服的情景，就会回想起曾经被她称为诚实的那段做衣服的日子，那都是因为和这个人在一起的缘故。
*__tsuki_read_409
[eval exp="global.QReader.arm()"]
[p page="啊，下周又能度过美好的一天，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31897.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 410)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人，我已经没有任何不安了。来吧，请按照露娜大人喜欢的方式做吧！」
*__tsuki_read_410
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人，我已"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31763.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 411)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯、嗯。但是，这是怎么了，发出那么精气十足的声音，我还以为我正在和在朝日的屁股说话呢」
*__tsuki_read_411
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯、嗯。但是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31898.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 412)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「干劲满彻斯特（注：这是“干劲满满”和“曼彻斯特”的合体）」
*__tsuki_read_412
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「干劲满彻斯特（"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31764.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 413)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你把故乡当成什么了？向你母亲大人道歉」
*__tsuki_read_413
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你把故乡当成"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 414)']
[cm]
　但是我想愉快地度过这个时间啊，不过我也知道露娜大人比较重视气氛，所以不再做更多发言。
*__tsuki_read_414
[eval exp="global.QReader.arm()"]
[p page="但是我想愉快地度过这个时间啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 415)']
[cm]
　在此期间，我感觉到身上滴了很多润滑液。好紧张啊，必须放松……
*__tsuki_read_415
[eval exp="global.QReader.arm()"]
[p page="在此期间，我感觉到身上滴了很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun36b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun36b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[quake time=500 timemode=ms hmax=0 vmax=10]
[playse storage="data5/効果音/se134.ogg" buf="1"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 416)']
[cm]
　嗯咕！
*__tsuki_read_416
[eval exp="global.QReader.arm()"]
[p page="嗯咕！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 417)']
[cm]
　我感觉到体内被插入了异物，无法控制地用上了力，我知道自己那里有点紧，不由自主地抗拒。
*__tsuki_read_417
[eval exp="global.QReader.arm()"]
[p page="我感觉到体内被插入了异物，无"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 418)']
[cm]
　然而还是无法阻止涂了润滑油的道具滑进去，我的身体迅速将其吞到最深处。
*__tsuki_read_418
[eval exp="global.QReader.arm()"]
[p page="然而还是无法阻止涂了润滑油的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31899.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 419)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈……呵……呵」
*__tsuki_read_419
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，哈……呵…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31765.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 420)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「可以继续吗」
*__tsuki_read_420
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「可以继续吗」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31900.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 421)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是的，请别客气……不对，请随心所欲吧」
*__tsuki_read_421
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是的，请别"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 422)']
[cm]
　点了点头，接着感觉到有个坚硬的东西嗞噜嗞噜地在我身体里进进出出。
*__tsuki_read_422
[eval exp="global.QReader.arm()"]
[p page="点了点头，接着感觉到有个坚硬"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 423)']
[cm]
　并不是那么疼痛……然而，受到压迫的肚子有点涨。剩下就是等到露娜大人满足为止，希望她高兴就好。
*__tsuki_read_423
[eval exp="global.QReader.arm()"]
[p page="并不是那么疼痛……然而，受到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31901.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 424)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，呵，呼……哈，哈……嗯，咕……」
*__tsuki_read_424
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，呵，呼……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31902.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 425)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，咕……嗯，哈，呵……哈，哈，哈……」
*__tsuki_read_425
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，咕……嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31903.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 426)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呵……哈啊……哈，啊……哈，嗯……呵……」
*__tsuki_read_426
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「呵……哈啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 427)']
[cm]
　几乎没有反应让她觉得无聊吗，露娜大人有时把异物插入到最深处，然后玩弄我身体的其他部分。这么想像着，发现消磨时间的露娜大人很可爱。
*__tsuki_read_427
[eval exp="global.QReader.arm()"]
[p page="几乎没有反应让她觉得无聊吗，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 428)']
[cm]
　我已经把身体完全交给了露娜大人，无法自己活动，单纯的接受……乃至于此。
*__tsuki_read_428
[eval exp="global.QReader.arm()"]
[p page="我已经把身体完全交给了露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31904.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 429)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……哈，哈……哈，嗯……呵……啊……」
*__tsuki_read_429
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈……哈，哈…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 430)']
[cm]
　啊嘞……怎么了……
*__tsuki_read_430
[eval exp="global.QReader.arm()"]
[p page="啊嘞……怎么了……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31905.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 431)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，呵……哈，啊，哈……」
*__tsuki_read_431
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，呵……哈，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31766.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 432)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，刚才的声音不错，挺香艳的」
*__tsuki_read_432
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，刚才的声"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31906.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 433)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是……那个，怎么……总感觉……」
*__tsuki_read_433
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是……那个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31767.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 434)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「舒服吗？」
*__tsuki_read_434
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「舒服吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31907.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 435)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
*__tsuki_read_435
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 436)']
[cm]
　无法回答，为什么呢……我并没有那种打算，这种事情以前从来没有过。
*__tsuki_read_436
[eval exp="global.QReader.arm()"]
[p page="无法回答，为什么呢……我并没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 437)']
[cm]
　这、这样下去……总感觉会发生不得了的事。未知的感觉非常可怕。
*__tsuki_read_437
[eval exp="global.QReader.arm()"]
[p page="这、这样下去……总感觉会发生"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31908.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 438)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，啊，啊……不，什么，哈……哈，啊，啊……」
*__tsuki_read_438
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，啊，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31909.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 439)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，啊，露娜、大人……我、感觉、很害怕……腰不由自主地颤抖……啊，呀，啊，哈……！」
*__tsuki_read_439
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，啊，露娜、"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31768.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 440)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你啊，正在发出很多声音哦，而且带着相当多的热量」
*__tsuki_read_440
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你啊，正在发"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31910.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 441)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「已、已经……明明是、这种状态，却要出来了……哈，啊！啊，啊……啊，哈……嘿呜！」
*__tsuki_read_441
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「已、已经……明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31769.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 442)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嚯，要是这样就能满足的话那就太好玩了呢」
*__tsuki_read_442
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嚯，要是这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 443)']
[cm]
　露娜大人没有停下来的意思。在不断循环的插入过程中，明明我已经放松了力气，但是身体还在不停地颤抖，这种感觉还是第一次。
*__tsuki_read_443
[eval exp="global.QReader.arm()"]
[p page="露娜大人没有停下来的意思。在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 444)']
[cm]
　不，这个……莫非不是什么好情况……？
*__tsuki_read_444
[eval exp="global.QReader.arm()"]
[p page="不，这个……莫非不是什么好情"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31911.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 445)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈，啊，嘿……嘿！啊，啊！啊，呀，哇，呀，呀」
*__tsuki_read_445
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，哈，啊，嘿"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31770.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 446)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，你好可爱」
*__tsuki_read_446
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，你好可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31912.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 447)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊！啊，呀，露娜、大人……暂停，啊！啊！啊！嘿呜！」
*__tsuki_read_447
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊！啊，呀，露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31913.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 448)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真、的、不行……出、来了……啊！啊！呐，嘿，哈！」
*__tsuki_read_448
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「真、的、不行…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31771.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 449)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「出来又有何不可。我们现在正在做的，就是那种行为吧？」
*__tsuki_read_449
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「出来又有何不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31914.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 450)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，啊，哈，呜，呜……嗯！哈，那个，我，已经……啊！啊！」
*__tsuki_read_450
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，啊，哈，呜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 451)']
[cm]
　不行，腰在颤抖。和以前不同，现在是无意识地发出声音，我所不知道的快感正在靠近。
*__tsuki_read_451
[eval exp="global.QReader.arm()"]
[p page="不行，腰在颤抖。和以前不同，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 452)']
[cm]
　距离那个瞬间已经不远了，我转向露娜大人，渴求似的把腰向上挺。
*__tsuki_read_452
[eval exp="global.QReader.arm()"]
[p page="距离那个瞬间已经不远了，我转"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31915.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 453)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，哈，啊，啊！哈，啊，啊，出来、了……！」
*__tsuki_read_453
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，哈，啊，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31772.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 454)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「到达之后今天就结束了，来吧，朝日」
*__tsuki_read_454
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「到达之后今天"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 455)']
[cm]
　和平时一样的温柔声音，露娜大人把手掌放在我插了道具的屁股上——
*__tsuki_read_455
[eval exp="global.QReader.arm()"]
[p page="和平时一样的温柔声音，露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31916.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 456)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，那个，现在，不行……现在，压进去的话……啊，露娜大人……啊，嘿啊！」
*__tsuki_read_456
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，那个，现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 457)']
[cm]
　——她毫不留情地把异物压入我的最深处。
*__tsuki_read_457
[eval exp="global.QReader.arm()"]
[p page="——她毫不留情地把异物压入我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31773.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 458)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「去吧」
*__tsuki_read_458
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「去吧」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun36c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun36c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31917.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 459)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊——！啊！啊……啊，啊，啊――！」
*__tsuki_read_459
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊——！啊！啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 460)']
[cm]
　道具被压入了身体深处，液体出来的地方本身并没有被触及，却和我的声音一样尽情地喷射而出。
*__tsuki_read_460
[eval exp="global.QReader.arm()"]
[p page="道具被压入了身体深处，液体出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 461)']
[cm]
　明明今天已经体验了两次。无法停止的液体，污染了主人宝贵的绒毯。
*__tsuki_read_461
[eval exp="global.QReader.arm()"]
[p page="明明今天已经体验了两次。无法"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 462)']
[cm]
　但是那种理性已经不管用了。本来就是这么羞耻的姿势，腰还在不停地颤抖，两腿像硬直了一样使足了劲。
*__tsuki_read_462
[eval exp="global.QReader.arm()"]
[p page="但是那种理性已经不管用了。本"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/lun36d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/lun36d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31918.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 463)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……啊……啊……」
*__tsuki_read_463
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊……啊……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 464)']
[cm]
　然后上半身使不上劲了。比今天品尝过的两次快感更上一层的感觉，用尽了剩下的全部体力。
*__tsuki_read_464
[eval exp="global.QReader.arm()"]
[p page="然后上半身使不上劲了。比今天"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31774.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 465)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「即使不玩弄这里，也有可能到达终点，我好像看过这样的文章……」
*__tsuki_read_465
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「即使不玩弄这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31775.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 466)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「如果那是真的，我想为了朝日研究一下。今后也会陪着我吧」
*__tsuki_read_466
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「如果那是真的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 467)']
[cm]
　我感觉这是一扇绝对不能打开的门。要是记住了这种行为，喜欢取悦我的露娜大人，不是偶然、而是每次在抵达顶点之前都会练习吧。
*__tsuki_read_467
[eval exp="global.QReader.arm()"]
[p page="我感觉这是一扇绝对不能打开的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 468)']
[cm]
　这是一种无法承受的快感，就连抵抗也做不到，甚至有一种错觉，全身变得像海牛一样柔软，皮肤全部变成了感受快感的器官。
*__tsuki_read_468
[eval exp="global.QReader.arm()"]
[p page="这是一种无法承受的快感，就连"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 469)']
[cm]
　太可怕了……但是也不可能隐藏一度展示过的东西。
*__tsuki_read_469
[eval exp="global.QReader.arm()"]
[p page="太可怕了……但是也不可能隐藏"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31919.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 470)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「如果您希望的话……请手下留情，温柔的露娜大人」
*__tsuki_read_470
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「如果您希望的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 471)']
[cm]
　为了她就连快乐也接受了，就像中途说过的那样，这个主人连我的性欲也熟练地掌握了。
*__tsuki_read_471
[eval exp="global.QReader.arm()"]
[p page="为了她就连快乐也接受了，就像"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 472)']
[cm]
　只要有她在，我就不会堕落。这份愉悦也无法和被主人认可时的快乐相提并论，身心全都交给她吧。
*__tsuki_read_472
[eval exp="global.QReader.arm()"]
[p page="只要有她在，我就不会堕落。这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 473)']
[cm]
　事实上，我已经连一根手指都动不了了。明明不能让她做这种事的，露娜大人却主动擦拭着我污秽的身体。
*__tsuki_read_473
[eval exp="global.QReader.arm()"]
[p page="事实上，我已经连一根手指都动"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31776.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 474)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，我说过从下周开始把这个设计做成衣服，还是算了」
*__tsuki_read_474
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，我说过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31920.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 475)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶？」
*__tsuki_read_475
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31777.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 476)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「从明天开始也可以，你想开始的话，随时跟我说」
*__tsuki_read_476
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「从明天开始也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31921.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 477)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……好的。被您倾注了那么多的爱，我现在心情非常好」
*__tsuki_read_477
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人……好"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="savefilter" arg="0"]
[eval exp='global.QFx.prepareUnit("avg2", [], [%["wait" => "click:500"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[return]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30h.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30h.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 478)']
[cm]
　之后，「被发现的时候再说，我来承担责任」，因为露娜大人都这么说了，我们两个一起去浴室冲洗了身体。
*__tsuki_read_478
[eval exp="global.QReader.arm()"]
[p page="之后，「被发现的时候再说，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 479)']
[cm]
　帮助露娜大人冲洗头发的时间，真的非常幸福，她说比自己洗得更舒服。
*__tsuki_read_479
[eval exp="global.QReader.arm()"]
[p page="帮助露娜大人冲洗头发的时间，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 480)']
[cm]
　用毛巾把头发卷起来之后，露娜大人说「看起来就像朝日一样」，这样没问题吗。
*__tsuki_read_480
[eval exp="global.QReader.arm()"]
[p page="用毛巾把头发卷起来之后，露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 481)']
[cm]
　但是我们度过了一段幸福的时候，虽然也稍微发生了一些不得了的事，但是对我来说只要最后能和露娜大人一起泡在浴池里，无论什么都可以原谅。
*__tsuki_read_481
[eval exp="global.QReader.arm()"]
[p page="但是我们度过了一段幸福的时候"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 482)']
[cm]
　但是作为主要的目的，露娜大人的设计图――
*__tsuki_read_482
[eval exp="global.QReader.arm()"]
[p page="但是作为主要的目的，露娜大人"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[faceimg show="true"]
[playbgm storage="data1/音楽/bgm11.ogg" vol="100"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg04c.png"], "render" => true], %["kind" => "actor", "id" => 7, "props" => %["file0" => "山吹八千代/", "file1" => "YAT_", "file2" => "S_", "file3" => "0_", "file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg04c.png"])']
[eval exp='global.QActors.update(7, %["file0" => "山吹八千代/", "file1" => "YAT_", "file2" => "S_", "file3" => "0_", "file4" => "0_", "file5" => "04", "storage" => "dpng_fixed/data3/立ち絵/山吹八千代/yat_s_0_0_04.png"], "avg2")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_yat31133.ogg")']
[eval exp='global.QReader.unit("アフター/l31_04c4", 483)']
[cm]
[font size=20 color=0xffffff]【山吹八千代】[resetfont][r]「啊，这是新的设计图吗？呵呵，看起来做得非常好呢，稍微看一下……」
*__tsuki_read_483
[eval exp="global.QReader.arm()"]
[p page="【山吹八千代】「啊，这是新的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "13", "storage" => "dpng_fixed/data12/立ち絵/山吹八千代/yat_s_0_0_13.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "13", "storage" => "dpng_fixed/data12/立ち絵/山吹八千代/yat_s_0_0_13.png"], "avg2")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 484)']
[cm]
[font size=20 color=0xffffff]【山吹八千代】[resetfont][r]「…………」
*__tsuki_read_484
[eval exp="global.QReader.arm()"]
[p page="【山吹八千代】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 7, "props" => %["file5" => "18", "storage" => "dpng_fixed/data3/立ち絵/山吹八千代/yat_s_0_0_18.png"]]], [])']
[eval exp='global.QActors.update(7, %["file5" => "18", "storage" => "dpng_fixed/data3/立ち絵/山吹八千代/yat_s_0_0_18.png"], "avg2")']
[eval exp='global.QReader.playVoice("data12/ボイス/v_yat31134.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 485)']
[cm]
[font size=20 color=0xffffff]【山吹八千代】[resetfont][r]「总、总觉得，这是个让人看着就会脸上发热的设计呢。对我来说，可能稍微有点不合适，失礼了」
*__tsuki_read_485
[eval exp="global.QReader.arm()"]
[p page="【山吹八千代】「总、总觉得，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 6, "props" => %["file3" => "5_", "file5" => "01", "storage" => "dpng_fixed/data15/立ち絵/朝日/asa_s_5_0_01.png"]], %["kind" => "actor", "id" => 7, "props" => %["show" => "false"]]], [])']
[eval exp='global.QActors.update(6, %["file3" => "5_", "file5" => "01", "storage" => "dpng_fixed/data15/立ち絵/朝日/asa_s_5_0_01.png"], "avg2")']
[eval exp='global.QActors.update(7, %["show" => "false"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa31922.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 486)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「八千代小姐对露娜大人的设计打分打得这么严格真是罕见呢……」
*__tsuki_read_486
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「八千代小姐对露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["file3" => "0_", "file5" => "02", "show" => "true", "x" => "390", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_0_0_02.png"]]], [])']
[eval exp='global.QActors.update(1, %["file3" => "0_", "file5" => "02", "show" => "true", "x" => "390", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_0_0_02.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_lun31778.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 487)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，也许就是那么差吧」
*__tsuki_read_487
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，也许就是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 3, "props" => %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "2_", "file4" => "1_", "file5" => "04", "x" => "890", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]]], [])']
[eval exp='global.QActors.update(3, %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "2_", "file4" => "1_", "file5" => "04", "x" => "890", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"], "avg2")']
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj31059.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 488)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哎呀，什么的说？设计图的说？我来给你看看，哦呵呵呵！」
*__tsuki_read_488
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「哎呀，什么的说？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 3, "props" => %["file5" => "13", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_2_1_13.png"]]], [])']
[eval exp='global.QActors.update(3, %["file5" => "13", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_2_1_13.png"], "avg2")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 489)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「…………」
*__tsuki_read_489
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 3, "props" => %["file5" => "16", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_s_2_1_16.png"]]], [])']
[eval exp='global.QActors.update(3, %["file5" => "16", "storage" => "dpng_fixed/data9/立ち絵/ユルシュール/ufj_s_2_1_16.png"], "avg2")']
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj31060.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 490)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「稍、稍微、感觉身体里面有点疼，对不碧池」
*__tsuki_read_490
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「稍、稍微、感觉身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 1, "props" => %["show" => "false"]], %["kind" => "actor", "id" => 3, "props" => %["show" => "false"]]], [])']
[eval exp='global.QActors.update(1, %["show" => "false"], "avg2")']
[eval exp='global.QActors.update(3, %["show" => "false"], "avg2")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 491)']
[cm]
　这个设计即使让湊观看，一句「不错的设计呢！」就收拾了，但是有实力的人更有可能红着脸离开。
*__tsuki_read_491
[eval exp="global.QReader.arm()"]
[p page="这个设计即使让湊观看，一句「"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/l31_04c4", 492)']
[cm]
　莫非因为是那种行为的结果产生的设计，所以即使非常革新，总觉得有些地方正在渗出色气……
*__tsuki_read_492
[eval exp="global.QReader.arm()"]
[p page="莫非因为是那种行为的结果产生"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_01:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg08c.png"], "render" => true]], [%["fade" => "rule:500:wipe_01:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg08c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/l31_04c4", 493)']
[cm]
　后来，那个设计被露娜大人命名为「禁断之门」。做成衣服的话，似乎要等稍微大一点了再说。
*__tsuki_read_493
[eval exp="global.QReader.arm()"]
[p page="后来，那个设计被露娜大人命名"]
[eval exp="global.QReader.after()"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[eval exp='global.QFx.prepareUnit("avg2", [], [%["fade" => "cut"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[eval exp='global.QFx.prepareUnit("avg2", [], [%["fade" => "cut", "wait" => "click:2000"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/アフター/l32_01a.ks" target="*MAIN"]
