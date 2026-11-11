@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"ごきげんよう、ロサ・フェティダ","４月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13a","桜小路ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂"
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





















































　でもルナ様がサーシャさんを描きたいと思ってるのなら、代役を務めるのも立派な僕の仕事なんじゃないか。





　うん、そうだ。ルナ様のやりたい様にしていただくことが大切だ。今日はユルシュール様のモデルを務めよう。





　それにユルシュール様とお話できるのも楽しそうだし。




％v_asa0710
【小倉朝日】
「ユルシュール様。ルナ様はサーシャさんがお気に入りのようですし、私がモデルを務めてもよろしいでしょうか？」
^face,file:朝日/ASA_F_0_0_00





％v_ufj0297
【ユルシュール】
「あら、今の言い方はいいですわよ。ルナに対して挑戦的に聞こえますわ」
^chara02,file5:04




％v_asa0711
【小倉朝日】
「えっ」
^face,file:朝日/ASA_F_0_0_16





　とんでもないことを言われた。もちろんそんなつもりはなかったのに、ユルシュール様は花を摘む少女のように微笑んだ。





％v_ufj0298
【ユルシュール】
「朝日が言いたかったのは『私よりも』サーシャさんがお気に入りのようですから『こちらも勝手により良い主人に仕えさせていただきます』ということですわね？」
^chara02,file4:1_,file5:09




％v_asa0712
【小倉朝日】
「ちちち違います！」
^effect,motion:横揺れ,mulcolor:$FFFFFF,speed:200
^face,file:朝日/ASA_F_0_0_15
^se01,file:SE134





^sentence,fade:cut
^chara02,file5:04





^sentence,wait:click:200
^chara02,motion:頷く,speed:200





％v_ufj0299
【ユルシュール】
「あてつけならともかく、当家の方が桜小路家よりも仕えやすいと思ったのでしょう？　よろしいですわよ、オーッホッホッホ！」
^chara02,motion:頷く,speed:200





　とんでもないことを言う人だ。僕は何度も首を左右に振った。




％v_asa0713
【小倉朝日】
「そそそそういうことなら、モデルを辞退させていただきます」
^effect,motion:振動継続,value1:10,value2:0,value3:30
^face,file:朝日/ASA_F_0_0_04





％v_ufj0300
【ユルシュール】
「では私のモデルは誰が務めますの。一度申し込んだのですから辞退は許しませんわ。それと、ルナに尻尾を振っているサーシャも気に入りませんの」
^effect,motion:def
^chara02,file5:05





％v_ufj0301
【ユルシュール】
「この憤りをおさめるため、あなたが私に尻尾を振りなさい」




％v_asa0714
【小倉朝日】
「できません。私はルナ様のメイドです」
^face,file:朝日/ASA_F_0_0_12





％v_ufj0302
【ユルシュール】
「でもあなた、少なくともこの時間中はルナに見捨てられたのですわよね？　単調では飽きが来ると言ったのはルナですわよ。あなたに彼女を楽しませることができますの？」
^chara02,file5:00




％v_asa0715
【小倉朝日】
「う、それは……」
^face,file:朝日/ASA_F_0_0_13





％v_ufj0303
【ユルシュール】
「行き場のない捨て犬を拾ってあげますわ。大人しく飼われなさい」
^chara02,file4:0_,file5:04




％v_asa0716
【小倉朝日】
「ルナ様……」
^face,file:朝日/ASA_F_0_0_04





％v_lun0456
【桜小路ルナ】
「ん？」
^face,file:ルナ/LUN_F_0_2_01





　サーシャさんにポーズの指示をしていたルナ様が振りかえった。少し真面目な顔つきだった。





％v_lun0457
【桜小路ルナ】
「あ、すまない。もしかして、いま何か話しかけていたのか。全く聞いてなかった。もう一度説明してくれないか」
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:01,x:390





^sentence,fade:cut
^chara02,file4:1_





^sentence,wait:click:50
^chara02,x:765,ay:50,time:100





％v_ufj0304
【ユルシュール】
「朝日が私のモデルを務めるという話ですわ。ルナには関係ありませんの」
^chara02,x:890,ay:0,time:200





