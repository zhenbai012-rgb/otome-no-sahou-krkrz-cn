@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"月之夜的恋人们","尾声"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG04a","嶗彫楬ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂"
\if,ResultBtnInt[0]==1\then
	
	\scp,sys	\lk,0
	\sub,@@!Avg_Create





	^sentence,wait:click:2000





	\sub,@@!Avg_Free





	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end

^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲,wait:click:1500















\end











^include,allset







^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲






























































^bg01,file:bg/BG04a
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:1_,file5:09
^music01,file:BGM12











％v_min3361
【柳之濑凑】
「那个，小游」




％v_asa3531
【小仓朝日】
「什——么——」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:00,show:false





％v_min3362
【柳之濑凑】
「为啥小游还一直装扮成朝日呢？」
^chara02,file5:03




％v_asa3532
【小仓朝日】
「那个呢，是因为瑞穗大人还没有原谅我哦」
^chara07,file5:02





％v_min3363
【柳之濑凑】
「原来如此——那真是不容易啊」
^chara02,file4:0_,file5:08





　我正在做家务，在我的旁边，举止不雅的女孩仰卧着把薯条放进嘴里。




％v_asa3533
【小仓朝日】
「凑，你的举止很不雅……或者说，如果脚那边有男孩子在的话，不能摆出那种姿势哦」
^chara07,file5:04





％v_min3364
【柳之濑凑】
「因——为——最近我在想，就算不做女孩子也没关系吧——」
^chara02,file5:09





　她继续往嘴里扔薯条，可以听见牙齿咬碎薯条的声音。





％v_min3365
【柳之濑凑】
「但是呢，前段时间我看到一个很帅的男孩！在男子部，身高比我高整整10cm，虽然有着华丽的女孩子声线，但是气质非常好，很受欢迎呢」
^chara02,file5:04




％v_asa3534
【小仓朝日】
「啊，那个人好像已经有女朋友了哦，而且正在热恋中，他还经常带着手制的便当」
^chara07,file5:01

^sentence,fade:cut
^chara02,file4:1_,file5:09


％v_min3366
【柳之濑凑】
「啊！梦和希望都没有了！」
^chara02,motion:忋壓塱媣,speed:200

^chara02,motion:0

　凑终于从躺着的沙发上滚落。
^chara02,show:false
^se01,file:SE019





％v_min3367
【柳之濑凑】
「话说，男子部怎么样？已经习惯了吗？完全习惯了？」
^chara02,file4:0_,file5:00




％v_asa3535
【小仓朝日】
「完全习惯了哦。因为在现在这个班已经是第八个月了，也交到了男性朋友，虽然不能叫到家里来」
^chara07,file5:05





％v_min3368
【柳之濑凑】
「说的也是呢。话说你即使做男孩子，长相也很可爱吧？那方面如何？」
^chara02,file5:03




％v_asa3536
【小仓朝日】
「哪方面？没有那种事哦。再说我已经在学校里表示我有恋人」
^chara07,file5:04





％v_min3369
【柳之濑凑】
「但是朝日的事情没有说过吧？」
^chara02,file5:07




％v_asa3537
【小仓朝日】
「嗯，嘛，那个……接受不了的人还是挺多的」
^chara07,file5:01






^chara03,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:0_,file5:04,x:$c_right




％v_miz3318
【花之宫瑞穗】
「朝日！」
^se01,file:none





　刚刚说到男子部的事情，一个无法允许那个世界的人就进来了。我从学校一回来就换衣服、戴上假发，也是因为她对我说「保持这样就好」。
^chara02,x:390,time:0





％v_miz3319
【花之宫瑞穗】
「太好了朝日，偶尔也和我说说话──啊，凑……内衣露出来了」
^chara03,file4:1_





％v_min3370
【柳之濑凑】
「让你看哦，咔啪」
^chara02,file5:08,show:true





％v_miz3320
【花之宫瑞穗】
「啊，莫非你们两个正在谈话？在说些什么？」
^chara03,file4:0_,file5:00





　完全无视摆出性感姿势的凑，瑞穗大人在她刚才坐过的沙发上坐下。





％v_min3371
【柳之濑凑】
「我们在说『朝日的男子部的同学怎么样』」
^chara02,file5:00





％v_miz3321
【花之宫瑞穗】
「啊，朝日好可怜……被扔进那种地狱……不过在那边上学的不是朝日而是大藏游星同学，所以我的重要的朝日是安然无恙的，不要紧」
^chara03,file5:09



％v_asa3538
【小仓朝日】
「是的……嗯，没错，就是那种感觉」
^chara07,file5:05





