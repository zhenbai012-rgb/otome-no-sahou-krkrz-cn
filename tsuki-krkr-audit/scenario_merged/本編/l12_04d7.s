@@@AVG\header.s
@@MAIN







^checkpoint,0

\scp,sys	\n2,0,"主従契約完了の証"
\scp,sys	\n2,1,"１２月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07c","桜小路ルナ"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then





^include,allset






^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG07c,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg02,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg03,file:ev/LUN19D,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:700,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg04,file:effect/フラッシュH,motion:0,show:false,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:800,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^effect,file:effect/effect01,motion:縦衝撃,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^chara01,base:motion/motion01,motion:def,file0:ルナ/,file1:LUN_,file2:L_,file3:0_,file4:0_,file5:18,file6:none,show:false,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:560,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara02,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara04,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:530,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara05,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:520,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara06,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:510,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara07,base:motion/motion01,motion:def,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:21,file6:none,show:false,hide:true,id:none,x:1100,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:500,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM42,loop:true,vol:100,pan:50,time:800,voltype:bgm
^se02,file:none,loop:true,vol:200,pan:50,time:800,voltype:se





\end





\cal,AVG_SceneOnSkip=0










































































^savefilter,1





　自分が辛くてもたった一度きりのことだし、あんなに目を輝かせてくれていたルナ様の楽しみを優先してあげたい……！
^face,show:false




％v_asa3482
【小倉朝日】
「ル……ルナ様っ！」





　僕は意を決して声を発した。





％v_lun6351
【桜小路ルナ】
「どうした？　このまま気持ちよくしてあげるつもりだ」




％v_asa3483
【小倉朝日】
「そ、それは嬉しいのですが、せっかくルナ様が楽しみにしていた……その」





％v_lun6352
【桜小路ルナ】
「ん？」




％v_asa3484
【小倉朝日】
「このまま達したら、もう体力残ってません……初体験、できません」





【桜小路ルナ】
「…………」
^bg03,file:ev/LUN19C





　ぴたりとルナ様の手の動きが止まった。僕の後ろの部分よりずるりと指を抜きだす。





％v_lun6353
【桜小路ルナ】
「君、嫌だったんじゃなかったのか」
^bg03,file:ev/LUN19D




％v_asa3485
【小倉朝日】
「はい？」





％v_lun6354
【桜小路ルナ】
「嫌だったんじゃないのか。黙っていれば、このまま流すこともできたのに」




％v_asa3486
【小倉朝日】
「はい……正直、怖いですし、痛いのも嫌です。他のひとなら耐えられません」




％v_asa3487
【小倉朝日】
「ですがルナ様なら……ルナ様のことは心からお慕いしているので、私を独占したいというのなら、全てを捧げても構いません」




％v_asa3488
【小倉朝日】
「恥ずかしいですが、きっと初めての体験をする女性はこんな気持ちなのでしょう。もちろんルナ様もそうだったと思います」




％v_asa3489
【小倉朝日】
「それなら私にも自分にできることを全部させてください……」





【桜小路ルナ】
「…………」





　ルナ様は無言で僕の下半身を抱きしめた。熱い息が伝わってきた。





％v_lun6355
【桜小路ルナ】
「君は本当に私のことが好きだなー……」




％v_asa3490
【小倉朝日】
「はい。普通なら逃げだしそうなことでも耐えられます」





％v_lun6356
【桜小路ルナ】
「ありがとう、嬉しい。君の告白を無駄にしないために、今から君の全てを奪う」





　ルナ様はごそごそと紙袋を用意し、僕に指示をして仰向けに寝っ転がらせた。
^sentence,fade:rule:500:wipe_09:$00
^bg03,show:false





　天井を見ながら思う。染みってどこにあるのかな。








^message,show:false





^sentence,fade:anime:$timeshutter:アニメーション/シャッター夜_縦:$00
^bg03,file:ev/LUN20A,show:true





％v_lun6357
【桜小路ルナ】
「では始める」





　ルナ様は手術でも始めるような口調だった。





　こんな格好をさせられて、今すぐ死にたい。好きなひとの前で、これ以上ないほどの屈辱的な体勢だ。





　でもルナ様のものになると自分に言い聞かせると、不思議なくらい気持ちが落ちついた。





　手には何かとんでもないものを持っている。あれが僕の体内へ入るんだろう。




％v_asa3491
【小倉朝日】
「ただひとつだけ疑問なのですが、それはどこで手に入れたのでしょう？」





％v_lun6358
【桜小路ルナ】
「どこって……専門店で。ヅラと帽子とサングラスを装備して私が買ってきた」




％v_asa3492
【小倉朝日】
「ルナ様が！？」
^message,fontsize:36:36
^effect,motion:振動,value1:50,value2:50
^se01,file:SE810





