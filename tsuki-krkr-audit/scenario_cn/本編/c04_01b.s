@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"上午的茶会 柠檬茶篇","4月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG06a","嶗彫楬ルナ／柳ヶ瀬湊"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end





^include,allset

















































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG06a
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:07






^music01,file:BGM13







^se01,file:SE227





％v_min0197
【柳之濑凑】
「哎呀，人不在？」
^sentence,wait:click:100





　露娜大人的房门紧锁着，敲了敲也没有回应。
^se02,file:SE236





％v_min0198
【柳之濑凑】
「那么果然是在工作室了，去地下吧！」
^chara01,file5:00




％v_asa0355
【小仓朝日】
「那个凑大人，我觉得还是不要去比较……」
^chara03,file0:朝日/,file1:ASA_,file2:S_,file3:2_,file4:0_,file5:04,show:false
^face,file:朝日/ASA_F_5_0_04
^se02,file:none





％v_min0199
【柳之濑凑】
「没关系的啦！别看我这样，我和露娜的关系很好的。这种程度她是不会生气的」
^chara01,file5:04





　真的没关系吗。我之前也是，因为输给了好奇心，就轻率地过去拜访，结果让她生气了。





^sentence,fade:rule:300:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false







^sentence,fade:rule:300:wipe_01:$00
^bg01,file:bg/BG03a
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:00,show:true






^se01,file:SE618





％v_min0200
【柳之濑凑】
「喂喂？啊，露娜？我现在就进去了哦」
^message,show:false





　好厉害，威武霸气啊。凑这种主动出击的性格和以前完全没变，我也只能像小时候那样，提心吊胆地在一旁看着了。





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^music01,file:none
^se01,file:SE225







^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG05a
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:2_,file5:05,x:390






^se01,file:none





％v_lun0248
【樱小路露娜】
「别给我添乱，你这笨蛋」
^message,show:false
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:00,x:$c_left,time:0





　生气了。






^music01,file:BGM01





％v_min0201
【柳之濑凑】
「非常对不起……」
^chara01,file5:06,show:true,x:890





％v_lun0249
【樱小路露娜】
「朝日。你明明在，却什么都没有对凑说吗？是这样啊，我在工作室里专心设计的时候应该怎么做，你好像还不是很清楚啊」
^chara02,file5:08





^sentence,fade:cut
^chara01,file5:03





％v_min0202
【柳之濑凑】
「不不不不是这样的啊！？朝日制止了我好几次哦？尤希和瑞穗也是！只是那个，我一直说没关系没关系，就没听她们的！」
^chara01,motion:傉傞傉傞,speed:300





％v_lun0250
【樱小路露娜】
「那么全都是凑的错吗？好，用规尺直接打在肌肤上吧，把腿伸出来」
^chara02,file4:0_,file5:01





^sentence,fade:cut
^chara01,file5:07





％v_min0203
【柳之濑凑】
「啊——等等等等，说全都是我不对，这也太过于唯心主义了呢。所以那个，也就是说只有我一个人接受惩罚不太好吧，如果朝日也能帮我分担一点就太好了」
^chara01,motion:桴偔,speed:200




％v_asa0356
【小仓朝日】
「凑大人？你卖队友啊？」
^face,file:朝日/ASA_F_5_0_04





％v_lun0251
【樱小路露娜】
「我开玩笑的。无论怎样，也没有让身为客人的凑被规尺打的道理吧。所以朝日，把屁股露出来」
^chara02,file4:2_




％v_asa0357
【小仓朝日】
「露娜大人好过分！」
^effect,file:effect/effect01,motion:怳摦
^chara03,file3:5_,file5:15
^face,file:朝日/ASA_F_5_0_15
^se01,file:SE811





％v_min0204
【柳之濑凑】
「手下留情啊！朝日虽说是露娜的佣人，但也很可怜的！体罚一点都不好！」
^chara01,file5:05




％v_asa0358
【小仓朝日】
「那个，凑大人？乍一看您好像是在袒护可怜的女仆，不过让我陷入这种危险境地的正是凑大人啊？完全被您牵连了啊？」
^chara03,file5:05
^face,file:朝日/ASA_F_5_0_05





％v_min0205
【柳之濑凑】
「那么被我背叛之后再被露娜打，和我帮助你之后免于体罚，哪一个比较好？」
^chara01,file4:0_,file5:00




