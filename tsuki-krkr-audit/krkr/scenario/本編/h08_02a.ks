; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/h08_02a", 0)']
[scenetitle arg="\"放松一秒，抱憾终生\"|\"8月上旬\""]
[eval exp='global.SceneName = "放松一秒，抱憾终生"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/h08_02a")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/h08_02a"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/h08_02b.ks" target="*MAIN"]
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
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg01c.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg01c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm11.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [], [%["wait" => "click:1000"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "anime:500:アニメーション/クリット:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07c.png"], "render" => true]], [%["fade" => "anime:500:アニメーション/クリット:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playse storage="data5/効果音/se649a.ogg" buf="1" loop="true"]
[faceimg file="朝日/ASA_F_5_0_16"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1602.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 0)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯……哎、哎呀……」
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯……哎、哎呀"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 1)']
[cm]
　等我回过神来，发现自己躺在了床上。对了……晚餐收拾完毕后我就回来了，想着休息会。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="等我回过神来，发现自己躺在了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 2)']
[cm]
　放在桌上充电的手机振动了起来，我支起身子，伸手拿过了手机。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="放在桌上充电的手机振动了起来"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_01"]
[playse storage="data5/効果音/se649b.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1603.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 3)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「你好，我是大藏」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「你好，我是大藏"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0188.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 4)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「哥哥太掉以轻心了，妹妹担心你是不是早就暴露身份了」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「哥哥太掉以轻"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1604.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 5)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……因、因为是里想奈嘛。在里想奈的面前，我就是大藏游星哦」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊……因、因为"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_02"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0189.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 6)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「嘛，算了。我打电话过来是因为有些事想确认一下。哥哥，在盂兰盆节期间休息了吗？」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「嘛，算了。我"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_16"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1605.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 7)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「你没听露娜大人说吗？我只能回去几天」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「你没听露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 8)']
[cm]
　在刚刚的晚餐席间，瑞穗大人说起回老家的事情时，露娜大人这么说了。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="在刚刚的晚餐席间，瑞穗大人说"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0190.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 9)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「露娜酱有些犹豫，因为哥哥不在的话，就没有一起玩的人了」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「露娜酱有些犹"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1606.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 10)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊哈哈……说是一起玩，不如说是我被玩」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊哈哈……说是"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0191.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 11)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「妹妹我正在友情和爱情之间摇摆不定，于是妹妹就想到了，哥哥只需要回来2天1夜就行了」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「妹妹我正在友"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0192.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 12)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「哥哥有没有沾染上其他女人的味道，我要用1天的时间来确认下」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「哥哥有没有沾"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1607.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 13)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「才、才没有呢……我可是一丝不苟地在当女仆啊」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「才、才没有呢…"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0193.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 14)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「哥哥虽然对什么事情都很认真，但放弃得也快，没有想过出柜会更有意思吗？」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「哥哥虽然对什"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1608.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 15)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊哈哈……哈啊，今天曾经这么想过一点点哦……」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊哈哈……哈啊"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_08"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0194.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 16)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「我就知道会是这样，发生什么了？全盘托出会比较轻松哦 」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「我就知道会是"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1609.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 17)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个……我、那个、那个，不要笑话我哦？」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个……我、那"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_04"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0195.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 18)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「啊哈哈哈哈哈哈，在你说之前就笑完了，不会再笑了，那么请说吧」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「啊哈哈哈哈哈"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1610.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 19)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「提前笑话我吗，那个……嘛算了。我，要成为偶像了」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「提前笑话我吗，"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_08"]
[playbgm storage="data1/音楽/bgm23.ogg"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0196.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 20)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「哈……？抱歉，请让我撤回前笑，这个笑话一点都不好笑」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「哈……？抱歉"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_14"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1611.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 21)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「抱、抱歉……突然这么说也没办法明白的」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「抱、抱歉……突"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_06"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0197.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 22)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「我就知道，想到在樱公馆这三个月的生活能把哥哥玩坏成这样，我就后悔得不行，真可怕」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「我就知道，想"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1612.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 23)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊哈哈……里想奈太夸张了呢，我的精神很正常的，不用担心」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊哈哈……里想"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_04"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0198.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 24)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「若是神志不清，妹妹对哥哥的爱慕之情能起到什么作用的话，或许会发生奇迹吧」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「若是神志不清"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0199.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 25)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「哥哥是在认真地以偶像为目标吗？照镜子后发现了自己的可爱之处嘛。诶诶，现在的哥哥很可爱哦」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「哥哥是在认真"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1613.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 26)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊哈哈……我可没那样的自信。不过，朋友希望我能够成为偶像」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊哈哈……我可"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_13"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1614.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 27)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「确切来说，在学校12月举办的菲利展上，可能会穿着和风的偶像服装登场」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「确切来说，在学"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0200.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 28)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「可能……吗，听到哥哥你们要组队的时候，我还在想会不会用露娜酱的设计呢」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「可能……吗，"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0201.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 29)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「露娜酱是我的朋友，同时她也有自己的目标」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「露娜酱是我的"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1615.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 30)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯……我也很尊敬她，很了不起的主人呢」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯……我也很尊"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0202.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 31)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「再表扬下去的话，妹妹我要吃醋了。请分清楚那点微妙的心理，我可是兄控」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「再表扬下去的"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QReader.unit("本編/h08_02a", 32)']
[cm]
　毫不犹豫地从自己的口中说出兄控这种事，想想就觉得很厉害啊……不过接受了这点的我也是有点那什么。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="毫不犹豫地从自己的口中说出兄"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[playbgm storage="data1/音楽/bgm12.ogg"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0203.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 33)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「说起来，露娜酱曾说过，虽然哥哥作为设计师还很不够格，但作为版型师还是很有前途的」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「说起来，露娜"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_07"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1616.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 34)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……说了那样的话吗，总觉得有些不好意思呢」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊……说了那样"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_10"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0204.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 35)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「妹妹当设计师，哥哥是版型师，不论公私，作为搭档也不赖呢，呵呵」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「妹妹当设计师"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_08"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1617.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 36)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「里想奈设计的衣服做起来也很有趣呢，下次一起做吧」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「里想奈设计的衣"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_08"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0205.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 37)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「哥哥还是一如既往地迟钝呢……妹妹真是为此感到惊讶。但是，做衣服的约定我会写进ToDo的清单里」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「哥哥还是一如"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0206.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 38)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「菲利展的模特么……哥哥朝着当初没有预料的方向发展了呢」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「菲利展的模特"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1618.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 39)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「若是采用露娜大人的设计的话，我就不用出场了。我也只是当瑞穗小姐的模特」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「若是采用露娜大"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0207.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 40)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「专属模特……妹妹我感到了一丝危机，哥哥是不是对瑞穗小姐抱有好感」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「专属模特……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:縦揺れ")']
[playse storage="data5/効果音/se135.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/h08_02a", 41)']
[cm]
　女孩子真是，为什么直觉会这么敏锐呢……明明我一点儿都没有表现出来。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="女孩子真是，为什么直觉会这么"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0208.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 42)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「就算当我没问，那和露娜酱相争是怎么回事。反驳主人这种事情，不太像哥哥你的风格，真是胆大呢」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「就算当我没问"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1619.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 43)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「组员之间相互竞争会更有好处，瑞穗小姐的设计也很漂亮」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「组员之间相互竞"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0209.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 44)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「花之宫……瑞穗小姐，我以为是富人用来消遣学校的，没想到还有真货呢」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「花之宫……瑞"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0210.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 45)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「顺便说一句，我可不打算认输哦。我准备超过哥哥们，在下个时代达到巅峰」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「顺便说一句，"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1620.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 46)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯……那样的话，或许哥哥大人也会成为我的同伴呢」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯……那样的话"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0211.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 47)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「我可没有意识到那种事情，只想二哥和一起追逐梦想而已」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「我可没有意识"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0212.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 48)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「眼前，那个人甩下我们很远，但是二哥如果拿出干劲的话，绝对……」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「眼前，那个人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 49)']
[cm]
　我……并没有考虑战胜衣远哥哥大人的事情，只是想成为设计师罢了。
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="我……并没有考虑战胜衣远哥哥"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 50)']
[cm]
　如果他以胜者的身份认为自己的想法都是正确的，我就必须要获胜。想要比别人站得更高，没有竞争意识是会被淘汰的。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="如果他以胜者的身份认为自己的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 51)']
[cm]
　不过……我想要做的事……说到底，还是做服装。我意识到即使无法成为设计师，能够做到九牛一毛也就足够了。
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="不过……我想要做的事……说到"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_03"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1621.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 52)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「战胜哥哥大人……这种事情我从一开始就没有想过，或许这就是答案吧」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「战胜哥哥大人…"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_01"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1622.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 53)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「说的是啊……但如果可以获胜的话，或许我就能够成为连哥哥大人都要向我寻求协助的，一名出色的版型师了吧」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「说的是啊……但"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0213.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 54)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「当那个人寻求帮助的时候……就会有种认输的感觉吧」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「当那个人寻求"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0214.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 55)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「我明白哥哥的心情了。我会也从现在开始拼尽全力，思考参展作品的」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「我明白哥哥的"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_06"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1623.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 56)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，一起加油吧，到你入学为止我都会等着你的」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，一起加油吧"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0215.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 57)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「……妹妹我有时候会想。要不是女校的话，哥哥是不是早就被爆了菊花了？」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「……妹妹我有"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_05"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1624.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 58)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「爆、爆菊……女孩子别说那种话」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「爆、爆菊……女"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0216.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 59)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「所以说就算哥哥身着女装，我也不能绝对放心，因为哥哥的内心任何时候都是男生的」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「所以说就算哥"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_04"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1625.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 60)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「话虽如此……我也不是没感觉」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「话虽如此……我"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0217.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 61)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「那样的哥哥，生活在周围全是女性的樱公馆和学校里……不可能不去想心中有愧的事」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「那样的哥哥，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 62)']
[cm]
　和女孩子混得越熟，我作为男生的痛苦就越多。每到那时，我都要告诫自己。
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="和女孩子混得越熟，我作为男生"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_12"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0218.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 63)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「要是过度地欲求不满的话……不，妹妹的内心迷茫了，请忘掉刚才的话」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「要是过度地欲"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_res0219.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 64)']
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「那么，请继续加油。总是放弃真的很可惜，不过盂兰盆节2天1夜的假期足够了」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【大藏里想奈】「那么，请继续"]
[eval exp="global.QReader.after()"]
[faceimg file="朝日/ASA_F_5_0_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1626.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 65)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，谢谢你。那么再见了，我还会联系你的」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「嗯，谢谢你。那"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se649b.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/h08_02a", 66)']
[cm]
　里想奈好像欲言又止……我作为哥哥也就装作没发现。
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="里想奈好像欲言又止……我作为"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/h08_02a", 67)']
[cm]
　欲求不满吗……要是可以测算出数值的话，我肯定相当高吧。
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="欲求不满吗……要是可以测算出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg04c.png"], "render" => true]], [%["fade" => "rule:500:wipe_14:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg04c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_02a", 68)']
[cm]
　洗澡也被迫推迟了，这个点我还以为早就熄灯了，没想到依然灯火通明。
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="洗澡也被迫推迟了，这个点我还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 69)']
[cm]
　我快步向浴室走去，但也保持着女仆的风度，留意不让裙边翻起来。
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="我快步向浴室走去，但也保持着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 70)']
[cm]
　因为是男生所以没办法，这话可不能说，我必须比现在更像个女生。
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="因为是男生所以没办法，这话可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "rule:500:僽儔僀儞僪_墶:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/h08_02a", 71)']
[cm]
　想着不如有谁也半夜起来和我一起洗，但还是不要说出如此奢侈的想法。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="想着不如有谁也半夜起来和我一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 72)']
[cm]
　这个时候没啥问题吧，我随便就拿下了一直戴在头上的假发。取下来也没事吧，反正要去洗澡的。
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="这个时候没啥问题吧，我随便就"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se234.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [], [%["wait" => "click:500"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopse buf="1"]
[stopbgm]
[playse storage="data5/効果音/se855.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/h08_02a", 73)']
[cm]
　这一瞬间的松懈，导致了绝对的失误——明明我的耳朵听到了些动静，但大脑还没有反应过来。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="这一瞬间的松懈，导致了绝对的"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1627.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 74)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……？」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 75)']
[cm]
　眼下我打开了更衣室的大门。但从里面传来了喀拉喀拉的拉门被打开的声音。
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="眼下我打开了更衣室的大门。但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/zzz05a.png"], "render" => true]], [%["fade" => "rule:500:僽儔僀儞僪_墶"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/zzz05a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.deferEffect("motion:振動")']
[playse storage="data5/効果音/se137.ogg" buf="1"]
[faceimg file="大蔵遊星/ASA_F_5_1_33"]
[playbgm storage="data1/音楽/bgm21.ogg"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1628.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 76)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「（……不……！）」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「（……不……！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:振動")']
[playse storage="data5/効果音/se027.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/h08_02a", 77)']
[cm]
　不行不行不行不行不行不行不行不行不行不行啊啊啊啊啊啊啊啊！
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="不行不行不行不行不行不行不行"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0107.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 78)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「朝日……的样子？又不是……朝日」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「朝日……的样子"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se828.ogg" buf="2"]
[eval exp='global.QReader.unit("本編/h08_02a", 79)']
[cm]
　完了……不，还没有。我还在这地方……可是，怎么想这都完蛋了。
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="完了……不，还没有。我还在这"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0108.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 80)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「好像泡得有点过头了呢……我回去再来一遍……」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「好像泡得有点过"]
[eval exp="global.QReader.after()"]
[stopse buf="2"]
[playse storage="data5/効果音/se855a.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "rule:500:僽儔僀儞僪_墶:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/h08_02a", 81)']
[cm]
　喀拉喀拉，门关上了。我的心脏犹如火山爆发般猛烈跳动着，不知所措，连动都动不了。
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="喀拉喀拉，门关上了。我的心脏"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 82)']
[cm]
　这已经是今天第二次看到女性的裸体了……北斗小姐胸前用布遮着的凸起，映入眼帘了数秒。
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="这已经是今天第二次看到女性的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 83)']
[cm]
　大小姐和仆从的裸体都被我看到了……而且北斗小姐的下身还穿着……我只能以死谢罪了。
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="大小姐和仆从的裸体都被我看到"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se855.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/zzz05a.png"], "render" => true]], [%["fade" => "rule:500:僽儔僀儞僪_墶:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/zzz05a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/h08_02a", 84)']
[cm]
　在我烦恼的时候，拉门再次被拉开，北斗小姐还是一副呆若木鸡的样子。
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="在我烦恼的时候，拉门再次被拉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:振動")']
[playse storage="data5/効果音/se135.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1629.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 85)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哇啊……不、不行，现在打开的话我可在这里啊！？」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哇啊……不、不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 86)']
[cm]
　自己也不知道该说些什么，明明该闭上双眼，却依然睁得老大的我真是太差劲了，不，这一点我也很清楚。
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="自己也不知道该说些什么，明明"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0109.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 87)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「这究竟是怎么回事呢……朝日的头发变短了……我也没做梦啊……」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「这究竟是怎么回"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1630.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 88)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「所、所以说前面！请挡住前面，或者我这就出去！」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「所、所以说前面"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0110.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 89)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「前面……？」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「前面……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/zzz05b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/zzz05b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0111.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 90)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「……前面……我的裸体……这又怎么了？」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「……前面……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1631.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 91)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「………」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 92)']
[cm]
　难道说……北斗小姐属于被人看到裸体也不会害羞的那种人吗。
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="难道说……北斗小姐属于被人看"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 93)']
[cm]
　或许在部落里，经常会有上半身赤裸生活着的人吧。可是，连下身都赤裸，只能说不愧是美洲大陆吗。
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="或许在部落里，经常会有上半身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0112.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 94)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「……朝日的头发变短了……而我裸着……」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「……朝日的头发"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1632.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 95)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「……所、所以说……不可以。北斗小姐，被别人看到的话……」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「……所、所以说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0113.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 96)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「被看到肌肤这种事情，对于主人来说是不礼貌的……只有结婚的对象才……」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「被看到肌肤这种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 97)']
[cm]
　诶……北斗小姐……难道说过于混乱，陷入迷茫了……
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="诶……北斗小姐……难道说过于"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1633.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 98)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那个……」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那、那个……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:振動")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0114.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 99)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「唔……！」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「唔……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/zzz05c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/zzz05c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0115.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 100)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「……印第安战斧……狩猎用的猎枪……武器，我需要武器」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「……印第安战斧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0116.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 101)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「保……保不住我的荣誉的话……朝日……大小姐的挚友……」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「保……保不住我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1634.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 102)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「北、北斗小姐，请冷静点！」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「北、北斗小姐，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 103)']
[cm]
　北斗小姐的眼睛已经失去了焦点，脸也涨得通红。这么红的样子，我还是第一次见到。
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="北斗小姐的眼睛已经失去了焦点"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0117.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 104)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「在结婚之前身体……被看到了的话，就算是两败俱伤也好……短头发的朝日……」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「在结婚之前身体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1635.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 105)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「对、对不起对不起……真的很对不起！」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「对、对不起对不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0118.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 106)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「道歉要是有用的话……还、还需要族长么……唔、唔……」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「道歉要是有用的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0119.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 107)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「……短……发的，朝日……啾」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「……短……发的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:振動")']
[playse storage="data5/効果音/se018.ogg" buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [], [%["wait" => "click:500"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "rule:300:wipe_06:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30c.png"], "render" => true]], [%["fade" => "rule:300:wipe_06:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[faceimg file="大蔵遊星/ASA_F_5_1_33"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa1636.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 108)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「北斗小姐、北斗小姐！请振作点啊！」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「北斗小姐、北斗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_hok0120.ogg")']
[eval exp='global.QReader.unit("本編/h08_02a", 109)']
[cm]
[font size=20 color=0xffffff]【杉村北斗】[resetfont][r]「……就算拼上我这条命……纯洁……」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="【杉村北斗】「……就算拼上我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 110)']
[cm]
　发现了……我的事情吗。要是再迟一点，拿下假发的话……
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="发现了……我的事情吗。要是再"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/h08_02a", 111)']
[cm]
　或许这已经是绝望的状况了，但是眼下，得先解决北斗小姐的事情……需要给她把衣服先穿上。
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="或许这已经是绝望的状况了，但"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "900", "file" => "motion/僔儍僢僞ー廲", "rep0" => "bg/EC02"], "render" => false]], [%["fade" => "cut", "wait" => "click:2000"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "none"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => false]], [%["fade" => "catch"]])']
[eval exp='global.QImages.update(1, %["file" => "none"])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/h08_02b.ks" target="*MAIN"]