％v_lun0458
【桜小路ルナ】
「関係ある。私のメイドが寂しそうな顔をしている。何の話をしていたんだ」
^chara03,file5:05





％v_ufj0305
【ユルシュール】
「聞いていなかったそっちが悪いのですわ」
^chara02,file4:0_,file5:00
^face,file:ユルシュール/UFJ_F_0_0_00





　会話の途中だったのに、突如ユルシュール様はルナ様に背中を向けた。鞄から何かを取りだして僕に向ける。
^chara02,file0:none






^music01,file:none
^se01,file:SE142




％v_asa0717
【小倉朝日】
「え……わっ！」
^effect,motion:横揺れ
^face,file:朝日/ASA_F_0_0_17





　何かを噴きかけられた。あまりに突然だったから事態を理解するのに時間が掛かったけど、その香りは鼻孔を通じてすぐに頭の中へ到達した。
^chara03,file4:0_,file5:07





　初めて知る香りだけど、街中に溢れている類のものとは、一発で違うとわかる気品に満ちている。これは薔薇の香水……？





％v_ufj0306
【ユルシュール】
「私の地元ジュネーヴは『香水の都』と呼ばれているのをご存知かしら？」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:00
^music01,file:BGM03




％v_asa0718
【小倉朝日】
「香水ですか……あ、はい。知っています」
^face,file:朝日/ASA_F_0_0_01





　ジュネーヴには、お兄様が管理している貿易会社の支店があったはず。その取り扱い品の中に香水もあったと思う。





％v_ufj0307
【ユルシュール】
「歴史的に香水の街と言えば、フランス南東部グラースが真っ先に挙げられますが、経済、交通、文化の面から、その中心地はジュネーヴへ移っていますの」
^chara02,file4:0_





％v_ufj0308
【ユルシュール】
「もちろんジュネーヴに邸宅を構える我がジャンメール家でも、香水には大変気を使っているのですわ。私たち兄妹には、生まれてすぐにオリジナルの香水が与えられますの」
^chara02,file5:04
^se01,file:none




％v_asa0719
【小倉朝日】
「オリジナルの香り……わあ、それは大変素晴らしいことですね」
^face,file:朝日/ASA_F_0_0_07





％v_ufj0309
【ユルシュール】
「オホホホ、よろしくてよ。私の香りは高貴なる薔薇。それもジャンメール家の薔薇園にて、私だけのために育てた品種を、由緒あるブランドに依頼して作らせているのですわ」
^chara02,file4:1_





％v_ufj0310
【ユルシュール】
「もうお気付きかと思いますけど、いま朝日にかけたのは私のオリジナル香水ですわ。つまり貴女に私の香りを与えましたの」
^chara02,file5:00




％v_asa0720
【小倉朝日】
「ユルシュール様の香り？」
^face,file:朝日/ASA_F_0_0_16





　自分の腕に顔を近付けてみる。体に染みついたこの香りは、少なくとも一日は消えないだろう。





％v_ufj0311
【ユルシュール】
「朝日も貴族社会に生きる人間なら、自分の身体から私の香りがするという意味をよくわかっていますわよね？」
^chara02,file4:0_





％v_lun0459
【桜小路ルナ】
「くっ」
^chara03,file5:08




％v_asa0721
【小倉朝日】
「あ、ああ……ルナ様、申し訳ありません」
^face,file:朝日/ASA_F_0_0_04





　ユルシュール様の言うとおり。立場が使用人である以上、いま僕の香りを嗅いだ人は、誰もがルナ様ではなくユルシュール様のメイドだと考えるだろう。





^sentence,fade:cut
^chara02,file4:1_,file5:04





^sentence,wait:click:200
^chara02,motion:頷く,speed:200





％v_ufj0312
【ユルシュール】
「オーッホッホッホッホ！　一日とは言え、ルナのメイドを自分のものにしてやりましたわ！　ああ気分がいいですわ！」
^chara02,motion:頷く,speed:200





％v_lun0460
【桜小路ルナ】
「ユーシェ。私は自分のものを人に取られるのがとても嫌いだ」
^chara03,file4:2_





％v_ufj0313
【ユルシュール】
「あら、そんなのは誰でも同じではありませんの？　それとも、自分の物を人に取られて喜ぶ人なんているんですの？　聖人のような方ですわね、一度お会いしてみたいものですわ」
^chara02,file5:02





