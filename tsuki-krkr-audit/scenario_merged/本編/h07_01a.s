@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"秘密の相談","７月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG01a","桜小路ルナ／花之宮瑞穂／柳ヶ瀬湊／ユルシュール／名波七愛／サーシャ／杉村北斗"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG01a



















































^music01,file:BGM01





　夏休みに入ってからお屋敷の中は静かになった。食事とお茶の時間だけ皆が顔を合わせるというような状態になっていたからだ。





　お嬢様方はアトリエか自室にこもり、あるいはデザインに必要なものをお付きと一緒に買いに行く。僕もルナ様につきっきりだった。





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG08a





　ルナ様は一日に仕上げる枚数を減らして、十分に吟味しながら出品するデザインを選んでいた。もはや盤石といえる体制だ。





％v_lun0712
【桜小路ルナ】
「……今、何時になった？　」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:01




％v_asa1378
【小倉朝日】
「あ……はい、１１時５３分です。もうすぐ昼食の時間ですね」
^face,file:朝日/ASA_F_5_0_00





％v_lun0713
【桜小路ルナ】
「私もだな、別に意地を張っているわけじゃないんだぞ」
^chara01,file5:02




％v_asa1379
【小倉朝日】
「え……どうしたんですか？　急に」
^face,file:朝日/ASA_F_5_0_16





　鉛筆を動かす手を止めて、ルナ様がこちらを見る。僕は昼食の献立のことを考えていたので、すぐに何のことか思い当たらなかった。





％v_lun0714
【桜小路ルナ】
「いや……ライバルだからと言ってな、こうして壁を作るのも、子供が意地を張っているように見えはしないかと思っただけだ」
^chara01,file4:0_,file5:01




％v_asa1380
【小倉朝日】
「私はそうでもないと思います。緊張感は必要ですよ、良い物を作るには」
^face,file:朝日/ASA_F_5_0_07





％v_lun0715
【桜小路ルナ】
「……君は意外に、競争社会の原理を理解しているんだな。どういった人生を送ってきたのか、興味深い」
^chara01,file4:2_




％v_asa1381
【小倉朝日】
「は、はい……そう言っていただけて光栄です」
^face,file:朝日/ASA_F_5_0_23





　勝ったの負けたのっていうことは、生まれた時から僕を追いかけてくる現実だ。





　でもショーに向けてグループを組んだのなら、競争よりもチームワークの方が重要だろうか。そんなこと、僕からみんなに意見していいものだろうか……。





％v_lun0716
【桜小路ルナ】
「ああ、いや。一緒に悩めと言っているわけじゃない」
^chara01,file5:00





％v_lun0717
【桜小路ルナ】
「今まで、皆と一緒にいるあいだにどれほど無駄に脳を使っていたのかということだ。会話は必要なことだな」
^chara01,file4:0_




％v_asa1382
【小倉朝日】
「……ということは、私から皆様にお声がけしても」
^face,file:朝日/ASA_F_5_0_07





　よろしいですか、と聞く前にルナ様は、書き途中で１時間も止まっていたデザインに、大きくバッテンを描き入れた。











％v_lun0718
【桜小路ルナ】
「全員を連れてこい。君の顔はそろそろ見飽きた」
^chara01,file4:2_





　あんまりな言い方ではあるけど、今の僕には、それがルナ様なりの照れ隠しだと分かっていた。





^sentence,fade:rule:300:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none
^music01,file:none







^sentence,fade:rule:300:wipe_14:$00
^bg01,file:bg/BG31a
^music01,file:BGM13





　思いのほか、お嬢様方は僕とルナ様の提案を喜んでくれて……みんな二つ返事で部屋から出てきて、ダイニングに集合してくれた。





％v_ufj0465
【ユルシュール】
「いくら勝負とはいえ、ずっと絵に向かっていると気が滅入ってしまいますわ。何ごとも優雅にこなしてこそ、良いものが生まれるというものです」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:1_,file5:04





