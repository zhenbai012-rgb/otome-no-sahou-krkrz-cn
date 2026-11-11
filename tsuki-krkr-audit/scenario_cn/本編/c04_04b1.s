@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"阿嚏","4月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13a","嶗彫楬ルナ乛ユルシュール乛花之宮瑞穂乛サーシャ"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\cal,AVG_SceneOnSkip=0
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end






\cal,AVG_SceneOnSkip=1





\end






\if,AVG_SceneOnSkip==1,\then





^include,allset







^bg01,file:bg/BG13a,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^chara02,base:motion/motion01,motion:def,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:0_,file5:01,file6:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM23,loop:true,vol:100,pan:50,time:800,voltype:bgm
^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲:$4,wait:click:300,pri:990,bgcolor:$000000,autowait:true











\end





\cal,AVG_SceneOnSkip=0
















































^bg01,file:bg/BG13a





　嗯。果然还是得由我来担任露娜大人的模特。




亾v_asa0687
亂小仓朝日亃
「尤希尔大人，难得您指名我来担任模特，但非常抱歉，我果然还是想以露娜大人的女仆的身份来完成自己的职责」
^face,file:朝日/ASA_F_0_0_00





亾v_ufj0293
亂尤希尔亃
「哎呀，是的吗。我不管是朝日还是萨莎都无所谓哦。只是，你能说服那二人的说吗？」
^chara02,file5:00




亾v_asa0688
亂小仓朝日亃
「我试试」
^face,file:朝日/ASA_F_0_0_02





^sentence,fade:cut
^message,show:false
^bg02,file:bg/BG13a,x:1920,time:0
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:00,x:1670,time:0
^chara04,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:19,x:2170,y:950,time:0





^sentence,wait:click:2000
^bg01,x:-640,time:1000
^bg02,x:640,time:1000
^chara02,x:-640,time:1000
^chara03,x:390,time:1000
^chara04,x:890,time:1000





　走近已经开始发号施令的露娜大人的身边。萨莎小姐一边在她的脚边横躺着，一边露出古风的微笑。
^message,show:false
^music01,file:BGM01




亾v_asa0689
亂小仓朝日亃
「露娜大人」
^chara02,show:false
^face,file:朝日/ASA_F_0_0_06





亾v_lun0429
亂樱小路露娜亃
「嗯？怎么了朝日。你不是担任尤希的模特去了吗？没必要勉强自己摆出讨厌的姿势嘛」
^chara03,file5:09





　在我上前搭话之时，就已经输了一半了，露娜大人欺负人。
^chara04,motion:傉傞傉傞,speed:300




亾v_asa0690
亂小仓朝日亃
「那个，虽然全裸做不到，但不管是戈雅的、格列柯的还是委拉斯凯兹的画，我都会摆出露娜大人希望看到的姿势。所以请让我担任您的模特」
^face,file:朝日/ASA_F_0_0_01





亾v_lun0430
亂樱小路露娜亃
「心情大好」
^chara03,file5:00





　岂止是认输，我都要投降了，接受了这样的我所说话，露娜大人露出了温柔的微笑。
^chara04,motion:傉傞傉傞,speed:300





^chara03,file4:0_,file5:04
^chara04,file0:none





亾v_lun0431
亂樱小路露娜亃
「放心吧。我一开始就没有打算让自己的仆从把肌肤暴露给陌生人看」
^bg01,x:640,time:300
^chara02,file0:none,x:640,time:300
^chara03,x:640,time:300




亾v_asa0691
亂小仓朝日亃
「谢谢您，温柔的露娜大人」
^face,file:朝日/ASA_F_0_0_06





亾v_lun0432
亂樱小路露娜亃
「但是我想看朝日困扰的表情，所以，露个大腿我就妥协」
^chara03,file5:00




亾v_asa0692
亂小仓朝日亃
「这……种感觉吗」
^face,file:朝日/ASA_F_0_0_04





　跟以前做过的一样，试着把裙子提到勉强看不到内裤的位置。一部分的女生发出了「呀」的尖叫声。
^se01,file:SE207





　啊，但是，虽说现在人不在无所谓，但下周开始就必须在凑的面前摆这个姿势了啊，直到露娜大人的素描完成。





　事到如今已无路可退，只能保持这个姿势画下去。
^se01,file:none











亾v_miz0150
亂花之宫瑞穗亃
「哇啊朝日，好可爱，就像是偶像写真集中的一页一般」
^face,file:花之宮瑞穂/MIZ_F_0_1_19











亾v_ufj0294
亂尤希尔亃
「让、让朝日把裙子提起来，打算在学校里做什么的说，这两人」
^face,file:ユルシュール/UFJ_F_0_0_03





亾v_lun0433
亂樱小路露娜亃
「我只是想让朝日感到害羞而已，我对百合没兴趣，对男性更无爱。也就是说我对恋爱没兴趣」
^chara03,file5:02