　僕はこんな体勢なのに首を何度も横に振った。それはいけませんという意思を何度もルナ様に見せた。
^message,fontsize:24:24
^se02,file:SE221




％v_asa3493
【小倉朝日】
「いけません……桜小路ルナ様ともあろうお方が、そのような店に……」





％v_lun6359
【桜小路ルナ】
「君はそればっかりだな。まあ私を神聖視するのはいい。気分は悪くない。だが君との初体験にこれは必要だ」





％v_lun6360
【桜小路ルナ】
「通販で買ったら八千代にバレるだろう。それと君を苦しませないための知識も必要だったんだ」




％v_asa3494
【小倉朝日】
「それなら私に言いつけていただければ、自分で買ってきましたのに」
^se01,file:none
^se02,file:none





％v_lun6361
【桜小路ルナ】
「いや……それは気の毒だろう。囚人の穴掘りどころか、死刑囚に自分が一番痛い思いをすると思われる処刑道具を作れと命じるようなものじゃないか」





％v_lun6362
【桜小路ルナ】
「ただひとつ申し訳ないのは、これは君が女性だと思っていたときに買ったものだ」





％v_lun6363
【桜小路ルナ】
「だから大きい。前用と後ろ用はきちんと別に売っているらしい。後ろはまた別の機会にと思っていたから買っていない。少々キツいかもしれないが許して欲しい」




％v_asa3495
【小倉朝日】
「はい……ルナ様の為なら」





％v_lun6364
【桜小路ルナ】
「それと無茶を言うが、できれば最初はかわいい声をあげて欲しい。あまりに痛々しいと、さすがに続けられなくなる」





　ルナ様は僕の後ろの穴へとろりとした液体を垂らした。ローションだ。




％v_asa3496
【小倉朝日】
「あ……」





％v_lun6365
【桜小路ルナ】
「やはり怖いか？」




％v_asa3497
【小倉朝日】
「恐怖は伴うものだと覚悟していました。あとはその……ルナ様の優しさをいただければ、何事にも耐えられます」





％v_lun6366
【桜小路ルナ】
「愛している。この先いかなる未来があろうとも、今この胸にある気持ちだけは本物だ」





　ルナ様の指が僕の体内へ刺さり、優しく左右に動き、その入り口を拡げた。




％v_asa3498
【小倉朝日】
「あの、ルナ様。ショーの前日、私を部屋まで迎えに来てくれたこと。私にとって、あの光景が恋人としての一番の思い出です」





％v_lun6367
【桜小路ルナ】
「私は君とのファーストキスだ。涙をこらえるのに必死だったな」





　ルナ様は手の中のものにキスをして、たっぷりと舌を這わせ、自らの唾液を付着させた。自分の体の一部だ、という意思表示だろう。




％v_asa3499
【小倉朝日】
「もちろんショーで優勝したときは別です。ただ二人だけの思い出となると別に、あの」





％v_lun6368
【桜小路ルナ】
「朝日」





　ルナ様が僕の入り口にぴたりと先端をくっつけた。





％v_lun6369
【桜小路ルナ】
「もう一度言う。愛している」





　僕の恋人である主人はとても優しく笑った。優しく、とても怪しく淫靡な微笑みだった。




％v_asa3500
【小倉朝日】
「わ、私もルナ様のことがっ――」





^effect,motion:フラッシュ点滅






^message,show:false
^bg03,file:ev/LUN20B




％v_asa3501
【小倉朝日】
「――～～～ああああぁぁぁっっ！」





　意地でも痛みの伴う悲鳴はあげなかった。ルナ様は「かわいい声がいい」と言ったからだ。




％v_asa3502
【小倉朝日】
「はっ……ふあっ……ああぁ……ルナ様……」





％v_lun6370
【桜小路ルナ】
「思った以上にすんなり入った。おめでとう、これで先端だ」





　ルナ様はそれの底辺に手のひらを当てて、ぐいと押しこんだ。事前の準備が良かったのか、あれだけ大きいと思っていたものが、僕が想像していたよりすんなり入った。





％v_lun6371
【桜小路ルナ】
「あと朝日かわいい。それじゃ、もう少し我慢して欲しい」





　ぐいぐいと押しこんでくるルナ様。痛いとは思うけど、耐えられないほどじゃない。





　むしろ初体験のときに血が出たルナ様に比べれば……楽なんじゃないだろうか。





％v_lun6372
【桜小路ルナ】
「はい、初体験完了」





　ルナ様の声になんとか顔をあげてみれば、あれだけ大きかったものがずっぽりと入ってしまっている。




％v_asa3503
【小倉朝日】
「お、終わったんですね……嬉しいです。これで全て奪っていただけて、正真正銘ルナ様のものですね」





％v_lun6373
【桜小路ルナ】
「いいのか、自らそんなことを認めて」




