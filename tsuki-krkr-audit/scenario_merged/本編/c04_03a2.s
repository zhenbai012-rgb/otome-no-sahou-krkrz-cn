@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"寒い（心が）","４月下旬"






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





^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦:$4,wait:click:300:0,pri:990,bgcolor:$000000,autowait:true
^bg01,file:bg/BG13a,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^bg02,clear:def,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:100,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^bg03,clear:def,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:700,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^bg04,clear:def,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:800,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^effect,clear:def,file:effect/effect01,motion:def,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^chara01,clear:def,base:motion/motion01,motion:def,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:01,file6:none,show:true,hide:false,id:none,x:390,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:560,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara02,clear:def,base:motion/motion01,motion:def,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:03,file6:none,show:true,hide:false,id:none,x:890,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:200,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,clear:def,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:390,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:200,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara04,clear:def,base:motion/motion01,motion:def,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:06,file6:none,show:true,hide:false,id:none,x:1140,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:530,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:300,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara05,clear:def,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:140,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:520,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:300,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara06,clear:def,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:510,addpri:0,align:center:bottom,time:100,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:300,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara07,clear:def,base:motion/motion01,motion:def,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:01,file6:none,show:false,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:500,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,clear:def,file:BGM12,loop:infinity,vol:100,pan:50,time:1000,delay:0,seek:0,voltype:bgm
^se01,clear:def,file:none,loop:false,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se
^se02,clear:def,file:none,loop:false,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se





\end





\cal,AVG_SceneOnSkip=0




















































％v_asa0515
【小倉朝日】
「わかりました。湊様に同行させていただき、お店を見て回ってきます」
^chara07,file5:00





％v_lun0403
【桜小路ルナ】
「うん、そうしてくれ。任せる」
^chara01,file5:00





　ルナ様は席へ着き、デザイン画を描く準備を始めた。八千代さんが黙っているところを見ると、メイドに任せれば本人が行かなくても構わないみたいだ。
^chara01,file0:none
^se01,file:SE309





^sentence,wait:click:200
^chara02,x:640,time:200





％v_min0342
【柳ヶ瀬湊】
「よし行っこう！　我が友朝日！」
^chara02,motion:頷く,file2:M_,file5:04




％v_asa0516
【小倉朝日】
「はい。よろしくお願いします」
^chara07,file5:06
^se01,file:none





^sentence,fade:cut
^chara04,file5:02





％v_nan0037
【名波七愛】
「七愛はよろしくされたくない」
^chara04,x:890,time:300





％v_min0343
【柳ヶ瀬湊】
「こ、こら七愛！　そろそろ朝日と仲良くしなさい！」
^chara02,file2:S_,file4:2_,file5:05





^sentence,fade:cut
^chara02,file5:03





^sentence,wait:click:350
^chara02,x:390,time:300





％v_nan0038
【名波七愛】
「お嬢様……これでも七愛は、精一杯仲良くしているつもりです……そう、犬と猿程度には」
^chara04,file5:03




％v_asa0517
【小倉朝日】
「うう、犬猿の仲ですか。でも私たちの場合は名波さんの方が圧倒的に強いので、ハブとマングースですね」
^chara07,file5:13





％v_min0344
【柳ヶ瀬湊】
「あ、面白い。朝日、いまの上手い上手い」
^chara02,file5:04




％v_asa0518
【小倉朝日】
「あ、あは」
^chara04,file5:05
^chara07,file5:08





　湊が誉めてくれた。笑いを取れたのはちょっぴり嬉しかった。








^music01,clear:def






％v_nan0039
【名波七愛】
「ブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツ」
^message,fontsize:9:9
^chara04,file5:08





　わああああ、隣で名波さんがぶつぶつ言ってるうううぅ。
^message,fontsize:24:24
^music01,file:BGM23





％v_min0345
【柳ヶ瀬湊】
「えー、面白かったよ。じゃあ七愛もなにか面白いこと言ってみて」
^chara02,file4:0_





