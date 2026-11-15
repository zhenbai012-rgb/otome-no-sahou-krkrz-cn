; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("アフター/u32_02e", 0)']
[scenetitle arg="\"让我们相爱吧（玛丽莲·梦露同名电影）\"|\"9月上旬\""]
[eval exp='global.SceneName = "让我们相爱吧（玛丽莲·梦露同名电影）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("アフター/u32_02e")']
[if exp="Q.ResultInt==1"]
[qscene file="アフター/u32_02e"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/u32_03a.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07d.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02e", 0)']
[cm]
　那之后，我们在精疲力竭之前都一直紧紧地在床上拥抱着，翻滚着。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="那之后，我们在精疲力竭之前都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 1)']
[cm]
　感觉大概在床上嬉闹了一个小时左右，但因为本来开始的就很迟，等回过神来的时候时间已经相当晚了。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="感觉大概在床上嬉闹了一个小时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 2)']
[cm]
　虽然我说了时间不早差不多该回去了的话，但尤希似乎还想继续撒娇，完全不想离开床单。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="虽然我说了时间不早差不多该回"]
[eval exp="global.QReader.after()"]
[facehide]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm41.ogg"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj36a.png"], "render" => true]], [%["fade" => "rule:500:wipe_08:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj36a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33375.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 3)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「干劲……」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「干劲……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33376.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 4)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「提不起来啊……」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「提不起来啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 5)']
[cm]
　又恢复原状了。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="又恢复原状了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 6)']
[cm]
　跟我做爱的时候，明明还积极向上充满干劲来着……为什么就变成这样了呢。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="跟我做爱的时候，明明还积极向"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33363.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 7)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「设计方面也提不起干劲吗？那可真头疼了」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「设计方面也提不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33377.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 8)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不，不如说想象力正活跃地涌动着，只是不想走到自己的房间去而已」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「不，不如说想象力"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33364.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 9)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那也足够成问题了」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「那也足够成问题"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33378.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 10)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「没办法吧。像那样激烈地相互疼爱过之后，在要离开游星的时候，会提不起干劲是理所当然的吧」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「没办法吧。像那样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33365.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 11)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这个，跟说『今后都不要再做爱了』是同一个意思哦？」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这个，跟说『今"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33379.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 12)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那我会死的……」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那我会死的……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 13)']
[cm]
　尤希开始呜呜地装哭。虽然表现得很夸张，但是尤希说出来就很不可思议地有种说服力。并不是因为食物，而是因为心灵饥饿而死，这种情况在医学上有专门的名称么。
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="尤希开始呜呜地装哭。虽然表现"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33366.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 14)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果能让尤希提起干劲的话，现在不管多少次我都会去吻你的」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「如果能让尤希提"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj36b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj36b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33380.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 15)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「真的吗？」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「真的吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 16)']
[cm]
　还没有名称的医学心病马上就被治好了，「治疗法：恋人的吻」，真是种充满浪漫的病啊。
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="还没有名称的医学心病马上就被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33381.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 17)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是这样的话，就必须要你把我送到房间去了。不然的话，我会在中途筋疲力尽倒下的」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「但是这样的话，就"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33367.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 18)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「在、在樱公馆的走廊里我可是不会去吻你的哦？不如说，是根本做不到啊」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「在、在樱公馆的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj36a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj36a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33382.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 19)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那，你要我怎么回房间去嘛，到早上的话可是会很冷的哦」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那，你要我怎么回"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 20)']
[cm]
　故意刁难也要有个度啊。今后，还是不要在我的房间里和尤希亲热了。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="故意刁难也要有个度啊。今后，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33383.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 21)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，本来，美妙的未来要到一年半之后才会来临就足够让人忧郁了。一想到那种幸福要等到毕业之后，我的胸口就非常难过，甚至想要每秒每分每时都接吻了」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「哈，本来，美妙的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33368.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 22)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，对啊。刚刚也说过，考虑下毕业之后的事，不就会打起精神来了吗？」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，对啊。刚刚"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj36b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj36b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33384.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 23)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……虽然也很让人憧憬，但那是很久之后的事了。而且，我是不擅长忍耐的孩子，一想到和游星共同生活的日子，就会更加坐不住了」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嗯……虽然也很让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33385.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 24)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「能拥有共同的寝室的话，就不用再像这样考虑告别的瞬间了。啊啊。和深爱的人同床共眠，一起迎来第二天的朝阳，真是太美妙了」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「能拥有共同的寝室"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33369.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 25)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是今天在这里睡可是不行的哦？因为很累了，我可没有比八千代小姐起得更早的自信，被发现的话就没办法解释了」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「但是今天在这里"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33386.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 26)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呜呜，明明要是没有瑞穗的情况在，就算是挑明了说我们是女性情侣也没关系的」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「呜呜，明明要是没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33370.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 27)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「就算把那个挑明了，也完全构不成在一个房间里一直待到早上的理由吧」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「就算把那个挑明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33387.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 28)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这样的话，果然只能等到毕业之后了么」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「这样的话，果然只"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 29)']
[cm]
　尤希撒着娇又缩回被子里去了。这么看来，只要等她体力恢复，就会回房间去吧。
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="尤希撒着娇又缩回被子里去了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 30)']
[cm]
　但是，就算是我，也有着和尤希一样的，想要一同迎来清晨的想法。暑假去瑞士的时候，在让梅尔家公馆是各自住在不同的地方，所以大概要忍到下次寒假了吧。
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="但是，就算是我，也有着和尤希"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33388.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 31)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是，真的非常期待呢」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「但是，真的非常期"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33371.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 32)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯？」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33389.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 33)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我过去一直只是向祖父撒娇，跟家人的关系说不上非常好」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我过去一直只是向"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33372.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 34)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我在的时候，尤希和家人们倒是也都在很正常地交谈呢。跟双亲和兄弟姐妹们的交流也很正常呢」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我在的时候，尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33390.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 35)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「也不是说关系很差，只是关系算不上很好而已。所以说只有家人在一起的时候，我们不怎么会交谈」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「也不是说关系很差"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33391.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 36)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「只是因为游星是大藏家的人，大家才特殊对待了而已」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「只是因为游星是大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33373.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 37)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「就是这样啊，我也是。在家族之中，除了妹妹里想奈，也不怎么能跟其他人说话哦」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「就是这样啊，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 38)']
[cm]
　出身的特殊环境，在这种情况下总会成为问题。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="出身的特殊环境，在这种情况下"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33392.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 39)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我想要个更加开朗的家庭。我想要把和游星的家庭，构建成家族成员可以笑着交谈，温暖而幸福的一家」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我想要个更加开朗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33374.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 40)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「还真是说到很久以后的事情了呢」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「还真是说到很久"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33393.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 41)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「所以，作为提前预习，到瑞士时在我家公馆里一起和睦生活吧。感觉每天都会很快乐呢」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「所以，作为提前预"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33375.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 42)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「说起这个，要把在让梅尔家公馆居住作为前提吗？就算要去瑞士，我也觉得两个人一起找个其他地方住，感觉会更自由些呢」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「说起这个，要把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33394.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 43)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嘛，虽然我想这个还要看未来上大学或者是工作的情况而定，不过因为祖父大人他好像相当中意游星，大概会主动要求游星来公馆住吧」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「嘛，虽然我想这个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 44)']
[cm]
　我到底是哪点让他如此看重呢，虽然浮现出了这个疑问，不过答案也非常简单。人们对他人的评价，总是最容易受从自己亲密的人那里听来的传闻影响
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="我到底是哪点让他如此看重呢，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 45)']
[cm]
　也就是说，哥哥大人和尤希，在让梅尔伯爵面前把我的形象极力地称赞过一番。
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="也就是说，哥哥大人和尤希，在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 46)']
[cm]
　这样的话，虽说一开始会招来其他家族成员严厉的目光，但去向老爷子撒娇也是可以的吧。老实说，我非常向往能有个可以叫成是「爷爷」的亲人。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="这样的话，虽说一开始会招来其"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj36c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj36c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33395.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 47)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星？」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「游星？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33376.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 48)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，对不起。听到你说的话，我也期待起来了」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，对不起。听"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33396.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 49)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「期待？游星也是吗？这样的话未来肯定是只有光明这一种可能了」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「期待？游星也是吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33377.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 50)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也这么觉得，但是为了让未来变得更加光明，就不能只是去叨扰，而要带上非常棒的礼物凯旋而归呢」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我也这么觉得，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33397.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 51)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那也就是说——」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那也就是说——」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33378.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 52)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。虽然其他的选择也有很多，不过现在首先是眼前的东西」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯。虽然其他的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 53)']
[cm]
　拿下菲利展的最优秀奖吧。因为不用说得那么明白她也会懂，我只是微笑着点了点头。
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="拿下菲利展的最优秀奖吧。因为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data12/画像/ev_after/ufj36b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data12/画像/ev_after/ufj36b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33398.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 54)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我明白了」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「我明白了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 55)']
[cm]
　然后，那名为光明未来的目标，成为了她最好的前进动力。
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="然后，那名为光明未来的目标，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33399.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 56)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星，我提起干劲了。从明天开始，我会再次埋头于菲利展的服装设计」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「游星，我提起干劲"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33400.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 57)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但今天也是，在那些尚未考虑成型的设计之中，缺少了某个要素」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「但今天也是，在那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33401.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 58)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「肯定，只看到光明的未来也是不行的。想要在菲利展取得胜利……想要胜过身为我最棒的对手的那孩子所需要的要素，是现在已经久违了的、将胜利的荣耀握在手中的欣喜记忆」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「肯定，只看到光明"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33379.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 59)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。就是为了这个，我才也做了让你参加服装竞赛的准备。我之后会把自己关在工作室里一段时间，敬请期待两周之后吧」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯。就是为了这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33380.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 60)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「虽然优胜应该没那么一帆风顺，但尤希的设计非常出色，我充满信心」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「虽然优胜应该没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33402.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 61)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是，自信过剩的游星也很有魅力」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「是，自信过剩的游"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 62)']
[cm]
　万一败了的情况就等到那时候再考虑吧。虽说曾经赢过一次，我们现在是在向那个露娜大人发起挑战。一点一滴地为能在那个时候全力挑战做好准备吧。
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="万一败了的情况就等到那时候再"]
[eval exp="global.QReader.after()"]
[faceimg show="true"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07d.png"], "render" => true]], [%["fade" => "rule:500:wipe_09:$01"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07d.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02e", 63)']
[cm]
　是觉得话已经说完了么，尤希从床上起身，开始束起自己的头发。
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="是觉得话已经说完了么，尤希从"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 2, "props" => %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "5_", "file4" => "1_", "file5" => "00", "show" => "false", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_1_00.png"]]], [])']
[eval exp='global.QActors.update(2, %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "5_", "file4" => "1_", "file5" => "00", "show" => "false", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_1_00.png"], "avg2")']
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33403.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02e", 64)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那么，既然已经被游星鼓起了干劲，之后就只剩下洗个淋浴回房间睡觉了」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「那么，既然已经被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "01", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"], "avg2")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02e", 65)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「…………」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 2, "props" => %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_1_07.png"]]], [])']
[eval exp='global.QActors.update(2, %["file5" => "07", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_1_07.png"], "avg2")']
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33404.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02e", 66)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶，之后我必须要一个人走到浴室，一个人回房间去才行吗？诶？」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「诶，之后我必须要"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_4_1_00"]
[eval exp='global.QReader.playVoice("data13/ボイス/v_asa33381.ogg")']
[eval exp='global.QReader.unit("アフター/u32_02e", 67)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我会把你送到浴场去哦。但是，在消耗了体力之后，再换上女装果然很麻烦呢」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我会把你送到浴"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg2", [%["kind" => "actor", "id" => 2, "props" => %["file4" => "0_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_0_03.png"]]], [])']
[eval exp='global.QActors.update(2, %["file4" => "0_", "file5" => "03", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_5_0_03.png"], "avg2")']
[eval exp='global.QReader.playVoice("data12/ボイス/v_ufj33405.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("アフター/u32_02e", 68)']
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊……明明之前我一直都只是在房间目送而已，游星你却要如此辛劳……之后也要好好考虑一下场所了呢」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【尤希尔】「啊啊……明明之前"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("アフター/u32_02e", 69)']
[cm]
　嗯，所以不要在樱公馆做了吧。虽然我这么想，但是替代方案也不怎么找得到。
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="嗯，所以不要在樱公馆做了吧。"]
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
[jump storage="scenario/アフター/u32_03a.ks" target="*MAIN"]