％v_asa0359
【小仓朝日】
「拜托您帮帮我……」
^chara03,file5:14
^face,file:朝日/ASA_F_5_0_14





％v_min0206
【柳之濑凑】
「我就说嘛。所以，原谅朝日吧」
^chara01,file5:04





　凑一脸灿烂的笑容说道。以前就是这样，即使有时会觉得她有点可恨，但见到这种表情后就不得不原谅她了。





　这么说来，凑的恶作剧被拆穿之后，我去袒护她……这种事也发生过啊。总觉得有点怀念，嘿嘿。











％v_lun0252
【樱小路露娜】
「虽然在你们相视而笑的时候打扰很不好意思，不过我可没说要原谅朝日」
^chara02,file2:M_,file5:08,x:515





^se01,file:SE021







^sentence,wait:click:300
^effect,motion:僼儔僢僔儏揰柵
^se02,file:SE105




％v_asa0360
【小仓朝日】
「好疼！」
^message,fontsize:29:29
^effect,file:effect/effect01,motion:怳摦





^chara02,file2:S_,file5:05,x:640
^se02,file:SE022







^sentence,wait:click:200
^effect,motion:僼儔僢僔儏揰柵
^se01,file:SE106





^sentence,fade:cut
^chara01,file5:05





％v_min0207
【柳之濑凑】
「好疼啊！」
^chara01,motion:傉傞傉傞,speed:200





　露娜大人毫不留情，尺规一闪，就在露出来的肌肤上施加了一击。
^message,fontsize:24:24





^sentence,fade:cut
^chara01,file4:1_,file5:07





％v_min0208
【柳之濑凑】
「那、那个那个，我，不是说因为是客人，所以可以被原谅吗……」
^chara01,motion:傇傞傇傞塱媣





^sentence,fade:cut
^chara01,motion:0
^chara02,file4:0_,file5:07





^sentence,wait:click:50
^chara02,x:515,ay:50,time:100





％v_lun0253
【樱小路露娜】
「哎呀，一不留神就打了。因为你看起来太过松懈了，就忍不住想让你体会一下社会的艰辛」
^chara02,x:390,ay:0,time:200
^se01,file:none
^se02,file:none




％v_asa0361
【小仓朝日】
「呜呜……露娜大人，明明一直都说什么讨厌体罚的」
^chara03,file5:13
^face,file:朝日/ASA_F_5_0_13





％v_lun0254
【樱小路露娜】
「那你就解释成：比起这种我最讨厌的行为，打扰我的设计更加不可原谅吧。还有，我是掌握了声响很大，但却不怎么疼的打人技巧的」
^chara02,file5:02





　啊，真的。皮肤没有变红，也没有那么疼。





％v_lun0255
【樱小路露娜】
「所以说，凑，就算关系再好也要保持礼貌。我在工作室的时候就不要来找我了」
^chara02,file5:01





％v_min0209
【柳之濑凑】
「但是露娜，你一直都把自己关在工作室里啊？无论如何都想和你聊天的时候该怎么办？忍不住想看露娜的脸的时候又该怎么办？」
^chara01,file5:09





％v_lun0256
【樱小路露娜】
「强词夺理，事态紧急的时候当然可以来找我。不过除此之外的时间，请你让我集中精力。至于脸嘛，就看照片忍耐下吧」
^chara02,file4:2_





％v_min0210
【柳之濑凑】
「嗯，我知道了！那么可以拍张照吗？想和你见面的时候就用这个忍耐一下」
^chara01,file4:0_,file5:04






^se01,file:SE021





^sentence,fade:cut
^chara01,file5:08
^chara02,file5:05





^sentence,wait:click:200
^chara01,x:990,time:200
^chara02,x:640,time:100





％v_lun0257
【樱小路露娜】
「你是我的恋人吗」
^chara01,x:890,time:200





　凑一边躲掉露娜大人的规尺攻击，一边吐出活像蛋糕店的吉祥物一样粉红的小舌头。
^se01,file:none





％v_min0211
【柳之濑凑】
「抱歉哦露娜。因为之前大家在一起喝茶，就觉得不叫上你的话也不太好」
^chara01,file5:00





^sentence,fade:cut
^chara02,file4:0_,file5:01





^sentence,wait:click:50
^chara02,x:515,ay:50,time:100





％v_lun0258
【樱小路露娜】
「我一个人也没关系，虽然并不是不想和凑你们说话，但现在更希望能专注于设计。不过还是谢谢你这样为我着想」
^chara02,x:390,ay:0,time:200





