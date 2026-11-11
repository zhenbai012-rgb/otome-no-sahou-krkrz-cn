@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"ひとつ屋根の下","１２月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG01k","花之宮瑞穂／桜小路ルナ／ユルシュール／柳ヶ瀬湊／サーシャ／名波七愛／杉村北斗"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset


















































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦,wait:click:2000
^bg01,file:bg/月切り替わり画面_12月





^sentence,fade:cut,wait:click:1500





^sentence,fade:overlap:800
^bg01,file:bg/BG_wh






^bg01,file:bg/BG01k





^music01,file:BGM32





　翌日の朝。僕は久しぶりに、他のメイドさんたちと同じように早起きして、朝食の準備に参加した。





^bg01,file:bg/BG_wh






^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG31a





　そして、ルナ様の隣に座って食事の補佐をする。そうして待っていると、瑞穂がダイニングに姿を現した。
^sentence,fade:rule:500:wipe_01:$00
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:0_,file5:03





％v_miz0687
【花之宮瑞穂】
「おはよう……みんな」





％v_min1011
【柳ヶ瀬湊】
「うん、おはよう……瑞穂、今日から朝日も一緒だけど……」
^chara02,$faceonly_on,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:00,show:false





　瑞穂はこちらを少しだけ見る。その瞳にある感情は、今の僕には汲み取れない……。
^chara01,file5:01





％v_miz0688
【花之宮瑞穂】
「……しばらくぶりね。元気みたいで、良かった」
^chara01,file4:2_,file5:02





　僕の方を見ずに、瑞穂はかすかに微笑んで言う。その仕草は北斗さんが、辛さを隠しきれずに表に出すほどに力ないものだった。





％v_miz0689
【花之宮瑞穂】
「それより……ごめんね、昨日は。急に帰ってしまったりして……大したことはなかったのよ」
^chara01,file5:03





％v_lun1114
【桜小路ルナ】
「もう、ショーまでさほど時間が残っているわけじゃない。無理はしないようにな」
^chara03,$faceonly_on,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:0_,file5:01,show:false





％v_min1012
【柳ヶ瀬湊】
「そ、そうだよ……瑞穂が朝日に着せてあげるんでしょ？　ルナとユーシェのほうは、もうちょっとで仕上げってとこまできてるよ」





　湊は果敢に、その部分に触れてくれる。瑞穂はぴくりと反応したけれど、すぐに答えを返さなかった。
^chara01,file5:06





％v_lun1115
【桜小路ルナ】
「……朝日はこれからも、グループの一員として動いてもらう。私の方も手伝うし、瑞穂も手伝う」
^chara01,file4:1_
^chara03,file5:00





％v_ufj0628
【ユルシュール】
「そうですわ。ちゃんと指示出しをしなくては、朝日も満足に……いえ、ええと……」
^chara04,$faceonly_on,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:0_,file5:03,show:false





　ユルシュール様は瑞穂を責めるような口調にならないよう、苦心してる……その優しさは、瑞穂にも届いたようだった。





％v_miz0690
【花之宮瑞穂】
「……小倉さんの……体型に、合わせているから。そのまま作れば、問題ないわ」
^chara01,file4:2_





　その呼び方は、少なからず胸を締め付けるものではあった……けれど、簡単に挫けられない。





％v_lun1116
【桜小路ルナ】
「朝日の手腕を信頼している……ということだな。分かった、もう口出しはしない」
^chara03,file5:01





％v_min1013
【柳ヶ瀬湊】
「瑞穂、あとで私の担当したとこにチェック入れてね。元気出てからでもいいよ」





％v_ufj0629
【ユルシュール】
「……その……ああ、あの、今更ですけど謝りますわ。瑞穂、あなたに失礼なことを言ったこと」
^chara04,file5:06





％v_ufj0630
【ユルシュール】
「ご飯はいっぱい食べた方が……その、いいですわ。朝日の料理を美味しそうに食べるあなたは、とても魅力的でしたもの」
^chara04,file5:09











％v_miz0691
【花之宮瑞穂】
「…………」
^chara01,file4:0_,file5:03





　瑞穂は目の前に用意された、和風の朝食を見る。僕が用意したもの……彼女に、少しでも食べてもらいたくて。





％v_min1014
【柳ヶ瀬湊】
「た、食べなきゃだめだよ……瑞穂。だって、朝日があんなに一生懸命……っ」
^chara02,file4:1_,file5:03





％v_lun1117
【桜小路ルナ】
「……湊」
^chara03,file5:02





　ルナ様が湊の言葉を制する。そう……僕の心が通じることを、強要することは出来ない。