％v_lun0461
【桜小路ルナ】
「朝日を返せ」
^chara03,file5:05





％v_ufj0314
【ユルシュール】
「ああ……ルナにこう言ってやる日を今か今かと心待ちにしていましたわ。『お断りします』。オーッホッホッホ！」
^chara02,file5:09





％v_lun0462
【桜小路ルナ】
「ううっ、私が愉快なモデルに気を取られていたせいで、こんな愉快な笑い方をする女に我が家のメイドを奪われるとは……主人として一生の不覚だ。すまない朝日」
^chara03,file4:0_,file5:06
^se01,file:SE315










％v_asa0722
【小倉朝日】
「そんな！　ルナ様、私のために謝らないでください。たとえ体を弄ばれようと、心まで薔薇の香りが染みついたわけではありません。明日になれば、必ずルナ様のもとへ戻ります」
^face,file:朝日/ASA_F_0_0_10





％v_lun0463
【桜小路ルナ】
「こんな面白系スイス人に仕えるなど、さぞ屈辱だろう。不自由な思いをさせてすまない……私は駄目な主人だ」
^chara03,file5:08





^chara02,motion:ぶるぶる永久,file5:04
^se01,file:none





％v_ufj0315
【ユルシュール】
「オーッホッホッホ！　なんとでも言うがいいですわ。それでも私が朝日を手に入れた事実は揺るぎませんもの。ああ気持ちいい！　とうとうルナにぎょふんと言わせてやりましたわーっ！」





^chara02,motion:0





％v_lun0464
【桜小路ルナ】
「それを言えば朝日を返すんだな。悔しいが仕方ない……ぎょ、ぎょふっ――」
^chara03,file4:2_,file5:05





^chara03,file2:M_




％v_asa0723
【小倉朝日】
「ルナ様、いけません！　桜小路家のご息女ともあろうお方が、私如きのためにぎょふんなどと口にしないでください！　私の仕えるルナ様は、決して他人に弱みなど見せません！」
^chara03,motion:ぷるぷる,speed:300
^face,file:朝日/ASA_F_0_0_10
^se01,file:SE108





％v_ufj0316
【ユルシュール】
「言ったところで返すつもりはありませんわ。さ、朝日。私のモデルを務めてもらいますわよ。それとルナ、今回の課題が終わるまで、来週からも朝日は借りますから。オホホホ」
^chara02,file4:0_




％v_asa0724
【小倉朝日】
「ルナ様……申し訳ありません」
^face,file:朝日/ASA_F_0_0_04





％v_lun0465
【桜小路ルナ】
「くっ！」
^chara03,motion:ジャンプアウト
^se01,file:SE314





^chara02,file2:M_





　僕はユルシュール様に手を引かれ、逆らう術もなくジャンメール家の一員となった。恋人の前で攫われる花嫁がいれば、今の僕の心をわかってくれるだろうか。
^chara02,x:640,time:300
^chara03,file0:none





　ルナ様のあんな顔は見たくなかった……ただ、でも……僕のために悔しがってくれて、ありがとうございます。





　一度でもその心を疑った僕をお許しください。だからこれは、きっと神様が駄目な使用人の僕に与えた天罰なんです。





　って僕、使用人じゃないよ！　いま意識が完全にメイドだった！　恋人の前で攫われる花嫁って誰？
^effect,motion:横揺れ
^se01,file:SE811




％v_asa0725
【小倉朝日】
「ところでユルシュール様。かなり授業時間を過ぎておりますので、そろそろ描きはじめた方が良いかと」
^face,file:朝日/ASA_F_0_0_00





％v_ufj0317
【ユルシュール】
「あらそうでしたの。遊んでる場合ではありませんわね」
^chara02,file5:02





％v_miz0151
【花之宮瑞穂】
「あの、自分の香りを付ければ朝日を手に入れられると聞いて、私は白梅香を……え、終わり？」
^face,file:花之宮瑞穂/MIZ_F_0_2_04