％v_min0212
【柳之濑凑】
「嗯，我知道了。那么露娜有兴致的时候就来找我哦，我无论何时都很欢迎你的」
^chara01,file5:04





　即使被随便敷衍了一下，凑也依然用一幅笑眯眯的样子待人。这是亲切感的强行推销啊，就连露娜大人也深深地叹了一口气。





％v_lun0259
【樱小路露娜】
「因为注意力被打断了……我也想稍微转换一下心情，那就和你们少聊一会吧」
^chara02,file5:02





^sentence,fade:cut
^chara01,file4:1_





％v_min0213
【柳之濑凑】
「嗯！谢谢你！」
^chara01,motion:桴偔,speed:200




％v_asa0362
【小仓朝日】
「啊，那么我去拿点喝的东西来。还有，是不是把另外两位也一起邀请过来比较好呢」
^chara03,file5:00





^sentence,fade:cut
^chara02,file4:0_,file5:05





％v_lun0260
【樱小路露娜】
「啊——不行不行。所有人都聚到一起，就别想回到设计工作中去了。今天只有我和凑还有朝日三个人就够了」
^chara02,motion:傉傞傉傞,speed:200





　我也被允许加入她们中间了。因为很喜欢拜访露娜大人的工作室，我真的很开心，甚至连明天开学而产生的紧张也因此得到了缓解。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none
^chara02,file0:none
^music01,file:none







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG05a
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:00
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:2_,file5:01
^music01,file:BGM12











％v_min0214
【柳之濑凑】
「露娜画服装设计图的速度为什么这么快呀？」
^message,show:false





％v_lun0261
【樱小路露娜】
「因为每天都画」
^chara02,file5:02





　毫无反驳余地而又的的确确的回答。





％v_min0215
【柳之濑凑】
「有没有什么能稍微提高一点速度的秘诀呢？我很担心自己能不能跟得上明天开始的课程啊。所以露娜能不能给我一点建议呢」
^chara01,file5:03





％v_lun0262
【樱小路露娜】
「什么嘛，原来是有事要和我商量啊。为什么一开始不说出来呢。既然与服装设计有关，这样我就不会打你了」
^chara02,file5:01





％v_min0216
【柳之濑凑】
「诶？这个可以归入『紧急情况』的范围里吗？」
^chara01,file5:07





％v_lun0263
【樱小路露娜】
「虽然每次都来也会让我很为难，不过为了明天开始的课程做准备的话就没关系。而且刚开始分组制作服装的时候，我也需要你们的帮助对吧？如果能帮助凑提高水平，我是不会吝惜自己的帮助的」
^chara02,file5:02





　啊，露娜大人好体贴。虽然说得像是为了自己，可讲了半天应该还是会给凑提建议的。





％v_lun0264
【樱小路露娜】
「从结论而言，没有能马上提高绘图速度的窍门。每天给自己规定一定数量的设计图，然后全部画完吧」
^chara02,file4:0_,file5:01





　果然毫不留情啊，干净利索地斩断了凑唯一的希望。





％v_min0217
【柳之濑凑】
「呜，呜呜，太严格了。露娜，这样太严格了啦」
^chara01,file5:06





％v_lun0265
【樱小路露娜】
「别撒娇，虽不打算像老师那样说『欲速则不达』这种说教的话，速度是要靠脚踏实地积累数量才能训练出来的东西。就算认认真真地画了一张又一张，如果不是艺术品的话就得不到认可」
^chara02,file5:00





％v_lun0266
【樱小路露娜】
「最开始可以设定一个无法完成的目标，然后想方设法试着将它们尽量画完。如果画不完的话，第二天就把目标数量下调5张。等到能完成目标之后，再去认真画好相同数量的图纸」
^chara02,file4:2_





％v_lun0267
【樱小路露娜】
「重复这个过程时，自然就能习惯，速度也会变快。我就是这样做的」
^chara02,file5:01





％v_min0218
【柳之濑凑】
「哎呀……我不知不觉中就受教了。露娜给我提了很好的建议啊」
^chara01,file5:07





％v_lun0268
【樱小路露娜】
「学费，一百万日元」
^chara02,file5:02





％v_min0219
【柳之濑凑】
「光辉形象瞬间崩塌了」
^chara01,file5:03





