@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"ロシアンブルー（たぶん）","９月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13a","桜小路ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂／女生徒Ａ"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset






































































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG19a
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:01












％v_lun3594
【桜小路ルナ】
「くだらない……」
^music01,file:BGM50





　教室の隅。同級生たちに聞こえないよう気を使いつつ、ルナ様は僕だけを聞き役にぼやき始めた。





％v_lun3595
【桜小路ルナ】
「これが服飾に携わる生徒のすることか。喫茶店の衣装が自作というならまだ頷けるが」
^chara01,file5:08




％v_asa2711
【小倉朝日】
「まあまあ。時間もありませんでしたし」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:0_,file5:00,show:false





％v_lun3596
【桜小路ルナ】
「ただのおままごとじゃないか」
^chara01,file5:06




％v_asa2712
【小倉朝日】
「おままごとは、仲間意識を高め、協調性を計るのには適していると思います」
^chara07,file5:06





％v_lun3597
【桜小路ルナ】
「悪かったな、協調性が不足していて。私はおままごとなんてしたことないんだ」
^chara01,file4:2_,file5:05




％v_asa2713
【小倉朝日】
「子どもの頃から私が側にいればよかったのですが」
^chara07,file5:00











【桜小路ルナ】
「…………」
^chara01,file5:02





　あれ？　否定されない？





　もしかして僕とおままごとをしてみたかったと思ってくれたんだろうか。今度ふたりきりのときに、駄目元でお誘いしてみようかな。





％v_lun3598
【桜小路ルナ】
「まあ文化祭の意義には納得した。というよりも、私がくだらないと言ったのはそこじゃない」
^chara01,file5:01





％v_lun3599
【桜小路ルナ】
「なんだ猫耳って。意味がわからない。私が喫茶店に入ったとして、それを頭に付けた人間が給仕に来たら、猫耳引っぺがして床に叩きつけるぞ」
^chara01,file5:08




％v_asa2714
【小倉朝日】
「頭の上へ着けているのに、ルナ様の手が届くでしょうか？」
^chara07,file5:04





　睨まれた。今のは僕が悪かったと思う。
^chara01,file4:2_,file5:05





％v_lun3600
【桜小路ルナ】
「なるほど、何故猫耳なのか少しだけ趣旨がわかった。朝日が恥ずかしがるなら、君の頭に猫耳を着けるのも面白いな。つまり恥ずかしがる女性を見て楽しむ喫茶店ということだな。風俗じゃないか」
^chara01,file5:00




％v_asa2715
【小倉朝日】
「いえ、お客様の目当てはかわいいアイテムを身に付けたかわいい女の子であって、決して嗜虐趣味や羞恥プレイ目的で訪れるのではありません」
^chara07,file5:03




％v_asa2716
【小倉朝日】
「というよりも自分たちが好んでやってる以上、羞恥プレイの体をなしません」
^chara07,file5:04





％v_lun3601
【桜小路ルナ】
「朝日はそんなものを着けて人前に出ることになったら、恥ずかしいと思わないのか」
^chara01,file5:08





　はい。猫耳以上に恥ずかしい女装をすでにしているので。




％v_asa2717
【小倉朝日】
「ルナ様にやれと命じられれば、全く気になりません。ためしに着けてみましょうか？」
^chara07,file5:06




　支給されて手にしていた猫耳を頭の上へのせてみる。ルナ様はふうんと言った程度で、特に反応を示さなかった。
^chara01,file5:01




％v_lun3602
【桜小路ルナ】
「私はそんな格好をさせられることになったら絶対に嫌だ。朝日も外せ、みっともない」
^chara01,file4:0_
^chara02,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:0_,file5:08,x:1600





^sentence,wait:click:100
^chara02,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:0_,file5:08,x:790,time:100
^se02,file:SE112

^chara02,motion:ぷるぷる,speed:200

％v_miz3226
【花之宮瑞穂】
「外しちゃうの！？」
^message,fontsize:29:29
^chara02,motion:頷く,x:$c_right,time:200
^se01,file:SE810
^se02,file:SE113


　遠くから温かい目で見守っていた瑞穂様がすっ飛んできた。僕は猫耳を外しながら、申し訳ありませんと謝った。
^message,fontsize:24:24





％v_miz3227
【花之宮瑞穂】
「ああもったいない……朝日にかわいいアイテムなんて、すごく相性が良くて素敵だったのに……アイドルみたいで」
^chara02,file5:03

^sentence,fade:cut
^chara01,file4:2_,file5:02

％v_lun3603
【桜小路ルナ】
「そうか。じゃあ朝日を好きなだけ使っていいから、私は見逃してくれ。いつの間に決まったのか知らないが、私のホール担当の時間を朝日に変えて、朝日のキッチン担当の時間を私に変えてほしい」
^chara01,x:$c_left,time:300
^se01,file:none
^se02,file:none












