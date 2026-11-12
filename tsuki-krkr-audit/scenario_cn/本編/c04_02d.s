@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"这之后泰式炒菜成了她喜欢的食物","4月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07c","ユルシュール／サーシャ／大蔵りそな"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end











\end





^include,allset

















































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG07c






^music01,file:BGM11











％v_yuu0219
【大藏游星】
「好累！」
^message,fontsize:29:29
^face,file:大蔵遊星/ASA_F_4_1_08
^se01,file:SE122,vol:400





　已经很累了，今天已经无法动弹了。
^message,fontsize:24:24





　其实必须做的事还有很多，但因为今天是第一天，前辈们与我换了班次。大家都是好人，今天就老实接受她们的好意吧。
^se01,file:none





　实际上，身体的劳累还没到那地步，问题是精神上的疲劳。





^sentence,fade:anime:300:傾僯儊ー僔儑儞/3DTile
^bg01,file:bg/BG_wh





　没想到哥哥会担任校长……虽然我知道他和让关系好，但没想到居然会在学院帮忙什么的。
^sentence,fade:anime:300:傾僯儊ー僔儑儞/3DTile
^bg02,file:bg/BG17a,y:540,imgfilter:mono
^chara01,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:02,x:940,imgfilter:mono
^chara02,file0:スタンレー/,file1:STA_,file2:S_,file3:1_,file4:0_,file5:00,x:340,imgfilter:mono





^sentence,fade:anime:300:傾僯儊ー僔儑儞/3DTile
^bg02,file:none,y:360,imgfilter:none
^chara01,file0:none,x:0,imgfilter:none
^chara02,file0:none,x:0,imgfilter:none





　被发现的话就梦想破灭了……也没有人可以和我商量。
^sentence,fade:anime:300:傾僯儊ー僔儑儞/3DTile
^bg01,file:bg/BG07c





　啊……有了。
^se01,file:SE131











　我把手机拿在手上，试着向一个知道我个人以及家庭情况的人打了个电话。
^se01,file:SE649B,loop:3












％v_res0179
【大藏里想奈】
「晚上好，哥哥给我打电话还真是难得啊。哼哼，终于明白妹妹的重要性了吗？」
^chara01,file0:大蔵りそな/,file1:RES_,file2:S_,file3:0_,file4:0_,file5:00,show:false,x:640,time:0,imgfilter:none
^se01,file:SE649B




％v_yuu0220
【大藏游星】
「里想奈，不得了了。实际上哥哥大人，担任了菲利亚女子学院日本校区的校长」
^face,file:大蔵遊星/ASA_F_4_1_04
^chara07,file0:大蔵遊星/,file1:ASA_,file2:S_,file3:4_,file4:1_,file5:04,show:false





％v_res0180
【大藏里想奈】
「诶……」
^chara01,file5:03





　里想奈发出了毫不掩饰的声音，不管与自己有没有关系，仅仅是出现了哥哥的名字貌似就感到了震惊。
^se01,file:none





％v_res0181
【大藏里想奈】
「真是性质恶劣的玩笑呢，但是考虑到对我说这是骗人时的解脱感，我就允许你开一次玩笑。好了请你这么说吧」
^chara01,file5:05




％v_yuu0221
【大藏游星】
「对不起，这是真的……在开学典礼上看到的瞬间，眼前一片漆黑。担心自己有没有被发现，拼命在座位上忍耐的时候，真的太痛苦了」
^face,file:大蔵遊星/ASA_F_4_1_13
^chara07,file5:13





％v_res0182
【大藏里想奈】
「是……吗，我能体谅你心中的想法。就连不在那的我，现在胃也感到沉重了」
^chara01,file5:06





　虽然影响了你的心情非常抱歉，但必须把事实告诉你。





％v_res0183
【大藏里想奈】
「然后……怎么办呢。打算离开露娜家，回到这边来吗？」
^chara01,file5:01




％v_yuu0222
【大藏游星】
「嗯，那个我也想过，但是哥哥大人几乎不在学校里。实际上，那个人身边的事太忙，我认为他能为当校长腾出来的时间几乎是没有的」
^face,file:大蔵遊星/ASA_F_4_1_01
^chara07,file5:01





　即使这样他仍说会检查所有学生的服装设计图，想必他对人才的培养相当有热情吧。




