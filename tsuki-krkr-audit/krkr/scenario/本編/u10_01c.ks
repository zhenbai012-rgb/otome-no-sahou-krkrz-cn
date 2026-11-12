; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"老实的希尔\"|\"10月中旬\""]
[eval exp='global.SceneName = "老实的希尔"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/u11_01a.ks" target="*MAIN"]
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
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj11a.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
[playse buf=0 storage="data1/ボイス/v_ufj6028.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那么首先——」虽说是变成了尤希来主导。
[p page="【尤希尔】「那么首先——」虽"]
[playse buf=0 storage="data1/ボイス/v_ufj6029.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「该怎么做啊……」
[p page="【尤希尔】「该怎么做啊……」"]
[font size="19:19"]
[cm]
没想到情况是连尤希都不清楚该怎么做。
[p page="没想到情况是连尤希都不清楚该"]
[font size="24:24"]
[playse buf=0 storage="data1/ボイス/v_ufj6030.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嘛，我也是第一次做这种事，所以也不是全部都懂」
[p page="【尤希尔】「嘛，我也是第一次"]
[playse buf=0 storage="data11/ボイス/v_yuu0918.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯」
[p page="【大藏游星】「嗯」"]
[playse buf=0 storage="data1/ボイス/v_ufj6031.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「根据我听别人说的，先来摸我吧」
[p page="【尤希尔】「根据我听别人说的"]
[playse buf=0 storage="data11/ボイス/v_yuu0919.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么觉得害怕的话就说出来啊？」我用手尝试抚摸着她的脸颊。尤希的身体颤抖一下。
[p page="【大藏游星】「那么觉得害怕的"]
[playse buf=0 storage="data1/ボイス/v_ufj6032.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「或、或许这样做是正确的。请继续下去」虽然那么说但是应该摸哪里啊。尤希的指示太模糊了。但是指望尤希回答「请随便摸」又太苛刻了。因此，我尝试轻轻地抚摸整张脸。
[p page="【尤希尔】「或、或许这样做是"]
[playse buf=0 storage="data1/ボイス/v_ufj6033.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……呵呵，好痒」
[p page="【尤希尔】「嗯……呵呵，好痒"]
[playse buf=0 storage="data11/ボイス/v_yuu0920.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「你好像很高兴。这样痒痒的感觉会比较舒服？」
[p page="【大藏游星】「你好像很高兴。"]
[playse buf=0 storage="data1/ボイス/v_ufj6034.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「总觉得，这样，有种被做了什么的感觉。请继续下去」在觉得痒的时候，我想无论男女都是这种感觉。所以这次我尝试使在她的耳朵附近挠痒，这周围在我被露娜大人摸的时候也感到很痒。
[p page="【尤希尔】「总觉得，这样，有"]
[playse buf=0 storage="data1/ボイス/v_ufj6035.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呀，呵……呵呵，好痒」
[p page="【尤希尔】「呀，呵……呵呵，"]
[playse buf=0 storage="data11/ボイス/v_yuu0921.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤希，看起来好高兴」
[p page="【大藏游星】「尤希，看起来好"]
[playse buf=0 storage="data1/ボイス/v_ufj6036.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是的。每次有痒痒的感觉，我的心里都会有略微的紧张」
[p page="【尤希尔】「是的。每次有痒痒"]
[playse buf=0 storage="data11/ボイス/v_yuu0922.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么我会尝试让你更痒」这次我向刚才说了好痒的颈部靠近。实际上我是在刻意的用手指去挠痒。
[p page="【大藏游星】「那么我会尝试让"]
[playse buf=0 storage="data1/ボイス/v_ufj6037.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，哈，嗯……嗯，呼……哈，嗯」
[p page="【尤希尔】「哈，哈，嗯……嗯"]
[playse buf=0 storage="data1/ボイス/v_ufj6038.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「总，总觉得心里越来越紧张了？期待和紧张还有不安的感觉很不错哟？」尤希也在紧张吗，连日语都有些不好使了。
[p page="【尤希尔】「总，总觉得心里越"]
[playse buf=0 storage="data1/ボイス/v_ufj6039.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，呼呼……嗯，呼唔……」
[p page="【尤希尔】「嗯，呼呼……嗯，"]
[playse buf=0 storage="data1/ボイス/v_ufj6040.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「再……大，胆一些……也没，关系……我已经，开始习惯了……」
[p page="【尤希尔】「再……大，胆一些"]
[playse buf=0 storage="data11/ボイス/v_yuu0923.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那我要脱你的衣服也可以？」
[p page="【大藏游星】「那我要脱你的衣"]
[playse buf=0 storage="data1/ボイス/v_ufj6041.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「真，真是大胆……但是，这样正面直接上也不错」
[p page="【尤希尔】「真，真是大胆……"]
[playse buf=0 storage="data1/ボイス/v_ufj6042.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「其他人要这么干的话我会打他……但是对方是我喜欢的人的话，我就会很兴奋」找不到合适的日语吗，尤希的话语就像词典一样生硬。说起来，先不管日常中会出现的感情词，这种适合表达紧急状态下的心理状态词，感觉她知道的很少。因为是紧急状态，所以使用这类词的频率很少，没有刻意学习的必要吗。
[p page="【尤希尔】「其他人要这么干的"]
[playse buf=0 storage="data1/ボイス/v_ufj6043.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我好紧张……一旦被你看到，我的心也带着激动起来」话语非常得书面化。如果说是凑的话……不，虽然我和凑不会发生这种事，不过感觉她一定会说「我好紧张呀」。让尤希理解日本的拟态词太难为她了，虽然是无关紧要的事，但是总感觉早晚要引起事故真是可怕啊。我心不在焉地考虑那种事的时候，尤希坐立不安地（拟态词）开始把衣服脱了下来。
[p page="【尤希尔】「我好紧张……一旦"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj11b.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6044.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这，这样如何……」
[p page="【尤希尔】「这，这样如何……"]
[msgshow]
[cm]
尤希现在相当努力，皮肤变得很通红，声音也变得很柔弱。所以，哪怕只有一点，我也想缓解缓解她的紧张感。我用看起来会使她高兴的话语来鼓励了她。
[p page="尤希现在相当努力，皮肤变得很"]
[playse buf=0 storage="data11/ボイス/v_yuu0924.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤希的身体真是漂亮啊」
[p page="【大藏游星】「尤希的身体真是"]
[playse buf=0 storage="data1/ボイス/v_ufj6045.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「没错……请认为这是一件非常光荣的事吧。我对于自己的身材非常有自信」
[p page="【尤希尔】「没错……请认为这"]
[playse buf=0 storage="data11/ボイス/v_yuu0925.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。我想没有人可以否定」
[p page="【大藏游星】「嗯。我想没有人"]
[playse buf=0 storage="data1/ボイス/v_ufj6046.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这些全都是属于你的东西」是吗。一般的话，都认为这不可能属于自己，然后不得不去触碰。从最初见面开始，我就认为那是像天使一样的外表……嗯……有点太容易被玩弄了，所以无法否认这天使一样的美丽，有些可惜。倒不如说，如果不是被露娜大人玩弄，我想尤希会是一位正常且高贵的大小姐。如果在不使用日语的环境下，这孩子的气氛一定会完全不同吧……我想某种意义来说这有些失礼了，真是不好意思。
[p page="【尤希尔】「这些全都是属于你"]
[playse buf=0 storage="data1/ボイス/v_ufj6047.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我的身体虽然很不错，但是心灵却不行……」
[p page="【尤希尔】「我的身体虽然很不"]
[playse storage="data5/効果音/se826.ogg" buf="1"]
[cm]
但是她却说了这种话呀。
[p page="但是她却说了这种话呀。"]
[playse storage="data9/効果音/se02_04.ogg" buf="2"]
[playse storage="data5/効果音/se1010.ogg" buf="1"]
[playse buf=0 storage="data11/ボイス/v_yuu0926.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这话是从露娜大人那学来的？还是从萨莎小姐那？」
[p page="【大藏游星】「这话是从露娜大"]
[stopse buf="2"]
[playse buf=0 storage="data1/ボイス/v_ufj6048.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「你知道的真清楚啊。我听说了些日本的女性想让别人觉得自己很可爱，会在最关键的时候所使用的话语」
[p page="【尤希尔】「你知道的真清楚啊"]
[playse buf=0 storage="data11/ボイス/v_yuu0927.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「难道说也教了其它的东西？比如说是什么样子的？」
[p page="【大藏游星】「难道说也教了其"]
[playse buf=0 storage="data1/ボイス/v_ufj6049.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我，不是第一次也可以吗？」
[p page="【尤希尔】「我，不是第一次也"]
[playse storage="data9/効果音/se163.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_ufj6050.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我要告你性骚扰哟」
[p page="【尤希尔】「我要告你性骚扰哟"]
[playse storage="data5/効果音/se815.ogg" buf="1" vol="50"]
[playse buf=0 storage="data1/ボイス/v_ufj6051.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我就算变成老奶奶你也会一直爱着我吧？花哨的内衣我已经不能穿了。也赢不了年轻的孩子了」
[p page="【尤希尔】「我就算变成老奶奶"]
[playse storage="data5/効果音/se133.ogg" buf="1"]
[cm]
那些人要是害尤希陷进无法挽回的局面里，是要打算怎么填坑啊。此外那些人还教给了她好几个过分的单词。
[p page="那些人要是害尤希陷进无法挽回"]
[playse buf=0 storage="data11/ボイス/v_yuu0928.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「虽然很难开口，但是这些全都是谎话啊……像平常，倒不如说在马马虎虎地教着你」
[p page="【大藏游星】「虽然很难开口，"]
[playse buf=0 storage="data1/ボイス/v_ufj6052.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「　怎么会这样！　」
[p page="【尤希尔】「　怎么会这样！　"]
[font size="30:50"]
[playse storage="data5/効果音/se149.ogg" buf="1" vol="50"]
[playse buf=0 storage="data1/ボイス/v_ufj6053.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「顺便，这些是什么意思？」
[p page="【尤希尔】「顺便，这些是什么"]
[font size="24:24"]
[cm]
我在尤希的耳边用法语低声地告诉了她。她的头发一下子炸了起来（就像能看到炸起来一样）。
[p page="我在尤希的耳边用法语低声地告"]
[playse buf=0 storage="data11/ボイス/v_yuu0929.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤希这样就已经很可爱了，所以没关系的」
[p page="【大藏游星】「尤希这样就已经"]
[playse buf=0 storage="data1/ボイス/v_ufj6054.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「完全没成为我的后援。认为光用语言也想要传达爱情是理所当然的。该怎么收拾那两个人」
[p page="【尤希尔】「完全没成为我的后"]
[playse buf=0 storage="data11/ボイス/v_yuu0930.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔唔嗯。向他们抱怨这个的话，就等于是自己在揭露发生了些什么……」
[p page="【大藏游星】「唔唔嗯。向他们"]
[playse buf=0 storage="data1/ボイス/v_ufj6055.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔唔，真窝火……我自知很喜欢游星，所以很期待这些话会在什么时候说出口……！」还是直接装作不知道会比较好吗，但是每次发生这样的事都要让我说「不要太死啃书本啊」，这有点太麻烦了。
[p page="【尤希尔】「唔唔，真窝火……"]
[playse buf=0 storage="data1/ボイス/v_ufj6056.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「顺便，实际上要怎么说才好？」
[p page="【尤希尔】「顺便，实际上要怎"]
[playse buf=0 storage="data11/ボイス/v_yuu0931.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不要过于考虑那些惯用说法会比较好」我想快点让这个话题结束，所以亲吻了尤希的锁骨。
[p page="【大藏游星】「不要过于考虑那"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj11c.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6057.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈啊……」
[p page="【尤希尔】「哈啊……」"]
[msgshow]
[cm]
我这次抚摸的不是脸而是身体。她似乎很喜欢痒痒的感觉，所以我试着用手来挠她的腋下。
[p page="我这次抚摸的不是脸而是身体。"]
[playse buf=0 storage="data1/ボイス/v_ufj6058.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔……呼，嗯嗯……」
[p page="【尤希尔】「唔……呼，嗯嗯…"]
[playse buf=0 storage="data1/ボイス/v_ufj6059.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「这，这样的感觉也不错……身体的中心像是在振动一样……」
[p page="【尤希尔】「这，这样的感觉也"]
[playse buf=0 storage="data1/ボイス/v_ufj6060.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼……嗯，嗯咕……哈……」
[p page="【尤希尔】「呼……嗯，嗯咕…"]
[playse buf=0 storage="data1/ボイス/v_ufj6061.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……呼呼，很不错……很有恋人的样子了……」
[p page="【尤希尔】「嗯……呼呼，很不"]
[playse buf=0 storage="data1/ボイス/v_ufj6062.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「还稍微，有些想要纯情玩耍的感觉……」
[p page="【尤希尔】「还稍微，有些想要"]
[playse buf=0 storage="data11/ボイス/v_yuu0932.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呃？太早了……？」我以为……尤希正在期待着，第一次是不是拒绝掉会更好呢。
[p page="【大藏游星】「呃？太早了……"]
[playse buf=0 storage="data1/ボイス/v_ufj6063.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，抱歉，我完全没有不愿意的想法……」
[p page="【尤希尔】「啊，抱歉，我完全"]
[playse buf=0 storage="data1/ボイス/v_ufj6064.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「只是，我回忆起了我也有过向往两个人一起出门，一起约会……即使牵手也会很紧张的那种怦然心动的时候」
[p page="【尤希尔】「只是，我回忆起了"]
[playse buf=0 storage="data1/ボイス/v_ufj6065.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是我已经感觉不到第一次接吻时的那种热情了，两个人一起约会也是那种和朋友一起出门的感觉吧？和朝日在一起不管怎样，我都会那么想」
[p page="【尤希尔】「但是我已经感觉不"]
[playse buf=0 storage="data11/ボイス/v_yuu0933.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「真抱歉……」
[p page="【大藏游星】「真抱歉……」"]
[playse buf=0 storage="data1/ボイス/v_ufj6066.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「都说了，我并不是在责备你。这个……对了，只是感觉你有些胆小」
[p page="【尤希尔】「都说了，我并不是"]
[playse buf=0 storage="data1/ボイス/v_ufj6067.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「一想到在接下来几小时里，我将不再被称之为少女，那种依依不舍的感觉和还是小孩子时的回忆……就会突然涌现在我的心头」
[p page="【尤希尔】「一想到在接下来几"]
[playse buf=0 storage="data11/ボイス/v_yuu0934.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「所以我觉得大家可能会沉迷其中」即使是我，也知道所谓的世上男女都渴望着这样的事情。
[p page="【大藏游星】「所以我觉得大家"]
[playse buf=0 storage="data11/ボイス/v_yuu0935.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我认为因为有一种淡淡的悲伤，所以感觉很不错」
[p page="【大藏游星】「我认为因为有一"]
[playse buf=0 storage="data1/ボイス/v_ufj6068.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「说不定是这样呢。胸口像是被揪住一样，但是想要向前进，就是那种感觉」我把手放在尤希的内衣上，然后紧紧地握住她的胸部。
[p page="【尤希尔】「说不定是这样呢。"]
[playse buf=0 storage="data1/ボイス/v_ufj6069.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼……果、果然胸部被摸会有种很特别的感觉……」
[p page="【尤希尔】「呼……果、果然胸"]
[playse buf=0 storage="data11/ボイス/v_yuu0936.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「说的也是，因为那不是一个能随便摸的地方」
[p page="【大藏游星】「说的也是，因为"]
[playse buf=0 storage="data1/ボイス/v_ufj6070.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「很漂亮吧？请真挚对待」如尤希所希望的，我会小心地对待。这里是传递着心跳速度的地方。心跳速度比皮肤的颜色更加容易了解尤希的心理变化。
[p page="【尤希尔】「很漂亮吧？请真挚"]
[playse buf=0 storage="data1/ボイス/v_ufj6071.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼，嗯……嗯，哈……嗯……」
[p page="【尤希尔】「呼，嗯……嗯，哈"]
[playse buf=0 storage="data1/ボイス/v_ufj6072.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……哈啊……对，慢慢地……小心地……嗯」
[p page="【尤希尔】「嗯……哈啊……对"]
[playse buf=0 storage="data1/ボイス/v_ufj6073.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「再多，用力些也是可以的……没错，不用客气也没有关系……嗯」
[p page="【尤希尔】「再多，用力些也是"]
[playse buf=0 storage="data11/ボイス/v_yuu0937.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「就保持这样？还是向更加大胆的方向前进？」
[p page="【大藏游星】「就保持这样？还"]
[playse buf=0 storage="data1/ボイス/v_ufj6074.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊……说起来，我是主导那方呀……嗯，呼唔……」
[p page="【尤希尔】「啊……说起来，我"]
[playse buf=0 storage="data1/ボイス/v_ufj6075.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那，那么请等一下……马上，让你把我全部看光……」尤希把自己的内衣脱了下来。我万万没想到她居然如此大胆地前进，稍微有些惊讶。
[p page="【尤希尔】「那，那么请等一下"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj11d.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6076.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「很、很厉害吧？但是请通过让你看到这副姿态来感受一下爱情的强大」
[p page="【尤希尔】「很、很厉害吧？但"]
[msgshow]
[playse buf=0 storage="data11/ボイス/v_yuu0938.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「你在颤抖着」
[p page="【大藏游星】「你在颤抖着」"]
[playse buf=0 storage="data1/ボイス/v_ufj6077.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「当，当然了。因为很不好意思，还有种很可怕的感觉」
[p page="【尤希尔】「当，当然了。因为"]
[playse buf=0 storage="data11/ボイス/v_yuu0939.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「在这之后交给我来做吧」尤希都引导至此的话，为了附和她的逞强，我也应该要稍微负些责任。
[p page="【大藏游星】「在这之后交给我"]
[playse buf=0 storage="data1/ボイス/v_ufj6078.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「可以吗？你看起来对我的身体没有太大的兴趣」
[p page="【尤希尔】「可以吗？你看起来"]
[playse buf=0 storage="data11/ボイス/v_yuu0940.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，我会努力的」
[p page="【大藏游星】「嗯，我会努力的"]
[playse buf=0 storage="data1/ボイス/v_ufj6079.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「诶……抱有兴趣是要需要努力的吗？」
[p page="【尤希尔】「诶……抱有兴趣是"]
[playse buf=0 storage="data11/ボイス/v_yuu0941.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，不，我的意思只是单纯的漂亮……那个，我因为已经习惯用裸体像来画素描了，所以离有性欲还相差甚远」
[p page="【大藏游星】「啊，不，我的意"]
[playse buf=0 storage="data11/ボイス/v_yuu0942.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「特别是尤希的身材非常好，我觉得就像美术品一样。过于漂亮让我完全无法涌现出猥琐的想法，真的」很明显尤希受到冲击后呆住了，所以我最大限度地帮助了她。
[p page="【大藏游星】「特别是尤希的身"]
[playse buf=0 storage="data11/ボイス/v_yuu0943.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「艺术品，艺术品。啊，还有模特？」
[p page="【大藏游星】「艺术品，艺术品"]
[playse buf=0 storage="data1/ボイス/v_ufj6080.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔唔……身材过于匀称，也是种问题啊……」啊，她有自己身材很匀称的自觉性，并不是失去了自信。太好了，看来她心里没有受到伤害。
[p page="【尤希尔】「唔唔……身材过于"]
[playse buf=0 storage="data1/ボイス/v_ufj6081.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是我记得让男性兴奋后，那里没有变大的话，似乎不能做到最后一步……有没有变大？」
[p page="【尤希尔】「但是我记得让男性"]
[playse buf=0 storage="data11/ボイス/v_yuu0944.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔唔嗯，完全没有……」
[p page="【大藏游星】「唔唔嗯，完全没"]
[playse buf=0 storage="data1/ボイス/v_ufj6082.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是吗……我，稍微再胖一些会比较好吗……」尤希陷入了自责之中，我保留着回答之后用手指抚摸她的肌肤。
[p page="【尤希尔】「是吗……我，稍微"]
[playse buf=0 storage="data1/ボイス/v_ufj6083.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……！」
[p page="【尤希尔】「嗯……！」"]
[playse buf=0 storage="data1/ボイス/v_ufj6084.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔……呀，果然直接被抚摸，会越来越紧张……嗯」
[p page="【尤希尔】「唔……呀，果然直"]
[playse buf=0 storage="data1/ボイス/v_ufj6085.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔……唔，嗯……！好敏感……嗯，哈……呀」完全露出的胸部也全部被我用手掌紧紧地揉捏着。当然，和隔着内衣的触感完全不同。我想……嗯，像这样一直揉下去，性欲一定会涌现出来的。
[p page="【尤希尔】「唔……唔，嗯……"]
[playse buf=0 storage="data1/ボイス/v_ufj6086.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，哈……嗯，呼……哈啊……嗯」
[p page="【尤希尔】「嗯，哈……嗯，呼"]
[playse buf=0 storage="data1/ボイス/v_ufj6087.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，啊……哈，哈啊，啊……很好，没错……哈……」
[p page="【尤希尔】「嗯，啊……哈，哈"]
[playse buf=0 storage="data1/ボイス/v_ufj6088.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈……啊……嗯……我想要……更加亲密……那个……希望你能紧抱着我……」
[p page="【尤希尔】「哈……啊……嗯…"]
[playse buf=0 storage="data11/ボイス/v_yuu0945.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯」我抱紧全裸的尤希后，她的嘴一张一翕地向我索求接吻。
[p page="【大藏游星】「嗯」我抱紧全裸"]
[playse buf=0 storage="data11/ボイス/v_yuu0946.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……」
[p page="【大藏游星】「嗯……」"]
[playse buf=0 storage="data1/ボイス/v_ufj6089.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯么……嗯么，啾……啾……」
[p page="【尤希尔】「嗯么……嗯么，啾"]
[playse buf=0 storage="data1/ボイス/v_ufj6090.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯么，嗯，啾……唔嗯……啾……唔嗯……」
[p page="【尤希尔】「嗯么，嗯，啾……"]
[playse buf=0 storage="data1/ボイス/v_ufj6091.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呃唔……唔嗯，嗯啾……啾……啾，啾……」
[p page="【尤希尔】「呃唔……唔嗯，嗯"]
[playse buf=0 storage="data11/ボイス/v_yuu0947.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯么，哈……尤希，很喜欢接吻呢」
[p page="【大藏游星】「嗯么，哈……尤"]
[playse buf=0 storage="data1/ボイス/v_ufj6092.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，哈啊……是的，很喜欢……嗯……喜欢到想要全身都被吻」
[p page="【尤希尔】「哈，哈啊……是的"]
[playse buf=0 storage="data11/ボイス/v_yuu0948.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「亲了会比较好？」
[p page="【大藏游星】「亲了会比较好？"]
[playse buf=0 storage="data1/ボイス/v_ufj6093.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「可以拜托的话……请亲你喜欢的地方……」我持续着亲吻她的颈，锁骨，肩，两只胳膊。之后我亲吻的是她的胸部。因为那里是非常引人注目的地方，我用嘴唇轻轻地触碰。从尤希嘴里吐出的气息变得更加甜蜜了。
[p page="【尤希尔】「可以拜托的话……"]
[playse buf=0 storage="data1/ボイス/v_ufj6094.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈……啊……啊啊……哈，哈啊……嗯」
[p page="【尤希尔】「哈……啊……啊啊"]
[playse buf=0 storage="data1/ボイス/v_ufj6095.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈啊，哈……嗯，嗯……啊，哈，呀……！　哈……啊……啊，嗯……」
[p page="【尤希尔】「哈啊，哈……嗯，"]
[playse buf=0 storage="data1/ボイス/v_ufj6096.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊……哈……我的身体，稍微……不，相当……有些，麻木……的感觉啊……？」
[p page="【尤希尔】「啊……哈……我的"]
[playse buf=0 storage="data11/ボイス/v_yuu0949.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不用解释情况也可以呀？」
[p page="【大藏游星】「不用解释情况也"]
[playse buf=0 storage="data1/ボイス/v_ufj6097.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「但是，我们都是第一次，所以我想这样会易于互相了解……嗯，哈啊……」
[p page="【尤希尔】「但是，我们都是第"]
[playse buf=0 storage="data11/ボイス/v_yuu0950.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果舒服的话，希望你能说出来」
[p page="【大藏游星】「如果舒服的话，"]
[playse buf=0 storage="data1/ボイス/v_ufj6098.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「要说舒服的话……果然还是要痒痒的感觉……嗯」我用嘴唇夹住了她胸部的突起，尤希那被我亲吻过的肌肤颤抖了起来。并且我还向着下方亲吻前进。在我视线的前方是尤希最私隐的地方，现在因为双腿微闭着没办法看到。我认为这里应该亲上一亲，便亲吻了她的大腿内侧。
[p page="【尤希尔】「要说舒服的话……"]
[playse buf=0 storage="data11/ボイス/v_yuu0951.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啾，啾……」
[p page="【大藏游星】「啾，啾……」"]
[playse buf=0 storage="data1/ボイス/v_ufj6099.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈……呀，那附近……特别的敏感……」
[p page="【尤希尔】「哈……呀，那附近"]
[playse buf=0 storage="data1/ボイス/v_ufj6100.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，呀……哈，啊，哈……嗯」
[p page="【尤希尔】「啊，呀……哈，啊"]
[playse buf=0 storage="data1/ボイス/v_ufj6101.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，呼……嗯，哈，哈啊……啊。哈啊……呼」我的前方……正在慢慢地打开，双腿之间……也应该需要亲吻吗。但是最终目的似乎就是进入这里，所以不先看一看就没法谈了。
[p page="【尤希尔】「嗯，呼……嗯，哈"]
[playse buf=0 storage="data11/ボイス/v_yuu0952.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤希，抱歉，把腿张开」
[p page="【大藏游星】「尤希，抱歉，把"]
[playse buf=0 storage="data1/ボイス/v_ufj6102.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔……」虽然尤希用略微犹豫的视线看向了我，但还是自己慢慢地张开了腿。我亲吻着被柔软金发所包裹的私处。紧贴着我的脸颊上的大腿内侧用力地收紧了起来。
[p page="【尤希尔】「唔……」虽然尤希"]
[playse buf=0 storage="data1/ボイス/v_ufj6103.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈……」尤希的私处上附着了粘液。我用舌头，像是要把粘液都舔掉一样抚摸着私处的表面。
[p page="【尤希尔】「哈……」尤希的私"]
[playse buf=0 storage="data1/ボイス/v_ufj6104.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈……哈，哈啊……嗯，哈……」
[p page="【尤希尔】「哈……哈，哈啊…"]
[playse buf=0 storage="data1/ボイス/v_ufj6105.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊……哈，呼唔……嗯，嗯嗯……唔……嗯」
[p page="【尤希尔】「啊啊……哈，呼唔"]
[playse buf=0 storage="data1/ボイス/v_ufj6106.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈，啊，啊啊……嗯，哈……呼唔……」我试着研究了一下尤希的那里能不能插进去。她的私处很粘滑……似乎能插进去，所以之后是不是让我的那个好好地插进去就可以了。虽然我知道会很疼，如果可以的话还是没有疼疼比较好。我把唾液较多地涂在了尤希的私处。
[p page="【尤希尔】「哈，啊，啊啊……"]
[playse buf=0 storage="data11/ボイス/v_yuu0953.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤希」
[p page="【大藏游星】「尤希」"]
[playse buf=0 storage="data1/ボイス/v_ufj6107.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「在……」
[p page="【尤希尔】「在……」"]
[playse buf=0 storage="data11/ボイス/v_yuu0954.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我现在想要试着进入尤希的那里了」
[p page="【大藏游星】「我现在想要试着"]
[playse buf=0 storage="data1/ボイス/v_ufj6108.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好的……稍微有点害怕」
[p page="【尤希尔】「好的……稍微有点"]
[playse buf=0 storage="data11/ボイス/v_yuu0955.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「有种像是速度竞赛的感觉，所以尽量快点挑战吧」
[p page="【大藏游星】「有种像是速度竞"]
[playse buf=0 storage="data1/ボイス/v_ufj6109.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是这样吗……？我明白了，那就交给你了」
[p page="【尤希尔】「是这样吗……？我"]
[playse buf=0 storage="data11/ボイス/v_yuu0956.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个，从姿势上来考虑的话，能不能躺……下啊？位置上」
[p page="【大藏游星】「那个，从姿势上"]
[playse buf=0 storage="data1/ボイス/v_ufj6110.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好的……话说，能不能问一个很重要的事？」
[p page="【尤希尔】「好的……话说，能"]
[playse buf=0 storage="data11/ボイス/v_yuu0957.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，好啊，什么事？」
[p page="【大藏游星】「嗯，好啊，什么"]
[playse buf=0 storage="data1/ボイス/v_ufj6111.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「变大了吗？」
[p page="【尤希尔】「变大了吗？」"]
[playse buf=0 storage="data11/ボイス/v_yuu0958.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「完全没有……」
[p page="【大藏游星】「完全没有……」"]
[playse buf=0 storage="data1/ボイス/v_ufj6112.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是吗……」
[p page="【尤希尔】「是吗……」"]
[playse buf=0 storage="data11/ボイス/v_yuu0959.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是其他人都可以硬起来，一定会有什么办法的」
[p page="【大藏游星】「但是其他人都可"]
[playse buf=0 storage="data1/ボイス/v_ufj6113.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「是这回事吗？」硬不起来会很麻烦。我让尤希平躺在床上……
[p page="【尤希尔】「是这回事吗？」硬"]
[playse buf=0 storage="data1/ボイス/v_ufj6114.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，那么必须要脱掉衣服……」
[p page="【尤希尔】「啊，那么必须要脱"]
[playse buf=0 storage="data11/ボイス/v_yuu0960.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，是啊。我也要脱掉……啊，但是能不能不全脱」我掀起裙子抓起内裤——
[p page="【大藏游星】「啊，是啊。我也"]
[playse buf=0 storage="data11/ボイス/v_yuu0961.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
[p page="【大藏游星】「…………」"]
[playse buf=0 storage="data1/ボイス/v_ufj6115.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「怎么了？」
[p page="【尤希尔】「怎么了？」"]
[playse buf=0 storage="data11/ボイス/v_yuu0962.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，不，因为我穿的是女性内衣，所以在想尤希会不会感觉很恶心」
[p page="【大藏游星】「啊，不，因为我"]
[playse buf=0 storage="data1/ボイス/v_ufj6116.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「没关系的。请脱下来吧」
[p page="【尤希尔】「没关系的。请脱下"]
[playse buf=0 storage="data11/ボイス/v_yuu0963.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔，唔嗯」我把女性内衣脱到膝盖处，然后掀起了裙子。尤希凝神地看着我这副样子，还认真地盯着我的那个。
[p page="【大藏游星】「唔，唔嗯」我把"]
[playse buf=0 storage="data1/ボイス/v_ufj6117.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「哈啊……看着是个女性，却有个那个，真是不可思议」
[p page="【尤希尔】「哈啊……看着是个"]
[playse buf=0 storage="data11/ボイス/v_yuu0964.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这个……好害羞啊……」
[p page="【大藏游星】「这个……好害羞"]
[playse buf=0 storage="data1/ボイス/v_ufj6118.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「那个的样子就在我眼前发生了改变……话说这个，和最初相比是不是更硬了？」
[p page="【尤希尔】「那个的样子就在我"]
[playse buf=0 storage="data11/ボイス/v_yuu0965.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这是为什么……被你盯着看的话就会变大……抱歉」
[p page="【大藏游星】「这是为什么……"]
[playse buf=0 storage="data1/ボイス/v_ufj6119.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「难道说被我盯着看就会兴奋起来？」说不定是这样，但是无论如何我都不想认同。感觉像是承认了自己是个变态。
[p page="【尤希尔】「难道说被我盯着看"]
[playse buf=0 storage="data1/ボイス/v_ufj6120.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「让我说下感想会比较好吗？」
[p page="【尤希尔】「让我说下感想会比"]
[playse buf=0 storage="data11/ボイス/v_yuu0966.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这个千万不要……」我把自己的那个顶到了尤希尔的私处入口，速战速决会比较好。
[p page="【大藏游星】「这个千万不要…"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj12a.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0967.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么，我上了」
[p page="【大藏游星】「那么，我上了」"]
[cm]
[playse buf=0 storage="data1/ボイス/v_ufj6121.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好的……拜托你了」我们两人都盯着结合处露出了不安的表情。到底是第一次，能不能顺利插进去啊。但是其他人都行，我也有想和尤希做到最后的想法。虽然不能说这是恋人的证明，但可以肯定这是增进两人关系的形式之一。我祈祷着自己的那个直到最后都能保持坚硬，然后开始向尤希尔的中心方向插入。
[p page="【尤希尔】「好的……拜托你了"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj12b.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6122.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯……！」
[p page="【尤希尔】「嗯……！」"]
[msgshow]
[cm]
我的那个像是嵌入了其中，果然不是这么简单能插进去的。我即使使劲用腰向前顶也插不进去。我感觉是那个的位置不好，所以用手调整了那个所在的地方。
[p page="我的那个像是嵌入了其中，果然"]
[playse buf=0 storage="data1/ボイス/v_ufj6123.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯库……！嗯……哈……！」插不进去……我想位置没有问题，果然不应该在开始插入之前在别的地方浪费时间吗。
[p page="【尤希尔】「嗯库……！嗯……"]
[playse buf=0 storage="data1/ボイス/v_ufj6124.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「请，请不要太客气……？」
[p page="【尤希尔】「请，请不要太客气"]
[playse buf=0 storage="data11/ボイス/v_yuu0968.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔嗯……我虽然很想前进，但是插不进去……」而且还正中了我所担心的事……我那个的硬度开始降低了……这样就更插不进去了。
[p page="【大藏游星】「唔嗯……我虽然"]
[playse buf=0 storage="data11/ボイス/v_yuu0969.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「尤希抱歉……」
[p page="【大藏游星】「尤希抱歉……」"]
[playse buf=0 storage="data1/ボイス/v_ufj6125.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「什，什么……？」
[p page="【尤希尔】「什，什么……？」"]
[playse buf=0 storage="data11/ボイス/v_yuu0970.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「果然把刚才的……感想告诉我好吗」
[p page="【大藏游星】「果然把刚才的…"]
[playse buf=0 storage="data1/ボイス/v_ufj6126.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「感想？」
[p page="【尤希尔】「感想？」"]
[playse buf=0 storage="data11/ボイス/v_yuu0971.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个……看了我的那个的感想」
[p page="【大藏游星】「那个……看了我"]
[playse buf=0 storage="data1/ボイス/v_ufj6127.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「还很小的时候不怎么能看得清，但是变大之后感觉很平滑很可爱」为什么这样被说能变大啊……但是这样似乎就能继续下去了。
[p page="【尤希尔】「还很小的时候不怎"]
[playse buf=0 storage="data11/ボイス/v_yuu0972.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……！」
[p page="【大藏游星】「嗯……！」"]
[playse buf=0 storage="data1/ボイス/v_ufj6128.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「呼……」我那个的前端稍微陷进去了一点……但是只要最初能进去一点，就有全部都插进去的可能。
[p page="【尤希尔】「呼……」我那个的"]
[playse buf=0 storage="data11/ボイス/v_yuu0973.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哎……！」我用上手使劲往里塞，一边用拇指使劲往深处推进，一边用腰往前顶。
[p page="【大藏游星】「哎……！」我用"]
[playse buf=0 storage="data1/ボイス/v_ufj6129.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯咕……！」刚，刚才很明显是表示很疼的声音……我一听到尤希那感觉很疼的叫声，那个就会……失去硬度……
[p page="【尤希尔】「嗯咕……！」刚，"]
[playse buf=0 storage="data1/ボイス/v_ufj6130.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯咕咕……库……嗯？嗯嗯……？」
[p page="【尤希尔】「嗯咕咕……库……"]
[playse buf=0 storage="data1/ボイス/v_ufj6131.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「感、感觉、感觉身体里面……嘛嘛，我已经做好觉悟了……」
[p page="【尤希尔】「感、感觉、感觉身"]
[playse buf=0 storage="data11/ボイス/v_yuu0974.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱，抱歉……马上就会结束……」虽然这么说，但是我没有自信。能不能马上结束……还有能不能保持硬度我都不知道。
[p page="【大藏游星】「抱，抱歉……马"]
[playse buf=0 storage="data1/ボイス/v_ufj6132.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「嗯，嗯唔，嗯咕咕咕……嗯库……嗒，啊咕咕啊咕啊啊啊……！」
[p page="【尤希尔】「嗯，嗯唔，嗯咕咕"]
[playse buf=0 storage="data1/ボイス/v_ufj6133.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好，好好，好疼的说啊……嗒，嗒嗒……啊啊啊啊啊……」的说都出来了……无法保持理性是不是说明相当的疼啊……。我的那个虽然有了肉裂开的触感，但奇怪的是完全没有继续插入的迹象，是这么回事吗。
[p page="【尤希尔】「好，好好，好疼的"]
[playse buf=0 storage="data11/ボイス/v_yuu0975.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱歉我要一口气插进去……！咿呀……！」
[p page="【大藏游星】「抱歉我要一口气"]
[playse buf=0 storage="data1/ボイス/v_ufj6134.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，感觉还有点不行……啊唔！啊咕咕……嗯，嗯咕……啊唔唔……！」
[p page="【尤希尔】「啊，感觉还有点不"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj12c.png"]
[playse buf=0 storage="data1/ボイス/v_ufj6135.ogg"]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好疼……啊，啊啊……好疼，疼疼……有点，有点不行了……好疼，好疼的说！」
[p page="【尤希尔】「好疼……啊，啊啊"]
[msgshow]
[playse buf=0 storage="data1/ボイス/v_ufj6136.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「好疼，好疼疼……好疼啊啊啊……！不行，不行的说……这样不行……好疼，好疼疼疼疼……！」
[p page="【尤希尔】「好疼，好疼疼……"]
[stopbgm]
[playse buf=0 storage="data11/ボイス/v_yuu0976.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哎呀！」
[p page="【大藏游星】「哎呀！」"]
[font size="29:29"]
[layopt layer=13 page=fore visible=false]
[playse storage="data9/効果音/se058.ogg" buf="1"]
[playse storage="data9/効果音/se059.ogg" buf="2"]
[layopt layer=13 page=fore visible=false]
[playse buf=0 storage="data1/ボイス/v_ufj6137.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊啊！」
[p page="【尤希尔】「啊啊！」"]
[font size="48:48"]
[layopt layer=13 page=fore visible=false]
[cm]
尤希的手以高速飞奔而来，抓住了我的胸口。
[p page="尤希的手以高速飞奔而来，抓住"]
[font size="24:24"]
[layopt layer=13 page=fore visible=false]
[stopbgm]
[playse storage="data5/効果音/se208.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_ufj6138.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「啊，啊啊，啊啊啊啊啊……咦，咦咦咦咦……」
[p page="【尤希尔】「啊，啊啊，啊啊啊"]
[playse buf=0 storage="data1/ボイス/v_ufj6139.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「不行……不行了……对不起，今天就到这吧……」
[p page="【尤希尔】「不行……不行了…"]
[playse buf=0 storage="data11/ボイス/v_yuu0977.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔，唔嗯……总之我这边似乎也不行……那个硬不起来……而且尤希好可怜」听到尤希最后的悲鸣后，我的那个完全泄气了。
[p page="【大藏游星】「唔，唔嗯……总"]
[playse storage="data9/効果音/se821.ogg" buf="1"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj12d.png"]
尤希也累地精疲力竭了，看来用了不少力气。
[p page="尤希也累地精疲力竭了，看来用"]
[msgshow]
[playse buf=0 storage="data1/ボイス/v_ufj6140.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔，唔唔……插的这么困难……究竟是哪里出了问题……？」
[p page="【尤希尔】「唔，唔唔……插的"]
[playse buf=0 storage="data11/ボイス/v_yuu0978.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「可能是事前准备做的不够……我下次也会试着调查一下……说不定是哪里弄错了」
[p page="【大藏游星】「可能是事前准备"]
[playse buf=0 storage="data1/ボイス/v_ufj6141.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔唔，还是很疼的说……像是要撕开身体一样……」
[p page="【尤希尔】「唔唔，还是很疼的"]
[playse buf=0 storage="data11/ボイス/v_yuu0979.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔嗯，的确是撕开了」
[p page="【大藏游星】「唔嗯，的确是撕"]
[playse buf=0 storage="data1/ボイス/v_ufj6142.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「我以为血都流出来了……」
[p page="【尤希尔】「我以为血都流出来"]
[playse buf=0 storage="data11/ボイス/v_yuu0980.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「唔嗯，似乎是流血了」
[p page="【大藏游星】「唔嗯，似乎是流"]
[playse buf=0 storage="data1/ボイス/v_ufj6143.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「唔唔……我们两人的爱明明是那么深厚……好不甘心的说……」尤希陷入了自责之中……有什么能给她打打气就好了。我用手温柔地抚摸着她的脸颊，之后考虑了一下能让她高兴起来的话语。
[p page="【尤希尔】「唔唔……我们两人"]
[playse buf=0 storage="data11/ボイス/v_yuu0981.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「说不定是因为尤希比其他人更紧。你看，因为身体很纤细」
[p page="【大藏游星】「说不定是因为尤"]
[playse buf=0 storage="data1/ボイス/v_ufj6144.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「原来如此」究竟有没有这回事我也不知道，总之这样尤希就能释然了
[p page="【尤希尔】「原来如此」究竟有"]
[playse buf=0 storage="data1/ボイス/v_ufj6145.ogg"]
[cm]
[font size=20 color=0xffffff]【尤希尔】[resetfont][r]「还有，可能还因为游星的那个太大……」
[p page="【尤希尔】「还有，可能还因为"]
[playse buf=0 storage="data11/ボイス/v_yuu0982.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「没有这回事」
[p page="【大藏游星】「没有这回事」"]
[qlie tag="savefilter" arg="0"]
[cm]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/u11_01a.ks" target="*MAIN"]
