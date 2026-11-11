@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"へくちん","４月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13a","桜小路ルナ／ユルシュール／花之宮瑞穂／サーシャ"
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
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦:$4,wait:click:300,pri:990,bgcolor:$000000,autowait:true











\end





\cal,AVG_SceneOnSkip=0
















































^bg01,file:bg/BG13a





　うん。やっぱりルナ様のモデルは僕が務めよう。




％v_asa0687
【小倉朝日】
「ユルシュール様、せっかくご指名いただいたのに申し訳ありませんが、やはり私はルナ様のメイドとしての役割を全うしたいと思います」
^face,file:朝日/ASA_F_0_0_00





％v_ufj0293
【ユルシュール】
「あら、そうですの。私は別に朝日でもサーシャでも構いませんわ。ただ、あの二人を説得できますの？」
^chara02,file5:00




％v_asa0688
【小倉朝日】
「やってみます」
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





　既に指示を始めているルナ様の元へ近付いた。その足元でサーシャさんが寝転がりながら、アルカイック・スマイルを浮かべていた。
^message,show:false
^music01,file:BGM01




％v_asa0689
【小倉朝日】
「ルナ様」
^chara02,show:false
^face,file:朝日/ASA_F_0_0_06





％v_lun0429
【桜小路ルナ】
「ん？　どうした朝日。君はユーシェのモデルを務めるんじゃなかったのか？　何も強制されて嫌なポーズをとる必要はない」
^chara03,file5:09





　声を掛けた時点で、僕は半ば降参してるようなものなのに。ルナ様は意地悪だ。
^chara04,motion:ぷるぷる,speed:300




％v_asa0690
【小倉朝日】
「あの、全裸は無理ですが、ゴヤでもグレコでもベラスケスの絵でもルナ様の希望するポーズをとります。だから私をモデルにしてください」
^face,file:朝日/ASA_F_0_0_01





％v_lun0430
【桜小路ルナ】
「とても気分がいい」
^chara03,file5:00





　降参どころか降伏の体をなした僕の言葉を受けいれて、ルナ様は優しげに微笑んだ。
^chara04,motion:ぷるぷる,speed:300





^chara03,file4:0_,file5:04
^chara04,file0:none





％v_lun0431
【桜小路ルナ】
「安心しろ。最初から私の付き人の肌を赤の他人に見せるつもりはない」
^bg01,x:640,time:300
^chara02,file0:none,x:640,time:300
^chara03,x:640,time:300




％v_asa0691
【小倉朝日】
「ありがとうございます、お優しいルナ様」
^face,file:朝日/ASA_F_0_0_06





％v_lun0432
【桜小路ルナ】
「ただし朝日の困る顔は見たい。というわけで足だけで妥協する」
^chara03,file5:00




％v_asa0692
【小倉朝日】
「こう……いう感じで」
^face,file:朝日/ASA_F_0_0_04





　以前にさせられたように、ぎりぎり下着が見えない位置までスカートを持ちあげてみた。一部の女生徒が「きゃっ」と声をあげた。
^se01,file:SE207





　あ、でも、今は居ないからいいけど、来週には湊の前でこのポーズをしないといけないんだ。ルナ様のデッサンが終わるまで、この格好は続く。





　でも今さら引けないし、このままで描いてもらうしかないかなあ。
^se01,file:none











％v_miz0150
【花之宮瑞穂】
「わあ朝日、かわいい。アイドルの写真集の１ページみたい」
^face,file:花之宮瑞穂/MIZ_F_0_1_19











％v_ufj0294
【ユルシュール】
「ス、スカートを持ちあげさせて、学校で何を始めるつもりなんですの、この二人は」
^face,file:ユルシュール/UFJ_F_0_0_03





％v_lun0433
【桜小路ルナ】
「私は朝日を恥ずかしがらせたかっただけで、同性愛のケはない。もっとも男性相手にもケはないつもりだ。つまり恋愛に興味がない」
^chara03,file5:02





％v_lun0434
【桜小路ルナ】
「ただし朝日の困った顔は、私の創作意欲を刺激する。これはとても重要なことで、クリエイティブな発想を求められる私には、日々の活力として必要なものだ」
^chara03,file5:04





％v_ufj0295
【ユルシュール】
「もっともらしい理屈をつけたところで、あなたたちが変態に見える事実は変わりませんわよ」
^face,file:ユルシュール/UFJ_F_0_0_03





％v_lun0435
【桜小路ルナ】
「そちらも大概だと思うが。これからユーシェは、涅槃の境地に達したサーシャをデッサンするんだぞ？」
^chara03,file4:2_,file5:00





