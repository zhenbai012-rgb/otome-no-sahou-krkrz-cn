@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"那一天，尤希尔举起了庆祝的酒杯","8月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG31c","嶗彫楬ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset






































































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG31c
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:3_,file4:0_,file5:04,x:$c_left
^chara02,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:0_,file5:04,x:$c_right
















％v_min3186
【柳之濑凑】
「呀，很久没回去了，发现老家也不错啊。虽然坐新干线要两个半小时才能到，不过才半年没回去我就如此受欢迎了！」
^music01,file:BGM13

^sentence,fade:cut
^chara01,file5:00


％v_min3187
【柳之濑凑】
「给，这是我带的特产，超好吃的年轮蛋糕！以至于受欢迎到如果我不排队也买不到的程度！」
^chara01,motion:桴偔,speed:200





％v_miz3195
【花之宫瑞穗】
「我也带来了特产，故乡著名的糕点阿闍梨饼，买了很多，大家一起吃吧」
^chara02,file4:1_

^sentence,fade:cut
^chara01,file5:08


％v_min3188
【柳之濑凑】
「嘿呀哈！我可是以『当大家还在客客气气的时候，就一个人到处扫荡别人的特产』而在当地赫赫有名的女子哦！」
^chara01,motion:傇傞傇傞塱媣,speed:200








^chara01,motion:0



％v_ufj3244
【尤希尔】
「呃。旅行回来的人也能很不客气地吃的吗？你们两位的故乡也离得很近的吧？」
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:1_,file5:03,x:1140,pri:570
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:01,x:140,pri:580

^sentence,fade:cut
^chara01,file5:00
^chara02,file5:00

％v_min3189
【柳之濑凑】
「瑞士的特产呢？」
^chara01,x:465,time:300
^chara02,x:815,time:300



％v_ufj3245
【尤希尔】
「没有。我没回去」
^chara03,file5:01












％v_lun3518
【樱小路露娜】
「山丘民族在湖畔居住，从这一点上来说滋贺县和瑞士也挺相似的。把尤希也带过去多好呀」
^chara04,file5:02





％v_ufj3246
【尤希尔】
「虽然我很想去滋贺县，但是好像有人说了很不愉快的话呢。你是话中有话吧？」
^chara03,file5:05




％v_lun3519
【樱小路露娜】
「没有。我只是单纯地想说，山丘部是大雪地带，海拔很高。顺便说一下，没有海岸线这一点也是一样的」
^chara04,file5:00





％v_lun3520
【樱小路露娜】
「对尤希来说，海产品一定很少见吧，把我的章鱼给你吧，想吃多少就吃多少」
^chara04,file4:0_,file5:04





％v_ufj3247
【尤希尔】
「我是不吃章鱼的，你知道的吧？那次让我吃了章鱼烧，之后一声惨叫」
^chara03,file5:02





％v_lun3521
【樱小路露娜】
「啊，对不起，完全忘记了。在此诚恳地道歉希～尔」
^chara04,file4:2_,file5:09






【尤希尔】
「…………」
^chara03,file4:1_,file5:05,show:true



　尤希尔大人无言地瞪着露娜大人，但是被瞪的一方却一脸坦然的样子，嘎吱嘎吱地吃着瑞穗大人带来的特产中的一种腌菜。
^chara04,file5:00
^se01,file:SE259






％v_ufj3248
【尤希尔】
「上次还对朝日撒娇呢，现在倒是很自大的说」

^sentence,fade:cut
^chara04,file0:none



　嘎嘣一声，发出很大的响声，一根腌菜被露娜大人咬断了。
^se01,file:SE041


　然后露娜大人快速回过头，瞪了站在后面的我一眼。我当然没有对尤希尔大人说过什么，只能不停地摇头。
^chara01,file4:1_,file5:02
^chara02,file5:02
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:05






％v_miz3196
【花之宫瑞穗】
「诶，尤希刚才说什么了？好像是耐人寻味的话题呢」
^chara02,file5:07





％v_lun3522
【樱小路露娜】
「你还是别问比较好。只是毫无事实依据的诽谤中伤冒渎而已。真让人来气，要是打官司的话可别小看我的财力」
^chara04,file5:02





％v_ufj3249
【尤希尔】
「瑞穗应该会明白的吧？露娜就像小时候那样，对朝日撒娇了的说」
^chara03,file5:09






％v_lun3523
【樱小路露娜】
「朝日，现在立刻把那个女人的嘴堵上。别再让那个人说极其地道的日语了。这是命令」
^chara04,file5:05,show:true
^se01,file:none




％v_asa2630
【小仓朝日】
「但是，正在用餐的过程中把嘴堵上未免有点……」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:04,show:false





％v_lun3524
【樱小路露娜】
「朝日，尤希吃饭的事和我的尊严对你来说哪个更重要。这样下去就会有失樱小路家的体面，快点照我说的做」
^chara04,file5:08



％v_asa2631
【小仓朝日】
「这个……」
^chara07,file5:12





％v_lun3525
【樱小路露娜】
「朝日不听我的请求吗？」
^chara04,file4:0_




％v_miz3197
【花之宫瑞穗】
「啊，真的。和平时不一样，变成了请求的口吻了」
^chara02,file4:0_,file5:04




％v_ufj3250
【尤希尔】
「没错的说吧？」
^chara01,file4:0_
^chara03,file5:00





^sentence,fade:cut
^chara04,file4:2_,file5:05
^se01,file:SE310




