; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("アフター/u32_02d", 0)']
[scenetitle arg="\"游龙戏凤（玛丽莲·梦露同名电影）\"|\"9月上旬\""]
[eval exp='global.SceneName = "游龙戏凤（玛丽莲·梦露同名电影）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("アフター/u32_02d")']
[if exp="Q.ResultInt==1"]
[qscene file="アフター/u32_02d"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/u32_02e.ks" target="*MAIN"]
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
[playbgm storage="data1/音楽/bgm42.ogg"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07c.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 2, "props" => %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "5_", "file4" => "1_", "file5" => "00", "show" => "false", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_1_00.png"]]], [])']
[eval exp='global.QActors.update(2, %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "5_", "file4" => "1_", "file5" => "00", "show" => "false", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_1_00.png"], "avg2")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33303.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 0)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那么王子，给我老实待着别动」
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那么王子，给我老"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_4_1_00"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33304.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 1)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「老实待着？」
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「老实待着？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"], "avg2")']
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33304.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02d", 2)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我平常就觉得了，游星总是在考虑要取悦我，考虑让自己获得愉悦的意识很淡薄」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我平常就觉得了，"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_4_1_04"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33305.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 3)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我记得以前好像也说过，没有这回事哦。但是，我的愉悦是建立在对方能够开心的基础上的，这是事实」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我记得以前好像"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33305.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 4)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那么，如果我告诉你无视我也可以呢？」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那么，如果我告诉"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_4_1_03"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33306.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 5)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔嗯……」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「唔嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 6)']
[cm]
　如果不用考虑为尤希服务的话……
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="如果不用考虑为尤希服务的话…"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_4_1_05"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33307.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 7)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「咦？好像没什么特别想做的事了呢？」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「咦？好像没什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "0_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_0_03.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "0_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_0_03.png"], "avg2")']
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33306.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02d", 8)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「果然会变成这样啊，那就让我强行使你产生感觉吧」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「果然会变成这样啊"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_4_1_15"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33308.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 9)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哇」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哇」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 10)']
[cm]
　被尤希这么说了之后，我也第一次开始反省起自己缺乏对性的积极性。但是我最喜欢的，就是让喜欢的人能露出高兴的表情嘛。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="被尤希这么说了之后，我也第一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 11)']
[cm]
　在我这么考虑的期间，尤希开始脱起身上的衣服。
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="在我这么考虑的期间，尤希开始"]
[eval exp="global.QReader.after()"]
[facehide]
[qlie tag="savefilter" arg="1"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj34a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj34a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33307.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 12)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我想要游星变得会去主动渴求我的身体」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我想要游星变得会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 13)']
[cm]
　不如说，这个怎么看都是我被袭击了啊。
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="不如说，这个怎么看都是我被袭"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33308.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 14)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「如果我碰到哪儿让你觉得舒服的话，就一点不漏地告诉我吧。我不是对你说不要跟我客气，我是在命令你必须要告诉我」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「如果我碰到哪儿让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 15)']
[cm]
　尤希捏住我的乳头开始不断玩弄起来。
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="尤希捏住我的乳头开始不断玩弄"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33309.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 16)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个……与其说客气，如果我说停手的话你会听吗？」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那个……与其说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33309.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 17)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「如果是『痛』的话我会停下，但如果是『害羞』的话我是不会停的」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「如果是『痛』的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33310.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 18)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不知不觉已经被尤希主动进攻了……？」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不知不觉已经被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33310.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 19)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不是这样的，只是在开发游星而已。最终目的是让变得像野兽一样的游星来忘我地主动贪求我的身体」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「不是这样的，只是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 20)']
[cm]
　会变成那样么……野兽。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="会变成那样么……野兽。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33311.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 21)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「什么都不做的我，与其说是野兽，不如说是树懒呢」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「什么都不做的我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ")']
[font size="30:30"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33312.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 22)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊！」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊！」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.unit("アフター/u32_02d", 23)']
[cm]
　她用手指握住了我重要部位的敏感尖端。
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="她用手指握住了我重要部位的敏"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33311.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 24)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「感觉舒服吗……？」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「感觉舒服吗……？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33313.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 25)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「比起舒服，不如说好痒啊……是那种不想被人多次触摸的感觉……」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「比起舒服，不如"]
[eval exp="global.QReader.after()"]
[font size="30:30"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33314.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 26)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊！不，等等！」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊！不，等等！"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.unit("アフター/u32_02d", 27)']
[cm]
「不想被人多次触摸」的话刚一说完，她的手像是摩擦一般地抚摸起我的命根，从未有过的难忍感触向我袭来。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="「不想被人多次触摸」的话刚一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33315.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 28)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤希，这个我不喜欢啊。这并不是『舒服』，而是『难以忍受』啊」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「尤希，这个我不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33312.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 29)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「痒吗？还是说疼呢？」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「痒吗？还是说疼呢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33316.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 30)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哪个都不是，打个比方的话，就是从来没有暴露于外的娇柔肌肤被握住了的感觉」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哪个都不是，打"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33313.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 31)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这和舒服有什么区别？这么摩擦的话，你的身体也会颤抖，被我握住的地方也会变大，你的气息也会变得凌乱」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「这和舒服有什么区"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33317.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 32)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是，并没有像平常那样的有什么要射出来的感觉哦，有的只是无论如何都难以忍耐的感觉」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「但是，并没有像"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33314.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 33)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那么，把这个难以忍耐的感觉一直忍耐下去的话会怎么样呢？」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那么，把这个难以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 34)']
[cm]
　听到尤希残忍的质问，我不停地用力摇着头。
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="听到尤希残忍的质问，我不停地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 35)']
[cm]
　虽然应该不是想要欺负我，但尤希正用探究真伪似的表情看着我的脸。但是，如果真的被做了那样的事的话，只要我的身体没被固定，就一定会挣扎吧。
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="虽然应该不是想要欺负我，但尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33315.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 36)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「干着的话确实是难以忍耐呢，但是只要抹上些唾液什么的就没问题了吧？」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「干着的话确实是难"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33318.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 37)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「别说没问题了，那反而会在其他意义上让我忍不住了。说不定很快就会射出来了」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「别说没问题了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33316.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 38)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那可不行。我要做到还差一点的时候就收手，让你着急，最终让你忍耐不住，主动来渴求我的身体」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那可不行。我要做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33319.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 39)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「正常地来就好啊，正常地来的话，我觉得自己应该也是会想要和尤希结合的哦？」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「正常地来就好啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33317.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 40)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「所以说，我想看到的不是像这样冷静思考的状态，而是你欲火攻心的脸啊」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「所以说，我想看到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 41)']
[cm]
　尤希将唾液滴在了自己的手上。明白接下来自己将会被怎么对待，虽然我很想阻止，但考虑到这个行为的最终目的，又让我很难去开口拒绝。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="尤希将唾液滴在了自己的手上。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj34b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj34b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02d", 42)']
[cm]
　尤希沾着温暖粘液的手，包裹住了我敏感的尖端，有种粘湿而淫靡的感觉
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="尤希沾着温暖粘液的手，包裹住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33320.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 43)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呜……很舒服，哦？」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呜……很舒服，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33318.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 44)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我还没动呢，接下来才是舒服的时候」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我还没动呢，接下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 45)']
[cm]
　伴随着尤希的手的上下动作，不论是视觉也好，听觉也好，触觉也好，都能感觉到我的尖端正被粘液所缠绕。
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="伴随着尤希的手的上下动作，不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 46)']
[cm]
　代替润滑油的唾液的粘滑感触，让这个行为变得淫靡起来，手掌的摩擦也逐渐变得充满官能色彩。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="代替润滑油的唾液的粘滑感触，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 47)']
[cm]
　润滑油不够用了的话，尤希会马上用另一侧的手带来新的唾液补给。顺便，我胸部的凸起也被附着上了同样的东西。
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="润滑油不够用了的话，尤希会马"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33321.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 48)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈……嗯，啊……」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈……嗯，啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33319.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 49)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「表情开始变得迷乱起来了……这是有感觉的证据。想要用我的身体的话，随时说出来也没关系哦？」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「表情开始变得迷乱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33322.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 50)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那，让我用用吧……尤希的身体」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那，让我用用吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33320.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 51)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「你想要怎么做呢？」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「你想要怎么做呢？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33323.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 52)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这个倒是还没想好……」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这个倒是还没想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33324.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 53)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊！等等等等，呀，要射了……那里，很敏感……！」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊！等等等等，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 54)']
[cm]
　我的东西被她上下高速地摩擦着，似乎是不能原谅我刚刚的敷衍。
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="我的东西被她上下高速地摩擦着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 55)']
[cm]
　不久，她的食指伸向了我那部分的中心线，以我最敏感的地方为对象，用爱抚的手势动了起来。那明显是看穿了我的快感点的刺激，正时缓时急地动着，有意让我着急。
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="不久，她的食指伸向了我那部分"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33325.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 56)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔，呜呜……那种，让我着急的动作……啊……嗯……」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「唔，呜呜……那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33321.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 57)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼呼，能感觉到我的手中在一跳一跳的呢。我每次做的时候，也不是什么都没有考虑的哦？」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「呼呼，能感觉到我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33322.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 58)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「像这样充分润滑之后，就能明白到底要用多大程度的力气才好了」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「像这样充分润滑之"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 59)']
[cm]
　尤希改变了手握的方法。从之前的以上下摩擦为主的姿势，变成了稍微留出点缝隙，手腕九十度弯曲反复的姿势。
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="尤希改变了手握的方法。从之前"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 60)']
[cm]
　她的手一下下地回转着，手中握着我的尖端。
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="她的手一下下地回转着，手中握"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33323.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 61)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这种激烈的，已经！」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「这种激烈的，已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj34c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj34c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33326.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 62)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呀啊啊！」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呀啊啊！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 63)']
[cm]
　那是让我下意识把脚都打开了的强烈快感。
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="那是让我下意识把脚都打开了的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 64)']
[cm]
　今天尤希的目的我终于明白了。她并不是想要刺激本体部分来压榨我，而是想要通过执拗地刺激尖端，让我的大脑被快感充满。
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="今天尤希的目的我终于明白了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj34b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj34b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33327.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 65)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，哈……哈……尤，尤希……是想让我更有男子汉气概，还是想让我屈服，到底是哪边……」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈，哈……哈…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33324.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 66)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「没有男子汉气概也没关系。我想让你变成像是一心向你索吻时的我一样的，满脑子都是恋爱的笨蛋」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「没有男子汉气概也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33328.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 67)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个，不要」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那个，不要」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33325.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 68)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那我就要，这么做了！」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那我就要，这么做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj34c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj34c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33329.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 69)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呀啊啊啊！」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呀啊啊啊！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 70)']
[cm]
　又被做了舒服的事。这样持续下去的话，就会像尤希说的那样沉醉其中了。
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="又被做了舒服的事。这样持续下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 71)']
[cm]
　而且尤希又开始施展起新的技巧了。她的手一边回转一边向上移动，用手掌轻拔着我的尖端。那个动作就像是握住鳗鱼的尾巴，开始用手往前挤一样。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="而且尤希又开始施展起新的技巧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 72)']
[cm]
　在她往前挤弄的瞬间，一阵像是高潮后的尖端被用手捻了一样的快感传来，令人难以忍耐。
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="在她往前挤弄的瞬间，一阵像是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 73)']
[cm]
　这时，胸口的突起也被捏住，到底是身体的哪里舒服，我已经搞不清楚了。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="这时，胸口的突起也被捏住，到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33326.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 74)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这样做……会露出很舒服的表情呢？」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「这样做……会露出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj34b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj34b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02d", 75)']
[cm]
　这种情况，被她发现了。尤希在手上涂满唾液，小心翼翼地握住了我的尖端。
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="这种情况，被她发现了。尤希在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj34c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj34c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02d", 76)']
[cm]
　那之后被尤希挤弄了很多次。布满唾液的我的尖端，在尤希手的挤弄下，发出咕啾咕啾的响声。
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="那之后被尤希挤弄了很多次。布"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 77)']
[cm]
　虽然每次我都用尽全身力气去抵抗快感，但不知为何并不奏效，射精的感觉也完全没有。我仅仅是一味地被注入快感，一点要射出来的迹象都没有。
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="虽然每次我都用尽全身力气去抵"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33330.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 78)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊、啊、呀……呜！呀，呼啊、哇……」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊、啊、呀……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33331.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 79)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，不要……啊，啊啊！呀！嗯，咕……嗯、咕，啊，呀啊！」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，不要……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33327.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 80)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼呼，好可爱……再迷乱一些也可以哦？是这里想被玩弄吗？」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「呼呼，好可爱……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33332.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 81)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯！」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 82)']
[cm]
　连平常不怎么敏感的乳头都变得敏感起来了。被尤希握住之后，那仿佛让我身体最深处都颤抖起来的感觉，使我的大脑变得迷迷糊糊的。
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="连平常不怎么敏感的乳头都变得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 83)']
[cm]
　这种的，不要……简直，就像是我自己一个人被弄得有感觉了一样……。
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="这种的，不要……简直，就像是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33333.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 84)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，呼……哈，呀……尤希……！」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，呼……哈，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 85)']
[cm]
　融化了，大脑快要融化了。想要高潮，想要更有感觉，想要和眼前的人痴缠在一起。
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="融化了，大脑快要融化了。想要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 86)']
[cm]
　亲吻，想要亲吻。不是仅有嘴唇相接的吻，而是想要舌头搅在一起，相互交换唾液的深度的吻。
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="亲吻，想要亲吻。不是仅有嘴唇"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33334.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 87)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「喜欢……」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「喜欢……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33328.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 88)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶？」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33335.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 89)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「喜欢……我喜欢尤希……所以，想接吻」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「喜欢……我喜欢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33329.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 90)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星你想要？」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「游星你想要？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33336.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 91)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。想要，接吻……想要和尤希，尽情接吻」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯。想要，接吻"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33330.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 92)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「一直在等着你对我说这种话……一直以来的忍耐终于有回报了」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「一直在等着你对我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33337.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 93)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯唔……」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj34d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj34d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02d", 94)']
[cm]
　我主动吸住了尤希的嘴唇，那泛着艳光的桃色肌肤被我用力夺走。
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="我主动吸住了尤希的嘴唇，那泛"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 95)']
[cm]
　平常会主动把舌头伸过来的尤希什么也没做。无论如何都想要去索取的我，将自己的舌头插入她的口内，把自己的唾液送了过去。
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="平常会主动把舌头伸过来的尤希"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 96)']
[cm]
　尽情地舔着尤希口中的各个角落。这个动作，也让她玩弄我尖端的手，变得更加激烈起来。想要被做更多的事，想要去做更多，也想让尤希来渴求我。
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="尽情地舔着尤希口中的各个角落"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 97)']
[cm]
　比平常更激烈地搅动着舌头。迄今为止都只认为是义务动作的深吻，居然是这么舒服的事，我今天终于明白了。
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="比平常更激烈地搅动着舌头。迄"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33338.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 98)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯啾……嗯，啾，啾……啾，啾，啾……」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯啾……嗯，啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33331.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 99)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，唔……啾，啾，啪……哈，嗯……嗯啾，啾……」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯，唔……啾，啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33339.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 100)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈……啾，啾……稍微，有点能明白尤希的心情了，也说不定……嗯」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈……啾，啾…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33332.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 101)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，啾，就……啾，啾……我的心情……吗？」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯，啾，就……啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33340.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 102)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……自己想要去索取的时候，也希望对方能够来向自己索取……感觉能明白这种心情了。刚刚非常想要将舌头交缠在一起……所以也希望尤希能这么做」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……自己想要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33333.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 103)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「你终于能明白了吗……？我之前一直都是这种心情。当然，你想要为我努力我也很高兴，但是刚接吻的时候，那种非常努力地想要索取的心情也传达过来了……呼呼」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「你终于能明白了吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33341.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 104)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「对不起。但是现在，非常想要接吻」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「对不起。但是现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33334.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 105)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「只是接吻而已吗？」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「只是接吻而已吗？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 106)']
[cm]
　尤希的手再次握住我的尖端，咕噜咕噜地回转起来。身体不由自主地颤抖，下意识地漏出了甘美的呻吟。
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="尤希的手再次握住我的尖端，咕"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 107)']
[cm]
　除了向快感屈服，我已经别无手段了。
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="除了向快感屈服，我已经别无手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33342.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 108)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「想要和尤希做……想要插进尤希的身体里」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「想要和尤希做…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33335.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 109)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我想要你说得更清楚一些」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我想要你说得更清"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33343.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 110)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「想要在尤希的身体……在尤希的身体里，一直做到最后射出来」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「想要在尤希的身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33336.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 111)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「以怎么样的方式？」
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「以怎么样的方式？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33344.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 112)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「想要用能和尤希贴得最紧的体位……在肌肤的密着中连为一体」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「想要用能和尤希"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33337.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 113)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好吧。我满意了」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「好吧。我满意了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 114)']
[cm]
　尤希开始脱掉内衣。因为是我自己说出口的愿望，所以我也一样。
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="尤希开始脱掉内衣。因为是我自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj35a.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj35a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02d", 115)']
[cm]
　将尤希放在膝上，把自己的一部分埋进她的身体之中。
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="将尤希放在膝上，把自己的一部"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33338.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 116)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……嗯，呼……呼呼，很舒服……啊，我好像也已经兴奋了呢……」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯……嗯，呼……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33345.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 117)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也是……好舒服，因为一直被尤希用手爱抚……」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我也是……好舒"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33339.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 118)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼呼，刚一直在敏感地反应着，非常可爱呢……嗯！　嗯嗯……哈，哈，嗯嗯……」
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「呼呼，刚一直在敏"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33346.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 119)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，哈哇……哇，舒服得好像马上就要射出来一样呢……」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈，哈哇……哇"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33340.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 120)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「在任何你喜欢的时候射出来都可以……因为我们两个的结合，已经是决定好的了呢」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「在任何你喜欢的时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 121)']
[cm]
　这是……要我就这样射在尤希体内的意思吗。如果可以什么都不去考虑，将这股快感在喜欢的时间释放出来的话，就可以尽情地贪求自己的欲望。
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="这是……要我就这样射在尤希体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 122)']
[cm]
　我一反常态地激烈动着腰，虽然并不想变成野兽，但是一想到尤希的身体正紧紧地裹缠着我，理性就似乎在一点点地崩溃。
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="我一反常态地激烈动着腰，虽然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33341.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 123)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯！呼，哇，啊啊……嗯，嗯嗯，……嗯，不要，啊……啊啊」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯！呼，哇，啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33342.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 124)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「再，再来……再多让我看看这样的你……嗯，嗯嗯，哈……」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「再，再来……再多"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33343.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 125)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「喜欢……最喜欢你了，再抱紧些……用力……喜欢……啊，哈……啊啊，啊嗯！」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「喜欢……最喜欢你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 126)']
[cm]
　尤希手臂的力量变得更强。被她紧紧抱住的我，没办法去做自己想要的接吻，只能吻上了陶醉之中的尤希的脖颈。
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="尤希手臂的力量变得更强。被她"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33344.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 127)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，啊，啊……嗯！嗯唔，呼，哈、嗯……嗯嗯，嗯！嗯嗯！呀！」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「哈，啊，啊……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33345.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 128)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，啊，啊啊……啊啊，啊，嗯……嗯，咕，啊……呀……呀」
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊啊，啊，啊啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33346.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 129)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「像这样赤裸身体的话……看起来真的只是个男孩子呢……变装成女性时的样子，几乎都看不出来了……」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「像这样赤裸身体的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33347.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 130)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……因为，现在我是尤希的恋人……」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……因为，现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33347.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 131)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是的……是我，深爱的人……是今后，我要一生相伴的人……喜欢，喜欢你，我爱你……」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「是的……是我，深"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33348.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 132)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，今天，已经，不知道为何……啊，呼啊，啊……感觉好舒服……感觉太舒服了……嗯！」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊啊，今天，已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 133)']
[cm]
　被紧紧裹缠的我的身体的某个部分，开始产生一种并非快感，而像是被压榨般的感触。
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="被紧紧裹缠的我的身体的某个部"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj35b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj35b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33349.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 134)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，啊，啊，嗯，咕……嗯嗯！嗯，呀，哈……啊啊！啊啊啊啊！」
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊啊，啊，啊，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33350.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 135)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「感觉……好，舒服……！啊，啊，啊啊啊……呀！嗯，咕，啊啊！」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「感觉……好，舒服"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33351.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 136)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈……呜，啊……嗯嗯……我的身体就这么好……让你能够如此得入迷吗……？」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「哈……呜，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33348.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 137)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……能够用喜欢的人的身体尽情地追求快感太好了……虽然胸口都兴奋得觉得痛了……」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……能够用喜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33352.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 138)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我、我也是一样……」
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我、我也是一样…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33349.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 139)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶……？」
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33353.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 140)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我也，我也想要追求快感……想要两个人一起沉浸在这种行为中……」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我也，我也想要追"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33354.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 141)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「接吻的时候我不也说过吗？不是哪边单方面地享受，而是两个人一起……不是两个人一起就没有意义了……嗯！」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「接吻的时候我不也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33355.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 142)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「因为你不是佣人，而是我深爱的恋人呢……哈，啊啊……啊啊！」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「因为你不是佣人，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33350.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 143)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……我明白了，会试着去沉醉在尤希的身体里的……！」
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……我明白了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 144)']
[cm]
　想要和最喜欢的人拥有同样的感情。为此，我开始了最后的抽插。
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="想要和最喜欢的人拥有同样的感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33356.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 145)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯咕！咕，嗯嗯，哈，啊啊啊……啊，啊啊，啊，啊啊啊啊……！」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯咕！咕，嗯嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33357.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 146)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊、啊啊、哈，啊啊……嗯！咕，嗯，嗯呜……啊啊啊啊，呀，啊啊啊！」
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊、啊啊、哈，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33351.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 147)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，哈，哈……马，马上就要，射了……！」
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈，哈，哈……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33358.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 148)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好的……请直到最后，都一直看着我吧……！」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「好的……请直到最"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 149)']
[cm]
　腰部的撞击是如此激烈，连接合部粘液发出的水声都能听到。前所未有的快感狂潮，完全支配了我的大脑。
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="腰部的撞击是如此激烈，连接合"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33359.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 150)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊！啊！啊啊啊啊！啊！哈，啊啊啊、嗯嗯，啊，啊啊啊啊！」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊啊！啊！啊啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33360.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 151)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，呀，啊……啊啊啊！呀……啊，啊啊，要来了，哈，啊啊啊啊，啊啊啊啊啊啊！」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊，呀，啊……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33361.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 152)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，啊啊啊啊，啊……啊嗯！啊啊，啊嗯！哈，呼，啊啊，啊，啊啊啊啊，啊啊啊啊啊啊啊！」
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊，啊啊啊啊，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33352.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 153)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「要射了……抱歉，要射了……啊，射了……！」
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「要射了……抱歉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 154)']
[cm]
　被各种玩弄摩擦，已经充血到极限的尖端突然膨胀，我将仿佛是热量的化身的那个从尤希身体里抽出，然后爆发出来。
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="被各种玩弄摩擦，已经充血到极"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj35c.png"], "render" => true]], [%["fade" => "cut"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj35c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33362.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 155)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊！啊啊啊啊！啊啊啊啊啊啊啊啊——！啊啊啊……」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊！啊啊啊啊！啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33363.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 156)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，啊啊啊啊啊啊……」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊啊，啊啊啊啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33364.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 157)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊……」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 158)']
[cm]
　在发出一波高声的娇呼之后，尤希的声音和抱着我的手臂都逐渐失去了力量，瘫软地靠在了我的身上。
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="在发出一波高声的娇呼之后，尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 159)']
[cm]
　用力地抱住那个身体，我也相当疲劳了，但是真的很舒服……
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="用力地抱住那个身体，我也相当"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33365.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 160)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星……」
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「游星……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 161)']
[cm]
　尤希用精疲力尽的虚弱声音，对我说道。
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="尤希用精疲力尽的虚弱声音，对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33353.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 162)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「怎么了？刚才非常舒服，我一直到最后都在贪求着尤希哦」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「怎么了？刚才非"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33366.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 163)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那实在是太好了，但要是那样的话……」
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那实在是太好了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33354.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 164)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj35d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj35d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33367.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 165)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「要是那样的话，为什么不顺势射到我的身体里呢？」
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「要是那样的话，为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 166)']
[cm]
　被瞪了，这对我来说真是出乎预料。
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="被瞪了，这对我来说真是出乎预"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33355.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 167)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶……要问为什么，现在怀上孩子的话还是会很伤脑筋吧」
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶……要问为什"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33368.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 168)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「又是这种理性……明明说过那种东西不需要了嘛！」
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「又是这种理性……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33356.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 169)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不、不，那是另外的问题啊！毕竟是刚刚才定下婚约，马上就有孩子的话，给家人的印象会变得多糟糕啊……」
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不、不，那是另"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33357.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 170)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「而且，今后一年半还要在学校度过呢。这个，嗯。不是理性，而是本能地回避开了也说不定」
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「而且，今后一年"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33369.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 171)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不用哄我了，我本来是想要用身体来承受游星忍耐不住时射出来的东西的」
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「不用哄我了，我本"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33358.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 172)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个还是等到一年半以后吧，肯定很快就会到来的。有了只属于我们两个人的寝室之后，肯定每天都会去向尤希索取的」
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那个还是等到一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33370.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 173)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「……真的吗？」
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「……真的吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33359.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 174)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。真的」
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯。真的」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33371.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 175)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……这样的话，让我忍一年半也可以」
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯……这样的话，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02d", 176)']
[cm]
　会不会做到最后就是另外一回事了，接吻的话每天都去做吧。
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="会不会做到最后就是另外一回事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33372.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 177)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是，今天还完全没有接过吻呢」
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「但是，今天还完全"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33360.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 178)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「毕竟之前都在尽情地拥抱呢，现在开始来做吧」
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「毕竟之前都在尽"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj35e.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj35e.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33373.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 179)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶？游星要主动来吻我吗？」
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「诶？游星要主动来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33361.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 180)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。因为觉得现在的尤希非常惹人怜爱呢」
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯。因为觉得现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33374.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 181)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「真的吗？这样的话我就全部原谅你。快点接吻、吻我吧、想要马上接吻、接吻、接吻接吻、接吻吧」
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「真的吗？这样的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33362.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02d", 182)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊哈哈。等等，我是想要主动去吻你呢，不要像这样伸长了嘴唇来闹我啊」
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊哈哈。等等，"]
[eval exp="global.QReader.after()"]
[faceimg show="true"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg01d.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg01d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02d", 183)']
[cm]
　明明彼此都没体力了，却开始了新一轮的接吻大战。面对着一反常态积极起来的我，尤希不断幸福地笑着。
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="明明彼此都没体力了，却开始了"]
[eval exp="global.QReader.after()"]
[qlie tag="savefilter" arg="0"]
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
[jump storage="scenario/アフター/u32_02e.ks" target="*MAIN"]