％v_sbj0041
【サーシャ】
「うふ。綺麗に描いてくださいね、お嬢様」
^face,file:サーシャ/SBJ_F_0_0_05





％v_ufj0296
【ユルシュール】
「え、この仏像のように横たわった半裸のサーシャを私が描くんですの？　この変態ポージングを……私が？」
^face,file:ユルシュール/UFJ_F_0_1_03











　ユルシュール様は寝転がるサーシャさんを見て、しばらく途方に暮れていた。ルナ様の言うとおり、スカートをたくし上げてる僕よりも、半裸のサーシャさんの方が見た目的には問題があると思う。





％v_lun0436
【桜小路ルナ】
「さ、それじゃ私たちも始めるか」
^chara03,file4:0_




％v_asa0693
【小倉朝日】
「あの、やはりこのポーズのままで？　スカートを摘むと思っていたより重たくて……うっかり手を離しては、ルナ様のデッサンの邪魔になるのではないかと不安です」
^face,file:朝日/ASA_F_0_0_01





％v_lun0437
【桜小路ルナ】
「私が下半身を描く時だけ持ちあげればいい」
^chara03,file5:01




％v_asa0694
【小倉朝日】
「はい」
^face,file:朝日/ASA_F_0_0_00





　とりあえず疲れるまでは、スカートを持ちあげたままでいることにした。






^sentence,fade:rule:800:wipe_08:$00
^message,show:false
^bg01,file:ev/LUN04A
^bg02,file:none
^chara03,file0:none





　でもよく考えたら、こうしてじっと見つめられるのは危険かもしれない。授業だからモデルを務めるのは、どのみち仕方ないことなんだけど。
^message,show:false





　今までバレなかったのが不思議なくらいだけど、どうしたって僕は男なんだ。こうして観察されると、思わぬところでボロが出るかもしれない。





　ルナ様の特徴的な色をした瞳に見つめられると、全てを見透かされそうで怖い……。





％v_lun0438
【桜小路ルナ】
「朝日、そう不安そうな顔をするな。私はデッサンに自信がある。決して元よりブサイクには描かない」





　不安の理由を勘違いされてるし……むしろ都合が良いから助かるけど。





％v_lun0439
【桜小路ルナ】
「私は昔から表に出ない子だったからな。一人でもできることを探して、一時期はデッサンにハマっていた。部屋の中にあるものを手当たり次第になんでも描いたものだ。孤独も悪い面ばかりではないのだな」




％v_asa0695
【小倉朝日】
「へくち」
^effect,motion:横衝撃,mulcolor:$FFFFFF





％v_lun0440
【桜小路ルナ】
「君は。人がそこそこ浸って思い出話をしていたのに、くしゃみをして気分を台無しにするな」




％v_asa0696
【小倉朝日】
「申し訳ありません。ですがスカートを持ちあげて寒かったもので。生理現象はお許しください」






^message,show:false
^bg01,file:ev/LUN04B





％v_lun0441
【桜小路ルナ】
「頭に来た。鼻毛描いてやれ」
^message,show:false




％v_asa0697
【小倉朝日】
「お許しください。へくち」
^effect,motion:横衝撃





％v_lun0442
【桜小路ルナ】
「くっ、またくしゃみを……！」





　ルナ様の筆運びが荒くなった。メンタル面は崩れやすいのかもしれない。




％v_asa0698
【小倉朝日】
「あ、それで話の続きですが、どのようなものをデッサンされていたのですか？」






^bg01,file:ev/LUN04A





％v_lun0443
【桜小路ルナ】
「ん？　そうだな、部屋の中にあるものは何でも描いた。欲しい玩具があれば大抵のものは与えられたし、時間も無駄にあったからな。年相応にぬいぐるみも買ってもらったし、ゲーム機のような機械類もあった」





％v_lun0444
【桜小路ルナ】
「ただ、生物だけはほとんど描かなかったな。私の肌に傷を付けるわけにはいかないから、ペットは与えられなかったんだ。むろん人間なんて、幼い頃の私は接する機会がほとんどなかった」




％v_asa0699
【小倉朝日】
「ルナ様……その時に私が居れば」





％v_lun0445
【桜小路ルナ】
「しんみりした話にするな。そういうことが言いたかったわけではなく、私はデッサン力がそこそこあるという自慢だ」





％v_lun0446
【桜小路ルナ】
「ただ、まあ、なんだろう。人物を描くのは静物……静かな物の方だ。静物を描くよりも、常に表情が変わるから楽しいな。ふふ、ありがとう朝日」