％v_min3224
【柳ヶ瀬湊】
「こりゃー、ルナにも協力してもらわないと困るよ！　みんなも自由行動の時間は欲しいんだから。ちゃんと自分の当番は守ってね、はい猫耳」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:05

^sentence,fade:cut
^chara01,file5:01
^chara02,file5:01

　ルナ様は差しだされた猫耳を手に取ると、そのまま僕に渡してきた。仕方ないので着けておいた。
^chara01,motion:頷く,x:$left,time:300
^chara02,motion:頷く,x:$right,time:300


％v_miz3228
【花之宮瑞穂】
「わあ、かわいい」
^chara02,file4:1_,file5:19
^se01,file:SE153





％v_min3225
【柳ヶ瀬湊】
「うぅ、かわいいけど心情的に納得いかない……てか朝日にも手伝ってもらうけどルナも。はい着けて」
^chara03,file5:06

^sentence,fade:cut
^chara03,file4:1_,file5:02

^sentence,wait:click:300
^chara03,x:465,time:300

^sentence,fade:cut
^chara01,file4:0_

％v_lun3604
【桜小路ルナ】
「嫌だ。私は裏方に回る。私の使用人と役割を変えるなら、なんの問題もないはずだ。大体、私に接客業が向いてないことは君たちもよく知っているだろう。朝日が適任だ」
^chara01,x:140,time:300



^se01,file:none




％v_ufj3276
【ユルシュール】
「オホホホホ、クラス全員で決めたことも守れないなんて、ルナは子どもですわね」
^chara04,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:04,x:815

^sentence,fade:cut
^chara02,file5:00

^sentence,wait:click:300
^chara02,motion:頷く,x:1140,time:300

％v_lun3605
【桜小路ルナ】
「集まってくるな。どうして次から次へとこっちに来る。開店の準備をもっと真剣に進めたらどうだ」
^chara01,file4:2_,file5:05



％v_ufj3277
【ユルシュール】
「何もせずに朝日と話していたルナから言われたくありませんわ」
^chara04,file5:01





％v_lun3606
【桜小路ルナ】
「うるさい。ユーシェのくせにまっとうなことを言うなんて生意気だ」
^chara01,file5:08





％v_ufj3278
【ユルシュール】
「それとクラスの一員である以上、普段の立場は忘れて自分の役割を果たしてもらわなくては困りますわよ」
^chara04,file5:00





％v_min3226
【柳ヶ瀬湊】
「正論だ」
^chara03,file4:0_,file5:07

^sentence,fade:cut
^chara01,file5:05

^sentence,wait:click:150
^chara01,motion:頷く,speed:200

％v_lun3607
【桜小路ルナ】
「いーやーだ！　私は猫耳など着けたくない！」
^chara01,motion:頷く,speed:200

^sentence,fade:cut
^chara03,file5:05

％v_min3227
【柳ヶ瀬湊】
「こっちはただの我儘だ！」
^chara03,motion:ぷるぷる,speed:200
^se01,file:SE810



％v_lun3608
【桜小路ルナ】
「わかった、君たちがそこまで言うなら、自分の責務は果たそう。ただ、余計な装飾は着けたくない。普通にエプロン着けてウェイトレスをするのではいけないのか？」
^chara01,file4:0_,file5:01

^sentence,fade:cut
^chara02,file5:05


％v_miz3229
【花之宮瑞穂】
「駄目。はい、着けて」
^chara02,x:1040,time:100

^sentence,fade:cut
^chara01,file5:07
^chara04,file5:09

％v_ufj3279
【ユルシュール】
「面白そうですわ、私が着けてあげますわ」
^chara04,x:715,time:100

^sentence,fade:cut
^chara01,file5:03
^chara02,file5:14
^chara03,file5:08
^chara04,file5:14

^chara02,x:840,time:100
^chara03,x:250,time:100
^chara04,x:615,time:100

％v_lun3609
【桜小路ルナ】
「ここまで嫌がってるなら許してくれてもいいじゃないか。君たちはいつから嗜虐趣味に目覚めたんだ……っと」
^chara01,motion:ぷるぷる,speed:200
^se01,file:SE108





　猫耳を手ににじり寄るユルシュール様から逃れようとしたルナ様だけど、じりじりと横に移動した数歩目で湊の両手に捕まった。
^chara01,file5:07

^sentence,fade:cut
^chara01,file5:05

％v_lun3610
【桜小路ルナ】
「なっ！？」
^chara01,motion:ぷるぷる,speed:200
^se01,file:SE811