％v_miz3322
【花之宫瑞穗】
「哈。教室里没有朝日果然很寂寞。虽然像这样回到公馆以后还能再见面，但我还是想回到那时候开心的每一天，呜呜」
^chara03,file5:03




％v_asa3539
【小仓朝日】
「如果您非常希望的话，我就偷偷换衣服过去玩。嘛，那个，服装系也有很多怪人，只要有禁止触摸的觉悟，应该就不会被孤立」
^chara07,file5:00





％v_miz3323
【花之宫瑞穗】
「你会来女子部吗？朝日，好温柔！我们果然是朋友呢」
^chara03,file5:04



　瑞穗大人跑过来握住我的手。我一直在想，碰到我没关系吗。
^chara03,file2:M_
^se01,file:SE108





％v_min3372
【柳之濑凑】
「但是瑞穗，我们最多只是朋友而已。那孩子最优先考虑的是恋人哦」
^chara02,file5:01





％v_miz3324
【花之宫瑞穗】
「啊，对了，露娜让我找到朝日之后叫她过去……说是想开会商议今年的服装制作」
^chara03,file5:00




％v_asa3540
【小仓朝日】
「啊，好的……在工作室吗，我马上过去」
^chara07,file5:06





％v_min3373
【柳之濑凑】
「闲着也是闲着，我也一起去吧」
^chara02,file5:08





％v_miz3325
【花之宫瑞穗】
「作为挚友我也要一起去」
^chara03,file4:1_,file5:04





　于是我们三人一起去露娜的工作室。







^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/bg_wh
^chara02,show:false
^chara03,show:false
^music01,file:none





^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG05a
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:02,x:$c_left
^chara04,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:04,x:$c_right











％v_ufj3394
【尤希尔】
「露娜竟然做男装……逃避决斗就意味着我不战而胜，可以的说吧？」
^music01,file:BGM13





％v_lun4968
【樱小路露娜】
「去年已经决斗过了吧，我的衣服被选中了不是吗」
^chara01,file5:00





％v_ufj3395
【尤希尔】
「不对，今年才是真正的决斗，早就已经预定了的说。可是你总是优先考虑朝日，却从不考虑我……你的恋爱总是这样的说！」
^chara04,file5:05











％v_lun4969
【樱小路露娜】
「你这句日语的顺序很奇怪，说得就好像我是双性恋一样，别这样」
^chara01,file5:08





％v_ufj3396
【尤希尔】
「我一直都在想你……对你来说我是过去的女人的说呢，好悲伤的说」
^chara04,file4:1_,file5:06





％v_lun4970
【樱小路露娜】
「是吗，说得那么暧昧，已经可以认为是故意了。好吧，我来抱你。卷起来」
^chara01,file5:09





％v_ufj3397
【尤希尔】
「呃，等……你干什么……啊，等等，我的心还没有准备好……啊，啊——！」
^chara01,x:890,y:1040,time:300,alpha:$00
^chara04,file5:18
^se01,file:SE135








％v_asa3541
【小仓朝日】
「我们来了……啊，打扰你们了吗」
^chara01,show:false,x:390,y:740,time:0,alpha:$FF
^chara04,motion:傇傞傇傞塱媣,speed:200

^chara04,motion:0


％v_lun4971
【樱小路露娜】
「没什么。因为尤希不停地重复着对我有意思似的发言，为了验证是不是开玩笑，我正在攻陷她的身体」
^chara01,file5:00,show:true
^chara04,file5:16




％v_ufj3398
【尤希尔】
「我、我不记得有那种发言……呜呜，我的初体验……」
^chara02,x:140,time:0
^chara03,x:1140,time:0




％v_lun4972
【樱小路露娜】
「还在使用令人困惑的说法吗。好吧，如你所愿深入第二关节。卷起来」
^chara01,file5:08

^sentence,wait:click:300
^chara01,x:890,y:1040,time:300,alpha:$00

^sentence,fade:cut
^chara04,file4:0_,file5:15

％v_ufj3399
【尤希尔】
「嘿！」
^chara04,motion:傉傞傉傞,speed:200
^se01,file:SE135


％v_miz3326
【花之宫瑞穗】
「啊，露娜和尤希变成了那种关系……虽然很美好，但是作为朋友应该如何应对呢？因为朝日很可怜……啊，为了安慰失意的朝日，由我和她交往，会有这种剧情吗？」
^chara01,show:false
^chara03,file2:S_,file5:19,show:true,pri:510