　乗り遅れた瑞穂様は残念そうにしていた。それとルナ様だけは相当に悔しかったみたいで、牙を見せながらユルシュール様を睨んでいた。
^se01,file:none





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara02,show:false







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG13a
^chara02,file2:S_,file5:00,show:true











％v_ufj0318
【ユルシュール】
「それでは、スイス仕込みの私のデッサンを見せてあげますわ」
^message,show:false




％v_asa0726
【小倉朝日】
「はい。よろしくお願いします」
^face,file:朝日/ASA_F_0_0_00





　ユルシュール様はルナ様と違い、無茶なポーズをとらせたりはしない。





　ルナ様と同じく、ユルシュール様も天才肌の人だから、絵を描くのも相当の実力があるんだろう。ちょっと楽しみかもしれない。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:02,show:false,x:440
^chara02,show:false







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG13a
^chara01,show:true
^chara02,show:true











％v_lun0466
【桜小路ルナ】
「下手だな」





％v_ufj0319
【ユルシュール】
「うるさいですわ」
^chara02,file4:1_,file5:06





　何故かルナ様は、自分のデッサンそっちのけで、何度もユルシュール様のスケッチブックを覗きに来ていた。




％v_asa0727
【小倉朝日】
「そんな、下手だなんてことはうわっ」
^face,file:朝日/ASA_F_0_0_08





％v_ufj0320
【ユルシュール】
「最後の悲鳴はなんですの？」
^chara02,file5:05





　正直、微妙だった。デザイン画を綺麗に描ける人が、どうすればこれほど人体のバランスを無視して絵が描けるものかと、ある種、研究対象として価値がありそうなほど微妙だった。





％v_ufj0321
【ユルシュール】
「朝日、どうして黙るんですの？　私のデッサンの感想を正直に言いなさい」




％v_asa0728
【小倉朝日】
「いい感じなのではないでしょうか」
^face,file:朝日/ASA_F_0_0_06





％v_ufj0322
【ユルシュール】
「なんですのその煮え切らない返事は！」
^chara01,file5:00
^chara02,file4:0_





　ユルシュール様のお陰で、頭の中でゼロから創造したものを描きだす力と、目で見たものを写実的に描く力は別物なんだと知った。





^sentence,fade:cut
^chara01,file5:09





％v_lun0467
【桜小路ルナ】
「フン、その程度の腕でよくもスイス仕込みなどと言えたものだな？　やはりユーシェは朝日の主人として相応しくない。今すぐ当家のメイドを私に返せ」
^chara01,x:390,time:300





％v_ufj0323
【ユルシュール】
「あ、部外者は黙っててくださる？　私は朝日と話しているのですわ」
^chara02,file5:09





％v_ufj0324
【ユルシュール】
「さて朝日。そこまで言うなら私にも考えがあります」
^chara01,file5:07
^chara02,file5:01




％v_asa0729
【小倉朝日】
「私はユルシュール様の絵を誉めただけで、他には何も言ってません」
^chara01,file4:0_,file5:06
^face,file:朝日/ASA_F_0_0_00





％v_ufj0325
【ユルシュール】
「うるさいですわ。目は口ほどに私の絵が微妙だと言っていましたわ。そこまで言うなら、手本として朝日がデッサンしてみせなさい」
^chara01,file0:none
^chara02,file4:1_,file5:05




％v_asa0730
【小倉朝日】
「そこまでというかどこまでというか、本当に私はなにも言ってません」
^face,file:朝日/ASA_F_0_0_04





％v_ufj0326
【ユルシュール】
「お黙りなさい。私に描けと命じられたら、黙って描けばいいのですわ。私がモデルになるなど、滅多にあることではありませんのよ、オーッホッホッホ！」
^chara02,file4:0_





　何を言っても無駄みたいだ。ユルシュール様は、僕の目の前で体をくねらせたポーズを決めた。本人曰くヴィーナスをイメージしたらしい。
^chara02,file4:1_,file5:04
^se01,file:SE102





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara02,show:false







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG13a
^chara02,file2:M_,file4:0_,show:true
^se01,file:none











％v_ufj0327
【ユルシュール】
「良い出来ですわ」





　授業終了の５分前。僕のデッサンを見たユルシュール様は、満足そうにうんうんと頷いていた。