％v_asa0700
【小倉朝日】
「へくち」
^effect,motion:横衝撃





％v_lun0447
【桜小路ルナ】
「君は。確かに私はしんみりした話にするなと言ったが、お礼のあとにくしゃみはあんまりじゃないか。どうして今日はそんなに挑発的なんだ。普段はもっと素直だろう」
^bg01,file:ev/LUN04B




％v_asa0701
【小倉朝日】
「ですから生理現象は時と場合を選んでくれないものなので……へくち。足が剥きだしになっているため、とても肌が冷えるんです」
^effect,motion:横衝撃











％v_lun0448
【桜小路ルナ】
「わかった、もういい。スカートを下ろせ。これじゃ話もできない」




％v_asa0702
【小倉朝日】
「ありがとうございます、お優しいルナ様」





　そんなに長いスカートじゃないけど、下ろしてるのと持ちあげているのじゃ温かさが全然違う。ほっと一息つけた心地だった。




％v_asa0703
【小倉朝日】
「申し訳ありませんでした。もう邪魔はいたしませんので、お話を続けてください」






^bg01,file:ev/LUN04A





％v_lun0449
【桜小路ルナ】
「もういい、話す気をなくした。というより長く話しすぎた。そろそろ集中しないと提出日に間に合わなくなるから、黙って進めることにする」




％v_asa0704
【小倉朝日】
「はい。よろしくお願いいたします」





　それからルナ様は、一言も喋らずに筆を進めた。





　見破られることに脅えていたけど、ルナ様と話してたら緊張感が取れた。後半はリラックスしながらモデルを務めることができた。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:ev/LUN04A





％v_lun0450
【桜小路ルナ】
「できた」
^message,show:false





　まだチャイムが鳴るまで４、５分ある。提出だって再来週が期限なのに早過ぎる。




％v_asa0705
【小倉朝日】
「もう完成したんですか？　来週の授業が暇になってしまいますね」





％v_lun0451
【桜小路ルナ】
「余計なものは省いた。それと朝日を見て描いたわけじゃないからな」




％v_asa0706
【小倉朝日】
「と、言いますと？」





　できたって言ってたから、もう動いてもいいのかな。ルナ様の下まで行き、スケッチブックを覗きこんでみた。





^message,show:false
^bg01,file:ev/LUN04C











％v_lun0452
【桜小路ルナ】
「ちょっと朝日が生意気だから、全裸に剥いてみた。顔から下を想像だけで描いてみたんだが、中々よくできてると思う」
^message,show:false





　うわあああー！　顔は僕なのに胸が膨らんで、なんか女の子の体になってるうううー！
^effect,motion:振動
^se01,file:SE812





　自分で言うだけあって、ルナ様のデッサン力は高かった。それだけに、自分が女の子になったこの絵は、今の女装してる状況も相まってとても見るに耐えない。





　この絵を見た後じゃ、男として本当に自信をなくしてしまいそうだ。





　でも胸が心持ち小さく描かれてるのは気のせいかな……。
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:0_,file5:07,show:false,x:640,speed:0





％v_lun0453
【桜小路ルナ】
「ん、相当落ちこんでるな。ちょっと性質が悪いというか、度が過ぎたみたいだ。すまなかった、すぐに消すから許して欲しい」
^sentence,fade:rule:500:wipe_09:$00
^bg01,file:bg/BG13a
^chara01,show:true
^se01,file:none




％v_asa0707
【小倉朝日】
「へくち」
^effect,motion:横衝撃
^face,file:朝日/ASA_F_0_0_03





％v_lun0454
【桜小路ルナ】
「君は。もういい、体とかしならせて、ちょっと官能的な雰囲気にしてやる」
^chara01,file5:08




％v_asa0708
【小倉朝日】
「ごめんなさいごめんなさい！　でも生理現象は仕方ないんです！」
^face,file:朝日/ASA_F_0_0_05





　優しいルナ様はすぐに首から下を消してくれた。でも一時間分の授業が無駄になった。
^chara01,file5:01




％v_asa0709
【小倉朝日】
「へくち」
^effect,motion:横衝撃
^face,file:朝日/ASA_F_0_0_03





％v_lun0455
【桜小路ルナ】
「くっ、またしても……！」
^chara01,file5:08





　ごめんなさい。生理現象だから許してください。





^message,show:false
^music01,file:none







^sentence,fade:cut,wait:click:2000
^bg04,file:motion/シャッター縦,rep0:bg/EC01






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none
^chara01,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