％v_asa3504
【小倉朝日】
「はい。後悔することなど何もありません。ただ愛しいだけです」











％v_lun6374
【桜小路ルナ】
「愛い奴……大丈夫か？　痛くはないか？」




％v_asa3505
【小倉朝日】
「はい。圧迫感はありますが、痛みはそれほどでもありません。ルナ様との繋がりが嬉しいので」





　その言葉は喜んでもらえたのか、ルナ様は僕の体をそっと撫でた。





％v_lun6375a
【桜小路ルナ】
「ああ……なんだろう、この征服感にも支配感にも似た圧倒的な独占欲……これで朝日が身も心の完全に自分のものだと思うと、恍惚のあまり軽く昇天してしまいそうだ」





％v_lun6376
【桜小路ルナ】
「くっ、いまこんなときに、むくむくと衣装のアイデアが出ては消えていくのが憎いっ……！　私の人生の中でも最大級の想像力の解放だ。だがここで終わらせるわけにはいかないから、アトリエには行けないっ……！」





　ルナ様は僕に差したままの状態で、むんずと大切なものを握った。





　完全に萎れていただけど、ルナ様に握られたことで幾分の硬さを取りもどす。




％v_asa3506
【小倉朝日】
「ルナ様、ルナ様のデザインは兄も宝だと言っていたので、もしこれはというものが浮かんだら、私はこのままにしてデザイン画を描きに行っても……」





％v_lun6377
【桜小路ルナ】
「今の私には後世に残るデザインより君の方が大切だ」





　ごしごしとルナ様が僕の体を摩擦し始めた。




％v_asa3507
【小倉朝日】
「はっ、んんっ……そんな、ルナ様が、服飾のことより大切なもの……なんて……んっ！」





％v_lun6378
【桜小路ルナ】
「今はな。愛が勝る。ところでかわいいな君」




％v_asa3508
【小倉朝日】
「はっ、あっ、ううっ……んっ、はあっ、あ、ああっ……」





　ここへ至るまでの責めで充分準備が出来ていたことと、ルナ様の手の動きが思った以上に僕を刺激して、すぐに体が昂ぶってきた。





％v_lun6379
【桜小路ルナ】
「私の為に、意識して声を出してくれたのか？　もうなんか君、私が何をすれば悦ぶか熟知してるな」





　声の出し方は、ルナ様の初体験のときの真似をしてるだなんて言えない……意識して出さないと声なんて出ないから。




％v_asa3509
【小倉朝日】
「は、はいっ……これからも、お側にいたいのでっ……んっ！」




％v_asa3510
【小倉朝日】
「はっ……ル、ルナ様のパートナーとして、型紙を引いていきたいので……んんっ！　見捨てられたくありませんっ……ふあっ……！」





％v_lun6380
【桜小路ルナ】
「私が君を捨てることはない。何があってもだ」




％v_asa3511
【小倉朝日】
「ルナ様は天才なので……ぁ……私より優れたパタンナーを見つけるかもしれません……でも、技術を磨いて、身体もお尽くしいたしますから……」




％v_asa3512
【小倉朝日】
「どうか、末永く愛してくださいっ……あ！　あぁぁああっ！」





　ルナ様の手がいよいよ高速になってきた。もうこれ以上は我慢できない。




％v_asa3513
【小倉朝日】
「ル、ルナ様……はっ、ああっ、ふっ……」





％v_lun6381
【桜小路ルナ】
「ん？　どうした？」




％v_asa3514
【小倉朝日】
「あ、あの、このままというのは構わないのですが……その、この角度だと……んっ！」





％v_lun6382
【桜小路ルナ】
「うん、顔にかかるな」




％v_asa3515
【小倉朝日】
「…………」
^se01,file:SE134





　最初からそのつもりだったんだと悟った僕は、ルナ様の手に身を委ねた。




％v_asa3516
【小倉朝日】
「はっ、あ、ああっ……ううぅ、うっ、はっ、はあっ……」





　うぅ……こんな状態なのに気持ちいい。心も身体も開発されて、ルナ様の物になっていくことを自覚してる。




％v_asa3517
【小倉朝日】
「ふあっ、あ、あああっ……！　うっ……やっ、あ、あああっ！」





　もういっそ……これからもルナ様から好きなように扱われたいと思うくらい……。




％v_asa3518
【小倉朝日】
「ああ、あああっ……ルナ様、あ、あああっ……もちませんっ……！」





％v_lun6383
【桜小路ルナ】
「充分だ。君の愛をこれでもかと思うほど受けとった」
^se01,file:none





　ルナ様は僕の身体にキスをした。そしてどういうつもりか刺さったものを抜いていく。







^effect,motion:フラッシュ点滅2




％v_asa3519
【小倉朝日】
「はっ、はあっ、あっ……ううっ、あっ、はああっ……もうっ……！」





