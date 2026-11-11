@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"将全世界都送给她","12月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG20b","ユルシュール"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset



































































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲





^music01,file:BGM54,vol:20





　巨大的欢呼声此起彼伏。
^se02,file:SE204,vol:50











　是我们前面登场的人，露娜大人的服装获得了雷鸣般的掌声，沐浴着众人的喝彩，感动不已。





　我和尤希在舞台的一旁握着手，聆听着那个声音。





　在途中忽然注意到了一件事，让后面的队伍听到对话不太妙吧，虽然想到了但为时已晚，现在我们的声音不是无法传达到了吗。





　——那个，尤希。
^se02,$fadeout_long











％v_ufj4244
【尤希尔】
「什么事？」





　露娜大人她们果然好厉害呢。





％v_ufj4245
【尤希尔】
「是啊。虽说这个结果我也很清楚，因为她是我的对手」





　能赢吗？





％v_ufj4246
【尤希尔】
「会怎样呢？我也不知道能不能赢」





％v_ufj4247
【尤希尔】
「与其这么说……实际上，胜负什么的都无所谓了」





　诶？





％v_ufj4248
【尤希尔】
「因为她也讨厌输，不管结果如何，我们都会互相赌气，说不定会从唯心论发展到互相抬杠的地步」





　也是啊。





％v_ufj4249
【尤希尔】
「请不要笑我，不过，在这一点上，我信心十足」





　是什么呢，可以告诉我吗？






^se02,file:SE204,vol:50





　在我询问的瞬间，又再次掀起了波涛般的掌声。





　刚好是瑞穗大人退场的时候，观众直到最后一刻都毫不吝啬地为今天最优秀的服装献上了最真挚的感动。





　直到声音停下来为止，尤希一直等待着默不作声，是因为她觉得声音无法传到我这边吧。






^se02,$fadeout_long





　不久，我们清楚地看到瑞穗大人从舞台上退了下来。





　轮到我们了，互相用力握了握手，之后立刻在一瞬间分开了。





％v_ufj4250
【尤希尔】
「游星，我去了」





　尤希迈出了第一步。啪嗒，鞋子发出了清脆的响声。
^bg01,file:bg/BG20b





％v_ufj4251
【尤希尔】
「从现在开始，我——」
^sentence,fade:rule:1000:wipe_08:$00
^bg02,file:bg/BG_wh





　掌声现在消失了。从她迈出第一步起，尤希的声音传入了我的耳中。





％v_ufj4252
【尤希尔】
「——会比谁都绚丽多彩」





^sentence,fade:rule:900:wipe_08:$00
^message,show:false
^bg02,file:none
^bg01,scalex:800,scaley:800,rotz:-90,time:3000,move:outquart
^bg03,file:bg/BG_wh,alpha:0





^sentence,wait:click:2000
^bg03,time:1200,alpha:$FF,blend:add






^sentence,fade:cut,wait:click:100
^bg02,file:ev/UFJ09A,show:false,x:1600,y:-360,scalex:300,scaley:300
^music01,vol:100





^sentence,wait:click:600
^bg02,show:true,x:640,y:360,scalex:200,scaley:200,time:500,move:inoutquart
^bg03,file:ev/UFJ09A,show:false,x:-1280,y:1440,scalex:400,scaley:400,blend:normal





^sentence,wait:click:600
^bg03,show:true,x:700,y:720,scalex:200,scaley:200,time:500,move:inoutquart
^bg02,x:-1280,y:-360,scalex:400,scaley:400,time:0
^bg01,file:ev/UFJ09A,x:640,y:360,scalex:100,scaley:100,rotx:0,roty:0,rotz:0,time:0
^bg04,file:bg/BG_wh,alpha:00





^sentence,wait:click:2000
^bg03,file:none
^bg02,x:640,y:360,scalex:200,scaley:200,time:500,move:inoutquart
^bg04,time:1500,alpha:$FF,blend:add





^bg02,file:bg/BG_wh
^bg04,file:none





^sentence,fade:rule:1000:wipe_08:$00
^bg02,file:none












　瞬间一片空白。





　大家的目光都聚集到了新的感动之上，需要一点时间让视觉将情报传递给大脑，然后再去理解。





　喂喂这是什么情况？明明觉得前一件的服装已经完美无瑕了，但现在这件服装也毫不逊色啊！






^se01,file:攺庤・庤攺巕_1,vol:200





　啪，最早的掌声响了起来。
^se01,file:none






^se01,file:攺庤・彮恖悢～寉偄_1,vol:200





　接着，啪啪的掌声不断响起，不久之后，声音如同猛烈的飓风般此起彼伏。







^se01,file:SE204





　最后，众多的掌声汇聚在一起，形成了巨大的风暴，会场中刮起了怒涛般的掌声和欢呼声。






^sentence,wait:click:500
^bg01,x:0,y:0,scalex:200,scaley:200,time:500,move:inoutquart





^bg01,x:640,y:360,scalex:100,scaley:100,time:500,move:outquart





　尤希稍稍错开了一下时间，迈步走了上去，并非是在等待那个声音。





　只是，不知道是否由于第一步慢了的原因，她的步调非常快，如同耀武扬威般前进着。





　这非常适合她，光明正大地走着，无所畏惧，笔直前进。





　洋溢着自信的步伐，如同平常时的她让大家看到的拥有高贵荣耀的贵族的身姿，不带任何一点只让我看的撒娇恋人的模样。
^bg01,file:bg/BG20b





