; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"男生的义务\"|\"12月下旬\""]
[eval exp='global.SceneName = "男生的义务"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp='Q.copy(Q, "sys", "\\lk,0")']
[qlie tag="syssub" name="Avg_Create"]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[stopse buf="3"]
[eval exp="1"]
[jump target="*SecneBack"]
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
[image layer=base page=fore storage="data2/画像/bg/bg07c.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
今天很开心。一个月以来默默地缝衣服终于得到了回报，能够回到樱公馆真是太好了。再次住进这个房间，有阔别半年的感觉。呀嗬！我的房间最好了！
[p page="今天很开心。一个月以来默默地"]
[playse storage="data5/効果音/se122.ogg" buf="1" loop="3"]
[cm]
嗯……果然还是自己的房间好啊，我已经深深地喜欢上这里了。要说宽敞的话，只有到昨天为止居住的房间的四分之一。露娜对我说「给你准备一间别的房间吧」，里想奈也说了「明明回来比较好」之类的。
[p page="嗯……果然还是自己的房间好啊"]
[stopse buf="1"]
[cm]
但是我拒绝了，并非讨厌宽敞的房间。应该说在这个房间里能够静下心来吧，我觉得这里非常安逸。嘛……到昨天为止还一直害怕哥哥什么时候回来，在这里就没有必要紧张谁会过来了……现在和哥哥大人也和解了，作为男性生活的话也没有必要害怕了！多么幸福的每一天啊！心旷神怡。回顾过去，大概不曾有过这么幸福的时间吧。那一天，尝试里想奈的提案真是太好了，这件事也早晚要再次向她道谢。还有雇佣了我的露娜大人。因为有她在，我才能有这么大的幸福。我可以昂首挺胸说，我从发自内心感受到这是一次美好的邂逅。一路走来的旅程，感受到幸福的现在，以及拥有无限快乐的未来。现在展会这一目标已经完成，虽然我还面临着考试，露娜大人则是无所事事的状态。她现在应该有多余的时间吧。还是说，因为是露娜，所以现在也在画服装设计图吗？但是当模特也累了，也许已经睡了吧。嗯……
[p page="但是我拒绝了，并非讨厌宽敞的"]
[playse storage="data5/効果音/se207.ogg" buf="1"]
[cm]
去露娜的房间找她吧。虽然至今为止没太考虑过恋爱的事，但是我姑且也算是适龄少年啊。用「想看看你」这种理由去她的房间造访也并不奇怪……
[p page="去露娜的房间找她吧。虽然至今"]
[playse storage="data5/効果音/se228.ogg" buf="1"]
[cm]
哎呀？有人来了。刚想着大家是不是已经累得睡着了，有人似乎出乎意料地精力十足啊。如果是瑞穗大人，就必须戴上假发，再换身衣服。先确认一下来的是谁，于是我向门外搭话。
[p page="哎呀？有人来了。刚想着大家是"]
[playse buf=0 storage="data14/ボイス/v_yuu0710.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我在房间里，您是哪位？」
[p page="【大藏游星】「我在房间里，您"]
[layopt layer=7 page=fore visible=false]
[playse buf=0 storage="data1/ボイス/v_lun4709.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是我」
[p page="【樱小路露娜】「是我」"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[playse buf=0 storage="data14/ボイス/v_yuu0711.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜！？」
[p page="【大藏游星】「露娜！？」"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse storage="data5/効果音/se245.ogg" buf="1"]
[cm]
我大吃一惊。刚想去她房间，没想到她本人先过来了。
[p page="我大吃一惊。刚想去她房间，没"]
[playse storage="data5/効果音/se246.ogg" buf="1"]
[cm]
不愧是露娜……莫非她对我用了读心术吗。我想起以前经常被她读到我的想法。
[p page="不愧是露娜……莫非她对我用了"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_2_02.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0712.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「您来啦。虽然窄了点，请进……对房子的主人露娜说这种话，是不是没礼貌啊」
[p page="【大藏游星】「您来啦。虽然窄"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「…………」
[p page="【樱小路露娜】「…………」"]
[playse buf=0 storage="data14/ボイス/v_yuu0713.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜？」
[p page="【大藏游星】「露娜？」"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun4710.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，深夜突然造访真是抱歉。在你休息的时候前来打扰，不好意思」
[p page="【樱小路露娜】「啊，深夜突然"]
[playse buf=0 storage="data14/ボイス/v_yuu0714.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜才是，今天当模特很不容易吧？我想你应该精疲力尽了，辛苦了」
[p page="【大藏游星】「露娜才是，今天"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun4711.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼」
[p page="【樱小路露娜】「哼」"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_2_02.png"]
[cm]
哎呀？看着走廊的方向？而且门也不关？
[p page="哎呀？看着走廊的方向？而且门"]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se327.ogg" buf="1"]
[cm]
盯了门把手一会儿，露娜咔嗒一声把门锁上了，然后快步走向房间中央。
[p page="盯了门把手一会儿，露娜咔嗒一"]
[playse buf=0 storage="data14/ボイス/v_yuu0715.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜？」
[p page="【大藏游星】「露娜？」"]
[playse buf=0 storage="data1/ボイス/v_lun4712.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不，虽然我想过你也累了」
[p page="【樱小路露娜】「不，虽然我想"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_2_02.png"]
[cm]
虽然想过？平时说话很干脆的露娜现在却欲言又止，让人感觉她正在客气。
[p page="虽然想过？平时说话很干脆的露"]
[stopse buf="1"]
[playse buf=0 storage="data14/ボイス/v_yuu0716.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜，有什么想说的，对我别客气，想到什么直说就好」
[p page="【大藏游星】「露娜，有什么想"]
[playse buf=0 storage="data1/ボイス/v_lun4713.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是吗，那我就直说了。虽说昨天也算是两个人独处，我和你不是已经分开了将近一个月吗？而且，巨大的舞台落幕之后，还残留着相应的感动和余韵」
[p page="【樱小路露娜】「是吗，那我就"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[playse buf=0 storage="data1/ボイス/v_lun4714.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「和大家一起吵闹，度过了一段开心的时间，当这些都结束以后，从现在开始就是我们二人的时间了。你不想见我吗」
[p page="【樱小路露娜】「和大家一起吵"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0717.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「当然想了。我想和露娜说话」
[p page="【大藏游星】「当然想了。我想"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun4715.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「正如你所言，我还没习惯当模特，所以精疲力尽。这时候不是应该男生主动过来吗」
[p page="【樱小路露娜】「正如你所言，"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_02.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0718.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……是啊，我的女仆意识还没有完全去掉，可能有点顾虑吧」
[p page="【大藏游星】「啊……是啊，我"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[cm]
看来露娜好像并不是读取了我的思想，只是纯粹想见我而已。好开心。无需互相示意，两个人心有灵犀一点通，能够感到爱情的联系。
[p page="看来露娜好像并不是读取了我的"]
[playse buf=0 storage="data14/ボイス/v_yuu0719.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是我真的不是找借口，刚想着现在去露娜房间拜访，你就过来了。对不起啊」
[p page="【大藏游星】「但是我真的不是"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun4716.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵——」
[p page="【樱小路露娜】「呵——」"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0720.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「和这个房间阔别重逢也很开心。我也确认了自己对露娜的爱情，暂时沉浸在这余韵中」
[p page="【大藏游星】「和这个房间阔别"]
[playse buf=0 storage="data1/ボイス/v_lun4717.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是吗，那我就不责怪你了」
[p page="【樱小路露娜】「是吗，那我就"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0721.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不是。我确实背叛了你的期待，为了表示歉意，无论做什么都可以哦」
[p page="【大藏游星】「不是。我确实背"]
[playse buf=0 storage="data1/ボイス/v_lun4718.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「无论什么都可以？」
[p page="【樱小路露娜】「无论什么都可"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_07.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0722.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯」
[p page="【大藏游星】「嗯」"]
[playse buf=0 storage="data1/ボイス/v_lun4719.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「既然如此……」
[p page="【樱小路露娜】「既然如此……"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[cm]
露娜盯着和她那带有顶棚的床相比而言显得非常简单的我的床。
[p page="露娜盯着和她那带有顶棚的床相"]
[playse buf=0 storage="data1/ボイス/v_lun4720.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我想让你坐在这里」
[p page="【樱小路露娜】「我想让你坐在"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0723.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶，仅此而已？」
[p page="【大藏游星】「诶，仅此而已？"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[cm]
也不是什么难为情的事情，所以我按她说的坐到了床上。本以为就算她提出一些更任性的要求也好，没想到这么简单，稍微有点意外。
[p page="也不是什么难为情的事情，所以"]
[playse buf=0 storage="data14/ボイス/v_yuu0724.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这就好了吗？」
[p page="【大藏游星】「这就好了吗？」"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun4721.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「让我坐在那个上面」
[p page="【樱小路露娜】「让我坐在那个"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_02.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0725.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
[p page="【大藏游星】「诶？」"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[cm]
一瞬间，不明白到底是哪个「上面」，于是确认了一下。但是立刻发觉了，是我的膝盖上面。这是把露娜抱在膝上的回忆。原来如此，很好玩的样子。但是提议的人一说出口就害羞了吗，把脸转向了另一边。
[p page="一瞬间，不明白到底是哪个「上"]
[playse buf=0 storage="data14/ボイス/v_yuu0726.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这么好的事我也很期待。好的，请上来吧」
[p page="【大藏游星】「这么好的事我也"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun4722.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……那么，打扰了」
[p page="【樱小路露娜】「嗯……那么，"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_12.png"]
[cm]
我在膝盖上嗙嗙敲了几下弄干净。背对我而坐的露娜，为了保持矜持，小心翼翼地坐了下来。
[p page="我在膝盖上嗙嗙敲了几下弄干净"]
[layopt layer=1 page=fore visible=false]
[cm]
以前我当成马的时候，也没见她为此费神过，现在那已经变成了她的黑历史吧。不想欺负她，所以我就不提了。
[p page="以前我当成马的时候，也没见她"]
[layopt layer=7 page=fore visible=false]
[cm]
[cm]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11a.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0727.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「今天辛苦了，真的很不错」
[p page="【大藏游星】「今天辛苦了，真"]
[playse buf=0 storage="data1/ボイス/v_lun4723.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，是吗……穿时装并不是我的本行，就算被表扬也没什么感觉」
[p page="【樱小路露娜】「嗯，是吗……"]
[playse buf=0 storage="data1/ボイス/v_lun4724.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我的个子太小了，就连衣服本来的印象都变成了短小精干，不管怎么走，迫力都出不来。实际上，其他班都选择了最高的人当模特」只有这个没办法安慰，因为变成那种风格也是事实。
[p page="【樱小路露娜】「我的个子太小"]
[playse buf=0 storage="data14/ボイス/v_yuu0728.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是纯朴又不失魅力哦，所以才被选为最优秀奖」
[p page="【大藏游星】「但是纯朴又不失"]
[playse buf=0 storage="data1/ボイス/v_lun4725.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那是因为你做的衣服很好」
[p page="【樱小路露娜】「那是因为你做"]
[playse buf=0 storage="data14/ボイス/v_yuu0729.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「也多亏了露娜的设计哦」
[p page="【大藏游星】「也多亏了露娜的"]
[playse buf=0 storage="data1/ボイス/v_lun4726.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是啊，表扬那方面的话我就很开心，因为那是我从今以后战斗的领域啊」
[p page="【樱小路露娜】「是啊，表扬那"]
[playse buf=0 storage="data14/ボイス/v_yuu0730.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「只是，我也是在那件衣服预定是露娜穿的基础上才做的。所以我希望作为『穿的人』的露娜这次也能受到好评」
[p page="【大藏游星】「只是，我也是在"]
[playse buf=0 storage="data1/ボイス/v_lun4727.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
[p page="【樱小路露娜】「嗯……」"]
[playse buf=0 storage="data14/ボイス/v_yuu0731.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「舞台表现非常棒哦」
[p page="【大藏游星】「舞台表现非常棒"]
[playse buf=0 storage="data1/ボイス/v_lun4728.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯。仅限今天，表扬我走台也很开心，虽然不想再做第二次了。假如描绘出了你所想象的世界，我会感到自豪的」
[p page="【樱小路露娜】「嗯。仅限今天"]
[playse buf=0 storage="data14/ボイス/v_yuu0732.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不，已经超出想象了」从后面亲吻耳垂之后，可以看到露娜的肌肤迅速被红潮覆盖。因为她已经害羞了，所以我不能点明。对于不想让人发现她正在害羞的露娜来说，真是一种可怜的体质。
[p page="【大藏游星】「不，已经超出想"]
[cm]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png"]
[playse buf=0 storage="data1/ボイス/v_lun4729.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「切，完全高兴起来了……心情真爽」
[p page="【樱小路露娜】「切，完全高兴"]
[playse buf=0 storage="data14/ボイス/v_yuu0733.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「既然很高兴就不用感到懊悔了，我还想继续增加这种机会呢」
[p page="【大藏游星】「既然很高兴就不"]
[playse buf=0 storage="data1/ボイス/v_lun4730.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我不否定这一点，但是果然太害臊了」不过，和她那固执的话语截然相反，她的后脑勺靠到了我的胸膛上。
[p page="【樱小路露娜】「我不否定这一"]
[playse storage="data5/効果音/se122.ogg" buf="1"]
[cm]
对我来说，这种坦率的表现反而比较容易应对。我轻轻地把下巴放在露娜的头顶。
[p page="对我来说，这种坦率的表现反而"]
[playse buf=0 storage="data1/ボイス/v_lun4731.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，说起来，我有一个必须向你确认的事情」
[p page="【樱小路露娜】「啊，说起来，"]
[stopse buf="1"]
[playse buf=0 storage="data14/ボイス/v_yuu0734.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯？什么？重要的事情？」
[p page="【大藏游星】「嗯？什么？重要"]
[playse buf=0 storage="data1/ボイス/v_lun4732.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我想那是比较影响今后生活的事情」
[p page="【樱小路露娜】「我想那是比较"]
[playse buf=0 storage="data14/ボイス/v_yuu0735.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是、是吗。什么啊，说说看？」希望不是沉重的话题……虽然这么想着，但是心里没什么线索。
[p page="【大藏游星】「是、是吗。什么"]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11a.png"]
[stopbgm]
[playse buf=0 storage="data1/ボイス/v_lun4733.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「凑的初恋是你啊……」沉重的话题……
[p page="【樱小路露娜】「凑的初恋是你"]
[playse storage="data5/効果音/se826.ogg" buf="1"]
[playse buf=0 storage="data14/ボイス/v_yuu0736.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……没错哦。不过我已经对她说过对不起了。凑也只是有点困扰而已，她说我们不用特别注意，就是这样，嗯」
[p page="【大藏游星】「嗯……没错哦。"]
[stopbgm]
[playse buf=0 storage="data1/ボイス/v_lun4734.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊。还是尽可能不要在人前表现出恋人的气氛吧。今天里想奈也多次说到恋人、交往之类的话，让我有点在意」
[p page="【樱小路露娜】「啊。还是尽可"]
[playse buf=0 storage="data14/ボイス/v_yuu0737.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我们要是成天形影不离，大家也会很困扰的，还是自然一点比较好呢。总之两个人单独相处的时候，再恢复恋人关系比较好」
[p page="【大藏游星】「我们要是成天形"]
[stopse buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun4735.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是啊……嗯」
[p page="【樱小路露娜】「是啊……嗯」"]
[playse buf=0 storage="data14/ボイス/v_yuu0738.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……」嗯。虽然是个无法回避的话题，但是在如此幸福的时候还是不说也罢。啊，趁此机会问个之前想问的事情吧。
[p page="【大藏游星】「嗯……」嗯。虽"]
[playse buf=0 storage="data14/ボイス/v_yuu0739.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「话说……」
[p page="【大藏游星】「话说……」"]
[playse buf=0 storage="data1/ボイス/v_lun4736.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
[p page="【樱小路露娜】「嗯？」"]
[playse buf=0 storage="data14/ボイス/v_yuu0740.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「今天早上，在我还没睡醒的时候，露娜就去学校了，其实把我叫起来也好」
[p page="【大藏游星】「今天早上，在我"]
[playse buf=0 storage="data1/ボイス/v_lun4737.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「因为我扮演的是一夜情的女子啊，就算把你叫起来也无法一起出去吧」
[p page="【樱小路露娜】「因为我扮演的"]
[playse buf=0 storage="data14/ボイス/v_yuu0741.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「话虽如此，至少把我叫醒再走也好啊。实际上我都差点睡过头了」
[p page="【大藏游星】「话虽如此，至少"]
[playse buf=0 storage="data1/ボイス/v_lun4738.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛，很多天不睡觉的话就会那样吧，况且看到你那安详的睡脸我也不忍心把你叫醒」
[p page="【樱小路露娜】「嘛，很多天不"]
[playse buf=0 storage="data1/ボイス/v_lun4739.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「另外，其实我心里也挺纠结。虽然想让你看看你做的衣服在舞台上展出的样子，但是让你看到非专业人士的我当模特的话，心里果然还是很抗拒」
[p page="【樱小路露娜】「另外，其实我"]
[playse buf=0 storage="data1/ボイス/v_lun4740.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以我只设置了闹钟，采取了考验你运气的方法，结果似乎恶运相当强啊」
[p page="【樱小路露娜】「所以我只设置"]
[playse buf=0 storage="data14/ボイス/v_yuu0742.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，能看到露娜的登场真的太好了，纯粹被感动了」
[p page="【大藏游星】「嗯，能看到露娜"]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11b.png"]
[playse buf=0 storage="data1/ボイス/v_lun4741.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……所以说，那个话题太害臊了，别老是提起」
[p page="【樱小路露娜】「嗯……所以说"]
[playse buf=0 storage="data1/ボイス/v_lun4742.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「以前一直被逐出前台那种华丽的地方，昨天感受到自己的身体曝光在众目睽睽之下，真的快要魂不附体了」
[p page="【樱小路露娜】「以前一直被逐"]
[playse buf=0 storage="data1/ボイス/v_lun4743.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我现在很尊敬本职模特哦。从这个意义上说，那也是个不错的体验。今后对待模特，我会抱着尊敬之心接触她们的」
[p page="【樱小路露娜】「我现在很尊敬"]
[playse buf=0 storage="data14/ボイス/v_yuu0743.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「你在舞台上明明那么威风凛凛，何必自谦」
[p page="【大藏游星】「你在舞台上明明"]
[playse buf=0 storage="data1/ボイス/v_lun4744.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「笨蛋，我已经使出了浑身解数，心脏还扑通扑通地跳个不停」
[p page="【樱小路露娜】「笨蛋，我已经"]
[playse buf=0 storage="data1/ボイス/v_lun4745.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「话虽如此，因为不能带你一起去，反而能够壮起胆子了。虽然也很紧张，但是想起以前和你的每一次谈话，破釜沉舟的觉悟就变得更加坚强」
[p page="【樱小路露娜】「话虽如此，因"]
[playse buf=0 storage="data14/ボイス/v_yuu0744.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢」
[p page="【大藏游星】「谢谢」"]
[playse buf=0 storage="data1/ボイス/v_lun4746.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「绝对……不想和你分开」
[p page="【樱小路露娜】「绝对……不想"]
[playse buf=0 storage="data14/ボイス/v_yuu0745.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢……多亏了露娜的这份觉悟，我们才能这样在一起，我很感谢」
[p page="【大藏游星】「谢谢……多亏了"]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png"]
[playse buf=0 storage="data1/ボイス/v_lun4747.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」抱着露娜的胳膊更使劲了。一旦放手就再也触碰不到了，想到这些就非常害怕。不过那种未来已经不存在了，所以我们才能互相追求。
[p page="【樱小路露娜】「嗯……」抱着"]
[playse buf=0 storage="data1/ボイス/v_lun4748.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
[p page="【樱小路露娜】「嗯……」"]
[playse buf=0 storage="data14/ボイス/v_yuu0746.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
[p page="【大藏游星】「…………」"]
[playse buf=0 storage="data1/ボイス/v_lun4749.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不，其实是……」
[p page="【樱小路露娜】「不，其实是…"]
[playse buf=0 storage="data14/ボイス/v_yuu0747.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
[p page="【大藏游星】「诶？」"]
[playse buf=0 storage="data1/ボイス/v_lun4750.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「一旦想起紧张的场面，身体就会发热呢。我到这里来的一部分原因是，一个人想起展会的事情就无论如何也平静不下来」
[p page="【樱小路露娜】「一旦想起紧张"]
[playse buf=0 storage="data14/ボイス/v_yuu0748.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，是的……诶？」
[p page="【大藏游星】「啊，是的……诶"]
[playse buf=0 storage="data1/ボイス/v_lun4751.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我想和你贴得更近」
[p page="【樱小路露娜】「我想和你贴得"]
[playse buf=0 storage="data14/ボイス/v_yuu0749.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」听了这种话之后，又想接吻了，就像第二次互相接触时候的那种热吻。
[p page="【大藏游星】「…………」听了"]
[playse buf=0 storage="data14/ボイス/v_yuu0750.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个……」
[p page="【大藏游星】「那个……」"]
[playse buf=0 storage="data1/ボイス/v_lun4752.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
[p page="【樱小路露娜】「嗯？」"]
[playse buf=0 storage="data14/ボイス/v_yuu0751.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「面向这边……闭上眼睛？」
[p page="【大藏游星】「面向这边……闭"]
[playse buf=0 storage="data1/ボイス/v_lun4753.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「很渴求啊，没想到你会主动说出这种话呢」那是因为，嘛，我喜欢和露娜接吻。我想快速前进，不太想贪婪地索取。
[p page="【樱小路露娜】「很渴求啊，没"]
[playse buf=0 storage="data1/ボイス/v_lun4754.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……只是，虽然被你渴求也挺开心的，我果然还是想像以前那样对你为所欲为」
[p page="【樱小路露娜】「嗯……只是，"]
[playse buf=0 storage="data14/ボイス/v_yuu0752.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「你说了很不得了的话呢」虽然知道露娜有S性格，但没想到在这种时候也会出现。
[p page="【大藏游星】「你说了很不得了"]
[playse buf=0 storage="data1/ボイス/v_lun4755.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「看样子你好像忘了，以前有个保留回答的问题还记得吗？」
[p page="【樱小路露娜】「看样子你好像"]
[playse buf=0 storage="data14/ボイス/v_yuu0753.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
[p page="【大藏游星】「诶？」"]
[playse buf=0 storage="data1/ボイス/v_lun4756.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「就是我和你的关系。虽然普通的恋人关系也无所谓……如果让我主导比较好的话，以前的主从关系我也会欣然接受的」
[p page="【樱小路露娜】「就是我和你的"]
[playse buf=0 storage="data14/ボイス/v_yuu0754.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈？」
[p page="【大藏游星】「哈？」"]
[playse buf=0 storage="data1/ボイス/v_lun4757.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「以前也问过吧，是恋人关系好呢，还是主从关系好？现在不是应该做出决定吗」
[p page="【樱小路露娜】「以前也问过吧"]
[playse buf=0 storage="data1/ボイス/v_lun4758.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「提醒一下，如你所知，我多少有些虐待倾向，也会做出一些出格的行为。要点是，选择正常关系还是想变成非正常关系呢」
[p page="【樱小路露娜】「提醒一下，如"]
[playse buf=0 storage="data14/ボイス/v_yuu0755.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶」
[p page="【大藏游星】「诶」"]
[playse storage="data5/効果音/se134a.ogg" buf="1"]
[cm]
诶诶诶……说起来我好像确实被问过这个问题。那个时候就意识到这是个非常重大的选择……确实，从前者转移到后者似乎是可能的，然而一旦选择了后者，我觉得可能就再也无法反抗了。但是如果说了「请露娜大人随心所欲吧」之类的话，无法想象会变成什么情况，只知道确实会发生可怕的事情。这种事情似乎根本无从考虑……怎么办？
[p page="诶诶诶……说起来我好像确实被"]
[stopse buf="1"]

*SecneBack
[msgshow]
[link target="*Qsel1_0"]恋人关系[endlink]
[link target="*Qsel1_1"]主从关系[endlink]
[p]
*Qseldone_1
[cm]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/l12_04d1.ks" target="*MAIN"]

*Qsel1_0
[call storage="scenario/select.ks" target="*L12_04D0_sel1_0"]
[jump target="*Qseldone_1"]

*Qsel1_1
[call storage="scenario/select.ks" target="*L12_04D0_sel1_1"]
[jump target="*Qseldone_1"]