％v_min3374
【柳之濑凑】
「没有！很遗憾！」
^chara01,x:390,y:740,time:0,alpha:$FF
^chara02,show:true
^se01,file:none






％v_ufj3400
【尤希尔】
「为何露娜总是瞄准屁股的说……虽然瞄准其他地方也会让人困扰……」





％v_lun4973
【樱小路露娜】
「嗯？那是因为，嘛，我插过的地方只有那里——」
^chara01,file5:00,show:true




％v_asa3542
【小仓朝日】
「说起来，听说露娜大人在找我！」
^effect,motion:振動
^chara07,file5:28
^se01,file:SE157,loop:true





　为了纠正这些年轻人错乱的性风俗，我强行插入对话。
^se01,file:none






％v_lun4974
【樱小路露娜】
「啊，没错。不，为了推进制作进度，希望你来试穿，但是现在瑞穗在这里，所以不行呢……嘛，晚上一个人来工作室」
^chara01,file4:0_,file5:02




％v_asa3543
【小仓朝日】
「体格当然是一样的，现在这样也没关系吧？」
^chara07,file5:06





％v_lun4975
【樱小路露娜】
「嘛，虽然说的没错，但是也要考虑印象这种东西吧。我希望穿这件衣服的人不是我的恋人，而是我的丈夫」
^chara01,file5:04





　露娜看着穿在人台身上的衣服。
^music01,file:none

^sentence,fade:rule:800:wipe_08:$00
^message,show:false
^bg04,file:bg/BG_wh
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none
^chara07,file0:none






^sentence,fade:rule:800:wipe_08:$00
^bg04,file:ev/LUN25A
^music01,file:BGM90





　那是我的衣服，今年露娜画了男装的设计。





　那是和去年获得最优秀奖的自己的衣服成对的设计，此外还有和我的衣服组合的露娜的衣服。
^face,show:false




％v_asa3544
【小仓朝日】
「露娜大人，非常感谢。虽然初次见到时感动得说不出话来，现在每次看到这件衣服，我都能清楚地感觉到『对露娜大人的感谢』这种感动」





％v_lun4976
【樱小路露娜】
「只有感谢吗？」




％v_asa3545
【小仓朝日】
「不，虽然也有其他成份，但是在这个场合稍微有点……因为其他人也在」





％v_ufj3401
【尤希尔】
「肯定是想说『对露娜大人的爱』的说」





％v_min3375
【柳之濑凑】
「现在就算不说我们也知道（你们的关系）了，（把你现在的心情）明确地亲口说出来啊！」





％v_miz3327
【花之宫瑞穗】
「露娜和朝日的关系太美了……虽然那件衣服是为朝日以外的人设计的，只有这一点让人心存芥蒂，但我认为那是非常美好的关系」





　是，正如大家所说。随着这件衣服逐渐完成，我对露娜大人的无止境的爱情也逐渐溢出。





　喜欢你、爱你、仰慕你，今后请永远让我留在你身边。













％v_lun4976a
【樱小路露娜】
「不过……我明明已经不想再当模特了」





％v_lun4976b
【樱小路露娜】
「『很想两个人一起在舞台上走一次』，心爱的丈夫如此请求，真是没办法呢」




％v_asa3546
【小仓朝日】
「因为这副装扮让我难以回答，所以请别说太捉弄人的话。我很开心，也很尴尬」





％v_lun4978
【樱小路露娜】
「同时得到新郎和新娘，心情大好。所以现在很想做衣服……不过，算了，今天已经不行了」





％v_lun4979
【樱小路露娜】
「那么大家一起去喝茶如何？我买到了秋天摘的好茶叶」





％v_min3376
【柳之濑凑】
「哎呀！露娜变成了懂事的孩子！」





％v_ufj3402
【尤希尔】
「无论什么人都会成长的――嘿！」
^se01,file:SE135





％v_miz3328
【花之宫瑞穗】
「那么我去准备点心哦，我觉得红茶配上和式点心也很好」





　三位大小姐先上去了。
^se01,file:none






^message,show:false
^bg04,file:ev/LUN25B





　留在工作室的我们相视而笑。凝望着制作中的衣服，梦见完成的那一天。





　我的世界一定会再次改变，但是只有心爱的人不会变。





　变成新的自己，靠近她身边。





％v_lun4980
【樱小路露娜】
「今夜再来。朝日，下次一定要把我的丈夫带过来」




％v_asa3547
【小仓朝日】
「知道了，我心爱的露娜大人」





　让我们共度一段优雅的时间吧，饱含爱意地。


















^include,last1





^include,last2





^checkpoint,1






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