％v_ufj0328
【ユルシュール】
「サーシャにデッサンをさせると、鏡も見ずに自分を描きはじめるからつまらなかったのですわ。朝日はデッサン力が高いですわね。気に入りましたわ」
^chara02,file4:1_,file5:00





％v_lun0468
【桜小路ルナ】
「どれどれ……うん、中々よく描けてるじゃないか」
^chara01,file0:ルナ/,file1:LUN_,file2:M_,file3:0_,file4:2_,file5:02





^sentence,fade:cut
^chara02,file5:04





^sentence,wait:click:200
^chara02,motion:頷く,speed:200





％v_ufj0329
【ユルシュール】
「でしょう？　高貴な私の雰囲気がよく出ていますわ、オーッホッホッホ！」
^chara02,motion:頷く,speed:200





　ゼロからものを生みだすのは得意じゃないけど、絵の練習は過去に何度か行っていて素描は慣れてる。つまりユルシュール様とはまるで逆だ。





　技術であって創造ではないから、僕が自分に求める能力じゃない。けど、今はユルシュール様に喜んでもらえたみたいで良かった。





^sentence,fade:cut
^chara02,file5:01





％v_ufj0330
【ユルシュール】
「朝日。メイドの皆さんはデッサンの課題を提出しなくても良いのですわよね？　これは私がいただいてもよろしいんですの？」
^chara02,x:890,time:300




％v_asa0731
【小倉朝日】
「あ、はい……ユルシュール様が望まれるのであれば」
^face,file:朝日/ASA_F_0_0_00





％v_ufj0331
【ユルシュール】
「ええ気に入りましたわ。しばらく部屋に飾っておきますわよ」
^chara02,file5:00





　なんだかそこまで喜んでもらえると嬉しいな。ユルシュール様の笑顔がとても無邪気だ。





^sentence,fade:cut
^chara02,file5:14





^sentence,wait:click:200
^chara02,x:1140,time:200,alpha:$00





^sentence,wait:click:200
^chara02,x:890,time:200,alpha:$FF





^sentence,wait:click:200
^chara02,x:690,time:200,alpha:$00





^chara02,x:890,time:200,alpha:$FF





％v_ufj0332
【ユルシュール】
「嬉しいですわー。嬉しいですわー」





　ただのデッサンにそこまで喜んでもらえると……でも、元がとびきり綺麗なだけに、子どもみたいに喜ぶその顔は天使みたいだ。





^sentence,fade:cut
^chara01,file5:09





^sentence,wait:click:100
^chara01,x:640,time:100





％v_lun0469
【桜小路ルナ】
「そうか、そんなに嬉しいか。髭描いてやれ」
^chara01,motion:頷く,x:640,speed:200





^sentence,fade:cut
^chara02,file4:0_,file5:05





％v_ufj0333
【ユルシュール】
「なんてことするんですの！」
^chara02,motion:ぷるぷる,speed:200
^se01,file:SE810





　だけど僕の描いた絵の中の天使には髭が添えられた。海苔みたいなちょび髭が男爵みたいに生えてしまった。





％v_ufj0334
【ユルシュール】
「ああ……せっかく描いていただいたのに……」
^chara02,file5:06




％v_asa0732
【小倉朝日】
「だ、大丈夫です、ユルシュール様。来週になれば描きなおします」
^face,file:朝日/ASA_F_0_0_08





^sentence,fade:cut
^chara01,file5:02





^sentence,wait:click:50
^chara01,x:515,ay:50,time:100





％v_lun0470
【桜小路ルナ】
「当家のメイドを奪った罰だ。朝日、早くシャワーでも浴びて香りを落としてこい」
^chara01,x:390,ay:0,time:200





　ルナ様は自分の付き人に手を出されたことを許さなかった。
^se01,file:none





　でもやっぱり「僕」というより「桜小路家の使用人」が大切みたいだ。いつかは「朝日」として大切にしてもらえるといいな。





　……いや、気持ちが使用人になってる。これじゃ駄目だから……。
^music01,file:none
^se01,file:SE146





^message,show:false







^sentence,fade:cut,wait:click:2000
^bg04,file:motion/シャッター縦,rep0:bg/EC01
^se01,file:none






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none
^chara02,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
