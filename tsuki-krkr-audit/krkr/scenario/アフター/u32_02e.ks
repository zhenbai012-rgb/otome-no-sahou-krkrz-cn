; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"让我们相爱吧（玛丽莲·梦露同名电影）\"|\"9月上旬\""]
[eval exp='global.SceneName = "让我们相爱吧（玛丽莲·梦露同名电影）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/u32_03a.ks" target="*MAIN"]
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
[image layer=base page=fore storage="data2/画像/bg/bg07d.png"]
那之后，我们在精疲力竭之前都一直紧紧地在床上拥抱着，翻滚着。感觉大概在床上嬉闹了一个小时左右，但因为本来开始的就很迟，等回过神来的时候时间已经相当晚了。虽然我说了时间不早差不多该回去了的话，但尤希似乎还想继续撒娇，完全不想离开床单。
[p page="那之后，我们在精疲力竭之前都"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[facehide]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj36a.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[playse buf=0 storage="data12/ボイス/v_ufj33375.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「干劲……」
[p page="【尤希尔】「干劲……」"]
[playse buf=0 storage="data12/ボイス/v_ufj33376.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「提不起来啊……」又恢复原状了。跟我做爱的时候，明明还积极向上充满干劲来着……为什么就变成这样了呢。
[p page="【尤希尔】「提不起来啊……」"]
[playse buf=0 storage="data13/ボイス/v_asa33363.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「设计方面也提不起干劲吗？那可真头疼了」
[p page="【大藏游星】「设计方面也提不"]
[playse buf=0 storage="data12/ボイス/v_ufj33377.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不，不如说想象力正活跃地涌动着，只是不想走到自己的房间去而已」
[p page="【尤希尔】「不，不如说想象力"]
[playse buf=0 storage="data13/ボイス/v_asa33364.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那也足够成问题了」
[p page="【大藏游星】「那也足够成问题"]
[playse buf=0 storage="data12/ボイス/v_ufj33378.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「没办法吧。像那样激烈地相互疼爱过之后，在要离开游星的时候，会提不起干劲是理所当然的吧」
[p page="【尤希尔】「没办法吧。像那样"]
[playse buf=0 storage="data13/ボイス/v_asa33365.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这个，跟说『今后都不要再做爱了』是同一个意思哦？」
[p page="【大藏游星】「这个，跟说『今"]
[playse buf=0 storage="data12/ボイス/v_ufj33379.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那我会死的……」尤希开始呜呜地装哭。虽然表现得很夸张，但是尤希说出来就很不可思议地有种说服力。并不是因为食物，而是因为心灵饥饿而死，这种情况在医学上有专门的名称么。
[p page="【尤希尔】「那我会死的……」"]
[playse buf=0 storage="data13/ボイス/v_asa33366.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果能让尤希提起干劲的话，现在不管多少次我都会去吻你的」
[p page="【大藏游星】「如果能让尤希提"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj36b.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33380.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「真的吗？」还没有名称的医学心病马上就被治好了，「治疗法：恋人的吻」，真是种充满浪漫的病啊。
[p page="【尤希尔】「真的吗？」还没有"]
[playse buf=0 storage="data12/ボイス/v_ufj33381.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是这样的话，就必须要你把我送到房间去了。不然的话，我会在中途筋疲力尽倒下的」
[p page="【尤希尔】「但是这样的话，就"]
[playse buf=0 storage="data13/ボイス/v_asa33367.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「在、在樱公馆的走廊里我可是不会去吻你的哦？不如说，是根本做不到啊」
[p page="【大藏游星】「在、在樱公馆的"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj36a.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33382.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那，你要我怎么回房间去嘛，到早上的话可是会很冷的哦」故意刁难也要有个度啊。今后，还是不要在我的房间里和尤希亲热了。
[p page="【尤希尔】「那，你要我怎么回"]
[playse buf=0 storage="data12/ボイス/v_ufj33383.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，本来，美妙的未来要到一年半之后才会来临就足够让人忧郁了。一想到那种幸福要等到毕业之后，我的胸口就非常难过，甚至想要每秒每分每时都接吻了」
[p page="【尤希尔】「哈，本来，美妙的"]
[playse buf=0 storage="data13/ボイス/v_asa33368.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，对啊。刚刚也说过，考虑下毕业之后的事，不就会打起精神来了吗？」
[p page="【大藏游星】「啊，对啊。刚刚"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj36b.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33384.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……虽然也很让人憧憬，但那是很久之后的事了。而且，我是不擅长忍耐的孩子，一想到和游星共同生活的日子，就会更加坐不住了」
[p page="【尤希尔】「嗯……虽然也很让"]
[playse buf=0 storage="data12/ボイス/v_ufj33385.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「能拥有共同的寝室的话，就不用再像这样考虑告别的瞬间了。啊啊。和深爱的人同床共眠，一起迎来第二天的朝阳，真是太美妙了」
[p page="【尤希尔】「能拥有共同的寝室"]
[playse buf=0 storage="data13/ボイス/v_asa33369.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是今天在这里睡可是不行的哦？因为很累了，我可没有比八千代小姐起得更早的自信，被发现的话就没办法解释了」
[p page="【大藏游星】「但是今天在这里"]
[playse buf=0 storage="data12/ボイス/v_ufj33386.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呜呜，明明要是没有瑞穗的情况在，就算是挑明了说我们是女性情侣也没关系的」
[p page="【尤希尔】「呜呜，明明要是没"]
[playse buf=0 storage="data13/ボイス/v_asa33370.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「就算把那个挑明了，也完全构不成在一个房间里一直待到早上的理由吧」
[p page="【大藏游星】「就算把那个挑明"]
[playse buf=0 storage="data12/ボイス/v_ufj33387.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这样的话，果然只能等到毕业之后了么」尤希撒着娇又缩回被子里去了。这么看来，只要等她体力恢复，就会回房间去吧。但是，就算是我，也有着和尤希一样的，想要一同迎来清晨的想法。暑假去瑞士的时候，在让梅尔家公馆是各自住在不同的地方，所以大概要忍到下次寒假了吧。
[p page="【尤希尔】「这样的话，果然只"]
[playse buf=0 storage="data12/ボイス/v_ufj33388.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是，真的非常期待呢」
[p page="【尤希尔】「但是，真的非常期"]
[playse buf=0 storage="data13/ボイス/v_asa33371.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯？」
[p page="【大藏游星】「嗯？」"]
[playse buf=0 storage="data12/ボイス/v_ufj33389.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我过去一直只是向祖父撒娇，跟家人的关系说不上非常好」
[p page="【尤希尔】「我过去一直只是向"]
[playse buf=0 storage="data13/ボイス/v_asa33372.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我在的时候，尤希和家人们倒是也都在很正常地交谈呢。跟双亲和兄弟姐妹们的交流也很正常呢」
[p page="【大藏游星】「我在的时候，尤"]
[playse buf=0 storage="data12/ボイス/v_ufj33390.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「也不是说关系很差，只是关系算不上很好而已。所以说只有家人在一起的时候，我们不怎么会交谈」
[p page="【尤希尔】「也不是说关系很差"]
[playse buf=0 storage="data12/ボイス/v_ufj33391.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「只是因为游星是大藏家的人，大家才特殊对待了而已」
[p page="【尤希尔】「只是因为游星是大"]
[playse buf=0 storage="data13/ボイス/v_asa33373.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「就是这样啊，我也是。在家族之中，除了妹妹里想奈，也不怎么能跟其他人说话哦」出身的特殊环境，在这种情况下总会成为问题。
[p page="【大藏游星】「就是这样啊，我"]
[playse buf=0 storage="data12/ボイス/v_ufj33392.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我想要个更加开朗的家庭。我想要把和游星的家庭，构建成家族成员可以笑着交谈，温暖而幸福的一家」
[p page="【尤希尔】「我想要个更加开朗"]
[playse buf=0 storage="data13/ボイス/v_asa33374.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「还真是说到很久以后的事情了呢」
[p page="【大藏游星】「还真是说到很久"]
[playse buf=0 storage="data12/ボイス/v_ufj33393.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「所以，作为提前预习，到瑞士时在我家公馆里一起和睦生活吧。感觉每天都会很快乐呢」
[p page="【尤希尔】「所以，作为提前预"]
[playse buf=0 storage="data13/ボイス/v_asa33375.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「说起这个，要把在让梅尔家公馆居住作为前提吗？就算要去瑞士，我也觉得两个人一起找个其他地方住，感觉会更自由些呢」
[p page="【大藏游星】「说起这个，要把"]
[playse buf=0 storage="data12/ボイス/v_ufj33394.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嘛，虽然我想这个还要看未来上大学或者是工作的情况而定，不过因为祖父大人他好像相当中意游星，大概会主动要求游星来公馆住吧」我到底是哪点让他如此看重呢，虽然浮现出了这个疑问，不过答案也非常简单。人们对他人的评价，总是最容易受从自己亲密的人那里听来的传闻影响也就是说，哥哥大人和尤希，在让梅尔伯爵面前把我的形象极力地称赞过一番。这样的话，虽说一开始会招来其他家族成员严厉的目光，但去向老爷子撒娇也是可以的吧。老实说，我非常向往能有个可以叫成是「爷爷」的亲人。
[p page="【尤希尔】「嘛，虽然我想这个"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj36c.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33395.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星？」
[p page="【尤希尔】「游星？」"]
[playse buf=0 storage="data13/ボイス/v_asa33376.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，对不起。听到你说的话，我也期待起来了」
[p page="【大藏游星】「啊，对不起。听"]
[playse buf=0 storage="data12/ボイス/v_ufj33396.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「期待？游星也是吗？这样的话未来肯定是只有光明这一种可能了」
[p page="【尤希尔】「期待？游星也是吗"]
[playse buf=0 storage="data13/ボイス/v_asa33377.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也这么觉得，但是为了让未来变得更加光明，就不能只是去叨扰，而要带上非常棒的礼物凯旋而归呢」
[p page="【大藏游星】「我也这么觉得，"]
[playse buf=0 storage="data12/ボイス/v_ufj33397.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那也就是说——」
[p page="【尤希尔】「那也就是说——」"]
[playse buf=0 storage="data13/ボイス/v_asa33378.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。虽然其他的选择也有很多，不过现在首先是眼前的东西」拿下菲利展的最优秀奖吧。因为不用说得那么明白她也会懂，我只是微笑着点了点头。
[p page="【大藏游星】「嗯。虽然其他的"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj36b.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33398.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我明白了」然后，那名为光明未来的目标，成为了她最好的前进动力。
[p page="【尤希尔】「我明白了」然后，"]
[playse buf=0 storage="data12/ボイス/v_ufj33399.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星，我提起干劲了。从明天开始，我会再次埋头于菲利展的服装设计」
[p page="【尤希尔】「游星，我提起干劲"]
[playse buf=0 storage="data12/ボイス/v_ufj33400.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但今天也是，在那些尚未考虑成型的设计之中，缺少了某个要素」
[p page="【尤希尔】「但今天也是，在那"]
[playse buf=0 storage="data12/ボイス/v_ufj33401.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「肯定，只看到光明的未来也是不行的。想要在菲利展取得胜利……想要胜过身为我最棒的对手的那孩子所需要的要素，是现在已经久违了的、将胜利的荣耀握在手中的欣喜记忆」
[p page="【尤希尔】「肯定，只看到光明"]
[playse buf=0 storage="data13/ボイス/v_asa33379.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。就是为了这个，我才也做了让你参加服装竞赛的准备。我之后会把自己关在工作室里一段时间，敬请期待两周之后吧」
[p page="【大藏游星】「嗯。就是为了这"]
[playse buf=0 storage="data13/ボイス/v_asa33380.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「虽然优胜应该没那么一帆风顺，但尤希的设计非常出色，我充满信心」
[p page="【大藏游星】「虽然优胜应该没"]
[playse buf=0 storage="data12/ボイス/v_ufj33402.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是，自信过剩的游星也很有魅力」万一败了的情况就等到那时候再考虑吧。虽说曾经赢过一次，我们现在是在向那个露娜大人发起挑战。一点一滴地为能在那个时候全力挑战做好准备吧。
[p page="【尤希尔】「是，自信过剩的游"]
[cm]
[faceimg show="true"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg07d.png"]
是觉得话已经说完了么，尤希从床上起身，开始束起自己的头发。
[p page="是觉得话已经说完了么，尤希从"]
[playse buf=0 storage="data12/ボイス/v_ufj33403.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那么，既然已经被游星鼓起了干劲，之后就只剩下洗个淋浴回房间睡觉了」
[p page="【尤希尔】「那么，既然已经被"]
[layopt layer=2 page=fore visible=false]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「…………」
[p page="【尤希尔】「…………」"]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data12/立ち絵/ユルシュール/ufj_l_1_0_03.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33404.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶，之后我必须要一个人走到浴室，一个人回房间去才行吗？诶？」
[p page="【尤希尔】「诶，之后我必须要"]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data9/立ち絵/ユルシュール/ufj_l_5_0_07.png"]
[playse buf=0 storage="data13/ボイス/v_asa33381.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我会把你送到浴场去哦。但是，在消耗了体力之后，再换上女装果然很麻烦呢」
[p page="【大藏游星】「我会把你送到浴"]
[faceimg file="大蔵遊星/ASA_F_4_1_00"]
[playse buf=0 storage="data12/ボイス/v_ufj33405.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊……明明之前我一直都只是在房间目送而已，游星你却要如此辛劳……之后也要好好考虑一下场所了呢」
[p page="【尤希尔】「啊啊……明明之前"]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/ユルシュール/ufj_l_5_0_03.png"]
[cm]
嗯，所以不要在樱公馆做了吧。虽然我这么想，但是替代方案也不怎么找得到。
[p page="嗯，所以不要在樱公馆做了吧。"]
[cm]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/アフター/u32_03a.ks" target="*MAIN"]
