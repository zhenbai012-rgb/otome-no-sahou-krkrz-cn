; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/c05_02e", 0)']
[scenetitle arg="\"印象中我有这样熬过夜吗？（漫画家地狱三泽的博客）\"|\"5月下旬\""]
[eval exp='global.SceneName = "印象中我有这样熬过夜吗？（漫画家地狱三泽的博客）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/c05_02e")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/c05_02e"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/c05_03a.ks" target="*MAIN"]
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
[eval exp='global.QReader.unit("本編/c05_02e", 0)']
[cm]
　从这里塞进去，因为胸部的接缝口需要鼓起来……（注：关于本章节标题，来自出自漫画家地狱三泽的博客「女に惚れさす名言集」惚れさせ235）
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="从这里塞进去，因为胸部的接缝"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 1)']
[cm]
　虽然觉得基本框架弄好之后会很简单，但是缝好的地方要解开，解开的地方要缝上，需要如此反复。有好多裙褶和花边，布料有多少都不够用。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="虽然觉得基本框架弄好之后会很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 2)']
[cm]
　原型能保留的地方已经没剩下多少了，这个比我想象中还要辛苦啊。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="原型能保留的地方已经没剩下多"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 3)']
[cm]
　稍微休息一下吧，在作业间隙稍事休息时，才察觉到自己已经很累了。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="稍微休息一下吧，在作业间隙稍"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 4)']
[cm]
　现在是几点了……哇，已经2点了。明天早上还要5点起床呢，只能睡三个小时了。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="现在是几点了……哇，已经2点"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 5)']
[cm]
　啊，但是家务不做真的好吗……毕竟是露娜大人亲自向那边传达的，也为了不给前辈们添麻烦，我还是不要去在意家务方面会比较好吧。
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="啊，但是家务不做真的好吗……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 6)']
[cm]
　但是，是不是第一天出席一下晨会，告知大家「我要专心做衣服」会比较好呢？
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="但是，是不是第一天出席一下晨"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 7)']
[cm]
　嗯，是啊。第一天还是要这么做的，那明天果然还是要5点起床。
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="嗯，是啊。第一天还是要这么做"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 8)']
[cm]
　虽然有点不舍，不过今天的制作就只好这样了。然后，当我看到眼前的半成品服装时忽然注意到了。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="虽然有点不舍，不过今天的制作"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 9)']
[cm]
　啊……这样的话瑞穗大人的人台就不能用了。虽然把衣服从人台上脱下很费功夫，但不这样她就没法上课了，所以必须把人台给她拿过去。
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="啊……这样的话瑞穗大人的人台"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 10)']
[cm]
　真是糟糕，这是个盲点啊。下次衣服再套上人台的时候，也必须得先恢复到现在的这个状态再开始，这也稍微有点辛苦啊。
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="真是糟糕，这是个盲点啊。下次"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 11)']
[cm]
　但是，我没有觉得很麻烦，岂止如此，我甚至无意中微笑起来。
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="但是，我没有觉得很麻烦，岂止"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 12)']
[cm]
　真高兴啊，距上次专心于制作衣服连疲劳都忘记了的经历已经过去多久了呢。就像是第一次服装设计图时那样，内心止不住地欢呼雀跃。
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="真高兴啊，距上次专心于制作衣"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 13)']
[cm]
　那一定是开始做想做的事的时候，谁都会有的高昂感，甚至能忘记睡觉的充实感。
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="那一定是开始做想做的事的时候"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 14)']
[cm]
　我并不是一定要做个版型师，但是，被这个世界所需要的喜悦，现在战胜了成为设计师的梦想。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="我并不是一定要做个版型师，但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 15)']
[cm]
　真是苦恼啊，明明必须马上整理好东西去睡觉，但却完全感觉不到睡意。
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="真是苦恼啊，明明必须马上整理"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/c05_02e", 16)']
[cm]
　虽然躺着床上，试图让自己的大脑变成一片空白，但是想要动手的欲望却一直停不下来。
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="虽然躺着床上，试图让自己的大"]
[eval exp="global.QReader.after()"]
[stopbgm]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "motion/僔儍僢僞ー廲", "rep0" => "bg/EC02"], "render" => false]], [%["fade" => "cut", "wait" => "click:2000"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/c05_03a.ks" target="*MAIN"]