　反复捉弄之下，露娜大人终于忍耐不下去了，发出很大的声音从座位上站了起来。
^chara04,motion:桴偔,speed:200






％v_lun3526
【樱小路露娜】
「我喜欢欺负别人，但是不喜欢被别人欺负」

^sentence,fade:cut
^chara01,file5:08


％v_min3190
【柳之濑凑】
「真是很傲慢呢！」
^chara01,motion:忋偪傚偄,speed:200
^se01,file:none





％v_lun3527
【樱小路露娜】
「今天已经不能再忍受坐在这里了。朝日，把饭拿到我房间来」
^chara04,file4:0_,file5:01



％v_asa2632
【小仓朝日】
「诶？好的……啊，但是」
^chara07,file5:04





％v_lun3528
【樱小路露娜】
「朝日……」
^chara04,file5:08




％v_asa2633
【小仓朝日】
「啊，好的。我明白了」
^chara07,file5:01





　露娜大人撒娇似的眼神让我无法再坚持，只好同意了她这略显失礼的要求。





％v_lun3529
【樱小路露娜】
「不好意思我失礼了。你们要吸取教训，以后别再说出和今天相同的话题。山吹老师也说了不能欺负人。那是为了我，也是为了你们，甚至是为了全人类。知道吗？」
^chara04,file4:0_,file5:01





％v_ufj3251
【尤希尔】
「露娜只要别再揶揄我就没事的说，我也不是可以随便欺负的」
^chara03,file5:05






％v_lun3530
【樱小路露娜】
「好吧，今后我会注意的。再见」
^chara04,file4:2_,file5:02










　露娜大人一甩手站了起来，走出了餐厅。
^chara04,file0:none
^se01,file:SE108






％v_ufj3252
【尤希尔】
「对露娜二连胜的说……」
^chara03,file5:14
^se02,file:SE153





　露娜大人消失之后，尤希尔大人感动得浑身发抖。我想我可以理解她以前是多么得不甘心。
^se01,file:none

^sentence,fade:cut
^chara01,file5:03

^chara01,x:240,time:300
^chara02,x:$center,time:300
^chara03,x:1040,time:300

％v_min3191
【柳之濑凑】
「但是滋贺和瑞士都没有海岸线的事实无法动摇啊！」
^se02,file:none


％v_ufj3253
【尤希尔】
「不要在意那些细节的说」
^chara03,file5:00





％v_min3192
【柳之濑凑】
「细节吗？」
^chara01,file4:2_





％v_ufj3254
【尤希尔】
「露娜变得坦率了，这就是进步的说。她的可爱又回来了不是吗」
^chara03,file5:09





％v_miz3198
【花之宫瑞穗】
「真的呢，直率的露娜非常可爱，想和朝日放在一起疼爱呢」
^chara02,file4:2_





％v_min3193
【柳之濑凑】
「现在光吐露心声就算坦率了，小时候的露娜要更坦率一些吧？」
^chara01,file5:01





％v_ufj3255
【尤希尔】
「而且眼睛闪闪发光呢」
^chara03,file5:00





％v_miz3199
【花之宫瑞穗】
「表情也基本上是笑容。如果握住她的手，她就会用力回握，无论去哪里都是用跑的」
^chara02,file5:00





　眼睛闪闪发光，手握在一起，满脸笑容地奔跑着的露娜大人……如果真有那种孩子，不光是瑞穗大人，连我也会变得想要疼爱她。





　但是现在的露娜大人，平时和人偶也差不了多少啊。





％v_asa2634
【小仓朝日】
「那个，是什么让天真烂漫的露娜大人变得不太愿意显露表情呢——」














％v_lun3531
【樱小路露娜】
「送餐太慢了」
^face,file:ルナ/LUN_F_3_0_08

^sentence,fade:cut
^bg02,file:bg/BG31c,x:1920,time:0
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:0_,file5:08,x:1920,time:0

^sentence,wait:click:300
^bg01,x:-640,time:300
^bg02,x:640,time:300
^chara01,x:-890,time:300
^chara02,x:-640,time:300
^chara03,x:-390,time:300
^chara04,x:640,time:300

　要是早点问就好了，露娜大人又回来了。
^effect,motion:墶徴寕
^se01,file:SE135

％v_lun3532
【樱小路露娜】
「算了，我自己拿。让你端个饭，又要被人说我撒娇了，真是让人头疼啊」
^chara04,file5:01

％v_asa2635
【小仓朝日】
「好的，对不起。露娜大人拿不上的就让我来拿」
^chara07,file5:03


％v_lun3533
【樱小路露娜】
「知道了，所以我没有向你撒娇吧」
^chara04,file4:2_,file5:05




％v_asa2636
【小仓朝日】
「是的。我很理解，露娜大人」
^chara07,file5:06




％v_lun3534
【樱小路露娜】
「很好」
^chara04,file5:00
^se01,file:none



^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh,x:640,time:0
^bg02,file:none
^chara01,file0:none,x:640,time:0
^chara02,file0:none,x:640,time:0
^chara03,file0:none,x:640,time:0
^chara04,show:false





^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG08c
^chara04,file4:0_,file5:02,show:true





　之后在房间里只有我们两个人，但是露娜大人还是变成和平时一样冷淡了。





　中午那个令人安心的露娜大人也挺好的，但我果然还是看到那个略显自大的露娜大人才能放下心来，因为已经在一起生活了半年了。





　啊，忽然发现我已经当了半年女仆了……而且还没有回去的想法，今年要一直当女仆吗。






^message,show:false
^music01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,rep0:bg/EC02






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