　会场上的欢呼声经久不息。这和我想象的不同，与瑞穗大人登场时相比毫不逊色。





　虽然可能单纯是因为服装非常惊艳，加上稳健的步伐，还有那奇迹般的风格！小小的脸庞！以及谁都会被那闪耀所迷住的美丽金发！





　说不定是借由那个冲击力从而打破了不利的局面。面对尤希的美，不管男女老少，都被迷住了。





　看这个形势说不定能夺得最优秀奖……不，还不是高兴的时候！





　视野的前端出现的是我熟知的小小的身姿。而在舞台的前端，哥哥正坐在比任何人都能看得更清楚的地方。
^bg02,file:bg/BG17g,y:540,scalex:100,scaley:100





　他即使鼓了掌，也没有发出声音，用冷静的目光看着尤希。





　那个哥哥是不会把票投给尤希的，要颠覆这个不利条件，果然还需要再推一下。





　为了达成这个目的，我祈祷着有谁能注意到我设置的机关。现在，那个机关仍被当作装饰品看待。





　需要一个人告诉会场中的大家那个机关，这个人必须容易感动嗓门大，还得知识渊博，而且不能只有他一个人。




^sentence,fade:rule:300:wipe_02:$00
^message,show:false
^bg02,file:none
^bg01,file:bg/BG_wh





　但是每个人的时间本来就不长，尤希已经站到了舞台的最前端了。
^sentence,fade:rule:300:wipe_02:$00
^bg01,file:bg/BG20b,y:360





　已经到了？我有点着急了，是因为走得太快的原因吗，到达舞台前也太快了一点。





　这样时间就多出来了，尤希应该准确把握好时间的吧，多余的时间要用来摆姿势。她在舞台的最前端突然露出脚，然后——
^bg01,file:ev/UFJ09A




％v_asa4135
【小仓朝日】
「啊」






^sentence,fade:overlap:1000
^message,show:false
^bg01,file:ev/UFJ09B
^se01,file:懌壒・僴僀僸ー儖02_1,vol:200





　——啪的一声。





　左脚脚后跟狠狠地踩在了舞台的最前端。





　位置真够悬的，再向前一步就要掉下去……不如说鞋子除了脚后跟以外，其余部分都悬在半空中。





　尤希如同昨天跟我说的一样，比其他任何模特迈出的最后一步都要靠前。
^se01,file:none





　那一刻，不知道是不是由于尤希用力踩出那一步的冲击的原因，从衣服上掉下的装饰品向舞台下面飘了下去。





　就在哥哥的座位附近，在能够清楚看清舞台的席位上，哥哥的头动了下。





　哥哥把目光投向地板，之后以惊人的速度把头转向了舞台，尤希就站在那里。





　我从舞台侧面是不太可能看到他的脸的，但不可思议的是，总觉得哥哥的嘴动了动。





「Edelweiss？」





　不知道是不是传染给了隔壁的人，舞台前排的人互相开始窃窃私语。「雪绒花？」





　最前排说出的词语开始持续发酵，知道那个花名的人们都看起了小册子。





　学校准备的小册子，上面写着模特的姓名和作品的主题。尤希的服装主题是「我美丽的祖国」。





　装饰在衣服上的「龙胆」，高贵的金发，以及「雪绒花」，把这些都联系到一起之时，是的，所有人都意识到了。





「啊啊，原来她是瑞士人啊」。





　接着，在他们眼中隐约感到美丽的服装，在理解了其中玄妙的瞬间——
^bg02,file:bg/BG17g,show:false,x:1280,scalex:200,scaley:200






^sentence,fade:rule:500:wipe_01:$00,wait:click:1000
^bg02,file:bg/BG17g,show:true,x:0,time:1000,move:inoutquart
^se01,file:SE204





　再次掀起了鼓掌的狂潮。
^bg02,x:640,scalex:100,scaley:100,time:500





　以前，北斗曾说过。「如果要把故乡当做主题的话，就要简单明了到连我们日本人都能一眼看出来的程度」。





　就知名度而言，这个花是具有压倒性的。那个国家的国花，给人以在群山之中美丽绽放的高贵洁白之花的印象。





　把代表纯洁的花装饰在身体上的尤希，缓缓转过身来。损失掉的时间，想必想用加快返回的步伐来弥补吧。
^se01,$fadeout_long





　但是在最后，尤希做了一个很不得了的举动。





　不，对观众而言是一种服务，尤希所做的不得了的举动是对我而言的。






^sentence,fade:rule:500:wipe_09:$00
^bg01,file:ev/UFJ09C
^bg02,file:none





　把那个只让我看到的美丽微笑和秋波一起送给了会场的所有人。






^se01,file:SE204





　作为恋人的我可以保证。穿着那个服装的尤希，在这巨大的喝彩之中让他们看到那种笑容的话，不管是什么样的男人都会被俘虏的。






　好不甘心，所以想拥抱她。回到这里之后，要毫不犹豫地抱住独占她。






^sentence,fade:rule:500:wipe_08:$00
^bg02,file:bg/BG17g





　如同天使一般的我的恋人，没有继续在会场中散播她那小恶魔般的魅力，最后用凛然的步伐结束了这股狂潮。











^message,show:false
^music01,file:none
^se01,$fadeout_long






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,blend:normal,rep0:bg/EC01






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