％v_lun6384
【桜小路ルナ】
「朝日。本日最後の命令だ」











％v_asa3520
【小倉朝日】
「は、はいっ……」
^effect,motion:フラッシュ点滅2





　止めの瞬間。ルナ様は僕の先端を握ると同時に、しっかり一度抜きかけたものを一番奥まで挿しこんだ。





％v_lun6385
【桜小路ルナ】
「イけ」





^message,show:false
^effect,motion:フラッシュ点滅2








^effect,motion:フラッシュ点滅2




％v_asa3521
【小倉朝日】
「ああああっ！　ああ、あっ！　ああああああああ――っ！」
^bg03,file:ev/LUN20C





　今日は既に一度出しているにも関わらず、僕は自分の顔に汚れたものが到達してしまうほどに噴きだした。





　一応、顔は背けたものの、せいぜい正面からの直撃が横からで済んだ程度のもので、自分で自分を汚した事実に変わりはなかった。






^message,show:false
^bg03,file:ev/LUN20D




％v_asa3522
【小倉朝日】
「はっ……はあ、はっ……ルナ様……」





【桜小路ルナ】
「…………」




％v_asa3523
【小倉朝日】
「ルナ様、苦しかったですが、ルナ様の為さることでしたから気持ちよく思いました……ルナ様？」





％v_lun6386
【桜小路ルナ】
「いや……」




％v_asa3524
【小倉朝日】
「大丈夫ですか？　何があったのですか？」





％v_lun6387
【桜小路ルナ】
「大宇宙の真理を掴んだ」




％v_asa3525
【小倉朝日】
「は？」





％v_lun6388
【桜小路ルナ】
「最後の瞬間の朝日の顔がかわいすぎて、私の脳裏に神々が纏うべき衣服の構想が垣間見えた」




％v_asa3526
【小倉朝日】
「…………」
^se01,file:SE811





　僕のご主人様が壊れてしまった。





％v_lun6389
【桜小路ルナ】
「しかしそれは閃光の如く、まさに刹那の輝きとして瞬いただけで消えてしまった。同じものを見るには、朝日の初体験を再び奪わなければいけないが、それはもう無理だ」





％v_lun6390
【桜小路ルナ】
「こんなことは初めてだ。よほど朝日が好きなんだな私は。あの映像を脳裏に留めておけなかった自分が悔やまれる」





　普通、壊れるのはこんなことされた僕だと思うんだけどな。
^se01,file:none





％v_lun6391
【桜小路ルナ】
「まあいいか……いずれ、また違う映像が見られるかもしれないしな」





％v_lun6392a
【桜小路ルナ】
「というわけで、君が最高の表情を浮かべると、私は神憑り的な発想が降りてくる。これからもよろしく頼む」




％v_asa3527
【小倉朝日】
「いえあの……できれば今日の一度で」





％v_lun6393
【桜小路ルナ】
「いや、これからもするが？　私が君のことをどれだけ好きだと思ってる」




％v_asa3528
【小倉朝日】
「…………」





　本当に酷いひとだ。





　好きだと言われればそれだけで僕はもう逆らうことができない。思わずこくんと頷いてしまった。





％v_lun6394
【桜小路ルナ】
「フゥー……もしかしたら、私にはサドっ気があるのかもしれないな」





　この期に及んでなにを言ってるんですかルナ様……。





　あなたは正真正銘のサドです……サド「っ気」ではなく、マルキ・ド・サドを佐渡ヶ島の海岸に放りすてて一人で新潟へ帰るレベルのサドです……自覚してください……。





％v_lun6395
【桜小路ルナ】
「さてそれじゃあこのままの顔なのもかわいそうだし……二人でシャワーを浴びにいきたいな」




％v_asa3529
【小倉朝日】
「はい……そうしたいです」





％v_lun6396
【桜小路ルナ】
「でも、とりあえず疲れたし一旦寝るか。誰か来ても困るから、浴室は深夜に行こう。顔を拭くだけで我慢してくれ……さ、こっちを向け」










％v_asa3530
【小倉朝日】
「はい、手ずから拭いていただけるだけで充分です。ありがとうございます、お優しいルナ様」











^message,show:false





^sentence,fade:rule:500:wipe_09:$00
^bg01,file:bg/BG07c
^bg03,file:none





^savefilter,0





　僕の顔を起こしたルナ様は、そっとキスをしてくれた。まだ顔が汚れてるのに。





「君の顔を汚れてるなんて思わない」と言ってくれた。僕は幸せです。





　でもこの後すぐ遊星に戻れるかとても不安です……恥ずかしくて顔が見られません……。












^message,show:false
^music01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/シャッター縦,show:false,pri:900,rep0:bg/EC02






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,シャッターエンド2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