％v_yuu0223
【大藏游星】
「因为对我们大概也没什么兴趣，他应该也不会回老家去，所以我觉得自己还是能够继续呆在这个学校的。我在教室男扮女装的事到现在还没被周围的人发现」
^face,file:大蔵遊星/ASA_F_4_1_00
^chara07,file5:00





％v_res0184
【大藏里想奈】
「如果能够一直这么顺利下去就好了」
^chara01,file5:03




％v_yuu0224
【大藏游星】
「嗯，虽说尽管到了现在还是稍微有点……害怕，但能够再一次学习服装设计真的很高兴。而且又见到了让，更何况能与露娜大人和她身边的人们一起在教室里学习，真的好感动」
^face,file:大蔵遊星/ASA_F_4_1_03
^chara07,file5:03




％v_yuu0225
【大藏游星】
「虽然曾经放弃了这条路，但现在又有了一种想重新再挑战一次的想法」
^face,file:大蔵遊星/ASA_F_4_1_00
^chara07,file5:00





％v_res0185
【大藏里想奈】
「…………」
^chara01,file5:01





　以前，因为无论如何都想要得到哥哥大人的认可，否则便无法再留在时装界，所以我拼尽了全力。





　但最终力有未逮。被拿来与身为天才的哥哥相比较的重压，时时折磨着我。结果，我被打上无能的烙印，最终被舍弃了。





　虽然我没有得到他的关爱，虽然我非常畏惧他，但他仍然是个才能和光辉令人敬爱的哥哥。那因为让他失望而产生的歉意，轻易地将我的梦想压垮了。





　但是现在……就在我身边，明明有着与哥哥一样被称呼为天才的露娜大人，我却完全没感到重压。不止如此，我还想要和她在一起。想和她一起学习的心愿非常强烈。





　露娜大人的才能毋庸置疑，她完全不在意周围。哪怕那些比不上她的人走到身边，她也会认为他们与自己没有半分关系，对其毫无兴趣。她只是专心地向着自己的目标不断前进。





　这与哥哥不一样，他讨厌没有才能的人在自己身边，一般人的话，只要不要和他扯上关系就好了。但我与他是兄弟，无法逃避。





　与其相比，露娜大人是以自我为中心的人。她那禁欲主义者般的姿态，有着不可思议的魅力。虽然对她本人说的话会被她讨厌，但她真像是武士一样，超有男子气概。





　嘛……这种事对里想奈说的话，想必会被回敬一句「真恶心」，我就暂且留在心里吧。




％v_yuu0226
【大藏游星】
「我会在三年的学习中好好努力的」
^face,file:大蔵遊星/ASA_F_4_1_06
^chara07,file5:06





％v_res0186
【大藏里想奈】
「明白了。哥哥这么决定的话，妹妹会帮忙的。本来这也是我的提案」
^chara01,file5:02




％v_yuu0227
【大藏游星】
「谢谢。本来只是想找人吐吐苦水，让自己轻松点才打的电话。却听到你说会来帮忙，真是安心多了」
^face,file:大蔵遊星/ASA_F_4_1_00
^chara07,file5:00





％v_res0187
【大藏里想奈】
「那么将来交往一下也是可以的哦。我稍微调查了一下，虽然无法结婚，但通过一起生活也是有所谓的事实婚――」
^chara01,file5:00




％v_yuu0228
【大藏游星】
「我反对近亲恋爱」
^face,file:大蔵遊星/ASA_F_4_1_02
^chara07,file5:02





　之后就一直听着里想奈的牢骚。过了一会儿她说「我看你也累了吧」就让我解放了。大家都很温柔啊。





　哈啊。不过有人能听听自己现在的想法真是太好了，不但自己轻松了，而且还确认了自己留在这个学校的理由。
^se01,file:SE649B











　那么，该睡了吧……这么想着，肚子咕咕叫了。
^se02,file:SE201





　虽然已经吃过晚饭，但心情舒畅后好像肚子也饿了。一看时间，已经0点了。





　虽然偷吃是明令禁止的，可今天露娜大人和前辈们都很温柔，总觉得就算被抓住了也会放过我的。





　去确认一下冰箱里有什么吧，有什么材料就做些什么菜吃。





　等等，假发必须戴好。衣服就随意……制服也成。





^se02,file:none
^se01,file:none





^sentence,fade:rule:300:wipe_01:$00
^bg01,file:bg/BG_wh






