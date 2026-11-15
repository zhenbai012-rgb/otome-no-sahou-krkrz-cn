; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("アフター/u31_02b", 0)']
[scenetitle arg="\"女朋友的双枪（N+社游戏《天使ノ二挺拳铳》）\"|\"8月下旬\""]
[eval exp='global.SceneName = "女朋友的双枪（N+社游戏《天使ノ二挺拳铳》）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("アフター/u31_02b")']
[if exp="Q.ResultInt==1"]
[qscene file="アフター/u31_02b"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/u32_01a.ks" target="*MAIN"]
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
[playbgm storage="data1/音楽/bgm41.ogg"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg10c.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg10c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[faceimg file="ユルシュール/UFJ_F_3_0_08"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33092.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 0)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星，觉悟吧」
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「游星，觉悟吧」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 1)']
[cm]
　尤希的声音从我裙子里面传来，总有种奇怪的感觉。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="尤希的声音从我裙子里面传来，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 2)']
[cm]
　她一点点地脱下了我的裤袜和内裤，想要用手去阻止却被她拨开了，明显跟正常的立场反了。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="她一点点地脱下了我的裤袜和内"]
[eval exp="global.QReader.after()"]
[faceimg file="ユルシュール/UFJ_F_3_1_00"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33093.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 3)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我觉得游星对性这方面的事情应该也有兴趣，所以今天打算采取积极的行动」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我觉得游星对性这"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33055.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 4)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤希平常就很积极哦」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「尤希平常就很积"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 5)']
[cm]
　经过一番讨价还价，这种行为最后决定是一月进行一次，但做爱当天就不能画服装设计图了，所以我觉得频度再稍微减少一些也许更好。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="经过一番讨价还价，这种行为最"]
[eval exp="global.QReader.after()"]
[faceimg file="ユルシュール/UFJ_F_3_1_03"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33094.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 6)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星实在是太消极了，为什么？感觉不舒服吗？」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「游星实在是太消极"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_03"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33056.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 7)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我觉得很舒服哦，就算是我也有想要的时候」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我觉得很舒服哦"]
[eval exp="global.QReader.after()"]
[faceimg file="ユルシュール/UFJ_F_3_0_14"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33095.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 8)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「真的吗！？那为什么那个时候不对我说呢？」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「真的吗！？那为什"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_12"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33057.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 9)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为这里是樱公馆，说不定会被谁听到。再说这个房间也是向露娜大人借的，总觉得有种罪恶感……」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「因为这里是樱公"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33058.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 10)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「而且不知道什么时候就会有人来。不但萨莎小姐是这样，如果听到声音的话，露娜大人也可能会过来问」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「而且不知道什么"]
[eval exp="global.QReader.after()"]
[faceimg file="ユルシュール/UFJ_F_3_1_05"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33096.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 11)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「理性的回答已经够了！」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「理性的回答已经够"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 12)']
[cm]
　发火了。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="发火了。"]
[eval exp="global.QReader.after()"]
[faceimg file="ユルシュール/UFJ_F_3_0_06"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33097.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 13)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「明明想要让游星更加欲望全开地向我求欢……为什么你就是不明白呢」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「明明想要让游星更"]
[eval exp="global.QReader.after()"]
[faceimg file="ユルシュール/UFJ_F_3_0_03"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33098.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 14)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星对于爱的行为太过保守了……」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「游星对于爱的行为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 15)']
[cm]
　容易采取守势，这是我的本性也说不定。
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="容易采取守势，这是我的本性也"]
[eval exp="global.QReader.after()"]
[faceimg file="ユルシュール/UFJ_F_3_1_01"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33099.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 16)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「日本人自古以来就是这种气质呢，武士如此，大和抚子亦如此。不过话说回来，如果是因此让游星养成了耿直的性格的话，我倒是也不讨厌」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「日本人自古以来就"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_07"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33060.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 17)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我，是在曼彻斯特长大的哦」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我，是在曼彻斯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:振動")']
[faceimg file="ユルシュール/UFJ_F_3_1_05"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33100.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 18)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「火大！」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「火大！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 19)']
[cm]
　好像是觉得自己明明说了句好话却被我搅乱了。
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="好像是觉得自己明明说了句好话"]
[eval exp="global.QReader.after()"]
[faceimg file="ユルシュール/UFJ_F_3_0_03"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33101.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 20)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼，虽然不管做了几次仍然心里有些抵触，不过只要想到是游星的身体——」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「呼，虽然不管做了"]
[eval exp="global.QReader.after()"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[facehide]
[qlie tag="savefilter" arg="1"]
[playbgm storage="data1/音楽/bgm42.ogg"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj32a.png"], "render" => true]], [%["fade" => "rule:1000:wipe_08:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj32a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33102.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 21)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「——啊呜」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「——啊呜」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33061.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 22)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯」"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se207.ogg" buf="1" vol="50"]
[eval exp='global.QReader.unit("アフター/u31_02b", 23)']
[cm]
　感受到湿滑的触感，下意识地将裙子掀起来一看，尤希正在做着贵族不应该做的行为。
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="感受到湿滑的触感，下意识地将"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33062.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 24)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔……要、要做这个吗？」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「唔……要、要做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33103.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 25)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯—、唔—、呜—」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯—、唔—、呜—"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 26)']
[cm]
　是想表达自己嘴里含着东西没办法说话的意思吧，尤希摇了摇头。
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="是想表达自己嘴里含着东西没办"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33104.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 27)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯啾……啾，啾……唔唔」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯啾……啾，啾…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 28)']
[cm]
　这期间，尤希一直用舌头裹紧我身体的某部分并且舔弄着。
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="这期间，尤希一直用舌头裹紧我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 29)']
[cm]
　说实话我很不擅长应对「这个」。看来我是不适应「被别人侍奉」的角色啊，比起被人侍奉更希望为别人效劳的心情使我产生了负疚感。
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="说实话我很不擅长应对「这个」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33105.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 30)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔，啾……呼，唔……啾，啾……嗯」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「唔，啾……呼，唔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33106.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 31)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾啾……嗯嗯，啾……啾……唔，唔……嗯啾」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾啾……嗯嗯，啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33063.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 32)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤、尤希……那个，我也，来做吧？」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「尤、尤希……那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 33)']
[cm]
　她不断地摇着头，拒绝了我两人互相来做的提案。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="她不断地摇着头，拒绝了我两人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33107.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 34)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔嗯，唔嗯，啾……嗯，嗯，嗯……啾，啾，唔嗯」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「唔嗯，唔嗯，啾…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33108.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 35)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾……嗯，啾，嗯……呼，嗯，啾……啾，啾……」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾……嗯，啾，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33064.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 36)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……呼，嗯嗯……」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……呼，嗯嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 37)']
[cm]
　这种缠绕的快感我也很不擅长应付。有种想要压抑下去的性欲正被人强行压榨出来的感觉，而把那种东西释放出的自己让我觉得很可怕。
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="这种缠绕的快感我也很不擅长应"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33109.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 38)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，嗯，啾……嗯，啾，啾，嗯……呼，唔……啾，唔唔」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯，嗯，啾……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33110.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 39)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾，嗯……啾，……啾！唔嗯，嗯……咕」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾！啾，嗯……啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33111.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 40)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「咳咳、咳咳……嗯，嗯嗯唔……」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「咳咳、咳咳……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33065.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 41)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤，尤希？难受的话稍微休息一会儿也可以哦？」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「尤，尤希？难受"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 42)']
[cm]
　说完我才意识到，明明刚才因为态度消极被尤希提醒了，为什么我又开始顾虑了呢。
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="说完我才意识到，明明刚才因为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33112.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 43)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「要是这么顾虑我的话，能把假发取下来吗……？」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「要是这么顾虑我的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33066.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 44)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶，这个？」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶，这个？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 45)']
[cm]
　意外的提议，为什么她会有这种要求呢。
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="意外的提议，为什么她会有这种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33067.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 46)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「为什么？你看啊，取下来的话之后再戴上也很花时间……」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「为什么？你看啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33113.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 47)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我喜欢平常状态的游星。现在这样，简直就像是在和女人发生关系一样」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我喜欢平常状态的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33068.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 48)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我觉得重要的不是外表而是内在，不管我是什么打扮，都喜欢尤希哦」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我觉得重要的不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 49)']
[cm]
　老实说，重新戴假发相当麻烦，所以我随口说了些敷衍的话。
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="老实说，重新戴假发相当麻烦，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33114.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 50)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是这么回事吗……？嘛，算了，重要的是要让游星提起性欲。所以，接下来我要做得更激烈些了」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「是这么回事吗……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33069.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 51)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「诶」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj32b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj32b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33115.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 52)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾……嗯啾，嗯啾，啾嗯嗯！」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾……嗯啾，嗯啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33070.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 53)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……！嗯，啊……！」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯……！嗯，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 54)']
[cm]
　尤希的手紧紧地握住了我的棒状物。
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="尤希的手紧紧地握住了我的棒状"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 55)']
[cm]
　然后开始就那样上下动了起来。被她这样对待之后，快感终于要抑制不住，而那快要迷失自我的感觉，也从跟快感不同的另一种意义上让我的身体颤抖起来。
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="然后开始就那样上下动了起来。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33071.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 56)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呀，不，要……那么激烈……」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「呀，不，要……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33116.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 57)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾！嗯啾……呜！啾，啾……啾，唔嗯！」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾！啾！嗯啾……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33117.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 58)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾，嗯，嗯……呼，唔，嗯，呜呜，啾！」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾！啾，嗯，嗯…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 59)']
[cm]
　完全不听我说话。不如说动作越发激烈了。
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="完全不听我说话。不如说动作越"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33118.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 60)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯嗯……嗯呼呼」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯嗯……嗯呼呼」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33072.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 61)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 62)']
[cm]
　与此同时，尤希另一只手进一步向我不想被人触摸到的部位伸去。作为我的根本的袋子那部分。她纤细的手指淫靡地动作，轻轻地将我官能的部分不断玩弄着。
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="与此同时，尤希另一只手进一步"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33073.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 63)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔唔……那个，讨厌……嗯嗯！」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「唔唔……那个，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 64)']
[cm]
　玩弄那里，并不是为了让我射精，而是为了刺激我性欲的行动。也就是说，那本来不用做也可以的行为，那要融化我大脑的快感，就好像是在不断地消减着我纯真的部分一样，让我感觉非常害怕。
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="玩弄那里，并不是为了让我射精"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 65)']
[cm]
　但是我却连否定那个快感也做不到，把身体交给尤希的现在这个状态只能说是失策了。
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="但是我却连否定那个快感也做不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33119.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 66)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼嗯？呼呼呼呼……」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「呼嗯？呼呼呼呼…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 67)']
[cm]
　尤希故意让唾液流到了我的命根上。我那不想让别人触碰的部位，被涂上了粘湿的唾液。
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="尤希故意让唾液流到了我的命根"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 68)']
[cm]
　她的手指也被唾液弄得黏糊糊的，闪着淫靡的光。在我说出不要之前，那能够增幅快感的粘液就已经保持着涂满命根的状态被她的手指搅弄着了。
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="她的手指也被唾液弄得黏糊糊的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33074.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 69)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊！啊，呀，嗯嗯……呼，哇，呀……嗯！」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊！啊，呀，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33120.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 70)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾，嗯啾，啾……嗯啾，啾，啾！啾，嗯啾啾唔唔……」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾！啾，嗯啾，啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33121.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 71)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾，嗯嗯，啾啾……呼啊，嗯，啾……啾！啾！啾！」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾，嗯嗯，啾啾…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33075.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 72)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不要，等等……！已经，被你这样对待的话，马上就会……！」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不要，等等……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 73)']
[cm]
　但是尤希没有等我。她的手握得更紧，用嘴巴爱抚着尖端。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="但是尤希没有等我。她的手握得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33122.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 74)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾！啾！啾！嗯嗯！啾嗯！」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾！啾！啾！啾！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33123.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 75)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾！啾，嗯！啾啪！啾啪！啾唔唔唔……啾！」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾！啾！啾，嗯！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33124.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 76)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾啪，呼，呼……嗯呼，啾！啾！啾……啾！啾啪！」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾啪，呼，呼……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33076.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 77)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈啊，啊……呀，嗯嗯……哈，啊啊！」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈啊，啊……呀"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 78)']
[cm]
　双腿下意识地向外打开了。明明不想在恋人面前露出丢脸的样子，结果还是摆出了追求更多快乐的姿势，丢脸地将双腿打开了。
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="双腿下意识地向外打开了。明明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33125.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 79)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯啾！啾啾……啾啪！啾唔，啾！嗯啾、啾唔唔唔……！」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯啾！啾啾……啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 80)']
[cm]
　想要抱住尤希的头。但只有这点是绝对不能跨越的一条线，最终我成功地在贪求快乐的自己的心中，保留了最后一点理性。
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="想要抱住尤希的头。但只有这点"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33077.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 81)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「要，射了……对不起，要射了……射了……！」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「要，射了……对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33126.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 82)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾！啾啪！啾啪！啾，啾，啾嗯！」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾！啾！啾啪！啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33127.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 83)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾啪！呼，呼……嗯啾！啾啪！啾啪！啾嗯……啾唔唔！」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾啪！呼，呼……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33078.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 84)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯！呀，哇……啊，啊啊啊啊啊！」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯！呀，哇……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj32c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj32c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33079.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 85)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，啊啊啊啊啊啊啊――……啊！」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，啊啊啊啊啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33128.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 86)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼嗯！？咕嗯，嗯，咕……咕，咕，咕嗯……咕嗯」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「呼嗯！？咕嗯，嗯"]
[eval exp="global.QReader.after()"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33080.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 87)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，哈，哈……哈……啊，哈……啊啊……」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈，哈，哈……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 88)']
[cm]
　在尤希的……嘴里，射出来了……
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="在尤希的……嘴里，射出来了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 89)']
[cm]
　全身的力量一下子就跑掉了。要问我讨厌H哪点的话，就是这种时候无可避免的倦怠感让我讨厌。
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="全身的力量一下子就跑掉了。要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 90)']
[cm]
　夺走了积极向上的活力，和今后行动的意志的这种虚脱感……家务也好，设计图也好，今天就都算了吧……会让自己产生这样的想法所以很讨厌。
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="夺走了积极向上的活力，和今后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 91)']
[cm]
　但是，这也舒服得令人不能自拔……我一边喘着粗气，一边握住了尤希的手。
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="但是，这也舒服得令人不能自拔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33081.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 92)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢……那个，非常舒服……」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「谢谢……那个，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 93)']
[cm]
　向努力侍奉我的尤希道谢。虽然稍微有些蛮干，但尤希是为我着想才采取了这样的行动。
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="向努力侍奉我的尤希道谢。虽然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33082.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 94)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是，今天也就到此为止了吧……我什么都没能为尤希做，抱歉……」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「但是，今天也就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj32d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj32d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33129.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 95)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾……」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啾……」"]
[eval exp="global.QReader.after()"]
[font size="40:40"]
[playse storage="data5/効果音/se811.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33083.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 96)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「！？」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「！？」"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[eval exp='global.QReader.unit("アフター/u31_02b", 97)']
[cm]
　吓到我了。要问为什么的话，那是因为尤希又开始吸起我刚刚才射过精的那个地方了。
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="吓到我了。要问为什么的话，那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 98)']
[cm]
　那舌头紧密缠绕，温暖湿滑的快感再次袭来。想象到自己正被吞下，我慌忙地摇起头。
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="那舌头紧密缠绕，温暖湿滑的快"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33084.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 99)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尢，尤希？今天你已经给我做过了，再继续的话……」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「尢，尤希？今天"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33130.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 100)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「感觉只差一点了……游星，马上就要被爱情所驱使向我索求了，刚刚我有种这样的感觉……」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「感觉只差一点了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 101)']
[cm]
　正中靶心。确实我刚才差点就要去主动索求了。差点就要抱住尤希的头，要求她「再用力点」了。
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="正中靶心。确实我刚才差点就要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 102)']
[cm]
　而这个暴露了。这样下去的话，我就会像尤希计划的那样向她索求了。我们两个就会变成一整块性欲的结晶，像是要把彼此融化般地将身体交合纠缠在一起了。
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="而这个暴露了。这样下去的话，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33131.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 103)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯啾，嗯啾……唔嗯」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯啾，嗯啾……唔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 104)']
[cm]
　那销魂的感触，正在不断地融化我身体的内部。这样下去的话理性要崩坏了……
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="那销魂的感触，正在不断地融化"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33132.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 105)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯啾，啾，唔唔……啾，啾……嗯呼呼呼」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯啾，啾，唔唔…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 106)']
[cm]
　呜呜，好像被她看透了……在这种情况下，我想到了一个可以避开尤希的企图的方法。
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="呜呜，好像被她看透了……在这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33085.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 107)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤、尤希」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「尤、尤希」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33133.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 108)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「怎么了？」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「怎么了？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33086.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 109)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「能让我，主动来做吗？想要插进尤希的身体里」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「能让我，主动来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33134.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 110)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶……真的吗！？」
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「诶……真的吗！？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 111)']
[cm]
　也就是由我来掌握主导权，从而避免太过淫靡的行为。我认为这是在保持理性的同时，完成爱的行为的办法。
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="也就是由我来掌握主导权，从而"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33135.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 112)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星主动来索求我的身体真让人开心。你要怎么来做呢？可以的话，最好是能看见游星的脸的姿势」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「游星主动来索求我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 113)']
[cm]
　我的脸，不想被看到呢。虽然恋人有这样的要求，我还是转到尤希的背后去了。理所当然地被她抱怨了，但是因为我实在是太害羞了，所以抱歉啦。
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="我的脸，不想被看到呢。虽然恋"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj33a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj33a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33136.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 114)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「仔细想想，这样的姿势总觉得我更害羞啊……」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「仔细想想，这样的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 115)']
[cm]
　然后被她发现了。
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="然后被她发现了。"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se131.ogg" buf="2"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33137.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 116)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈！而且这样的话就没办法接吻了！」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「哈！而且这样的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33087.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 117)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「现在脸上的表情稍微有点下流呢，对不起啦」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「现在脸上的表情"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33138.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 118)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游、游星的下流表情……？」
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「游、游星的下流表"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 119)']
[cm]
　在快要被快乐融化的时候，如果再被尤希甜美的话语引诱，我有种自己会陷落的预感，所以选择了这种姿势。
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="在快要被快乐融化的时候，如果"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33139.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 120)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「如果是那个认真的游星的淫荡表情的话，我想看！」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「如果是那个认真的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33088.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 121)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「在尤希的面前还是让我再多保持一会儿绅士的形象吧」
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「在尤希的面前还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 122)']
[cm]
　虽说没有绅士会打扮成女仆的样子，不过我还处于爱做梦的年纪。
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="虽说没有绅士会打扮成女仆的样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 123)']
[cm]
　那么……绅士的话，就必须避开突然乱来之类的粗暴举动呢。
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="那么……绅士的话，就必须避开"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33089.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 124)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么，我要来了」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那么，我要来了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33140.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 125)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊……游星他，自己有了这种想法」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊……游星他，自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 126)']
[cm]
　因为刚被尤希用嘴弄过，现在还保持着一定程度的硬度。一边用眼睛确认她入口的情况，一边将自己的前端压了上去
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="因为刚被尤希用嘴弄过，现在还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj33b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj33b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33141.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 127)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯嗯……」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 128)']
[cm]
　唾液成为了润滑油，使我轻松地插进了尤希体内。不一会儿就连根部都没进去看不见了。
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="唾液成为了润滑油，使我轻松地"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33090.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 129)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「全、全部插进去了……接下来要动了哦」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「全、全部插进去"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33142.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 130)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「虽然像这样跟游星一直结合在一起也很令人向往……」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「虽然像这样跟游星"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33091.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 131)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那样虽说应该会很舒服，但时间上就没完没了了哦。再说，真保持现在这样睡一晚上的话，哪怕是夏天估计也会感冒的」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那样虽说应该会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33143.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 132)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「到这种时候还在担心健康问题吗，游星真是冷静呢」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「到这种时候还在担"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33092.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 133)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为是绅士嘛」
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「因为是绅士嘛」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 134)']
[cm]
　被她吃吃地笑了。明明我是稍微有些认真的，真过分。
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="被她吃吃地笑了。明明我是稍微"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 135)']
[cm]
　那就让她见识一下英国绅士的引导技巧吧。以让尤希说出「感觉非常棒」为目标，开始在她身体里做起往复运动。
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="那就让她见识一下英国绅士的引"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33144.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 136)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯！嗯嗯……呼……」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯！嗯嗯……呼…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33145.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 137)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，嗯……嗯！嗯嗯，哈，啊啊……嗯，嗯唔！」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊，嗯……嗯！嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 138)']
[cm]
　她开始吐露出甘甜的呻吟声。直到刚才都是我在接受尤希的服务，到现在终于有了在为尤希尽力服务的感觉。
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="她开始吐露出甘甜的呻吟声。直"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33146.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 139)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，不要……嗯，哈，呼……啊，啊啊，嗯……嗯嗯，呼呼……」
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊，不要……嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33093.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 140)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「笑，笑了……？」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「笑，笑了……？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33147.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 141)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是的……一想到是自己喜欢的人在跟自己做，就觉得非常舒服……呼呼」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「是的……一想到是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 142)']
[cm]
　总觉得今天的尤希很游刃有余啊。
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="总觉得今天的尤希很游刃有余啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 143)']
[cm]
　我觉得平常我也会再游刃有余一点。为了让她不因为闹别扭而乱来，我慢慢地，配合她的呼吸调整起插入的节奏。
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="我觉得平常我也会再游刃有余一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33148.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 144)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……嗯，嗯，哈……啊，嗯……啊！啊啊，啊……」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯……嗯，嗯，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33149.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 145)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，啊……唔，嗯嗯……嗯，嗯！嗯嗯，哈，啊，啊啊啊！」
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊啊，啊……唔，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33150.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 146)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊嗯！啊，啊……嗯……呼，咕……嗯嗯嗯！啊嗯！啊！啊啊……」
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊嗯！啊，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 147)']
[cm]
　感觉不错啊，尤希的呼吸，和我的节奏配合起来了。慢慢地，我的快感也高涨起来。
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="感觉不错啊，尤希的呼吸，和我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 148)']
[cm]
　时不时地，尤希似乎是想要自己追求快感，自己把腰压过来前后动。虽然有这种程度的误差，但我还是很好地引导了自己的恋人。
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="时不时地，尤希似乎是想要自己"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33151.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 149)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呀，呼，咕……嗯嗯嗯……嗯！嗯，哈……啊，啊啊啊，啊嗯……呀！呜，咕……」
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「呀，呼，咕……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33152.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 150)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，呼啊，啊，嗯！好，舒服……啊，哈，有感，觉了……嗯！哈，呜，啊啊……」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「哈，呼啊，啊，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33153.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 151)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好，舒服……呼呼，配合着我的呼吸来动，真可爱……」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「好，舒服……呼呼"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se811.ogg" buf="1"]
[eval exp='global.QReader.unit("アフター/u31_02b", 152)']
[cm]
　被看穿了！
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="被看穿了！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 153)']
[cm]
　果然，努力靠的是平时积累起来的经验呢。临阵磨枪想要取得好结果，那只不过是狂妄的幻想。我深刻地学习到了这点。
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="果然，努力靠的是平时积累起来"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 154)']
[cm]
　如果能让尤希高兴的话，哪怕是纸上谈兵也好，要去学习一下这方面行为的知识么。
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="如果能让尤希高兴的话，哪怕是"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33154.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 155)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，呜，嗯嗯……咕、啊，哈，啊啊……嗯！啊、呜……」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯，呜，嗯嗯……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33155.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 156)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，啊……哈！啊嗯！啊，啊啊，咕……啊，啊啊！啊嗯！」
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊，啊……哈！啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33094.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 157)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈……尤希……那个，好像，马上就要出来了……」
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「哈……尤希……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 158)']
[cm]
　英国绅士不会擅自射精。我觉得只有我一个人满足是不好的，所以把自己的情况告诉了尤希。
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="英国绅士不会擅自射精。我觉得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33156.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 159)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，啊啊，嗯，咕……好的，请吧……我的话，不管什么时候都……」
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「哈，啊啊，嗯，咕"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33157.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 160)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，嗯……哈，啊啊！啊，呼啊，啊，啊……啊、啊啊啊」
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯，嗯……哈，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33158.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 161)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，呀，啊……嗯，咕，啊啊，嗯啊，啊，啊啊……啊，呀，呜啊，啊，啊，啊啊！」
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊啊，呀，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33095.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 162)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，咕……射，射了……！」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，咕……射，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 163)']
[cm]
　今天第二次的纯真的消失。我刚把自己的东西从尤希身体里拔出，从背后压迫着我的快感便迸发出来。
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="今天第二次的纯真的消失。我刚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj33c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj33c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33159.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 164)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，哈啊……！啊，嗯嗯，哈……哈，哈啊，哈，哈啊……」
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊，哈啊……！啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33096.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 165)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，咕……嗯，唔唔，哈……哈，咕……嗯，嗯嗯……」
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，咕……嗯，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 166)']
[cm]
　虽然最初是很有气势地飞射，但不久就变成了残渣般的液体，一滴一滴地垂落到尤希的身上。
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="虽然最初是很有气势地飞射，但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 167)']
[cm]
　好舒服……但是，跟第一次比起来，有种「刹那般的快感」的感觉。
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="好舒服……但是，跟第一次比起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj33d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj33d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33160.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 168)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼呼……游星，到现在还在顾虑些什么吗……？」
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「呼呼……游星，到"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33097.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 169)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这、这种事你也能明白吗？」
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这、这种事你也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 170)']
[cm]
　吓到我了。明明主动来做的我这边都还不能明白尤希的心情，像她这样把我的想法暴露出来，我不就更没办法游刃有余了么。
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="吓到我了。明明主动来做的我这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33161.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 171)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「倒也说不上是能明白，但以前毫无保留地互相渴求的时候，感觉你的动作更加忘我……那个，比如说菲利展那天教室里的那段时间」
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「倒也说不上是能明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33162.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 172)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「刚才的你是应该说畏手畏脚好呢，还是应该说瞻前顾后好呢……明明已经肌肤相亲过这么多次了」
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「刚才的你是应该说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33098.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 173)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。想象起自己渴求这样的行为，沉浸其中的样子，有时就会觉得害怕……虽然不常有，但偶尔会觉得自己像是要堕落了一样」
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯。想象起自己"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 174)']
[cm]
　如果说这就是顾虑的话，第一次和第二次的快感之差，就如实地反映出了它的结果吧。
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="如果说这就是顾虑的话，第一次"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 175)']
[cm]
　这种行为的基本，大概有一部分就是看双方能够多么投入其中吧。想要向尤希展现出作为恋人的诚意的话，也许应该心无旁骛地追求快乐才对。
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="这种行为的基本，大概有一部分"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33099.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 176)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果让你觉得我感情不够投入的话抱歉」
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「如果让你觉得我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33163.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 177)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不用道歉的。今天可以说是我单方面把游星卷进来了」
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「不用道歉的。今天"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33100.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 178)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「没有这回事，这种事是你情我愿的。嗯，互相触摸彼此身体的话，就会有种恋人的心情哦」
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「没有这回事，这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33164.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 179)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「为恋人圆场的游星我最喜欢了。来吧，接下来让我们开始相互疼爱吧」
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「为恋人圆场的游星"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se811.ogg" buf="2"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33101.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 180)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「接下来！？」
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「接下来！？」"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se221.ogg" buf="2"]
[eval exp='global.QReader.unit("アフター/u31_02b", 181)']
[cm]
　第三次我可做不到啊？为了表达这样的意思，我的头高速地摇了起来。看到我这副样子的尤希吃吃地笑了。
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="第三次我可做不到啊？为了表达"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33165.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 182)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星的脑子里已经完全被那方面的东西填满了呢，你觉得我最渴望的东西是什么？」
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「游星的脑子里已经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33102.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 183)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，难道说……是接吻？」
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，难道说……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33166.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 184)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「就是这样。难得像这样紧密地肌肤相亲，却完全没有接吻」
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「就是这样。难得像"]
[eval exp="global.QReader.after()"]
[faceimg show="true"]
[qlie tag="savefilter" arg="0"]
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[return]
[endif]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg10c.png"], "render" => true]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg10c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u31_02b", 185)']
[cm]
　完全想象得出尤希气鼓鼓地撅起嘴的样子。想着不能让我的恋人保持这种脸部轮廓走形的样子，于是将她的身体转了过来。
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="完全想象得出尤希气鼓鼓地撅起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 186)']
[cm]
　当我的脸凑近到她的正前方时，尤希高兴地吻了下去。一次又一次地或温柔或热情地吻着。
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="当我的脸凑近到她的正前方时，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 187)']
[cm]
　吻这么多次的话，尤希应该也能暂时忘记露娜大人参加竞赛的事吧？
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="吻这么多次的话，尤希应该也能"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_07"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 2, "props" => %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "3_", "file4" => "0_", "file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_3_0_08.png"]]], [])']
[eval exp='global.QActors.update(2, %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "3_", "file4" => "0_", "file5" => "08", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_3_0_08.png"], "avg2")']
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33103.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u31_02b", 188)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这样一来，从明天开始应该就能画很多设计图了呢」
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这样一来，从明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_3_0_03.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_3_0_03.png"], "avg2")']
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33167.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u31_02b", 189)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不要说这种事啊。现在我还想再逃避现实一会儿」
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「不要说这种事啊。"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_01"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33104.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 190)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「咦？你不是说过要用『激情』作为主题来创造新的设计吗？」
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「咦？你不是说过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "1_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_3_1_00.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "1_", "file5" => "00", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_3_1_00.png"], "avg2")']
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33168.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u31_02b", 191)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「因为很可能做出淫秽的衣服，所以我放弃了。下次的主题就定成是『亲吻』了」
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「因为很可能做出淫"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33105.ogg")']
[eval exp='global.QReader.unit("アフター/u31_02b", 192)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这个……只是把你现在想要做的东西说出来而已吧」
*__tsuki_read_192
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这个……只是把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 2, "props" => %["show" => "false"]]], [])']
[eval exp='global.QActors.update(2, %["show" => "false"], "avg2")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u31_02b", 193)']
[cm]
　虽然我觉得自己说的一点不错，不过因为嘴被尤希的吻堵住了，所以什么都说不出来了。
*__tsuki_read_193
[eval exp="global.QReader.arm()"]
[p page="虽然我觉得自己说的一点不错，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u31_02b", 194)']
[cm]
　真的没问题么，菲利展的设计。
*__tsuki_read_194
[eval exp="global.QReader.arm()"]
[p page="真的没问题么，菲利展的设计。"]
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
[jump storage="scenario/アフター/u32_01a.ks" target="*MAIN"]