％v_sbj0043
【サーシャ】
「リラックスしていなければ美は生まれません。僕など、話題が尽きればただの美しい置物に過ぎませんゆえ」
^chara02,x:$c_right,time:300
^chara03,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:00,x:$c_left




％v_asa1383
【小倉朝日】
「置物なんてことないですよ、サーシャさんは」
^face,file:朝日/ASA_F_5_0_00





％v_sbj0044
【サーシャ】
「そう、それを待っていました。美しい僕とお嬢様が二人きりではツッコミ役を欠いています。ルナ嬢と朝日の名前をつい出しては、恥じらいに口を抑える日々でした」
^chara03,file5:03





％v_ufj0466
【ユルシュール】
「な、何を言っているのですか。人を勝手にツンデレ扱いしないでくだらない？」
^chara02,file5:15





％v_miz0232
【花之宮瑞穂】
「私も朝日がいないと落ち着かなくて、ため息ばかり……気がつくと幾つも憂鬱という文字を書いていたのよ」
^chara02,x:$center,time:300
^chara03,x:$left,time:300
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:1_,file5:06,x:$right





　無意識に憂鬱って書けるのは凄いな。とあさってな方向で感心してる場合じゃない。





％v_lun0719
【桜小路ルナ】
「こう言うと器が小さいようだが、私の屋敷なのに一介のメイドが精神的支柱とはどういうことだ。説明しろ、朝日」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:0_,file5:03
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none





％v_min0754
【柳ヶ瀬湊】
「それはねー、まあしょうがないってゆーか。だって朝日だもんねえ」
^chara01,x:$c_left,time:300
^chara05,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:3_,file4:0_,file5:04,x:$c_right





　もう慣れなきゃいけないんだけど、湊が思わせぶりだとその都度ドキッとさせられる……こんな時だけ、お兄様のような鋼鉄の心臓が欲しくなる。





％v_min0755
【柳ヶ瀬湊】
「はー、でもなんか落ち着く。ご飯の時くらいはみんなで顔合わせようね、特にルナ」
^chara05,file5:00





％v_lun0720
【桜小路ルナ】
「私は別に、こもりきりでも寂しくはないがな。デザインを描いていれば時間を忘れる」
^chara01,file4:2_,file5:00











％v_nan0097
【名波七愛】
「チッ……だったら余計なことすんじゃねえよ。お前らが呼びに来なけりゃ私がお嬢様にあーんってしてさしあげる予定だったんだよ、空気読めよ。こっちはただでさえ昨日から微妙に冷房にやられてダルいんだよ」
^message,show:false,fontsize:8:8
^chara01,file0:none
^chara06,motion:ぷるぷる,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:08,show:true,x:$c_left




％v_asa1384
【小倉朝日】
「名波さんも元気そうで何よりです。夏バテには気をつけてくださいね」
^message,fontsize:24:24
^face,file:朝日/ASA_F_5_0_07
^chara05,file5:03





％v_nan0098
【名波七愛】
「私の身体が弱いと思ったら、大いなる間違い。小倉さんの抵抗力を殺ぐだけの力は残してある」
^chara06,file5:03





％v_lun0721
【桜小路ルナ】
「こら、食事時にやり合うな。それ以外の時なら、朝日に何をしようと構わんが」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:08,show:false
^chara05,file5:07





％v_min0756
【柳ヶ瀬湊】
「はい、ストップ。七愛、朝日が心配してくれてるんだからちゃんとお礼言いなさい」
^chara05,file4:1_,file5:03,x:$center,time:500,move:linear,movepow:50





　湊に言われると、名波さんはじっと見返してから、ゆっくり首をこっちに向ける……なんて迫力だろう。
^chara05,x:$c_right,time:500,move:linear,movepow:50





％v_nan0099
【名波七愛】
「このお礼はいつか必ずする。末代までに」
^chara06,file5:05