^sentence,fade:rule:300:wipe_01:$00
^bg01,file:bg/BG31d






^se01,file:SE250





　在兴趣和实利的驱使下，我走出了房间。好想吃炒饭啊。
^se01,file:none





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG31d
^bg02,file:cutin/CUT015











　一不留神做得用心过头了。
^message,show:false





　因为米饭还剩了一点，就用肉和鸡蛋做了一份泰式料理。必须要注意不能让自己胖起来啊。
^bg02,x:-320,time:300











％v_ufj0209
【尤希尔】
「哎呀？」
^bg02,file:none,x:640,time:0
^chara01,file0:ユルシュール/,file1:UFJ_,file3:5_,file4:1_,file5:07,show:true
^music01,file:BGM03




％v_asa0452
【小仓朝日】
「啊……尤希尔大人」
^chara07,file0:朝日/,file3:0_,file4:0_,file5:16





　被发现了。之前觉得如果与哪位客人相遇时穿着睡衣就太失礼了，事先换了衣服果然是正确的选择。





　尤希尔大人的手中拿着一张纸。那是……？





％v_ufj0210
【尤希尔】
「夜宵？是露娜的吗？」
^chara01,file4:0_,file5:00




％v_asa0453
【小仓朝日】
「不，是自己的夜宵」
^chara07,file5:00




％v_asa0454
【小仓朝日】
「啊，请帮我保密」
^chara07,file5:14





　因为刚好在思考事情的时候被搭话，所以就老实回答了。心虚地从尤希尔大人身上移开视线，她轻轻地发出了可爱的轻笑声。





％v_ufj0211
【尤希尔】
「我不会对八千代小姐说的。我也是类似的情况的说」
^chara01,file5:04





　啊，不是直呼其名了……因为八千代小姐是班主任，所以要比「露娜的女仆长」更认真对待吧。





　那手上拿着的是红茶的杯子，是想在睡前喝点香草茶，来放松一下吧？




％v_asa0455
【小仓朝日】
「那红茶是尤希尔大人自己泡的？」
^chara07,file5:00





％v_ufj0212
【尤希尔】
「不是，帮我泡红茶的是萨莎的说。现在让他去买东西了，我只是来找砂糖的说」
^chara01,file5:00




％v_asa0456
【小仓朝日】
「啊，是砂糖吗。请稍等」
^chara07,file5:06





　一边从架子上取下糖缸，一边在脑海中「哎呀？」地浮起了疑问。




％v_asa0457
【小仓朝日】
「萨莎小姐，这个时候去买东西？如果是鄙舍有的某样东西，我会帮您准备好的」
^chara07,file5:02











％v_ufj0213
【尤希尔】
「呃……嗯嗯，突然间就想吃故乡的点心了，不管是什么都好，于是就派她出去了吗？」
^chara01,file5:03




％v_asa0458
【小仓朝日】
「尤希尔大人，你问我也没用啊。这里是不应该用疑问句式的」
^chara07,file5:04





　萨莎小姐，居然在这深更半夜的被派去买东西……虽说这附近确实有24小时营业，且货真价实很值得期待的超市就是了。





　但这姑且不说，卖瑞士点心的店哪怕是在白天都很少，晚上我觉得是没什么可能找得到了。因为尤希尔大人的突发奇想被派去找点心的萨莎小姐也真够呛啊。




％v_asa0459
【小仓朝日】
「真是非常抱歉。卖瑞士点心的店我也不太清楚……如果您真的很想吃的话，只要有材料，我想我也是能做点什么出来的」
^chara07,file5:03





％v_ufj0214
【尤希尔】
「没有就没有吧，没关系的，你的好意我心领了。比起这个，朝日你肚子饿了吧？趁没凉下来之前，把夜宵拿到房间里吃掉比较好吧？」
^chara01,file5:00




％v_asa0460
【小仓朝日】
「啊，不。在这个宅子里，除非是主人或客人的要求，又或者是自己的私人物品，否则女仆是禁止把餐具带到客厅、餐厅、厨房之外的地方去的」
^chara07,file5:00




％v_asa0461
【小仓朝日】
「虽说不论是哪边，被发现的话都会惹她们生气，但偷吃东西估计被说教一个小时就能过去了，而把餐具带出去则会有可能被解雇，所以我想在客厅里吃掉」
^chara07,file5:05





％v_ufj0215
【尤希尔】
「是、是吗。那么要我跟你一起吗」
^chara01,file5:09




