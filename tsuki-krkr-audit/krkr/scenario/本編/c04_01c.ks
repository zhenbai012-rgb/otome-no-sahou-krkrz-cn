; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"沐浴时光\"|\"4月上旬\""]
[eval exp='global.SceneName = "沐浴时光"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/c04_02a.ks" target="*MAIN"]
[endif]
[endif]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[stopse buf="3"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg04d.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
哈啊……今天终于也结束了。（注：本章节原文为“紐育タイムズ”，“入浴”与“纽约”发音相似，而“纽约”的片假名可以写成“纽育”，加上“时光”二字，所以也用了《纽约时报 New York Times》的梗）因为明天就是开学典礼了，今天各种各样的工作都由女仆前辈们替我做了。即使如此我也是最晚来的新人，总有些不得不做的事。
[p page="哈啊……今天终于也结束了。（"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg23a.png"]
这样的一天就以打扫浴室告一段落了。要说为什么的话，因为我是新人，所以最后洗澡。
[p page="这样的一天就以打扫浴室告一段"]
[cm]
虽然第二天才会进行真正的扫除，不过如果不趁着浴室还热的时候把脏东西擦掉的话，到时就会很难清理。因此简单清理一下就是我的日常工作。
[p page="虽然第二天才会进行真正的扫除"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/zzz03a.png"]
作为回报，因为自己是最后一个进去的，所以就可以无所顾虑地慢慢泡了。由于这段时间无比幸福，就连之后的扫除也不那么讨厌了。
[p page="作为回报，因为自己是最后一个"]
[cm]
[playse storage="data5/効果音/se756.ogg" buf="1"]
就算来了下一个新人，我也不想让出这个位置啊。但是那个人一定也有十分需要放松的时候吧，那时我就做倒数第二个吧。我也想一直做新人呀。啊，被治愈了……最喜欢洗澡了。我洗澡会久到连自己都感觉到有点不舒服，实在太喜欢这种能悠闲度过的时间了。由于明天还有露娜大人和其他各位小姐重要的开学典礼，所以今天的水里特别加入了平时不会用的浴盐。酒店里据说一份要5000日元，在这间公馆里也是几乎不会用的东西。理所当然带有香味的同时，还伴有让皮肤得到舒缓的充实感。从视觉上来说，浓厚的白色就像在洗牛奶浴一样让人愉快，几乎想在水里撒上玫瑰花瓣。樱小路家的浴室很大，所以可以尽情舒展身体。嗯——好幸福！心里暖洋洋的，紧张感也都消失了。虽然从第一天开始就一直在想，如果性别暴露了该怎么办才好，真要如此也无能为力啊。如果露馅的话就到时再说吧。我摘下假发摸了摸自己的头。洗澡能治愈我是其中一个理由，还有只有在洗澡时我才能恢复男性的身份。唔——嗯，真舒服啊。果然还是什么都不要戴让头保持自然比较好呢。
[p page="就算来了下一个新人，我也不想"]
[stopbgm]
[playse buf=0 storage="data1/ボイス/v_min0261.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，在呢在呢。瑞穗，果然在浴室啊」嗯？
[p page="【柳之濑凑】「啊，在呢在呢。"]
[playse storage="data5/効果音/se134.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_miz0078.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「那么我们也进去吧。朝日小姐！不好意思打扰你沐浴了，我们可以一起进来洗吗？」诶……
[p page="【花之宫瑞穗】「那么我们也进"]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/zzz03b.png"]
诶诶诶诶！等等，等一下等一下等一下！！怎么回事！这是怎么回事！？怎么办！？
[p page="诶诶诶诶！等等，等一下等一下"]
[msgshow]
[quake time=600 timemode=ms hmax=6 vmax=6]
[playbgm storage="data1/音楽/bgm21.ogg"]
[playse buf=0 storage="data11/ボイス/v_asa0369.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不不，不行！我是个佣人，怎么能和身为客人的凑大人还有瑞穗大人一起洗澡呢！」
[p page="【小仓朝日】「不不，不行！我"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[playse storage="data5/効果音/se755.ogg" buf="2"]
[playse buf=0 storage="data1/ボイス/v_min0262.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「浴室里又没其他人，所以没关系的啦。我和瑞穗对这种事完全不在——呜哇，瑞穗的胸部就像大甜瓜啊！太薄伽丘了！（注：薄伽丘的名著《十日谈》和大甜瓜在日语里发音相同）」
[p page="【柳之濑凑】「浴室里又没其他"]
[playse storage="data5/効果音/se149.ogg" buf="1"]
[cm]
已经开始脱衣服了！
[p page="已经开始脱衣服了！"]
[font size="36:36"]
[cm]
突如其来出现在更衣室的两个人，速度快到我来不及想出让她们等一下的理由，已经有要进入这边的迹象了。虽然凑兴奋地叽叽喳喳能让我大概了解一下情况，不过那速度足以媲美电光石火。
[p page="突如其来出现在更衣室的两个人"]
[font size="24:24"]
[cm]
这可不行啊，我真的焦躁起来了。明明不得不拒绝的，却想不出拒绝的理由。虽然很想大叫一声「这里是男浴室啊！？」，不过这里根本不是男浴室，甚至在这间公馆里我的身份就不是男人！
[p page="这可不行啊，我真的焦躁起来了"]
[playse storage="data5/効果音/se134a.ogg" buf="2" loop="true"]
[cm]
啊啊啊怎么办怎么办！虽然之前还在想「就算真实身份暴露了，那也无能为力啊」这种天真的事，可是非常抱歉，果然还是不行啊！我可不想给警察添麻烦啊！神啊，真的很抱歉，三分钟之前我在想些任性的事！我再也不会说了，所以请您帮帮我！
[p page="啊啊啊怎么办怎么办！虽然之前"]
[stopse buf="1"]
[cm]
于是神就站在我这一边了。从暴露男性身份的条件来说，有两个问题是绝对致命的：平时的长发变短了，还有几乎一马平川的这个身体。
[p page="于是神就站在我这一边了。从暴"]
[playse storage="data5/効果音/se832.ogg" buf="1"]
[cm]
摘下假发的头正被毛巾卷住遮掩着。接下来是会成为问题的胸部，幸亏有这个比想象中更浑浊的牛奶般的洗澡水。只要不站起来，这个颜色就能遮住了。
[p page="摘下假发的头正被毛巾卷住遮掩"]
[stopse buf="2"]
[cm]
然后最大的问题是看光了她俩的裸体——很抱歉！只有这一点我实在无能为力，所以请你们原谅我！
[p page="然后最大的问题是看光了她俩的"]
[playse storage="data5/効果音/se755.ogg" buf="1"]
[cm]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[stopbgm]
[playse storage="data5/効果音/se796.ogg" buf="2"]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/zzz03c.png"]
[playbgm storage="data1/音楽/bgm02.ogg"]
[playse buf=0 storage="data1/ボイス/v_min0263.ogg"]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「打扰啦——！朝日——在精神饱满地泡澡吗？虽然已经洗过一次了，不过很想和朝日聊天，所以就来泡第二次啦！」
[p page="【柳之濑凑】「打扰啦——！朝"]
[msgshow]
[playse buf=0 storage="data1/ボイス/v_miz0079.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「因为敲了朝日小姐的房间也没人回应，我就想是不是到这里来了，果然如此呢」
[p page="【花之宫瑞穗】「因为敲了朝日"]
[playse buf=0 storage="data11/ボイス/v_asa0370.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「晚、晚上好，凑大人，瑞穗大人……你们找我有什么事吗……」
[p page="【小仓朝日】「晚、晚上好，凑"]
[playse storage="data5/効果音/se757.ogg" buf="1"]
[stopse buf="2"]
[playse buf=0 storage="data1/ボイス/v_min0264.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯？找你什么事……找你，没事啊！只是想到明天就是开学典礼了，所以想和大家聊聊天，没什么特别的目的啦。完全没有哦」
[p page="【柳之濑凑】「嗯？找你什么事"]
[playse buf=0 storage="data1/ボイス/v_miz0080.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「我之前就很想和朝日小姐一起来泡澡了。为了与朋友加深友谊，最好的方法就是泡在一个浴池里聊天，我是从小听着父亲的这句教诲长大的」
[p page="【花之宫瑞穗】「我之前就很想"]
[playse buf=0 storage="data1/ボイス/v_miz0081.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日小姐……怎么了？一直看着洗澡水……把脸抬起来呗？」啊啊啊呜呜呜，不能看，不能看她们两个啊。因为我一个男生，如果也全裸着坐在同样全裸的凑和瑞穗大人面前，可就要摊上大事了啊。
[p page="【花之宫瑞穗】「朝日小姐……"]
[stopse buf="1"]
[cm]
但是，好吧。因为完全不去看对方也很不自然啊。虽然心里明白，可还是抬不起头。
[p page="但是，好吧。因为完全不去看对"]
[playse buf=0 storage="data1/ボイス/v_min0265.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唔——嗯，我懂你的。瑞穗那富有女性肉感的身体，就算同样身为女性的我也觉得炫目到无法直视啊」呜呜，接得好啊凑。谢谢你。
[p page="【柳之濑凑】「唔——嗯，我懂"]
[playse buf=0 storage="data1/ボイス/v_min0266.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘛，不过如果贴近一点的话很快就能习惯了。那个，瑞穗。再靠近朝日一点……」
[p page="【柳之濑凑】「嘛，不过如果贴"]
[quake time=260 timemode=ms hmax=10 vmax=10]
[playse storage="data5/効果音/se754.ogg" buf="1"]
[playse buf=0 storage="data11/ボイス/v_asa0371.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「现在我马上就抬头了！」
[p page="【小仓朝日】「现在我马上就抬"]
[font size="29:29"]
[playse buf=0 storage="data1/ボイス/v_min0267.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哦，哦哦？怎么了朝日，你和尤希一样变得有点不会说日语了哦？」
[p page="【柳之濑凑】「哦，哦哦？怎么"]
[font size="24:24"]
[cm]
啊啊……看到了。非常抱歉凑，还有瑞穗大人。作为赔礼我会诚心诚意地照顾你们，还有尽可能为你们做些好吃的，所以就请原谅我吧。我深刻地意识到，凑和小时候相比，真的有了明显的成长……虽然两个人曾经好几次一起去游泳，但现在的她和那时完全不同了。她的身体虽然健康结实，却显得袅娜多姿。
[p page="啊啊……看到了。非常抱歉凑，"]
[stopse buf="1"]
[cm]
瑞穗大人的皮肤白得令人惊讶……真的是位很适合肤白胜雪这种比喻的人啊。而且也正如凑所说，胸部丰满到即使是同样作为女性，目光都会被吸引过去。而我，尽管面对这样的女性身体，却因为太害怕了几乎什么都感觉不到。如果说了失礼的话请原谅我。不过几乎涌不起任何性欲，现在我的心里，只剩下是死是活这种紧张感了。对，虽然现在正欢声笑语地聊着天，但如果被看到我的身体的话，一切就全完了。我连头都浸在水里，为了以防万一，把股间和胸部都各自用胳膊严严实实地遮掩起来。
[p page="瑞穗大人的皮肤白得令人惊讶…"]
[playse buf=0 storage="data1/ボイス/v_min0268.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，抱歉……你把自己挡得好严啊，难道说朝日讨厌和别人一起洗澡吗？」
[p page="【柳之濑凑】「啊，抱歉……你"]
[playse buf=0 storage="data1/ボイス/v_miz0082.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「诶，是这样吗？非常抱歉朝日小姐。难得能一个人在这里治愈疲惫的身心，我们却不加确认就擅自闯进来了……」啊、啊啊，她们向我投来了仿佛是被抛弃的小狗一样的眼神……也许现在应该让心化作恶鬼把她们赶走，不过明天是很重要的一天，让她们消沉着离开我也于心不忍。现在好像还不会露馅，今天先想方设法闯过难关吧。
[p page="【花之宫瑞穗】「诶，是这样吗"]
[playse buf=0 storage="data11/ボイス/v_asa0372.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，我并不讨厌和您二位一同入浴这件事。只是，我对自己的身材没有自信，对在别人面前露出身体稍微有些难为情。以后请事先和我打个招呼」然后打招呼的时候再拒绝吧。
[p page="【小仓朝日】「不，我并不讨厌"]
[playse buf=0 storage="data1/ボイス/v_min0269.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「是吗。嗯，什么都没想就过来了，对不起哦。下次会注意的」
[p page="【柳之濑凑】「是吗。嗯，什么"]
[playse buf=0 storage="data1/ボイス/v_miz0083.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「觉得难为情吗？朝日小姐的身材，从客观的角度上来看，我觉得完全可以抱有自信啊」
[p page="【花之宫瑞穗】「觉得难为情吗"]
[playse buf=0 storage="data1/ボイス/v_min0270.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「就算魔鬼身材的瑞穗小姐这么说，也只会让人听起来像是讽刺，所以我觉得还是不要做这种半吊子的安慰会比较好。朝日也有自己的情况，我们还是体谅一下吧？」总，总觉得这两个人，给我一种有一天会再过来和我打招呼的感觉……以后洗澡的时候也把假发带上放在身边吧。呜呜，我的休息时间，又有一段就这样失去了。
[p page="【柳之濑凑】「就算魔鬼身材的"]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/zzz03d.png"]
[playbgm storage="data1/音楽/bgm04.ogg"]
[playse buf=0 storage="data1/ボイス/v_min0271.ogg"]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，那么三个人一起边洗澡边聊天吧。要是所有人都在就更好了」
[p page="【柳之濑凑】「啊，那么三个人"]
[msgshow]
[playse buf=0 storage="data11/ボイス/v_asa0373.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「您没有邀请过露娜大人和尤希尔大人吗？」
[p page="【小仓朝日】「您没有邀请过露"]
[playse buf=0 storage="data1/ボイス/v_min0272.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「去找尤希的时候她说『瑞士人是不会随便让人看到肌肤的』就拒绝了。露娜则立刻拒绝了」
[p page="【柳之濑凑】「去找尤希的时候"]
[playse buf=0 storage="data11/ボイス/v_asa0374.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是这样吗」不愧是露娜大人……明明之前还表示自己也明白什么叫做「人际交往的协调性」呢。不过，虽然本人摆出一副并不介意的态度，可这件事关系到皮肤的问题，所以她可能并不想在别人面前露出裸体。这次的情况，好像也很难一概归咎于露娜大人不擅长社交。
[p page="【小仓朝日】「是、是这样吗」"]
[playse buf=0 storage="data1/ボイス/v_min0273.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「至于七爱，如果跟她说我要和朝日一起入浴，我觉得大概会给你添麻烦吧」
[p page="【柳之濑凑】「至于七爱，如果"]
[playse buf=0 storage="data11/ボイス/v_asa0375.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是啊……七爱波小姐已经把我视为眼中钉了……」
[p page="【小仓朝日】「是啊……七爱波"]
[playse buf=0 storage="data1/ボイス/v_min0274.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「抱歉哦」
[p page="【柳之濑凑】「抱歉哦」"]
[playse buf=0 storage="data1/ボイス/v_miz0084.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「北斗按照部落的规矩，这个时间正在向月之神进行祷告。只有这件事，就连我也是不能打扰的……」
[p page="【花之宫瑞穗】「北斗按照部落"]
[playse buf=0 storage="data11/ボイス/v_asa0376.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「原来是这么重要的仪式啊……」向月亮祈祷吗。啊，这么说来在欧洲，月亮就是读作露娜的。露娜大人的名字原来是取自月亮啊。不过直到现在才发现也实在有些不可思议了。我也向露娜大人进行祷告好了。三年内请您多关照了！双手击掌！在心里！
[p page="【小仓朝日】「原来是这么重要"]
[playse storage="data5/効果音/se1009.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_min0275.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈啊——一泡澡的话，紧张感也没了，身心好像都要融化了呢——」在正向露娜大人祈祷着的我的面前，凑伸开两臂全身瘫软地靠在浴池壁上。话说，真想让你把胸部遮起来……不过之前已经被指出过一次了，太过极端地移开视线也很奇怪。呜呜。
[p page="【柳之濑凑】「哈啊——一泡澡"]
[playse buf=0 storage="data1/ボイス/v_min0276.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「最开始我是打算和七爱两个人一起住在这边的，露娜能来邀请我实在是太好了。和大家在一起就会轻松很多呢」
[p page="【柳之濑凑】「最开始我是打算"]
[playse buf=0 storage="data1/ボイス/v_miz0085.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「那就太好了。说起来，凑你和露娜是怎么成为朋友的？虽然听说是因为双方父母的原因而认识的」
[p page="【花之宫瑞穗】「那就太好了。"]
[playse buf=0 storage="data11/ボイス/v_asa0377.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，这个我也有些在意。露娜大人是那种……并不会积极地和他人交流的类型，您竟然能赢得她的信任啊」
[p page="【小仓朝日】「啊，这个我也有"]
[playse buf=0 storage="data1/ボイス/v_min0277.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯？有吗？哎呀，就算你问我是怎么回事，只是很普通地去搭话聊了好几次，然后就成为朋友了而已啊？」
[p page="【柳之濑凑】「嗯？有吗？哎呀"]
[playse buf=0 storage="data11/ボイス/v_asa0378.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「您没有被很冷淡地对待吗？」
[p page="【小仓朝日】「您没有被很冷淡"]
[playse buf=0 storage="data1/ボイス/v_min0278.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯嗯？嗯……但是她啊，平时无论对谁都是那副样子吧？因为对我以外的人也是那种态度，所以我想大概也就是这样了吧」要说的话，可能还真是这样。如果最开始就知道她对人漠不关心的话，就算被用很冷淡的态度对待，也只会觉得「她就是这样的人」，在这之后是不是要继续和她交往下去就取决于你自己了。
[p page="【柳之濑凑】「嗯嗯？嗯……但"]
[stopse buf="1"]
[playse buf=0 storage="data1/ボイス/v_min0279.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呀，不过说是『普通地去搭话』大概是骗人的。最开始遇到她的时候，露娜身边围满了人，而我是自己一个啦」
[p page="【柳之濑凑】「呀，不过说是『"]
[playse buf=0 storage="data11/ボイス/v_asa0379.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是吗，露娜大人很受欢迎，而凑大人自己一……呃？」哎呀？不是反了吗？是被看出头上冒出问号了吗，凑稍微皱了皱眉苦笑起来。
[p page="【小仓朝日】「是吗，露娜大人"]
[playse buf=0 storage="data1/ボイス/v_min0280.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我认识露娜的时候，她已经作为新生的事业家而非常活跃了……刚见到她的时候，她给我的印象就是『明明和我同年，竟然会有这么厉害的女孩啊』。看起来也就是个普通的小孩而已」
[p page="【柳之濑凑】「我认识露娜的时"]
[playse buf=0 storage="data1/ボイス/v_min0281.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「一个接一个地去和别人打招呼，打完招呼之后还有其他人在等着的感觉，看起来真的很忙」
[p page="【柳之濑凑】「一个接一个地去"]
[playse buf=0 storage="data1/ボイス/v_miz0086.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「我记得有一段时间尽管我和露娜保持着书信来往，但她好像经常忙得不可开交。那段时间我也集中于设计和服，所以也几乎无法和她直接见面」是露娜大人因股票而大获成功的时期吧。我那时在做什么呢……大概是在海外的某处吧。
[p page="【花之宫瑞穗】「我记得有一段"]
[playse buf=0 storage="data1/ボイス/v_min0282.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「因为我不是很适应这种社交场合，就算父亲带我去也找不到能说话的人，实在很困扰」
[p page="【柳之濑凑】「因为我不是很适"]
[playse buf=0 storage="data1/ボイス/v_min0283.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呀——我啊，虽然在学校的班级里也不是没有朋友，但那个时候实在是有点丧失自信了。毕竟哪怕是跟同龄的孩子也完全聊不到一块儿啊」
[p page="【柳之濑凑】「呀——我啊，虽"]
[playse buf=0 storage="data1/ボイス/v_min0284.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「因为，大家都好像社会名流啊。绝对不是那种能一边在嘴里塞满猪排，一边说『真好吃啊——』的感觉呢，我总觉得自己相当格格不入呢」
[p page="【柳之濑凑】「因为，大家都好"]
[playse buf=0 storage="data11/ボイス/v_asa0380.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个，能一手拿着猪排跟别人说话，已经给人一种适应那种场合的感觉了」
[p page="【小仓朝日】「那个，能一手拿"]
[playse buf=0 storage="data1/ボイス/v_min0285.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呀—！不是啦，要是什么东西都不吃，我就真的毫无容身之处了！当时我喜欢的东西，比如游戏啊漫画啊之类的话题完全没法交流，如果是这道菜真好吃啊的话题，多少还是能打开对话的吧？」
[p page="【柳之濑凑】「呀—！不是啦，"]
[playse buf=0 storage="data1/ボイス/v_min0286.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不过就算是这个话题，有人对我说诸如『哪里哪里出产的肉口感果然是不一样啊』时，我也只能回答『也就是说很好吃吧——！』。实在太格格不入了！」这么说来，凑和我一起生活的时候也是，最开始吃饭时，无论什么菜都会边说真好吃边吃下去。对于凑来说，吃东西就是用来熟悉周围环境时间的啊。
[p page="【柳之濑凑】「不过就算是这个"]
[playse buf=0 storage="data1/ボイス/v_min0287.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不过老爸在那个聚会途中把我叫了过去，把我介绍给了露娜」
[p page="【柳之濑凑】「不过老爸在那个"]
[playse buf=0 storage="data11/ボイス/v_asa0381.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「一只手拿着猪排？」
[p page="【小仓朝日】「一只手拿着猪排"]
[playse buf=0 storage="data1/ボイス/v_min0288.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那个被老爸拿走了。话说，初次见面的露娜完全没有毒舌哦？不如说超彬彬有礼的，还和我说了『你和我同岁吗，那么真想和你好好聊一次天呢』之类社交性的客套话」啊，露娜大人对初次见面的人并不会很苛刻啊……虽然没有和她一起到这所公馆外面去过，所以不是很清楚。不过她还是能和别人进行最低限度的寒暄的。太好了……明天的顾虑消失了一点。
[p page="【柳之濑凑】「那个被老爸拿走"]
[playse buf=0 storage="data1/ボイス/v_min0289.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「然后，那时的我虽然很想和露娜说话，不过因为之前的对话都失败到家了，突然之间想不出什么话来……对初次见面的人竟然突兀地说出了『你真白啊』」呜哇啊……这女孩，超级没礼貌。不过她和我一见面时说的话好像也是「你真瘦啊」。
[p page="【柳之濑凑】「然后，那时的我"]
[playse storage="data5/効果音/se826.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_min0290.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「然后因为我老爸是运动员类型的作风，当时就对我的脑袋挥下一记老拳。还摆出一张超可怕的脸让我道歉」嗯。凑的父亲应该会这么做的。
[p page="【柳之濑凑】「然后因为我老爸"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore left=1600 top=0]
[image layer=12 page=fore storage="dpng_fixed/data2/画像/cutin/cut010a.png"]
[playse buf=0 storage="data1/ボイス/v_min0291.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「而露娜呢，虽然一瞬间愣住了，不过之后就对我笑了。然后一下子进入了和现在一样的毒舌模式。她对我说『你真没礼貌啊，哪来的野人』啊还有『从哪个乡下来的』之类的，我就回答是滋贺」
[p page="【柳之濑凑】「而露娜呢，虽然"]
[layopt layer=12 page=fore visible=false]
[playse buf=0 storage="data1/ボイス/v_min0292.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「于是她接着对我说『是个全县面积有80%是被湖水覆盖的水上居民啊』。感觉是个很有意思的人对吧？在回了一句『我好好地住在地面上哦』之后她也变得更加起劲了。再之后我用了刚学会不久的『击打吐槽法』，结果把露娜弄疼了」
[p page="【柳之濑凑】「于是她接着对我"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="dpng_fixed/data2/画像/cutin/cut010b.png"]
[cm]
你对年幼的露娜大人做了什么啊……虽然凑也是同岁。
[p page="你对年幼的露娜大人做了什么啊"]
[layopt layer=12 page=fore visible=false]
[stopse buf="1"]
[playse buf=0 storage="data1/ボイス/v_min0293.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不过露娜她呢，和我说话时看着总是很开心，所以我很高兴哦！而且之前一直是自己一个人，就觉得这女孩人真不错啊」
[p page="【柳之濑凑】「不过露娜她呢，"]
[layopt layer=12 page=fore visible=false]
[playse buf=0 storage="data11/ボイス/v_asa0382.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我想您的父亲一定吓得魂飞魄散了」
[p page="【小仓朝日】「我想您的父亲一"]
[playse buf=0 storage="data1/ボイス/v_min0294.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，嗯，一边说好像有点胃痛一边捂着肚子。现在回想起来，明明是去祝贺露娜的生日的，可女儿竟然和那个被祝福的对象吵起来了，所以相当焦虑吧」
[p page="【柳之濑凑】「啊，嗯，一边说"]
[playse buf=0 storage="data1/ボイス/v_min0295.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不过当时的我并不知道公司层面的那些交际，竟然相信了露娜作为社交辞令对我说的『想和你好好聊聊』，回家后第二天就给露娜家打电话了。趁老爸不在的时候」凑的父亲……虽然只有一面之缘，不过想到他当时忍受的辛苦，心里也不太好受。
[p page="【柳之濑凑】「不过当时的我并"]
[playse buf=0 storage="data1/ボイス/v_min0296.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「最开始接电话的人好像想挂断，好在露娜还记得我。啊哈哈，现在想想，那时的露娜肯定很忙啊。不过我对此一无所知，和她聊了一个小时」
[p page="【柳之濑凑】「最开始接电话的"]
[playse buf=0 storage="data1/ボイス/v_min0297.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「于是，那时她就对我说，以后发短信联络也可以，就把邮箱地址告诉我了。从那以后我们就变成了笔友，偶尔到这边来的时候见个面，见过两三次之后就要好起来了？就是这种感觉」
[p page="【柳之濑凑】「于是，那时她就"]
[playse buf=0 storage="data11/ボイス/v_asa0383.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是感觉吗？」
[p page="【小仓朝日】「是感觉吗？」"]
[playse buf=0 storage="data1/ボイス/v_min0298.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯。不是在聊『我和露娜是怎么要好起来的』这个话题吗？」啊，对呢。因为很担心凑的父亲，把最开始的话题都忘了。
[p page="【柳之濑凑】「嗯。不是在聊『"]
[playse buf=0 storage="data11/ボイス/v_asa0384.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「因为您说是很普通地就成为了朋友，我还以为会是更简单的机缘呢。原来是个很曲折的故事啊」
[p page="【小仓朝日】「因为您说是很普"]
[playse buf=0 storage="data1/ボイス/v_min0299.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「有吗？搭话之后比想象的要谈得来，打电话过去之后她就把邮箱地址告诉了我，仅此而已哦？」
[p page="【柳之濑凑】「有吗？搭话之后"]
[playse buf=0 storage="data1/ボイス/v_miz0087.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「虽然可能是『仅此而已』，但是自从懂事之后，据我所知，露娜交到的朋友只有凑小姐一个。大多数人可能是被露娜投以刻薄的言语时就有了畏惧之心，因此有了心结，害怕自己会被露娜讨厌」
[p page="【花之宫瑞穗】「虽然可能是『"]
[playse buf=0 storage="data1/ボイス/v_miz0088.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「和她的交往如果关系到自家企业存亡的话，对方就会越发畏惧。而且露娜不会自己主动和别人交往，所以聚集在她周围的，只有与企业相关的人」
[p page="【花之宫瑞穗】「和她的交往如"]
[playse buf=0 storage="data1/ボイス/v_miz0089.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「我想其中没有能像普通朋友一样，以对等的态度与她交往的人。这么看来，露娜和凑小姐之间的关系真的很棒啊。希望我们三个也能变成这种关系」
[p page="【花之宫瑞穗】「我想其中没有"]
[playse buf=0 storage="data1/ボイス/v_min0300.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯——是啊，希望这三年大家能亲密地一起度过」
[p page="【柳之濑凑】「嗯——是啊，希"]
[playse buf=0 storage="data11/ボイス/v_asa0385.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「因为我是个佣人，立场和诸位毕竟不太一样，不过也希望能和大家成为朋友」
[p page="【小仓朝日】「因为我是个佣人"]
[playse buf=0 storage="data1/ボイス/v_min0301.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊——！又说立场之类的话了！明明刚才瑞穗才以『平等地交往真的很棒』这样精彩的评论结束的！」
[p page="【柳之濑凑】「啊——！又说立"]
[playse storage="data5/効果音/se755.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_miz0090.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日小姐。在浴池里并不存在立场差别什么的哦？今后也一起赤裸相对吧」啊。说起来我还真是已经习惯了呢，看着凑和瑞穗大人裸着的样子，我必须对那个以平常心正面看着这一幕的自己产生疑问才行啊。
[p page="【花之宫瑞穗】「朝日小姐。在"]
[playse buf=0 storage="data1/ボイス/v_miz0091.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「朝日小姐，您的回答是？」
[p page="【花之宫瑞穗】「朝日小姐，您"]
[playse buf=0 storage="data11/ボイス/v_asa0386.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是，我知道了」
[p page="【小仓朝日】「是，我知道了」"]
[playse buf=0 storage="data1/ボイス/v_miz0092.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「请不要用这种毕恭毕敬的语气回答。能用再像朋友一点的语气说吗？」
[p page="【花之宫瑞穗】「请不要用这种"]
[playse buf=0 storage="data11/ボイス/v_asa0387.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我知道了。让我们成为朋友吧，瑞穗大人」
[p page="【小仓朝日】「我知道了。让我"]
[stopse buf="1"]
[playse buf=0 storage="data1/ボイス/v_miz0093.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宫瑞穗】[resetfont][r]「你是故意这样说的吧？真是的」
[p page="【花之宫瑞穗】「你是故意这样"]
[playse buf=0 storage="data1/ボイス/v_min0302.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊，不过现在感觉气氛轻松多了。啊哈哈——」正如凑所说，和她们两个一起聊过之后，对明天的紧张感都缓和了。说不定能和她们一起说话是件好事，而且听了有关露娜大人的新故事之后，还产生了「明日也要为露娜大人而努力！」这样的感觉。而且期待已久的服装设计课程也要开始了，加油啊！不过……凑还有瑞穗大人，你们能不能快点出去啊……不这样的话我就走不了了。泡太久想出去了，虽说泡得确实很舒服啦。
[p page="【柳之濑凑】「啊，不过现在感"]
[cm]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
哈啊，好累。
[p page="哈啊，好累。"]
[cm]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/bg/bg30c.png"]
[playse storage="data5/効果音/se1010.ogg" buf="1"]
[cm]
[stopbgm]
[layopt layer=13 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[stopse buf="1"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/c04_02a.ks" target="*MAIN"]
