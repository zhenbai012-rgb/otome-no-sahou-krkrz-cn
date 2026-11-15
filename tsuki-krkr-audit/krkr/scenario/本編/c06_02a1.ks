; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/c06_02a1", 0)']
[scenetitle arg="\"偶像\"|\"6月上旬\""]
[eval exp='global.SceneName = "偶像"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/c06_02a1")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/c06_02a1"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/c06_02a2.ks" target="*MAIN"]
[endif]
[eval exp="1"]
[endif]
[if exp="Q.AVG_SceneOnSkip==1"]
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
[playbgm storage="data1/音楽/bgm11.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz04a.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz04a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[endif]
[eval exp="0"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1212.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a1", 0)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「兴趣还是有的」
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「兴趣还是有的」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3091.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a1", 1)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「真的？」
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「真的？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1213.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a1", 2)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是我的立场是佣人，而且更重要的是我还有想在服装界获得成功的梦想，所以我不想朝着偶像这条路发展」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但是我的立场是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a1", 3)']
[cm]
　我没有否定瑞穗大人的喜好，并以自己的立场为根据作出了现实的回答。我想这是最圆滑的回答方式了。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="我没有否定瑞穗大人的喜好，并"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3092.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a1", 4)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「那么我是不是可以理解成，比如想要穿之前说的那件衣服呢？」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「那么我是不是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a1", 5)']
[cm]
　啊。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="啊。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a1", 6)']
[cm]
　失算了。如果我现在回答Yes的话，虽然不知会在何时，但我能够预见到在不远的将来她肯定会让我穿上那种叫『偶像服装』的玩意儿的。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="失算了。如果我现在回答Yes"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a1", 7)']
[cm]
　不过若是否定的话，可能会伤害到讨厌表里不一的人的瑞穗大人。我微微点头，表示出「是的，我想要穿上试试」的意思。
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="不过若是否定的话，可能会伤害"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3093.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a1", 8)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「哇哈，肯定……不，绝对会很合适。方格花纹的服装也很可爱，礼服式的好像也很合适。什么样的服装会让朝日高兴呢，真是期待」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「哇哈，肯定…"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se811.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/c06_02a1", 9)']
[cm]
　已经在决定让我穿些什么了！
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="已经在决定让我穿些什么了！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3094.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a1", 10)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「制服式的衣服设计也很不错，泳装似乎也很合适，朝日也有这方面的想法实在是太好了」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「制服式的衣服"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a1", 11)']
[cm]
　制服和泳衣与其说是服装，倒不如说只是单纯的Cosplay了……
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="制服和泳衣与其说是服装，倒不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a1", 12)']
[cm]
　事情说不定会变得有点麻烦啊？我正在这么想时，瑞穗大人好像注意到了我正一言不发，欢快的声音顿时停了下来。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="事情说不定会变得有点麻烦啊？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3095.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a1", 13)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「啊」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/miz04c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/miz04c.png"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3096.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/c06_02a1", 14)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「对、对不起。我一个人在那儿瞎起劲……这是我的坏习惯」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「对、对不起。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a1", 15)']
[cm]
　虽然我觉得自己一直保持着笑容，但是瑞穗大人好像认为我在生气，所以开始用敬语向我道歉。
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="虽然我觉得自己一直保持着笑容"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3097.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a1", 16)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「完全没有去考虑朝日的想法……真是对不起」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「完全没有去考"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1214.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a1", 17)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊啊，不是！没必要道歉啊。啊、啊啊那个，我刚刚的表情看起来是觉得很无聊的样子吗？完全没有那回事呀？啊啊，都是这张容易让人误会的脸不好！」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊啊，不是！没"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se001.ogg" buf="1" loop="2"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1215.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a1", 18)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「让瑞穗大人不安的就是这张脸吗！这张脸吗！」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「让瑞穗大人不安"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_miz3098.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a1", 19)']
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「啊啊怎么会，不要打如此漂亮的脸啊。但是感觉稍微有点好玩呢，哈哈」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【花之宫瑞穗】「啊啊怎么会，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1216.ogg")']
[eval exp='global.QReader.unit("本編/c06_02a1", 20)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真的吗？太好了」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「真的吗？太好了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a1", 21)']
[cm]
　不过在那之后，瑞穗大人没有继续偶像服装的话题。
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="不过在那之后，瑞穗大人没有继"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/c06_02a1", 22)']
[cm]
　她的表情看起来稍微有点不安，是在想些什么呢？
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="她的表情看起来稍微有点不安，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c06_02a1", 23)']
[cm]
　但是我也不能去问理由，所以为了让瑞穗大人再次露出笑脸，我尽可能地把话题往明朗的方向转移。
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="但是我也不能去问理由，所以为"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "motion/僔儍僢僞ー廲", "rep0" => "bg/EC02"], "render" => false]], [%["fade" => "cut", "wait" => "click:2000"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "none"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["file" => "none", "rep0" => "none"], "render" => false]], [%["fade" => "catch"]])']
[eval exp='global.QImages.update(1, %["file" => "none"])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/c06_02a2.ks" target="*MAIN"]
