@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"比较大的那位","4月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13f","花之宮瑞穂乛悪懞北斗"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then






^include,allset





^format,vol:100,pan:50,log:stack,trans:mute
^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲
^bg01,$base_bg,file:bg/BG13f,show:true,x:640,y:360,align:center:center,time:0
^effect,file:effect/effect01,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^chara02,base:motion/motion01,motion:def,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:01,file6:none,show:true,hide:false,id:none,x:890,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:200,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,base:motion/motion01,motion:def,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:2_,file5:03,file6:none,show:true,hide:false,id:none,x:390,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM50,loop:true,vol:100,pan:50,time:800,delay:0,seek:0,voltype:bgm
^se01,file:none,loop:2,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se
^se02,file:none,loop:false,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se





\end





\cal,AVG_SceneOnSkip=0




















































亾v_asa0441
亂小仓朝日亃
「两位如果觉得这样也没关系的话，我就帮瑞穗大人量尺寸了」
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:00,show:false





亾v_miz0118
亂花之宫瑞穗亃
「哇，好高兴。那么露娜、尤希，朝日就先借我一下啦」
^chara03,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:0_,file5:04




亾v_asa0442
亂小仓朝日亃
「但是那个，北斗小姐没关系吗？」
^chara03,file0:none
^chara07,file5:02











亾v_hok0023
亂杉村北斗亃
「是，没关系。在我们部落有这样一句话：『汝等且观日于水中，切勿举目相望，直视必灼其目』」
^chara04,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:04,show:false




亾v_asa0443
亂小仓朝日亃
「非常棒的话呀」
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:06











　但是貌似与现状并没有什么关系，所以就没听其继续解说。
^chara04,file0:none
^chara07,file0:none











亾v_miz0119
亂花之宫瑞穗亃
「朝日，我准备好了，拜托你了」
^chara02,file0:none,show:false





^message,show:false
^music01,file:none






^sentence,fade:rule:800:wipe_08:$00
^bg01,file:ev/MIZ02A





亾v_miz0120
亂花之宫瑞穗亃
「量尺寸什么的，从去年的身体测定以来，还是第一次……能稍稍有点成长就好了」
^message,show:true
^music01,file:BGM04




亾v_asa0444
亂小仓朝日亃
「瑞穗大人的身材很好，腰上稍微再长点肉不也是挺好的吗」





亾v_miz0121
亂花之宫瑞穗亃
「朝日？作为女性，我认为没人会想胖的。别看这样，我在休息日时也会去做骑马、射箭之类的运动，一直都是在努力着哦？」




亾v_asa0445
亂小仓朝日亃
「马术和弓道吗，真是很棒的爱好呢」











亾v_miz0122
亂花之宫瑞穗亃
「不，是骑射」






^se01,file:SE814




亾v_asa0446
亂小仓朝日亃
「骑射！」
^message,fontsize:29:29





亾v_miz0123
亂花之宫瑞穗亃
「当然啦，虽然也喜欢平常的马术和弓道，但来了关东之后，偶然遇到了学习骑射的机会。这是很难得能体验到的东西啊，不是吗？」
^message,fontsize:24:24




亾v_asa0447
亂小仓朝日亃
「啊，并不是日常进行的项目啊，太好了……」





亾v_miz0124
亂花之宫瑞穗亃
「不要说日常了，真的是非常偶然……老师是东北那一带的人，是偶尔有事来东京才被我抓住的。下周就要回青森了，没法再获得指导我正觉得可惜呢」




亾v_asa0448
亂小仓朝日亃
「那位老师是女性吗？」





亾v_miz0125
亂花之宫瑞穗亃
「是啊。东北有着仅限女性参加的日本里唯一的骑射大赛，如果不局限于女性的话，还有其它教导骑射的俱乐部，不过呢……」




亾v_asa0449
亂小仓朝日亃
「讨厌被男性指导吗？」





亾v_miz0126
亂花之宫瑞穗亃
「讨厌。与其那么说，最近令人讨厌的回忆又增加了。虽然是上上个星期的事了，由于老师当天来不了，于是作为代替，安排了一位男性来指导，但……」





亾v_miz0127
亂花之宫瑞穗亃
「想着不能浪费老师的好意，努力忍耐着接受指导的中途，那个老师边看着我的身体边说道：『你的胸部太大，不太适合射箭啊』」





　哇啊，踩到地雷了。
^se01,file:SE028





　我想那老师也是出于好意才开口提的，虽然不知道那人多少岁，不过我觉得如果是作为长辈，对方又是和自己孙子相仿的年龄的话，大概在说话时是不会去留意这种纤细的感情问题的。
^se01,file:none





　虽说不知者无罪，但说话的对象实在是太不凑巧了。就算是再怎么正经的事，当着不擅长应对男性的瑞穗大人的面指摘她的身体特征，那就如同往火里扔氢弹一样……





亾v_miz0128
亂花之宫瑞穗亃
「这对胸部妨碍我拉弓射箭，在它成长的时候我就很清楚了。可到现在还会被男性说，不觉得会很伤心吗？」





亾v_miz0129
亂花之宫瑞穗亃
「为什么男性，总是没见面多久就只盯着我的身体看呢」





　我想这是因为你的大小比其他人更加醒目。





亾v_miz0130
亂花之宫瑞穗亃
「你不觉得这样很讨厌吗？朝日也有类似的经历吧？」




亾v_asa0450
亂小仓朝日亃
「感觉好像……有，又好像没有」





　不仅限于男性，现在我正处于不想因为外貌引起别人注目的时期，因而如果被人盯着看的话，比起讨厌，应该说更多的是困扰。





　而作为男性的我，正直视着瑞穗大人的胸部，实在是对不起。我用颤抖的手将卷尺收紧。
^se01,file:SE124





亾v_miz0131
亂花之宫瑞穗亃
「啊……」






^message,show:false
^bg01,file:ev/MIZ02B,time:500
^se01,file:none





亾v_miz0132
亂花之宫瑞穗亃
「不，不知道为什么，像这样被人在跟前盯着看有点害羞……好难为情」
^message,show:true





　女性就可以吗……





亾v_miz0133
亂花之宫瑞穗亃
「朝日，不会这么想吗？同为女性，一般来说应该不会吧。也许是我很奇怪吧」




亾v_asa0451
亂小仓朝日亃
「就算同为女性也是会害羞的，而且瑞穗大人身材又很好」





亾v_miz0134
亂花之宫瑞穗亃
「朝日这么说我很开心」





　瑞穗大人，不要紧吗……来到女校，不要真的觉醒了奇怪的兴趣就好了。





　还有胸部的尺寸是90，与周围的比起来，特别的大。





^message,show:false
^music01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞乕廲,rep0:bg/EC01






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