　是被「啊哈哈」地笑着的凑影响了吗，露娜大人也噗嗤一声笑了出来。结果，露娜大人虽然没有教给凑具体应该怎样提高绘图速度，但凑的紧张感似乎减轻了一些。
^chara02,file5:00





％v_lun0269
【樱小路露娜】
「嗯……话说回来，凑的进取心比我想象中要强呢。没想到你对服装设计相当积极啊」
^chara02,file5:04





％v_min0220
【柳之濑凑】
「那，那当然了。因为明天就要开学了啊？我既不想落在后面，也不想拖大家的后腿嘛。除此之外，我想在服装设计界工作也是有理由的」
^chara01,file4:1_





％v_lun0270
【樱小路露娜】
「这个理由我之前听说过，就是恋爱之类的东西吧？」
^chara02,file5:08





　还是差点把红茶喷了出来，凑对露娜大人说过初恋的事了。虽说我事先已经想到了，凑被问到想进入服装设计界的理由时，应该会毫无保留地全盘托出的……
^effect,motion:墶徴寕
^se01,file:SE310





％v_lun0271
【樱小路露娜】
「虽然很不好意思，之前我确实认为『不过是初恋而已』。说实话，我以前并不觉得你会有什么进取心，现在我感到有些歉意了」
^chara02,file5:02





％v_min0221
【柳之濑凑】
「哎呀这也是没办法的，因为我自己也想过『用初恋决定自己的未来算什么嘛？』。其实，我好多次都打算要放弃了哦？」
^chara01,file4:0_





％v_min0222
【柳之濑凑】
「可做不到啊，只是想象到小游对我说『很可爱啊』的情景……啊哈哈，其实现在也是如此，内心就会涌起很大的动力呢。大到没办法去做其它的事情了」
^chara01,file5:04





　听到这句话，想到自己还在犹豫三年之后是不是必须要向凑道歉，脑袋就已经快被歉意撑破了。











％v_lun0272
【樱小路露娜】
「虽然我没有谈过恋爱，不能说多么了不起的话。不过『恋爱是一时的错觉』这类说法，加上各种比喻的表述方式有漫天繁星那么多吧？我觉得你还真是在错觉中沉迷了相当长的时间呢」
^chara02,file5:01











％v_min0223
【柳之濑凑】
「『所谓的恋爱就是忍耐』萩原朔太郎」
^chara01,file4:1_,file5:00





％v_lun0273
【樱小路露娜】
「『在爱情的战场上，唯一的获胜秘诀就是逃跑』拿破仑·波拿巴」
^chara02,file4:2_,file5:00





％v_min0224
【柳之濑凑】
「呜——不过，露娜不知道我以前的样子，所以才不会觉得吃惊吧。那个真的是所谓的错觉吗？因为一次错觉，我的人生都被改变了呢。我竟然会穿裙子，这种事，小时候简直无法相信呢」
^chara01,file5:02





％v_lun0274
【樱小路露娜】
「那么你快点去见他不就好了。既然有这么强大的行动力，就算他在海外也绝对不足以成为障碍的。为什么你不去他本人所在的地方告白呢」
^chara02,file5:05





^sentence,fade:cut
^chara01,file4:0_,file5:05





％v_min0225
【柳之濑凑】
「不要说得那么简单！我也是要做各种各样的准备的！而且正因为无法随随便便告白才算是恋爱！」
^chara01,motion:桴偔,speed:200





^sentence,fade:cut
^chara02,file4:0_,file5:08





^sentence,wait:click:300
^chara02,x:340,time:200





％v_lun0275
【樱小路露娜】
「好，好麻烦……」
^chara02,x:290,time:200





％v_min0226
【柳之濑凑】
「因为我还没有能够说出，『在我的人生中，现在的我是最可爱的！』这种话的自信啦！」
^chara01,file4:1_
^se01,file:none





％v_lun0276
【樱小路露娜】
「我来认可你，凑已经足够可爱了，这样不行吗」
^chara02,file5:01





％v_min0227
【柳之濑凑】
「不行啦，因为这个是绝对不能允许失败的啊」
^chara01,file4:0_,file5:04





　我也认为现在的凑已经够可爱的了。不过这话由小仓朝日说出来应该也没意义吧。






^sentence,fade:cut
^chara02,file5:09





％v_lun0277
【樱小路露娜】
「虽然没有要诅咒凑的意思，不过我很好奇，即便知道了对方长大后的样子惨不忍睹，你也仍然能发自内心地说喜欢他吗」
^chara02,x:390,time:300





