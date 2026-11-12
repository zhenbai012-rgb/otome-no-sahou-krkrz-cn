; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"敬语废除令发布（二十分钟内撤回）\"|\"12月下旬\""]
[eval exp='global.SceneName = "敬语废除令发布（二十分钟内撤回）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/l12_03c.ks" target="*MAIN"]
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
[qlie tag="savefilter" arg="1"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12a.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
我让露娜横躺在床上，然后从上面凝视着她。如果以膝枕的样子把露娜推倒的话，会被抱怨「背好痛」吧，所以我就把露娜抱到了柔软的床上。我不知道在这之后该做什么，之后想着「就是这种事吧」，很自然地先解开了纽扣。说实话我自己从来没有想过这种事，所以我也不知道该怎么办，但是把露娜抱到床上的是我……在我暂时思考的时候，一直看着旁边的露娜大人向我这边看了过来。
[p page="我让露娜横躺在床上，然后从上"]
[playse buf=0 storage="data1/ボイス/v_lun4380.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你……」
[p page="【樱小路露娜】「你……」"]
[playse buf=0 storage="data14/ボイス/v_yuu0561.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，在」
[p page="【大藏游星】「啊，在」"]
[playse buf=0 storage="data1/ボイス/v_lun4381.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「……为什么要用敬语？」
[p page="【樱小路露娜】「……为什么要"]
[playse buf=0 storage="data14/ボイス/v_yuu0562.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「刚才我用敬语了？啊，是真的。真是敬语啊」
[p page="【大藏游星】「刚才我用敬语了"]
[playse buf=0 storage="data1/ボイス/v_lun4382.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「已经知道的话就改过来吧」
[p page="【樱小路露娜】「已经知道的话"]
[playse buf=0 storage="data14/ボイス/v_yuu0563.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶，我做不到啊。用了快十个月敬语了」
[p page="【大藏游星】「诶，我做不到啊"]
[playse buf=0 storage="data1/ボイス/v_lun4383.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「该不会……你稍微叫下我的名字看看」
[p page="【樱小路露娜】「该不会……你"]
[playse buf=0 storage="data14/ボイス/v_yuu0564.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜」我把大人咽了下去，D的发音从嘴里漏了出来，是因为在那一瞬间我被瞪了一眼。
[p page="【大藏游星】「露娜」我把大人"]
[playse buf=0 storage="data1/ボイス/v_lun4384.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「只是让你叫下我的名字而已，没问题吗。即使保持着这种关系，我和你之间应该不需要用敬语吧」
[p page="【樱小路露娜】「只是让你叫下"]
[playse buf=0 storage="data14/ボイス/v_yuu0565.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是这样的吗」
[p page="【大藏游星】「是这样的吗」"]
[playse buf=0 storage="data1/ボイス/v_lun4385.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你啊，才刚说完你就又来了。我从里想奈那听说了，你是那个傲慢男人的弟弟吧？虽说是旁系，不过既然是大藏家的人，在面对我的时候应该没有必要顾虑我。而且你我还是同龄人，不要再用敬语了」
[p page="【樱小路露娜】「你啊，才刚说"]
[playse buf=0 storage="data14/ボイス/v_yuu0566.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是，我已经明白了」
[p page="【大藏游星】「是，我已经明白"]
[playse buf=0 storage="data1/ボイス/v_lun4386.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你现在非要这样是吧，就是这幅用着敬语的口吻，像是在瞧不起我啊。这已经是在戏弄我的身份了，让我们平等地对话吧」
[p page="【樱小路露娜】「你现在非要这"]
[playse buf=0 storage="data14/ボイス/v_yuu0567.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「做不到啊，我从见到您开始就一直作为您的佣人在服侍着您」
[p page="【大藏游星】「做不到啊，我从"]
[playse buf=0 storage="data1/ボイス/v_lun4387.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「唔，我虽然真的很喜欢你，不过根深蒂固到这种程度让我也感到不安啊。到底是什么样的教育才会让那个傲慢男人的弟弟如此谦虚」
[p page="【樱小路露娜】「唔，我虽然真"]
[playse buf=0 storage="data14/ボイス/v_yuu0568.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「关于我的成长经历早晚会说的，因为比一般的经历而言，这会让气氛变得沉重不已，所以我想现在还是优先说轻松的话题」
[p page="【大藏游星】「关于我的成长经"]
[playse buf=0 storage="data1/ボイス/v_lun4388.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「强行命令你的话，的确可以让你不要用敬语，不过这样一来就没什么意义了……」露娜唠唠叨叨地考虑了对策后，嘟囔了句「真是没办法啊」。这是怎么了，我虽然没有感到露娜在生气，不过……呃，脸好像很红？
[p page="【樱小路露娜】「强行命令你的"]
[playse buf=0 storage="data1/ボイス/v_lun4389.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「直说吧，你是我的恋人吧」
[p page="【樱小路露娜】「直说吧，你是"]
[playse buf=0 storage="data14/ボイス/v_yuu0569.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，是的，是这样」真是直截了当啊，面对面说话，感觉非常不好意思。我明白了露娜脸红的理由。
[p page="【大藏游星】「啊，是的，是这"]
[playse buf=0 storage="data1/ボイス/v_lun4390.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「今后向各种各样的人介绍的机会会逐步增加，那个时候对我用敬语会给我带来麻烦的。你要有作为我樱小路露娜恋人的自觉性，然后去接触包括我在内的社会」原来如此，如果要成为露娜的恋人，从今往后就必须要锻炼自己的气魄和胆量啊。
[p page="【樱小路露娜】「今后向各种各"]
[playse buf=0 storage="data14/ボイス/v_yuu0570.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔嗯，知道了。以后会注意的，虽然可能会在刹那间自然而然地说出来」
[p page="【大藏游星】「唔嗯，知道了。"]
[playse buf=0 storage="data1/ボイス/v_lun4391.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯。不错啊，这不是改过来了吗，今后也要保持这个调子」在我当佣人的时候，自己作为露娜的恋人而使用敬语向他人介绍的话，会感到不安的。今后即使我以朝日的身份见人，也要为了做得像一个配得上露娜的男人而将其谨记在心。
[p page="【樱小路露娜】「嗯。不错啊，"]
[playse buf=0 storage="data1/ボイス/v_lun4392.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么，第一阶段已经结束了，我还有一个要求」
[p page="【樱小路露娜】「那么，第一阶"]
[playse buf=0 storage="data14/ボイス/v_yuu0571.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔嗯，好啊，什么都可以说」
[p page="【大藏游星】「唔嗯，好啊，什"]
[playse buf=0 storage="data1/ボイス/v_lun4393.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「虽然从你那个哥哥那听过名字，不过我还没有收到你正式的自我介绍」
[p page="【樱小路露娜】「虽然从你那个"]
[playse buf=0 storage="data14/ボイス/v_yuu0572.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊」是真的，因为至今为止还没有遇到过露娜一次，所以这件事完全给忘了。
[p page="【大藏游星】「啊」是真的，因"]
[playse buf=0 storage="data1/ボイス/v_lun4394.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「作为你的恋人，我想从你那得到正式的寒暄啊」
[p page="【樱小路露娜】「作为你的恋人"]
[playse buf=0 storage="data14/ボイス/v_yuu0573.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如你所说，迟到了真是抱歉，那么再次介绍一次。我是大藏家的次子游星。出生在曼彻斯特，喜欢的人是樱小路露娜小姐，尊敬的是让我的世界发生改变的让」
[p page="【大藏游星】「如你所说，迟到"]
[playse buf=0 storage="data1/ボイス/v_lun4395.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「樱小路家的小女露娜，将来的梦想是当一名设计师。虽然对除了服装以外的东西没什么兴趣，不过最近觉得试着陷入恋爱其中也不错。其它的爱好是比起我自己，更明白你那边的事」
[p page="【樱小路露娜】「樱小路家的小"]
[playse buf=0 storage="data14/ボイス/v_yuu0574.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「还有，我想再重新告白一次，我想和露娜你交往」
[p page="【大藏游星】「还有，我想再重"]
[playse buf=0 storage="data1/ボイス/v_lun4396.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我接受了，我喜欢你」互相自我介绍结束后，我们扑哧地微笑着，这样就算是做了正式交往的申请了。
[p page="【樱小路露娜】「我接受了，我"]
[playse buf=0 storage="data14/ボイス/v_yuu0575.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「真开心，因为在公馆的时候连续以『不纯洁的行为非我所求』为理由被拒绝，所以我也没能说出喜欢这样的言辞」
[p page="【大藏游星】「真开心，因为在"]
[playse buf=0 storage="data1/ボイス/v_lun4397.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「因为你知道可以正式交往了，这不是很好吗。我发现自己喜欢同性后，你知道我一个人苦恼到了什么程度了吗」
[p page="【樱小路露娜】「因为你知道可"]
[playse buf=0 storage="data14/ボイス/v_yuu0576.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊。是，是啊，我可能真是做了对不起你的事。要陷入与同性交往当中，真是要有相当的勇气才行啊」
[p page="【大藏游星】「啊。是，是啊，"]
[playse buf=0 storage="data1/ボイス/v_lun4398.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「即便如此，你还是我所认可的人，那个时候我有多紧张你应该很清楚」
[p page="【樱小路露娜】「即便如此，你"]
[playse buf=0 storage="data14/ボイス/v_yuu0577.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱歉」我老实道歉了，因为那天的露娜实在是太可爱了。但是如果说了这样的话，露娜说不定会生气，不过被说了「想要不纯洁的关系」之类的话，所以等同于做了同样忐忑不安的事啊。
[p page="【大藏游星】「抱歉」我老实道"]
[playse buf=0 storage="data1/ボイス/v_lun4399.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「比、比起这个啊……」
[p page="【樱小路露娜】「比、比起这个"]
[playse buf=0 storage="data14/ボイス/v_yuu0578.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
[p page="【大藏游星】「诶？」"]
[playse buf=0 storage="data1/ボイス/v_lun4400.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「如果光是嘴上说『不纯洁的行为』，那么现在正在做的就是……」
[p page="【樱小路露娜】「如果光是嘴上"]
[playse buf=0 storage="data14/ボイス/v_yuu0579.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……是、是这样啊」这种事被说出来了，心情很激动，所以希望露娜不要再说了。啊，不……变激动才比较好。在作为朝日的时候，感觉差点就要献身于露娜了，现在献身的立场倒是反过来了。
[p page="【大藏游星】「啊……是、是这"]
[playse buf=0 storage="data14/ボイス/v_yuu0580.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么那个……现在让我们继续下去吧」
[p page="【大藏游星】「那么那个……现"]
[playse buf=0 storage="data1/ボイス/v_lun4401.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「虽然这么直白感觉很困扰，不过也不会拒绝，随你喜欢好了」露娜错开了目光，我想这一定相当不好意思。
[p page="【樱小路露娜】「虽然这么直白"]
[playse buf=0 storage="data14/ボイス/v_yuu0581.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「向这种心理状态下的露娜问那种事真是不好意思……」
[p page="【大藏游星】「向这种心理状态"]
[playse buf=0 storage="data1/ボイス/v_lun4402.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，怎么了？我说过不要客气了吧，正面上我吧」
[p page="【樱小路露娜】「嗯，怎么了？"]
[playse buf=0 storage="data14/ボイス/v_yuu0582.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「你知道在这之后要怎么继续吗？我在曼彻斯特时没有上过保健体育的短期课程……因为没有兴趣，所以自己也没有去学习」
[p page="【大藏游星】「你知道在这之后"]
[playse buf=0 storage="data1/ボイス/v_lun4403.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你对着年少纯真的少女问了些什么，而且还要让没有经验的我给你启蒙？」
[p page="【樱小路露娜】「你对着年少纯"]
[playse buf=0 storage="data14/ボイス/v_yuu0583.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「只有这个现在没有时间去调查，真是抱歉」
[p page="【大藏游星】「只有这个现在没"]
[playse buf=0 storage="data1/ボイス/v_lun4404.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛，我也不知道你的成长经历，为了彼此我也不抱怨什么了……其他女性怎样我也不知道，但我的心情还算不错」
[p page="【樱小路露娜】「嘛，我也不知"]
[playse buf=0 storage="data14/ボイス/v_yuu0584.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是那样吗？」
[p page="【大藏游星】「是那样吗？」"]
[playse buf=0 storage="data1/ボイス/v_lun4405.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我想要成为朝日你第一次的对象」这是……怎么回事，明明希望我成为游星的人就是露娜。
[p page="【樱小路露娜】「我想要成为朝"]
[playse buf=0 storage="data1/ボイス/v_lun4406.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么，首先试着脱掉衣服如何，不要说『自己脱吧』这种话」
[p page="【樱小路露娜】「那么，首先试"]
[playse buf=0 storage="data14/ボイス/v_yuu0585.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……可以吗」
[p page="【大藏游星】「……可以吗」"]
[playse buf=0 storage="data1/ボイス/v_lun4407.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「明明是自己说出来的话，现在你要闹哪样，我可要剥光你的衣服了」露娜猛地抓住了我的衬衫，但是一定是觉得自己搞错了什么，不停地摇着头。
[p page="【樱小路露娜】「明明是自己说"]
[quake time=260 timemode=ms hmax=10 vmax=10]
[playse storage="data5/効果音/se208.ogg" buf="1"]
[playse buf=0 storage="data14/ボイス/v_yuu0586.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我只是想确认一下，能否看看对这个一无所知的露娜的肌肤」果然，露娜有些出乎预料，眼睛都瞪圆了露娜一直对在他人面前露出自己的肌肤很抵触，就连穿泳装也仅仅是因为想要穿给我看，如果我一下子太过主动或许会吓着她吧。难道她是在嫌我啰嗦吗，能否把我的举动理解成好意，要看她本人怎么想了……
[p page="【大藏游星】「我只是想确认一"]
[playse buf=0 storage="data1/ボイス/v_lun4408.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「别人看的话我肯定很讨厌。说实话，如果只是纯粹对此抱着兴趣来看我的话，我光看见那个人的脸就会感觉很讨厌」
[p page="【樱小路露娜】「别人看的话我"]
[stopse buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun4409.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但如果是你的话就没事了，我的身心对你毫无保留」
[p page="【樱小路露娜】「但如果是你的"]
[playse buf=0 storage="data14/ボイス/v_yuu0587.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜……」露娜对于我说的话并没有表示反对。
[p page="【大藏游星】「露娜……」露娜"]
[playse buf=0 storage="data14/ボイス/v_yuu0588.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么就借你这句话，就凭露娜发自内心向我敞开一切的心意」
[p page="【大藏游星】「那么就借你这句"]
[playse buf=0 storage="data1/ボイス/v_lun4410.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，我这边已经准备好了」
[p page="【樱小路露娜】「嗯，我这边已"]
[playse buf=0 storage="data14/ボイス/v_yuu0589.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我要掀开了」
[p page="【大藏游星】「我要掀开了」"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12b.png"]
掀开衬衫，露娜比布料更白皙的肌肤显露了出来。真漂亮啊……没有一点晒过的痕迹，就像是还没沾染过别人的足迹的雪原一样。
[p page="掀开衬衫，露娜比布料更白皙的"]
[playse buf=0 storage="data1/ボイス/v_lun4411.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……」露娜的目光一边微妙地移动着，一边想要用手掩盖住，但似乎想到了这样不行，所以马上就把手放回了原来的位置。
[p page="【樱小路露娜】「啊……」露娜"]
[playse buf=0 storage="data1/ボイス/v_lun4412.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不过，你是因为那个吧，果然对于脱衣服已经很熟练了」
[p page="【樱小路露娜】「不过，你是因"]
[playse buf=0 storage="data14/ボイス/v_yuu0590.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「为什么是『果然』？」
[p page="【大藏游星】「为什么是『果然"]
[playse buf=0 storage="data1/ボイス/v_lun4413.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「因为自己也穿过，所以知道具体脱衣服的方法吧」
[p page="【樱小路露娜】「因为自己也穿"]
[playse buf=0 storage="data14/ボイス/v_yuu0591.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔嗯，现在说出穿过女装的话题，气氛可能会变得很微妙」
[p page="【大藏游星】「唔嗯，现在说出"]
[playse buf=0 storage="data1/ボイス/v_lun4414.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「很适合你」我对此并不高兴。她是想要改变话题，而我看着她的身体，也找到了合适的话题开头。
[p page="【樱小路露娜】「很适合你」我"]
[playse buf=0 storage="data14/ボイス/v_yuu0592.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这个内衣，难道说很合你的口味？因为洗衣服的时候经常轮到这个内衣」
[p page="【大藏游星】「这个内衣，难道"]
[playse buf=0 storage="data1/ボイス/v_lun4415.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「即使是你弄错了，也不要对公馆的大伙说这样的话。我还会原谅你的，要是你被起诉的话肯定会输的哦？」是这样……因为是露娜，所以我才会无所顾忌地这样说道，有点太不小心了。
[p page="【樱小路露娜】「即使是你弄错"]
[playse storage="data5/効果音/se826.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun4416.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛，不过现在因为这个已经不怎么害羞了。好了，来吧」趁着露娜做好觉悟的期间……我试着把手放在了内衣上。
[p page="【樱小路露娜】「嘛，不过现在"]
[playse buf=0 storage="data1/ボイス/v_lun4417.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「原来如此，你的第一手就是这个吗。哼，和我预想的一样啊」
[p page="【樱小路露娜】「原来如此，你"]
[playse buf=0 storage="data14/ボイス/v_yuu0593.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「就像将棋一样」
[p page="【大藏游星】「就像将棋一样」"]
[playse buf=0 storage="data1/ボイス/v_lun4418.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这也像是一种胜负吧，我给你一些声音好了」声音会出现吗……
[p page="【樱小路露娜】「这也像是一种"]
[stopse buf="1"]
[playse buf=0 storage="data14/ボイス/v_yuu0594.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么接下来……对了，我要摸你的肌肤了」
[p page="【大藏游星】「那么接下来……"]
[playse buf=0 storage="data1/ボイス/v_lun4419.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「肌肤？」
[p page="【樱小路露娜】「肌肤？」"]
[playse buf=0 storage="data14/ボイス/v_yuu0595.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，就像露娜说了想要成为我的第一次的对象一样——」
[p page="【大藏游星】「嗯，就像露娜说"]
[playse buf=0 storage="data1/ボイス/v_lun4420.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不是你，是朝日」
[p page="【樱小路露娜】「不是你，是朝"]
[playse buf=0 storage="data14/ボイス/v_yuu0596.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，那么，就像说过想要做得到朝日第一次的人一样，我也会因为自己是第一个抚摸露娜肌肤的人而感到高兴」
[p page="【大藏游星】「嗯，那么，就像"]
[playse buf=0 storage="data1/ボイス/v_lun4421.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「……嘛，的确是第一次啊。如果除了量尺寸的时候紧贴着摸过我的八千代的话」
[p page="【樱小路露娜】「……嘛，的确"]
[playse buf=0 storage="data14/ボイス/v_yuu0597.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不要在恋人的面前说别的女人」
[p page="【大藏游星】「不要在恋人的面"]
[playse buf=0 storage="data1/ボイス/v_lun4422.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「少女吗，你对八千代的嫉妒心还是那么强烈啊」嗯，很强烈。即使是现在，对于自己能否胜过她，还是感到不安。因为后悔，我带着露娜正式允许我触摸她的这份自信，用手指摸了下她的脖子。
[p page="【樱小路露娜】「少女吗，你对"]
[playse buf=0 storage="data1/ボイス/v_lun4423.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」虽然说不怎么了解这类知识，不过为了让男人和女人高兴该怎么做才好之类的，尽管曾经在课上学过，可惜没记住多少罢了。不过这不是恋人之间的枕边话，所以并没有教过如何脱衣服之类的东西，作为知识的一角，剩下的只有爱抚的方法了。我继续着手指的动作，然后用舌头舔向露娜的脖颈。
[p page="【樱小路露娜】「嗯……」虽然"]
[playse buf=0 storage="data1/ボイス/v_lun4424.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼嗯……」沿着锁骨，肩部的线条，闭合的腋下，一路舔下去。
[p page="【樱小路露娜】「哼嗯……」沿"]
[playse buf=0 storage="data1/ボイス/v_lun4425.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯嗯，哼嗯……哈，嗬……好痒」每当我舔到胸部附近时，她的呼吸就会微微地紊乱起来，身体也会随之轻微地颤抖。肌肤变红了……说是露娜的特征，其实把这种兴奋感当作视觉比较易懂。虽然感觉有点可怜，不过这对于现在的我来说难得一见。不管怎样，这毕竟是我的第一次，我并不知道怎样做才算对。虽然考虑过内衣很碍事要不要脱掉，不过现在还没有得到她的允许，所以我继续舔着正在露出部分的肌肤。我抱着要把她露出的肌肤全部都舔一遍的想法，用舌头舔来舔去。
[p page="【樱小路露娜】「嗯嗯，哼嗯…"]
[playse buf=0 storage="data1/ボイス/v_lun4426.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，嗯，啊……啊，哈……哈，哈哈，你在这种时候都很细心啊……小心地对待着我的身体的心意，正在向我传递着……」
[p page="【樱小路露娜】「啊，嗯，啊…"]
[playse buf=0 storage="data1/ボイス/v_lun4427.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……嗯啊，唔……像这样一心一意的舔着我啊……你简直就像一只温顺的狗……呵呵，这不是很可爱吗……嗯啊」肌肤现在相当的红，露娜越来越兴奋了。虽然不怎么明白，不过只是舔着上半身就有这种反应吗？还是说这个就是正确的做法？露娜现在很高兴吗？
[p page="【樱小路露娜】「嗯……嗯啊，"]
[playse buf=0 storage="data14/ボイス/v_yuu0598.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「你现在舒服吗？这个做法正确吗？」
[p page="【大藏游星】「你现在舒服吗？"]
[playse buf=0 storage="data1/ボイス/v_lun4428.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你……不要来问我……凭你自己的感觉继续做……」
[p page="【樱小路露娜】「你……不要来"]
[playse buf=0 storage="data14/ボイス/v_yuu0599.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……」我本来就是打算要顺从主人的，既然露娜都说了我像狗一样，那么我就用这个形象继续吧。我文雅且顺从地像是只为了让主人高兴那样用舌头舔着肌肤……
[p page="【大藏游星】「嗯……」我本来"]
[playse buf=0 storage="data1/ボイス/v_lun4429.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……唔，总觉得……比你更加具有黏性……」我充分地向胸部顶端粘附唾液，比起舔来，更像有意识地去描……还多次一边确认她的反应，一边去寻找使她气息紊乱的地方。
[p page="【樱小路露娜】「嗯……唔，总"]
[playse buf=0 storage="data1/ボイス/v_lun4430.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，嗯嗯……啊！住，住手，越来越痒了……嗯，哈……哈啊，嗯……」
[p page="【樱小路露娜】「嗯，嗯嗯……"]
[playse buf=0 storage="data1/ボイス/v_lun4431.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「唔，咕啊……嗯，这是什么……嗯嗯，啊……呀，你……等，哈……嗯嗯！」
[p page="【樱小路露娜】「唔，咕啊……"]
[playse buf=0 storage="data1/ボイス/v_lun4432.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈啊，啊啊……我，我的肌肤好像……有点奇怪，这么痒是怎……唔啊，啊哈啊」让女性兴奋就是这样吗，还是说露娜的身体很容易有反应？不管怎样，目前好像很成功。那么下一个阶段是……
[p page="【樱小路露娜】「哈啊，啊啊…"]
[playse buf=0 storage="data14/ボイス/v_yuu0600.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我还想要舔别的地方」
[p page="【大藏游星】「我还想要舔别的"]
[playse buf=0 storage="data1/ボイス/v_lun4433.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「原、原来如此……全交给你吧」
[p page="【樱小路露娜】「原、原来如此"]
[playse buf=0 storage="data14/ボイス/v_yuu0601.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「所以，我想要脱掉你的制服」
[p page="【大藏游星】「所以，我想要脱"]
[playse buf=0 storage="data1/ボイス/v_lun4434.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，我明明打算要先一步脱掉朝日的制服……！」露娜依旧对朝日恋恋不舍啊，稍微感到了一丝不安。
[p page="【樱小路露娜】「啊，我明明打"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12c.png"]
[playse buf=0 storage="data1/ボイス/v_lun4435.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼哼，哼哼哼……这可真是让我感觉到害羞了啊？」不要紧吧。虽然看上去是在笑，不过我相信她不是在生气。为了遮羞而笑的话我会感觉很高兴。
[p page="【樱小路露娜】「哼哼，哼哼哼"]
[playse buf=0 storage="data14/ボイス/v_yuu0602.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么接下来……」
[p page="【大藏游星】「那么接下来……"]
[playse buf=0 storage="data1/ボイス/v_lun4436.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「等下等下等下，等下等下等下等下」我把脸贴向露娜的腹部，结果被露娜用手按住了头。我的头被牢牢抓着，虽然力量很弱，不过这认真的感情传达到了我这，所以我没办法抵抗。
[p page="【樱小路露娜】「等下等下等下"]
[playse buf=0 storage="data14/ボイス/v_yuu0603.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「放弃会比较好吗？露娜讨厌的事情我不会做的」
[p page="【大藏游星】「放弃会比较好吗"]
[playse buf=0 storage="data1/ボイス/v_lun4437a.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「并不是讨厌。对象是你的话我就不会拒绝，不过如果这里被舔的话，我会因为不知道会变成什么样而感到……害怕，我想要先做一下心理准备……」
[p page="【樱小路露娜】「并不是讨厌。"]
[playse buf=0 storage="data14/ボイス/v_yuu0604.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，话说在我揭露性别的时候，你好像也让我等你做好心理准备来着？露娜你难道是」
[p page="【大藏游星】「啊，话说在我揭"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12d.png"]
[playse buf=0 storage="data1/ボイス/v_lun4438.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「难道你想说我是怕了吗」很难把话说得太直接，所以我轻轻地点了点头，露娜一脸通红地瞪着我。
[p page="【樱小路露娜】「难道你想说我"]
[playse buf=0 storage="data1/ボイス/v_lun4439.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「平常我才不会觉得害怕。只是，如果允许我作解释的话，那就是因为我也是第一次恋爱」
[p page="【樱小路露娜】「平常我才不会"]
[playse buf=0 storage="data14/ボイス/v_yuu0605.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。我非常的高兴」
[p page="【大藏游星】「嗯。我非常的高"]
[playse buf=0 storage="data1/ボイス/v_lun4440.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也很高兴。如果你能稍微了解我的感受的话，我就会想让你察觉到那份因为是初恋，而且对方还是同性，以在不知道你是异性的情况下，抱着不知如何是好而感到不安并且无可奈何的心情」
[p page="【樱小路露娜】「我也很高兴。"]
[playse buf=0 storage="data14/ボイス/v_yuu0606.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「没关系的，我从一开始就没有要责备你」
[p page="【大藏游星】「没关系的，我从"]
[playse buf=0 storage="data1/ボイス/v_lun4441.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「能听到你那么说真是帮了大忙。说实话，关于你要对我坦白的时候我反省过，如果要是我选择那时候听你坦白，可能就不会像这次这样被分开了」
[p page="【樱小路露娜】「能听到你那么"]
[playse buf=0 storage="data14/ボイス/v_yuu0607.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我们彼此在与人的交际方面还有很多不成熟的地方，没什么要反省的」
[p page="【大藏游星】「我们彼此在与人"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12c.png"]
[cm]
因为感觉到了满满地爱意，所以我抱紧着露娜的肚子，亲吻了她的肚脐。甜甜的气息从露娜的嘴里溢了出来。
[p page="因为感觉到了满满地爱意，所以"]
[playse buf=0 storage="data1/ボイス/v_lun4442.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「现在做的事……感觉有点舒服」
[p page="【樱小路露娜】「现在做的事…"]
[playse buf=0 storage="data14/ボイス/v_yuu0608.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「心理准备做好了？」
[p page="【大藏游星】「心理准备做好了"]
[playse buf=0 storage="data1/ボイス/v_lun4443.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「正面来上吧」既然说了感觉舒服，那么我就继承这份好意吧。我用舌头舔着露娜的整个腹部，唾液形成的道路就像是蜗牛爬过的痕迹一样。
[p page="【樱小路露娜】「正面来上吧」"]
[playse buf=0 storage="data1/ボイス/v_lun4444.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，呵呵，哈哈啊……好，好痒。哈哈，嗯，呼啊……嗯嗯，呼……」
[p page="【樱小路露娜】「嗯，呵呵，哈"]
[playse buf=0 storage="data1/ボイス/v_lun4445.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈哈，哈哈哈……不要舔腋下，嗯……停，停下……嗯，哈啊，嗯嗯……！等，等……嗯嗯，嗯啊！」露娜的肚子好漂亮啊……居然没有一点赘肉。其实，看起来让人很担心它会折断……
[p page="【樱小路露娜】「哈哈，哈哈哈"]
[playse buf=0 storage="data1/ボイス/v_lun4446.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，等等，我变得好奇怪……嗯，哈啊，嗯嗯，呀……奇，奇怪的声音漏了出来……呀啊！」
[p page="【樱小路露娜】「嗯，等等，我"]
[playse buf=0 storage="data1/ボイス/v_lun4447.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，呼啊，哈啊……嗯，嗯嗯，嗯啊，啊……住，住手……嗯，嗯啊……唔，唔唔……」
[p page="【樱小路露娜】「嗯，呼啊，哈"]
[playse buf=0 storage="data1/ボイス/v_lun4448.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我，我说了等等就给我等一等……嗯嗯，啊……唔嗯……嗯嗯！」
[p page="【樱小路露娜】「我，我说了等"]
[playse buf=0 storage="data14/ボイス/v_yuu0609.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「可是，我们已经不是主从关系了」
[p page="【大藏游星】「可是，我们已经"]
[playse buf=0 storage="data1/ボイス/v_lun4449.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「唔唔，我的朝日不可能那么狂妄……嗯啊，嗯嗯嗯……哈，哈啊」虽然露娜在一直抱怨，不过我不是朝日，所以无视了。作为无视的替代，我盯上了穿在吊带袜上的内裤。布料中心部分的颜色变浓了起来。霍普特曼老师曾说过，可以确认女性的真心一共有两种方法。一个是鞋跟发出的声音有多大，另一个就是内衣的颜色是什么。一想到老师的脸，我就想起了那从来没有认真地听过上课的内容。如果想让女性的身体舒服起来，就必须要确认她的反应并温柔的对待她，然后时常给予她激情的爱就可以了。我试着用两根手指慢慢地压在了露娜的内裤上。
[p page="【樱小路露娜】「唔唔，我的朝"]
[playse buf=0 storage="data1/ボイス/v_lun4450.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，啊啊……！摸，摸之前我希望你能说一声……」
[p page="【樱小路露娜】「嗯，啊啊……"]
[playse buf=0 storage="data14/ボイス/v_yuu0610.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「用一句话来概括，就是不要向少女问这样的问题」
[p page="【大藏游星】「用一句话来概括"]
[playse buf=0 storage="data1/ボイス/v_lun4451.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「回答正确……不过我的朝日从来不会说这种耍小聪明的话……嗯，嗯嗯，嗯嗯……嗯啊！」随着我不断扭动着手指，露娜的声音也慢慢地高涨了起来。不止如此，缠绕在手指上的粘液量也增加了。这也算是好事吧。
[p page="【樱小路露娜】「回答正确……"]
[playse buf=0 storage="data1/ボイス/v_lun4452.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，呼……嗯嗯，呼，呵呵……这种笨拙的手法也不错……因为很像朝日，所以我很放心」我明明不是朝日，扭动扭动。
[p page="【樱小路露娜】「嗯，呼……嗯"]
[playse buf=0 storage="data1/ボイス/v_lun4453a.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈啊，呀……声音漏出来……嗯！唔唔……呀！ 呀，哈啊，嗯嗯……！」
[p page="【樱小路露娜】「哈啊，呀……"]
[playse buf=0 storage="data1/ボイス/v_lun4454.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「虽、虽然不怎么明白……不过这、这个已经够了……嗯嗯……继续到下一步吧」
[p page="【樱小路露娜】「虽、虽然不怎"]
[playse buf=0 storage="data14/ボイス/v_yuu0611.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「下一步？」
[p page="【大藏游星】「下一步？」"]
[playse buf=0 storage="data1/ボイス/v_lun4455.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「让你的身体有的而我没有的东西，进入到只有我有的地方，才是最终目标吧……好了来吧」
[p page="【樱小路露娜】「让你的身体有"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12c.png"]
[cm]
就这样可以脱掉她的内裤吗，露娜好像很生气的样子。不过，作为在这之前要处理的问题是……
[p page="就这样可以脱掉她的内裤吗，露"]
[playse buf=0 storage="data14/ボイス/v_yuu0612.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个，我已经知道你的意思了，我想我也能理解要干些什么了」
[p page="【大藏游星】「那个，我已经知"]
[playse buf=0 storage="data1/ボイス/v_lun4456.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不理解的话会让我很困扰，我今天强烈希望和你合为一体」
[p page="【樱小路露娜】「不理解的话会"]
[playse buf=0 storage="data14/ボイス/v_yuu0613.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是说不定最后我会不得不放弃，总觉得我没办法做好准备」
[p page="【大藏游星】「但是说不定最后"]
[playse buf=0 storage="data1/ボイス/v_lun4457.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「准备？你不愿意吗」
[p page="【樱小路露娜】「准备？你不愿"]
[playse buf=0 storage="data14/ボイス/v_yuu0614.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「完全没有不愿意的想法。只是那个，指的是身体方面的准备」
[p page="【大藏游星】「完全没有不愿意"]
[playse buf=0 storage="data1/ボイス/v_lun4458.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不明白。那种东西百闻不如一见，让我看看吧」
[p page="【樱小路露娜】「不明白。那种"]
[playse buf=0 storage="data14/ボイス/v_yuu0615.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「太不好意思了，不行的」露娜的表情变固执了。我很明白她想要说什么，但是到目前为止的流程都很自然，我没办法在没有情调的情况下脱衣服。
[p page="【大藏游星】「太不好意思了，"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12d.png"]
[playse buf=0 storage="data1/ボイス/v_lun4459.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「也就是说你想要看我的身体，却不愿意让我看你的身体……虽然我很想批评你几句，但是现在更在意你的身体。总之先商量一下你那边的问题吧」
[p page="【樱小路露娜】「也就是说你想"]
[playse buf=0 storage="data14/ボイス/v_yuu0616.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不，那个，没有起来」
[p page="【大藏游星】「不，那个，没有"]
[playse buf=0 storage="data1/ボイス/v_lun4460.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「什么没有起来？」
[p page="【樱小路露娜】「什么没有起来"]
[playse buf=0 storage="data14/ボイス/v_yuu0617.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」虽然我知道周围没有任何人，不过我害怕这么普通地说出来，所以在她耳边悄悄说道。
[p page="【大藏游星】「…………」虽然"]
[playse buf=0 storage="data1/ボイス/v_lun4461.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「什么，勃起？」但是我所担心的情况被她完全粉碎了。还以为露娜可能会比较讨厌这类的单词，所以我才小声说给她听。
[p page="【樱小路露娜】「什么，勃起？"]
[playse storage="data5/効果音/se811.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun4462.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也没什么经验，并不知道相对应的处理方法，你之前有没有勃起过？」
[p page="【樱小路露娜】「我也没什么经"]
[playse buf=0 storage="data14/ボイス/v_yuu0618.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我不想听到露娜你说那个单词……从下次开始请用指示代词好吗……」虽然我心里很清楚把话说成这样是我不好，不过不用书面语恐怕露娜无法理解吧……
[p page="【大藏游星】「我不想听到露娜"]
[playse buf=0 storage="data1/ボイス/v_lun4463.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不，你把我过于神圣化了。虽然这让我觉得很光荣」
[p page="【樱小路露娜】「不，你把我过"]
[playse buf=0 storage="data14/ボイス/v_yuu0619.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，我想这才是主要问题。对我来说，我恐怕不会把露娜作为性欲对象吧」
[p page="【大藏游星】「啊，我想这才是"]
[stopse buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun4464.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我现在感觉心情很不爽啊。那算什么，你从来没有把我当成一个正常的女孩子来交往吗，那么我到底是怎么样的对象」
[p page="【樱小路露娜】「我现在感觉心"]
[playse buf=0 storage="data14/ボイス/v_yuu0620.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我把露娜看作一个我所尊敬和憧憬的对象，而且你的身体非常漂亮，所以把露娜看作一件艺术品的想法也比较强烈」
[p page="【大藏游星】「我把露娜看作一"]
[playse buf=0 storage="data1/ボイス/v_lun4465.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「心情大好」露娜横卧在床上，心满意足地向后仰了仰背，然后保持着这个姿势，指示我从制服口袋里拿出手机给她。
[p page="【樱小路露娜】「心情大好」露"]
[playse buf=0 storage="data1/ボイス/v_lun4466.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你说的不仅很有道理，而且还让我的心里充满了爱意，让我非常满意。好吧，我赌上樱小路露娜之名，一定会想办法解决你身体上的问题」能做到吗。这时候已经让我有了「这个身体没有反应的话会给露娜带来耻辱」的巨大压力，我心中的兴奋感已经朝着反方向下降了。
[p page="【樱小路露娜】「你说的不仅很"]
[playse buf=0 storage="data1/ボイス/v_lun4467.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「只要用手机查询一下这个单词的话……咕，看到多余的图像了。我现在心情非常不爽……不过问题倒是解决了」
[p page="【樱小路露娜】「只要用手机查"]
[playse storage="data5/効果音/se649b.ogg" buf="1" loop="4"]
[playse buf=0 storage="data1/ボイス/v_lun4468.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「看起来是因为性兴奋而且引起的现象，也就是说只要能够调查清楚你的性嗜好就能解决。目前为止你的身体在什么场合下反应过？」
[p page="【樱小路露娜】「看起来是因为"]
[playse buf=0 storage="data14/ボイス/v_yuu0621.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我没、没有注意过这种事啊……女性的裸体在素描图上倒是见得不少，在此之前也没有想过想要得到这样的经验……」
[p page="【大藏游星】「我没、没有注意"]
[playse buf=0 storage="data1/ボイス/v_lun4469.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你可以感到荣幸了，居然让我忍受耻辱查询那么猥琐的图像，看看这个就可以解决了」
[p page="【樱小路露娜】「你可以感到荣"]
[playse storage="data5/効果音/se649b.ogg" buf="1"]
[playse buf=0 storage="data14/ボイス/v_yuu0622.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「迷人的外国小姐啊」
[p page="【大藏游星】「迷人的外国小姐"]
[playse buf=0 storage="data1/ボイス/v_lun4470.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「因为你是在外国长大的，所以这个方法应该会很好用才对，外国人的图像不行吗……那么日本人如何」
[p page="【樱小路露娜】「因为你是在外"]
[playse storage="data5/効果音/se649b.ogg" buf="1"]
[playse buf=0 storage="data14/ボイス/v_yuu0623.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「或许这个身体要去做手术才行」
[p page="【大藏游星】「或许这个身体要"]
[playse buf=0 storage="data1/ボイス/v_lun4471.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真是冷静……那么二次元的如何」
[p page="【樱小路露娜】「真是冷静……"]
[playse storage="data5/効果音/se649b.ogg" buf="1"]
[playse buf=0 storage="data14/ボイス/v_yuu0624.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「眼睛和胸部好大」
[p page="【大藏游星】「眼睛和胸部好大"]
[playse buf=0 storage="data1/ボイス/v_lun4472.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「让你产生性兴奋似乎相当麻烦啊……嗯，等等，也就是说能让你感觉到羞耻心的话就可以了吧？就连我在被脱光衣服的时候也是害羞地无法正视你的脸」
[p page="【樱小路露娜】「让你产生性兴"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12d.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0625.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是……这回事吗？」被要求脱掉衣服的话，的确会感到很不好意思，但是感觉过一段时间之后就会跟露娜一样习以为常。
[p page="【大藏游星】「是……这回事吗"]
[playse buf=0 storage="data1/ボイス/v_lun4473.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我已经想象到你那羞涩的脸了，现在马上给我把假发戴上」
[p page="【樱小路露娜】「我已经想象到"]
[playse buf=0 storage="data14/ボイス/v_yuu0626.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」现在这个情况是出乎我意料之外的选择，这让我不由得呆住了。露娜似乎不打算要放弃，看起来是认真的。
[p page="【大藏游星】「诶？」现在这个"]
[playse buf=0 storage="data14/ボイス/v_yuu0627.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃，假发的话就在那边……现在就戴？为什么？」
[p page="【大藏游星】「呃，假发的话就"]
[cm]
[stopse buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun4474.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你难道不相信我吗，现在给我好好听话，毫无疑问，我有自信能让你兴奋起来」我想不会兴奋起来……比起这个，我可不想以这种事兴奋起来。但是露娜的眼神中没有开玩笑的色彩，所以我不情愿地把假发戴了上去。
[p page="【樱小路露娜】「你难道不相信"]
[cm]
[playse buf=0 storage="data1/ボイス/v_lun4475.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日」
[p page="【樱小路露娜】「朝日」"]
[playse storage="data5/効果音/se153.ogg" buf="1"]
[cm]
这是像樱花盛开那样充满着欣喜的声音。
[p page="这是像樱花盛开那样充满着欣喜"]
[playse buf=0 storage="data1/ボイス/v_lun4476.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我好想你……可以的话，我更想见到穿着女仆装以及制服的你，只有现在我允许你保持这个样子。我心爱的朝日」
[p page="【樱小路露娜】「我好想你……"]
[playse buf=0 storage="data14/ボイス/v_yuu0628.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「大、大藏游星的存在意义是不是变弱了？」
[p page="【大藏游星】「大、大藏游星的"]
[playse buf=0 storage="data1/ボイス/v_lun4477.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日在和我说话的时候不会用这种平等的说话方式，给我好好地用敬语，给我做回朝日」我呆住了，这孩子究竟在说些什么啊。
[p page="【樱小路露娜】「朝日在和我说"]
[playse buf=0 storage="data14/ボイス/v_yuu0629.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不要用敬语，叫我要有做恋人的自觉的是露娜你啊？」
[p page="【大藏游星】「不要用敬语，叫"]
[stopse buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun4478.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这是个一个很普通的问题。取下假发状态下的你，连日常会话都会用敬语吧。因为这非常有问题所以我让你注意下」
[p page="【樱小路露娜】「这是个一个很"]
[playse buf=0 storage="data1/ボイス/v_lun4479.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是通过到目前为止与你的对话来看，你那个坏毛病已经改掉了吧。我只是不想连轻松聊天都要让你如此郑重其事。也就是说现在还是做回朝日吧」说得好像有道理又好像没有道理，我无法说出过于不满的话。
[p page="【樱小路露娜】「但是通过到目"]
[playse buf=0 storage="data1/ボイス/v_lun4480.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么关于约定好的性兴奋问题，首先……」
[p page="【樱小路露娜】「那么关于约定"]
[playse buf=0 storage="data14/ボイス/v_yuu0630.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
[p page="【大藏游星】「诶？」"]
[playse buf=0 storage="data1/ボイス/v_lun4481.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「让我看看你的胸部」
[p page="【樱小路露娜】「让我看看你的"]
[playse buf=0 storage="data14/ボイス/v_yuu0631.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈？」
[p page="【大藏游星】「哈？」"]
[playse buf=0 storage="data1/ボイス/v_lun4482.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「就是字面上的意思，把衬衫卷起来，我想看你的胸部」露娜现在的语调和当主人时用的语调一样
[p page="【樱小路露娜】「就是字面上的"]
[playse buf=0 storage="data14/ボイス/v_yuu0632.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不，那个。总感觉以这个打扮去执行这个命令好害羞」
[p page="【大藏游星】「不，那个。总感"]
[playse buf=0 storage="data1/ボイス/v_lun4483.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我说了给我用敬语，还有快让我看胸部」
[p page="【樱小路露娜】「我说了给我用"]
[playse buf=0 storage="data14/ボイス/v_yuu0633.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「好，好害羞」我不由得别开了目光。然后在这时，我注意到了一个非常不得了的事实在侵袭着我的身体。我的那个正在慢慢变大……！
[p page="【大藏游星】「好，好害羞」我"]
[playse storage="data5/効果音/se812.ogg" buf="1"]
[cm]
这非常糟糕，我越是想不能这样，身体就越是有反应，而且这种情况被发现的话……！
[p page="这非常糟糕，我越是想不能这样"]
[playse buf=0 storage="data1/ボイス/v_lun4484.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「胸部不愿意的话腿也可以，把裤子脱了」
[p page="【樱小路露娜】「胸部不愿意的"]
[playse buf=0 storage="data14/ボイス/v_yuu0634.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶诶！？」
[p page="【大藏游星】「诶诶！？」"]
[playse storage="data5/効果音/se134a.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun4485.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「没看到我现在是什么样子吗？我说脱就快脱」
[p page="【樱小路露娜】「没看到我现在"]
[playse buf=0 storage="data14/ボイス/v_yuu0635.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不、不行。我办不到」
[p page="【大藏游星】「不、不行。我办"]
[playse buf=0 storage="data1/ボイス/v_lun4486.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「为什么，今后我们也要做『连理枝』吧？而且不把衣服脱掉不就没办法携手并进了吗」
[p page="【樱小路露娜】「为什么，今后"]
[playse buf=0 storage="data14/ボイス/v_yuu0636.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「正如我刚才所说，我的那个还没有勃起，所以不行的」
[p page="【大藏游星】「正如我刚才所说"]
[playse storage="data5/効果音/se021.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun4487.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哦哦」
[p page="【樱小路露娜】「哦哦」"]
[quake time=260 timemode=ms hmax=10 vmax=10]
[playse storage="data5/効果音/se103.ogg" buf="1"]
[cm]
下一个瞬间，一只手以非常不合常理的速度抓住了我的那个。我连抵抗和害羞的时间都没有。
[p page="下一个瞬间，一只手以非常不合"]
[playse buf=0 storage="data14/ボイス/v_yuu0637.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呀啊」啊。而且在这十个月间我进行了彻底的练习，现在已经在不经意间就会从嘴中发出女孩子版的悲鸣。
[p page="【大藏游星】「呀啊」啊。而且"]
[playse buf=0 storage="data1/ボイス/v_lun4488.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，那里变的很大了吧？」我的那个被露娜用手温柔地握住。第一次被摸着，而且还被肆意地玩弄着，使我的那个变得越来越大了。
[p page="【樱小路露娜】「朝日，那里变"]
[playse buf=0 storage="data14/ボイス/v_yuu0638.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那、那种地方，不可以用手去抓……露娜大人」
[p page="【大藏游星】「那、那种地方，"]
[playse buf=0 storage="data1/ボイス/v_lun4489.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你称呼我为『大人』了吧？」
[p page="【樱小路露娜】「你称呼我为『"]
[stopse buf="1"]
[cm]
露娜非常高兴，我的心完全变回了朝日。
[p page="露娜非常高兴，我的心完全变回"]
[playse buf=0 storage="data1/ボイス/v_lun4490.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「用了强硬的手段真是抱歉。但是为了让你兴奋起来以及让你认同的方法，只有这一个了」
[p page="【樱小路露娜】「用了强硬的手"]
[playse buf=0 storage="data1/ボイス/v_lun4491.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「看到这样的你，连我好像都兴奋了起来。看，这样不就能插进来了吗？」
[p page="【樱小路露娜】「看到这样的你"]
[playse buf=0 storage="data14/ボイス/v_yuu0639.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔唔……是」
[p page="【大藏游星】「唔唔……是」"]
[playse buf=0 storage="data1/ボイス/v_lun4492.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「似乎还在抵抗，试着说下自己的名字吧。如果错了我就用手捏你的那个」
[p page="【樱小路露娜】「似乎还在抵抗"]
[playse buf=0 storage="data11/ボイス/v_asa3269.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「小仓朝日……」
[p page="【小仓朝日】「小仓朝日……」"]
[playse buf=0 storage="data1/ボイス/v_lun4493.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「好像很不满啊」我那个的前端被露娜用手指捏住了，身体无意识地振动了起来。
[p page="【樱小路露娜】「好像很不满啊"]
[playse buf=0 storage="data11/ボイス/v_asa3270.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「小仓朝日」
[p page="【小仓朝日】「小仓朝日」"]
[playse buf=0 storage="data1/ボイス/v_lun4494.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，不错。那么我们开始干吧」露娜渴望着与我融为一体。虽然我对既高兴又复杂的心情感到困惑，但还是把姿势变成了容易结合的样子。
[p page="【樱小路露娜】「嗯，不错。那"]
[playse buf=0 storage="data1/ボイス/v_lun4495.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「还有，可能的话，穿上女仆装就更好了」
[p page="【樱小路露娜】「还有，可能的"]
[playse buf=0 storage="data11/ボイス/v_asa3271.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是，我会服从露娜大人所说的话……」
[p page="【小仓朝日】「是，我会服从露"]
[cm]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun13a.png"]
[playse buf=0 storage="data1/ボイス/v_lun4496.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日的身上长着一个奇怪的东西……」虽然是自己说出来的，但露娜大人还是盯着顶在自己入口处的那个并皱起了眉头。
[p page="【樱小路露娜】「朝日的身上长"]
[playse buf=0 storage="data11/ボイス/v_asa3272.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个，我感觉还是不要看比较好」
[p page="【小仓朝日】「那个，我感觉还"]
[playse buf=0 storage="data1/ボイス/v_lun4497.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「就保持这样吧。说实话，看着有异物要进入自己的身体里，感觉还是很恐怖的」换成不容易让露娜大人看见的体位会比较好吗。但是裙子有点碍事，而且我们都认为这个姿势是最容易能插进去的，所以希望露娜大人能够原谅我。
[p page="【樱小路露娜】「就保持这样吧"]
[playse buf=0 storage="data1/ボイス/v_lun4498.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛，而且一想到要和朝日合为一体，我就不知道能不能忍得住了」
[p page="【樱小路露娜】「嘛，而且一想"]
[playse buf=0 storage="data11/ボイス/v_asa3273.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个，我从刚才开始就有一个疑问。露娜大人你在我是朝日的时候经常叫名字，但是在我是游星的时候却从来没有叫过我的名字吧？」
[p page="【小仓朝日】「那个，我从刚才"]
[playse buf=0 storage="data1/ボイス/v_lun4499.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是这样吗，我不记得了」
[p page="【樱小路露娜】「是这样吗，我"]
[playse buf=0 storage="data11/ボイス/v_asa3274.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我还记得。请不要在叫我『你』了，请叫我『游星』」
[p page="【小仓朝日】「我还记得。请不"]
[playse buf=0 storage="data1/ボイス/v_lun4500.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我现在还很害羞」露娜大人把脸朝一边扭了过去。
[p page="【樱小路露娜】「我现在还很害"]
[playse buf=0 storage="data1/ボイス/v_lun4501.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我在心里把大藏游星放在了自己未婚夫的位置上。就像是我从以前就听说过很多次的，热恋已久的未婚夫一样」
[p page="【樱小路露娜】「我在心里把大"]
[playse buf=0 storage="data11/ボイス/v_asa3275.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这真是，感觉有点高兴啊。好害羞」
[p page="【小仓朝日】「这真是，感觉有"]
[playse buf=0 storage="data1/ボイス/v_lun4502.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「而相对的，朝日则是我的恋人」
[p page="【樱小路露娜】「而相对的，朝"]
[playse buf=0 storage="data11/ボイス/v_asa3276.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我不明白是什么意思」之前凑也说过类似的话，有必要这样把身份分成两个吗。
[p page="【小仓朝日】「我不明白是什么"]
[playse buf=0 storage="data1/ボイス/v_lun4503.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我打算长大以后再正式和大藏游星这个角色交往，所以先当好朋友好了。在长大之前我更想和朝日过那种笨蛋情侣日子，我是绝对不会把她让出去的。超喜欢，我爱你」
[p page="【樱小路露娜】「我打算长大以"]
[playse buf=0 storage="data11/ボイス/v_asa3277.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我虽然很高兴不过请醒一醒，那两个是同一个人。游星也好朝日也好，都是同一个人」
[p page="【小仓朝日】「我虽然很高兴不"]
[playse buf=0 storage="data1/ボイス/v_lun4504.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不对，绝对不对。这分明是一举两得」
[p page="【樱小路露娜】「不对，绝对不"]
[playse buf=0 storage="data11/ボイス/v_asa3278.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「现在让我把假发取下来好吗」
[p page="【小仓朝日】「现在让我把假发"]
[playse buf=0 storage="data1/ボイス/v_lun4505.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「绝对不能取，这是命令。好，这样就行了，我从来不认为朝日会违抗我的命令」虽然很不甘心，不过我的确不会违抗露娜大人，我作为朝日的心已经完全成形了。
[p page="【樱小路露娜】「绝对不能取，"]
[playse buf=0 storage="data1/ボイス/v_lun4506.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我还很想和朝日谈恋爱。我还在恋慕着我们的第一次接吻还有在空教室里互相拥抱时的兴奋。我们两人独处的时候，我希望你是朝日」
[p page="【樱小路露娜】「我还很想和朝"]
[playse buf=0 storage="data11/ボイス/v_asa3279.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈啊」
[p page="【小仓朝日】「哈啊」"]
[playse buf=0 storage="data1/ボイス/v_lun4507.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「有气无力的回答啊。给我干脆点！」
[p page="【樱小路露娜】「有气无力的回"]
[playse buf=0 storage="data11/ボイス/v_asa3280.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是」要实话我真想不穿女装。比起这个，事情变成这样，不仅仅是我，希望露娜大人也能认识到自己也是个变态。但是露娜大人现在很高兴，好像无论如何都想让我当朝日，而且即使我反驳也一定听不进去，所以我放弃抵抗了。
[p page="【小仓朝日】「是」要实话我真"]
[playse buf=0 storage="data11/ボイス/v_asa3281.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊。话说我注意到了一件很不得了的事」
[p page="【小仓朝日】「啊。话说我注意"]
[playse buf=0 storage="data1/ボイス/v_lun4508.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这次又怎么了，如果在这个状态下还说没有勃起的话，下次我就用脚踩了」不，我不是M，毫无疑问。
[p page="【樱小路露娜】「这次又怎么了"]
[playse buf=0 storage="data11/ボイス/v_asa3282.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我在换衣服的时候想着，如果露娜大人能穿下明天比赛的衣服就好了，难得现在只穿着内衣」
[p page="【小仓朝日】「我在换衣服的时"]
[playse buf=0 storage="data1/ボイス/v_lun4509.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我从一开始就注意到了，看来你缺少正处在性行为当中的意识呢」说的很对，不过也有更加重要的事在。
[p page="【樱小路露娜】「我从一开始就"]
[playse buf=0 storage="data11/ボイス/v_asa3283.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这种行为做完我好像会筋疲力尽……明明我还需要作细微调整」
[p page="【小仓朝日】「这种行为做完我"]
[playse buf=0 storage="data1/ボイス/v_lun4510.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，在担心明天的事吗。没问题的」我的手腕「嘭」地一声被轻轻地拍了一下，不知为何露娜大人这样拍我的手腕，让我感觉很安心。
[p page="【樱小路露娜】「嗯，在担心明"]
[playse buf=0 storage="data1/ボイス/v_lun4511.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你牺牲睡觉时间赶制出来的衣服吓人地合身」
[p page="【樱小路露娜】「你牺牲睡觉时"]
[playse buf=0 storage="data11/ボイス/v_asa3284.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是，不管多么合身都需要调整吧？」
[p page="【小仓朝日】「但是，不管多么"]
[playse buf=0 storage="data1/ボイス/v_lun4512.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我试着在镜子面前转了一圈，完全没问题，简直是爱的神技啊。嘛，相信我吧」多少有些放心了，如果在展览会上的杰作有问题的话，露娜大人应该会先说出来吧。
[p page="【樱小路露娜】「我试着在镜子"]
[playse buf=0 storage="data1/ボイス/v_lun4513.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「还有，也为明天要站在舞台上的我想一下吧。我在目前为止的一生当中，一直被禁止站到舞台上」
[p page="【樱小路露娜】「还有，也为明"]
[playse buf=0 storage="data11/ボイス/v_asa3285.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……」
[p page="【小仓朝日】「啊……」"]
[playse buf=0 storage="data1/ボイス/v_lun4514.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「本来在我孤身一人的时候是不打算去当模特的。不和你融为一体的话我没办法鼓起勇气，希望你能借给我力量」是啊……明天，露娜大人光辉般的未来就会开始。既然露娜大人说了，为了这个未来必需要有勇气……也说了与我结合会获得勇气，那么我就倾注至今为止的全部思念与她融为一体吧。
[p page="【樱小路露娜】「本来在我孤身"]
[playse buf=0 storage="data11/ボイス/v_asa3286.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我明白了，那么开始吧。我最喜欢你了，露娜大人」
[p page="【小仓朝日】「我明白了，那么"]
[playse buf=0 storage="data1/ボイス/v_lun4515.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，我爱你」我用手用力地把贴在露娜大人私处的那个插了进去。
[p page="【樱小路露娜】「嗯，我爱你」"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun13b.png"]
[playse buf=0 storage="data1/ボイス/v_lun4516.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……！」虽然听说过这方面的事，不过果然还是会很疼。露娜大人的表情都痛苦地扭曲了。
[p page="【樱小路露娜】「嗯……！」虽"]
[playse buf=0 storage="data11/ボイス/v_asa3287.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……」
[p page="【小仓朝日】「露娜大人……」"]
[playse buf=0 storage="data1/ボイス/v_lun4517.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不要在意……因为疼就停下的话，可就没完没了了」的确，现在只有那个的前端插了进去，既然露娜大人说了不要在意的话……不仅仅是手，腰部也往上抬，以便我的那个进一步插入，向着那骑在我上面的那小小的身体靠过去。
[p page="【樱小路露娜】「不要在意……"]
[playse buf=0 storage="data1/ボイス/v_lun4518.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「好，疼……不过，疼就说明现在正在深入。不错啊，朝日……」
[p page="【樱小路露娜】「好，疼……不"]
[playse buf=0 storage="data11/ボイス/v_asa3288.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是……但是，要是疼得受不了的话请马上说出来……疼得昏过去的话，明天就没办法上舞台了」
[p page="【小仓朝日】「是……但是，要"]
[playse buf=0 storage="data1/ボイス/v_lun4519.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真的会疼到让人昏过去吗……我现在似乎相信会昏过去……啊」我把那个满满地插进露娜的体内。现在确实是在往前插着。只是要想插到最后……只靠我一个人的力量……
[p page="【樱小路露娜】「真的会疼到让"]
[playse buf=0 storage="data11/ボイス/v_asa3289.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜大人……」
[p page="【小仓朝日】「露、露娜大人…"]
[playse buf=0 storage="data1/ボイス/v_lun4520.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「什……么？」
[p page="【樱小路露娜】「什……么？」"]
[playse buf=0 storage="data11/ボイス/v_asa3290.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真是对不起……如果能把腰再降低一些的话……」
[p page="【小仓朝日】「真是对不起……"]
[playse buf=0 storage="data1/ボイス/v_lun4521.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「理所当然……这，这样……如何？」露娜大人亲自让异物插进自己的身体里，一边忍着疼痛一边沉着腰。肉被撕裂的触感传到了我这里。看到她痛苦的表情，我不由得背向了她的脸。
[p page="【樱小路露娜】「理所当然……"]
[playse buf=0 storage="data1/ボイス/v_lun4522.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你觉得我很痛是吗……啊，好不容易硬起来的……嗯，哼……这样不就又会变回原来的样子了吗？」
[p page="【樱小路露娜】「你觉得我很痛"]
[playse buf=0 storage="data11/ボイス/v_asa3291.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……？」
[p page="【小仓朝日】「诶……？」"]
[playse buf=0 storage="data1/ボイス/v_lun4523.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你看」露娜大人刚把手指伸出来，就把食指插到我的耳朵里开始玩弄。
[p page="【樱小路露娜】「你看」露娜大"]
[playse buf=0 storage="data11/ボイス/v_asa3292.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，哇……嗯，好痒……」
[p page="【小仓朝日】「啊，哇……嗯，"]
[playse buf=0 storage="data1/ボイス/v_lun4524.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是、是吧……？这样做你会很高兴吧……嗯！」
[p page="【樱小路露娜】「是、是吧……"]
[playse buf=0 storage="data11/ボイス/v_asa3293.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……」
[p page="【小仓朝日】「露娜大人……」"]
[playse buf=0 storage="data1/ボイス/v_lun4525.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我会安抚着你……嗯，啊……所以你，在这期间赶快搞定」虽然露娜忍着痛来关心我，让我感动不已……但是，现在不能让爱情占据心里，应该更加沉溺在爱欲之中。所以我把精神集中到了露娜大人的手指动作上……我试着把身体交给了这股快感。
[p page="【樱小路露娜】「我会安抚着你"]
[playse buf=0 storage="data11/ボイス/v_asa3294.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呼啊，啊……好，好痒……露娜大人……」
[p page="【小仓朝日】「呼啊，啊……好"]
[playse buf=0 storage="data1/ボイス/v_lun4526.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真可爱……非常的可爱，真是不错……嗯……！你看，似乎，那里又变硬了……」就像露娜大人说的一样，我插在她体内的那个比起耳朵被玩弄之前变得更加硬了。因为变得更硬了，所以我知道现在前进会容易些……还有我那个的前端稍微有点舒服……
[p page="【樱小路露娜】「真可爱……非"]
[playse buf=0 storage="data11/ボイス/v_asa3295.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……」
[p page="【小仓朝日】「露娜大人……」"]
[playse buf=0 storage="data1/ボイス/v_lun4527.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……还差，一点……嗯啊，啊……！」
[p page="【樱小路露娜】「嗯……还差，"]
[playse buf=0 storage="data11/ボイス/v_asa3296.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……我爱，你……露娜大人……」
[p page="【小仓朝日】「露娜大人……我"]
[playse buf=0 storage="data1/ボイス/v_lun4528.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我，我会一口气把腰沉下去……你也，给我同时抬腰……知道吗？」
[p page="【樱小路露娜】「我，我会一口"]
[playse buf=0 storage="data11/ボイス/v_asa3297.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好、好的……我会听从露娜大人的命令……！」
[p page="【小仓朝日】「好、好的……我"]
[playse buf=0 storage="data1/ボイス/v_lun4529.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「动手吧……嗯啊哈哈……一，二！」
[p page="【樱小路露娜】「动手吧……嗯"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun13c.png"]
[playse buf=0 storage="data1/ボイス/v_lun4530.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，咕啊……！啊啊啊啊，嗯……！」随着处女膜被捅破的声音响起，我和露娜合为了一体。可以靠视觉确认到，我们的身体紧贴到不留一丝缝隙。我还感觉到了她身体的重量。
[p page="【樱小路露娜】「啊，咕啊……"]
[playse buf=0 storage="data1/ボイス/v_lun4531.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「唔，咕……唔，唔唔嗯，唔嗯嗯……」
[p page="【樱小路露娜】「唔，咕……唔"]
[playse buf=0 storage="data11/ボイス/v_asa3298.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……和我合为一体了，我感觉到了……露娜大人的体内」
[p page="【小仓朝日】「露娜大人……和"]
[playse buf=0 storage="data1/ボイス/v_lun4532.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这，这比什么都好……感觉，体力稍微有点用过头了……哈哈……」
[p page="【樱小路露娜】「这，这比什么"]
[playse buf=0 storage="data1/ボイス/v_lun4533.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「还有，非常的疼……虽然想要逞强撑过去，不过还是相当的疼啊……这种事，只会疼一次吧……」
[p page="【樱小路露娜】「还有，非常的"]
[playse buf=0 storage="data11/ボイス/v_asa3299.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我，我听说只会疼这一次。我想……以后应该不会疼了」
[p page="【小仓朝日】「我，我听说只会"]
[playse buf=0 storage="data1/ボイス/v_lun4534.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真的吗……？我听说导致疼痛的那层膜似乎会再生……一段时间内不做的话，好像会再次疼起来……？」
[p page="【樱小路露娜】「真的吗……？"]
[playse buf=0 storage="data11/ボイス/v_asa3300.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「会、会怎样呢，详细的我也不知道。真是非常抱歉」
[p page="【小仓朝日】「会、会怎样呢，"]
[playse buf=0 storage="data1/ボイス/v_lun4535.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我不知道做这种事的频率是多少……所以今后要一个月做一次，我可不想再有这种感觉了……」一个月一次……这个次数对于我们这个年代的恋人来说，不知道是多了还是少了……
[p page="【樱小路露娜】「我不知道做这"]
[playse buf=0 storage="data1/ボイス/v_lun4536.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不过，先把肉体方面放在一边，我觉得精神方面变得很充实」
[p page="【樱小路露娜】「不过，先把肉"]
[playse buf=0 storage="data11/ボイス/v_asa3301.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶？」
[p page="【小仓朝日】「诶？」"]
[playse buf=0 storage="data1/ボイス/v_lun4537.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「非常的可爱……我完全没想到和你在一起，心里会满足到这种程度」
[p page="【樱小路露娜】「非常的可爱…"]
[playse buf=0 storage="data11/ボイス/v_asa3302.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「露娜大人……」我也一样，就这样在露娜大人的身体里，我的心也变得非常温暖。
[p page="【樱小路露娜】「露娜大人……"]
[playse buf=0 storage="data1/ボイス/v_lun4538.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不光是今天，以后我还想和你这样做，还想和你互相拥抱。想要许多许多」
[p page="【樱小路露娜】「不光是今天，"]
[playse buf=0 storage="data11/ボイス/v_asa3303.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「好的。这种机会以后应该还会有很多次，因为我不会再离开你了」
[p page="【樱小路露娜】「好的。这种机"]
[playse buf=0 storage="data1/ボイス/v_lun4539.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是吗……那么继续下去吧，我不想再疼了。所以趁着今天多做几次，我想让自己习惯起来」
[p page="【樱小路露娜】「是吗……那么"]
[playse buf=0 storage="data11/ボイス/v_asa3304.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊是。啊，但是……请稍微等一下。那个，因为意识到了露娜大人的疼痛，所以身体又……」我那个的硬度正在降低着。看到自己喜欢的人露出痛苦的表情，也是理所当然的。
[p page="【小仓朝日】「啊是。啊，但是"]
[playse buf=0 storage="data11/ボイス/v_asa3305.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这样下去会出来的……真是对不起，露娜大人能不能再玩弄玩弄我……那个，能不能再捉弄捉弄我……那个」
[p page="【小仓朝日】「这样下去会出来"]
[playse buf=0 storage="data1/ボイス/v_lun4540.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈哈，没想到从你自己嘴里会说出这种话。你差不多也明白自己的嗜好是什么了吧」因为很害羞所以我没有回答。是的，真是对不起。
[p page="【樱小路露娜】「哈哈，没想到"]
[playse buf=0 storage="data1/ボイス/v_lun4541.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛，不过好不容易感觉到了对你的爱怜，不怎么想过于欺负你」
[p page="【樱小路露娜】「嘛，不过好不"]
[playse buf=0 storage="data11/ボイス/v_asa3306.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……是这样吗？」
[p page="【小仓朝日】「诶……是这样吗"]
[playse buf=0 storage="data1/ボイス/v_lun4542.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯。所以我会做我相应的努力……你也试着动起来吧」
[p page="【樱小路露娜】「嗯。所以我会"]
[playse buf=0 storage="data11/ボイス/v_asa3307.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「努力、吗？」
[p page="【小仓朝日】「努力、吗？」"]
[playse buf=0 storage="data1/ボイス/v_lun4543.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「来勇敢地创造羞耻吧，让你看看我的胸部」
[p page="【樱小路露娜】「来勇敢地创造"]
[playse buf=0 storage="data11/ボイス/v_asa3308.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶」
[p page="【小仓朝日】「诶」"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun13d.png"]
[playse buf=0 storage="data1/ボイス/v_lun4544.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这个……怎么样？有没有，兴奋起来？」
[p page="【樱小路露娜】「这个……怎么"]
[playse buf=0 storage="data11/ボイス/v_asa3309.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……」又硬了，我心跳不由得加快了。至今一直被露娜大人隐藏起来的肌肤，现在正在我的面前裸露着，因为这个原因使我更加兴奋了。
[p page="【小仓朝日】「啊……」又硬了"]
[playse buf=0 storage="data1/ボイス/v_lun4545.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……我知道那个在我的体内变大了。看来是成功了」
[p page="【樱小路露娜】「啊……我知道"]
[playse buf=0 storage="data11/ボイス/v_asa3310.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，是……我好难为情啊」
[p page="【小仓朝日】「啊，是……我好"]
[playse buf=0 storage="data1/ボイス/v_lun4546.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也很难为情，所以这种程度你就忍耐一下吧……我想要继续下去」这样的话动起来似乎就没有问题了，我尝试着在露娜大人体内做往返运动。
[p page="【樱小路露娜】「我也很难为情"]
[playse buf=0 storage="data1/ボイス/v_lun4547.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……！」从这个声音里还是能够听出来很疼，但是我没有理睬继续做着。
[p page="【樱小路露娜】「嗯……！」从"]
[playse buf=0 storage="data1/ボイス/v_lun4548.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯唔，唔……唔，还、还有点疼……不过，就这样继续……！」
[p page="【樱小路露娜】「嗯唔，唔……"]
[playse buf=0 storage="data11/ボイス/v_asa3311.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，是……我知道了」话虽如此，不过露娜大人的体内略显狭窄。如果那个不具有相当的硬度，估计马上就会出来……说实话，听到这伴随着的疼痛声，我非常担心。这样的话，我想要接受露娜大人要帮助我的好意……
[p page="【小仓朝日】「啊，是……我知"]
[playse buf=0 storage="data11/ボイス/v_asa3312.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……」
[p page="【小仓朝日】「露娜大人……」"]
[playse buf=0 storage="data1/ボイス/v_lun4549.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，呼唔，嗯嗯……什，什么……？」
[p page="【樱小路露娜】「嗯，呼唔，嗯"]
[playse buf=0 storage="data11/ボイス/v_asa3313.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[resetfont][r]「请允许我玩弄您的身体」
[p page="【小倉朝日】「请允许我玩弄您"]
[playse buf=0 storage="data1/ボイス/v_lun4550.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「……诶……什、什么……？」我把手伸向了正在疼痛中的露娜大人，然后用手指捏住了她的乳头。
[p page="【樱小路露娜】「……诶……什"]
[playse buf=0 storage="data1/ボイス/v_lun4551.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呀啊……」
[p page="【樱小路露娜】「呀啊……」"]
[playse buf=0 storage="data1/ボイス/v_lun4552.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你你你你……这是要做什么羞羞事……！？嗯，咕……唔唔……！」
[p page="【樱小路露娜】「你你你你……"]
[playse buf=0 storage="data11/ボイス/v_asa3314.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真、真是对不起……这个也是，那个，为了继续下去而必须要做的事……」
[p page="【小仓朝日】「真、真是对不起"]
[playse buf=0 storage="data1/ボイス/v_lun4553.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯嗯……那、那么我许可了……嗯，哼啊……！」我不断地用手指挑弄着她的乳头，这个行为让露娜大人的脸变得更加红了。但是这张害羞的脸让我更加兴奋了。
[p page="【樱小路露娜】「嗯嗯……那、"]
[playse buf=0 storage="data11/ボイス/v_asa3315.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……哈，哈啊……这，这样……似乎就可以继续了……」硬度继续增加的话就能好好地在露娜大人体内做活塞运动了，我慢慢地加快了运动速度。
[p page="【小仓朝日】「哈……哈，哈啊"]
[playse buf=0 storage="data1/ボイス/v_lun4554.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是，是吗，太好了……嗯，哈啊……唔，唔唔，嗯……咕啊……」
[p page="【樱小路露娜】「是，是吗，太"]
[playse buf=0 storage="data1/ボイス/v_lun4555.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「最，最后……哈哈，最后一步是什么……嗯……嗯，嗯嗯……唔唔，嗯……！」
[p page="【樱小路露娜】「最，最后……"]
[playse buf=0 storage="data1/ボイス/v_lun4556.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不……我知道到了最后会是……嗯，哈啊……什么……我想看，朝日射出的瞬间……」
[p page="【樱小路露娜】「不……我知道"]
[playse buf=0 storage="data11/ボイス/v_asa3316.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我，我是被看的那方吗……！？」其实在露娜大人说之前我就注意到了，每次在她身体内运动，我都会感觉到有什么东西在压迫着我。这个东西非常可怕……我每继续一次抽插，都会感觉到一种无法控制的冲动在不断地膨胀。
[p page="【小仓朝日】「我，我是被看的"]
[playse buf=0 storage="data1/ボイス/v_lun4557.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我虽然……知道得不是太过详细，不过听说过你们会有一种无法控制的欲望……」
[p page="【樱小路露娜】「我虽然……知"]
[playse buf=0 storage="data1/ボイス/v_lun4558.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「到了那个瞬间……会很舒服吧？」
[p page="【樱小路露娜】「到了那个瞬间"]
[playse buf=0 storage="data11/ボイス/v_asa3317.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔……」这个我也听说过。所以很害怕。但是我不得不认同露娜大人所说的话，实际上我身体的动作速度正在变快，现在已经完全停不下来了。
[p page="【小仓朝日】「唔……」这个我"]
[playse buf=0 storage="data1/ボイス/v_lun4559.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「难道说……嗯嗯，呼唔……你现在也，很舒服吗……？」
[p page="【樱小路露娜】「难道说……嗯"]
[playse buf=0 storage="data11/ボイス/v_asa3318.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔唔……啊，是……恐怕，是这么一回事……」
[p page="【小仓朝日】「唔唔……啊，是"]
[playse buf=0 storage="data1/ボイス/v_lun4560.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵，呵呵，真期待啊……我……呼，哈啊……真想看到朝日你变得最舒服的那个瞬间……」诶……
[p page="【樱小路露娜】「呵，呵呵，真"]
[playse buf=0 storage="data1/ボイス/v_lun4561.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「想必一定很可爱吧……呵呵，呵呵呵……我会好好地看着那个瞬间……嗯！嗯嗯，嗯……嗯嗯嗯！之后我会充分地疼爱你」为什么要考虑这么过分的事……明明知道那种样子被看到的话，会让我很不好意思的。不过我也无法在这里停下……感觉自己的身体里有什么东西马上想要出来。
[p page="【樱小路露娜】「想必一定很可"]
[playse buf=0 storage="data1/ボイス/v_lun4562.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「还有可能的话，我想听你的声音……骗人的也可以，希望你能娇喘……」
[p page="【樱小路露娜】「还有可能的话"]
[playse buf=0 storage="data11/ボイス/v_asa3319.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我做不到……还有不行的……请不要看，我那样的脸……」
[p page="【小仓朝日】「我做不到……还"]
[playse buf=0 storage="data1/ボイス/v_lun4563.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不要以为只有你一个人……？我的条件也一样……哈啊，嗯……现，现在也是正在被你看着……」
[p page="【樱小路露娜】「不要以为只有"]
[playse buf=0 storage="data11/ボイス/v_asa3320.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……那个是……？」
[p page="【小仓朝日】「诶……那个是…"]
[playse buf=0 storage="data1/ボイス/v_lun4564.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我的疼痛也缓和了很多，总觉得……感觉有点变了……所以，你也……」
[p page="【樱小路露娜】「我的疼痛也缓"]
[playse buf=0 storage="data11/ボイス/v_asa3321.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，是……」
[p page="【小仓朝日】「啊，是……」"]
[playse buf=0 storage="data1/ボイス/v_lun4565.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「就、就根据你的喜好来吧……想……怎么动都可以……」
[p page="【樱小路露娜】「就、就根据你"]
[playse buf=0 storage="data1/ボイス/v_lun4566.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，哈啊……啊，啊……嗯，嗯嗯嗯……我好……喜欢你」
[p page="【樱小路露娜】「哈，哈啊……"]
[playse buf=0 storage="data11/ボイス/v_asa3322.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……这样说的话，就像是立场和分寸都不考虑，单纯的欲求不满……」
[p page="【小仓朝日】「露娜大人……这"]
[playse buf=0 storage="data1/ボイス/v_lun4567.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我说了可以这样……嗯！」
[p page="【樱小路露娜】「我说了可以这"]
[playse buf=0 storage="data11/ボイス/v_asa3323.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「咕唔……！」好舒服，不过这样下去的话是没办法插到底的，我觉得不从下方插会比较好。这样考虑完之后，我一边把她的腿放在肩上，一边让她的身体横躺在床上。然后我保持着插入的姿势让自己的上半身立了起来。
[p page="【小仓朝日】「咕唔……！」好"]
[cm]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun14a.png"]
这样的话……就可以按我自己的喜好来插了……
[p page="这样的话……就可以按我自己的"]
[playse buf=0 storage="data1/ボイス/v_lun4568.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，哈哈……这个姿势真是让人难为情啊……在这种样子下，还把腿张开的那么大……」
[p page="【樱小路露娜】「哈，哈哈……"]
[playse buf=0 storage="data11/ボイス/v_asa3324.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真，真是对不起……但是，这种姿势似乎可以做到最后……」
[p page="【小仓朝日】「真，真是对不起"]
[playse buf=0 storage="data1/ボイス/v_lun4569.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我只是说一说很难为情，没有要停下来的打算……嗯，嗯啊……！我希望，就这样继续下去……」
[p page="【樱小路露娜】「我只是说一说"]
[playse buf=0 storage="data11/ボイス/v_asa3325.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是……」不知什么时候，我听到了与露娜大人结合处有粘液混杂在一起的声音。汗和血液以及从露娜大人的私处流出的液体被搅拌着……是一种相当下流的声音。
[p page="【小仓朝日】「是……」不知什"]
[playse buf=0 storage="data1/ボイス/v_lun4570.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，唔唔，啊……嗯，嗯嗯，哈啊……呼嗯，哈啊，嗯……呼嗯」
[p page="【樱小路露娜】「嗯，唔唔，啊"]
[playse buf=0 storage="data1/ボイス/v_lun4571.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，哈啊，啊……嗯！嗯嗯嗯……呼嗯，唔唔，哈，哈啊，哈啊……！」露娜大人的声音已经让人联想不到疼痛了，作为代替，现在能够感觉到一种既妖艳又很甜蜜的色彩浓厚了起来。
[p page="【樱小路露娜】「哈，哈啊，啊"]
[playse buf=0 storage="data1/ボイス/v_lun4572.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊啊，啊啊……嗯，哈啊，啊啊……嗯！哼，哈，啊啊……嗯，呼……嗯嗯嗯！」
[p page="【樱小路露娜】「啊，啊啊，啊"]
[playse buf=0 storage="data1/ボイス/v_lun4573.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「能和你……一起这么舒服真是好高兴……嗯，哈啊……想，好好看你的脸……嗯，嗯嗯，哈啊，哈啊」
[p page="【樱小路露娜】「能和你……一"]
[playse buf=0 storage="data11/ボイス/v_asa3326.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是……哈，哈啊……我也想，看露娜大人的脸……看我最重要的人……」
[p page="【小仓朝日】「是……哈，哈啊"]
[playse buf=0 storage="data1/ボイス/v_lun4574.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈啊，啊啊，呼……嗯，嗯……嗯，嗯嗯，哈啊……你……」
[p page="【樱小路露娜】「哈啊，啊啊，"]
[playse buf=0 storage="data1/ボイス/v_lun4575.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「其实，一直为我尽心尽力……啊啊，如果没有你在的话……我就……啊，啊啊……我喜欢你……最喜欢了……」
[p page="【樱小路露娜】「其实，一直为"]
[playse buf=0 storage="data11/ボイス/v_asa3327.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……我一直想念着您……爱着您，请让我一直留在你身边……我已经不想再离开您了……」
[p page="【小仓朝日】「露娜大人……我"]
[playse buf=0 storage="data1/ボイス/v_lun4576.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我绝对不会放手……不会离开了……啊，啊啊……啊啊……啊，唔唔……嗯！」
[p page="【樱小路露娜】「我绝对不会放"]
[playse buf=0 storage="data1/ボイス/v_lun4577.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我想……更多地感受你的心……更多……更多地、爱着你……爱着你……爱着你……」互相渴望，并重合在一起的心已经再无法考虑任何其他的事了。我想和露娜大人一起生活，今后想一直留在露娜大人的身边，想一直为露娜大人尽心尽力，想要实现我们两人的梦想……这样的想法越来越强烈了。
[p page="【樱小路露娜】「我想……更多"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun14b.png"]
[playse buf=0 storage="data11/ボイス/v_asa3328.ogg"]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……露娜大人，露娜大人……最喜欢你了……请更多地感受我的心吧……」
[p page="【小仓朝日】「露娜大人……露"]
[playse buf=0 storage="data1/ボイス/v_lun4578.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，哈啊，呼嗯……啊啊……我，我明白了……为什么，大家都会做这种事了……」
[p page="【樱小路露娜】「啊，哈啊，呼"]
[playse buf=0 storage="data11/ボイス/v_asa3329.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……？」
[p page="【小仓朝日】「诶……？」"]
[playse buf=0 storage="data1/ボイス/v_lun4579.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「可以让我无法自拔，越来越喜欢你……可以让我想要更多地感受你的心，想要像这样和你结合……」
[p page="【樱小路露娜】「可以让我无法"]
[playse buf=0 storage="data1/ボイス/v_lun4580.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「和你合为一体真是好高兴……非常的高兴……我希望你能不要停下坚持到最后……嗯，啊啊，呼，啊……」
[p page="【樱小路露娜】「和你合为一体"]
[playse buf=0 storage="data1/ボイス/v_lun4581.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，哈啊，啊啊，嗯……啊，呼……嗯！嗯嗯，哈啊，啊啊啊……！」虽然露娜大人说了希望我不要停下，不过事到如今我的速度似乎已经降不下去了。非常得舒服，难以形容的舒服，舒服到身心，甚至我的全部都想释放到她的身体里一样。
[p page="【樱小路露娜】「啊，哈啊，啊"]
[playse buf=0 storage="data11/ボイス/v_asa3330.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈啊……呼啊，啊……唔啊，唔唔……我，我……」
[p page="【小仓朝日】「哈，哈啊……呼"]
[playse buf=0 storage="data1/ボイス/v_lun4582.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，咕啊……啊啊啊，哈啊……啊啊啊……嗯……！嗯，呼，唔唔啊……」
[p page="【樱小路露娜】「嗯，咕啊……"]
[playse buf=0 storage="data1/ボイス/v_lun4583.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「唔啊，啊，哈啊……哈！啊啊啊，唔唔，咕啊……嗯，嗯嗯，哈啊，啊啊啊……！」
[p page="【樱小路露娜】「唔啊，啊，哈"]
[playse buf=0 storage="data1/ボイス/v_lun4584.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也……好……啊啊，啊，哈啊……舒服……做到最后……」
[p page="【樱小路露娜】「我也……好…"]
[playse buf=0 storage="data11/ボイス/v_asa3331.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是……有什么，好像东西……快要……出来了，已经……忍不下去了……」
[p page="【小仓朝日】「是……有什么，"]
[playse buf=0 storage="data1/ボイス/v_lun4585.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「说了可以一直做到最后……嗯，嗯嗯嗯……！啊，哈啊，啊啊啊啊……！」
[p page="【樱小路露娜】「说了可以一直"]
[playse buf=0 storage="data1/ボイス/v_lun4586.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊啊啊，啊，啊……啊，嗯嗯嗯！咕啊，啊，呀啊，啊……啊，啊啊啊……呼啊啊」
[p page="【樱小路露娜】「啊，啊啊啊，"]
[playse buf=0 storage="data1/ボイス/v_lun4587.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊啊，呼啊，啊啊……出，出来的瞬间……要给我，说一声……？还有……嗯，绝对不可以，把脸藏住……嗯嗯！」
[p page="【樱小路露娜】「啊啊，呼啊，"]
[playse buf=0 storage="data11/ボイス/v_asa3332.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，是……我一定会，服从露娜大人的命令……」从刚才开始快要涌出来的欲望正被我全力的控制着，但是我的体力已经差不多到极限了。
[p page="【小仓朝日】「哈，是……我一"]
[playse buf=0 storage="data11/ボイス/v_asa3333.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈啊，呼……哈，哈啊，啊……啊啊……」
[p page="【小仓朝日】「哈啊，呼……哈"]
[playse buf=0 storage="data1/ボイス/v_lun4588.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈啊，啊啊啊……啊，啊啊，唔唔……嗯！呼，这样……听着你的声音真是太棒了……」
[p page="【樱小路露娜】「哈啊，啊啊啊"]
[playse buf=0 storage="data11/ボイス/v_asa3334.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔，嗯呼……哈啊，哈，哈啊……」
[p page="【小仓朝日】「唔，嗯呼……哈"]
[playse buf=0 storage="data1/ボイス/v_lun4589.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……」
[p page="【樱小路露娜】「啊……」"]
[playse buf=0 storage="data11/ボイス/v_asa3335.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……哈，啊……啊，呼嗯……嗯，唔唔……」
[p page="【小仓朝日】「哈……哈，啊…"]
[playse buf=0 storage="data1/ボイス/v_lun4590.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「好……好舒服……嗯，哈啊……啊，啊啊……哈啊，啊啊啊……呼啊啊啊！」为了让露娜高兴，我就试着让自己意识性发出这样的声音。但是这似乎比我想象中更加刺激我的情感，转眼间这种涌上心头的情感就膨胀到了极限。
[p page="【樱小路露娜】「好……好舒服"]
[playse buf=0 storage="data1/ボイス/v_lun4591.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，哈啊……啊，啊啊，啊，呼……啊啊，唔，嗯嗯……嗯，哈啊」
[p page="【樱小路露娜】「啊，哈啊……"]
[playse buf=0 storage="data1/ボイス/v_lun4592.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，呼啊啊……哈，哈啊，呼……嗯咕，嗯！嗯，哈，哈啊，哈啊啊……呼唔」
[p page="【樱小路露娜】「哈，呼啊啊…"]
[playse buf=0 storage="data11/ボイス/v_asa3336.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……真是，对不起……我已经，忍不住了！」
[p page="【小仓朝日】「露娜大人……真"]
[playse buf=0 storage="data1/ボイス/v_lun4593.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呼，呼啊……哈哈，哈哈，好孩子……好好地说出来了呢……那么最后，释放出来……的瞬间也要，好好地说出来……？」
[p page="【樱小路露娜】「呼，呼啊……"]
[playse buf=0 storage="data11/ボイス/v_asa3337.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是……！」现在我的脑子里只能想着这一件事了，朝着最后的瞬间冲刺。
[p page="【小仓朝日】「是……！」现在"]
[playse buf=0 storage="data1/ボイス/v_lun4594.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊啊，啊，哈啊，嗯嗯……！嗯，哈啊，啊……！啊啊啊，哈啊，呼啊，啊啊啊啊！」
[p page="【樱小路露娜】「啊，啊啊，啊"]
[playse buf=0 storage="data1/ボイス/v_lun4595.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「喜欢你……爱你，想一直这样……喜欢你……最喜欢你了！想要你献出全部……」
[p page="【樱小路露娜】「喜欢你……爱"]
[playse buf=0 storage="data1/ボイス/v_lun4596.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈啊，呀啊，啊啊啊……嗯，呼……哈啊，啊，啊啊啊！呀啊，呼啊，哈啊，啊，啊啊啊！啊！啊啊啊啊！」在快感要爆发起来的瞬间，我把自己的那个从她的身体里拔了出来。
[p page="【樱小路露娜】「哈啊，呀啊，"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data11/ボイス/v_asa3338.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，咕，嗯嗯……露娜大人，已经，射出来了！」
[p page="【小仓朝日】「啊，咕，嗯嗯…"]
[playse buf=0 storage="data1/ボイス/v_lun4597.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊啊，啊，哈啊，啊啊啊嗯，啊啊啊啊——」
[p page="【樱小路露娜】「啊，啊啊，啊"]
[cm]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data1/ボイス/v_lun4598.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊啊啊啊！啊，啊啊啊啊啊――！」
[p page="【樱小路露娜】「啊啊啊啊！啊"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun14c.png"]
[playse buf=0 storage="data11/ボイス/v_asa3339.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……露娜大人啊啊啊啊啊！」露娜大人美丽的肚脐和腿上沾满了我的体液（精液）。我的那个上还在持续地涌出残余的体液（精液），之后慢慢停住了，只剩下数滴挂在那……硬度也在慢慢地消失，最后变回了原样。只不过……最可怕的是。我为我弄脏了露娜大人而感到恐惧……还为自己体会到了这种快感到恐惧，这是种让人无法忍耐无法压抑在心中的快感。但是露娜大人她，只是静静地看着已经沾染上了新的恶习的我……
[p page="【小仓朝日】「露娜大人……露"]
[playse buf=0 storage="data1/ボイス/v_lun4599.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日……」
[p page="【樱小路露娜】「朝日……」"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun14d.png"]
[playse buf=0 storage="data1/ボイス/v_lun4600.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「舒服吗？」她给了我一个非常温柔的微笑。我明明玷污了这位像天使一样的人，但是她还是对我笑了。我被拯救的同时，也感受到了强烈的爱意。
[p page="【樱小路露娜】「舒服吗？」她"]
[playse buf=0 storage="data1/ボイス/v_lun4601.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「非常的可爱」
[p page="【樱小路露娜】「非常的可爱」"]
[playse buf=0 storage="data11/ボイス/v_asa3340.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我，我一点都高兴不起来」
[p page="【小仓朝日】「我，我一点都高"]
[playse buf=0 storage="data1/ボイス/v_lun4602.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你只顾自己爽，都没时间看我的脸了吧？」
[p page="【樱小路露娜】「你只顾自己爽"]
[playse buf=0 storage="data11/ボイス/v_asa3341.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这个……是。没有看露娜大人的脸」
[p page="【小仓朝日】「这个……是。没"]
[playse buf=0 storage="data1/ボイス/v_lun4603.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「心情大好」露娜大人满面笑容，笑眯眯地盯着我，而且还把手伸向了不该触碰的地方
[p page="【樱小路露娜】「心情大好」露"]
[playse buf=0 storage="data11/ボイス/v_asa3342.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露，露娜大人……请放过我吧。我今天已经不行了」
[p page="【小仓朝日】「露，露娜大人…"]
[playse buf=0 storage="data1/ボイス/v_lun4604.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊啊不，我已经不想再来第二次了。现在相当的累，说实话我很想睡觉」这样说的同时，露娜大人突然用力地握住了我的那个。
[p page="【樱小路露娜】「啊啊不，我已"]
[playse storage="data5/効果音/se108.ogg" buf="1"]
[playse buf=0 storage="data11/ボイス/v_asa3343.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「吓啊……！」
[p page="【小仓朝日】「吓啊……！」"]
[quake time=260 timemode=ms hmax=10 vmax=10]
[playse buf=0 storage="data1/ボイス/v_lun4605.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我只是想尽可能地多和你说会话……之前也暂时与你分离过一段时间，现在我真的想好好地爱怜你」
[p page="【樱小路露娜】「我只是想尽可"]
[playse buf=0 storage="data1/ボイス/v_lun4606.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「因此我很想做这样的恶作剧，本来我就不怎么清楚男人的身体所以……嗯，怎么了？」
[p page="【樱小路露娜】「因此我很想做"]
[playse buf=0 storage="data11/ボイス/v_asa3344.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，不知道怎么回事……现在碰的话，我感觉似乎敏感到受不了的地步……」
[p page="【小仓朝日】「不，不知道怎么"]
[playse buf=0 storage="data1/ボイス/v_lun4607.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵？」
[p page="【樱小路露娜】「呵？」"]
[stopse buf="1"]
[cm]
我知道说出这件事后会怎么样，但是为什么我会说出来呢。
[p page="我知道说出这件事后会怎么样，"]
[playse buf=0 storage="data11/ボイス/v_asa3345.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露，露娜大人，这是那种没办法忍住的感觉。虽然我想不到其他更好的例子，不过还是可以描述一下，大概就是耳朵里进了蛞蝓或者嘴里痒地止不住之类的感觉」
[p page="【小仓朝日】「露，露娜大人，"]
[playse buf=0 storage="data11/ボイス/v_asa3346.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「而且，我想和露娜大人互相交谈爱情的心情非常地强烈，我想和露娜大人互相拥抱着慢慢地消磨时间……」
[p page="【小仓朝日】「而且，我想和露"]
[playse buf=0 storage="data1/ボイス/v_lun4608.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「之后有时间再这样做吧。现在在解决掉你的身体异常之前，要让我心满意足地玩弄你的身体才是最优先事项」
[p page="【樱小路露娜】「之后有时间再"]
[playse buf=0 storage="data11/ボイス/v_asa3347.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，不行的……请原谅我」
[p page="【小仓朝日】「不，不行的……"]
[playse buf=0 storage="data1/ボイス/v_lun4609.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「让我的身体沾上那种东西，什么代价都不付出就想得到我的原谅？」
[p page="【樱小路露娜】「让我的身体沾"]
[playse buf=0 storage="data11/ボイス/v_asa3348.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这，这个……请饶恕我」
[p page="【小仓朝日】「这，这个……请"]
[playse buf=0 storage="data1/ボイス/v_lun4610.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「话说为什么你要射在外面，我本来想在初体验的时候让你射在里面的。初体验只有这一次吧你这笨蛋」
[p page="【樱小路露娜】「话说为什么你"]
[playse buf=0 storage="data11/ボイス/v_asa3349.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「恐怖要是做了这种事的话，会像雄蕊和雌蕊那样发生不得了的事情，我想露娜大人也明白的，先成为设计师然后大获成功吧」
[p page="【小仓朝日】「恐怖要是做了这"]
[playse buf=0 storage="data1/ボイス/v_lun4611.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，我们现在是梦中的设计师与现实的版型师的差别啊。原来如此，你说得很对」
[p page="【樱小路露娜】「嗯，我们现在"]
[playse buf=0 storage="data11/ボイス/v_asa3350.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是。能够听完我说的话，真是万分感谢，我温柔的露娜大人」太好了……看起来我可以无罪释放了。其实我觉得她更像是没事找事，因为外射那件事而要玩弄我让我有点困扰。
[p page="【小仓朝日】「是。能够听完我"]
[playse buf=0 storage="data1/ボイス/v_lun4612.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是你还没有解释让我沾上精液的原由，在有个前因后果之前，我要一直玩弄你敏感且重要的地方。看招看招看招」
[p page="【樱小路露娜】「但是你还没有"]
[playse storage="data5/効果音/se102.ogg" buf="1"]
[playse buf=0 storage="data11/ボイス/v_asa3351.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「吓啊啊啊啊啊！不行啊露娜大人，不要用您那可爱的手碰那种肮脏的地方……吓呀！请原谅我！」
[p page="【小仓朝日】「吓啊啊啊啊啊！"]
[quake time=180 timemode=ms hmax=16 vmax=16]
[playse buf=0 storage="data1/ボイス/v_lun4613.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「变得相当敏感啊，啊啊好高兴」
[p page="【樱小路露娜】「变得相当敏感"]
[playse storage="data5/効果音/se102.ogg" buf="1" loop="5"]
[playse buf=0 storage="data11/ボイス/v_asa3352.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「吓，呀，不要，呼啊啊啊……！」
[p page="【小仓朝日】「吓，呀，不要，"]
[quake time=260 timemode=ms hmax=10 vmax=10]
[cm]
那之后的我，在露娜大人满足之前成为了她的玩具。不过上次被玩弄已经是一个月之前的事了，所以我非常高兴。
[p page="那之后的我，在露娜大人满足之"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg32d.png"]
[layopt layer=12 page=fore visible=false]
[stopse buf="1"]
还有……能够与她再会真是幸福。请露娜大人每天都能给予我……像这样快乐的生活。
[p page="还有……能够与她再会真是幸福"]
[qlie tag="savefilter" arg="0"]
[cm]
[stopbgm]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/l12_03c.ks" target="*MAIN"]