％v_asa0462
【小仓朝日】
「诶？尤希尔大人您不回自己的房间吗？」
^chara07,file5:16











％v_ufj0216
【尤希尔】
「为了在萨莎返回之前消磨点时间，我刚在看几个月前画的服装设计图」
^chara01,file5:00




％v_asa0463
【小仓朝日】
「诶，服装设计图！」
^chara07,file5:07
^se01,file:SE132





％v_ufj0217
【尤希尔】
「怎、怎么了的说？我觉得过了一段时间再回过头重新去看的话，说不定就能领悟到一些东西的说」
^chara01,file5:03




％v_asa0464
【小仓朝日】
「那个，如果不妨碍到您的话，我可以欣赏一下吗」
^chara07,file5:26
^se01,file:none











％v_ufj0218
【尤希尔】
「诶，这个的吗？是，是的嘛……就那么想看的说？」
^chara01,file5:07




％v_asa0465
【小仓朝日】
「是的。我非常期待能够欣赏到尤希尔大人的设计」
^chara07,file5:06





％v_ufj0219
【尤希尔】
「呃呃，嘛……你都这么说了我也无所谓。但这是数月之前画的哟？」
^chara01,file5:02




％v_asa0466
【小仓朝日】
「是，我很期待」
^chara07,file5:08





　尤希尔大人虽然一副困扰的表情，但在说出要给我看之后，她便率先向客厅走去。





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none







^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG04c





　到达客厅，就看到桌子上放着好几张纸。一想到那就是尤希尔大人的服装设计图，我就如同看到了闪耀着光芒的宝石一般。伸手去确认，把它们拿在了手上。
^message,show:false





％v_ufj0220
【尤希尔】
「嘛，虽说是服装设计图，但也就是涂鸦的程度……」
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:5_,file4:0_,file5:09




％v_asa0467
【小仓朝日】
「哇啊，好厉害！好棒的作品啊！」
^chara07,file5:26
^se01,file:SE622











％v_ufj0221
【尤希尔】
「的说？」
^chara01,file4:1_,file5:07










％v_asa0468
【小仓朝日】
「裙子是火焰而上半身是雪吗？尤希尔大人画了相当有魄力的服装设计图啊」
^chara07,file5:08




％v_asa0469
【小仓朝日】
「如果要做成衣服的话，我想用玻璃纱的裙子用刺绣绣上花纹，来表现出那种熊熊燃烧的质感呢。上半身堆积的雪，用长袖毛衣的话就会有那种感觉了吧？」
^chara07,file5:00





％v_ufj0222
【尤希尔】
「嘛，嘛，这只是涂鸦而已」
^chara01,file5:09




％v_asa0470
【小仓朝日】
「仅仅是涂鸦便能画出如此美丽的服装设计图吗？好厉害……啊」
^chara07,file5:06
^se01,file:SE622




％v_asa0471
【小仓朝日】
「这张突然一变，变成了艺术性的服装设计图呢。采用了轻快的线条和梦幻的颜色，真的非常棒。就好像妖精一般」
^chara07,file5:08




％v_asa0472
【小仓朝日】
「尤希尔大人不管是画充满动感的画，还是细腻的画，都好厉害呢……啊，这张也不错。啊，这张也好帅气啊」
^chara07,file5:07











％v_ufj0223
【尤希尔】
「这种程度你就连声叫厉害，我会感到困扰的。我认真起来可不止这种程度哦」
^chara01,file4:0_,file5:09
^se01,file:none




％v_asa0473
【小仓朝日】
「啊，是啊，失礼了。但我真的觉得是很不错的设计，如果我也有这种程度的才能的话……」
^chara07,file5:00





％v_ufj0224
【尤希尔】
「哎呀？朝日的志愿也是成为设计师的说？」
^chara01,file4:1_,file5:07




％v_asa0474
【小仓朝日】
「是的，直到不久之前还是这样。那个，即使是现在我也想搞设计，但越是学习就越明白，自己没有能成为顶级设计师的才能……」
^chara07,file5:06




％v_asa0475
【小仓朝日】
「我身边就有一位被称呼为天才的人。一在他的身边，我就会搞不清楚现在的自己究竟处于什么位置，就会开始觉得『会不会再怎么努力都追不上他啊』，然后就变得不安起来」
^chara07,file5:05











