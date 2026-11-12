@@@AVG\header.s
@@MAIN







^checkpoint,0

\scp,sys	\n2,0,"服装的基因"
\scp,sys	\n2,1,"12月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07d","花之宮瑞穂"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then






^include,allset






^bg01,file:bg/BG07d,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg02,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg03,file:ev/MIZ16C,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:700,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg04,file:effect/フラッシュH2,motion:0,show:false,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:800,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^chara01,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:560,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara02,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara04,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:530,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^face,show:false
^chara05,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:520,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara06,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:510,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara07,base:motion/motion01,motion:def,file0:朝日/,file1:ASA_,file2:S_,file3:4_,file4:0_,file5:05,file6:none,show:false,hide:true,id:none,x:1100,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:500,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM42,loop:true,vol:100,pan:50,time:800,voltype:bgm





^sentence,fade:anime:0:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲





\end





\cal,AVG_SceneOnSkip=0



















































^savefilter,1





　我向前倒去，慢慢揉捏着瑞穗那稍微有些动作就摇动的乳房。





％v_miz0880
【花之宫瑞穗】
「哈啊……嗯、嗯嗯……朝日……多摸几下。好舒服……」




％v_asa2150
【小仓朝日】
「太好了……我也不知道这么做是不是比较好……唔、呜……」
^face,file:none





　压在瑞穗的上方动着，一边用左手揉捏着乳房，手指捏着乳尖。当柔软的乳尖渐渐坚挺的时候，右手由下往上地揉着另一边的乳房。





％v_miz0881
【花之宫瑞穗】
「唔唔、唔唔……呃、嗯唔……再用点力……」





　本打算着爱抚就好了，没想到还要再用点力……像是要揉坏一般来回地揉搓着乳房，我便开始感觉到了极限。





　一边爱抚一边动的话，便会增加相应的兴奋……每次靠近腰部，快感就加速地向核心靠近。




％v_asa2151
【小仓朝日】
「……哈啊、啊……啊啊……要去了哦，瑞穗……再一次……」
^face,file:none





％v_miz0882
【花之宫瑞穗】
「嗯……什么时候……唔，什么时候都可以去……朝日……唔、啊、唔唔唔唔……！」





　以压在上面的姿势，我无法抗拒快感降临的感触，开始活动起腰部……一次，两次，三次。在炙热的肉洞中重复着……





^sentence,fade:cut
^bg04,file:none






^sentence,fade:cut
^bg04,file:effect/フラッシュH2,show:true





　……眼前一瞬只剩下白色……已经，无法忍受了。即便知道这一点，我也遵从着情欲，在所爱之人的身体里贪取着抽插肉棒的快感。





％v_miz0883
【花之宫瑞穗】
「呼啊、啊啊……啊……啊唔唔唔……！！」




％v_asa2152
【小仓朝日】
「唔……啊啊，要去了……！」
^face,file:none







^message,show:false
^sentence,fade:cut
^bg04,file:none













^sentence,fade:cut
^bg04,file:effect/フラッシュH
^bg03,file:ev/MIZ16E




％v_asa2153
【小仓朝日】
「……啊……啊啊……」
^face,file:none





　在瑞穗的最深处，最后慢慢地达到了顶端……咚咯，炙热的液体从肉棒的顶端淌了出来。





％v_miz0884
【花之宫瑞穗】
「唔唔……唔……朝日的……出来了……」





　在第一次就已经跳动着充满精液的蜜穴里，射入了更多的精液……比起刚才用嘴做的时候，全身充溢着更深的快感。




％v_asa2154
【小仓朝日】
「哈啊、哈啊……瑞穗……」
^face,file:none





％v_miz0885
【花之宫瑞穗】
「……朝日的精液，好多……好热……」





　无法忍受射精之后袭来的那汹涌的无力感，我撑起疲惫的身体。并且，抽出了紧紧结合的肉棒。






^message,show:false
^bg04,file:bg/BG_wh





^savefilter,0





　张开的阴道口里，还流淌着之前的精液。混着血丝的精液缓慢地流向因为冲撞而微微发红的臀部。
^bg04,show:false
^bg03,file:none




％v_asa2155
【小仓朝日】
「……里面……抱歉，都没给你拒绝的机会……」
^face,file:none





％v_miz0886
【花之宫瑞穗】
「没……没关系」





％v_miz0887
【花之宫瑞穗】
「因为……我相信朝日。不会再，背叛我……」




％v_asa2156
【小仓朝日】
「……嗯。有个万一的话，我会承担责任的」
^face,file:none





％v_miz0888
【花之宫瑞穗】
「……朝日的孩子……我好想怀上呢……」




％v_asa2157
【小仓朝日】
「……谢谢你」
^face,file:none





　瑞穗即使趴在床上也要告诉我心里话，我想犒劳她，所以在她的脸颊上，落下了包含着我所有心意的一吻。




















^sentence,fade:cut
^message,show:false
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:true,pri:900,rep0:bg/EC01






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2







@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