亾v_lun0434
亂樱小路露娜亃
「只是，朝日困扰的表情，可以刺激我的创作欲，这一点非常重要。对于追求创造性思维的我而言，这是刺激每日活力所必须的东西」
^chara03,file5:04





亾v_ufj0295
亂尤希尔亃
「就算你添上了正当理由，你们看上去就像是变态的事实也无法改变哦」
^face,file:ユルシュール/UFJ_F_0_0_03





亾v_lun0435
亂樱小路露娜亃
「我想你们那边也半斤八两。从现在起，尤希就要以到达涅槃境界的萨莎为模特进行素描哦？」
^chara03,file4:2_,file5:00





亾v_sbj0041
亂萨莎亃
「唔。请把我画得美丽点哦，大小姐」
^face,file:サーシャ/SBJ_F_0_0_05





亾v_ufj0296
亂尤希尔亃
「诶，要我画这个佛像般半裸横躺着的萨莎的说？要我画这……变态姿势？」
^face,file:ユルシュール/UFJ_F_0_1_03











　尤希尔大人看着横卧的萨莎小姐，一时之间不知如何是好。就如同露娜大人所言，比起提起裙子的我，半裸的萨莎小姐看上去更有问题。





亾v_lun0436
亂樱小路露娜亃
「那么，我们就开始吧」
^chara03,file4:0_




亾v_asa0693
亂小仓朝日亃
「那个，果然还是要以这个姿势吗？一直提着裙子比想象中还要重……一不小心手松开的话，我担心是否会对露娜大人的素描造成影响」
^face,file:朝日/ASA_F_0_0_01





亾v_lun0437
亂樱小路露娜亃
「只要在我画下半身的时候提起来就好了」
^chara03,file5:01




亾v_asa0694
亂小仓朝日亃
「是」
^face,file:朝日/ASA_F_0_0_00





　总之，最后还是提着裙子一直到累了为止。






^sentence,fade:rule:800:wipe_08:$00
^message,show:false
^bg01,file:ev/LUN04A
^bg02,file:none
^chara03,file0:none





　但是仔细想想的话，像这样一直被盯着看非常危险也说不定。虽说这是课程所需，这也是没办法的事。
^message,show:false





　反倒是直到现在仍未被发现才真的不可思议。无论如何我可是男生啊，像这样被观察着的话，也许会在意想不到的地方露出马脚也说不定。





　被露娜大人那颜色非常有特点的双眸注视着，感觉好像全部被看穿了一般，非常恐怖……





亾v_lun0438
亂樱小路露娜亃
「朝日，不要露出那么不安的表情。我对自己的素描有自信，绝不会画得比实物更丑的」





　误解了不安的理由……虽说误解了对我更好，反倒帮大忙了就是了。





亾v_lun0439
亂樱小路露娜亃
「因为我以前就是个不能在外面抛头露面的孩子，于是想找些即使是一个人也能做的事，结果有一个时期就迷上了素描。把房间里的东西当参照物什么都画。孤独也不光有不好的一面啊」




亾v_asa0695
亂小仓朝日亃
「阿嚏」
^effect,motion:墶徴寕,mulcolor:$FFFFFF





亾v_lun0440
亂樱小路露娜亃
「你这家伙，人家好不容易沉浸在回忆之中说些往事，别打喷嚏破坏气氛啊」




亾v_asa0696
亂小仓朝日亃
「非常抱歉。但是，由于把裙子提起来了感觉很冷，请原谅我的生理现象」






^message,show:false
^bg01,file:ev/LUN04B





亾v_lun0441
亂樱小路露娜亃
「我生气了，给你添上鼻毛」
^message,show:false




亾v_asa0697
亂小仓朝日亃
「请饶了我，阿嚏」
^effect,motion:墶徴寕





亾v_lun0442
亂樱小路露娜亃
「可恶，又是喷嚏……！」





　露娜大人的笔法开始粗暴起来，说不定在精神面上是个容易失去控制的人啊。




亾v_asa0698
亂小仓朝日亃
「啊，接着刚才的话题，您当时是以什么样的东西为参照物画素描的呢？」






^bg01,file:ev/LUN04A





亾v_lun0443
亂樱小路露娜亃
「嗯？是啊，房间里所有的东西都来拿素描过了。如果有想要的玩具一般都能得到，闲暇时间也多，也买过与自己年龄相衬的布偶，也有像游戏机这种机械类的东西」





亾v_lun0444
亂樱小路露娜亃
「只是，基本上没有画过生物。因为不可以让我的皮肤受伤，所以也就没养过宠物。当然了，人的话，自小就几乎没有什么接触的机会」




亾v_asa0699
亂小仓朝日亃
「露娜大人……如果那个时候我在的话」