％v_ufj0225
【尤希尔】
「就算这么说，选择放弃绘画，你自己的那些疑问也无法得到解答」
^chara01,file5:05




％v_asa0476
【小仓朝日】
「是啊。是的，所以我想在菲利亚女子学院学习。既可以照顾露娜大人，还能尽自己最大的努力拼命学习」
^chara07,file5:06





％v_ufj0226
【尤希尔】
「嗯，我们都一起努力吧」
^chara01,file4:0_,file5:04




％v_asa0477
【小仓朝日】
「努力？」
^chara07,file5:16





％v_ufj0227
【尤希尔】
「诶？怎么了的说？」
^chara01,file5:01




％v_asa0478
【小仓朝日】
「不，没想到尤希尔大人会说出『努力』这个单词。明明拥有能轻易描绘出这么棒的设计图的才能」
^chara07,file5:00





^sentence,fade:cut
^chara01,file5:03





％v_ufj0228
【尤希尔】
「唔」
^chara01,motion:傉傞傉傞,speed:200





　哎呀？难道说，天才也有天才的辛苦吗。仔细想想，就算是露娜大人，每天也在画服装设计图。「有才能不努力也可以」，这种事果然是不可能的吧。





％v_ufj0229
【尤希尔】
「就、就算是我，那99%的才能也是需要加上1%的努力的哦！」
^chara01,file5:05




％v_asa0479
【小仓朝日】
「是，非常抱歉」
^chara07,file5:03





％v_ufj0230
【尤希尔】
「什么的嘛，抓别人的口胡」
^chara01,file4:1_




％v_asa0480
【小仓朝日】
「是口误」
^chara07,file5:00





％v_ufj0231
【尤希尔】
「抓着别人的口误不放还一脸笑咪咪的样子，实在是可恶了。我生气了的说，所以要把朝日的夜宵全部吃掉！」
^chara01,file4:0_






^chara01,file0:none
^se01,file:SE119




％v_asa0481
【小仓朝日】
「哇！」
^message,fontsize:29:29
^effect,motion:怳摦
^chara07,file5:15





　虽然中途又还给了我，但一半以上都被吃掉了。呜，好伤心啊。
^message,fontsize:24:24











％v_ufj0232
【尤希尔】
「…………」
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:5_,file4:1_,file5:02





％v_ufj0233
【尤希尔】
「那个」
^chara01,file5:01




％v_asa0482
【小仓朝日】
「是？有什么事吗」
^chara07,file5:00
^se01,file:none





％v_ufj0234
【尤希尔】
「不，那个……」
^chara01,file5:02




％v_asa0483
【小仓朝日】
「是」
^chara07,file5:01












％v_ufj0235
【尤希尔】
「脖子有点僵硬」
^chara01,file5:05




％v_asa0484
【小仓朝日】
「脖子……？」
^chara07,file5:16





　西欧那边的人，明明很少给人脖子和肩膀容易发僵的印象，这是尤希尔大人自己体质的原因吗？





％v_ufj0236
【尤希尔】
「区区一个露娜的佣人，居然还敢羞辱我。作为惩罚，来侍奉我吧」
^chara01,file4:0_




％v_asa0485
【小仓朝日】
「是指口胡的事吗？怎么会，没打算捉弄尤希尔大人……侍奉？」
^chara07,file5:04





％v_ufj0237
【尤希尔】
「嗯。萨莎虽然从女性角度来看人畜无害，但从生物学角度来说是个男性对吧？而且还有对精神性别不怎么理解的父亲的嘱咐，所以不能让他触碰到我的身体的说」
^chara01,file4:1_,file5:00





％v_ufj0238
【尤希尔】
「身体有点僵硬，所以来给我揉肩吧。露娜的女仆就让我好好使唤一番」
^chara01,file5:09




％v_asa0486
【小仓朝日】
「是，当然没问题」
^chara07,file5:00





　虽然没问题……但如果萨莎小姐不行的话，那我触碰尤希尔大人的事被她的父亲知道之后，应该也会震怒吧。男扮女装真的非常抱歉。





^message,show:false






^sentence,fade:rule:800:wipe_08:$00
^bg03,file:ev/UFJ03A
^chara01,file0:none
^chara07,file0:none




％v_asa0487
【小仓朝日】
「那么开始了」
^message,show:true





％v_ufj0239
【尤希尔】
「是脖子的说，脖子要重点揉」




