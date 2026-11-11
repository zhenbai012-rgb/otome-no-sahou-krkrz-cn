@@@AVG\header.s
@@MAIN







^checkpoint,0

\scp,sys	\n2,0,"服飾の遺伝子"
\scp,sys	\n2,1,"１２月下旬"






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





^sentence,fade:anime:0:アニメーション/シャッターオープン縦





\end





\cal,AVG_SceneOnSkip=0



















































^savefilter,1





　僕は前に身体を倒して、突き動かされるたびに揺れている瑞穂の乳房を揉みながら動き始めた。





％v_miz0880
【花之宮瑞穂】
「はぁっ……ん、んんっ……朝日……もっと触って。気持ちいい……」




％v_asa2150
【小倉朝日】
「良かった……こうした方が良いかなと思って……っ、くぅ……」
^face,file:none





　覆いかぶさるようにして動きながら、左手で乳房を揉み、乳首を指でつまむ。柔らかい乳首が立ち上がってきたところで、今度は逆側の乳房を右手ですくって揉みしだく。





％v_miz0881
【花之宮瑞穂】
「くぅっ、うぅ……っ、んぅっ……もっと強くして……」





　思うままに愛撫しているつもりなのに、まだ強くしてもいいなんて……揉み潰すくらいにぐにゅぐにゅと乳房をこね回しながら、僕は次第に限界を感じ始めた。





　愛撫をしながら動けば、それだけ高ぶりが増す……一度腰を入れるたびに、快楽が核心へと加速度的に近づいていく。




％v_asa2151
【小倉朝日】
「……はぁっ、あ……あぁっ……いくよ、瑞穂……もう一度……」
^face,file:none





％v_miz0882
【花之宮瑞穂】
「うん……いつでも……っ、いつでもいって……朝日……っ、あっ、くぅぅっ……！」





　覆いかぶさるような姿勢のまま、僕は近づく快楽に抗うことなく、腰を振り立て始める……一度、二度、三度。熱くとろけた肉洞を往復するうちに……。





^sentence,fade:cut
^bg04,file:none






^sentence,fade:cut
^bg04,file:effect/フラッシュH2,show:true





　……目の前が白く瞬くような間隔……もう、抑え切れない。そう知っていながら、僕は情欲のままに、愛する人の身体に肉棒を突き入れて快楽を貪った。





％v_miz0883
【花之宮瑞穂】
「ふぁっ、あぁっ……あ……あぅぅぅっ……！」




％v_asa2152
【小倉朝日】
「く……ぁぁっ、いく……っ！」
^face,file:none







^message,show:false
^sentence,fade:cut
^bg04,file:none













^sentence,fade:cut
^bg04,file:effect/フラッシュH
^bg03,file:ev/MIZ16E




％v_asa2153
【小倉朝日】
「……ぁ……あぁっ……」
^face,file:none





　瑞穂の一番深いところで、最後は静かに絶頂が訪れて……トクン、と熱いものが肉棒の先から流れ出していく。





％v_miz0884
【花之宮瑞穂】
「くぅっ……うぅ……朝日のが……出てる……っ」





　一回目の脈動で既にいっぱいになった膣内に、さらに精液を送り込む……さっき口で出してもらった時よりも、遥かに深い快楽に身を浸しながら。




％v_asa2154
【小倉朝日】
「はぁっ、はぁっ……瑞穂……」
^face,file:none





％v_miz0885
【花之宮瑞穂】
「……朝日のが、いっぱい……熱い……」





　射精のあとに訪れる圧倒的な脱力感に耐えながら、僕は辛うじて身体を起こす。そうして、繋がったままの肉棒をぬるりと抜きさった。






^message,show:false
^bg04,file:bg/BG_wh





^savefilter,0





　開いたままの膣口から、しばらく置いて精液が流れ出てくる。打ち付けているうちに少し赤くなった太ももに、泡だった朱混じりの精液が伝っていく。
^bg04,show:false
^bg03,file:none




％v_asa2155
【小倉朝日】
「……中で……ごめん、断りもせずに……」
^face,file:none





％v_miz0886
【花之宮瑞穂】
「ううん……大丈夫」





％v_miz0887
【花之宮瑞穂】
「朝日のこと……信じてるから。私のこと、裏切らないって……」




％v_asa2156
【小倉朝日】
「……うん。もしものときは、責任を取るよ」
^face,file:none





％v_miz0888
【花之宮瑞穂】
「……朝日の赤ちゃんだったら……早い内に欲しいな……」




％v_asa2157
【小倉朝日】
「……ありがとう」
^face,file:none





　ベッドに倒れ伏したままでも睦言に答えてくれる瑞穂を、今は労ってあげたい。だから僕はありったけの想いを込めて、彼女の頬にそっと口づけをした。




















^sentence,fade:cut
^message,show:false
^bg04,$base_bg,file:motion/シャッター縦,show:true,pri:900,rep0:bg/EC01






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,シャッターエンド2







@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