亾v_lun0445
亂樱小路露娜亃
「不要说得那么感伤，而且我想说的也不是这种事，我只是在炫耀自己还是多少有些素描能力的」





亾v_lun0446
亂樱小路露娜亃
「只是，嘛，怎么说呢。要问画人还是画静物……我还是更擅长画静物，但比起画静物，人物的表情经常在变化，所以很有趣。呼呼，谢谢你朝日」




亾v_asa0700
亂小仓朝日亃
「阿嚏」
^effect,motion:墶徴寕





亾v_lun0447
亂樱小路露娜亃
「你啊。我确实说过不要讲得如此沉重，但在我道谢之后又打喷嚏是不是太不合适了啊。为什么今天的你这么有挑衅性呢，明明平常更加老实的啊」
^bg01,file:ev/LUN04B




亾v_asa0701
亂小仓朝日亃
「所以说了生理现象是不会挑场合的……阿嚏。因为把腿露了出来，所以皮肤很冷」
^effect,motion:墶徴寕











亾v_lun0448
亂樱小路露娜亃
「明白了，行了，把裙子放下来，这样下去连话都没法说了」




亾v_asa0702
亂小仓朝日亃
「谢谢您，温柔的露娜大人」





　虽然裙子不是特别长的那种，但放下与提着时的温差可不是一般的大，总算是松了一口气。




亾v_asa0703
亂小仓朝日亃
「刚刚非常抱歉。不会再打断您了，请继续刚才的话题」






^bg01,file:ev/LUN04A





亾v_lun0449
亂樱小路露娜亃
「行了，我不想聊了。还不如说聊的时间已经太长了，再不集中精神就赶不上提交的时间了，安安静静让我画完」




亾v_asa0704
亂小仓朝日亃
「是。请多指教」





　从那之后，露娜大人一直一言不发地画着。





　虽然因为害怕会被看穿还是有些心虚，但和露娜大人说话打消了我的紧张感。使我在后半段能放松下来担任着模特。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:ev/LUN04A





亾v_lun0450
亂樱小路露娜亃
「完成了」
^message,show:false





　距离铃响还有4、5分钟。而且下下周才是提交的期限，现在实在是太早了。




亾v_asa0705
亂小仓朝日亃
「已经完成了吗？下周的课程将会变得很闲呢」





亾v_lun0451
亂樱小路露娜亃
「因为我省略了多余的部分，而且，也并不是看着朝日画的」




亾v_asa0706
亂小仓朝日亃
「您是，什么意思？」





　既然说完成了，那我动一下也不要紧吧。试着走到露娜大人的身边，偷偷看了一眼素描簿。





^message,show:false
^bg01,file:ev/LUN04C











亾v_lun0452
亂樱小路露娜亃
「因为朝日有点太自大了，所以就试着把你扒光了。自脸以下是全凭想象画出来的，我自认为画得相当不错」
^message,show:false





　呜哇哇——！脸是我的，但胸部却波涛汹涌，总觉得自己的身体完全变成了女人的——！
^effect,motion:怳摦
^se01,file:SE812





　正因为是自己的身体才这么说，露娜大人的素描能力非常高。相比较而言，自己完全变成女孩子的这幅画，与现在身穿女装的状况相辅相成，令我不能直视。





　看过这幅画之后，觉得自己完全失去了作为男性的自信。





　但是觉得胸画的有点小了，这是错觉吗……
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:0_,file5:07,show:false,x:640,speed:0





亾v_lun0453
亂樱小路露娜亃
「嗯，相当失落呀。是性质太过恶劣了么，或者说是做得过头了吧。抱歉，我立刻擦掉，请原谅我」
^sentence,fade:rule:500:wipe_09:$00
^bg01,file:bg/BG13a
^chara01,show:true
^se01,file:none




亾v_asa0707
亂小仓朝日亃
「阿嚏」
^effect,motion:墶徴寕
^face,file:朝日/ASA_F_0_0_03





亾v_lun0454
亂樱小路露娜亃
「你这家伙。算了，把身体调整一下，营造出更撩人的氛围吧」
^chara01,file5:08




亾v_asa0708
亂小仓朝日亃
「对不起对不起！但是生理现象是没办法的！」
^face,file:朝日/ASA_F_0_0_05





　善良的露娜大人立刻把头部以下的全擦掉了，可一个小时左右课程的努力也就这么浪费掉了。
^chara01,file5:01




亾v_asa0709
亂小仓朝日亃
「阿嚏」
^effect,motion:墶徴寕
^face,file:朝日/ASA_F_0_0_03





亾v_lun0455
亂樱小路露娜亃
「可恶，还来……！」
^chara01,file5:08





　对不起。因为是生理现象，所以请原谅我。





^message,show:false
^music01,file:none







^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞乕廲,rep0:bg/EC01






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none
^chara01,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
