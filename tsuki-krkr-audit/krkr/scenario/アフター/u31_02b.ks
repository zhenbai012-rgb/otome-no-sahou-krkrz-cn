; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"女朋友的双枪（N+社游戏《天使ノ二挺拳铳》）\"|\"8月下旬\""]
[eval exp='global.SceneName = "女朋友的双枪（N+社游戏《天使ノ二挺拳铳》）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/u32_01a.ks" target="*MAIN"]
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
[image layer=base page=fore storage="data2/画像/bg/bg10c.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[playse buf=0 storage="data12/ボイス/v_ufj33092.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星，觉悟吧」
[p page="【尤希尔】「游星，觉悟吧」"]
[faceimg file="ユルシュール/UFJ_F_3_0_08"]
[cm]
尤希的声音从我裙子里面传来，总有种奇怪的感觉。她一点点地脱下了我的裤袜和内裤，想要用手去阻止却被她拨开了，明显跟正常的立场反了。
[p page="尤希的声音从我裙子里面传来，"]
[playse buf=0 storage="data12/ボイス/v_ufj33093.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我觉得游星对性这方面的事情应该也有兴趣，所以今天打算采取积极的行动」
[p page="【尤希尔】「我觉得游星对性这"]
[faceimg file="ユルシュール/UFJ_F_3_1_00"]
[playse buf=0 storage="data13/ボイス/v_asa33055.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤希平常就很积极哦」
[p page="【大藏游星】「尤希平常就很积"]
[faceimg file="朝日/ASA_F_5_0_04"]
[cm]
经过一番讨价还价，这种行为最后决定是一月进行一次，但做爱当天就不能画服装设计图了，所以我觉得频度再稍微减少一些也许更好。
[p page="经过一番讨价还价，这种行为最"]
[playse buf=0 storage="data12/ボイス/v_ufj33094.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星实在是太消极了，为什么？感觉不舒服吗？」
[p page="【尤希尔】「游星实在是太消极"]
[faceimg file="ユルシュール/UFJ_F_3_1_03"]
[playse buf=0 storage="data13/ボイス/v_asa33056.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我觉得很舒服哦，就算是我也有想要的时候」
[p page="【大藏游星】「我觉得很舒服哦"]
[faceimg file="朝日/ASA_F_5_0_03"]
[playse buf=0 storage="data12/ボイス/v_ufj33095.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「真的吗！？那为什么那个时候不对我说呢？」
[p page="【尤希尔】「真的吗！？那为什"]
[faceimg file="ユルシュール/UFJ_F_3_0_14"]
[playse buf=0 storage="data13/ボイス/v_asa33057.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为这里是樱公馆，说不定会被谁听到。再说这个房间也是向露娜大人借的，总觉得有种罪恶感……」
[p page="【大藏游星】「因为这里是樱公"]
[faceimg file="朝日/ASA_F_5_0_12"]
[playse buf=0 storage="data13/ボイス/v_asa33058.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「而且不知道什么时候就会有人来。不但萨莎小姐是这样，如果听到声音的话，露娜大人也可能会过来问」
[p page="【大藏游星】「而且不知道什么"]
[faceimg file="朝日/ASA_F_5_0_04"]
[playse buf=0 storage="data12/ボイス/v_ufj33096.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「理性的回答已经够了！」
[p page="【尤希尔】「理性的回答已经够"]
[faceimg file="ユルシュール/UFJ_F_3_1_05"]
[cm]
发火了。
[p page="发火了。"]
[playse buf=0 storage="data12/ボイス/v_ufj33097.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「明明想要让游星更加欲望全开地向我求欢……为什么你就是不明白呢」
[p page="【尤希尔】「明明想要让游星更"]
[faceimg file="ユルシュール/UFJ_F_3_0_06"]
[playse buf=0 storage="data12/ボイス/v_ufj33098.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星对于爱的行为太过保守了……」
[p page="【尤希尔】「游星对于爱的行为"]
[faceimg file="ユルシュール/UFJ_F_3_0_03"]
[cm]
容易采取守势，这是我的本性也说不定。
[p page="容易采取守势，这是我的本性也"]
[playse buf=0 storage="data12/ボイス/v_ufj33099.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「日本人自古以来就是这种气质呢，武士如此，大和抚子亦如此。不过话说回来，如果是因此让游星养成了耿直的性格的话，我倒是也不讨厌」
[p page="【尤希尔】「日本人自古以来就"]
[faceimg file="ユルシュール/UFJ_F_3_1_01"]
[playse buf=0 storage="data13/ボイス/v_asa33060.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我，是在曼彻斯特长大的哦」
[p page="【大藏游星】「我，是在曼彻斯"]
[faceimg file="朝日/ASA_F_5_0_07"]
[playse buf=0 storage="data12/ボイス/v_ufj33100.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「火大！」
[p page="【尤希尔】「火大！」"]
[quake time=260 timemode=ms hmax=10 vmax=10]
[faceimg file="ユルシュール/UFJ_F_3_1_05"]
[cm]
好像是觉得自己明明说了句好话却被我搅乱了。
[p page="好像是觉得自己明明说了句好话"]
[playse buf=0 storage="data12/ボイス/v_ufj33101.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼，虽然不管做了几次仍然心里有些抵触，不过只要想到是游星的身体——」
[p page="【尤希尔】「呼，虽然不管做了"]
[faceimg file="ユルシュール/UFJ_F_3_0_03"]
[cm]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[facehide]
[qlie tag="savefilter" arg="1"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj32a.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
[playse buf=0 storage="data12/ボイス/v_ufj33102.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「——啊呜」
[p page="【尤希尔】「——啊呜」"]
[playse buf=0 storage="data13/ボイス/v_asa33061.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯」
[p page="【大藏游星】「嗯」"]
[playse storage="data5/効果音/se207.ogg" buf="1" vol="50"]
[cm]
感受到湿滑的触感，下意识地将裙子掀起来一看，尤希正在做着贵族不应该做的行为。
[p page="感受到湿滑的触感，下意识地将"]
[playse buf=0 storage="data13/ボイス/v_asa33062.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔……要、要做这个吗？」
[p page="【大藏游星】「唔……要、要做"]
[playse buf=0 storage="data12/ボイス/v_ufj33103.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯—、唔—、呜—」是想表达自己嘴里含着东西没办法说话的意思吧，尤希摇了摇头。
[p page="【尤希尔】「嗯—、唔—、呜—"]
[playse buf=0 storage="data12/ボイス/v_ufj33104.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯啾……啾，啾……唔唔」
[p page="【尤希尔】「嗯啾……啾，啾…"]
[stopse buf="1"]
[cm]
这期间，尤希一直用舌头裹紧我身体的某部分并且舔弄着。说实话我很不擅长应对「这个」。看来我是不适应「被别人侍奉」的角色啊，比起被人侍奉更希望为别人效劳的心情使我产生了负疚感。
[p page="这期间，尤希一直用舌头裹紧我"]
[playse buf=0 storage="data12/ボイス/v_ufj33105.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔，啾……呼，唔……啾，啾……嗯」
[p page="【尤希尔】「唔，啾……呼，唔"]
[playse buf=0 storage="data12/ボイス/v_ufj33106.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾啾……嗯嗯，啾……啾……唔，唔……嗯啾」
[p page="【尤希尔】「啾啾……嗯嗯，啾"]
[playse buf=0 storage="data13/ボイス/v_asa33063.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤、尤希……那个，我也，来做吧？」她不断地摇着头，拒绝了我两人互相来做的提案。
[p page="【大藏游星】「尤、尤希……那"]
[playse buf=0 storage="data12/ボイス/v_ufj33107.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔嗯，唔嗯，啾……嗯，嗯，嗯……啾，啾，唔嗯」
[p page="【尤希尔】「唔嗯，唔嗯，啾…"]
[playse buf=0 storage="data12/ボイス/v_ufj33108.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾……嗯，啾，嗯……呼，嗯，啾……啾，啾……」
[p page="【尤希尔】「啾……嗯，啾，嗯"]
[playse buf=0 storage="data13/ボイス/v_asa33064.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……呼，嗯嗯……」这种缠绕的快感我也很不擅长应付。有种想要压抑下去的性欲正被人强行压榨出来的感觉，而把那种东西释放出的自己让我觉得很可怕。
[p page="【大藏游星】「嗯……呼，嗯嗯"]
[playse buf=0 storage="data12/ボイス/v_ufj33109.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，嗯，啾……嗯，啾，啾，嗯……呼，唔……啾，唔唔」
[p page="【尤希尔】「嗯，嗯，啾……嗯"]
[playse buf=0 storage="data12/ボイス/v_ufj33110.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾，嗯……啾，……啾！唔嗯，嗯……咕」
[p page="【尤希尔】「啾！啾，嗯……啾"]
[playse buf=0 storage="data12/ボイス/v_ufj33111.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「咳咳、咳咳……嗯，嗯嗯唔……」
[p page="【尤希尔】「咳咳、咳咳……嗯"]
[playse buf=0 storage="data13/ボイス/v_asa33065.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤，尤希？难受的话稍微休息一会儿也可以哦？」说完我才意识到，明明刚才因为态度消极被尤希提醒了，为什么我又开始顾虑了呢。
[p page="【大藏游星】「尤，尤希？难受"]
[playse buf=0 storage="data12/ボイス/v_ufj33112.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「要是这么顾虑我的话，能把假发取下来吗……？」
[p page="【尤希尔】「要是这么顾虑我的"]
[playse buf=0 storage="data13/ボイス/v_asa33066.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶，这个？」意外的提议，为什么她会有这种要求呢。
[p page="【大藏游星】「诶，这个？」意"]
[playse buf=0 storage="data13/ボイス/v_asa33067.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「为什么？你看啊，取下来的话之后再戴上也很花时间……」
[p page="【大藏游星】「为什么？你看啊"]
[playse buf=0 storage="data12/ボイス/v_ufj33113.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我喜欢平常状态的游星。现在这样，简直就像是在和女人发生关系一样」
[p page="【尤希尔】「我喜欢平常状态的"]
[playse buf=0 storage="data13/ボイス/v_asa33068.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我觉得重要的不是外表而是内在，不管我是什么打扮，都喜欢尤希哦」老实说，重新戴假发相当麻烦，所以我随口说了些敷衍的话。
[p page="【大藏游星】「我觉得重要的不"]
[playse buf=0 storage="data12/ボイス/v_ufj33114.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是这么回事吗……？嘛，算了，重要的是要让游星提起性欲。所以，接下来我要做得更激烈些了」
[p page="【尤希尔】「是这么回事吗……"]
[playse buf=0 storage="data13/ボイス/v_asa33069.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶」
[p page="【大藏游星】「诶」"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj32b.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33115.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾……嗯啾，嗯啾，啾嗯嗯！」
[p page="【尤希尔】「啾……嗯啾，嗯啾"]
[playse buf=0 storage="data13/ボイス/v_asa33070.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……！嗯，啊……！」尤希的手紧紧地握住了我的棒状物。然后开始就那样上下动了起来。被她这样对待之后，快感终于要抑制不住，而那快要迷失自我的感觉，也从跟快感不同的另一种意义上让我的身体颤抖起来。
[p page="【大藏游星】「嗯……！嗯，啊"]
[playse buf=0 storage="data13/ボイス/v_asa33071.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呀，不，要……那么激烈……」
[p page="【大藏游星】「呀，不，要……"]
[playse buf=0 storage="data12/ボイス/v_ufj33116.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾！嗯啾……呜！啾，啾……啾，唔嗯！」
[p page="【尤希尔】「啾！啾！嗯啾……"]
[playse buf=0 storage="data12/ボイス/v_ufj33117.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾，嗯，嗯……呼，唔，嗯，呜呜，啾！」完全不听我说话。不如说动作越发激烈了。
[p page="【尤希尔】「啾！啾，嗯，嗯…"]
[playse buf=0 storage="data12/ボイス/v_ufj33118.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯嗯……嗯呼呼」
[p page="【尤希尔】「嗯嗯……嗯呼呼」"]
[playse buf=0 storage="data13/ボイス/v_asa33072.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……」与此同时，尤希另一只手进一步向我不想被人触摸到的部位伸去。作为我的根本的袋子那部分。她纤细的手指淫靡地动作，轻轻地将我官能的部分不断玩弄着。
[p page="【大藏游星】「啊……」与此同"]
[playse buf=0 storage="data13/ボイス/v_asa33073.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔唔……那个，讨厌……嗯嗯！」玩弄那里，并不是为了让我射精，而是为了刺激我性欲的行动。也就是说，那本来不用做也可以的行为，那要融化我大脑的快感，就好像是在不断地消减着我纯真的部分一样，让我感觉非常害怕。但是我却连否定那个快感也做不到，把身体交给尤希的现在这个状态只能说是失策了。
[p page="【大藏游星】「唔唔……那个，"]
[playse buf=0 storage="data12/ボイス/v_ufj33119.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼嗯？呼呼呼呼……」尤希故意让唾液流到了我的命根上。我那不想让别人触碰的部位，被涂上了粘湿的唾液。她的手指也被唾液弄得黏糊糊的，闪着淫靡的光。在我说出不要之前，那能够增幅快感的粘液就已经保持着涂满命根的状态被她的手指搅弄着了。
[p page="【尤希尔】「呼嗯？呼呼呼呼…"]
[playse buf=0 storage="data13/ボイス/v_asa33074.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊！啊，呀，嗯嗯……呼，哇，呀……嗯！」
[p page="【大藏游星】「啊！啊，呀，嗯"]
[playse buf=0 storage="data12/ボイス/v_ufj33120.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾，嗯啾，啾……嗯啾，啾，啾！啾，嗯啾啾唔唔……」
[p page="【尤希尔】「啾！啾，嗯啾，啾"]
[playse buf=0 storage="data12/ボイス/v_ufj33121.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾，嗯嗯，啾啾……呼啊，嗯，啾……啾！啾！啾！」
[p page="【尤希尔】「啾，嗯嗯，啾啾…"]
[playse buf=0 storage="data13/ボイス/v_asa33075.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不要，等等……！已经，被你这样对待的话，马上就会……！」但是尤希没有等我。她的手握得更紧，用嘴巴爱抚着尖端。
[p page="【大藏游星】「不要，等等……"]
[playse buf=0 storage="data12/ボイス/v_ufj33122.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾！啾！啾！嗯嗯！啾嗯！」
[p page="【尤希尔】「啾！啾！啾！啾！"]
[playse buf=0 storage="data12/ボイス/v_ufj33123.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾！啾，嗯！啾啪！啾啪！啾唔唔唔……啾！」
[p page="【尤希尔】「啾！啾！啾，嗯！"]
[playse buf=0 storage="data12/ボイス/v_ufj33124.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾啪，呼，呼……嗯呼，啾！啾！啾……啾！啾啪！」
[p page="【尤希尔】「啾啪，呼，呼……"]
[playse buf=0 storage="data13/ボイス/v_asa33076.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈啊，啊……呀，嗯嗯……哈，啊啊！」双腿下意识地向外打开了。明明不想在恋人面前露出丢脸的样子，结果还是摆出了追求更多快乐的姿势，丢脸地将双腿打开了。
[p page="【大藏游星】「哈啊，啊……呀"]
[playse buf=0 storage="data12/ボイス/v_ufj33125.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯啾！啾啾……啾啪！啾唔，啾！嗯啾、啾唔唔唔……！」想要抱住尤希的头。但只有这点是绝对不能跨越的一条线，最终我成功地在贪求快乐的自己的心中，保留了最后一点理性。
[p page="【尤希尔】「嗯啾！啾啾……啾"]
[playse buf=0 storage="data13/ボイス/v_asa33077.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「要，射了……对不起，要射了……射了……！」
[p page="【大藏游星】「要，射了……对"]
[playse buf=0 storage="data12/ボイス/v_ufj33126.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾！啾！啾啪！啾啪！啾，啾，啾嗯！」
[p page="【尤希尔】「啾！啾！啾啪！啾"]
[playse buf=0 storage="data12/ボイス/v_ufj33127.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾啪！呼，呼……嗯啾！啾啪！啾啪！啾嗯……啾唔唔！」
[p page="【尤希尔】「啾啪！呼，呼……"]
[playse buf=0 storage="data13/ボイス/v_asa33078.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯！呀，哇……啊，啊啊啊啊啊！」
[p page="【大藏游星】「嗯！呀，哇……"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj32c.png"]
[playse buf=0 storage="data13/ボイス/v_asa33079.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，啊啊啊啊啊啊啊――……啊！」
[p page="【大藏游星】「啊，啊啊啊啊啊"]
[playse buf=0 storage="data12/ボイス/v_ufj33128.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼嗯！？咕嗯，嗯，咕……咕，咕，咕嗯……咕嗯」
[p page="【尤希尔】「呼嗯！？咕嗯，嗯"]
[playse buf=0 storage="data13/ボイス/v_asa33080.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，哈，哈……哈……啊，哈……啊啊……」
[p page="【大藏游星】「哈，哈，哈……"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[cm]
在尤希的……嘴里，射出来了……全身的力量一下子就跑掉了。要问我讨厌H哪点的话，就是这种时候无可避免的倦怠感让我讨厌。夺走了积极向上的活力，和今后行动的意志的这种虚脱感……家务也好，设计图也好，今天就都算了吧……会让自己产生这样的想法所以很讨厌。但是，这也舒服得令人不能自拔……我一边喘着粗气，一边握住了尤希的手。
[p page="在尤希的……嘴里，射出来了…"]
[playse buf=0 storage="data13/ボイス/v_asa33081.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢……那个，非常舒服……」向努力侍奉我的尤希道谢。虽然稍微有些蛮干，但尤希是为我着想才采取了这样的行动。
[p page="【大藏游星】「谢谢……那个，"]
[playse buf=0 storage="data13/ボイス/v_asa33082.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是，今天也就到此为止了吧……我什么都没能为尤希做，抱歉……」
[p page="【大藏游星】「但是，今天也就"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj32d.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33129.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啾……」
[p page="【尤希尔】「啾……」"]
[playse buf=0 storage="data13/ボイス/v_asa33083.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「！？」
[p page="【大藏游星】「！？」"]
[font size="40:40"]
[playse storage="data5/効果音/se811.ogg" buf="1"]
[cm]
吓到我了。要问为什么的话，那是因为尤希又开始吸起我刚刚才射过精的那个地方了。
[p page="吓到我了。要问为什么的话，那"]
[font size="24:24"]
[cm]
那舌头紧密缠绕，温暖湿滑的快感再次袭来。想象到自己正被吞下，我慌忙地摇起头。
[p page="那舌头紧密缠绕，温暖湿滑的快"]
[playse buf=0 storage="data13/ボイス/v_asa33084.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尢，尤希？今天你已经给我做过了，再继续的话……」
[p page="【大藏游星】「尢，尤希？今天"]
[playse buf=0 storage="data12/ボイス/v_ufj33130.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「感觉只差一点了……游星，马上就要被爱情所驱使向我索求了，刚刚我有种这样的感觉……」正中靶心。确实我刚才差点就要去主动索求了。差点就要抱住尤希的头，要求她「再用力点」了。而这个暴露了。这样下去的话，我就会像尤希计划的那样向她索求了。我们两个就会变成一整块性欲的结晶，像是要把彼此融化般地将身体交合纠缠在一起了。
[p page="【尤希尔】「感觉只差一点了…"]
[playse buf=0 storage="data12/ボイス/v_ufj33131.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯啾，嗯啾……唔嗯」那销魂的感触，正在不断地融化我身体的内部。这样下去的话理性要崩坏了……
[p page="【尤希尔】「嗯啾，嗯啾……唔"]
[playse buf=0 storage="data12/ボイス/v_ufj33132.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯啾，啾，唔唔……啾，啾……嗯呼呼呼」呜呜，好像被她看透了……在这种情况下，我想到了一个可以避开尤希的企图的方法。
[p page="【尤希尔】「嗯啾，啾，唔唔…"]
[playse buf=0 storage="data13/ボイス/v_asa33085.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤、尤希」
[p page="【大藏游星】「尤、尤希」"]
[playse buf=0 storage="data12/ボイス/v_ufj33133.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「怎么了？」
[p page="【尤希尔】「怎么了？」"]
[playse buf=0 storage="data13/ボイス/v_asa33086.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「能让我，主动来做吗？想要插进尤希的身体里」
[p page="【大藏游星】「能让我，主动来"]
[playse buf=0 storage="data12/ボイス/v_ufj33134.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶……真的吗！？」也就是由我来掌握主导权，从而避免太过淫靡的行为。我认为这是在保持理性的同时，完成爱的行为的办法。
[p page="【尤希尔】「诶……真的吗！？"]
[playse buf=0 storage="data12/ボイス/v_ufj33135.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星主动来索求我的身体真让人开心。你要怎么来做呢？可以的话，最好是能看见游星的脸的姿势」我的脸，不想被看到呢。虽然恋人有这样的要求，我还是转到尤希的背后去了。理所当然地被她抱怨了，但是因为我实在是太害羞了，所以抱歉啦。
[p page="【尤希尔】「游星主动来索求我"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj33a.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33136.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「仔细想想，这样的姿势总觉得我更害羞啊……」然后被她发现了。
[p page="【尤希尔】「仔细想想，这样的"]
[playse buf=0 storage="data12/ボイス/v_ufj33137.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈！而且这样的话就没办法接吻了！」
[p page="【尤希尔】「哈！而且这样的话"]
[playse storage="data5/効果音/se131.ogg" buf="2"]
[playse buf=0 storage="data13/ボイス/v_asa33087.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「现在脸上的表情稍微有点下流呢，对不起啦」
[p page="【大藏游星】「现在脸上的表情"]
[playse buf=0 storage="data12/ボイス/v_ufj33138.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游、游星的下流表情……？」在快要被快乐融化的时候，如果再被尤希甜美的话语引诱，我有种自己会陷落的预感，所以选择了这种姿势。
[p page="【尤希尔】「游、游星的下流表"]
[playse buf=0 storage="data12/ボイス/v_ufj33139.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「如果是那个认真的游星的淫荡表情的话，我想看！」
[p page="【尤希尔】「如果是那个认真的"]
[playse buf=0 storage="data13/ボイス/v_asa33088.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「在尤希的面前还是让我再多保持一会儿绅士的形象吧」虽说没有绅士会打扮成女仆的样子，不过我还处于爱做梦的年纪。那么……绅士的话，就必须避开突然乱来之类的粗暴举动呢。
[p page="【大藏游星】「在尤希的面前还"]
[playse buf=0 storage="data13/ボイス/v_asa33089.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么，我要来了」
[p page="【大藏游星】「那么，我要来了"]
[playse buf=0 storage="data12/ボイス/v_ufj33140.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊……游星他，自己有了这种想法」因为刚被尤希用嘴弄过，现在还保持着一定程度的硬度。一边用眼睛确认她入口的情况，一边将自己的前端压了上去
[p page="【尤希尔】「啊……游星他，自"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj33b.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33141.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯嗯……」唾液成为了润滑油，使我轻松地插进了尤希体内。不一会儿就连根部都没进去看不见了。
[p page="【尤希尔】「嗯嗯……」唾液成"]
[playse buf=0 storage="data13/ボイス/v_asa33090.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「全、全部插进去了……接下来要动了哦」
[p page="【大藏游星】「全、全部插进去"]
[playse buf=0 storage="data12/ボイス/v_ufj33142.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「虽然像这样跟游星一直结合在一起也很令人向往……」
[p page="【尤希尔】「虽然像这样跟游星"]
[playse buf=0 storage="data13/ボイス/v_asa33091.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那样虽说应该会很舒服，但时间上就没完没了了哦。再说，真保持现在这样睡一晚上的话，哪怕是夏天估计也会感冒的」
[p page="【大藏游星】「那样虽说应该会"]
[playse buf=0 storage="data12/ボイス/v_ufj33143.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「到这种时候还在担心健康问题吗，游星真是冷静呢」
[p page="【尤希尔】「到这种时候还在担"]
[playse buf=0 storage="data13/ボイス/v_asa33092.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为是绅士嘛」被她吃吃地笑了。明明我是稍微有些认真的，真过分。那就让她见识一下英国绅士的引导技巧吧。以让尤希说出「感觉非常棒」为目标，开始在她身体里做起往复运动。
[p page="【大藏游星】「因为是绅士嘛」"]
[playse buf=0 storage="data12/ボイス/v_ufj33144.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯！嗯嗯……呼……」
[p page="【尤希尔】「嗯！嗯嗯……呼…"]
[playse buf=0 storage="data12/ボイス/v_ufj33145.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，嗯……嗯！嗯嗯，哈，啊啊……嗯，嗯唔！」她开始吐露出甘甜的呻吟声。直到刚才都是我在接受尤希的服务，到现在终于有了在为尤希尽力服务的感觉。
[p page="【尤希尔】「啊，嗯……嗯！嗯"]
[playse buf=0 storage="data12/ボイス/v_ufj33146.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，不要……嗯，哈，呼……啊，啊啊，嗯……嗯嗯，呼呼……」
[p page="【尤希尔】「啊，不要……嗯，"]
[playse buf=0 storage="data13/ボイス/v_asa33093.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「笑，笑了……？」
[p page="【大藏游星】「笑，笑了……？"]
[playse buf=0 storage="data12/ボイス/v_ufj33147.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是的……一想到是自己喜欢的人在跟自己做，就觉得非常舒服……呼呼」总觉得今天的尤希很游刃有余啊。我觉得平常我也会再游刃有余一点。为了让她不因为闹别扭而乱来，我慢慢地，配合她的呼吸调整起插入的节奏。
[p page="【尤希尔】「是的……一想到是"]
[playse buf=0 storage="data12/ボイス/v_ufj33148.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……嗯，嗯，哈……啊，嗯……啊！啊啊，啊……」
[p page="【尤希尔】「嗯……嗯，嗯，哈"]
[playse buf=0 storage="data12/ボイス/v_ufj33149.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，啊……唔，嗯嗯……嗯，嗯！嗯嗯，哈，啊，啊啊啊！」
[p page="【尤希尔】「啊啊，啊……唔，"]
[playse buf=0 storage="data12/ボイス/v_ufj33150.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊嗯！啊，啊……嗯……呼，咕……嗯嗯嗯！啊嗯！啊！啊啊……」感觉不错啊，尤希的呼吸，和我的节奏配合起来了。慢慢地，我的快感也高涨起来。时不时地，尤希似乎是想要自己追求快感，自己把腰压过来前后动。虽然有这种程度的误差，但我还是很好地引导了自己的恋人。
[p page="【尤希尔】「啊嗯！啊，啊……"]
[playse buf=0 storage="data12/ボイス/v_ufj33151.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呀，呼，咕……嗯嗯嗯……嗯！嗯，哈……啊，啊啊啊，啊嗯……呀！呜，咕……」
[p page="【尤希尔】「呀，呼，咕……嗯"]
[playse buf=0 storage="data12/ボイス/v_ufj33152.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，呼啊，啊，嗯！好，舒服……啊，哈，有感，觉了……嗯！哈，呜，啊啊……」
[p page="【尤希尔】「哈，呼啊，啊，嗯"]
[playse buf=0 storage="data12/ボイス/v_ufj33153.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好，舒服……呼呼，配合着我的呼吸来动，真可爱……」
[p page="【尤希尔】「好，舒服……呼呼"]
[playse storage="data5/効果音/se811.ogg" buf="1"]
[cm]
被看穿了！
[p page="被看穿了！"]
[cm]
果然，努力靠的是平时积累起来的经验呢。临阵磨枪想要取得好结果，那只不过是狂妄的幻想。我深刻地学习到了这点。
[p page="果然，努力靠的是平时积累起来"]
[cm]
如果能让尤希高兴的话，哪怕是纸上谈兵也好，要去学习一下这方面行为的知识么。
[p page="如果能让尤希高兴的话，哪怕是"]
[playse buf=0 storage="data12/ボイス/v_ufj33154.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，呜，嗯嗯……咕、啊，哈，啊啊……嗯！啊、呜……」
[p page="【尤希尔】「嗯，呜，嗯嗯……"]
[stopse buf="1"]
[playse buf=0 storage="data12/ボイス/v_ufj33155.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，啊……哈！啊嗯！啊，啊啊，咕……啊，啊啊！啊嗯！」
[p page="【尤希尔】「啊，啊……哈！啊"]
[playse buf=0 storage="data13/ボイス/v_asa33094.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈……尤希……那个，好像，马上就要出来了……」英国绅士不会擅自射精。我觉得只有我一个人满足是不好的，所以把自己的情况告诉了尤希。
[p page="【大藏游星】「哈……尤希……"]
[playse buf=0 storage="data12/ボイス/v_ufj33156.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，啊啊，嗯，咕……好的，请吧……我的话，不管什么时候都……」
[p page="【尤希尔】「哈，啊啊，嗯，咕"]
[playse buf=0 storage="data12/ボイス/v_ufj33157.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，嗯……哈，啊啊！啊，呼啊，啊，啊……啊、啊啊啊」
[p page="【尤希尔】「嗯，嗯……哈，啊"]
[playse buf=0 storage="data12/ボイス/v_ufj33158.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，呀，啊……嗯，咕，啊啊，嗯啊，啊，啊啊……啊，呀，呜啊，啊，啊，啊啊！」
[p page="【尤希尔】「啊啊，呀，啊……"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data13/ボイス/v_asa33095.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，咕……射，射了……！」今天第二次的纯真的消失。我刚把自己的东西从尤希身体里拔出，从背后压迫着我的快感便迸发出来。
[p page="【大藏游星】「嗯，咕……射，"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj33c.png"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data12/ボイス/v_ufj33159.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，哈啊……！啊，嗯嗯，哈……哈，哈啊，哈，哈啊……」
[p page="【尤希尔】「啊，哈啊……！啊"]
[playse buf=0 storage="data13/ボイス/v_asa33096.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，咕……嗯，唔唔，哈……哈，咕……嗯，嗯嗯……」虽然最初是很有气势地飞射，但不久就变成了残渣般的液体，一滴一滴地垂落到尤希的身上。好舒服……但是，跟第一次比起来，有种「刹那般的快感」的感觉。
[p page="【大藏游星】「嗯，咕……嗯，"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj33d.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33160.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼呼……游星，到现在还在顾虑些什么吗……？」
[p page="【尤希尔】「呼呼……游星，到"]
[playse buf=0 storage="data13/ボイス/v_asa33097.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这、这种事你也能明白吗？」吓到我了。明明主动来做的我这边都还不能明白尤希的心情，像她这样把我的想法暴露出来，我不就更没办法游刃有余了么。
[p page="【大藏游星】「这、这种事你也"]
[playse buf=0 storage="data12/ボイス/v_ufj33161.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「倒也说不上是能明白，但以前毫无保留地互相渴求的时候，感觉你的动作更加忘我……那个，比如说菲利展那天教室里的那段时间」
[p page="【尤希尔】「倒也说不上是能明"]
[playse buf=0 storage="data12/ボイス/v_ufj33162.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「刚才的你是应该说畏手畏脚好呢，还是应该说瞻前顾后好呢……明明已经肌肤相亲过这么多次了」
[p page="【尤希尔】「刚才的你是应该说"]
[playse buf=0 storage="data13/ボイス/v_asa33098.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。想象起自己渴求这样的行为，沉浸其中的样子，有时就会觉得害怕……虽然不常有，但偶尔会觉得自己像是要堕落了一样」如果说这就是顾虑的话，第一次和第二次的快感之差，就如实地反映出了它的结果吧。这种行为的基本，大概有一部分就是看双方能够多么投入其中吧。想要向尤希展现出作为恋人的诚意的话，也许应该心无旁骛地追求快乐才对。
[p page="【大藏游星】「嗯。想象起自己"]
[playse buf=0 storage="data13/ボイス/v_asa33099.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果让你觉得我感情不够投入的话抱歉」
[p page="【大藏游星】「如果让你觉得我"]
[playse buf=0 storage="data12/ボイス/v_ufj33163.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不用道歉的。今天可以说是我单方面把游星卷进来了」
[p page="【尤希尔】「不用道歉的。今天"]
[playse buf=0 storage="data13/ボイス/v_asa33100.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「没有这回事，这种事是你情我愿的。嗯，互相触摸彼此身体的话，就会有种恋人的心情哦」
[p page="【大藏游星】「没有这回事，这"]
[playse buf=0 storage="data12/ボイス/v_ufj33164.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「为恋人圆场的游星我最喜欢了。来吧，接下来让我们开始相互疼爱吧」
[p page="【尤希尔】「为恋人圆场的游星"]
[playse buf=0 storage="data13/ボイス/v_asa33101.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「接下来！？」
[p page="【大藏游星】「接下来！？」"]
[playse storage="data5/効果音/se811.ogg" buf="2"]
[cm]
第三次我可做不到啊？为了表达这样的意思，我的头高速地摇了起来。看到我这副样子的尤希吃吃地笑了。
[p page="第三次我可做不到啊？为了表达"]
[playse storage="data5/効果音/se221.ogg" buf="2"]
[playse buf=0 storage="data12/ボイス/v_ufj33165.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星的脑子里已经完全被那方面的东西填满了呢，你觉得我最渴望的东西是什么？」
[p page="【尤希尔】「游星的脑子里已经"]
[playse buf=0 storage="data13/ボイス/v_asa33102.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，难道说……是接吻？」
[p page="【大藏游星】「啊，难道说……"]
[playse buf=0 storage="data12/ボイス/v_ufj33166.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「就是这样。难得像这样紧密地肌肤相亲，却完全没有接吻」
[p page="【尤希尔】「就是这样。难得像"]
[cm]
[faceimg show="true"]
[qlie tag="savefilter" arg="0"]
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[return]
[endif]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg10c.png"]
完全想象得出尤希气鼓鼓地撅起嘴的样子。想着不能让我的恋人保持这种脸部轮廓走形的样子，于是将她的身体转了过来。当我的脸凑近到她的正前方时，尤希高兴地吻了下去。一次又一次地或温柔或热情地吻着。吻这么多次的话，尤希应该也能暂时忘记露娜大人参加竞赛的事吧？
[p page="完全想象得出尤希气鼓鼓地撅起"]
[playse buf=0 storage="data13/ボイス/v_asa33103.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这样一来，从明天开始应该就能画很多设计图了呢」
[p page="【大藏游星】「这样一来，从明"]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_3_0_08.png"]
[faceimg file="朝日/ASA_F_5_0_07"]
[playse buf=0 storage="data12/ボイス/v_ufj33167.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不要说这种事啊。现在我还想再逃避现实一会儿」
[p page="【尤希尔】「不要说这种事啊。"]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_3_0_03.png"]
[playse buf=0 storage="data13/ボイス/v_asa33104.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「咦？你不是说过要用『激情』作为主题来创造新的设计吗？」
[p page="【大藏游星】「咦？你不是说过"]
[faceimg file="朝日/ASA_F_5_0_01"]
[playse buf=0 storage="data12/ボイス/v_ufj33168.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「因为很可能做出淫秽的衣服，所以我放弃了。下次的主题就定成是『亲吻』了」
[p page="【尤希尔】「因为很可能做出淫"]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_3_1_00.png"]
[playse buf=0 storage="data13/ボイス/v_asa33105.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这个……只是把你现在想要做的东西说出来而已吧」
[p page="【大藏游星】「这个……只是把"]
[faceimg file="朝日/ASA_F_5_0_05"]
[cm]
虽然我觉得自己说的一点不错，不过因为嘴被尤希的吻堵住了，所以什么都说不出来了。
[p page="虽然我觉得自己说的一点不错，"]
[layopt layer=2 page=fore visible=false]
[cm]
真的没问题么，菲利展的设计。
[p page="真的没问题么，菲利展的设计。"]
[cm]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/アフター/u32_01a.ks" target="*MAIN"]