^sentence,fade:rule:300:ブラインド_中縦
^bg01,file:bg/BG_bl
^chara01,show:false
^music01,file:none





　それでも不安で、目を閉じずには居られなかった。もう一度拒絶されてしまったら、僕は……。











％v_ufj0631
【ユルシュール】
「瑞穂……っ」
^chara04,file5:07





％v_hok0245
【杉村北斗】
「お嬢様……っ」
^chara05,$faceonly_on,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:05,show:false






^bg01,file:bg/BG31a
^chara01,file4:0_,file5:01,show:true





　ふたりの驚いた声が聞こえて……僕は目を開ける。すると、瑞穂が食事を口に運んでいた。





％v_miz0692
【花之宮瑞穂】
「……おいしい」





％v_hok0246
【杉村北斗】
「……っ……」
^chara05,file5:08
^music01,file:BGM12





　感極まった北斗さんは、顔を隠して肩を震わせている。同席したみんなが、安堵の微笑みを見せていた。





％v_miz0693
【花之宮瑞穂】
「どうしたの……？　みんな。早く食べないと、遅刻してしまうわよ」
^chara01,file5:00





％v_ufj0632
【ユルシュール】
「何をひとごとみたいに言ってるんですの……誰のせいで涙もろくなっていると思っているのですか」
^chara04,file5:13





％v_lun1118
【桜小路ルナ】
「まったく……いい性格をしてる。これからもしっかり食事してくれ、うちで預かったら痩せこけたと言われては困る」
^chara03,file5:00





％v_miz0694
【花之宮瑞穂】
「ええ……ごめんなさい。もう、大丈夫だから」
^chara01,file5:04





　まだ少し弱々しいけれど、瑞穂はここに来てから一番自然な微笑みを見せる。彼女の視線がこちらに向くことがなくても、今はそれだけで嬉しかった。







^sentence,fade:anime:300:アニメーション/クリット:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^music01,file:none






^sentence,fade:anime:300:アニメーション/クリット:$00
^bg01,file:bg/BG12g





　学院でのショーに向けての準備は、着々と進んでいた。本番で使うホールでのリハーサルも、既に始まっている。





^message,show:false
^bg01,file:bg/BG_wh







^bg01,file:bg/BG13b
^music01,file:BGM11





　僕たち以外のグループも、残って作業をしている。けれどルナ様は、ご自分の服は人前では見せなかった。





％v_lun1119
【桜小路ルナ】
「……瑞穂が倒れたことが、学院から実家に報告された。おそらく、学院長代理の差し金だろう」
^chara03,$faceonly_off,file5:01,show:true,x:$c_left
^chara04,$faceonly_off,file5:01,show:true,x:$c_right





％v_ufj0633
【ユルシュール】
「まさか先生が、放課後に残るなと言うなんて……生徒の生活に干渉するなんて、やりすぎですわ」
^chara04,file5:05





％v_nan0182
【名波七愛】
「この学院の体質上、仕方がない……名家の出身者に対しては、実家の意向に沿うしかない」
^chara02,$faceonly_off,show:true,x:$c_left
^chara03,show:false
^chara04,show:false
^chara05,$faceonly_off,file0:名波七愛/,file1:NAN_,file5:01,show:true,x:$c_right





％v_min1015
【柳ヶ瀬湊】
「うーん、そういうのあるんだ……ルナのことといい、ほんとなんで、娘をのびのびさせてくんないんだろ」





％v_sbj0126
【サーシャ】
「娘が倒れるなんて、一気に過保護になるパターンだから仕方がない。落ち着くまでは少しかかりそうだね」
^chara02,show:false
^chara05,show:false
^chara06,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:01





　今日のサーシャさんは男性らしい感じだ……真剣なときは、そうなる傾向にあるのかな。





％v_lun1120
【桜小路ルナ】
「元からそうだが、これでは公平な勝負とはいえないか……朝日、どうなんだ？」
^chara02,file4:0_,file5:01,show:true,x:$left
^chara03,file5:08,show:true,x:$center
^chara04,file5:01,show:true,x:$right
^chara06,show:false





　ルナ様には強がるなと言われた。素直に今の気持ちを言うと……。




％v_asa1986
【小倉朝日】
「……大丈夫です。私は、瑞穂がこの服をデザインする過程を見ていましたから」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:00,show:false




％v_asa1987
【小倉朝日】
「彼女が何をしたいのか、どこを目指しているのか……考えながら作ります」
^chara07,file5:09





％v_min1016
【柳ヶ瀬湊】
「うー……朝日はそんなに瑞穂と分かり合ってるんだ……とか言ったらうざい子だよね。分かった、頑張れ朝日！」
^chara02,file5:03