　不要说这种可怕的话啊。











％v_lun0278
【樱小路露娜】
「如果你的心意仍然不变，我就承认那是真正的爱。啊啊，大藏游星应该不会长得很难看吧。那么，真希望他能在一些少女的爱好或者同性恋之类异乎寻常的性癖上获得觉醒啊。比如女装癖之类的」
^chara02,file4:2_,file5:00





　我，我正穿着女装。照镜子时还是不会感到愉悦的，所以我想这大概……不算觉醒吧。





％v_min0228
【柳之濑凑】
「同性恋吗……这个说不定有可能。因为他的脸非常漂亮，好像确实会惹得那些人喜欢呢。明明如此，性格上还是很有男子气概的。哎呀，有点担心他会不会变成基佬了」
^chara01,file4:1_,file5:03





　总觉得被强加上了奇怪的嫌疑！没有没有，这个没有啊！虽然之前被男人搭讪了，不过我对他是没有恋爱感觉的！





　顺便一提，我觉得喜欢有男子气概的人应该会更中意「The·肌肉男！」或者「The·纯爷们！」之类的体型吧。我完全没肌肉，所以不行的。





　哎呀……不过我以前好像就是这种体型啊？从外表上明明看不出任何有男人味的特征，凑到底是因为什么才会觉得大藏游星有男子气概呢。











％v_lun0279
【樱小路露娜】
「关于财界名门，大藏家的情况，我也略有耳闻。虽然没有亲眼见过，但我听说这个叫游星的男孩子是个像女孩一样纤细瘦弱的家伙啊」
^chara02,file5:01





　于是我的心事就被露娜大人这样说出来了。虽然很丢脸，不过连本人都不打算否定，露娜大人说得没错。





％v_min0229
【柳之濑凑】
「嗯——他的胳膊确实很细呢。如果打起架来绝对会是我赢……或者说，我们连架都没有打过。他说不定是个缺少『愤怒』这种感情的人呢」
^chara01,file4:0_,file5:00











％v_lun0280
【樱小路露娜】
「是越被踩就越卑躬屈膝的类型吗」
^chara02,file5:02





％v_min0230
【柳之濑凑】
「但就是这样的人哦？」
^chara01,file5:14





　一贯按平常的风格说话的凑，突然抬高了声调。那只紧握成拳头的手也有些发红。





％v_min0231
【柳之濑凑】
「如果他在我有危险时会充满热心的话你怎么看？在那些成年人都聚在一起束手无策时，只有他一人咬紧牙关冲到我身边的话你怎么看？」
^chara01,file5:00





％v_lun0281
【樱小路露娜】
「哦？比如说呢？」
^chara02,file4:0_,file5:07





％v_min0232
【柳之濑凑】
「我从树上掉下来了。虽然现在看起来并不算什么了不起的事，对当时的我来说，那可是一棵很大很大的树哦」
^chara01,file4:0_





％v_min0233
【柳之濑凑】
「我爬到树上，结果脚下一滑摔了下去。记得当时自己虽然伸手想要抓住面前的树枝，但是完全够不到」
^chara01,file4:1_,file5:02





　呃，这事……我记得。虽然我对以前的事不像凑记得那么清楚，但这可是件大事，所以现在还能清晰地回想起当时的情景。
^se01,file:SE134





^sentence,fade:cut
^chara01,file5:07





^sentence,wait:click:250
^chara01,motion:桴偔,speed:200





^sentence,wait:click:250
^chara01,motion:桴偔,speed:200





％v_min0234
【柳之濑凑】
「然后，就那样一个倒栽葱掉下来了！不知为什么，周围的大藏家的佣人谁都没有动」
^chara01,motion:桴偔,speed:200





％v_lun0282
【樱小路露娜】
「这算什么嘛，他们不是为了保护凑而呆在那里的吗？大藏家的佣人真没用。好，我会替你严厉地教训他们的。朝日，你本来是大藏家的佣人吧」
^chara02,file4:2_,file5:05





^sentence,fade:cut
^chara01,file5:04
^se01,file:SE104





^sentence,wait:click:100
^chara01,x:790,time:100





^sentence,wait:click:200
^chara01,x:890,time:100





^sentence,wait:click:100
^chara01,x:840,time:100





^sentence,wait:click:100
^chara01,x:890,time:100





^sentence,wait:click:100
^chara01,x:840,time:100