％v_asa0488
【小仓朝日】
「这个……这么纤细的脖子，用全力去揉的话感觉像是会断掉似的。非常美呢」





％v_ufj0240
【尤希尔】
「哦呵呵呵！心情舒畅的说，再多赞美赞美我吧」




％v_asa0489
【小仓朝日】
「一看到美丽的东西，就会因为过于想要将眼前的姿态永远保留下去，而诞生出破坏的愿望呢。这是人类特有的情感吗」





％v_ufj0241
【尤希尔】
「那，那个。难道说朝日明明有着一副老实的面孔，但其实是个S的说？」




％v_asa0490
【小仓朝日】
「没有那回事，这是开玩笑的。那么咬紧牙……开始了！」





％v_ufj0242
【尤希尔】
「的说！？」
^effect,motion:怳摦,value0:500,value1:50,value2:0,value3:50




％v_asa0491
【小仓朝日】
「从肩胛骨开始。嘿嘿」
^se01,file:SE102





^message,show:false






^bg03,file:ev/UFJ03B





％v_ufj0243
【尤希尔】
「啊，好舒服啊……技术相当不错的嘛，让人感觉好像要到天国去了的说」
^message,show:true




％v_asa0492
【小仓朝日】
「那么这次真要咬紧牙关……开始了！」





％v_ufj0244
【尤希尔】
「的说！？」
^effect,motion:怳摦,value0:500,value1:50,value2:0,value3:50




％v_asa0493
【小仓朝日】
「这是对腰部的按摩。因为脖子僵硬，很多情况下是由于腰部的原因造成的呢」
^se01,file:SE102





％v_ufj0245
【尤希尔】
「啊，很舒服的感觉的说……身体的酸痛感逐渐消失了的说……」





　因为尤希尔大人个性纯真，感觉捉弄一下会很有趣。但她本人现在心情大概不太好（虽然看上去好像很舒服的样子），所以还是普通地按摩吧。




％v_asa0494
【小仓朝日】
「但是……也有些地方相当僵硬呢」





％v_ufj0246
【尤希尔】
「是的吗？嘛，自从来到日本，人生地不熟的，想找个优秀的按摩师也找不到的说。也就不怎么有机会缓和身体的疲劳的说」





％v_ufj0247
【尤希尔】
「朝日技术不错的说。要不然我来雇佣你吧，不用再跟着露娜了的说」




％v_asa0495
【小仓朝日】
「尤希尔大人不是已经有萨莎小姐了吗。我能做到的事情，想必她也能够完成」





％v_ufj0248
【尤希尔】
「刚才也说过，萨莎可不能成为我的按摩师。如果让父亲知道他触碰过我，萨莎的脑袋说不定会被军刀刺穿哦。嗯，只要是男的揉了我的身体的话都会如此」





^sentence,wait:click:500
^message,show:false
^effect,motion:怳摦,value0:500,value1:0,value2:50,value3:50
^music01,file:none
^se01,file:SE041
^se02,file:se10_79





^sentence,wait:click:200
^effect,motion:フラッシュ揰柵





^sentence,fade:cut,wait:click:100
^bg03,file:ev/UFJ03C
^se02,file:SE804





^sentence,fade:anime:300:傾僯儊ー僔儑儞/MoveblackTB
^bg04,file:bg/BG_bl





^sentence,wait:click:200
^bg04,file:ev/UFJ03C,x:840,y:480,scalex:200,scaley:200,imgfilter:nega
^effect,motion:怳摦宲懕,value1:20,value2:-20,value3:30





^sentence,fade:anime:300:傾僯儊ー僔儑儞/MoveblackTB
^bg04,file:bg/BG_wh
^effect,motion:def





^bg04,file:ev/UFJ03C,x:1280,y:800,scalex:400,scaley:400
^effect,motion:怳摦宲懕,value1:30,value2:0,value3:50





^sentence,fade:anime:300:傾僯儊ー僔儑儞/MoveblackTB
^bg04,file:bg/BG_bl,x:640,y:360,scalex:100,scaley:100,imgfilter:none
^effect,motion:def





^sentence,fade:anime:500:傾僯儊ー僔儑儞/MoveblackBB
^bg04,file:none














％v_ufj0249
【尤希尔】
「的说！？」
^message,show:true,fontsize:48:48
^se02,file:SE811





