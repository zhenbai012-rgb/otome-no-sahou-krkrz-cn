; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"游龙戏凤（玛丽莲·梦露同名电影）\"|\"9月上旬\""]
[eval exp='global.SceneName = "游龙戏凤（玛丽莲·梦露同名电影）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/u32_02e.ks" target="*MAIN"]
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
[playbgm storage="data1/音楽/bgm42.ogg"]
[layopt layer=2 page=fore visible=false]
[playse buf=0 storage="data12/ボイス/v_ufj33303.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那么王子，给我老实待着别动」
[p page="【尤希尔】「那么王子，给我老"]
[playse buf=0 storage="data13/ボイス/v_asa33304.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「老实待着？」
[p page="【大藏游星】「老实待着？」"]
[faceimg file="大蔵遊星/ASA_F_4_1_00"]
[playse buf=0 storage="data12/ボイス/v_ufj33304.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我平常就觉得了，游星总是在考虑要取悦我，考虑让自己获得愉悦的意识很淡薄」
[p page="【尤希尔】「我平常就觉得了，"]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data12/立ち絵/ユルシュール/ufj_l_1_0_03.png"]
[playse buf=0 storage="data13/ボイス/v_asa33305.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我记得以前好像也说过，没有这回事哦。但是，我的愉悦是建立在对方能够开心的基础上的，这是事实」
[p page="【大藏游星】「我记得以前好像"]
[faceimg file="大蔵遊星/ASA_F_4_1_04"]
[playse buf=0 storage="data12/ボイス/v_ufj33305.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那么，如果我告诉你无视我也可以呢？」
[p page="【尤希尔】「那么，如果我告诉"]
[playse buf=0 storage="data13/ボイス/v_asa33306.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔嗯……」
[p page="【大藏游星】「唔嗯……」"]
[faceimg file="大蔵遊星/ASA_F_4_1_03"]
[cm]
如果不用考虑为尤希服务的话……
[p page="如果不用考虑为尤希服务的话…"]
[playse buf=0 storage="data13/ボイス/v_asa33307.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「咦？好像没什么特别想做的事了呢？」
[p page="【大藏游星】「咦？好像没什么"]
[faceimg file="大蔵遊星/ASA_F_4_1_05"]
[playse buf=0 storage="data12/ボイス/v_ufj33306.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「果然会变成这样啊，那就让我强行使你产生感觉吧」
[p page="【尤希尔】「果然会变成这样啊"]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/ユルシュール/ufj_l_5_0_03.png"]
[playse buf=0 storage="data13/ボイス/v_asa33308.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哇」
[p page="【大藏游星】「哇」"]
[faceimg file="大蔵遊星/ASA_F_4_1_15"]
[cm]
被尤希这么说了之后，我也第一次开始反省起自己缺乏对性的积极性。但是我最喜欢的，就是让喜欢的人能露出高兴的表情嘛。在我这么考虑的期间，尤希开始脱起身上的衣服。
[p page="被尤希这么说了之后，我也第一"]
[cm]
[facehide]
[qlie tag="savefilter" arg="1"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34a.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33307.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我想要游星变得会去主动渴求我的身体」不如说，这个怎么看都是我被袭击了啊。
[p page="【尤希尔】「我想要游星变得会"]
[playse buf=0 storage="data12/ボイス/v_ufj33308.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「如果我碰到哪儿让你觉得舒服的话，就一点不漏地告诉我吧。我不是对你说不要跟我客气，我是在命令你必须要告诉我」尤希捏住我的乳头开始不断玩弄起来。
[p page="【尤希尔】「如果我碰到哪儿让"]
[playse buf=0 storage="data13/ボイス/v_asa33309.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个……与其说客气，如果我说停手的话你会听吗？」
[p page="【大藏游星】「那个……与其说"]
[playse buf=0 storage="data12/ボイス/v_ufj33309.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「如果是『痛』的话我会停下，但如果是『害羞』的话我是不会停的」
[p page="【尤希尔】「如果是『痛』的话"]
[playse buf=0 storage="data13/ボイス/v_asa33310.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不知不觉已经被尤希主动进攻了……？」
[p page="【大藏游星】「不知不觉已经被"]
[playse buf=0 storage="data12/ボイス/v_ufj33310.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不是这样的，只是在开发游星而已。最终目的是让变得像野兽一样的游星来忘我地主动贪求我的身体」会变成那样么……野兽。
[p page="【尤希尔】「不是这样的，只是"]
[playse buf=0 storage="data13/ボイス/v_asa33311.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「什么都不做的我，与其说是野兽，不如说是树懒呢」
[p page="【大藏游星】「什么都不做的我"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data13/ボイス/v_asa33312.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊！」
[p page="【大藏游星】「啊！」"]
[font size="30:30"]
[cm]
她用手指握住了我重要部位的敏感尖端。
[p page="她用手指握住了我重要部位的敏"]
[font size="24:24"]
[playse buf=0 storage="data12/ボイス/v_ufj33311.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「感觉舒服吗……？」
[p page="【尤希尔】「感觉舒服吗……？"]
[playse buf=0 storage="data13/ボイス/v_asa33313.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「比起舒服，不如说好痒啊……是那种不想被人多次触摸的感觉……」
[p page="【大藏游星】「比起舒服，不如"]
[playse buf=0 storage="data13/ボイス/v_asa33314.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊！不，等等！」
[p page="【大藏游星】「啊！不，等等！"]
[font size="30:30"]
[cm]
「不想被人多次触摸」的话刚一说完，她的手像是摩擦一般地抚摸起我的命根，从未有过的难忍感触向我袭来。
[p page="「不想被人多次触摸」的话刚一"]
[font size="24:24"]
[playse buf=0 storage="data13/ボイス/v_asa33315.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤希，这个我不喜欢啊。这并不是『舒服』，而是『难以忍受』啊」
[p page="【大藏游星】「尤希，这个我不"]
[playse buf=0 storage="data12/ボイス/v_ufj33312.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「痒吗？还是说疼呢？」
[p page="【尤希尔】「痒吗？还是说疼呢"]
[playse buf=0 storage="data13/ボイス/v_asa33316.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哪个都不是，打个比方的话，就是从来没有暴露于外的娇柔肌肤被握住了的感觉」
[p page="【大藏游星】「哪个都不是，打"]
[playse buf=0 storage="data12/ボイス/v_ufj33313.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这和舒服有什么区别？这么摩擦的话，你的身体也会颤抖，被我握住的地方也会变大，你的气息也会变得凌乱」
[p page="【尤希尔】「这和舒服有什么区"]
[playse buf=0 storage="data13/ボイス/v_asa33317.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是，并没有像平常那样的有什么要射出来的感觉哦，有的只是无论如何都难以忍耐的感觉」
[p page="【大藏游星】「但是，并没有像"]
[playse buf=0 storage="data12/ボイス/v_ufj33314.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那么，把这个难以忍耐的感觉一直忍耐下去的话会怎么样呢？」听到尤希残忍的质问，我不停地用力摇着头。虽然应该不是想要欺负我，但尤希正用探究真伪似的表情看着我的脸。但是，如果真的被做了那样的事的话，只要我的身体没被固定，就一定会挣扎吧。
[p page="【尤希尔】「那么，把这个难以"]
[playse buf=0 storage="data12/ボイス/v_ufj33315.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「干着的话确实是难以忍耐呢，但是只要抹上些唾液什么的就没问题了吧？」
[p page="【尤希尔】「干着的话确实是难"]
[playse buf=0 storage="data13/ボイス/v_asa33318.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「别说没问题了，那反而会在其他意义上让我忍不住了。说不定很快就会射出来了」
[p page="【大藏游星】「别说没问题了，"]
[playse buf=0 storage="data12/ボイス/v_ufj33316.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那可不行。我要做到还差一点的时候就收手，让你着急，最终让你忍耐不住，主动来渴求我的身体」
[p page="【尤希尔】「那可不行。我要做"]
[playse buf=0 storage="data13/ボイス/v_asa33319.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「正常地来就好啊，正常地来的话，我觉得自己应该也是会想要和尤希结合的哦？」
[p page="【大藏游星】「正常地来就好啊"]
[playse buf=0 storage="data12/ボイス/v_ufj33317.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「所以说，我想看到的不是像这样冷静思考的状态，而是你欲火攻心的脸啊」尤希将唾液滴在了自己的手上。明白接下来自己将会被怎么对待，虽然我很想阻止，但考虑到这个行为的最终目的，又让我很难去开口拒绝。
[p page="【尤希尔】「所以说，我想看到"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34b.png"]
尤希沾着温暖粘液的手，包裹住了我敏感的尖端，有种粘湿而淫靡的感觉
[p page="尤希沾着温暖粘液的手，包裹住"]
[playse buf=0 storage="data13/ボイス/v_asa33320.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呜……很舒服，哦？」
[p page="【大藏游星】「呜……很舒服，"]
[playse buf=0 storage="data12/ボイス/v_ufj33318.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我还没动呢，接下来才是舒服的时候」伴随着尤希的手的上下动作，不论是视觉也好，听觉也好，触觉也好，都能感觉到我的尖端正被粘液所缠绕。代替润滑油的唾液的粘滑感触，让这个行为变得淫靡起来，手掌的摩擦也逐渐变得充满官能色彩。润滑油不够用了的话，尤希会马上用另一侧的手带来新的唾液补给。顺便，我胸部的凸起也被附着上了同样的东西。
[p page="【尤希尔】「我还没动呢，接下"]
[playse buf=0 storage="data13/ボイス/v_asa33321.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈……嗯，啊……」
[p page="【大藏游星】「哈……嗯，啊…"]
[playse buf=0 storage="data12/ボイス/v_ufj33319.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「表情开始变得迷乱起来了……这是有感觉的证据。想要用我的身体的话，随时说出来也没关系哦？」
[p page="【尤希尔】「表情开始变得迷乱"]
[playse buf=0 storage="data13/ボイス/v_asa33322.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那，让我用用吧……尤希的身体」
[p page="【大藏游星】「那，让我用用吧"]
[playse buf=0 storage="data12/ボイス/v_ufj33320.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「你想要怎么做呢？」
[p page="【尤希尔】「你想要怎么做呢？"]
[playse buf=0 storage="data13/ボイス/v_asa33323.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这个倒是还没想好……」
[p page="【大藏游星】「这个倒是还没想"]
[playse buf=0 storage="data13/ボイス/v_asa33324.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊！等等等等，呀，要射了……那里，很敏感……！」我的东西被她上下高速地摩擦着，似乎是不能原谅我刚刚的敷衍。不久，她的食指伸向了我那部分的中心线，以我最敏感的地方为对象，用爱抚的手势动了起来。那明显是看穿了我的快感点的刺激，正时缓时急地动着，有意让我着急。
[p page="【大藏游星】「啊！等等等等，"]
[playse buf=0 storage="data13/ボイス/v_asa33325.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔，呜呜……那种，让我着急的动作……啊……嗯……」
[p page="【大藏游星】「唔，呜呜……那"]
[playse buf=0 storage="data12/ボイス/v_ufj33321.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼呼，能感觉到我的手中在一跳一跳的呢。我每次做的时候，也不是什么都没有考虑的哦？」
[p page="【尤希尔】「呼呼，能感觉到我"]
[playse buf=0 storage="data12/ボイス/v_ufj33322.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「像这样充分润滑之后，就能明白到底要用多大程度的力气才好了」尤希改变了手握的方法。从之前的以上下摩擦为主的姿势，变成了稍微留出点缝隙，手腕九十度弯曲反复的姿势。她的手一下下地回转着，手中握着我的尖端。
[p page="【尤希尔】「像这样充分润滑之"]
[playse buf=0 storage="data12/ボイス/v_ufj33323.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这种激烈的，已经！」
[p page="【尤希尔】「这种激烈的，已经"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34c.png"]
[playse buf=0 storage="data13/ボイス/v_asa33326.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呀啊啊！」那是让我下意识把脚都打开了的强烈快感。今天尤希的目的我终于明白了。她并不是想要刺激本体部分来压榨我，而是想要通过执拗地刺激尖端，让我的大脑被快感充满。
[p page="【大藏游星】「呀啊啊！」那是"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34b.png"]
[playse buf=0 storage="data13/ボイス/v_asa33327.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，哈……哈……尤，尤希……是想让我更有男子汉气概，还是想让我屈服，到底是哪边……」
[p page="【大藏游星】「哈，哈……哈…"]
[playse buf=0 storage="data12/ボイス/v_ufj33324.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「没有男子汉气概也没关系。我想让你变成像是一心向你索吻时的我一样的，满脑子都是恋爱的笨蛋」
[p page="【尤希尔】「没有男子汉气概也"]
[playse buf=0 storage="data13/ボイス/v_asa33328.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个，不要」
[p page="【大藏游星】「那个，不要」"]
[playse buf=0 storage="data12/ボイス/v_ufj33325.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那我就要，这么做了！」
[p page="【尤希尔】「那我就要，这么做"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34c.png"]
[playse buf=0 storage="data13/ボイス/v_asa33329.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呀啊啊啊！」又被做了舒服的事。这样持续下去的话，就会像尤希说的那样沉醉其中了。而且尤希又开始施展起新的技巧了。她的手一边回转一边向上移动，用手掌轻拔着我的尖端。那个动作就像是握住鳗鱼的尾巴，开始用手往前挤一样。在她往前挤弄的瞬间，一阵像是高潮后的尖端被用手捻了一样的快感传来，令人难以忍耐。这时，胸口的突起也被捏住，到底是身体的哪里舒服，我已经搞不清楚了。
[p page="【大藏游星】「呀啊啊啊！」又"]
[playse buf=0 storage="data12/ボイス/v_ufj33326.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这样做……会露出很舒服的表情呢？」
[p page="【尤希尔】「这样做……会露出"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34b.png"]
[cm]
这种情况，被她发现了。尤希在手上涂满唾液，小心翼翼地握住了我的尖端。
[p page="这种情况，被她发现了。尤希在"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34c.png"]
[cm]
那之后被尤希挤弄了很多次。布满唾液的我的尖端，在尤希手的挤弄下，发出咕啾咕啾的响声。虽然每次我都用尽全身力气去抵抗快感，但不知为何并不奏效，射精的感觉也完全没有。我仅仅是一味地被注入快感，一点要射出来的迹象都没有。
[p page="那之后被尤希挤弄了很多次。布"]
[playse buf=0 storage="data13/ボイス/v_asa33330.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊、啊、呀……呜！呀，呼啊、哇……」
[p page="【大藏游星】「啊、啊、呀……"]
[playse buf=0 storage="data13/ボイス/v_asa33331.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，不要……啊，啊啊！呀！嗯，咕……嗯、咕，啊，呀啊！」
[p page="【大藏游星】「啊，不要……啊"]
[playse buf=0 storage="data12/ボイス/v_ufj33327.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼呼，好可爱……再迷乱一些也可以哦？是这里想被玩弄吗？」
[p page="【尤希尔】「呼呼，好可爱……"]
[playse buf=0 storage="data13/ボイス/v_asa33332.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯！」连平常不怎么敏感的乳头都变得敏感起来了。被尤希握住之后，那仿佛让我身体最深处都颤抖起来的感觉，使我的大脑变得迷迷糊糊的。这种的，不要……简直，就像是我自己一个人被弄得有感觉了一样……。
[p page="【大藏游星】「嗯！」连平常不"]
[playse buf=0 storage="data13/ボイス/v_asa33333.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，呼……哈，呀……尤希……！」融化了，大脑快要融化了。想要高潮，想要更有感觉，想要和眼前的人痴缠在一起。亲吻，想要亲吻。不是仅有嘴唇相接的吻，而是想要舌头搅在一起，相互交换唾液的深度的吻。
[p page="【大藏游星】「嗯，呼……哈，"]
[playse buf=0 storage="data13/ボイス/v_asa33334.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「喜欢……」
[p page="【大藏游星】「喜欢……」"]
[playse buf=0 storage="data12/ボイス/v_ufj33328.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶？」
[p page="【尤希尔】「诶？」"]
[playse buf=0 storage="data13/ボイス/v_asa33335.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「喜欢……我喜欢尤希……所以，想接吻」
[p page="【大藏游星】「喜欢……我喜欢"]
[playse buf=0 storage="data12/ボイス/v_ufj33329.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星你想要？」
[p page="【尤希尔】「游星你想要？」"]
[playse buf=0 storage="data13/ボイス/v_asa33336.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。想要，接吻……想要和尤希，尽情接吻」
[p page="【大藏游星】「嗯。想要，接吻"]
[playse buf=0 storage="data12/ボイス/v_ufj33330.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「一直在等着你对我说这种话……一直以来的忍耐终于有回报了」
[p page="【尤希尔】「一直在等着你对我"]
[playse buf=0 storage="data13/ボイス/v_asa33337.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯唔……」
[p page="【大藏游星】「嗯唔……」"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34d.png"]
我主动吸住了尤希的嘴唇，那泛着艳光的桃色肌肤被我用力夺走。平常会主动把舌头伸过来的尤希什么也没做。无论如何都想要去索取的我，将自己的舌头插入她的口内，把自己的唾液送了过去。尽情地舔着尤希口中的各个角落。这个动作，也让她玩弄我尖端的手，变得更加激烈起来。想要被做更多的事，想要去做更多，也想让尤希来渴求我。比平常更激烈地搅动着舌头。迄今为止都只认为是义务动作的深吻，居然是这么舒服的事，我今天终于明白了。
[p page="我主动吸住了尤希的嘴唇，那泛"]
[playse buf=0 storage="data13/ボイス/v_asa33338.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯啾……嗯，啾，啾……啾，啾，啾……」
[p page="【大藏游星】「嗯啾……嗯，啾"]
[playse buf=0 storage="data12/ボイス/v_ufj33331.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，唔……啾，啾，啪……哈，嗯……嗯啾，啾……」
[p page="【尤希尔】「嗯，唔……啾，啾"]
[playse buf=0 storage="data13/ボイス/v_asa33339.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈……啾，啾……稍微，有点能明白尤希的心情了，也说不定……嗯」
[p page="【大藏游星】「哈……啾，啾…"]
[playse buf=0 storage="data12/ボイス/v_ufj33332.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，啾，就……啾，啾……我的心情……吗？」
[p page="【尤希尔】「嗯，啾，就……啾"]
[playse buf=0 storage="data13/ボイス/v_asa33340.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……自己想要去索取的时候，也希望对方能够来向自己索取……感觉能明白这种心情了。刚刚非常想要将舌头交缠在一起……所以也希望尤希能这么做」
[p page="【大藏游星】「嗯……自己想要"]
[playse buf=0 storage="data12/ボイス/v_ufj33333.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「你终于能明白了吗……？我之前一直都是这种心情。当然，你想要为我努力我也很高兴，但是刚接吻的时候，那种非常努力地想要索取的心情也传达过来了……呼呼」
[p page="【尤希尔】「你终于能明白了吗"]
[playse buf=0 storage="data13/ボイス/v_asa33341.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「对不起。但是现在，非常想要接吻」
[p page="【大藏游星】「对不起。但是现"]
[playse buf=0 storage="data12/ボイス/v_ufj33334.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「只是接吻而已吗？」尤希的手再次握住我的尖端，咕噜咕噜地回转起来。身体不由自主地颤抖，下意识地漏出了甘美的呻吟。除了向快感屈服，我已经别无手段了。
[p page="【尤希尔】「只是接吻而已吗？"]
[playse buf=0 storage="data13/ボイス/v_asa33342.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「想要和尤希做……想要插进尤希的身体里」
[p page="【大藏游星】「想要和尤希做…"]
[playse buf=0 storage="data12/ボイス/v_ufj33335.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我想要你说得更清楚一些」
[p page="【尤希尔】「我想要你说得更清"]
[playse buf=0 storage="data13/ボイス/v_asa33343.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「想要在尤希的身体……在尤希的身体里，一直做到最后射出来」
[p page="【大藏游星】「想要在尤希的身"]
[playse buf=0 storage="data12/ボイス/v_ufj33336.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「以怎么样的方式？」
[p page="【尤希尔】「以怎么样的方式？"]
[playse buf=0 storage="data13/ボイス/v_asa33344.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「想要用能和尤希贴得最紧的体位……在肌肤的密着中连为一体」
[p page="【大藏游星】「想要用能和尤希"]
[playse buf=0 storage="data12/ボイス/v_ufj33337.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好吧。我满意了」尤希开始脱掉内衣。因为是我自己说出口的愿望，所以我也一样。
[p page="【尤希尔】「好吧。我满意了」"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj35a.png"]
将尤希放在膝上，把自己的一部分埋进她的身体之中。
[p page="将尤希放在膝上，把自己的一部"]
[playse buf=0 storage="data12/ボイス/v_ufj33338.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……嗯，呼……呼呼，很舒服……啊，我好像也已经兴奋了呢……」
[p page="【尤希尔】「嗯……嗯，呼……"]
[playse buf=0 storage="data13/ボイス/v_asa33345.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也是……好舒服，因为一直被尤希用手爱抚……」
[p page="【大藏游星】「我也是……好舒"]
[playse buf=0 storage="data12/ボイス/v_ufj33339.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼呼，刚一直在敏感地反应着，非常可爱呢……嗯！　嗯嗯……哈，哈，嗯嗯……」
[p page="【尤希尔】「呼呼，刚一直在敏"]
[playse buf=0 storage="data13/ボイス/v_asa33346.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，哈哇……哇，舒服得好像马上就要射出来一样呢……」
[p page="【大藏游星】「哈，哈哇……哇"]
[playse buf=0 storage="data12/ボイス/v_ufj33340.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「在任何你喜欢的时候射出来都可以……因为我们两个的结合，已经是决定好的了呢」这是……要我就这样射在尤希体内的意思吗。如果可以什么都不去考虑，将这股快感在喜欢的时间释放出来的话，就可以尽情地贪求自己的欲望。我一反常态地激烈动着腰，虽然并不想变成野兽，但是一想到尤希的身体正紧紧地裹缠着我，理性就似乎在一点点地崩溃。
[p page="【尤希尔】「在任何你喜欢的时"]
[playse buf=0 storage="data12/ボイス/v_ufj33341.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯！呼，哇，啊啊……嗯，嗯嗯，……嗯，不要，啊……啊啊」
[p page="【尤希尔】「嗯！呼，哇，啊啊"]
[playse buf=0 storage="data12/ボイス/v_ufj33342.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「再，再来……再多让我看看这样的你……嗯，嗯嗯，哈……」
[p page="【尤希尔】「再，再来……再多"]
[playse buf=0 storage="data12/ボイス/v_ufj33343.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「喜欢……最喜欢你了，再抱紧些……用力……喜欢……啊，哈……啊啊，啊嗯！」尤希手臂的力量变得更强。被她紧紧抱住的我，没办法去做自己想要的接吻，只能吻上了陶醉之中的尤希的脖颈。
[p page="【尤希尔】「喜欢……最喜欢你"]
[playse buf=0 storage="data12/ボイス/v_ufj33344.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，啊，啊……嗯！嗯唔，呼，哈、嗯……嗯嗯，嗯！嗯嗯！呀！」
[p page="【尤希尔】「哈，啊，啊……嗯"]
[playse buf=0 storage="data12/ボイス/v_ufj33345.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，啊，啊啊……啊啊，啊，嗯……嗯，咕，啊……呀……呀」
[p page="【尤希尔】「啊啊，啊，啊啊…"]
[playse buf=0 storage="data12/ボイス/v_ufj33346.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「像这样赤裸身体的话……看起来真的只是个男孩子呢……变装成女性时的样子，几乎都看不出来了……」
[p page="【尤希尔】「像这样赤裸身体的"]
[playse buf=0 storage="data13/ボイス/v_asa33347.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……因为，现在我是尤希的恋人……」
[p page="【大藏游星】「嗯……因为，现"]
[playse buf=0 storage="data12/ボイス/v_ufj33347.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是的……是我，深爱的人……是今后，我要一生相伴的人……喜欢，喜欢你，我爱你……」
[p page="【尤希尔】「是的……是我，深"]
[playse buf=0 storage="data12/ボイス/v_ufj33348.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，今天，已经，不知道为何……啊，呼啊，啊……感觉好舒服……感觉太舒服了……嗯！」被紧紧裹缠的我的身体的某个部分，开始产生一种并非快感，而像是被压榨般的感触。
[p page="【尤希尔】「啊啊，今天，已经"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj35b.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33349.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，啊，啊，嗯，咕……嗯嗯！嗯，呀，哈……啊啊！啊啊啊啊！」
[p page="【尤希尔】「啊啊，啊，啊，嗯"]
[playse buf=0 storage="data12/ボイス/v_ufj33350.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「感觉……好，舒服……！啊，啊，啊啊啊……呀！嗯，咕，啊啊！」
[p page="【尤希尔】「感觉……好，舒服"]
[playse buf=0 storage="data12/ボイス/v_ufj33351.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈……呜，啊……嗯嗯……我的身体就这么好……让你能够如此得入迷吗……？」
[p page="【尤希尔】「哈……呜，啊……"]
[playse buf=0 storage="data13/ボイス/v_asa33348.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……能够用喜欢的人的身体尽情地追求快感太好了……虽然胸口都兴奋得觉得痛了……」
[p page="【大藏游星】「嗯……能够用喜"]
[playse buf=0 storage="data12/ボイス/v_ufj33352.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我、我也是一样……」
[p page="【尤希尔】「我、我也是一样…"]
[playse buf=0 storage="data13/ボイス/v_asa33349.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶……？」
[p page="【大藏游星】「诶……？」"]
[playse buf=0 storage="data12/ボイス/v_ufj33353.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我也，我也想要追求快感……想要两个人一起沉浸在这种行为中……」
[p page="【尤希尔】「我也，我也想要追"]
[playse buf=0 storage="data12/ボイス/v_ufj33354.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「接吻的时候我不也说过吗？不是哪边单方面地享受，而是两个人一起……不是两个人一起就没有意义了……嗯！」
[p page="【尤希尔】「接吻的时候我不也"]
[playse buf=0 storage="data12/ボイス/v_ufj33355.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「因为你不是佣人，而是我深爱的恋人呢……哈，啊啊……啊啊！」
[p page="【尤希尔】「因为你不是佣人，"]
[playse buf=0 storage="data13/ボイス/v_asa33350.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……我明白了，会试着去沉醉在尤希的身体里的……！」想要和最喜欢的人拥有同样的感情。为此，我开始了最后的抽插。
[p page="【大藏游星】「嗯……我明白了"]
[playse buf=0 storage="data12/ボイス/v_ufj33356.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯咕！咕，嗯嗯，哈，啊啊啊……啊，啊啊，啊，啊啊啊啊……！」
[p page="【尤希尔】「嗯咕！咕，嗯嗯，"]
[playse buf=0 storage="data12/ボイス/v_ufj33357.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊、啊啊、哈，啊啊……嗯！咕，嗯，嗯呜……啊啊啊啊，呀，啊啊啊！」
[p page="【尤希尔】「啊、啊啊、哈，啊"]
[playse buf=0 storage="data13/ボイス/v_asa33351.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，哈，哈……马，马上就要，射了……！」
[p page="【大藏游星】「哈，哈，哈……"]
[playse buf=0 storage="data12/ボイス/v_ufj33358.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好的……请直到最后，都一直看着我吧……！」腰部的撞击是如此激烈，连接合部粘液发出的水声都能听到。前所未有的快感狂潮，完全支配了我的大脑。
[p page="【尤希尔】「好的……请直到最"]
[playse buf=0 storage="data12/ボイス/v_ufj33359.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊！啊！啊啊啊啊！啊！哈，啊啊啊、嗯嗯，啊，啊啊啊啊！」
[p page="【尤希尔】「啊啊！啊！啊啊啊"]
[playse buf=0 storage="data12/ボイス/v_ufj33360.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，呀，啊……啊啊啊！呀……啊，啊啊，要来了，哈，啊啊啊啊，啊啊啊啊啊啊！」
[p page="【尤希尔】「啊，呀，啊……啊"]
[playse buf=0 storage="data12/ボイス/v_ufj33361.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，啊啊啊啊，啊……啊嗯！啊啊，啊嗯！哈，呼，啊啊，啊，啊啊啊啊，啊啊啊啊啊啊啊！」
[p page="【尤希尔】「啊，啊啊啊啊，啊"]
[playse buf=0 storage="data13/ボイス/v_asa33352.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「要射了……抱歉，要射了……啊，射了……！」被各种玩弄摩擦，已经充血到极限的尖端突然膨胀，我将仿佛是热量的化身的那个从尤希身体里抽出，然后爆发出来。
[p page="【大藏游星】「要射了……抱歉"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj35c.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33362.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊！啊啊啊啊！啊啊啊啊啊啊啊啊——！啊啊啊……」
[p page="【尤希尔】「啊！啊啊啊啊！啊"]
[playse buf=0 storage="data12/ボイス/v_ufj33363.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊，啊啊啊啊啊啊……」
[p page="【尤希尔】「啊啊，啊啊啊啊啊"]
[playse buf=0 storage="data12/ボイス/v_ufj33364.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊……」在发出一波高声的娇呼之后，尤希的声音和抱着我的手臂都逐渐失去了力量，瘫软地靠在了我的身上。用力地抱住那个身体，我也相当疲劳了，但是真的很舒服……
[p page="【尤希尔】「啊啊……」在发出"]
[playse buf=0 storage="data12/ボイス/v_ufj33365.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「游星……」尤希用精疲力尽的虚弱声音，对我说道。
[p page="【尤希尔】「游星……」尤希用"]
[playse buf=0 storage="data13/ボイス/v_asa33353.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「怎么了？刚才非常舒服，我一直到最后都在贪求着尤希哦」
[p page="【大藏游星】「怎么了？刚才非"]
[playse buf=0 storage="data12/ボイス/v_ufj33366.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那实在是太好了，但要是那样的话……」
[p page="【尤希尔】「那实在是太好了，"]
[playse buf=0 storage="data13/ボイス/v_asa33354.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
[p page="【大藏游星】「诶？」"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj35d.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33367.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「要是那样的话，为什么不顺势射到我的身体里呢？」被瞪了，这对我来说真是出乎预料。
[p page="【尤希尔】「要是那样的话，为"]
[playse buf=0 storage="data13/ボイス/v_asa33355.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶……要问为什么，现在怀上孩子的话还是会很伤脑筋吧」
[p page="【大藏游星】「诶……要问为什"]
[playse buf=0 storage="data12/ボイス/v_ufj33368.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「又是这种理性……明明说过那种东西不需要了嘛！」
[p page="【尤希尔】「又是这种理性……"]
[playse buf=0 storage="data13/ボイス/v_asa33356.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不、不，那是另外的问题啊！毕竟是刚刚才定下婚约，马上就有孩子的话，给家人的印象会变得多糟糕啊……」
[p page="【大藏游星】「不、不，那是另"]
[playse buf=0 storage="data13/ボイス/v_asa33357.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「而且，今后一年半还要在学校度过呢。这个，嗯。不是理性，而是本能地回避开了也说不定」
[p page="【大藏游星】「而且，今后一年"]
[playse buf=0 storage="data12/ボイス/v_ufj33369.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不用哄我了，我本来是想要用身体来承受游星忍耐不住时射出来的东西的」
[p page="【尤希尔】「不用哄我了，我本"]
[playse buf=0 storage="data13/ボイス/v_asa33358.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个还是等到一年半以后吧，肯定很快就会到来的。有了只属于我们两个人的寝室之后，肯定每天都会去向尤希索取的」
[p page="【大藏游星】「那个还是等到一"]
[playse buf=0 storage="data12/ボイス/v_ufj33370.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「……真的吗？」
[p page="【尤希尔】「……真的吗？」"]
[playse buf=0 storage="data13/ボイス/v_asa33359.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。真的」
[p page="【大藏游星】「嗯。真的」"]
[playse buf=0 storage="data12/ボイス/v_ufj33371.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……这样的话，让我忍一年半也可以」会不会做到最后就是另外一回事了，接吻的话每天都去做吧。
[p page="【尤希尔】「嗯……这样的话，"]
[playse buf=0 storage="data12/ボイス/v_ufj33372.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是，今天还完全没有接过吻呢」
[p page="【尤希尔】「但是，今天还完全"]
[playse buf=0 storage="data13/ボイス/v_asa33360.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「毕竟之前都在尽情地拥抱呢，现在开始来做吧」
[p page="【大藏游星】「毕竟之前都在尽"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj35e.png"]
[playse buf=0 storage="data12/ボイス/v_ufj33373.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶？游星要主动来吻我吗？」
[p page="【尤希尔】「诶？游星要主动来"]
[playse buf=0 storage="data13/ボイス/v_asa33361.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。因为觉得现在的尤希非常惹人怜爱呢」
[p page="【大藏游星】「嗯。因为觉得现"]
[playse buf=0 storage="data12/ボイス/v_ufj33374.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「真的吗？这样的话我就全部原谅你。快点接吻、吻我吧、想要马上接吻、接吻、接吻接吻、接吻吧」
[p page="【尤希尔】「真的吗？这样的话"]
[playse buf=0 storage="data13/ボイス/v_asa33362.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊哈哈。等等，我是想要主动去吻你呢，不要像这样伸长了嘴唇来闹我啊」
[p page="【大藏游星】「啊哈哈。等等，"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[faceimg show="true"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg01d.png"]
明明彼此都没体力了，却开始了新一轮的接吻大战。面对着一反常态积极起来的我，尤希不断幸福地笑着。
[p page="明明彼此都没体力了，却开始了"]
[cm]
[qlie tag="savefilter" arg="0"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/アフター/u32_02e.ks" target="*MAIN"]