％v_ufj0634
【ユルシュール】
「ルナの方の縫製も終わっていますし、私で良ければいつでも力を貸しますわよ」
^chara02,motion:頷く,file5:00
^chara04,file5:00





％v_lun1121
【桜小路ルナ】
「だから君は、覚醒して一皮剥けないとダメだと言っているだろう。うちのメイドを助けようという気持ちは買うがな」
^chara03,file5:06





％v_ufj0635
【ユルシュール】
「皮が剥けるほど日焼けするなんて嫌ですわ。私の白い肌はそう、スイスの宝石と言われてもいい感じですもの」
^chara04,file4:1_,file5:04





％v_sbj0127
【サーシャ】
「……やはり恋かな。デザイナーは恋をしないと、いいものは書けないのか」
^chara02,show:false
^chara03,show:false
^chara04,show:false
^chara05,show:true
^chara06,file5:05,show:true,x:$c_left





％v_nan0183
【名波七愛】
「文章家もそう。破滅的な恋愛をしてる人は、それだけ人の心を動かせる」
^chara05,file5:03





％v_ufj0636
【ユルシュール】
「破滅的な恋愛……わ、私は何も考えていませんわよ。瑞穂と朝日と私で……そんなことありえませんわ」
^chara03,show:true,x:$c_left
^chara04,file4:1_,file5:18,show:true,x:$c_right
^chara05,show:false
^chara06,show:false





％v_lun1122
【桜小路ルナ】
「あー、これ以上話をややこしくするな。そろそろ家に戻るぞ、ユーシェには試着をしてもらうから付き合え」
^chara03,file5:08





％v_ufj0637
【ユルシュール】
「ふふっ……いいのですか？　私はあなたの技術を吸収して、あなたを超えてゆきますわよ」
^chara04,file4:0_,file5:00





％v_lun1123
【桜小路ルナ】
「ああ、いいんじゃないか。それくらいしないと私には百年経っても勝てないからな」
^chara03,file5:09





　ルナ様たちが帰宅の準備を始めたので、僕もそれに倣った。帰ってから、作業の続きをしよう。
^chara03,show:false
^chara04,show:false





％v_min1017
【柳ヶ瀬湊】
「ユーシェの朝日に対するお気に入り度ばかりが強調されてる気がする……ちくしょう、後で抱きついてやる」
^chara02,file4:1_,file5:13,show:true,x:$center




％v_asa1988
【小倉朝日】
「み、湊……お嬢様。抱きつくのはその、いけません」
^chara07,file5:05





％v_min1018
【柳ヶ瀬湊】
「あ、カチンときた。もう決めた、友情とかどうでもいいから抱きつく。私のほうがユーシェより好きじゃないとか思われたら困るし」
^chara02,motion:ぷるぷる,file4:2_,file5:05
^se01,file:SE138





　湊の闘志に火がついてしまった。僕も真っ向からその友情を受け止めよう……って、何だか変な方向に僕の器が広がりつつあるような。





％v_min1019
【柳ヶ瀬湊】
「こら、何にやにやしてんの。油断すると後ろからいくよ？」
^chara02,file5:08
^se01,$fadeout,file:none




％v_asa1989
【小倉朝日】
「あっ、やめてやめて……でも抱きつく時は言ってね、びっくりするから」





％v_min1020
【柳ヶ瀬湊】
「う、うん……言ってからにする。それはね、私だってね……結構未練がましいことしてるってわかってるし……」
^chara02,file4:1_,file5:13





　……だからこそ、湊の気持ちを大事にしたいって思うことを。彼女に対する償いの一言で片付けたくはない。
^chara02,file5:18




％v_asa1990
【小倉朝日】
「私は、湊のことを大事に思ってます。そのことは、ずっと変わりません」
^chara07,file5:00





％v_min1021
【柳ヶ瀬湊】
「……はぁ。『朝日』でふられても実感ないよ？　それで、ふらふらしちゃうんだよ」
^chara02,file4:0_,file5:03





％v_min1022
【柳ヶ瀬湊】
「でも……ありがと。私のことは気にしないでいいよ。どうせなら幸せになって、いっぱい妬かせて」
^chara02,file5:00





　湊はそう言って笑うと、僕より先に教室を出ていく。彼女が背中を見せるあいだに、その頬から流れたものが夕日の中できらめきを残した。
^chara02,show:false







^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^music01,file:none






^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG07c





　……深夜の２時を回ろうという時間。どうしてもしっくりこないところがあって試行錯誤しているうちに、こんな時間になってしまった。