％v_min0235
【柳之濑凑】
「但是小游把那些动弹不得的佣人甩在后面，比在场的任何人都要快地跑过来了！跑得超级快！啊，用比平时快好几倍好几倍好几倍的速度跑过来了！」
^chara01,x:890,time:100





％v_lun0283
【樱小路露娜】
「什么，真的吗？不是挺能干嘛，干得漂亮大藏游星」
^chara02,file5:04





^sentence,fade:cut
^chara01,file4:0_,file5:05





^sentence,wait:click:150
^chara01,x:940,time:100
^se01,file:SE017





^sentence,wait:click:300
^chara01,x:690,ay:100,time:200





^sentence,wait:click:250
^chara01,x:940,ay:0,time:200
^se01,file:SE017





％v_min0236
【柳之濑凑】
「然后在千钧一发之际滑垒！顺着地面沙沙地滑了过来！稳稳地接住了从几米高的地方掉下来的我！」
^chara01,x:690,ay:100,time:200





％v_lun0284
【樱小路露娜】
「什么，稳稳接住？一般来说胳膊会骨折的吧。干得漂亮，大藏游星！」
^chara02,file4:0_,file5:07





　不，我不是接住了凑，恐怕只是凑把过去的记忆修饰美化过了而已。我只是滑过去然后垫在她的身下，不过确实没有骨折。
^se01,file:none





％v_lun0285
【樱小路露娜】
「很厉害啊，这不是很爷们嘛。让我刮目相看啊大藏游星。如果是这样的话，就连对那方面感情不太了解的我，也能理解凑为什么会喜欢上他了」
^chara02,file5:04





^sentence,fade:cut
^chara01,file5:04





^sentence,wait:click:200
^chara01,motion:桴偔,speed:200





％v_min0237
【柳之濑凑】
「对吧？啊哈哈——」
^chara01,x:890,ay:0,time:200





　哈哈，好难为情……那时，身体不自觉地就动起来了。





％v_lun0286
【樱小路露娜】
「呼呼，朝日听到大藏游星的活跃之后好像也有些兴奋了呢。脸红红的」
^chara02,file4:2_,file5:00





％v_min0238
【柳之濑凑】
「朝日是他的表亲，所以不可以喜欢上他哦？」
^chara01,file4:1_,file5:05





％v_lun0287
【樱小路露娜】
「什么，朝日是大藏家的亲戚吗？怪不得感觉你家教良好呢。不过你会去服侍里想奈的原因，应该是家庭的问题吧，我就不多问了」
^chara02,file4:0_,file5:07





％v_lun0288
【樱小路露娜】
「原来如此，亲戚……对了，既然凑希望进入服装设计界，大藏游星应该也对这个行业感兴趣吧？真想见见他呢」
^chara02,file5:02





　现在就在您的面前。





％v_min0239
【柳之濑凑】
「露娜也不可以喜欢上他哦？想见的话，等我告白之后再说吧」
^chara01,file5:03





％v_min0240
【柳之濑凑】
「然后，小游救了从树上掉下来的我，直到最后都在和我说话……那时我已经失去意识了，迷迷糊糊中就晕了过去」
^chara01,file5:04





^sentence,fade:rule:500:wipe_08:$00
^message,show:false
^bg02,file:bg/BG_wh
^chara01,file0:none
^chara02,file0:none
^music01,file:none





％v_lun0289
【樱小路露娜】
「简直就像是电影里的场景啊。大藏游星说了什么？」
^sentence,fade:rule:500:wipe_08:$00
^message,show:true
^bg02,file:ev/MIN02B,imgfilter:sepia
^music01,file:BGM40





^message,show:false





％v_min0241
【柳之濑凑】
「啊哈哈，这个记不住了……对了！下次见面的话，也问问看那时他说了什么吧。我只记得他一直在叫我的名字」
^message,show:true
^bg02,file:ev/MIN02A,imgfilter:sepia





　虽然一想起来就难为情，但我当时一直在说「我会一直陪伴在凑身边的」。那时因为凑闭上双眼吓了我一跳，很害怕她会死掉，真的差点哭出来……当时真玩命啊。





^sentence,fade:rule:300:wipe_07:$00
^message,show:false
^bg02,file:bg/BG_wh





％v_min0242
【柳之濑凑】
「然后呢？接下来睁开双眼的时候，我已经躺在床上了。小游一副担心的样子盯着我的脸」
^sentence,fade:rule:300:wipe_07:$00
^message,show:false
^bg02,file:bg/BG30a,imgfilter:sepia
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:1_,file5:00,show:false





