; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"真·成熟\"|\"11月中旬\""]
[eval exp='global.SceneName = "真·成熟"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/u11_04a.ks" target="*MAIN"]
[endif]
[endif]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[stopse buf="3"]
[qlie tag="savefilter" arg="1"]
[cm]
[playbgm storage="data1/音楽/bgm41.ogg"]
「只要她期望的是「热烈的」，那不能就这么结束了。
[p page="「只要她期望的是「热烈的」，"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj13a.png"]
[cm]
与其这么说，我自己也喜欢尤希的吻，想要她的吻。
[p page="与其这么说，我自己也喜欢尤希"]
[playse buf=0 storage="data11/ボイス/v_yuu1114.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……」
[p page="【大藏游星】「嗯……」"]
[playse buf=0 storage="data1/ボイス/v_ufj6146.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯」从自然轻触的吻，慢慢发展到舌头伸入尤希的嘴里面。
[p page="【尤希尔】「嗯」从自然轻触的"]
[playse buf=0 storage="data1/ボイス/v_ufj6147.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯嗯……」
[p page="【尤希尔】「嗯嗯……」"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj13b.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6148.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……咻……」
[p page="【尤希尔】「嗯……咻……」"]
[playse buf=0 storage="data1/ボイス/v_ufj6149.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……嗯嗯，呼……嗯姆……啾」
[p page="【尤希尔】「嗯……嗯嗯，呼…"]
[playse buf=0 storage="data1/ボイス/v_ufj6150.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯姆……呼呼，嗯，姆姆……嗯……」
[p page="【尤希尔】「嗯姆……呼呼，嗯"]
[playse buf=0 storage="data11/ボイス/v_yuu1115.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……」一边吻着一边在笑。尤希好像很开心。
[p page="【大藏游星】「嗯……」一边吻"]
[playse buf=0 storage="data11/ボイス/v_yuu1116.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……呼呼呼」
[p page="【大藏游星】「嗯……呼呼呼」"]
[playse buf=0 storage="data1/ボイス/v_ufj6151.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯呼呼呼……嗯呼，啾，波，波……」
[p page="【尤希尔】「嗯呼呼呼……嗯呼"]
[playse buf=0 storage="data11/ボイス/v_yuu1117.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈……嗯姆，哈，嗯姆……嗯啾……」
[p page="【大藏游星】「哈……嗯姆，哈"]
[playse buf=0 storage="data1/ボイス/v_ufj6152.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾，波，嗯，哈啊……嗯，嗯嗯……」放在我脸上的手，以怜爱的动作，如同挠痒一般抚摸着我。
[p page="【尤希尔】「啾，波，嗯，哈啊"]
[playse buf=0 storage="data11/ボイス/v_yuu1118.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，哈啊……嗯啾……哈，尤希，真的很喜欢接吻呢」
[p page="【大藏游星】「哈，哈啊……嗯"]
[playse buf=0 storage="data1/ボイス/v_ufj6153.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈……呼……你，不喜欢吗……？」
[p page="【尤希尔】「哈……呼……你，"]
[playse buf=0 storage="data11/ボイス/v_yuu1119.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不，最喜欢了。但是与尤希这么做的话，稍稍有点害怕」
[p page="【大藏游星】「不，最喜欢了。"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj13a.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6154.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「害怕？」
[p page="【尤希尔】「害怕？」"]
[playse buf=0 storage="data11/ボイス/v_yuu1120.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。想要一直像现在这样……一点一点堕落下去的感觉」
[p page="【大藏游星】「嗯。想要一直像"]
[playse buf=0 storage="data1/ボイス/v_ufj6155.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哼哼，能把那个认真的你变成我的俘虏，我可以认为我的爱情就是有这么强大吗？」
[p page="【尤希尔】「哼哼，能把那个认"]
[playse buf=0 storage="data11/ボイス/v_yuu1121.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「该说是天使呢，还是小恶魔一些好呢……」
[p page="【大藏游星】「该说是天使呢，"]
[playse buf=0 storage="data1/ボイス/v_ufj6156.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「因为我诱惑了你，所以是坏的一方。你是十分单纯的人哦」
[p page="【尤希尔】「因为我诱惑了你，"]
[playse buf=0 storage="data11/ボイス/v_yuu1122.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「单纯……」这是表扬的话？
[p page="【大藏游星】「单纯……」这是"]
[playse buf=0 storage="data1/ボイス/v_ufj6157.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「现在也是，你看……接吻之后就没有任何动静了……向我索求任何东西都是可以的哦？」尤希抓住我的手，放在了她的胸上。
[p page="【尤希尔】「现在也是，你看…"]
[playse buf=0 storage="data11/ボイス/v_yuu1123.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……」
[p page="【大藏游星】「啊……」"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj13c.png"]
尤希的丰满之物就在我的手中。而且因为是自上而下施加力道，所以手深深地陷了进去。虽然尤希很大胆……但这也是，嗯，我不够主动的问题也说不定。我也觉得老让女孩子主动不太好，因为我们是恋人，在被一方需求的时候另一方也要努力回应。因为我对恋爱也是第一次，隐隐约约也明白了些什么。
[p page="尤希的丰满之物就在我的手中。"]
[playse buf=0 storage="data11/ボイス/v_yuu1124.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯姆……」
[p page="【大藏游星】「嗯姆……」"]
[playse buf=0 storage="data1/ボイス/v_ufj6158.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯嗯嗯……哈姆……嗯」舌与舌再次纠缠，触碰到丰满之物的手也慢慢注入力量。
[p page="【尤希尔】「嗯嗯嗯……哈姆…"]
[playse buf=0 storage="data1/ボイス/v_ufj6159.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……嗯，嗯呼……啾……哈啊……」试着注入足够的力量用力地揉着尤希的胸。她的喘息越发激烈了。
[p page="【尤希尔】「嗯……嗯，嗯呼…"]
[playse buf=0 storage="data1/ボイス/v_ufj6160.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈……嗯呼……呼，哈啊……」
[p page="【尤希尔】「哈……嗯呼……呼"]
[playse buf=0 storage="data1/ボイス/v_ufj6161.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，呼……哈……嗯……啾……波……哈」如同画圆一般试着抓住整个胸部。因为尺寸有点大，与其说非常有触感……倒不如说手中的质感非常充满诱惑力。
[p page="【尤希尔】「嗯，呼……哈……"]
[playse buf=0 storage="data1/ボイス/v_ufj6162.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯姆，姆……啾，哈，啊姆……哈啊，波……」
[p page="【尤希尔】「嗯姆，姆……啾，"]
[playse buf=0 storage="data1/ボイス/v_ufj6163.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「波，波……啊姆，啾……嗯姆，哈……嗯，姆唔……嗯」
[p page="【尤希尔】「波，波……啊姆，"]
[playse buf=0 storage="data1/ボイス/v_ufj6164.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈啊……唔，更多……今天，我想更被需要……」
[p page="【尤希尔】「哈啊……唔，更多"]
[playse buf=0 storage="data11/ボイス/v_yuu1125.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……」咽了一下口水表示肯定之后，尤希的手如同倾注了所有的爱一般，环绕过我的头后用力抱住了。
[p page="【大藏游星】「嗯……」咽了一"]
[playse buf=0 storage="data1/ボイス/v_ufj6165.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈……嗯姆，哈啊……呼……嗯，姆姆……嗯」
[p page="【尤希尔】「哈……嗯姆，哈啊"]
[playse buf=0 storage="data1/ボイス/v_ufj6166.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「波……哈啊……啊，呼唔唔……嗯姆，啾……波，啾……」
[p page="【尤希尔】「波……哈啊……啊"]
[playse buf=0 storage="data1/ボイス/v_ufj6167.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯姆，波，哈，哈啊……波，波 波……嗯，吞咽……嗯姆」尤希兴奋的程度以很相当明显的等级增加着。舌头的动作越来越激烈，对我的手做出的反应也很巨大。姑且活用了前一次失败后的反省内容，也稍稍去学习了一下。归根结底是自学的，所以无法断言是正确的，曾找过女仆前辈谈过，也听了她们的经验之谈。因为立场是完全相反的，所以虽然用头脑揣摩过，但完全没用。还差点贪心过头把自己也搭进去。这里……上次，把对尤希的注意还不够的部分……我把没有触碰胸部的另一只手伸向了她的下半身。
[p page="【尤希尔】「嗯姆，波，哈，哈"]
[playse buf=0 storage="data1/ボイス/v_ufj6168.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯姆……！？」把手插入裙子里，伸向内裤。在那个布料上用两只手指来回按摩。
[p page="【尤希尔】「嗯姆……！？」把"]
[playse buf=0 storage="data1/ボイス/v_ufj6169.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯嗯……！哈，噗哈……那，那儿……！？」啊……动摇的很厉害。还是太早了吗……还是说她讨厌这样？
[p page="【尤希尔】「嗯嗯……！哈，噗"]
[playse buf=0 storage="data1/ボイス/v_ufj6170.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「太好了……能够对我的身体有兴趣……！」尤希的动摇来自更加根源的部分。
[p page="【尤希尔】「太好了……能够对"]
[playse buf=0 storage="data1/ボイス/v_ufj6171.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呜，呜呜……我还担心对我的身体没有反应呢，终于……！」
[p page="【尤希尔】「呜，呜呜……我还"]
[playse buf=0 storage="data11/ボイス/v_yuu1126.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个，对不起。但是真的，尤希太漂亮了，我难进入那种状态。我想以珍重的心情去对待哦？」
[p page="【大藏游星】「那个，对不起。"]
[playse buf=0 storage="data11/ボイス/v_yuu1127.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「也有自己本身的原因，比如这个打扮之类的……至少把假发拿掉会比较好吧」
[p page="【大藏游星】「也有自己本身的"]
[playse buf=0 storage="data1/ボイス/v_ufj6172.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是拿掉假发、却穿着女性衣物的样子，我也很不习惯」就是啊。
[p page="【尤希尔】「但是拿掉假发、却"]
[playse buf=0 storage="data1/ボイス/v_ufj6173.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那个，请吧。虽然有点害怕，但现在是比那个更重要的时候。请好好疼爱我的身体？」
[p page="【尤希尔】「那个，请吧。虽然"]
[playse buf=0 storage="data11/ボイス/v_yuu1128.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……」让拥有这么一流身材的女性产生「太好了，能对我的身体有兴趣」这种反应，我认识到了自己有很大的问题。但是有着更应优先要做的事，要把精神集中到那里……！我的手伸入了尤希的内裤里，手指插入了她的体内。
[p page="【大藏游星】「嗯……」让拥有"]
[playse buf=0 storage="data1/ボイス/v_ufj6174.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊咕……！？疼……！？」
[p page="【尤希尔】「啊咕……！？疼…"]
[playse buf=0 storage="data11/ボイス/v_yuu1129.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃」发出了如同悲鸣一般的声音。怎么了。
[p page="【大藏游星】「呃」发出了如同"]
[playse buf=0 storage="data11/ボイス/v_yuu1130.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「疼，疼吗？是应该会痛的呢，对不起！」
[p page="【大藏游星】「疼，疼吗？是应"]
[playse buf=0 storage="data1/ボイス/v_ufj6175.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不，没事，这种程度……只，只是，手指一口气进来，有点害怕自己最重要的东西会不会就这么没了……」啊啊，我是不是又搞砸了。明明女仆前辈犬塚说过「手指在里面动起来会比较舒服」。
[p page="【尤希尔】「不，没事，这种程"]
[playse buf=0 storage="data1/ボイス/v_ufj6176.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「请，请继续……如果是为了爱的话，没有任何问题……！」
[p page="【尤希尔】「请，请继续……如"]
[playse buf=0 storage="data11/ボイス/v_yuu1131.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，那么……」手指在尤希的体内开始动了起来，滋溜滋溜地上下起伏。
[p page="【大藏游星】「嗯，那么……」"]
[playse buf=0 storage="data1/ボイス/v_ufj6177.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯咕……太激烈……！对，对不起，请稍微再慢一点……」
[p page="【尤希尔】「嗯咕……太激烈…"]
[playse buf=0 storage="data11/ボイス/v_yuu1132.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「对、对不起！」对不起啊……因为女仆前辈上泷说过「虽然男性拘泥于抽插，但其实搅拌的动作会更有感觉呢」……她们一定是更高级的人士，对于第一次做这种事的尤希做出同样的举动，真是对不起……
[p page="【大藏游星】「对、对不起！」"]
[playse buf=0 storage="data1/ボイス/v_ufj6178.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但，但是……说不定有点习惯了……」
[p page="【尤希尔】「但，但是……说不"]
[playse buf=0 storage="data11/ボイス/v_yuu1133.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
[p page="【大藏游星】「诶？」"]
[playse buf=0 storage="data1/ボイス/v_ufj6179.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「请……继续，把手指放在里面……」尤希对我说出了鼓舞的话。我一边对自己的不中用感到羞愧，一边尽可能缓慢地在她体内做着波浪运动。
[p page="【尤希尔】「请……继续，把手"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj13d.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6180.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈……哈，呼……嗯，嗯咕……」
[p page="【尤希尔】「哈……哈，呼……"]
[playse buf=0 storage="data1/ボイス/v_ufj6181.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈啊……呼，嗯，嗯嗯……！嗯，好，好棒……一定……嗯，嗯唔唔唔唔……！」
[p page="【尤希尔】「哈啊……呼，嗯，"]
[playse buf=0 storage="data11/ボイス/v_yuu1134.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「没关系吗？疼的话不要勉强自己」
[p page="【大藏游星】「没关系吗？疼的"]
[playse buf=0 storage="data1/ボイス/v_ufj6182.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「没有问题……请再，继续……」
[p page="【尤希尔】「没有问题……请再"]
[playse buf=0 storage="data11/ボイス/v_yuu1135.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……如果感到不舒服了要说哦，如果弄错了还这么继续下去很不好……」
[p page="【大藏游星】「嗯……如果感到"]
[playse buf=0 storage="data1/ボイス/v_ufj6183.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不，不是的……因为跟上次进行的方式不一样……我想你是不是，还特意地去学习了一番呢……」
[p page="【尤希尔】「不，不是的……因"]
[playse buf=0 storage="data1/ボイス/v_ufj6184.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「为了能和我结合而努力的举动，让我很开心……所以疼痛什么的才感觉不到呢……」
[p page="【尤希尔】「为了能和我结合而"]
[playse buf=0 storage="data11/ボイス/v_yuu1136.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤希……」连这种事都注意到了啊。欢喜的心情不断涌现，想跟她再次好好地接一次吻。
[p page="【大藏游星】「尤希……」连这"]
[playse buf=0 storage="data1/ボイス/v_ufj6185.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯姆……嗯，呼……嗯嗯，嗯，嗯嗯嗯……嗯唔……」
[p page="【尤希尔】「嗯姆……嗯，呼…"]
[playse buf=0 storage="data1/ボイス/v_ufj6186.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，哈啊……嗯嗯……嗯！嗯，啊……现，现在的感觉有点舒服……嗯！」
[p page="【尤希尔】「嗯，哈啊……嗯嗯"]
[playse buf=0 storage="data1/ボイス/v_ufj6187.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯嗯……嗯！嗯，哈……啊，呼唔……嗯！嗯，嗯咕！」因为手指进入体内而一直绷紧着的尤希，渐渐地放松了下来。不仅这样，反而为了更加靠近我似的，紧紧地贴了上来。
[p page="【尤希尔】「嗯嗯……嗯！嗯，"]
[playse buf=0 storage="data1/ボイス/v_ufj6188.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，哈啊，呼……嗯，咕……嗯！」
[p page="【尤希尔】「哈，哈啊，呼……"]
[playse buf=0 storage="data1/ボイス/v_ufj6189.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔唔……嗯嗯！嗯，哈，呼啊……啊，啊啊，嗯，呀！」
[p page="【尤希尔】「唔唔……嗯嗯！嗯"]
[playse buf=0 storage="data1/ボイス/v_ufj6190.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，啊啊……唔唔……啊，那里……嗯！」
[p page="【尤希尔】「啊，啊啊……唔唔"]
[playse buf=0 storage="data11/ボイス/v_yuu1137.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「什么？又弄疼你了吗？」
[p page="【大藏游星】「什么？又弄疼你"]
[playse buf=0 storage="data1/ボイス/v_ufj6191.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不，不是的，正好相反……大概我的身体已经习惯了……」
[p page="【尤希尔】「不，不是的，正好"]
[playse buf=0 storage="data1/ボイス/v_ufj6192.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那个，请继续上次没做成的事……」
[p page="【尤希尔】「那个，请继续上次"]
[playse buf=0 storage="data11/ボイス/v_yuu1138.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯」如果尤希期望的话，那现在正是时候吧。我慢慢地把她推倒，让她的身体躺下。
[p page="【大藏游星】「嗯」如果尤希期"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj14a.png"]
[playse buf=0 storage="data11/ボイス/v_yuu1139.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么，趁着尤希的身体准备就绪的时候……」
[p page="【大藏游星】「那么，趁着尤希"]
[playse buf=0 storage="data1/ボイス/v_ufj6193.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是」虽然对采取跟上次一样的姿势有点不安，但由于没有更好的方案，眼下也就只能这么办了。因为犬塚说过，也有让尤希采用上体位，或是背入式什么的方法，但这才是最基本的姿势。我打算试着遵从她所说的，基础是最重要的。
[p page="【尤希尔】「是」虽然对采取跟"]
[playse buf=0 storage="data11/ボイス/v_yuu1140.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这次也没有什么好焦急的，如果无法忍受的话，请不要勉强自己」
[p page="【大藏游星】「这次也没有什么"]
[playse buf=0 storage="data1/ボイス/v_ufj6194.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是，我会这么做。一直坚信这之后我们会一直在一起，所以一点都不焦急」是的。因为哥哥给予了我们机会，这之后我们仍然还有时间。但是仍有一丝的不安。想把它消除掉的心情与爱情互相重叠，感情无止境的涌出。珍视和爱意互相重叠，深爱着尤希到无法自己。
[p page="【尤希尔】「是，我会这么做。"]
[playse buf=0 storage="data11/ボイス/v_yuu1141.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么，现在开始……」
[p page="【大藏游星】「那么，现在开始"]
[playse buf=0 storage="data1/ボイス/v_ufj6195.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是」手放在入口处，腰猛地一挺。
[p page="【尤希尔】「是」手放在入口处"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj14b.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6196.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯咕……！进，进来了……！」
[p page="【尤希尔】「嗯咕……！进，进"]
[playse buf=0 storage="data11/ボイス/v_yuu1142.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「知道我进来了吗？」
[p page="【大藏游星】「知道我进来了吗"]
[playse buf=0 storage="data1/ボイス/v_ufj6197.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「当然……感觉触碰到了……」
[p page="【尤希尔】「当然……感觉触碰"]
[playse buf=0 storage="data11/ボイス/v_yuu1143.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么，我想触碰到最里面」
[p page="【大藏游星】「那么，我想触碰"]
[playse buf=0 storage="data1/ボイス/v_ufj6198.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好，好的……嗯咕……嗯咕咕……！」在她体内不断挤压撕裂的感觉，与上次一样。但不知是不是我的错觉，进入的过程很顺畅。不是上次那种「这已经不行了」的感觉。腰不断向前挺进，蜜穴不断挤压撕开。尤希的表情变得非常苦闷。
[p page="【尤希尔】「好，好的……嗯咕"]
[playse buf=0 storage="data1/ボイス/v_ufj6199.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯咕，咕……！哈，嗯咕……怎、怎么样……？」
[p page="【尤希尔】「嗯咕，咕……！哈"]
[playse buf=0 storage="data11/ボイス/v_yuu1144.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「感觉不错……现在进入了一半」
[p page="【大藏游星】「感觉不错……现"]
[playse buf=0 storage="data1/ボイス/v_ufj6200.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「才一半……？那么还差一点呢……！」前端已近进入。这回换成我了，想要不顾一切地与尤希紧密结合在一起的心情非常强烈。尤希也已经做好了接受我进入的状态，狠下心往里推进了。
[p page="【尤希尔】「才一半……？那么"]
[playse buf=0 storage="data1/ボイス/v_ufj6201.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔咕……！嗯，库……啊，库……啊，啊，啊……」
[p page="【尤希尔】「唔咕……！嗯，库"]
[playse buf=0 storage="data1/ボイス/v_ufj6202.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，啊啊，啊……啊，啊啊……请，请，请进到我里面来……」
[p page="【尤希尔】「啊，啊啊，啊……"]
[playse buf=0 storage="data1/ボイス/v_ufj6203.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊啊……嗯，哈……啊，啊啊……疼……库……嗯唔唔唔唔！」
[p page="【尤希尔】「啊啊啊……嗯，哈"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj14c.png"]
伴随着尤希格外痛苦的声音，我的那个全部进入了她的体内。吻上了那张快要贴近我的脸。尤希带着痛苦的表情看向这边，看着一脸拼命的我的态度变化。
[p page="伴随着尤希格外痛苦的声音，我"]
[playse buf=0 storage="data1/ボイス/v_ufj6204.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊……难道……」
[p page="【尤希尔】「啊……难道……」"]
[playse buf=0 storage="data11/ボイス/v_yuu1145.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……进到最里面了。和尤希在一起了」
[p page="【大藏游星】「嗯……进到最里"]
[playse buf=0 storage="data1/ボイス/v_ufj6205.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「真的吗……？好开心……」从我们结合的部位，流出了看上去好像很疼的一抹鲜红。即便如此，尤希很高兴自己失去了处子之身。看着她的表情就知道，她在精神上也已经完全接纳了我。
[p page="【尤希尔】「真的吗……？好开"]
[playse buf=0 storage="data11/ボイス/v_yuu1146.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也很高兴能够和尤希合为一体」感觉我们能就这么一直在一起下去。如果说了这样的话，只会对难得的喜悦上泼冷水，所以没有说出口。
[p page="【大藏游星】「我也很高兴能够"]
[playse buf=0 storage="data11/ボイス/v_yuu1147.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「感觉疼吗？」
[p page="【大藏游星】「感觉疼吗？」"]
[playse buf=0 storage="data1/ボイス/v_ufj6206.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「有点。但还是针刺到手指更加疼」
[p page="【尤希尔】「有点。但还是针刺"]
[playse buf=0 storage="data11/ボイス/v_yuu1148.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是这样吗？这个疼痛还在不断持续着吗？」
[p page="【大藏游星】「是这样吗？这个"]
[playse buf=0 storage="data1/ボイス/v_ufj6207.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是啊，不断的刺痛感……如果这样的话，我认为更要动起来让身体早点习惯」
[p page="【尤希尔】「是啊，不断的刺痛"]
[playse buf=0 storage="data11/ボイス/v_yuu1149.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果尤希已经准备好了的话」我按照听来的基本动作，先暂时退出到出口处，之后再一口气插入。
[p page="【大藏游星】「如果尤希已经准"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj14d.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6208.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯咕……！」直插到底，猛烈地撞击仍然残留着血液的结合处。虽然尤希发出了悲鸣，但再次重复上一次的动作时，伴随着引发疼痛的因素变得越来越少了。
[p page="【尤希尔】「嗯咕……！」直插"]
[playse buf=0 storage="data1/ボイス/v_ufj6209.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，咕……库，哈……嗯，嗯嗯……！」
[p page="【尤希尔】「嗯，咕……库，哈"]
[playse buf=0 storage="data1/ボイス/v_ufj6210.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊……库呜，哈，嗯唔……啊，啊啊……啊！」
[p page="【尤希尔】「啊……库呜，哈，"]
[playse buf=0 storage="data11/ボイス/v_yuu1150.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……虽然还有点紧，但渐渐变得可以来回活动了……」
[p page="【大藏游星】「嗯……虽然还有"]
[playse buf=0 storage="data1/ボイス/v_ufj6211.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好，好的……请，做到最后……嗯！」
[p page="【尤希尔】「好，好的……请，"]
[playse buf=0 storage="data1/ボイス/v_ufj6212.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼，哈……嗯，嗯嗯……嗯嗯嗯嗯……哈，呼哈……」
[p page="【尤希尔】「呼，哈……嗯，嗯"]
[playse buf=0 storage="data1/ボイス/v_ufj6213.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔，库……还有点疼，但……但爱，更胜一筹……」尤希的手寻求着我。我握住她的手，十指相交。实际上我想拥抱她。不顾一切地紧贴在一起，吻她，互相确认着我们的爱情。但是要改变现在的体位，必然需要现在正在忍受疼痛的尤希的协助……
[p page="【尤希尔】「唔，库……还有点"]
[playse buf=0 storage="data1/ボイス/v_ufj6214.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯嗯，哈，嗯……哈啊，嗯库！哈啊，哈……」
[p page="【尤希尔】「嗯嗯，哈，嗯……"]
[playse buf=0 storage="data1/ボイス/v_ufj6215.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「更加……紧密地合为一体……想要身体内也感受到你……嗯库，啊，啊啊」
[p page="【尤希尔】「更加……紧密地合"]
[playse buf=0 storage="data1/ボイス/v_ufj6216.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好寂寞……嗯！啊啊，哈……喜欢……喜欢你，我爱你……！」真的是非常积极的爱情呢。
[p page="【尤希尔】「好寂寞……嗯！啊"]
[playse buf=0 storage="data11/ボイス/v_yuu1151.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤希……」
[p page="【大藏游星】「尤希……」"]
[playse buf=0 storage="data1/ボイス/v_ufj6217.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是……嗯，什，什么事……嗯嗯……！」
[p page="【尤希尔】「是……嗯，什，什"]
[playse buf=0 storage="data11/ボイス/v_yuu1152.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我想抱你」
[p page="【大藏游星】「我想抱你」"]
[playse buf=0 storage="data1/ボイス/v_ufj6218.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶……以现在这样……？」肯定的回应，像是在对她积极的爱情撒娇一般。听了这个之后，如果尤希也期望的话……我刚这么一想，她就一边小心翼翼地不让结合处滑出来，一边坐起身。
[p page="【尤希尔】「诶……以现在这样"]
[playse buf=0 storage="data1/ボイス/v_ufj6219.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「如果可以互相触碰到对方……在近处看着对方的话，我也认为这样会比较好」
[p page="【尤希尔】「如果可以互相触碰"]
[playse buf=0 storage="data1/ボイス/v_ufj6220.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「请一直做到最后……不管是以什么体位都没关系……」撤回互相紧扣的手抱住了她的身体，以尤希坐在膝上的体位由下而上开始做起活塞运动。
[p page="【尤希尔】「请一直做到最后…"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj15a.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6221.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈啊……！哈，啊……嗯……啊啊……」有点不方便做动作，但没有比尤希的脸近在咫尺更幸福的事了。
[p page="【尤希尔】「哈啊……！哈，啊"]
[playse buf=0 storage="data11/ボイス/v_yuu1153.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「已经不疼了吗？」
[p page="【大藏游星】「已经不疼了吗？"]
[playse buf=0 storage="data1/ボイス/v_ufj6222.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是，是啊，疼痛……消退的差不多了……哈，啊啊……」
[p page="【尤希尔】「是，是啊，疼痛…"]
[playse buf=0 storage="data1/ボイス/v_ufj6223.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「所以请更加按你喜欢的去动就行了……如果我的身体能让你满足的话……嗯！」
[p page="【尤希尔】「所以请更加按你喜"]
[playse buf=0 storage="data11/ボイス/v_yuu1154.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「与其说满足……我已经充分感受到你的爱……」
[p page="【大藏游星】「与其说满足……"]
[playse buf=0 storage="data1/ボイス/v_ufj6224.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不可以……已，已经……嗯！爱到不想分开……如若不能任何时候都爱着我……嗯嗯！」
[p page="【尤希尔】「不可以……已，已"]
[playse buf=0 storage="data11/ボイス/v_yuu1155.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「都说不会离开你的」
[p page="【大藏游星】「都说不会离开你"]
[playse buf=0 storage="data1/ボイス/v_ufj6225.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不管是爱情还是肉体，两方面都俘获你的话……嗯，更加保险吧……？」肉欲……虽然我认为自己对性欲与周围的人相比一点都不弱……。现在很舒服……与其这么说，倒不如是完全不想停下来，不想在这结束。
[p page="【尤希尔】「不管是爱情还是肉"]
[playse buf=0 storage="data11/ボイス/v_yuu1156.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤希……」接吻，如同发誓自己就是你的东西一般。
[p page="【大藏游星】「尤希……」接吻"]
[playse buf=0 storage="data1/ボイス/v_ufj6226.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，嗯姆……嗯！嗯姆，嗯，哈……嗯姆，啾」
[p page="【尤希尔】「嗯，嗯姆……嗯！"]
[playse buf=0 storage="data1/ボイス/v_ufj6227.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，哈啊，啾，嗯！嗯姆……啾，哈……」
[p page="【尤希尔】「哈，哈啊，啾，嗯"]
[playse buf=0 storage="data1/ボイス/v_ufj6228.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈啊，哈……接吻，喜欢……啊啊，更多……给我更多……！」听着尤希的声音更加高亢了，这……难道是……
[p page="【尤希尔】「哈啊，哈……接吻"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj15b.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6229.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯！唔唔，啊，啊啊啊！呀，啊嗯……啊，呼啊，哈！」
[p page="【尤希尔】「嗯！唔唔，啊，啊"]
[playse buf=0 storage="data1/ボイス/v_ufj6230.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔啊，啊，唔唔……嗯！啊呼……啊，啊啊啊！啊嗯！呀，啊啊，呀！」感觉身体内有什么东西要射出到尤希的体内。这是什么，稍稍有点害怕。知道了这个感觉之后内心也不想停下来，对方如果是尤希的话那就无所谓了。
[p page="【尤希尔】「唔啊，啊，唔唔…"]
[playse buf=0 storage="data1/ボイス/v_ufj6231.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，啊啊啊啊……啊！呀，更加激烈了……嗯！？啊，啊啊」
[p page="【尤希尔】「哈，啊啊啊啊……"]
[playse buf=0 storage="data11/ボイス/v_yuu1157.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「对，对不起……有什么东西……好像要出来了……！」
[p page="【大藏游星】「对，对不起……"]
[playse buf=0 storage="data1/ボイス/v_ufj6232.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「可，可以的……请继续……请不要在半路停下来……！」
[p page="【尤希尔】「可，可以的……请"]
[playse buf=0 storage="data11/ボイス/v_yuu1158.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也是这么想的……想就这样，做到最后……尤希……！」互相用力地抱住对方，向着最后的瞬间全力抽动腰部。
[p page="【大藏游星】「我也是这么想的"]
[playse buf=0 storage="data1/ボイス/v_ufj6233.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，啊，啊啊啊……啊嗯！呀，哈，啊啊啊啊，啊……啊！」
[p page="【尤希尔】「啊啊，啊，啊啊啊"]
[playse buf=0 storage="data1/ボイス/v_ufj6234.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈啊啊……就，就是这个……就是想要，这种热烈……想要火热的……！」
[p page="【尤希尔】「哈啊啊……就，就"]
[playse buf=0 storage="data1/ボイス/v_ufj6235.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，啊！呀……啊啊，哈……嗯！啊嗯！啊，啊啊啊啊！啊嗯！」已经无法抑制了，肯定就会这么出来吧。虽然知道那是什么，但不知道原来是这么不听理性的东西。
[p page="【尤希尔】「啊啊，啊！呀……"]
[playse buf=0 storage="data11/ボイス/v_yuu1159.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈……要射了……！」
[p page="【大藏游星】「哈……要射了…"]
[playse buf=0 storage="data1/ボイス/v_ufj6236.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，啊啊，啊，请，射进来……我听说就是要这样的……！」
[p page="【尤希尔】「啊，啊啊，啊，请"]
[playse buf=0 storage="data1/ボイス/v_ufj6237.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊啊，啊！啊！呀，哈，嗯库，哈啊啊……呀，啊，啊啊啊，啊啊！」
[p page="【尤希尔】「啊啊啊，啊！啊！"]
[playse buf=0 storage="data1/ボイス/v_ufj6238.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呀啊！呀，啊啊！啊，啊，呼啊，啊！啊啊，呀！呀啊啊啊！」
[p page="【尤希尔】「呀啊！呀，啊啊！"]
[playse buf=0 storage="data11/ボイス/v_yuu1160.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，啊啊，啊啊啊啊……！」无法停止的感觉让我的精神集中到了那个地方上去，要把体内那憋着的什么东西迸发出来。
[p page="【大藏游星】「啊，啊啊，啊啊"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data11/ボイス/v_yuu1161.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，啊……对不起，要射出来了……！」
[p page="【大藏游星】「啊，啊……对不"]
[playse buf=0 storage="data1/ボイス/v_ufj6239.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，啊，啊啊啊啊，哈，呼啊啊啊啊……！」
[p page="【尤希尔】「啊啊，啊，啊啊啊"]
[cm]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj15c.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6240.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊啊啊啊，啊，啊啊啊啊啊——！啊啊，啊啊啊啊啊……！」尤希到了最后依然很大胆，一边好似要把自己的身体硬塞入我的体内一般一坐到底，一边发出了高亢的声音。全部射在了尤希的体内，还插在她体内的我的一部分仍不断地喷发着。
[p page="【尤希尔】「啊啊啊啊啊，啊，"]
[playse buf=0 storage="data1/ボイス/v_ufj6241.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈啊，啊，好厉害……啊啊，好，好激烈……」
[p page="【尤希尔】「哈啊，啊，好厉害"]
[playse buf=0 storage="data11/ボイス/v_yuu1162.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊啊，啊……哈……啊啊，这个……哈，太舒服了……」好可怕。这种感觉一旦品尝过一次的话，貌似就会不断的想去索求，所以有点可怕。我被尤希牢牢地抓住了。
[p page="【大藏游星】「啊啊，啊……哈"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj15d.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6242.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，好开心……！第一次看到，游星如此这般激烈地沉溺在其中的表情……！」但是如同无视了我的可怕之处一般，尤希发出欢快的声音，表明她很高兴。
[p page="【尤希尔】「啊啊，好开心……"]
[playse buf=0 storage="data11/ボイス/v_yuu1163.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？诶，那个……」
[p page="【大藏游星】「诶？诶，那个…"]
[playse buf=0 storage="data1/ボイス/v_ufj6243.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「至今为止一直保持着冷静，又很温柔……就算说着非常热血的话语，仍不忘保持绅士风度的游星……」
[p page="【尤希尔】「至今为止一直保持"]
[playse buf=0 storage="data1/ボイス/v_ufj6244.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「完全，沉溺在其中……不顾一切地需求着我……好开心……」
[p page="【尤希尔】「完全，沉溺在其中"]
[playse buf=0 storage="data11/ボイス/v_yuu1164.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」是啊……虽然尤希所说的正是我害怕的，但她能够高兴的话，说不定这也是被允许的吧。没关系，只要和尤希在一起我就不会变，就算变也不会向坏的方向改变。被她拥抱着，打消了我内心诸多的不安。
[p page="【大藏游星】「…………」是啊"]
[playse buf=0 storage="data11/ボイス/v_yuu1165.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……话说回来有一件事……有点担心……」
[p page="【大藏游星】「啊……话说回来"]
[playse buf=0 storage="data1/ボイス/v_ufj6245.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶？什么事……？」
[p page="【尤希尔】「诶？什么事……？"]
[playse buf=0 storage="data11/ボイス/v_yuu1166.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个，说是沉溺其中呢，还是过于顺势……保持着与尤希相交的姿势，我就……」射了出来。这意味着什么，就连我这个多么不在乎性行为的人也知道这代表了什么。
[p page="【大藏游星】「那个，说是沉溺"]
[playse buf=0 storage="data11/ボイス/v_yuu1167.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不管之后发生了什么，我都会负起责任的」
[p page="【大藏游星】「不管之后发生了"]
[playse buf=0 storage="data1/ボイス/v_ufj6246.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是、是啊，我也觉得有点过于着急了……但是，如果真的有了，到那个时候……」
[p page="【尤希尔】「是、是啊，我也觉"]
[playse buf=0 storage="data1/ボイス/v_ufj6247.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「先不管有没有，如果能用这个说服家里人的话，我想这样做也不坏」
[p page="【尤希尔】「先不管有没有，如"]
[playse buf=0 storage="data11/ボイス/v_yuu1168.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……」这样不太好……吧。对于自己所做的事，不能露出不安的表情，所以我用开朗的笑容点头应和。到了那个时候，就必须搬出樱公馆去找份工作做。嗯，向着光明的未来努力吧。
[p page="【大藏游星】「嗯……」这样不"]
[playse buf=0 storage="data1/ボイス/v_ufj6248.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，今天是个非常棒的日子……我喜欢你……喜欢你，再也不想和你分开」
[p page="【尤希尔】「啊啊，今天是个非"]
[playse buf=0 storage="data11/ボイス/v_yuu1169.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，缔结了如此之深的关系，想要分开也做不到了呢」
[p page="【大藏游星】「嗯，缔结了如此"]
[playse buf=0 storage="data1/ボイス/v_ufj6249.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是」这份温暖将化作武器。看着眼前爱人的脸庞，我如此想到。
[p page="【尤希尔】「是」这份温暖将化"]
[qlie tag="savefilter" arg="0"]
[cm]
[stopbgm]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/u11_04a.ks" target="*MAIN"]
