@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"温かい（心が）","４月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13a","桜小路ルナ／柳ヶ瀬湊／名波七愛"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end







\if,AVG_SceneOnSkip==1,\then


^include,allset


^bg01,file:bg/BG13a,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^bg02,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^bg03,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:700,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^bg04,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:800,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^effect,file:effect/effect01,motion:def,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^chara01,base:motion/motion01,motion:def,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:01,file6:none,show:true,hide:false,id:none,x:390,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:560,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara02,base:motion/motion01,motion:def,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:03,file6:none,show:true,hide:false,id:none,x:890,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:200,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:390,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:200,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara04,base:motion/motion01,motion:def,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:06,file6:none,show:true,hide:false,id:none,x:1140,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:530,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:300,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara05,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:140,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:520,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:300,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara06,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:510,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:300,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara07,base:motion/motion01,motion:def,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:01,file6:none,show:false,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:500,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM12,loop:infinity,vol:100,pan:50,time:1000,delay:0,seek:0,voltype:bgm
^se01,file:none,loop:false,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se
^se02,file:none,loop:false,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦:$4,wait:click:300,pri:990,bgcolor:$000000,autowait:true





\end





\cal,AVG_SceneOnSkip=0




















































％v_asa0505
【小倉朝日】
「湊様。私は教室へ残ることにします」
^chara07,file5:00







^effect,motion:横衝撃
^se01,file:SE813





％v_lun0393
【桜小路ルナ】
「馬鹿」
^chara01,file2:L_,file5:05




％v_asa0506
【小倉朝日】
「いたっ」
^chara07,file5:17







^effect,motion:横衝撃
^se01,file:SE813





％v_lun0394
【桜小路ルナ】
「言う」
^chara01,file5:08
^chara02,file5:07
^chara04,file5:07




％v_asa0507
【小倉朝日】
「ひうっ」
^chara07,file5:12







^effect,motion:横衝撃
^se01,file:SE813





％v_lun0395
【桜小路ルナ】
「な」
^chara01,file4:0_




％v_asa0508
【小倉朝日】
「きゃんっ！」
^chara07,file5:14





　ルナ様の人差し指が僕の鼻の頭を弾いた。出だしは女の子っぽい悲鳴を忘れていたから途中で修正した。





％v_lun0396
【桜小路ルナ】
「朝日、君の主人は誰だ。そしてその主人は、君にどうしろと言った」
^chara01,file2:S_,file4:2_,file5:05
^chara04,file5:02




％v_asa0509
【小倉朝日】
「申し訳ありません。万が一ルナ様の身に何か起こってはいけないと、側を離れたくありませんでした」
^chara07,file5:04
^se01,file:none





％v_lun0397
【桜小路ルナ】
「私は子どもか。もういい、命令する。湊・七愛両名と共にマーケティングへ行け。私になったつもりで、オリジナルのレポートを作成しろ」
^chara01,file4:0_,file5:01




％v_asa0510
【小倉朝日】
「畏まりました」
^chara07,file5:03





　ルナ様にここまではっきりと言われては仕方ない。筆記用具とメモを鞄に入れて出かける準備を整えた。
^chara02,file5:00





％v_lun0398
【桜小路ルナ】
「悪いな湊、よろしく頼む」
^chara01,file5:00





％v_min0340
【柳ヶ瀬湊】
「うん、朝日なら全然。ね、七愛」
^chara02,file4:2_,file5:04











％v_nan0036
【名波七愛】
「…………」
^chara04,file5:08





％v_min0341
【柳ヶ瀬湊】
「じゃあ行こう！」
^message,fontsize:29:29
^chara02,file2:M_,file4:0_
^se01,file:SE108






^message,fontsize:24:24





　湊は返事を求めたというよりも、名波さんに念を押しただけみたいだ。廊下に向けて先陣を切った。
^chara02,file0:none
^chara04,file0:none





^sentence,fade:cut
^chara01,file4:2_





^sentence,wait:click:50
^chara01,x:515,ay:50,time:100





％v_lun0399
【桜小路ルナ】
「……あ、そうだ朝日。言いわすれたことがあった」
^chara01,x:640,ay:0,time:200




％v_asa0511
【小倉朝日】
「はい」
^chara07,file5:00





　殿を務めていた僕にしか聞こえなかったのか、湊と名波さんは振り返らずに廊下へ向かってしまった。




％v_asa0512
【小倉朝日】
「なんでしょう、ルナ様」
^chara07,file5:06





％v_lun0400
【桜小路ルナ】
「鼻をつついて邪険にしてしまったが、朝日の心遣いは嬉しかった」
^chara01,file5:01





％v_lun0401
【桜小路ルナ】
「守るというよりも、私を一人にさせないため、残ろうとしたんだろう？　だが八千代もいるし心細くはない」
^chara01,file4:0_,file5:00




％v_asa0513
【小倉朝日】
「あ……はい」
^chara07,file5:01





％v_lun0402
【桜小路ルナ】
「私は外へ出られないからな。頼む」
^chara01,file4:2_,file5:01




％v_asa0514
【小倉朝日】
「は、はい。ご期待に添えるよう努力いたします。ありがとうございます、お優しいルナ様」
^chara01,file0:none
^chara07,file5:08











　ルナ様は優しい……最後に僕のフォローまでしてくれるなんて。
^chara07,file0:none





　ルナ様のために彼女の納得のいくレポートを作りたい。ルナ様のために尽くしたい。そう思わされた。





　反省しつつ廊下へ向かう途中で振りかえると、ルナ様は自分の席で、ぽつんとデザイン画を描きはじめていた。
^se01,file:SE305





^message,show:false
^music01,file:none
^se01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/シャッター縦,rep0:bg/EC01






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