％v_lun0290
【樱小路露娜】
「这就是与救了自己的王子殿下感人的再会啊。想必一定是非常美好的情景呢」
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:2_,file5:00,show:false





％v_min0243
【柳之濑凑】
「呜喵。看到小游的脸之后，我一边说『我本来打算落地的，你不要多管闲事啦』一边去扯他的脸颊」
^chara01,file4:0_,file5:04





％v_lun0291
【樱小路露娜】
「看你都干了些什么啊，快向大藏游星道歉」
^chara02,file5:05





　不，我一点都不介意，所以不道歉也没关系的。





^sentence,fade:rule:300:wipe_06:$00
^message,show:false
^bg02,file:bg/BG_wh





％v_min0244
【柳之濑凑】
「唔，下次见面时会道歉的」
^sentence,fade:rule:300:wipe_06:$00
^message,show:false
^bg02,file:none
^chara01,file5:00,show:true
^chara02,show:true





　被道歉了。我并不在意啊，明明没关系的。





％v_min0245
【柳之濑凑】
「那时候的我，真心把自己当成一个男孩子，所以才没注意到」





％v_min0246
【柳之濑凑】
「不过，自从对小游的事产生自觉之后，在那之前不断累积起来的会让我喜欢上他的原因，一下子全都涌了上来，让我揪心不已」
^chara01,file4:1_





％v_min0247
【柳之濑凑】
「整整一年哦？都是连平时说着对恋爱不感兴趣的露娜也能理解的事哦？许许多多这样的回忆同时转化成了恋爱感情，使得我无法自拔了」
^chara01,file5:01





％v_lun0292
【樱小路露娜】
「嗯——是啊，说不定我也有类似的经验呢。一旦点燃了导火线，对某个特定对象迄今为止积累起来的琐碎的怨念全都集中在一起膨胀起来，瞬间就让我变得极端讨厌那个人了」
^chara02,file5:02





　露娜大人，请不要把凑珍贵的感情和那种负面感情相提并论……





％v_min0248
【柳之濑凑】
「真是的，刚发现自己喜欢上小游的那几天，一直沉醉在恋慕之情中，心跳不已到每天都失眠呢。正因为是这样的初恋，所以到现在也无法放下，完全不能抑制自己的心情啊」
^chara01,file4:0_,file5:03





％v_lun0293
【樱小路露娜】
「作为听众的我都觉得难为情啊。你看，像朝日这样的脸都已经红到耳根了」
^chara02,file5:09





　是的。因为从刚刚开始就一直接受着如此热烈的告白，我真的很难为情。











％v_min0249
【柳之濑凑】
「呜呜，我的心中也是激情澎湃，几乎想要叫出来了。可以大声叫吗？」
^chara01,file5:04





％v_lun0294
【樱小路露娜】
「如果你想被倒吊起来冷静一下头脑的话，就叫吧」
^chara02,file5:08





^sentence,fade:cut
^chara01,file4:1_,file5:07





　因为露娜大人的语气是认真的，凑拼命地不停摇头。露娜大人就是会这么做的人。
^chara01,motion:傇傞傇傞塱媣,speed:200





^chara01,motion:0





％v_lun0295
【樱小路露娜】
「不过，这个，让我相当愉快呢。这还是我第一次和别人谈论恋爱话题」
^chara02,file5:00
^music01,file:BGM12





％v_min0250
【柳之濑凑】
「诶？」
^chara01,file4:0_





％v_lun0296
【樱小路露娜】
「别露出一副惊讶的表情。我真的是第一次聊恋爱的事啊。你看，在这之前虽然听说过凑有个喜欢的人，但那个原因和你的感情就没有具体听过了」
^chara02,file4:0_





％v_min0251
【柳之濑凑】
「不，我不是因为这一点感到惊讶……露娜觉得很愉快？连我自己都觉得自己过于自说自话，而且还越说越来劲，正想对你道歉呢」
^chara01,file5:03





％v_min0251a
【柳之濑凑】
「话说，露娜不是说过对恋爱不感兴趣吗？」
^chara01,file5:00





％v_lun0297a
【樱小路露娜】
「与其这么说，不如说是我对自己的恋爱不感兴趣。如果是朋友的恋爱，就多少有些兴趣了」
^chara02,file4:0_,file5:01











