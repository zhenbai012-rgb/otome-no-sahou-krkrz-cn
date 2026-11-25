
*MAIN
[eval exp='global.QChapter.enter("avg")']
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/u10_01c", 0, 0)']
[scenetitle arg="\"老实的希尔\"|\"10月中旬\""]
[eval exp='global.SceneName = "老实的希尔"']
[eval exp='global.QSystem.sceneCheckpoint("本編/u10_01c")']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/u10_01c")']
[if exp='Q.ResultInt==1']
[qscene file="本編/u10_01c"]
[if exp='Q.ResultBtnInt[0]==1']
[eval exp='global.QRoutes.advance("本編/u10_01c")']
[s]
[endif]
[endif]
[cm]
[position layer=message0 page=fore frame="" opacity=0 left=0 top=0 width=1280 height=720 marginl=300 margint=562 marginr=60 marginb=22 visible=true]
[eval exp='global.QReader.setFrame("window")']
[qop name="env" arg="$base_bg,pri:900"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["loop" => "true", "time" => "800", "vol" => "100"]], %["name" => "se01", "props" => %["loop" => "true", "time" => "800", "vol" => "200"]], %["name" => "se02", "props" => %["loop" => "true", "time" => "800", "vol" => "200"]]])']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "700"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "800"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "560", "show" => "true", "storage" => ""]], %["kind" => "actor", "id" => 2, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "550", "show" => "true", "storage" => ""]], %["kind" => "actor", "id" => 3, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "540", "show" => "true", "storage" => ""]], %["kind" => "actor", "id" => 4, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "530", "show" => "true", "storage" => ""]], %["kind" => "actor", "id" => 5, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "520", "show" => "true", "storage" => ""]], %["kind" => "actor", "id" => 6, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "510", "show" => "true", "storage" => ""]], %["kind" => "actor", "id" => 7, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "500", "show" => "true", "storage" => ""]]], [%["autowait" => "true"]])']
[eval exp='global.QReader.applyMessage([%["mode" => "cls", "file" => "WindowFrame_Window", "textarea" => "920:300", "x" => "0", "y" => "0", "pri" => "1100", "fontno" => "0", "fontsize" => "fontsize:24:24:fontsize:24:24"]], false)']
[eval exp='global.QImages.update(1, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"])']
[eval exp='global.QImages.update(2, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"])']
[eval exp='global.QImages.update(3, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "700"])']
[eval exp='global.QImages.update(4, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "800"])']
[eval exp='global.QFx.effectUpdate(%["file" => "effect/effect01", "motion" => "def", "show" => "true", "x" => "0", "y" => "0", "pri" => "-10"],"effect")']
[eval exp='global.QActors.update(1, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "560", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QActors.update(2, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "550", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QActors.update(3, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "540", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QActors.update(4, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "530", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QActors.update(5, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "520", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QActors.update(6, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "510", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QActors.update(7, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "500", "show" => "true", "storage" => ""], "avg")']
[eval exp='global.QFaces.refresh([%["mode" => "auto", "disp" => "once", "show" => "true", "x" => "188", "y" => "720", "pri" => "1510", "align" => "center:bottom"]], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[qlie tag="savefilter" arg="1"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "BGM42", "storage" => "data1/音楽/bgm42.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj11a.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj11a.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6028.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 0)']
[cm]
「那么首先——」
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="「那么首先——」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 1)']
[cm]
　虽说是变成了尤希来主导。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="虽说是变成了尤希来主导。"]
[eval exp="global.QReader.after()"]
[font size="19"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "19:19"]], true)']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6029.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 2)']
[cm]
「该怎么做啊……」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="「该怎么做啊……」"]
[eval exp="global.QReader.after()"]
[font size="24"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "24:24"]], true)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 3)']
[cm]
　没想到情况是连尤希都不清楚该怎么做。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="没想到情况是连尤希都不清楚该"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6030.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 4)']
[cm]
「嘛，我也是第一次做这种事，所以也不是全部都懂」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="「嘛，我也是第一次做这种事，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0918.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 5)']
[cm]
「嗯」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="「嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6031.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 6)']
[cm]
「根据我听别人说的，先来摸我吧」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="「根据我听别人说的，先来摸我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0919.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 7)']
[cm]
「那么觉得害怕的话就说出来啊？」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="「那么觉得害怕的话就说出来啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 8)']
[cm]
　我用手尝试抚摸着她的脸颊。尤希的身体颤抖一下。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="我用手尝试抚摸着她的脸颊。尤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6032.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 9)']
[cm]
「或、或许这样做是正确的。请继续下去」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="「或、或许这样做是正确的。请"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 10)']
[cm]
　虽然那么说但是应该摸哪里啊。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="虽然那么说但是应该摸哪里啊。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 11)']
[cm]
　尤希的指示太模糊了。但是指望尤希回答「请随便摸」又太苛刻了。
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="尤希的指示太模糊了。但是指望"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 12)']
[cm]
　因此，我尝试轻轻地抚摸整张脸。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="因此，我尝试轻轻地抚摸整张脸"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6033.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 13)']
[cm]
「嗯……呵呵，好痒」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="「嗯……呵呵，好痒」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0920.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 14)']
[cm]
「你好像很高兴。这样痒痒的感觉会比较舒服？」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="「你好像很高兴。这样痒痒的感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6034.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 15)']
[cm]
「总觉得，这样，有种被做了什么的感觉。请继续下去」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="「总觉得，这样，有种被做了什"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 16)']
[cm]
　在觉得痒的时候，我想无论男女都是这种感觉。
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="在觉得痒的时候，我想无论男女"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 17)']
[cm]
　所以这次我尝试使在她的耳朵附近挠痒，这周围在我被露娜大人摸的时候也感到很痒。
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="所以这次我尝试使在她的耳朵附"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6035.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 18)']
[cm]
「呀，呵……呵呵，好痒」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="「呀，呵……呵呵，好痒」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0921.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 19)']
[cm]
「尤希，看起来好高兴」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="「尤希，看起来好高兴」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6036.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 20)']
[cm]
「是的。每次有痒痒的感觉，我的心里都会有略微的紧张」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="「是的。每次有痒痒的感觉，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0922.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 21)']
[cm]
「那么我会尝试让你更痒」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="「那么我会尝试让你更痒」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 22)']
[cm]
　这次我向刚才说了好痒的颈部靠近。实际上我是在刻意的用手指去挠痒。
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="这次我向刚才说了好痒的颈部靠"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6037.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 23)']
[cm]
「哈，哈，嗯……嗯，呼……哈，嗯」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="「哈，哈，嗯……嗯，呼……哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6038.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 24)']
[cm]
「总，总觉得心里越来越紧张了？期待和紧张还有不安的感觉很不错哟？」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="「总，总觉得心里越来越紧张了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 25)']
[cm]
　尤希也在紧张吗，连日语都有些不好使了。
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="尤希也在紧张吗，连日语都有些"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6039.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 26)']
[cm]
「嗯，呼呼……嗯，呼唔……」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="「嗯，呼呼……嗯，呼唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6040.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 27)']
[cm]
「再……大，胆一些……也没，关系……我已经，开始习惯了……」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="「再……大，胆一些……也没，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0923.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 28)']
[cm]
「那我要脱你的衣服也可以？」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="「那我要脱你的衣服也可以？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6041.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 29)']
[cm]
「真，真是大胆……但是，这样正面直接上也不错」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="「真，真是大胆……但是，这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6042.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 30)']
[cm]
「其他人要这么干的话我会打他……但是对方是我喜欢的人的话，我就会很兴奋」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="「其他人要这么干的话我会打他"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 31)']
[cm]
　找不到合适的日语吗，尤希的话语就像词典一样生硬。
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="找不到合适的日语吗，尤希的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 32)']
[cm]
　说起来，先不管日常中会出现的感情词，这种适合表达紧急状态下的心理状态词，感觉她知道的很少。因为是紧急状态，所以使用这类词的频率很少，没有刻意学习的必要吗。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="说起来，先不管日常中会出现的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6043.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 33)']
[cm]
「我好紧张……一旦被你看到，我的心也带着激动起来」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="「我好紧张……一旦被你看到，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 34)']
[cm]
　话语非常得书面化。如果说是凑的话……不，虽然我和凑不会发生这种事，不过感觉她一定会说「我好紧张呀」。
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="话语非常得书面化。如果说是凑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 35)']
[cm]
　让尤希理解日本的拟态词太难为她了，虽然是无关紧要的事，但是总感觉早晚要引起事故真是可怕啊。
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="让尤希理解日本的拟态词太难为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 36)']
[cm]
　我心不在焉地考虑那种事的时候，尤希坐立不安地（拟态词）开始把衣服脱了下来。
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="我心不在焉地考虑那种事的时候"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj11b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj11b.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "true"]], true)']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6044.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 37)']
[cm]
「这，这样如何……」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="「这，这样如何……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 38)']
[cm]
　尤希现在相当努力，皮肤变得很通红，声音也变得很柔弱。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="尤希现在相当努力，皮肤变得很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 39)']
[cm]
　所以，哪怕只有一点，我也想缓解缓解她的紧张感。我用看起来会使她高兴的话语来鼓励了她。
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="所以，哪怕只有一点，我也想缓"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0924.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 40)']
[cm]
「尤希的身体真是漂亮啊」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="「尤希的身体真是漂亮啊」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6045.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 41)']
[cm]
「没错……请认为这是一件非常光荣的事吧。我对于自己的身材非常有自信」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="「没错……请认为这是一件非常"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0925.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 42)']
[cm]
「嗯。我想没有人可以否定」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="「嗯。我想没有人可以否定」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6046.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 43)']
[cm]
「这些全都是属于你的东西」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="「这些全都是属于你的东西」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 44)']
[cm]
　是吗。一般的话，都认为这不可能属于自己，然后不得不去触碰。
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="是吗。一般的话，都认为这不可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 45)']
[cm]
　从最初见面开始，我就认为那是像天使一样的外表……嗯……有点太容易被玩弄了，所以无法否认这天使一样的美丽，有些可惜。
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="从最初见面开始，我就认为那是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 46)']
[cm]
　倒不如说，如果不是被露娜大人玩弄，我想尤希会是一位正常且高贵的大小姐。如果在不使用日语的环境下，这孩子的气氛一定会完全不同吧……我想某种意义来说这有些失礼了，真是不好意思。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="倒不如说，如果不是被露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE826", "storage" => "data5/効果音/se826.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6047.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 47)']
[cm]
「我的身体虽然很不错，但是心灵却不行……」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="「我的身体虽然很不错，但是心"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se02", "props" => %["file" => "se02_04", "storage" => "data9/効果音/se02_04.ogg"]], %["name" => "se01", "props" => %["file" => "SE1010", "storage" => "data5/効果音/se1010.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 48)']
[cm]
　但是她却说了这种话呀。
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="但是她却说了这种话呀。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se02", "props" => %["vol" => "0", "time" => "1200"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0926.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 49)']
[cm]
「这话是从露娜大人那学来的？还是从萨莎小姐那？」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="「这话是从露娜大人那学来的？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6048.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 50)']
[cm]
「你知道的真清楚啊。我听说了些日本的女性想让别人觉得自己很可爱，会在最关键的时候所使用的话语」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="「你知道的真清楚啊。我听说了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0927.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 51)']
[cm]
「难道说也教了其它的东西？比如说是什么样子的？」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="「难道说也教了其它的东西？比"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE163", "storage" => "data9/効果音/se163.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6049.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 52)']
[cm]
「我，不是第一次也可以吗？」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="「我，不是第一次也可以吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE815", "vol" => "50", "storage" => "data5/効果音/se815.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6050.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 53)']
[cm]
「我要告你性骚扰哟」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="「我要告你性骚扰哟」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE133", "storage" => "data5/効果音/se133.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6051.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 54)']
[cm]
「我就算变成老奶奶你也会一直爱着我吧？花哨的内衣我已经不能穿了。也赢不了年轻的孩子了」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="「我就算变成老奶奶你也会一直"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 55)']
[cm]
　那些人要是害尤希陷进无法挽回的局面里，是要打算怎么填坑啊。此外那些人还教给了她好几个过分的单词。
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="那些人要是害尤希陷进无法挽回"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0928.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 56)']
[cm]
「虽然很难开口，但是这些全都是谎话啊……像平常，倒不如说在马马虎虎地教着你」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="「虽然很难开口，但是这些全都"]
[eval exp="global.QReader.after()"]
[font size="30"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE149", "vol" => "50", "storage" => "data5/効果音/se149.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "30:50"]], true)']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6052.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 57)']
[cm]
「　怎么会这样！　」
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="「　怎么会这样！　」"]
[eval exp="global.QReader.after()"]
[font size="24"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "24:24"]], true)']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6053.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 58)']
[cm]
「顺便，这些是什么意思？」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="「顺便，这些是什么意思？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 59)']
[cm]
　我在尤希的耳边用法语低声地告诉了她。她的头发一下子炸了起来（就像能看到炸起来一样）。
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="我在尤希的耳边用法语低声地告"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0929.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 60)']
[cm]
「尤希这样就已经很可爱了，所以没关系的」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="「尤希这样就已经很可爱了，所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6054.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 61)']
[cm]
「完全没成为我的后援。认为光用语言也想要传达爱情是理所当然的。该怎么收拾那两个人」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="「完全没成为我的后援。认为光"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0930.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 62)']
[cm]
「唔唔嗯。向他们抱怨这个的话，就等于是自己在揭露发生了些什么……」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="「唔唔嗯。向他们抱怨这个的话"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6055.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 63)']
[cm]
「唔唔，真窝火……我自知很喜欢游星，所以很期待这些话会在什么时候说出口……！」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="「唔唔，真窝火……我自知很喜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 64)']
[cm]
　还是直接装作不知道会比较好吗，但是每次发生这样的事都要让我说「不要太死啃书本啊」，这有点太麻烦了。
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="还是直接装作不知道会比较好吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6056.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 65)']
[cm]
「顺便，实际上要怎么说才好？」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="「顺便，实际上要怎么说才好？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0931.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 66)']
[cm]
「不要过于考虑那些惯用说法会比较好」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="「不要过于考虑那些惯用说法会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 67)']
[cm]
　我想快点让这个话题结束，所以亲吻了尤希的锁骨。
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="我想快点让这个话题结束，所以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj11c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj11c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "true"]], true)']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6057.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 68)']
[cm]
「哈啊……」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="「哈啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 69)']
[cm]
　我这次抚摸的不是脸而是身体。她似乎很喜欢痒痒的感觉，所以我试着用手来挠她的腋下。
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="我这次抚摸的不是脸而是身体。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6058.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 70)']
[cm]
「唔……呼，嗯嗯……」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="「唔……呼，嗯嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6059.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 71)']
[cm]
「这，这样的感觉也不错……身体的中心像是在振动一样……」
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="「这，这样的感觉也不错……身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6060.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 72)']
[cm]
「呼……嗯，嗯咕……哈……」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="「呼……嗯，嗯咕……哈……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6061.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 73)']
[cm]
「嗯……呼呼，很不错……很有恋人的样子了……」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="「嗯……呼呼，很不错……很有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6062.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 74)']
[cm]
「还稍微，有些想要纯情玩耍的感觉……」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="「还稍微，有些想要纯情玩耍的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0932.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 75)']
[cm]
「呃？太早了……？」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="「呃？太早了……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 76)']
[cm]
　我以为……尤希正在期待着，第一次是不是拒绝掉会更好呢。
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="我以为……尤希正在期待着，第"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6063.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 77)']
[cm]
「啊，抱歉，我完全没有不愿意的想法……」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="「啊，抱歉，我完全没有不愿意"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6064.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 78)']
[cm]
「只是，我回忆起了我也有过向往两个人一起出门，一起约会……即使牵手也会很紧张的那种怦然心动的时候」
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="「只是，我回忆起了我也有过向"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6065.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 79)']
[cm]
「但是我已经感觉不到第一次接吻时的那种热情了，两个人一起约会也是那种和朋友一起出门的感觉吧？和朝日在一起不管怎样，我都会那么想」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="「但是我已经感觉不到第一次接"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0933.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 80)']
[cm]
「真抱歉……」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="「真抱歉……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6066.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 81)']
[cm]
「都说了，我并不是在责备你。这个……对了，只是感觉你有些胆小」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="「都说了，我并不是在责备你。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6067.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 82)']
[cm]
「一想到在接下来几小时里，我将不再被称之为少女，那种依依不舍的感觉和还是小孩子时的回忆……就会突然涌现在我的心头」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="「一想到在接下来几小时里，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0934.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 83)']
[cm]
「所以我觉得大家可能会沉迷其中」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="「所以我觉得大家可能会沉迷其"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 84)']
[cm]
　即使是我，也知道所谓的世上男女都渴望着这样的事情。
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="即使是我，也知道所谓的世上男"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0935.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 85)']
[cm]
「我认为因为有一种淡淡的悲伤，所以感觉很不错」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="「我认为因为有一种淡淡的悲伤"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6068.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 86)']
[cm]
「说不定是这样呢。胸口像是被揪住一样，但是想要向前进，就是那种感觉」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="「说不定是这样呢。胸口像是被"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 87)']
[cm]
　我把手放在尤希的内衣上，然后紧紧地握住她的胸部。
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="我把手放在尤希的内衣上，然后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6069.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 88)']
[cm]
「呼……果、果然胸部被摸会有种很特别的感觉……」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="「呼……果、果然胸部被摸会有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0936.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 89)']
[cm]
「说的也是，因为那不是一个能随便摸的地方」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="「说的也是，因为那不是一个能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6070.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 90)']
[cm]
「很漂亮吧？请真挚对待」
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="「很漂亮吧？请真挚对待」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 91)']
[cm]
　如尤希所希望的，我会小心地对待。这里是传递着心跳速度的地方。
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="如尤希所希望的，我会小心地对"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 92)']
[cm]
　心跳速度比皮肤的颜色更加容易了解尤希的心理变化。
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="心跳速度比皮肤的颜色更加容易"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6071.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 93)']
[cm]
「呼，嗯……嗯，哈……嗯……」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="「呼，嗯……嗯，哈……嗯……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6072.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 94)']
[cm]
「嗯……哈啊……对，慢慢地……小心地……嗯」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="「嗯……哈啊……对，慢慢地…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6073.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 95)']
[cm]
「再多，用力些也是可以的……没错，不用客气也没有关系……嗯」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="「再多，用力些也是可以的……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0937.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 96)']
[cm]
「就保持这样？还是向更加大胆的方向前进？」
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="「就保持这样？还是向更加大胆"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6074.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 97)']
[cm]
「啊……说起来，我是主导那方呀……嗯，呼唔……」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="「啊……说起来，我是主导那方"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6075.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 98)']
[cm]
「那，那么请等一下……马上，让你把我全部看光……」
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="「那，那么请等一下……马上，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 99)']
[cm]
　尤希把自己的内衣脱了下来。我万万没想到她居然如此大胆地前进，稍微有些惊讶。
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="尤希把自己的内衣脱了下来。我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj11d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj11d.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "true"]], true)']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6076.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 100)']
[cm]
「很、很厉害吧？但是请通过让你看到这副姿态来感受一下爱情的强大」
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="「很、很厉害吧？但是请通过让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0938.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 101)']
[cm]
「你在颤抖着」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="「你在颤抖着」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6077.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 102)']
[cm]
「当，当然了。因为很不好意思，还有种很可怕的感觉」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="「当，当然了。因为很不好意思"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0939.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 103)']
[cm]
「在这之后交给我来做吧」
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="「在这之后交给我来做吧」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 104)']
[cm]
　尤希都引导至此的话，为了附和她的逞强，我也应该要稍微负些责任。
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="尤希都引导至此的话，为了附和"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6078.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 105)']
[cm]
「可以吗？你看起来对我的身体没有太大的兴趣」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="「可以吗？你看起来对我的身体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0940.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 106)']
[cm]
「嗯，我会努力的」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="「嗯，我会努力的」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6079.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 107)']
[cm]
「诶……抱有兴趣是要需要努力的吗？」
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="「诶……抱有兴趣是要需要努力"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0941.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 108)']
[cm]
「啊，不，我的意思只是单纯的漂亮……那个，我因为已经习惯用裸体像来画素描了，所以离有性欲还相差甚远」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="「啊，不，我的意思只是单纯的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0942.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 109)']
[cm]
「特别是尤希的身材非常好，我觉得就像美术品一样。过于漂亮让我完全无法涌现出猥琐的想法，真的」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="「特别是尤希的身材非常好，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 110)']
[cm]
　很明显尤希受到冲击后呆住了，所以我最大限度地帮助了她。
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="很明显尤希受到冲击后呆住了，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0943.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 111)']
[cm]
「艺术品，艺术品。啊，还有模特？」
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="「艺术品，艺术品。啊，还有模"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6080.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 112)']
[cm]
「唔唔……身材过于匀称，也是种问题啊……」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="「唔唔……身材过于匀称，也是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 113)']
[cm]
　啊，她有自己身材很匀称的自觉性，并不是失去了自信。太好了，看来她心里没有受到伤害。
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="啊，她有自己身材很匀称的自觉"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6081.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 114)']
[cm]
「但是我记得让男性兴奋后，那里没有变大的话，似乎不能做到最后一步……有没有变大？」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="「但是我记得让男性兴奋后，那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0944.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 115)']
[cm]
「唔唔嗯，完全没有……」
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="「唔唔嗯，完全没有……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6082.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 116)']
[cm]
「是吗……我，稍微再胖一些会比较好吗……」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="「是吗……我，稍微再胖一些会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 117)']
[cm]
　尤希陷入了自责之中，我保留着回答之后用手指抚摸她的肌肤。
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="尤希陷入了自责之中，我保留着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6083.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 118)']
[cm]
「嗯……！」
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="「嗯……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6084.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 119)']
[cm]
「唔……呀，果然直接被抚摸，会越来越紧张……嗯」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="「唔……呀，果然直接被抚摸，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6085.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 120)']
[cm]
「唔……唔，嗯……！好敏感……嗯，哈……呀」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="「唔……唔，嗯……！好敏感…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 121)']
[cm]
　完全露出的胸部也全部被我用手掌紧紧地揉捏着。当然，和隔着内衣的触感完全不同。
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="完全露出的胸部也全部被我用手"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 122)']
[cm]
　我想……嗯，像这样一直揉下去，性欲一定会涌现出来的。
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="我想……嗯，像这样一直揉下去"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6086.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 123)']
[cm]
「嗯，哈……嗯，呼……哈啊……嗯」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="「嗯，哈……嗯，呼……哈啊…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6087.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 124)']
[cm]
「嗯，啊……哈，哈啊，啊……很好，没错……哈……」
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="「嗯，啊……哈，哈啊，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6088.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 125)']
[cm]
「哈……啊……嗯……我想要……更加亲密……那个……希望你能紧抱着我……」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="「哈……啊……嗯……我想要…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0945.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 126)']
[cm]
「嗯」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="「嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 127)']
[cm]
　我抱紧全裸的尤希后，她的嘴一张一翕地向我索求接吻。
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="我抱紧全裸的尤希后，她的嘴一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0946.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 128)']
[cm]
「嗯……」
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="「嗯……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6089.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 129)']
[cm]
「嗯么……嗯么，啾……啾……」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="「嗯么……嗯么，啾……啾……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6090.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 130)']
[cm]
「嗯么，嗯，啾……唔嗯……啾……唔嗯……」
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="「嗯么，嗯，啾……唔嗯……啾"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6091.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 131)']
[cm]
「呃唔……唔嗯，嗯啾……啾……啾，啾……」
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="「呃唔……唔嗯，嗯啾……啾…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0947.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 132)']
[cm]
「嗯么，哈……尤希，很喜欢接吻呢」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="「嗯么，哈……尤希，很喜欢接"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6092.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 133)']
[cm]
「哈，哈啊……是的，很喜欢……嗯……喜欢到想要全身都被吻」
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="「哈，哈啊……是的，很喜欢…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0948.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 134)']
[cm]
「亲了会比较好？」
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="「亲了会比较好？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6093.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 135)']
[cm]
「可以拜托的话……请亲你喜欢的地方……」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="「可以拜托的话……请亲你喜欢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 136)']
[cm]
　我持续着亲吻她的颈，锁骨，肩，两只胳膊。之后我亲吻的是她的胸部。
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="我持续着亲吻她的颈，锁骨，肩"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 137)']
[cm]
　因为那里是非常引人注目的地方，我用嘴唇轻轻地触碰。从尤希嘴里吐出的气息变得更加甜蜜了。
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="因为那里是非常引人注目的地方"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6094.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 138)']
[cm]
「哈……啊……啊啊……哈，哈啊……嗯」
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="「哈……啊……啊啊……哈，哈"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6095.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 139)']
[cm]
「哈啊，哈……嗯，嗯……啊，哈，呀……！　哈……啊……啊，嗯……」
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="「哈啊，哈……嗯，嗯……啊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6096.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 140)']
[cm]
「啊……哈……我的身体，稍微……不，相当……有些，麻木……的感觉啊……？」
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="「啊……哈……我的身体，稍微"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0949.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 141)']
[cm]
「不用解释情况也可以呀？」
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="「不用解释情况也可以呀？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6097.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 142)']
[cm]
「但是，我们都是第一次，所以我想这样会易于互相了解……嗯，哈啊……」
*__tsuki_read_142
[eval exp="global.QReader.arm()"]
[p page="「但是，我们都是第一次，所以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0950.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 143)']
[cm]
「如果舒服的话，希望你能说出来」
*__tsuki_read_143
[eval exp="global.QReader.arm()"]
[p page="「如果舒服的话，希望你能说出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6098.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 144)']
[cm]
「要说舒服的话……果然还是要痒痒的感觉……嗯」
*__tsuki_read_144
[eval exp="global.QReader.arm()"]
[p page="「要说舒服的话……果然还是要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 145)']
[cm]
　我用嘴唇夹住了她胸部的突起，尤希那被我亲吻过的肌肤颤抖了起来。
*__tsuki_read_145
[eval exp="global.QReader.arm()"]
[p page="我用嘴唇夹住了她胸部的突起，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 146)']
[cm]
　并且我还向着下方亲吻前进。在我视线的前方是尤希最私隐的地方，现在因为双腿微闭着没办法看到。
*__tsuki_read_146
[eval exp="global.QReader.arm()"]
[p page="并且我还向着下方亲吻前进。在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 147)']
[cm]
　我认为这里应该亲上一亲，便亲吻了她的大腿内侧。
*__tsuki_read_147
[eval exp="global.QReader.arm()"]
[p page="我认为这里应该亲上一亲，便亲"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0951.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 148)']
[cm]
「啾，啾……」
*__tsuki_read_148
[eval exp="global.QReader.arm()"]
[p page="「啾，啾……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6099.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 149)']
[cm]
「哈……呀，那附近……特别的敏感……」
*__tsuki_read_149
[eval exp="global.QReader.arm()"]
[p page="「哈……呀，那附近……特别的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6100.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 150)']
[cm]
「啊，呀……哈，啊，哈……嗯」
*__tsuki_read_150
[eval exp="global.QReader.arm()"]
[p page="「啊，呀……哈，啊，哈……嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6101.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 151)']
[cm]
「嗯，呼……嗯，哈，哈啊……啊。哈啊……呼」
*__tsuki_read_151
[eval exp="global.QReader.arm()"]
[p page="「嗯，呼……嗯，哈，哈啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 152)']
[cm]
　我的前方……正在慢慢地打开，双腿之间……也应该需要亲吻吗。
*__tsuki_read_152
[eval exp="global.QReader.arm()"]
[p page="我的前方……正在慢慢地打开，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 153)']
[cm]
　但是最终目的似乎就是进入这里，所以不先看一看就没法谈了。
*__tsuki_read_153
[eval exp="global.QReader.arm()"]
[p page="但是最终目的似乎就是进入这里"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0952.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 154)']
[cm]
「尤希，抱歉，把腿张开」
*__tsuki_read_154
[eval exp="global.QReader.arm()"]
[p page="「尤希，抱歉，把腿张开」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6102.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 155)']
[cm]
「唔……」
*__tsuki_read_155
[eval exp="global.QReader.arm()"]
[p page="「唔……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 156)']
[cm]
　虽然尤希用略微犹豫的视线看向了我，但还是自己慢慢地张开了腿。
*__tsuki_read_156
[eval exp="global.QReader.arm()"]
[p page="虽然尤希用略微犹豫的视线看向"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 157)']
[cm]
　我亲吻着被柔软金发所包裹的私处。紧贴着我的脸颊上的大腿内侧用力地收紧了起来。
*__tsuki_read_157
[eval exp="global.QReader.arm()"]
[p page="我亲吻着被柔软金发所包裹的私"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6103.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 158)']
[cm]
「哈……」
*__tsuki_read_158
[eval exp="global.QReader.arm()"]
[p page="「哈……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 159)']
[cm]
　尤希的私处上附着了粘液。我用舌头，像是要把粘液都舔掉一样抚摸着私处的表面。
*__tsuki_read_159
[eval exp="global.QReader.arm()"]
[p page="尤希的私处上附着了粘液。我用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6104.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 160)']
[cm]
「哈……哈，哈啊……嗯，哈……」
*__tsuki_read_160
[eval exp="global.QReader.arm()"]
[p page="「哈……哈，哈啊……嗯，哈…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6105.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 161)']
[cm]
「啊啊……哈，呼唔……嗯，嗯嗯……唔……嗯」
*__tsuki_read_161
[eval exp="global.QReader.arm()"]
[p page="「啊啊……哈，呼唔……嗯，嗯"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6106.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 162)']
[cm]
「哈，啊，啊啊……嗯，哈……呼唔……」
*__tsuki_read_162
[eval exp="global.QReader.arm()"]
[p page="「哈，啊，啊啊……嗯，哈……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 163)']
[cm]
　我试着研究了一下尤希的那里能不能插进去。
*__tsuki_read_163
[eval exp="global.QReader.arm()"]
[p page="我试着研究了一下尤希的那里能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 164)']
[cm]
　她的私处很粘滑……
*__tsuki_read_164
[eval exp="global.QReader.arm()"]
[p page="她的私处很粘滑……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 165)']
[cm]
　似乎能插进去，所以之后是不是让我的那个好好地插进去就可以了。
*__tsuki_read_165
[eval exp="global.QReader.arm()"]
[p page="似乎能插进去，所以之后是不是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 166)']
[cm]
　虽然我知道会很疼，如果可以的话还是没有疼疼比较好。我把唾液较多地涂在了尤希的私处。
*__tsuki_read_166
[eval exp="global.QReader.arm()"]
[p page="虽然我知道会很疼，如果可以的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0953.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 167)']
[cm]
「尤希」
*__tsuki_read_167
[eval exp="global.QReader.arm()"]
[p page="「尤希」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6107.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 168)']
[cm]
「在……」
*__tsuki_read_168
[eval exp="global.QReader.arm()"]
[p page="「在……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0954.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 169)']
[cm]
「我现在想要试着进入尤希的那里了」
*__tsuki_read_169
[eval exp="global.QReader.arm()"]
[p page="「我现在想要试着进入尤希的那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6108.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 170)']
[cm]
「好的……稍微有点害怕」
*__tsuki_read_170
[eval exp="global.QReader.arm()"]
[p page="「好的……稍微有点害怕」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0955.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 171)']
[cm]
「有种像是速度竞赛的感觉，所以尽量快点挑战吧」
*__tsuki_read_171
[eval exp="global.QReader.arm()"]
[p page="「有种像是速度竞赛的感觉，所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6109.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 172)']
[cm]
「是这样吗……？我明白了，那就交给你了」
*__tsuki_read_172
[eval exp="global.QReader.arm()"]
[p page="「是这样吗……？我明白了，那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0956.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 173)']
[cm]
「那个，从姿势上来考虑的话，能不能躺……下啊？位置上」
*__tsuki_read_173
[eval exp="global.QReader.arm()"]
[p page="「那个，从姿势上来考虑的话，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6110.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 174)']
[cm]
「好的……话说，能不能问一个很重要的事？」
*__tsuki_read_174
[eval exp="global.QReader.arm()"]
[p page="「好的……话说，能不能问一个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0957.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 175)']
[cm]
「嗯，好啊，什么事？」
*__tsuki_read_175
[eval exp="global.QReader.arm()"]
[p page="「嗯，好啊，什么事？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6111.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 176)']
[cm]
「变大了吗？」
*__tsuki_read_176
[eval exp="global.QReader.arm()"]
[p page="「变大了吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0958.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 177)']
[cm]
「完全没有……」
*__tsuki_read_177
[eval exp="global.QReader.arm()"]
[p page="「完全没有……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6112.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 178)']
[cm]
「是吗……」
*__tsuki_read_178
[eval exp="global.QReader.arm()"]
[p page="「是吗……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0959.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 179)']
[cm]
「但是其他人都可以硬起来，一定会有什么办法的」
*__tsuki_read_179
[eval exp="global.QReader.arm()"]
[p page="「但是其他人都可以硬起来，一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6113.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 180)']
[cm]
「是这回事吗？」
*__tsuki_read_180
[eval exp="global.QReader.arm()"]
[p page="「是这回事吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 181)']
[cm]
　硬不起来会很麻烦。我让尤希平躺在床上……
*__tsuki_read_181
[eval exp="global.QReader.arm()"]
[p page="硬不起来会很麻烦。我让尤希平"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6114.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 182)']
[cm]
「啊，那么必须要脱掉衣服……」
*__tsuki_read_182
[eval exp="global.QReader.arm()"]
[p page="「啊，那么必须要脱掉衣服……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0960.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 183)']
[cm]
「啊，是啊。我也要脱掉……啊，但是能不能不全脱」
*__tsuki_read_183
[eval exp="global.QReader.arm()"]
[p page="「啊，是啊。我也要脱掉……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 184)']
[cm]
　我掀起裙子抓起内裤——
*__tsuki_read_184
[eval exp="global.QReader.arm()"]
[p page="我掀起裙子抓起内裤——"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0961.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 185)']
[cm]
「…………」
*__tsuki_read_185
[eval exp="global.QReader.arm()"]
[p page="「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6115.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 186)']
[cm]
「怎么了？」
*__tsuki_read_186
[eval exp="global.QReader.arm()"]
[p page="「怎么了？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0962.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 187)']
[cm]
「啊，不，因为我穿的是女性内衣，所以在想尤希会不会感觉很恶心」
*__tsuki_read_187
[eval exp="global.QReader.arm()"]
[p page="「啊，不，因为我穿的是女性内"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6116.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 188)']
[cm]
「没关系的。请脱下来吧」
*__tsuki_read_188
[eval exp="global.QReader.arm()"]
[p page="「没关系的。请脱下来吧」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0963.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 189)']
[cm]
「唔，唔嗯」
*__tsuki_read_189
[eval exp="global.QReader.arm()"]
[p page="「唔，唔嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 190)']
[cm]
　我把女性内衣脱到膝盖处，然后掀起了裙子。
*__tsuki_read_190
[eval exp="global.QReader.arm()"]
[p page="我把女性内衣脱到膝盖处，然后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 191)']
[cm]
　尤希凝神地看着我这副样子，还认真地盯着我的那个。
*__tsuki_read_191
[eval exp="global.QReader.arm()"]
[p page="尤希凝神地看着我这副样子，还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6117.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 192)']
[cm]
「哈啊……看着是个女性，却有个那个，真是不可思议」
*__tsuki_read_192
[eval exp="global.QReader.arm()"]
[p page="「哈啊……看着是个女性，却有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0964.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 193)']
[cm]
「这个……好害羞啊……」
*__tsuki_read_193
[eval exp="global.QReader.arm()"]
[p page="「这个……好害羞啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6118.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 194)']
[cm]
「那个的样子就在我眼前发生了改变……话说这个，和最初相比是不是更硬了？」
*__tsuki_read_194
[eval exp="global.QReader.arm()"]
[p page="「那个的样子就在我眼前发生了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0965.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 195)']
[cm]
「这是为什么……被你盯着看的话就会变大……抱歉」
*__tsuki_read_195
[eval exp="global.QReader.arm()"]
[p page="「这是为什么……被你盯着看的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6119.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 196)']
[cm]
「难道说被我盯着看就会兴奋起来？」
*__tsuki_read_196
[eval exp="global.QReader.arm()"]
[p page="「难道说被我盯着看就会兴奋起"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 197)']
[cm]
　说不定是这样，但是无论如何我都不想认同。感觉像是承认了自己是个变态。
*__tsuki_read_197
[eval exp="global.QReader.arm()"]
[p page="说不定是这样，但是无论如何我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6120.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 198)']
[cm]
「让我说下感想会比较好吗？」
*__tsuki_read_198
[eval exp="global.QReader.arm()"]
[p page="「让我说下感想会比较好吗？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0966.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 199)']
[cm]
「这个千万不要……」
*__tsuki_read_199
[eval exp="global.QReader.arm()"]
[p page="「这个千万不要……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 200)']
[cm]
　我把自己的那个顶到了尤希尔的私处入口，速战速决会比较好。
*__tsuki_read_200
[eval exp="global.QReader.arm()"]
[p page="我把自己的那个顶到了尤希尔的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_10:$02"]])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj12a.png"], "render" => true]], [%["fade" => "rule:500:wipe_10:$02"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj12a.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], true)']
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0967.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 201)']
[cm]
「那么，我上了」
*__tsuki_read_201
[eval exp="global.QReader.arm()"]
[p page="「那么，我上了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6121.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 202)']
[cm]
「好的……拜托你了」
*__tsuki_read_202
[eval exp="global.QReader.arm()"]
[p page="「好的……拜托你了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 203)']
[cm]
　我们两人都盯着结合处露出了不安的表情。
*__tsuki_read_203
[eval exp="global.QReader.arm()"]
[p page="我们两人都盯着结合处露出了不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 204)']
[cm]
　到底是第一次，能不能顺利插进去啊。但是其他人都行，我也有想和尤希做到最后的想法。
*__tsuki_read_204
[eval exp="global.QReader.arm()"]
[p page="到底是第一次，能不能顺利插进"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 205)']
[cm]
　虽然不能说这是恋人的证明，但可以肯定这是增进两人关系的形式之一。
*__tsuki_read_205
[eval exp="global.QReader.arm()"]
[p page="虽然不能说这是恋人的证明，但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 206)']
[cm]
　我祈祷着自己的那个直到最后都能保持坚硬，然后开始向尤希尔的中心方向插入。
*__tsuki_read_206
[eval exp="global.QReader.arm()"]
[p page="我祈祷着自己的那个直到最后都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj12b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj12b.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "true"]], true)']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6122.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 207)']
[cm]
「嗯……！」
*__tsuki_read_207
[eval exp="global.QReader.arm()"]
[p page="「嗯……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 208)']
[cm]
　我的那个像是嵌入了其中，果然不是这么简单能插进去的。
*__tsuki_read_208
[eval exp="global.QReader.arm()"]
[p page="我的那个像是嵌入了其中，果然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 209)']
[cm]
　我即使使劲用腰向前顶也插不进去。我感觉是那个的位置不好，所以用手调整了那个所在的地方。
*__tsuki_read_209
[eval exp="global.QReader.arm()"]
[p page="我即使使劲用腰向前顶也插不进"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6123.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 210)']
[cm]
「嗯库……！嗯……哈……！」
*__tsuki_read_210
[eval exp="global.QReader.arm()"]
[p page="「嗯库……！嗯……哈……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 211)']
[cm]
　插不进去……我想位置没有问题，果然不应该在开始插入之前在别的地方浪费时间吗。
*__tsuki_read_211
[eval exp="global.QReader.arm()"]
[p page="插不进去……我想位置没有问题"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6124.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 212)']
[cm]
「请，请不要太客气……？」
*__tsuki_read_212
[eval exp="global.QReader.arm()"]
[p page="「请，请不要太客气……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0968.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 213)']
[cm]
「唔嗯……我虽然很想前进，但是插不进去……」
*__tsuki_read_213
[eval exp="global.QReader.arm()"]
[p page="「唔嗯……我虽然很想前进，但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 214)']
[cm]
　而且还正中了我所担心的事……我那个的硬度开始降低了……这样就更插不进去了。
*__tsuki_read_214
[eval exp="global.QReader.arm()"]
[p page="而且还正中了我所担心的事……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0969.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 215)']
[cm]
「尤希抱歉……」
*__tsuki_read_215
[eval exp="global.QReader.arm()"]
[p page="「尤希抱歉……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6125.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 216)']
[cm]
「什，什么……？」
*__tsuki_read_216
[eval exp="global.QReader.arm()"]
[p page="「什，什么……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0970.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 217)']
[cm]
「果然把刚才的……感想告诉我好吗」
*__tsuki_read_217
[eval exp="global.QReader.arm()"]
[p page="「果然把刚才的……感想告诉我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6126.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 218)']
[cm]
「感想？」
*__tsuki_read_218
[eval exp="global.QReader.arm()"]
[p page="「感想？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0971.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 219)']
[cm]
「那个……看了我的那个的感想」
*__tsuki_read_219
[eval exp="global.QReader.arm()"]
[p page="「那个……看了我的那个的感想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6127.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 220)']
[cm]
「还很小的时候不怎么能看得清，但是变大之后感觉很平滑很可爱」
*__tsuki_read_220
[eval exp="global.QReader.arm()"]
[p page="「还很小的时候不怎么能看得清"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 221)']
[cm]
　为什么这样被说能变大啊……但是这样似乎就能继续下去了。
*__tsuki_read_221
[eval exp="global.QReader.arm()"]
[p page="为什么这样被说能变大啊……但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0972.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 222)']
[cm]
「嗯……！」
*__tsuki_read_222
[eval exp="global.QReader.arm()"]
[p page="「嗯……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6128.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 223)']
[cm]
「呼……」
*__tsuki_read_223
[eval exp="global.QReader.arm()"]
[p page="「呼……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 224)']
[cm]
　我那个的前端稍微陷进去了一点……但是只要最初能进去一点，就有全部都插进去的可能。
*__tsuki_read_224
[eval exp="global.QReader.arm()"]
[p page="我那个的前端稍微陷进去了一点"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0973.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 225)']
[cm]
「哎……！」
*__tsuki_read_225
[eval exp="global.QReader.arm()"]
[p page="「哎……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 226)']
[cm]
　我用上手使劲往里塞，一边用拇指使劲往深处推进，一边用腰往前顶。
*__tsuki_read_226
[eval exp="global.QReader.arm()"]
[p page="我用上手使劲往里塞，一边用拇"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6129.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 227)']
[cm]
「嗯咕……！」
*__tsuki_read_227
[eval exp="global.QReader.arm()"]
[p page="「嗯咕……！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 228)']
[cm]
　刚，刚才很明显是表示很疼的声音……我一听到尤希那感觉很疼的叫声，那个就会……失去硬度……
*__tsuki_read_228
[eval exp="global.QReader.arm()"]
[p page="刚，刚才很明显是表示很疼的声"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6130.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 229)']
[cm]
「嗯咕咕……库……嗯？嗯嗯……？」
*__tsuki_read_229
[eval exp="global.QReader.arm()"]
[p page="「嗯咕咕……库……嗯？嗯嗯…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6131.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 230)']
[cm]
「感、感觉、感觉身体里面……嘛嘛，我已经做好觉悟了……」
*__tsuki_read_230
[eval exp="global.QReader.arm()"]
[p page="「感、感觉、感觉身体里面……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0974.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 231)']
[cm]
「抱，抱歉……马上就会结束……」
*__tsuki_read_231
[eval exp="global.QReader.arm()"]
[p page="「抱，抱歉……马上就会结束…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 232)']
[cm]
　虽然这么说，但是我没有自信。能不能马上结束……还有能不能保持硬度我都不知道。
*__tsuki_read_232
[eval exp="global.QReader.arm()"]
[p page="虽然这么说，但是我没有自信。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6132.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 233)']
[cm]
「嗯，嗯唔，嗯咕咕咕……嗯库……嗒，啊咕咕啊咕啊啊啊……！」
*__tsuki_read_233
[eval exp="global.QReader.arm()"]
[p page="「嗯，嗯唔，嗯咕咕咕……嗯库"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6133.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 234)']
[cm]
「好，好好，好疼的说啊……嗒，嗒嗒……啊啊啊啊啊……」
*__tsuki_read_234
[eval exp="global.QReader.arm()"]
[p page="「好，好好，好疼的说啊……嗒"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 235)']
[cm]
　的说都出来了……无法保持理性是不是说明相当的疼啊……。
*__tsuki_read_235
[eval exp="global.QReader.arm()"]
[p page="的说都出来了……无法保持理性"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 236)']
[cm]
　我的那个虽然有了肉裂开的触感，但奇怪的是完全没有继续插入的迹象，是这么回事吗。
*__tsuki_read_236
[eval exp="global.QReader.arm()"]
[p page="我的那个虽然有了肉裂开的触感"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0975.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 237)']
[cm]
「抱歉我要一口气插进去……！咿呀……！」
*__tsuki_read_237
[eval exp="global.QReader.arm()"]
[p page="「抱歉我要一口气插进去……！"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6134.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 238)']
[cm]
「啊，感觉还有点不行……啊唔！啊咕咕……嗯，嗯咕……啊唔唔……！」
*__tsuki_read_238
[eval exp="global.QReader.arm()"]
[p page="「啊，感觉还有点不行……啊唔"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj12c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj12c.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "true"]], true)']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6135.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 239)']
[cm]
「好疼……啊，啊啊……好疼，疼疼……有点，有点不行了……好疼，好疼的说！」
*__tsuki_read_239
[eval exp="global.QReader.arm()"]
[p page="「好疼……啊，啊啊……好疼，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["vol" => "1"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6136.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 240)']
[cm]
「好疼，好疼疼……好疼啊啊啊……！不行，不行的说……这样不行……好疼，好疼疼疼疼……！」
*__tsuki_read_240
[eval exp="global.QReader.arm()"]
[p page="「好疼，好疼疼……好疼啊啊啊"]
[eval exp="global.QReader.after()"]
[font size="29"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE058", "storage" => "data9/効果音/se058.ogg"]], %["name" => "se02", "props" => %["file" => "SE059", "storage" => "data9/効果音/se059.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "effect/フラッシュ", "time" => "200"], "render" => false]], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "29:29"]], true)']
[eval exp="global.QFx.playFlash()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0976.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 241)']
[cm]
「哎呀！」
*__tsuki_read_241
[eval exp="global.QReader.arm()"]
[p page="「哎呀！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => true]], [])']
[eval exp='global.QImages.update(4, %["file" => "none"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[font size="48"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "@abmp:d1a6d14983b67adda173010a"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "48:48"]], true)']
[eval exp='global.QImages.update(4, %["file" => "@abmp:d1a6d14983b67adda173010a"])']
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6137.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 242)']
[cm]
「啊啊！」
*__tsuki_read_242
[eval exp="global.QReader.arm()"]
[p page="「啊啊！」"]
[eval exp="global.QReader.after()"]
[font size="24"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["vol" => "100"]], %["name" => "se01", "props" => %["file" => "SE208", "storage" => "data5/効果音/se208.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "none"], "render" => true]], [])']
[eval exp='global.QReader.applyMessage([%["fontsize" => "24:24"]], true)']
[eval exp='global.QImages.update(4, %["file" => "none"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 243)']
[cm]
　尤希的手以高速飞奔而来，抓住了我的胸口。
*__tsuki_read_243
[eval exp="global.QReader.arm()"]
[p page="尤希的手以高速飞奔而来，抓住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6138.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 244)']
[cm]
「啊，啊啊，啊啊啊啊啊……咦，咦咦咦咦……」
*__tsuki_read_244
[eval exp="global.QReader.arm()"]
[p page="「啊，啊啊，啊啊啊啊啊……咦"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6139.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 245)']
[cm]
「不行……不行了……对不起，今天就到这吧……」
*__tsuki_read_245
[eval exp="global.QReader.arm()"]
[p page="「不行……不行了……对不起，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0977.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 246)']
[cm]
「唔，唔嗯……总之我这边似乎也不行……那个硬不起来……而且尤希好可怜」
*__tsuki_read_246
[eval exp="global.QReader.arm()"]
[p page="「唔，唔嗯……总之我这边似乎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "se01", "props" => %["file" => "SE821", "storage" => "data9/効果音/se821.ogg"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 247)']
[cm]
　听到尤希最后的悲鸣后，我的那个完全泄气了。
*__tsuki_read_247
[eval exp="global.QReader.arm()"]
[p page="听到尤希最后的悲鸣后，我的那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/ufj12d.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/ufj12d.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[msgshow]
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "true"]], true)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QReader.unit("本編/u10_01c", 248)']
[cm]
　尤希也累地精疲力竭了，看来用了不少力气。
*__tsuki_read_248
[eval exp="global.QReader.arm()"]
[p page="尤希也累地精疲力竭了，看来用"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6140.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 249)']
[cm]
「唔，唔唔……插的这么困难……究竟是哪里出了问题……？」
*__tsuki_read_249
[eval exp="global.QReader.arm()"]
[p page="「唔，唔唔……插的这么困难…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0978.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 250)']
[cm]
「可能是事前准备做的不够……我下次也会试着调查一下……说不定是哪里弄错了」
*__tsuki_read_250
[eval exp="global.QReader.arm()"]
[p page="「可能是事前准备做的不够……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6141.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 251)']
[cm]
「唔唔，还是很疼的说……像是要撕开身体一样……」
*__tsuki_read_251
[eval exp="global.QReader.arm()"]
[p page="「唔唔，还是很疼的说……像是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0979.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 252)']
[cm]
「唔嗯，的确是撕开了」
*__tsuki_read_252
[eval exp="global.QReader.arm()"]
[p page="「唔嗯，的确是撕开了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6142.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 253)']
[cm]
「我以为血都流出来了……」
*__tsuki_read_253
[eval exp="global.QReader.arm()"]
[p page="「我以为血都流出来了……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0980.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 254)']
[cm]
「唔嗯，似乎是流血了」
*__tsuki_read_254
[eval exp="global.QReader.arm()"]
[p page="「唔嗯，似乎是流血了」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6143.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 255)']
[cm]
「唔唔……我们两人的爱明明是那么深厚……好不甘心的说……」
*__tsuki_read_255
[eval exp="global.QReader.arm()"]
[p page="「唔唔……我们两人的爱明明是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 256)']
[cm]
　尤希陷入了自责之中……有什么能给她打打气就好了。
*__tsuki_read_256
[eval exp="global.QReader.arm()"]
[p page="尤希陷入了自责之中……有什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 257)']
[cm]
　我用手温柔地抚摸着她的脸颊，之后考虑了一下能让她高兴起来的话语。
*__tsuki_read_257
[eval exp="global.QReader.arm()"]
[p page="我用手温柔地抚摸着她的脸颊，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0981.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 258)']
[cm]
「说不定是因为尤希比其他人更紧。你看，因为身体很纤细」
*__tsuki_read_258
[eval exp="global.QReader.arm()"]
[p page="「说不定是因为尤希比其他人更"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6144.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 259)']
[cm]
「原来如此」
*__tsuki_read_259
[eval exp="global.QReader.arm()"]
[p page="「原来如此」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp='global.QReader.unit("本編/u10_01c", 260)']
[cm]
　究竟有没有这回事我也不知道，总之这样尤希就能释然了
*__tsuki_read_260
[eval exp="global.QReader.arm()"]
[p page="究竟有没有这回事我也不知道，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "尤希尔", "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_ufj6145.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 261)']
[cm]
「还有，可能还因为游星的那个太大……」
*__tsuki_read_261
[eval exp="global.QReader.arm()"]
[p page="「还有，可能还因为游星的那个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFaces.refresh([], "小仓朝日＠大藏游星", "avg")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_yuu0982.ogg")']
[eval exp='global.QReader.unit("本編/u10_01c", 262)']
[cm]
「没有这回事」
*__tsuki_read_262
[eval exp="global.QReader.arm()"]
[p page="「没有这回事」"]
[eval exp="global.QReader.after()"]
[qlie tag="savefilter" arg="0"]
[eval exp='global.QAudio.refresh("avg", [%["name" => "music01", "props" => %["file" => "none"]], %["name" => "se01", "props" => %["file" => "none"]], %["name" => "se02", "props" => %["file" => "none"]]])']
[eval exp='global.QFx.prepareUnit("avg", [], [])']
[eval exp='global.QReader.applyMessage([%["show" => "false"]], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "false", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "@abmp:1be2e8efa5133184d067155f", "pri" => "900", "rep0" => "dpng_fixed/data2/画像/bg/ec02.png"], "render" => true]], [%["fade" => "cut"]])']
[eval exp='global.QImages.update(4, %["show" => "false", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "@abmp:1be2e8efa5133184d067155f", "pri" => "900", "rep0" => "dpng_fixed/data2/画像/bg/ec02.png"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "true"], "render" => true]], [%["fade" => "cut", "wait" => "click:2000"]])']
[eval exp='global.QCleanup.refresh("avg", ["シャッターエンド"], false)']
[eval exp='global.QImages.update(4, %["show" => "true"])']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["clear" => "def"], "render" => false], %["kind" => "image", "id" => 2, "props" => %["clear" => "def"], "render" => false], %["kind" => "image", "id" => 3, "props" => %["clear" => "def"], "render" => false], %["kind" => "image", "id" => 4, "props" => %["clear" => "def"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["clear" => "def", "storage" => ""], "render" => false], %["kind" => "actor", "id" => 2, "props" => %["clear" => "def", "storage" => ""], "render" => false], %["kind" => "actor", "id" => 3, "props" => %["clear" => "def", "storage" => ""], "render" => false], %["kind" => "actor", "id" => 4, "props" => %["clear" => "def", "storage" => ""], "render" => false], %["kind" => "actor", "id" => 5, "props" => %["clear" => "def", "storage" => ""], "render" => false], %["kind" => "actor", "id" => 6, "props" => %["clear" => "def", "storage" => ""], "render" => false], %["kind" => "actor", "id" => 7, "props" => %["clear" => "def", "storage" => ""], "render" => false]], [%["fade" => "catch"]])']
[eval exp='global.QCleanup.refresh("avg", ["シャッターエンド2"], false)']
[eval exp='global.QFaces.refresh([], "", "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=&global.QFx.unitWaitCanSkip]
[endif]
[eval exp='global.QChapter.leave("avg")']
[eval exp='global.QRoutes.advance("本編/u10_01c")']
[s]