^message,show:false
^bg04,file:bg/BG_bl,alpha:$80





　目蓋が勝手に重くなる。ちょっと休むだけ……ここが終わるまでは、僕は……。







^sentence,fade:rule:500:ブラインド_端縦
^bg01,file:bg/BG07c
^bg04,show:false





^effect,motion:縦衝撃




％v_asa1991
【小倉朝日】
「……はっ」
^chara07,file3:4_,file5:15





　意識が簡単に落ちそうになった……今日はもう、寝るしかなさそうだ。昔はどれだけ徹夜しても大丈夫だったのに。





　……昔はりそなとオンラインゲームをしてるうちに、朝を迎えてたんだけど。そのころと比べると、全然充実してるといえるな。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_bl







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG04d





　お手洗いに行って、部屋に戻る。そして、暗いリビングを通り抜けていこうとしたとき……。




％v_asa1992
【小倉朝日】
「……ん？」
^chara07,file5:01






^se01,file:SE710





　誰かが階段を上がっていく足音が聞こえた。音を殺していたけど、どうしてもゼロには出来ない。





　……っ、まずい。僕の部屋、カギを閉めてなかった……瑞穂様の衣装を出しっぱなしなのに……！
^music01,file:BGM33







^sentence,fade:rule:500:wipe_02:$00
^message,show:false
^bg01,file:bg/BG_bl





　慌てて部屋に戻る。僕の頭には、前に教室で誰かに見られていたときの記憶がよぎっていた。





　まさか、家に忍び込んでまでデザインを盗むなんてことは……いや、可能性はゼロとは言い切れない。







^message,show:false
^bg01,file:bg/BG07c
^effect,motion:振動
^se01,file:SE231




％v_asa1993
【小倉朝日】
「……っ、ああ、良かった……」
^chara07,file5:03
^music01,file:none





　部屋に駆け込むと、机の上の衣装が目に入った。良かった、何も変わったことは……、




％v_asa1994
【小倉朝日】
「……あれ？」
^chara07,file5:01





　衣装のとなりに、折りたたんだ紙が置いてある。それは、デザインノートのページを切り取ったものだった。






^se01,file:SE681





　それを手にとって広げたところで……僕は自分でも驚くくらいに、ぽろぽろと涙をこぼしていた。





　紙に書かれている絵がにじまないように、はしたなくも袖で涙を拭う。そうしても、しばらく涙が止まらなかった。




％v_asa1995
【小倉朝日】
「……瑞穂……」
^chara07,file5:12
^music01,file:BGM14





　その紙片は、僕が行き詰まっていたところに対しての、瑞穂の指示書だった。





　……どうして彼女がここに来たのか。自分のデザインの難しいところを知ってて……それを気にかけて。





　身体が弱っているのに、こんな時間まで起きていて……僕にこの紙を渡す機会を待ってくれてた。





　今日の朝の瑞穂の姿を見て、僕は仕方ないんだと諦めていた。嫌われているところからやり直すのは、スタートラインに戻るのと同じなんだと。





　けれど……違ってた。彼女は僕の知ってる瑞穂のままで……優しく笑っていた彼女のまま、何も変わってはいなかったんだ。




％v_asa1996
【小倉朝日】
「ああ……僕は全然だめだ。でも……」
^chara07,file5:29





　デザインを盗みに人が入ったのかもなんて思った自分が情けなく感じる。けれどさっきの足音は……瑞穂じゃなく、どちらかといえば北斗さんのようだった。





　……彼女も見てくれている。僕に賭けてくれている、言葉はなくてもそれが伝わってくる。




％v_asa1997
【小倉朝日】
「……よしっ」
^chara07,file5:09





　きっぱりと涙を拭ったあと、僕はふたたび作業を始める。疲れなんて吹き飛んでしまった……瑞穂の指示を見て、身体が水を得た魚のように生き生きとしている。






^sentence,fade:rule:500:wipe_07:$00
^message,show:false
^bg01,file:bg/BG30h





　窓の外を見やると、そこには冬の気配がする夜空……ショーの日まで、残された時間は限られてる。
^sentence,fade:rule:500:wipe_07:$00





　……僕は衣装を着ることが出来ない。それをどう解決するかはまだ、答えが見いだせていない。





　それでも僕は、もう立ち止まることはしない。僕はひとりじゃない……みんながいて、そして瑞穂もいてくれる。それがよく分かったから。














^sentence,fade:cut
^bg03,$base_bg,file:motion/シャッター縦,show:false,pri:900,rep0:bg/EC01






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg03,show:true






^include,シャッターエンド2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