　がっちりと肩を押さえつけられたルナ様は身動きをとることすらできない。湊すごい。さすが昔、僕相手に関節技の練習をしただけのことはある。体のどこを押さえれば人が動けなくなるかわかってる。
^chara01,motion:頷く,speed:200
^chara02,x:740,time:100
^chara04,x:515,time:100





％v_lun3611
【桜小路ルナ】
「湊、なにをしている？　これは立派な暴力行為だぞ？」
^chara01,motion:ぶるぶる永久,speed:200

^chara01,motion:0


％v_min3228
【柳ヶ瀬湊】
「ううん、ルールを守らないルナにお腹とかをくくってもらうためだよ」
^chara03,file5:04
^se01,file:none

^sentence,fade:cut
^chara02,file5:19
^chara03,file5:08

％v_miz3230
【花之宮瑞穂】
「そうそう、一度着けてしまえば、後はどうでもよくなるはず。さ、いま見ているのは私たちしかいないから。覚悟を決めて？」
^chara02,x:640,time:100
^chara04,x:465,time:100

^sentence,fade:cut
^chara01,file5:08

^sentence,wait:click:100
^chara01,motion:ぷるぷる,speed:200

^sentence,wait:click:100
^chara01,motion:頷く,speed:200

％v_lun3612
【桜小路ルナ】
「やっ、やめろ、朝日助けて！　あ、あ――っ！」
^chara01,motion:ぷるぷる,speed:200


^chara01,file0:none,show:false
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none


％v_asa2718
【小倉朝日】
「ルナ様……申し訳ありません」
^chara07,file5:14





　僕は僕で北斗さんに腕を拘束されていた。とんでもない怪力でホールドしながら「申し訳ありません」と優しく囁く北斗さんの声には、もし僕が心から女性なら惚れてしまうだろうなと思える色気があった。
^chara07,file0:none





^message,show:false
^music01,file:none






^sentence,fade:rule:800:wipe_08:$00
^bg02,file:ev/LUN06A



％v_ufj3280
【ユルシュール】
「あら、普通に似合いますわ」
^effect,motion:縦揺れ
^music01,file:BGM20
^se01,file:SE108





％v_min3229
【柳ヶ瀬湊】
「ほんとだ。普通にかわいい」





％v_miz3231
【花之宮瑞穂】
「これだけかわいければお客さんが来ても大丈夫。もう怖くないでしょう？」





％v_lun3613
【桜小路ルナ】
「……～～～っ！！」





　頭に猫耳を装着されたルナ様は、涙目になり、歯を食いしばりながら羞恥プレイに耐えていた。




％v_lun3614
【桜小路ルナ】
「君たちは……こんな精神的リンチのような真似をして楽しいのか……」
^se01,file:none





％v_ufj3281
【ユルシュール】
「クラスの全員が同じことをするのに、会議へ出席もしなかったルナだけが拒否できると思っているんですの？」





　言いかえす余地がないほど正論だった。





　だけどユルシュール様に言い負かされることをルナ様が良しとするはずもなく、余計にぎりりと歯を食いしばらせることになった。




％v_y013003
【女生徒Ａ】
「まあルナ様も猫耳を？　大変素敵でございます、江里口金属でございます」
^se01,file:SE153




％v_y023003
【女生徒Ｂ】
「本当、これほど愛らしいお姿を目にできるなんて、この上ない眼福でございます。成松重工でございます」
^se01,file:SE153




％v_y033001
【女生徒Ｃ】
「桜小路さん、成富ホールディングスのケメ子よ。今日の貴女は素敵ね」
^se01,file:SE153





％v_y043003
【女生徒Ｄ】
「てかさー、この手のかわいい系アイテムが肌とか髪の色に本気で映える気だよね。もう一日ホール出てもらった方がいんじゃね？」




　しかもありがたいことに皆様が誉めてくれるので、ああ、ルナ様の顔の赤さがとんでもないことに。
^se02,file:黄色い歓声～きゃーきゃー





％v_min3230
【柳ヶ瀬湊】
「朝日は？」




％v_asa2719
【小倉朝日】
「は？」





％v_min3231
【柳ヶ瀬湊】
「朝日の感想は？　今のルナを見てどう思う？」


　即座にルナ様の視線の刃が僕の喉元へ突きつけられた。そのお気持ちを察するに「余計なことを言ったらギロチン」。
^effect,motion:フラッシュ点滅2
^se01,file:SE143
^se02,file:none





　でも、だからと言って嘘は言えないし、ルナ様の容姿を否定するなんてできないし。




％v_asa2720
【小倉朝日】
「自分の主人を愛でてしまいたいと考えるほど、かわいらしいと思います」





　その一言は当然余計だった。
^music01,file:none




％v_lun3615
【桜小路ルナ】
「あっ」
^message,fontsize:29:29






^message,show:false
^bg02,file:ev/LUN06B




