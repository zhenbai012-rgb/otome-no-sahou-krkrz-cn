; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"送到爱巢的鼓励信\"|\"11月中旬\""]
[eval exp='global.SceneName = "送到爱巢的鼓励信"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/y11_05a.ks" target="*MAIN"]
[endif]
[endif]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[stopse buf="3"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg30h.png"]
[cm]
洗完澡出来后，为了不着凉，很早就睡了。这里的夜晚比樱公馆更冷，我们两个人在被子里紧紧依偎在一起。
[p page="洗完澡出来后，为了不着凉，很"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_bl.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min10a.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[playse buf=0 storage="data1/ボイス/v_min6697.ogg"]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「明天开始就要工作了。小游，一起加油吧。我会早起做便当给你的」
[p page="【柳之濑凑】「明天开始就要工"]
[msgshow]
[playse buf=0 storage="data14/ボイス/v_yuu1489.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也一起做。既然是两个人住一起，家务也全部分摊吧」
[p page="【大藏游星】「我也一起做。既"]
[playse buf=0 storage="data1/ボイス/v_min6698.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「虽然你这么说了……小游估计会在我迷迷糊糊的时候全部都解决掉的」
[p page="【柳之濑凑】「虽然你这么说了"]
[playse buf=0 storage="data14/ボイス/v_yuu1490.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「公馆的生活习惯已经依附在身上了啊。扫除、洗衣、购物、做饭一直都在脑海中」
[p page="【大藏游星】「公馆的生活习惯"]
[playse buf=0 storage="data1/ボイス/v_min6699.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呵呵……小游曾是超级正宗的女仆啊。七爱和我两个人在一起时也说过很佩服你」名波小姐在我面前是那种态度，从来没有给过好脸色……虽然也许是凑为了照顾我的心情，但这种夸奖真的让我很高兴。说到公馆的话题，凑略带歉意。现在这时候，也可以理解她如此这般的理由。
[p page="【柳之濑凑】「呵呵……小游曾"]
[playse buf=0 storage="data1/ボイス/v_min6700.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「把你牵扯进来真的很抱歉……小游，本来可以和大家一起继续学习的」
[p page="【柳之濑凑】「把你牵扯进来真"]
[playse buf=0 storage="data14/ボイス/v_yuu1491.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不。我一点都不后悔，将来也不会后悔」我摸着凑的头说着，总是坚强的她现在显露出孩子般的不安。
[p page="【大藏游星】「不。我一点都不"]
[playse buf=0 storage="data14/ボイス/v_yuu1492.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「工作，尽全力努力吧。虽然会很困难，一起加油吧」
[p page="【大藏游星】「工作，尽全力努"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min10b.png"]
[playse buf=0 storage="data1/ボイス/v_min6701.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……小游。谢谢」借助大藏的力量，也有几个更好的赚钱的办法……但是，现在需要的，我和凑两人能自食其力。
[p page="【柳之濑凑】「……小游。谢谢"]
[playse buf=0 storage="data14/ボイス/v_yuu1493.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我……就算房间这么小，我也很高兴能有自己的城堡」
[p page="【大藏游星】「我……就算房间"]
[playse buf=0 storage="data14/ボイス/v_yuu1494.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「受益于曾经的优越环境，我有些太过安逸了。作为男人要给予凑幸福，但现在还不是能挺胸说这句话的状态」
[p page="【大藏游星】「受益于曾经的优"]
[playse buf=0 storage="data14/ボイス/v_yuu1495.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「像这样的二人生活，也多亏了露娜大人的援助……而不是我的力量。所以要偿还从她那得到的资金，除此之外还得有结余」
[p page="【大藏游星】「像这样的二人生"]
[playse buf=0 storage="data1/ボイス/v_min6702.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「就这样还要攒钱啊……两个人的工资加起来都没这么多哦？」
[p page="【柳之濑凑】「就这样还要攒钱"]
[playse buf=0 storage="data14/ボイス/v_yuu1496.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我并不是说要勉强度日。这个城镇的人对我们很亲切，我希望能不依赖他们而独立生活」
[p page="【大藏游星】「我并不是说要勉"]
[playse buf=0 storage="data1/ボイス/v_min6703.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……我也这么想。即便小镇的人们再怎么敬慕父亲，我们也不能一直依赖着他们啊」
[p page="【柳之濑凑】「嗯……我也这么"]
[playse buf=0 storage="data14/ボイス/v_yuu1497.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「总有一天不得不独立的。虽然毕业前已经不能继续学习服装了，但将来也会有机会的」
[p page="【大藏游星】「总有一天不得不"]
[playse buf=0 storage="data14/ボイス/v_yuu1498.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……不管是怎样的形式，让我下决心离开庇护的生活，都是凑的功劳。谢谢你」
[p page="【大藏游星】「……不管是怎样"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min10c.png"]
[cm]
我一直都说着感谢的话语……一句句积累起来，不安感随之慢慢退去了。泪水划过凑的脸颊。她拭去眼角的泪水，从心底吐露着心声。
[p page="我一直都说着感谢的话语……一"]
[playse buf=0 storage="data1/ボイス/v_min6704.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……我才要谢谢你。不，光是谢谢还不够」
[p page="【柳之濑凑】「嗯……我才要谢"]
[playse buf=0 storage="data1/ボイス/v_min6705.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……我，会让小游幸福的。为了让你能够幸福，我会努力的」
[p page="【柳之濑凑】「……我，会让小"]
[playse buf=0 storage="data1/ボイス/v_min6706.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「虽然这时候说这话不太合适……但如果小游不幸福，就没有在一起的意义了」
[p page="【柳之濑凑】「虽然这时候说这"]
[playse buf=0 storage="data14/ボイス/v_yuu1499.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我只要凑在身边，就是幸福的了。无论发生什么，我都不会忘记这一点的」
[p page="【大藏游星】「我只要凑在身边"]
[playse buf=0 storage="data1/ボイス/v_min6707.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……嗯。我也只要有小游在我身边的话……呼啊……」
[p page="【柳之濑凑】「……嗯。我也只"]
[playse buf=0 storage="data14/ボイス/v_yuu1500.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊哈哈……我有些困了。晚安，凑」
[p page="【大藏游星】「啊哈哈……我有"]
[playse buf=0 storage="data1/ボイス/v_min6708.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「听了小游的话，好安心……看来能睡个好觉……」
[p page="【柳之濑凑】「听了小游的话，"]
[playse buf=0 storage="data1/ボイス/v_min6709.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……晚安……咝……」
[p page="【柳之濑凑】「……晚安……咝"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min10d.png"]
[cm]
凑闭上眼睛睡着了。我摸着她的头，近距离看着她睡着的脸庞。虽然哥哥和大藏家的人可能会说我太年轻才犯下这种错误，但我会和凑一起证明给他们看的。……说起来，最近都没有机会联络里想奈啊。看了一下手机，发现短信的提示灯在闪烁。
[p page="凑闭上眼睛睡着了。我摸着她的"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg21d.png"]
[cm]
拿起枕边的手机，在不吵醒凑的情况下打开了短信……结果一下子就跳出来超过了十条。其中的一个『听说哥哥离家出走了』为名的里想奈的短信……写了些什么事情，大概都能想象到。
[p page="拿起枕边的手机，在不吵醒凑的"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[playse buf=0 storage="data1/ボイス/v_res6001.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「离开露娜酱家是什么意思？连真实身份都暴露了，结果我被露娜酱各种刺耳的话冷嘲热讽，已经成了插针篓子了」
[p page="【大藏里想奈】「离开露娜酱家"]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[playse buf=0 storage="data1/ボイス/v_res6002.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「说起来，和哥哥一起做了针插。我这样已经完全做好了入学的准备了。结果这是什么意外的展开啊」
[p page="【大藏里想奈】「说起来，和哥"]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[playse buf=0 storage="data1/ボイス/v_res6003.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「和小凑成为恋人离开家什么的，怎么能瞒着我呢，哥哥你没有把我当成你妹妹吗？我的意思是你还有没有作为人的本性啊」
[p page="【大藏里想奈】「和小凑成为恋"]
[faceimg file="大蔵りそな/RES_F_0_0_09"]
[cm]
耳朵好疼……不如说，我对妹妹做的事完全不合情理。让她觉得我薄情到了让人吃惊的程度也是情有可原……明天给她打电话道歉吧。
[p page="耳朵好疼……不如说，我对妹妹"]
[playse buf=0 storage="data1/ボイス/v_res6004.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「但是听说你只是休学，我就放心了。如果是退学的话，就不能和哥哥进入同一所学校了」
[p page="【大藏里想奈】「但是听说你只"]
[faceimg file="大蔵りそな/RES_F_0_0_02"]
[playse buf=0 storage="data1/ボイス/v_res6005.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「虽然不知道我能帮上什么忙……但如果缺钱，我会寄过来。生活安定下来告一段落时，希望你能来见我一面」
[p page="【大藏里想奈】「虽然不知道我"]
[faceimg file="大蔵りそな/RES_F_0_0_10"]
[playse buf=0 storage="data1/ボイス/v_res6006.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「真的拜托了。不如说如果你私奔了，说实话我是无法接受的＼（｀Д′）／」
[p page="【大藏里想奈】「真的拜托了。"]
[faceimg file="大蔵りそな/RES_F_0_0_09"]
[cm]
顔文字无比愤怒……是啊，丢下里想奈一个人确实不太好。事已至此我还是不禁冷汗直流。
[p page="顔文字无比愤怒……是啊，丢下"]
[playse buf=0 storage="data1/ボイス/v_res6007.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏里想奈】[resetfont][r]「如果没事，请至少给我发一条短信吧，我差不多要厌烦一直守着手机的工作了。相信应该我的哥哥大人不是一个薄情之人」
[p page="【大藏里想奈】「如果没事，请"]
[faceimg file="大蔵りそな/RES_F_0_0_08"]
[cm]
只有这里用『哥哥大人』……我擦着自己的脸颊，开始回复。
[p page="只有这里用『哥哥大人』……我"]
[playse storage="data5/効果音/se649a.ogg" buf="1"]
[cm]
而在这个过程中，又收到了一条短信……来到这里事情太多来不及回复。这么看来，要马上睡下还不太容易啊……
[p page="而在这个过程中，又收到了一条"]
[stopse buf="1"]
[cm]
我给里想奈回完短信后，然后打开了露娜大人的短信。
[p page="我给里想奈回完短信后，然后打"]
[playse buf=0 storage="data1/ボイス/v_lun6581.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「喂，安全到达的话联系下我啊。我借给你的20万，可是要追债到你们连本带利都还清为止的啊」
[p page="【樱小路露娜】「喂，安全到达"]
[faceimg file="ルナ/LUN_F_2_2_08"]
[cm]
居然不是作为工资发给我们的啊……嗯，露娜大人也确实如此。……当然不是，我希望这是露娜她的一片善意。但是现在，只能写『我们会还的』回信而已了。接下来是尤希尔大人。
[p page="居然不是作为工资发给我们的啊"]
[playse buf=0 storage="data1/ボイス/v_ufj6468.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「朝日，凑，最近怎么样？我还是一如既往的美丽哦。我觉得，你们一定要一直保持着美丽的心啊──美希尔」
[p page="【尤希尔】「朝日，凑，最近怎"]
[faceimg file="ユルシュール/UFJ_F_2_0_00"]
[cm]
……这是什么，总有种露娜大人搞恶作剧般的短信。只是从字面来看，大概是尤希尔口述，某人打上去的吧。非常感谢，尤希尔大人，也祝你健康，写了无伤大雅的文字后。然后是……瑞穗大人。
[p page="……这是什么，总有种露娜大人"]
[playse buf=0 storage="data1/ボイス/v_miz6069.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「拜启，最近还精神吗？我因为朝日不在了，就像失去了伴侣的鸳鸯那样萎靡不振」
[p page="【花之宫瑞穗】「拜启，最近还"]
[faceimg file="花之宮瑞穂/MIZ_F_2_0_03"]
[playse buf=0 storage="data1/ボイス/v_miz6070.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「我一直想着你的事情，唉声叹气到玻璃上画出了画。↓像这样」
[p page="【花之宫瑞穗】「我一直想着你"]
[faceimg file="花之宮瑞穂/MIZ_F_2_1_02"]
[cm]
瑞穗大人……在玻璃窗上用雾气画出了山水画，实在是太有才了。
[p page="瑞穗大人……在玻璃窗上用雾气"]
[playse buf=0 storage="data1/ボイス/v_miz6071.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「总想挑个时间休假去你们那里，朝日如果能回来的话也随时来吧。对了，就这周星期天也行。一起去原宿偶像商店吧？」
[p page="【花之宫瑞穗】「总想挑个时间"]
[faceimg file="花之宮瑞穂/MIZ_F_2_1_00"]
[playse buf=0 storage="data1/ボイス/v_miz6072.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「虽、虽然你是男人，在我面前如果不女装的话我会为难的。还请见谅」
[p page="【花之宫瑞穗】「虽、虽然你是"]
[faceimg file="花之宮瑞穂/MIZ_F_2_1_03"]
[cm]
……如果只是这样，我回到东京的时候就穿女装吧。当然，最先还是要考虑凑的想法。还有许多其他人的来信……忍痛割爱略过也不太好，打开了众多女仆当中的名波小姐的一条。虽然有些害怕，但是不看更加让人不安……拜托不要写些什么过激的内容啊。
[p page="……如果只是这样，我回到东京"]
[playse buf=0 storage="data1/ボイス/v_nan6154.ogg"]
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「大藏游星，你知道关于蜘蛛丝的传说吗？」
[p page="【名波七爱】「大藏游星，你知"]
[faceimg file="名波七愛/NAN_F_0_0_06"]
[playse buf=0 storage="data1/ボイス/v_nan6155.ogg"]
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「我把你吊在那个上面，在你向上爬的途中用剪刀剪断。你就这样掉下悬崖去吧」
[p page="【名波七爱】「我把你吊在那个"]
[faceimg file="名波七愛/NAN_F_0_0_07"]
[quake time=180 timemode=ms hmax=16 vmax=16]
[playse storage="data5/効果音/se149.ogg" buf="1"]
[cm]
……也可能是我多虑了。但名波小姐可能凭女性的第六感察觉到了我和凑发展到了男女关系了……如此一想，这样的文字也是情有可原。但是这还没完，继续朝下滚动文字。然后出现的是……
[p page="……也可能是我多虑了。但名波"]
[playse buf=0 storage="data1/ボイス/v_nan6156.ogg"]
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「不要搞出孩子来啊，大小姐还年轻啊，和你不一样，是有未来的。因为大小姐的善良就做出半途而废的事情，我可是不会原谅你的」
[p page="【名波七爱】「不要搞出孩子来"]
[faceimg file="名波七愛/NAN_F_0_0_08"]
[quake time=180 timemode=ms hmax=16 vmax=16]
[playse storage="data5/効果音/se135.ogg" buf="1"]
[cm]
……虽然希望名波小姐能承认我们……从为凑考虑的这层而言，我觉得我和她的心情是一样的。虽然现在才理解略有些迟，名波小姐还是讨厌我……这也是没有办法的。这可能是有生以来最厉害的一次，我为如何回信而烦恼着。
[p page="……虽然希望名波小姐能承认我"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[stopse buf="1"]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[cm]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/y11_05a.ks" target="*MAIN"]
