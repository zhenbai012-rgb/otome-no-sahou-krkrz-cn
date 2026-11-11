@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"大きい方","４月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13f","花之宮瑞穂／杉村北斗"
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
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,$base_bg,file:bg/BG13f,show:true,x:640,y:360,align:center:center,time:0
^effect,file:effect/effect01,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^chara02,base:motion/motion01,motion:def,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:01,file6:none,show:true,hide:false,id:none,x:890,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:200,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,base:motion/motion01,motion:def,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:2_,file5:03,file6:none,show:true,hide:false,id:none,x:390,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM50,loop:true,vol:100,pan:50,time:800,delay:0,seek:0,voltype:bgm
^se01,file:none,loop:2,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se
^se02,file:none,loop:false,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se





\end





\cal,AVG_SceneOnSkip=0




















































％v_asa0441
【小倉朝日】
「お二人がそれで構わないというのでしたら、瑞穂様の採寸をいたします」
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:00,show:false





％v_miz0118
【花之宮瑞穂】
「わ、嬉しい。それではルナ、ユーシェ、朝日をお借りします」
^chara03,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:0_,file5:04




％v_asa0442
【小倉朝日】
「でもあの、北斗さんはいいんですか？」
^chara03,file0:none
^chara07,file5:02











％v_hok0023
【杉村北斗】
「はい、構いません。我々の部族にこのような言葉があります。『太陽を見る時は空を見上げるな。その姿を直に見る者は、怒りに触れて目を焼かれてしまうぞ。太陽は泉に写して見よ』」
^chara04,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:04,show:false




％v_asa0443
【小倉朝日】
「いい言葉ですね」
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:06











　しかし現状とは特に関係がないみたいだから解説は聞かなかった。
^chara04,file0:none
^chara07,file0:none











％v_miz0119
【花之宮瑞穂】
「朝日。準備ができたから、お願い」
^chara02,file0:none,show:false





^message,show:false
^music01,file:none






^sentence,fade:rule:800:wipe_08:$00
^bg01,file:ev/MIZ02A





％v_miz0120
【花之宮瑞穂】
「体のサイズを測るのは、昨年の身体測定以来だから……少しは成長してるといいけど」
^message,show:true
^music01,file:BGM04




％v_asa0444
【小倉朝日】
「瑞穂様はスマートですから、腰回りはもう少し肉を付けてもよいのではないでしょうか」





％v_miz0121
【花之宮瑞穂】
「朝日？　女性として、太りたいなんて思ってる人はいないと思う。これでもお肉が付かないよう、休日に馬場を駆けたり、弓を射たり、運動をして、努力してるよ？」




％v_asa0445
【小倉朝日】
「乗馬に弓道ですか。素晴らしいご趣味ですね」











％v_miz0122
【花之宮瑞穂】
「ううん、[rb,流鏑馬,やぶさめ]」






^se01,file:SE814




％v_asa0446
【小倉朝日】
「流鏑馬！」
^message,fontsize:29:29





％v_miz0123
【花之宮瑞穂】
「もちろん普通の乗馬に弓道も嗜むけど、関東へ来てから、たまたま流鏑馬を教わる機会があって。滅多に体験できるものでもないでしょう？」
^message,fontsize:24:24




％v_asa0447
【小倉朝日】
「あ、日常的に行っているわけではないんですね、良かった……」





％v_miz0124
【花之宮瑞穂】
「日常的どころか、本当に偶然で……先生は東北の方だから、たまたま所用で東京へ来ていただけのところを捕まえて。来週には青森へ帰ってしまわれるから、もう教わることができなくて残念だと思っていたところ」




％v_asa0448
【小倉朝日】
「その先生は女性の方なのですか？」





％v_miz0125
【花之宮瑞穂】
「そう。東北には女性だけで行われる日本で唯一の流鏑馬の大会があるの。女性に限定しなければ、流鏑馬を教われる乗馬クラブは他にもあるけど……」




％v_asa0449
【小倉朝日】
「男性から教わるのは嫌ですか？」





％v_miz0126
【花之宮瑞穂】
「嫌。というよりも、最近また嫌な思いが増えたから。先々週のことだけど、先生が当日来られないことになって、代わりの指導に男性の方を手配してくれていたんだけど……」





％v_miz0127
【花之宮瑞穂】
「先生の厚意を無駄にしてはいけないと、我慢しながら受けていた指導の途中で、その先生が私の身体を見ながらこう言ったの。『君は胸が大きいから、弓を射るのに向いていないな』って」





　わあ。地雷踏んじゃった。
^se01,file:SE028





　きっとその先生も親切で言ってくれたんだと思う。幾つの人かわからないけど、年配の方だったとして、自分の孫ほどの年齢の相手なら、デリカシーを気にすることもないだろうと思ったのかもしれない。
^se01,file:none





　でも知らなかったこととは言え、相手が悪かった。どんなに真っ当なことでも、男性が苦手な瑞穂様に身体の特徴を指摘したら、それは火に水爆を放りこむようなもので……。





％v_miz0128
【花之宮瑞穂】
「この胸が弓の邪魔になることは、成長し始めた頃から自分でもよく知ってるのに。今さら、それも男性に言われたら、悲しくなると思わない？」





％v_miz0129
【花之宮瑞穂】
「どうして男性は、すぐに体ばかり見るのでしょう」





　人より目立つ大きさだからだと思います。





％v_miz0130
【花之宮瑞穂】
「とても嫌な気持ちにならない？　朝日もそういった経験があるでしょう？」




％v_asa0450
【小倉朝日】
「ある……ような、ないような気がします」





　今は男性に限らず、自分の外見に注目されたくない時期なので、じろじろと見られるのは嫌というよりも困ります。





　そして男性である僕は、瑞穂様の胸を直視していますごめんなさい。震える手でメジャーを絞った。
^se01,file:SE124





％v_miz0131
【花之宮瑞穂】
「あ……」






^message,show:false
^bg01,file:ev/MIZ02B,time:500
^se01,file:none





％v_miz0132
【花之宮瑞穂】
「な、なんだか、そうやって間近で見つめられると照れるかも……恥ずかしい」
^message,show:true





　女性ならいいんだ……。





％v_miz0133
【花之宮瑞穂】
「朝日は、そう思ったりしない？　女性同士だし、普通はないのかな。私がおかしいのかも」




％v_asa0451
【小倉朝日】
「女性同士でも照れたりはします。瑞穂様はスタイルも良いですし」





％v_miz0134
【花之宮瑞穂】
「朝日にそう言われると嬉しい」





　瑞穂様、大丈夫かな……女子校へ来て、本当に目覚めてしまわないといいんだけど。





　それと胸のサイズは９０だった。周りと比べても、特別大きい。





^message,show:false
^music01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/シャッター縦,rep0:bg/EC01






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