％v_nan0040
【名波七愛】
「申し訳ありません、七愛は他の何よりも面白いことを言うのが苦手です……湊お嬢様を楽しませることができない七愛をお許しください……七愛は役に立たないつまらない女です……」
^chara04,file5:06





^sentence,fade:cut
^chara02,file4:2_,file5:03
^se01,file:SE104





^sentence,wait:click:100
^chara02,x:490,time:100





^sentence,wait:click:200
^chara02,x:390,time:200





^sentence,wait:click:100
^chara02,x:440,time:100





^sentence,wait:click:100
^chara02,x:390,time:100





^sentence,wait:click:100
^chara02,x:440,time:100





％v_min0346
【柳ヶ瀬湊】
「や、や、ごごごめん、そんなつもりなかったよ！　いいよいいよ、私ぜんぜん七愛のこと好きだから！　別に面白いこととか無理して言わなくていいよ！」
^chara02,x:390,time:100





　湊は名波さんに優しい……というか甘かった。
^se01,file:none





％v_nan0041
【名波七愛】
「はあ……湊お嬢様に『好き』と言っていただけた……せめてそこの小倉さんよりは、面白いことを言えるように努力いたします……『ハブとマングース』」
^chara04,file5:07




％v_asa0519
【小倉朝日】
「ごめんなさいっ！　上手くないから言いなおさないでください！」
^chara07,file5:10





％v_nan0042
【名波七愛】
「『ハブとマングース』ウウウゥ？　面白いですよ？　アーッハハー！」
^chara04,file5:08




％v_asa0520
【小倉朝日】
「うううぅ……！」
^chara07,file5:32





　ちょっと上手いこと言ったつもりだったのに、泣きたくなるほど恥ずかしくなってきた。酷いよ名波さん。





％v_min0347
【柳ヶ瀬湊】
「ちなみにマングースって何目何科？」
^chara02,file4:0_,file5:00





％v_nan0043
【名波七愛】
「何目何科？」
^chara04,file5:02




％v_asa0521
【小倉朝日】
「ネ、ネコ目マングース科です」
^chara07,file5:00





％v_min0348
【柳ヶ瀬湊】
「じゃあ朝日は何目何科？」
^chara02,file4:2_,file5:01





　一度スベってる環境で、とんでもなく難しいお題が来た。





％v_nan0044
【名波七愛】
「何目何科？」
^chara04,file5:04





　見る者全てを嘲笑うかのような表情で名波さんが尋ねてきた。うう、湊の馬鹿。酷すぎる。












％v_asa0522
【小倉朝日】
「す、水金地火目、土天冥科ぃです」
^message,fontsize:18:18
^chara07,file5:08






^message,fontsize:24:24





^sentence,fade:cut
^chara04,file2:M_,file5:07





％v_nan0045
【名波七愛】
「え？　え！？　なに？　なになに！？」
^chara04,motion:ぶるぶる永久,speed:200





^chara04,motion:0





％v_nan0046
【名波七愛】
「七愛はよく聞こえない！　もう一回！」
^chara04,file2:L_




％v_asa0523
【小倉朝日】
「ごめんなさああああい！」
^message,fontsize:29:29
^effect,motion:振動継続,value1:10,value2:0,value3:30
^chara07,file5:32





　普段は声が小さいのに、名波さんはこのときばかりはと割れ鐘のような声を出して尋ねてきた。
^message,fontsize:24:24
^effect,motion:def





　でも謝っても許してもらえなくて、駄ギャグをもう一度言わされた。湊はずっと笑ってくれていた。
^chara02,file4:0_,file5:04
^chara04,file2:S_,file5:00





　しかもよく見たら、教壇にいる八千代さんもくすりと笑ってくれていた。ありがとうございます。





^message,show:false
^music01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/シャッター縦,rep0:bg/EC01






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none
^chara02,file0:none
^chara04,file0:none
^chara07,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