％v_asa1385
【小倉朝日】
「き、気にしなくてもいいですよ……私は何もしてないので。冷えないように、あったかくしてください」
^face,file:朝日/ASA_F_5_0_05
^chara05,motion:ぷるぷる,file5:07





％v_nan0100
【名波七愛】
「私はお嬢様の座ったあとの椅子で暖を取っている」
^chara06,file5:10





％v_min0757
【柳ヶ瀬湊】
「お、お尻がぞぞっと……私の見てない間にそんなことしてるなんて、もー。変わってるんだから」
^chara05,motion:ぷるぷる,file5:18





　湊は思わず席を立って、お尻を気にするようにスカートを直す。名波さんはそれを見て乙女のように恥じらっていた……この人の愛は本物だ。





％v_hok0036
【杉村北斗】
「高山を神と崇める、ある部族が言っていました。山で遭難した時に最後に縋れる熱は、人の温もりだと」
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:0_,file5:00,x:$c_left
^chara05,file0:none
^chara06,file0:none
^chara07,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:00,x:$c_right





％v_miz0233
【花之宮瑞穂】
「そういうときは裸で抱きあうといいますね。私も朝日と遭難したら、ためらいなくそうするつもりだから」
^chara04,file4:1_,file5:04











％v_nan0101
【名波七愛】
「…………」
^chara06,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:10,show:false





％v_min0758
【柳ヶ瀬湊】
「七愛、名案と言わんばかりに無言で手を打つのはやめてね。瑞穂も大胆すぎ、幾ら友達でも恥ずかしいでしょ」
^chara05,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:3_,file4:0_,file5:03,show:false





％v_lun0722
【桜小路ルナ】
「瑞穂ならためらいなくやりそうだな。そしてうちのメイドも状況に流されそうだ」
^chara01,show:true,x:$center,time:0
^chara04,file0:none
^chara07,file0:none,x:$center




％v_asa1386
【小倉朝日】
「私にそういうイメージをお持ちでしたか……分かりました、しっかりします」
^face,file:朝日/ASA_F_5_0_17





％v_min0759
【柳ヶ瀬湊】
「想像力が豊かな朝日ちゃんは、色々考えちゃってたんじゃないの？　もしほんとに遭難したら、とか」
^chara05,file4:1_,file5:04





　湊の言葉にはもちろん、男の僕を牽制するニュアンスが含まれている。けど裸で抱き合ったら正体がバレるわけで、甘い想像なんて出来ない。





％v_ufj0467
【ユルシュール】
「高山といえば、私の故郷は世界に誇れる山ばかりですわ。時に、怖いところでもありますけれど」
^chara01,x:$c_left,time:300
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:0_,file5:04,x:$c_right





％v_sbj0045
【サーシャ】
「登山は美の追求にも似ていますね。頂点に上っても、さらに危険な高いところに立ちたくなる」
^chara01,x:$left
^chara02,x:$right
^chara03,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:00,show:true,x:$center





　彫像のように美しいポーズを取ってサーシャさんが言う。デザインもそうだな……常に自分の限界に挑まなければいけない。





％v_lun0723
【桜小路ルナ】
「この場にいる誰もがそれぞれの頂点を定めている。まだ、その次を考えるには早いな」
^chara01,file5:00





％v_sbj0046
【サーシャ】
「おっしゃる通りです。少し尚早な物言いをしてしまいました……申し訳ござらん」
^chara03,file5:03





％v_miz0234
【花之宮瑞穂】
「サーシャさん、『ございません』です。武家言葉のようになっていますよ」
^chara01,x:$left,time:300
^chara02,x:$right,time:300
^chara03,show:false
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:0_,file5:01,x:$center





％v_ufj0468
【ユルシュール】
「うちのメイドの教育にご協力をたままり、ありがとうございますわ」
^chara02,file4:1_,file5:00