％v_lun0298
【樱小路露娜】
「这不是一场相当不错的恋爱吗，凑」
^chara02,file5:04





％v_min0252
【柳之濑凑】
「嗯嗯……因为没想到露娜会对我说这种话，所以好开心啊。啊哈哈」
^chara01,file5:04





　啊，总觉得气氛很有女孩子的风格呢。虽然露娜大人的生活方式像仙人般不食人间烟火，但像这样笑起来的话，就让人感觉还是个平凡的妙龄少女。





　虽说原本的样子也不错，不过露娜大人笑起来真的很可爱啊。





％v_min0253
【柳之濑凑】
「对了朝日呢？朝日没有喜欢的人吗？」
^chara01,file5:00




％v_asa0363
【小仓朝日】
「您问我吗？」
^chara03,file5:01





％v_min0254
【柳之濑凑】
「觉得只有我一个人说自己喜欢的人也很无聊嘛。露娜也说过到现在为止还没有喜欢的人，那么剩下的（还没说自己恋爱经历的）不就只有朝日了吗？」
^chara01,file4:1_,file5:04





　是还想再稍微延续一下有关恋爱的话题吗，凑把话题转向了我。但是，嗯。




％v_asa0364
【小仓朝日】
「非常抱歉。到现在为止，不像凑大人那样，我还没有遇到过给我的感觉能明确地称之为恋爱的人」
^chara03,file5:03





％v_min0255
【柳之濑凑】
「是吗。虽然我还挺想见见朝日喜欢的人呢」
^chara01,file4:0_,file5:00





％v_lun0299
【樱小路露娜】
「这个人我也想见见。如果在这三年里找到了喜欢的人，希望你能告诉我，不要隐瞒。我允许你自由地去恋爱，在时间上也会为你提供方便的」
^chara02,file5:00




％v_asa0365
【小仓朝日】
「是，非常感谢您。不过，在学校读书期间，我会努力不让自己为服装设计以外的事而分心」
^chara03,file5:06





％v_lun0300
【樱小路露娜】
「太认真了。不过我也很喜欢你的这一点」
^chara02,file2:M_,file4:2_,file5:04





　是因为正对恋爱话题津津乐道吗，今天的露娜大人特别温柔。她非常轻柔地拍了拍我的胳膊。





％v_min0256
【柳之濑凑】
「嗯？」
^chara01,file5:07




％v_asa0366
【小仓朝日】
「凑大人？怎么了？」
^chara03,file5:01





％v_min0257
【柳之濑凑】
「哎呀，怎么回事呢。现在，看着露娜和朝日的样子，心里好像微妙地有点不舒服」
^chara01,file4:1_,file5:03




％v_asa0367
【小仓朝日】
「这、这是怎么回事呢？」
^chara02,file5:02
^chara03,file5:04





　嫉妒……应该不会吧？虽说样子有些相似，现在的我是朝日，肯定是会被当成与露娜大人性别相同的人啊。





％v_min0258
【柳之濑凑】
「但是不可思议，心中的妒火就是在熊熊燃烧啊……」
^chara01,file5:05
^se01,file:SE759





％v_lun0301
【樱小路露娜】
「虽然不知道是怎么回事，如果话题已经告一段落的话，我想接着开始画设计图了。红茶也凉了，休息的时间已经够长了」
^chara02,file2:S_,file5:01




％v_asa0368
【小仓朝日】
「凑大人，我们差不多也该回到尤希尔大人和瑞穗大人那里去了吧？」
^chara03,file5:08





％v_min0259
【柳之濑凑】
「嗯——是怎么回事呢。嗯——到底是怎么回事呢」
^chara01,file4:0_,file5:06





　凑把手臂环抱在胸前烦恼着。虽然不太明白具体原因，不过这与对我的感情一定是两回事……大概吧。
^se01,file:none





％v_lun0302
【樱小路露娜】
「然后，你们两个还是为明天做好准备，至少去确认一下行李比较好哦」
^chara02,file4:0_,file5:00





％v_min0260
【柳之濑凑】
「啊，我正想问这件事。明天就是开学典礼了，稍微有点紧张呢。露娜你都不紧张吗？」
^chara01,file5:04





％v_lun0303
【樱小路露娜】
「一点也不」
^chara02,file5:01





^message,show:false
^music01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞ー廲,rep0:bg/EC01






^sentence,fade:catch
^bg01,file:none
^bg04,file:none
^chara01,file0:none
^chara02,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
