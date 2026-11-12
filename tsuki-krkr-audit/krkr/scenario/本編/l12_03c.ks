; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"我们的明天\"|\"12月下旬\""]
[eval exp='global.SceneName = "我们的明天"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/l12_04a.ks" target="*MAIN"]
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
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_bl.png"]
[facehide]
在那之后，过了一会我就睡着了。我并没有要睡觉的打算，因为我不想浪费与露娜在一起的时间，哪怕一秒钟。但是我已经到了极限，加上体力所剩无几，最主要的是露娜的手抚摸着我太舒服了，最后我还是睡着了。可是不管怎么样，我还是想和露娜说话。虽然眼皮沉重不堪，不过不管我打多少次瞌睡，最后都能恢复意识。我虽然做好了下次打瞌睡的时候，会到第二天早上都起不来的觉悟，不过……
[p page="在那之后，过了一会我就睡着了"]
[cm]
[cm]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun10a.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[playse buf=0 storage="data1/ボイス/v_lun4614.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这样我不就和娼妇一样了么」
[p page="【樱小路露娜】「这样我不就和"]
[playse buf=0 storage="data14/ボイス/v_yuu0640.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「娼妇？」我眼前的天使说出了表里不一的话语，所以我反问了回去。
[p page="【大藏游星】「娼妇？」我眼前"]
[playse buf=0 storage="data1/ボイス/v_lun4615.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「过来了、被抱住、拿了报酬就回去，这简直就是娼妇」
[p page="【樱小路露娜】「过来了、被抱"]
[playse buf=0 storage="data14/ボイス/v_yuu0641.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为有爱，所以我认为这与娼妇的行为完全不同」
[p page="【大藏游星】「因为有爱，所以"]
[playse buf=0 storage="data1/ボイス/v_lun4616.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「她们也是有爱的，虽然一夜情和至死不渝有所不同罢了」
[p page="【樱小路露娜】「她们也是有爱"]
[playse buf=0 storage="data14/ボイス/v_yuu0642.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但我们是恋人吧？而且也认真地告白过了，那么恋人和娼妇到底有何不同？」
[p page="【大藏游星】「但我们是恋人吧"]
[playse buf=0 storage="data1/ボイス/v_lun4617.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「区别不就是第二天有没有一起迎来清晨吗」
[p page="【樱小路露娜】「区别不就是第"]
[playse buf=0 storage="data14/ボイス/v_yuu0643.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这个，我想两边都差不多……」
[p page="【大藏游星】「这个，我想两边"]
[playse buf=0 storage="data1/ボイス/v_lun4618.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「拿了报酬，工作也随之结束，之后就没必要看到恋人的脸了吧，但不包括回头客」不要拘泥于这种话题啊，难道是因为和我睡过了，所以闹别扭？
[p page="【樱小路露娜】「拿了报酬，工"]
[playse buf=0 storage="data14/ボイス/v_yuu0644.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果盯着你的睡脸，会因为过于耀眼，让我不得不闭上双眼。绝对不是打瞌睡」
[p page="【大藏游星】「如果盯着你的睡"]
[playse buf=0 storage="data1/ボイス/v_lun4619.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「为什么你突然变得像冒牌意大利人一样，完全不绅士了」
[p page="【樱小路露娜】「为什么你突然"]
[playse buf=0 storage="data1/ボイス/v_lun4620.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我并没有因为你睡着了而生气，说娼妇是为了偷偷跑到你这里而用的理由」
[p page="【樱小路露娜】「我并没有因为"]
[playse buf=0 storage="data14/ボイス/v_yuu0645.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「理由？比起这个，你说偷偷跑到我这里？」
[p page="【大藏游星】「理由？比起这个"]
[playse buf=0 storage="data1/ボイス/v_lun4621.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「为了到这来，我用了点强硬的手段。假装自己是里想奈的朋友来这里玩，我想要熟悉这个作战计划就一定要先见她，不然什么都没用」
[p page="【樱小路露娜】「为了到这来，"]
[playse buf=0 storage="data1/ボイス/v_lun4622.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我取了个叫月路樱的假名。虽然若是让那个代理校长听到，立刻就会露馅，但我想还是一天的话还是能蒙混过去的。如果不能一次性让里想奈明白的话，那就没有意义了」
[p page="【樱小路露娜】「我取了个叫月"]
[playse buf=0 storage="data1/ボイス/v_lun4623.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「相当麻烦啊。不管怎么说，这模样肯定会遭到怀疑的，所以我套上了假发，最后连彩色隐形眼镜都带上了。我还化了自己最不擅长的妆，这都是为了让自己的肤色变得更深」原来如此……这样的话，说不定可以骗过只知道名字和照片的管理员和仆从了。这特殊的外貌反而立了功，不过。
[p page="【樱小路露娜】「相当麻烦啊。"]
[playse buf=0 storage="data14/ボイス/v_yuu0646.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜……没有弄伤你的肌肤就好」
[p page="【大藏游星】「露娜……没有弄"]
[playse buf=0 storage="data1/ボイス/v_lun4624.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我做过过敏试验，只有一天的话估计没问题。比起这个来，快点夸夸我下的这番功夫」
[p page="【樱小路露娜】「我做过过敏试"]
[playse buf=0 storage="data14/ボイス/v_yuu0647.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，谢谢」
[p page="【大藏游星】「嗯，谢谢」"]
[playse buf=0 storage="data1/ボイス/v_lun4625.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「还有，我见过一次里想奈，但是她好像是在你的房间里帮忙做衣服。在此期间，我在她的房间里待命，到这里来用了点强硬的手段」
[p page="【樱小路露娜】「还有，我见过"]
[playse buf=0 storage="data14/ボイス/v_yuu0648.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「强硬？」
[p page="【大藏游星】「强硬？」"]
[playse buf=0 storage="data1/ボイス/v_lun4626.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「里想奈出门后，我为了继续留在她的房间里而骗了仆从，之后里想奈以想在你出发去英国之前夺去你的童贞为由与我交涉」
[p page="【樱小路露娜】「里想奈出门后"]
[playse buf=0 storage="data14/ボイス/v_yuu0649.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「咕」
[p page="【大藏游星】「咕」"]
[quake time=260 timemode=ms hmax=10 vmax=10]
[playse storage="data5/効果音/se135.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun4627.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「她说只剩下一天，请向哥哥保密……本人，也就是你似乎也希望如此，所以想在日本的最后一天创造出美好的回忆。我是只要给我相应的好处就会答应的人，因为这些话和贿赂，所以我就同意了」那么我就要被露娜上了，假装成里想奈的仆从。嗯，实际上我已经被上了。
[p page="【樱小路露娜】「她说只剩下一"]
[playse buf=0 storage="data1/ボイス/v_lun4628.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以，我从里想奈那拿了备用钥匙后就来你这了」
[p page="【樱小路露娜】「所以，我从里"]
[playse buf=0 storage="data1/ボイス/v_lun4629.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「制服在这一环节中起了很大的用处，如果明天早上没办法回去的话，我就准备直接拿着衣服去学校」
[p page="【樱小路露娜】「制服在这一环"]
[stopse buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun4630.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「想要瞒住你哥哥，多半的理由是因为我是他学校里的学生，若是暴露了援交这事而导致退学的话，我会很困扰的。所以你要好好帮我保密啊」
[p page="【樱小路露娜】「想要瞒住你哥"]
[playse buf=0 storage="data14/ボイス/v_yuu0650.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这真是……给您添麻烦了」我因为给她添了麻烦，所以向她道歉，之后露娜扑哧地笑了起来。
[p page="【大藏游星】「这真是……给您"]
[playse buf=0 storage="data1/ボイス/v_lun4631.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我这边也对不起了，事先没能联络你」
[p page="【樱小路露娜】「我这边也对不"]
[playse buf=0 storage="data14/ボイス/v_yuu0651.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，唔嗯，没有。我很高兴」
[p page="【大藏游星】「啊，唔嗯，没有"]
[playse buf=0 storage="data1/ボイス/v_lun4632.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「现在才跟你说，真是对不起」
[p page="【樱小路露娜】「现在才跟你说"]
[playse buf=0 storage="data14/ボイス/v_yuu0652.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我这边才是，没有采取任何对策真是对不起。我一出门就会有人监视所以没办法寄信给你……手机也被抢走，网上通信也全部都被限制住了。里想奈也和我一样」
[p page="【大藏游星】「我这边才是，没"]
[playse buf=0 storage="data14/ボイス/v_yuu0653.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「所以我就一个劲地制作衣服……我认为露娜的话一定会想办法来拿走的」
[p page="【大藏游星】「所以我就一个劲"]
[playse buf=0 storage="data1/ボイス/v_lun4633.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯。能够来得及真是太好了。一个人很不安吧？」
[p page="【樱小路露娜】「嗯。能够来得"]
[playse buf=0 storage="data14/ボイス/v_yuu0654.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我认为如果这次不行的话，还会有下次的。所以一点都不害怕」
[p page="【大藏游星】「我认为如果这次"]
[playse buf=0 storage="data1/ボイス/v_lun4634.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是完全得不到连络而且还只有一个人……心里会很不安吧？」
[p page="【樱小路露娜】「但是完全得不"]
[playse buf=0 storage="data14/ボイス/v_yuu0655.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……嗯。只有一次，真的只有那么一次，我那时这样想过如果就这样见不到面的话我该怎么办」
[p page="【大藏游星】「……嗯。只有一"]
[playse buf=0 storage="data1/ボイス/v_lun4635.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「抱歉」露娜抱紧了我的双臂。这份温暖让我再次确认这不是梦。
[p page="【樱小路露娜】「抱歉」露娜抱"]
[playse buf=0 storage="data1/ボイス/v_lun4636.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也要为没能采取对策而道歉。和你不一样的是，我没能赶上」
[p page="【樱小路露娜】「我也要为没能"]
[playse buf=0 storage="data14/ボイス/v_yuu0656.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「没能赶上……？」
[p page="【大藏游星】「没能赶上……？"]
[playse buf=0 storage="data1/ボイス/v_lun4637.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「对了。从萨莎那听说之后，我想让你的实力能够得到那个代理校长的认同，所以我开始动手做衣服了」
[p page="【樱小路露娜】「对了。从萨莎"]
[playse buf=0 storage="data11/ボイス/v_asa3353.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……？」第一次听说这事，而且名波小姐也从来没有提过。
[p page="【小仓朝日】「诶……？」第一"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=13 page=fore visible=false]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg08c.png"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[playse buf=0 storage="data1/ボイス/v_lun4638.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你当初画的服装设计图不是还在吗？我就照着那个开工了，因为你不在，所以我就用了你的纸样」
[p page="【樱小路露娜】「你当初画的服"]
[faceimg file="ルナ/LUN_F_0_0_00"]
[playse buf=0 storage="data1/ボイス/v_lun4639.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「如果用你的设计图拿到了最优秀奖，我想那个男人一定会对你刮目相看的」
[p page="【樱小路露娜】「如果用你的设"]
[faceimg file="ルナ/LUN_F_0_0_09"]
[cm]
我也是那么想的……露娜应该也不会轻易放弃的。
[p page="我也是那么想的……露娜应该也"]
[playse buf=0 storage="data1/ボイス/v_lun4640.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是我与你完全不可同日而语。我连剪裁布料都做不好，更不要说一个人试缝完成了」
[p page="【樱小路露娜】「但是我与你完"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_06.png"]
[faceimg file="ルナ/LUN_F_0_0_00"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg04a.png"]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_2_0_06.png"]
[layopt layer=3 page=fore left=$right top=0]
[layopt layer=3 page=fore visible=true]
[layopt layer=3 page=fore visible=true]
[image layer=3 page=fore storage="dpng_fixed/data12/立ち絵/花之宮瑞穂/miz_s_2_1_01.png"]
[layopt layer=4 page=fore left=$left top=0]
[layopt layer=4 page=fore visible=true]
[layopt layer=4 page=fore visible=true]
[image layer=4 page=fore storage="dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_2_0_01.png"]
[playse buf=0 storage="data1/ボイス/v_lun4641.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「即使低头拜托大家，无论是凑、尤希还是瑞穗，都没办法像你那样游刃有余吧？做出来的衣服都不怎么样，跟你的完全没法比」
[p page="【樱小路露娜】「即使低头拜托"]
[faceimg file="ルナ/LUN_F_0_0_03"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=13 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun10a.png"]
[facehide]
[playse buf=0 storage="data1/ボイス/v_lun4642.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「抱歉」
[p page="【樱小路露娜】「抱歉」"]
[playse buf=0 storage="data14/ボイス/v_yuu0657.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这种事……闻所未闻。凑大失所望，尤希尔大人垂头丧气……瑞穗大人愤愤不平」
[p page="【大藏游星】「这种事……闻所"]
[playse buf=0 storage="data1/ボイス/v_lun4643.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「全都是事实。凑鼓励着我们，尤希以她自己的方式在思考解决的办法。瑞穗虽然很受伤，但是绝对没有讨厌你」
[p page="【樱小路露娜】「全都是事实。"]
[playse buf=0 storage="data1/ボイス/v_lun4644.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以我以想要做衣服为由拜托她们的时候，大家都同意帮助我了。为了把你带回樱公馆，她们都给了我帮助」
[p page="【樱小路露娜】「所以我以想要"]
[playse buf=0 storage="data1/ボイス/v_lun4645.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「本来不把这件事情告诉你，是为了不让你抱有期待。不能因为你对这边抱有期待，而让你的心情得到缓和。让你一人那么辛苦，我真是个残忍的恋人」
[p page="【樱小路露娜】「本来不把这件"]
[playse buf=0 storage="data14/ボイス/v_yuu0658.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「完全没有这回事……露娜所说的是对的。现在知道了这件事，我说不定会向你撒娇」
[p page="【大藏游星】「完全没有这回事"]
[playse buf=0 storage="data14/ボイス/v_yuu0659.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢……对我那么严格，真是谢谢。多亏了这份严格，才让我干到了最后。虽然还有一步之遥」
[p page="【大藏游星】「谢谢……对我那"]
[playse buf=0 storage="data1/ボイス/v_lun4646.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不要说什么一步之遥，你应该马上就能踏出那一步吧」
[p page="【樱小路露娜】「不要说什么一"]
[playse buf=0 storage="data1/ボイス/v_lun4647.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「果然单凭我一个人什么都做不到。明明约好下次见面时要变得坚强起来，真是惭愧」
[p page="【樱小路露娜】「果然单凭我一"]
[playse buf=0 storage="data14/ボイス/v_yuu0660.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不对啊……」
[p page="【大藏游星】「不对啊……」"]
[cm]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun10b.png"]
不知何时，我开始泪流满面了。作为一个男人，在女朋友面前哭泣，这是何等的差劲。但是，我却停不下来。
[p page="不知何时，我开始泪流满面了。"]
[playse buf=0 storage="data14/ボイス/v_yuu0661.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜居然会为了我去低头求人……我完全没有想到露娜你会变得那么坚强」
[p page="【大藏游星】「露娜居然会为了"]
[playse buf=0 storage="data14/ボイス/v_yuu0662.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢……我好高兴，露娜居然为了如此尽心尽力……」
[p page="【大藏游星】「谢谢……我好高"]
[playse buf=0 storage="data1/ボイス/v_lun4648.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也是同样的心情，感谢你一直为我尽心尽力」
[p page="【樱小路露娜】「我也是同样的"]
[playse buf=0 storage="data14/ボイス/v_yuu0663.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「大家齐心协力帮助我，我好高兴……」
[p page="【大藏游星】「大家齐心协力帮"]
[playse buf=0 storage="data1/ボイス/v_lun4649.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「大家都很喜欢你，现在也是很希望你能回来」
[p page="【樱小路露娜】「大家都很喜欢"]
[playse buf=0 storage="data14/ボイス/v_yuu0664.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不光是这样……因为，大家都喜欢露娜……因为不想向露娜示弱，所以才会帮你的」我完全没有想到流泪会如此消耗体力。尽管如此，依然泪流不止。现在我连睁开眼皮的力量都没了，我在露娜的怀里如同婴儿一样哭泣着。
[p page="【大藏游星】「不光是这样……"]
[playse buf=0 storage="data14/ボイス/v_yuu0665.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢……」
[p page="【大藏游星】「谢谢……」"]
[playse buf=0 storage="data14/ボイス/v_yuu0666.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我喜欢的人，和我有着同样的心情，谢谢……」
[p page="【大藏游星】「我喜欢的人，和"]
[playse buf=0 storage="data14/ボイス/v_yuu0667.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「对我而言，最重要的大家啊，和我展望着同样的未来，谢谢……」
[p page="【大藏游星】「对我而言，最重"]
[playse buf=0 storage="data14/ボイス/v_yuu0668.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「大家……喜欢着我喜欢的人，谢谢……」
[p page="【大藏游星】「大家……喜欢着"]
[playse buf=0 storage="data1/ボイス/v_lun4650.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「接下来就交给我吧」
[p page="【樱小路露娜】「接下来就交给"]
[playse buf=0 storage="data1/ボイス/v_lun4651.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这次我一定会成为你的力量，绝对不会让你的努力付之东流的」
[p page="【樱小路露娜】「这次我一定会"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=13 page=fore visible=false]
婴儿如果安心下来的话就会睡着，现在的我如同被包裹在母亲怀里一般地感到安心。从那遥远的记忆当中回归，现在的我应该能对这世上的一切都怀着感恩的心。眼泪终于停了下来。而这是何时的事情，失去意识的我无从知晓。
[p page="婴儿如果安心下来的话就会睡着"]
[stopbgm]
[cm]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/l12_04a.ks" target="*MAIN"]