％v_miz0235
【花之宮瑞穂】
「たままりではなく、『賜り』です……だけど、よく勉強してるのね。えらいわ、ユーシェ」
^chara01,file5:09
^chara04,file5:04





％v_ufj0469
【ユルシュール】
「そうです、私は偉いのです。なにせ、デザイナーとして歴史に名を残すのですから。手始めに、ウィキ◯ディアを自分で編集しておきましたわ」
^chara02,file4:1_,file5:04





　ユルシュール様はえっへん、と形のいい胸を張る。ルナ様が小さく肩をすくめて首をひねると、僕らは誰ともなく顔を見合わせて笑った。





％v_lun0724
【桜小路ルナ】
「ちなみにウィキは自分で書き換えるのはルール違反だぞ。おまえのページは消しておくからな」
^chara01,file5:01





％v_ufj0470
【ユルシュール】
「ですのーーっ！？」
^chara02,motion:上ちょい,file5:08
^se01,file:SE135





　そしてルナ様はネット上のルールに厳しかった。貧血を起こしたユルシュール様を支えてあげると、サーシャさんは美しいポーズで頭を下げていた。
^chara01,file0:サーシャ/,file1:SBJ_,file3:0_,file4:0_,file5:04
^chara02,file2:M_,file5:06,show:true,x:$c_right
^chara04,show:false
^se01,vol:0,time:0





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^chara02,show:false







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG04a





　食事の後、そのまま午後のお茶の時間も一緒にしてから、お嬢様方はきっぱりと気持ちを切り替えて制作に戻った。





　女の子は会話がエネルギーの源だっていうのを思い知らされる。決めていた時間が無かったら、まだ話が弾んでただろう。





％v_miz0236
【花之宮瑞穂】
「ルナ、少しいいかしら。二人だけで話したいことがあるんだけど」
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:1_,file5:00,show:true,x:$center





％v_lun0725
【桜小路ルナ】
「ん……珍しいな、内緒の話か？　いよいよ朝日を自分の家に引き取りたいとか、そういう話か。やらんぞ」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:0_,file5:00,show:true,x:$c_left
^chara04,x:$c_right,time:300





％v_miz0237
【花之宮瑞穂】
「っ……ルナはやはり、時々凄く鋭いわね。朝日に関わる話っていうのは、当たってるわ」
^chara04,file5:03




％v_asa1387
【小倉朝日】
「私ですか？　どうぞ、何なりとお申し付け下さい」
^face,file:朝日/ASA_F_5_0_07





％v_lun0726
【桜小路ルナ】
「いいや、瑞穂はまず私と話したいと言っている。その意志を尊重してくれたまえ」
^chara01,file5:01




％v_asa1388
【小倉朝日】
「は、はい……かしこまりました。それでは、私は外でお待ちしております」
^face,file:朝日/ASA_F_5_0_00





％v_miz0238
【花之宮瑞穂】
「ありがとう、朝日。ごめんなさい、あなたも一緒に聞いてもらってもいいのだけど、面と向かって話すのはちょっと恥ずかしいから……」
^chara04,file5:00





％v_hok0037
【杉村北斗】
「奥ゆかしきが美徳であるのは我が部族も変わりありません。お嬢様方、また後ほど」
^chara01,x:$left
^chara04,x:$right
^chara07,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:00,show:true





　北斗さんは執事らしく一礼して歩いていった。ルナ様と瑞穂様も、連れ立って歩いていく……たぶん、ルナ様の部屋でお話をされるんだろう。
^chara01,file0:none
^chara04,file0:none
^chara07,show:false





　僕はどうしようかな……とりあえず掃除でもしながら待っているとしよう。







^sentence,fade:cut,wait:click:2000
^message,show:false
^bg04,$base_bg,pri:900,file:motion/シャッター縦,rep0:bg/EC01
^music01,file:none





^sentence,fade:catch
^effect,clear:def
^bg01,file:none
^bg04,file:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