％v_lun3616
【桜小路ルナ】
「さぁあああひいいいいいいぃ！！！」
^message,show:false,fontsize:36:36
^music01,file:BGM21
^se01,file:SE030




　どうしよう、超怖い。ルナ様、大変怒っていらっしゃる。
^message,show:false,fontsize:24:24





　だけど動けない。湊が押さえてるから動けない。圧倒的な腕力の差。




％v_lun3617
【桜小路ルナ】
「……ッ！」
^effect,motion:横衝撃












％v_lun3618
【桜小路ルナ】
「…………」










％v_lun3619
【桜小路ルナ】
「湊。手を離してくれたら、今夜『たれや』のバームクーヘンをごちそうする」
^se01,file:none


％v_min3232
【柳ヶ瀬湊】
「あい」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:15,x:640,time:0
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:08,show:false,x:815,time:0
^face,show:false






^sentence,fade:rule:300:wipe_09:$00
^message,show:false
^bg02,file:none
^chara01,show:true
^chara02,show:true
^face,show:true


















　そんな酷い。湊はものに釣られて、あっさりと手を離した。頭の猫耳を外したルナ様が、僕に向かってまっすぐ歩いてくる。
^chara01,file2:M_










　かわいいって言ったのは僕だけじゃないのに、何故。
^chara01,file4:2_
^chara02,file0:none

^chara01,file5:02



％v_lun3620
【桜小路ルナ】
「朝日」
^chara01,file5:00




％v_asa2721
【小倉朝日】
「はい」
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:0_,file5:12,show:false





％v_lun3621
【桜小路ルナ】
「これを渡しておこう。ホール担当になったときは使うといい」
^chara01,file4:0_,file5:04



　猫耳を手渡された。その指先まで赤く染まっていた。それを見た僕はとりあえず頭を下げた。
^effect,motion:縦衝撃
^se01,file:SE122




％v_asa2722
【小倉朝日】
「も、申し訳ありません」
^chara07,file5:05





％v_lun3622
【桜小路ルナ】
「謝る必要はない。私はこんな場所で君を叱ったりするほど弁えない人間ではないつもりだ」
^chara01,file5:09





　あれ？　怒られない？





　許しを得ずに顔を上げると、その目はまだ微かに潤んでいた。




％v_lun3623
【桜小路ルナ】
「そう。人前では過激になりそうだから、ここでは叱らない」
^chara01,file4:2_,file5:00
^se01,file:none





％v_lun3624
【桜小路ルナ】
「それと許すつもりも全くない。続きは屋敷へ戻ってからだ」
^chara01,file5:09



％v_asa2723
【小倉朝日】
「ルナ様、お許しください」
^chara07,file5:14





％v_lun3625
【桜小路ルナ】
「嫌だ。私が味わった以上の羞恥を与える。たっぷりかわいがってやる。そこの君たちすまない、道を開けて欲しい」
^chara01,file5:05





　ルナ様に声を掛けられ、このプチ騒ぎを見るため輪を作っていた生徒たちの一部が囲みを解いた。
^chara01,file0:none





％v_y013004
【女生徒Ａ】
「ルナ様、素敵でした。江里口金属でございます」





％v_y023004
【女生徒Ｂ】
「ルナ様、可憐でございます。成松重工でございます」





％v_lun3626
【桜小路ルナ】
「ありがとう、感謝する、とても嬉しい」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:04,show:false,x:1260,time:0




　掛けられた声に一つ一つ応え、ルナ様は教室の出口まで辿りついた。ドアを開いて廊下へ出る直前、半身分だけ振りかえった彼女は、僕だけを見てにたりと笑う。
^chara01,file4:2_,file5:09,show:true
^se01,file:SE303





　意味するところはおそらく「いま同級生に掛けられた言葉の数だけの屈辱を君に返す」。










　ああ……今夜は衣装製作ができそうもないなあ。一体なにをさせられるんだろう。コスプレ程度で済めばいいけど。
^chara01,file0:none
^se01,file:none











％v_y013005
【女生徒Ａ】
「ルナ様から『かわいがってやる』なんて……もしかしてあのメイド、ルナ様と親密な関係？」





％v_y023005
【女生徒Ｂ】
「素敵……ルナ様とあの愛らしいメイドなら、私、女同士でも許せるわ。ううん、むしろ美しい」





％v_y033002
【女生徒Ｃ】
「ケメ子よ。私を差しおいてルナ様の愛を独り占めするなんて……あのメイド、やるわね」





　僕とルナ様の関係を誤解した、おかしな声まで聞こえてきた。





　そんな可愛らしい関係では、ないです。顔面ケーキあたりは覚悟しておかないと……。






^message,show:false
^music01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/シャッター縦,show:false,pri:900,rep0:bg/EC01






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,シャッターエンド2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