　啊！想象着现在的情景被尤希尔大人的父亲发现后的场面，我由于过度恐惧，手上不小心加重了力道！
^message,fontsize:24:24
^se01,file:SE134




％v_asa0496
【小仓朝日】
「对对对对对不起尤希尔大人！我不是故意的！」
^music01,file:BGM20





^message,show:false






^bg03,file:ev/UFJ03D





％v_ufj0250
【尤希尔】
「先让我放松警惕，之后给予断头台般的攻击……呜呜，是我太过信任露娜仆人的错」
^message,show:true
^se01,file:none
^se02,file:none




％v_asa0497
【小仓朝日】
「很、很疼吧。非常抱歉，请让我以完成所有按摩来补偿这个过错……」





％v_ufj0251
【尤希尔】
「由于朝日的那一击，吓了我一跳……从屁股到大腿内侧，都变得有点疼了……因为疼，我希望你帮我揉下的说……」




％v_asa0498
【小仓朝日】
「我明白了」





　以女性的角度看来，那是相当不愿意让男性触碰到的地方吧……现在的我应该被认为是女性，而我，之前也做过以女性为对象的按摩训练，所以既不觉得抵触也不会感到兴奋。





　听她那么说，仔细一看，就发现她确实在屁股上多用了不必要的力气。虽说那并不是靠揉就能恢复的，但如果能让她在精神上缓解疼痛的话。





％v_sbj0019
【萨莎】
「我回来了……」





^sentence,fade:rule:500:wipe_09:$00
^message,show:false
^bg03,file:none
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:5_,file4:0_,file5:06,x:390
^chara02,file0:サーシャ/,file1:SBJ_,file2:S_,file3:1_,file4:0_,file5:08,x:890

















％v_sbj0020
【萨莎】
「哈！朝日骑在大小姐的大腿之上，而且还把手伸向大小姐的屁股！？喂喂，就算同为女性，是不是也有些操之过急了？」
^message,show:false
^chara02,motion:傉傞傉傞,speed:200
^se01,file:SE131




％v_asa0499
【小仓朝日】
「那个，这只是在按摩」
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:04





％v_sbj0021
【萨莎】
「啊，你是在替我治愈小姐的疲劳啊……谢谢你朝日。但是大小姐的表情，怎么好像是刚刚全力打完一局之后的拳击运动员一样，一副精疲力尽的样子？」
^chara02,file5:00





％v_ufj0252
【尤希尔】
「腰……我的腰被从后面捅了一下……」
^chara01,file4:1_




％v_asa0500
【小仓朝日】
「那是我的『手』！」
^chara07,file5:10
^se01,file:SE814





％v_ufj0253
【尤希尔】
「被捅的那一下让我吓到了，僵硬的身体越发疼痛……所以正想让朝日帮我揉揉……」
^chara01,file4:0_




％v_asa0501
【小仓朝日】
「那是『治疗的手段』！」
^se01,file:SE815





％v_sbj0022
【萨莎】
「没关系。不管是异性恋还是蕾丝，在我看来都是同样的游戏」
^chara02,file5:05





^sentence,wait:click:200
^chara02,roty:1080,time:200
^se02,file:SE804





^effect,motion:フラッシュ,time:100
^se01,file:SE143





　萨莎小姐摆出了一个华丽的姿势，确实美得让人无法想象他是男的。啊，户籍上是女的。





％v_ufj0254
【尤希尔】
「话说萨莎，东西买好了吗？」
^chara01,file5:03





％v_sbj0023
【萨莎】
「非常抱歉，目标物品无论在什么地方都没得卖」
^chara02,file5:04





％v_ufj0255
【尤希尔】
「真是一难接一难的说……」
^chara01,file4:1_,file5:06





％v_sbj0024
【萨莎】
「小姐，如果要说那个的话应该是『一抽接一插』才对哦？」
^chara02,file5:05
^se01,file:none
^se02,file:none





　才不对。





　看来向尤希尔大人灌输错误日语的，不仅是露娜大人啊。话说，成人向的段子大概是萨莎小姐教的吧……





％v_ufj0256a
【尤希尔】
「一抽接一插的说……」
^chara01,file4:0_





％v_sbj0025
【萨莎】
「也可以说成是『一前接一后』」
^chara02,file5:04





^message,show:false
^music01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞ー廲,rep0:bg/EC02






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none
^chara01,file0:none
^chara02,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
