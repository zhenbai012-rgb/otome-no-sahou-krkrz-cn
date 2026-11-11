@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"レイピアＶＳトマホーク","４月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13a","桜小路ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂／山吹八千代／名波七愛／サーシャ／杉村北斗"
\if,ResultBtnInt[0]==1\then
	\scp,sys	\lk,0
	\sub,@@!Avg_Create
	^include,allset
	\cal,AVG_SceneOnSkip=1
	\jmp,@@SecneBack
\end
\end





^include,allset

















































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG13a
^chara01,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:02






^music01,file:BGM50











％v_yat0111
【山吹八千代】
「今日はパフスリーブからです。まず袖の脇側を０．５～１ｃｍ下げます。次に中心線から１～１．５ｃｍの間隔で点を取り、そこからさらにもう一度同じ間隔で点を取ります」






^chara01,file5:01





％v_yat0112
【山吹八千代】
「次にギャザー代を決めますが、この開く位置はどれだけパフを大きくしたいかで変わります。大きさは袖山カーブの四分の三まで。その位置と袖山中心線を三分割し……」











　八千代さん、講師を務めるのは初めてのはずなんだけど、様になってる。
^chara01,file0:none





　フィリア女学院では入学試験の段階で、服飾の基礎学力は付いているものとして判断され、僕がハウススクーリングを始めて三ヵ月後に学んだ箇所を、一ヵ月弱ですいすい通過していく。





　一般受験で入った人たちはあらかじめ勉強してきてるだろうし、僕も基本的なことは学んだから付いていけてる。新しいことを学んでるというよりは、自分が教わった内容との違いを学んでる感じだ。





　独学とは言え、ルナ様は八千代さんに教わっていただけあって、授業のスピードをものともしてない。問題はお嬢様生徒たち。





　付いていけずにメイドから教えてもらいつつ授業を受けてる子もいるし、一週間で諦め、とっくに丸投げしてる子もいる。





　その辺りはある程度予想できたことだからいいとして、僕が気になるのは同居人の二人。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:02,show:false,x:140,time:0







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG13a
^chara01,show:true
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:01,x:1140
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:06,x:465
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:0_,file5:01,x:815











％v_min0327
【柳ヶ瀬湊】
「ううっ、うっ、難しい……というよりも授業のスピードが速いよぉ……」
^message,show:false











％v_miz0135
【花之宮瑞穂】
「これほど速いものだとは想像していませんでした。和裁で学んできた授業とはまるで違うのですね……型紙の種類だけでも豊富にあって、何を学んだか復習するよりも、明日の予習で手一杯です」
^chara04,file4:1_,file5:03











％v_lun0383
【桜小路ルナ】
「速くて結構じゃないか。最後方に足並みを揃えるのではなく、先頭集団に合わせるやり方は嫌いじゃない」
^chara01,file5:00





　いかにもお兄様のやり方だけど、ルナ様の性格には合ってるみたいだ。僕が学んでいた頃の数倍のスピードで進んでるのに。











％v_lun0384
【桜小路ルナ】
「とはいえ私も、[rb,型紙,パターン]や[rb,縫製,ソーイング]の授業をみっちりやりたいわけじゃない。これらの授業の速度を倍にして、デザイン画の授業を増やして欲しいくらいだ」
^chara01,file5:01





^sentence,fade:cut
^chara03,file4:2_,file5:05





^sentence,wait:click:300
^chara03,ay:250,time:300





％v_min0328
【柳ヶ瀬湊】
「やめてえええぇ……死んじゃう……」
^chara03,motion:ぶるぶる永久,ay:500,time:300





％v_lun0385
【桜小路ルナ】
「死なない。全神経を授業に集中しろ。湊は頭が悪いわけではないのだから、教師の言うことを聞きのがさず、ひたすら黒板の文字を追っていけば付いていける。もういっそのこと瞬きと呼吸もするな」
^chara01,file5:05





^chara03,motion:0





^sentence,fade:cut
^chara03,file5:06





％v_min0329
【柳ヶ瀬湊】
「次はがんばってみる……息止めてみる」
^chara03,ay:0,time:300





％v_lun0386
【桜小路ルナ】
「冗談だ、悪かった。そのくらいの気持ちで授業に臨めということだ」
^chara01,file4:0_,file5:01





％v_min0330
【柳ヶ瀬湊】
「でも実際さあ？　授業中のルナとユーシェって、本気で『瞬きしてないの？』って思うほど集中してるよね。ひとっ言もしゃべんないし」
^chara03,file4:0_





　それは僕も意外だった。もちろん授業を喋りながら受けるほど不真面目だとも思わなかったけど、二人とも一度口を開くと止まらないタイプだから、黙々と勉強してる姿はなんだか怖い。





　いや怖いなんて言っちゃ駄目だ。学生のあるべき正しい姿だ。





％v_ufj0257
【ユルシュール】
「ルナが何も聞いてこない分、朝日は楽ですわね。まあ当然、この私も授業に遅れることなどありませんわな」
^chara02,file5:00











％v_sbj0026
【サーシャ】
「お嬢様、語尾が出雲弁になってるぞな」
^chara01,file4:2_,file5:02
^chara03,file5:02
^chara05,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:05,show:false





％v_sbj0027
【サーシャ】
「私もお嬢様に教えてあげることがなくて退屈だわ。授業の内容も一度学んだことばかりだし」
^chara05,file5:00




％v_asa0502
【小倉朝日】
「あ、サーシャさんも服飾を学んだ経験があるんですね。私もなんです」
^chara05,file0:none
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:06,show:false





^sentence,fade:cut
^chara03,file5:03





^sentence,wait:click:200
^chara03,x:640,time:200





^sentence,wait:click:50
^chara03,pri:580,time:0





^sentence,wait:click:200
^chara03,x:465,time:200





％v_min0331
【柳ヶ瀬湊】
「ほんと？　朝日、教えてぇ。ルナは自分で出来るんだから、私が朝日を借りてもいいよね？」
^chara01,file5:01
^chara03,file2:M_





　湊がばふりと腕に寄りかかってきた。さっきの授業の内容を書きとめたノートを広げてる。
^effect,motion:横衝撃
^se01,file:SE207





％v_min0332
【柳ヶ瀬湊】
「はい。じゃが的で棒的なお菓子貢ぐから、これで一つ、わかりやすく教えて？」
^chara03,file5:00
^chara04,file5:04





％v_ufj0258
【ユルシュール】
「なんですの？　日本のお菓子ですの？」
^chara02,file2:M_,file5:07





％v_miz0136
【花之宮瑞穂】
「これはなんでしょう？」
^chara04,file2:M_,file5:07
^se01,file:none





％v_min0333
【柳ヶ瀬湊】
「ユーシェはスイス人だから仕方ないとして、瑞穂はずっと日本に居て知らないんだ……」
^chara03,file4:2_,file5:07





　あ、いつの間にか「さん」が取れてる。





^sentence,fade:cut
^chara03,file5:04





％v_min0334
【柳ヶ瀬湊】
「普通にコンビニで売ってるよ？　はいどーぞ」
^chara03,x:540,time:200





^sentence,fade:rule:50:wipe_18
^bg02,file:bg/BG_wh
^chara01,file0:none
^chara02,show:false
^chara03,file0:none
^chara04,show:false
^se01,file:SE813






^sentence,fade:rule:50:wipe_18
^bg02,file:bg/BG_bl





％v_hok0024
【杉村北斗】
「ポゥ！」
^message,fontsize:29:29
^bg02,file:none
^chara02,show:true,x:890,time:100
^chara04,motion:ぷるぷる,show:true,x:390,time:100,speed:300
^chara06,motion:頷く,file0:北斗/,file1:HOK_,file2:M_,file3:0_,file4:0_,file5:03,x:140,speed:200





％v_ufj0259
【ユルシュール】
「あら、塩辛いけどおいしいですわ。でもちょっと固いですわね」
^message,fontsize:24:24
^chara02,file5:00





　湊が差しだしたじゃが的なお菓子は、北斗さんのチョップに遮られて瑞穂様には届かなかった。ユルシュール様はサーシャさんが差しだした紙ナプキンに包みつつ、かりかり食べていた。
^se01,file:none





％v_hok0025
【杉村北斗】
「柳ヶ瀬のお嬢様、お許しください。お屋敷でも我々の料理担当である小倉さんに伝えてあるのですが、瑞穂お嬢様の体内へ、甘味料等の食品添加物を吸収させるわけにはいきません」
^chara06,file5:01





％v_ufj0260
【ユルシュール】
「おいしいですわよ」
^chara02,file5:02





　ユルシュール様はかりかりかりと食べていた。一人でカップの半分食べつくしていた。
^chara02,motion:ぷるぷる,speed:300





％v_miz0137
【花之宮瑞穂】
「もしかしてこれがファックフライポテトというものでしょうか？」
^chara04,file4:2_,file5:04




％v_asa0503
【小倉朝日】
「恐れながら違います」
^chara07,file5:03





％v_miz0138
【花之宮瑞穂】
「私も一度食べてみたい」
^chara04,file5:03





^sentence,wait:click:200
^chara06,x:190,time:200





％v_hok0026
【杉村北斗】
「いけませんお嬢様。お嬢様の食事に関しては、この杉村北斗、徹底管理するよう厳しく仰せつかっております」
^chara04,file2:S_
^chara06,file2:S_





％v_hok0027
【杉村北斗】
「私がバッファローに乗って大草原を駆けまわっていた頃、部族の人間は自然の恵みしか口にしませんでした。同じ国に住まう人間でも、ホットドックを貪る入植者たちとは体の作りから違うのです」
^chara06,file5:04





％v_ufj0261
【ユルシュール】
「そうなんですの？　でも瑞穂は私より肉付きがよろしいようですわよ。こういう時に、相手の体型を指す日本語はなんと言ったかしら……」
^chara02,file2:S_,file5:03





％v_ufj0262
【ユルシュール】
「[rb,デヴ,デブ]？」
^chara02,file5:02
^music01,clear:def,file:none






^sentence,fade:cut,wait:click:1000
^bg01,imgfilter:nega
^chara02,imgfilter:nega
^chara04,file5:07,imgfilter:nega
^chara06,file5:09,imgfilter:nega
^se01,file:SE149





　うわ、怖い！　いつもクールな北斗さんが、ここまで表情を崩してるのは初めて見た。
^bg01,imgfilter:none
^chara02,imgfilter:none
^chara04,imgfilter:none
^chara06,imgfilter:none





^sentence,fade:cut
^chara06,file5:05





％v_hok0028
【杉村北斗】
「ジャ、ジャンメール伯のお嬢様、いまなんと……？　瑞穂お嬢様がデ、デ、デぅ……っ！？」
^chara06,motion:ぶるぶる永久,speed:300
^music01,file:BGM20





^chara06,motion:0





％v_ufj0263
【ユルシュール】
「そう、[rb,デヴ,デブ]ですわ。瑞穂は私より、[rb,デヴ,デブ]なのですわ。あ、自分よりグラマーな人を指す日本語は、[rb,デヴ,ブタ]でよろしいのですわよね？　どうなんですの？　[rb,瑞穂,デブ]はデヴですの？」
^chara02,file5:09





％v_min0335
【柳ヶ瀬湊】
「うわあ、外国人すごー……あのね、日本でその言葉は侮辱語として受けとられるから使っちゃ駄目だよ。てかユーシェより細い人ってそうそう居ないんだし……その胸でウエストいくつだっけ？」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:03,show:false
^face,file:柳ヶ瀬湊/MIN_F_0_0_03
^se01,file:none






^chara03,file0:none





％v_ufj0264
【ユルシュール】
「５４ですわ」
^chara02,file5:01





　その声に、ユルシュール様のサイズを知っているはずのクラスメイトたちも振りかえった。ルナ様は体型の話が悔しいのか、窓の外の雀を眺めつつ「空を飛ぶ君たちは、太陽を見上げはするのか？」と問いかけていた。
^se01,file:SE311
^se02,file:SE312





^sentence,fade:cut
^chara02,file5:00





　奇跡的なスリーサイズを誇るスイスの貴族は、じゃが的なお菓子をかりかりかりかり食べていた。もう二本しか残ってなかった。
^chara02,motion:頷く,speed:200





％v_ufj0265
【ユルシュール】
「そういえば、きのう体重を測ったら、また体重が減ってましたの……胸が小さくなりそうで怖いですわ。ところでこのお菓子もうないんですの？　もう一箱程度なら入りそうですわ」
^chara02,file5:03





％v_miz0139
【花之宮瑞穂】
「うぅ、ん……私も食べてみたかったのに、北斗が駄目だと言うから……残念です」
^chara04,file5:03
^se01,file:none
^se02,file:none





％v_ufj0266
【ユルシュール】
「太るから食べない方が良いみたいですわよ。これ以上食べるとデ……はいけないのでしたわね。確かもう一つ似た言葉があったような……ピザ？　そう、瑞穂がピザになってしまいますわ」
^chara02,file5:02





^sentence,fade:cut,wait:click:500
^bg01,imgfilter:nega
^chara02,imgfilter:nega
^chara04,imgfilter:nega
^chara06,file5:09,imgfilter:nega
^se01,file:SE149





^sentence,wait:click:100
^bg01,imgfilter:none
^chara02,imgfilter:none
^chara04,imgfilter:none
^chara06,imgfilter:none





^sentence,wait:click:300
^chara06,motion:ぶるぶる永久,speed:300





％v_hok0029
【杉村北斗】
「嘘にも勝るこの屈辱！」
^chara06,scalex:0,scaley:600,time:200,addcolor:$00ff00
^se02,file:SE804





％v_min0336
【柳ヶ瀬湊】
「あれ？　ピザってユーシェの地元が本場っぽい感じじゃないの？　ほらマルゲリータとか？」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:07
^chara06,show:false,scalex:100,scaley:100,time:0,addcolor:$000000





％v_ufj0267
【ユルシュール】
「ああ、ピッツァのことですのね。何故それが太っていることと繋がるんですの？　ピッツァは私もスイスにいた頃は食べていましたけど太っていませんわよ？　それどころか、私より瑞穂の方が太っていますわよ？」
^chara02,file5:00
^chara03,file0:none






^sentence,fade:cut
^chara06,show:true





^sentence,wait:click:150
^chara06,x:640,ay:150,rotz:40,time:100





^sentence,wait:click:150
^chara06,x:140,ay:150,rotz:630,time:100





^sentence,wait:click:150
^chara06,x:940,ay:150,rotz:200,time:100





％v_hok0030
【杉村北斗】
「アゥワワワワ！　アゥワワワワ！」
^chara06,x:740,ay:0,rotz:320,time:100





　踊ってる踊ってる！　北斗さん踊りはじめてる！
^se01,file:SE811
^se02,file:none





　いつもならユルシュール様を言い負かして止めてくれるルナ様が、自分に不利な話題だからか一切無視して入ってこない。お願いです、放置してないで止めてください！
^chara06,motion:0,file0:none,show:false,rotz:0





％v_miz0140
【花之宮瑞穂】
「さっきから、気にしないようにしていましたけど……ユーシェ？　面と向かって太っているだなんて酷いです。いくら自分が細いからって、謝ってください」
^chara04,file5:05





％v_ufj0268
【ユルシュール】
「でも事実ですわ、もっと痩せた方がよろしくてよ。オホホホ、自覚はありましたけど、改めて細いと言われると、少しいい気分になってきましたわ」
^chara02,file5:04





^sentence,fade:cut
^chara02,file5:00





　世間から見て「痩せ過ぎ」の部類に入る瑞穂様は、それ以上の「おかしい」部類へ入るユルシュール様にお腹を触られた。
^chara02,x:640,time:200
^se01,file:SE103





％v_miz0141
【花之宮瑞穂】
「きゃ」
^chara04,motion:驚き,file5:19





％v_ufj0269
【ユルシュール】
「この辺りの肉を減らした方がよろしくてよ。オホホ」
^chara02,file5:04





^sentence,fade:rule:200:集中
^bg02,file:bg/BG_wh
^chara02,file0:none
^chara04,file0:none





^effect,motion:フラッシュ点滅







^effect,motion:フラッシュ点滅,mulcolor:$FFFF00
^se01,file:SE744





^sentence,fade:rule:100:wipe_18
^bg02,file:bg/BG30a,imgfilter:nega





％v_hok0031
【杉村北斗】
「トマッ――ホホホォオオォォおおおおおおク！！！」
^message,fontsize:32:32
^chara06,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:09





^sentence,fade:rule:100:集中_中央
^message,fontsize:24:24
^bg02,file:bg/BG_wh,time:100,imgfilter:none
^chara06,file0:none
^se02,file:SE065








^sentence,fade:rule:100:集中_中央
^bg02,file:bg/BG_bl
^chara03,file0:サーシャ/,file1:SBJ_,file2:M_,file3:0_,file4:0_,file5:05,show:false,pri:555





％v_sbj0028
【サーシャ】
「いやん」
^sentence,fade:rule:100:菱形
^bg02,file:none
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:00,x:1140
^chara03,file0:サーシャ/,file1:SBJ_,file2:M_,file3:0_,file4:0_,file5:05,show:true,x:890
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:2_,file5:07,x:190
^chara05,motion:ぶるぶる永久,file0:北斗/,file1:HOK_,file2:M_,file3:0_,file4:0_,file5:09,show:true,x:390,pri:560,addcolor:$99ff80,speed:300
^chara06,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:08,show:true,x:40
^se01,file:SE067





　どこから取りだしたのかわからない北斗さんの斧……ていうかトマホーク？を、サーシャさんが細長い剣で受け流した。あれは西洋剣……レイピアだ。
^chara05,motion:0





％v_sbj0029
【サーシャ】
「北斗？　各お嬢様方への直接攻撃は、事前の取り決めで禁止されていたはずよ？　攻撃する時は全て従者へ。あなたも自分の居ない隙に、瑞穂お嬢様を私に狙われては困るでしょう？」
^chara06,x:480,ay:60,time:300
^music01,file:BGM22
^se02,file:none





％v_sbj0030
【サーシャ】
「ねえあなた、ユルシュールお嬢様の髪の毛が１ｍｍでも削れていたら、どう責任を取るつもりだったの？　そちらのお嬢様の髪型を、君の昔の部族のお仲間と同じにしてもよろしくてよ？」
^chara03,file5:01








^sentence,fade:cut
^chara05,addcolor:$000000





％v_hok0032
【杉村北斗】
「我々ハ嘘ツカナイ。我々ハ誇リ高キ部族。我ラヲ侮辱スル者ニ草原ノ神ノ怒リヲ――ウゥウウゥララァアアアア！」
^face,file:北斗/HOK_F_0_0_09
^chara05,motion:ぶるぶる永久,speed:300
^chara06,x:570,ay:110





^chara05,motion:0
^music01,file:none





^sentence,fade:rule:300:集中_中央
^bg02,file:bg/BG_wh
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none
^chara05,file0:none
^chara06,file0:none,x:640,ay:0





^sentence,fade:rule:300:集中_中央
^bg02,file:ev/ZZZ06A
^music01,file:BGM21





^sentence,wait:click:200
^bg02,x:160,y:720,scalex:200,scaley:200,time:200





％v_sbj0031
【サーシャ】
「アッハハハハ、北斗と戦うのも久しぶりじゃなぁい？　それそらそら、アン・ドゥ・トロヮ！　アン・ドゥ・トロヮ！」
^bg02,x:640,y:360,scalex:100,scaley:100,time:200
^se01,file:SE049,loop:true,vol:200






^sentence,wait:click:200
^effect,motion:フラッシュ点滅,mulcolor:$FFFFFF





^sentence,wait:click:200
^bg02,x:1280,scalex:200,scaley:200,time:200





％v_hok0033
【杉村北斗】
「ダイビング・トマホーク・クラッシャアアアァー！　ウラッ！　ウララッ！　ウラッ、ウラ、ウラァアアアッ！」
^bg02,x:640,scalex:100,scaley:100





^effect,motion:フラッシュ点滅





％v_sbj0032
【サーシャ】
「ワーオ！　ワーオ！　アッハ――ン！」
^message,fontsize:36:36
^effect,motion:振動継続






^sentence,fade:rule:300:wipe_12:$00
^message,fontsize:24:24
^effect,motion:def
^bg02,file:none
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:05,x:640
^music01,file:none
^se01,file:none











％v_lun0387
【桜小路ルナ】
「君たち、学校の外でやれ。これ以上教室で続けるのなら、ユーシェと瑞穂を含めた四人まとめて桜屋敷から追い出す」
^chara03,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:06,show:false,x:1040,pri:540,time:0
^chara05,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:06,show:false,x:240,pri:520
^music01,file:BGM50






^chara03,show:true
^chara05,show:true
^se01,file:SE307





　本能を解放しかけた二人も、絶対強者のルナ様には逆らわなかった。素直に教室を出て、学院の外へ向かったみたいだ。
^chara03,file0:none
^chara05,file0:none







^se01,file:SE307
^se02,file:SE301





　その直後に授業が始まったから、二人とも慌てて帰ってきた。
^chara03,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:08
^chara05,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:07





^message,show:false







^sentence,fade:anime:$timeshutter:アニメーション/シャッター昼_縦
^chara01,file0:none
^chara03,file0:none
^chara05,file0:none
^chara06,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:00,show:true,x:640
^music01,clear:def,file:none
^se02,file:none
^se01,file:none






^music01,file:BGM12





％v_yat0113
【山吹八千代】
「今日からマーケティングの授業は実際の店舗へ行ってもらいます。先週までのノートを元に、今年の流行のラインや色を聞いてメモしてきてください」





％v_yat0114
【山吹八千代】
「当然ですが、目的を済ませたあとは、いつまでも校外をうろうろしないこと。授業に関係のない遊びをしているのを見つけた場合は成績に関わります。当校の制服を着て外出していることを自覚してください」
^chara06,file5:01





％v_yat0115
【山吹八千代】
「質問は？」
^chara06,file5:02





％v_miz0142
【花之宮瑞穂】
「優先して回るべき店舗や、注目する特定のアイテムなどはありますか？」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:0_,file5:00,show:false





％v_yat0116
【山吹八千代】
「今回は初回なので自由とします。気付いたことは、とにかくメモを取ってください。もちろんお店の外へ出てから書きこむこと。教室へ戻ってからノートにまとめる時間が必要なことも忘れずに」
^chara01,file0:none,show:true
^chara06,file5:04





％v_yat0117
【山吹八千代】
「では動いてください」
^chara06,file5:00











　八千代さんが教室内に残ってるせいで大っぴらには騒げないけど、みんな授業中に外へ出られるのは楽しみみたいだ。既に他の生徒たちはグループを作って出かける準備を始めていた。
^chara06,file0:none





　となると、僕たちもグループを作って……四人のお嬢様方とそのメイドで動く感じかな？
^chara02,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:02,show:false,x:890,time:0
^chara03,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:05,show:false,x:390,time:0
^chara04,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:06,show:false,x:1140,time:0
^chara05,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:2_,file5:03,show:false,x:140,time:0






^chara02,show:true
^chara03,show:true
^chara04,show:true
^chara05,show:true





％v_sbj0033
【サーシャ】
「フン！　この粗暴な女と一緒に歩くなんてお断りだわ！」





％v_hok0034
【杉村北斗】
「こちらこそ願い下げですとも。そもそも君とは美的感覚が合わないんだ。我が部族の男に、女の真似をする臆病者などいない」
^chara03,motion:頷く,speed:200





^sentence,fade:cut
^chara02,file5:08





^sentence,wait:click:100
^chara02,motion:頷く,speed:300
^se01,file:SE108





％v_sbj0034
【サーシャ】
「そっちこそ男の格好してんじゃないのよ！」
^chara02,motion:頷く,speed:200





％v_hok0035
【杉村北斗】
「これは瑞穂お嬢様の男性嫌いを少しでも克服するため、やむを得ず男装しているだけだ。自分のために性別を変えた君と一緒にするな」
^chara03,file5:02





％v_ufj0270
【ユルシュール】
「あー……これは強制的な仲直りが必要ですわね」
^chara04,file5:03
^se01,file:none





％v_miz0143
【花之宮瑞穂】
「そうですね……私たちが仲良くしていれば、二人も仲直りをしなくてはならなくなるでしょうから」
^chara05,file4:0_,file5:00





％v_ufj0271
【ユルシュール】
「というわけで、私たちは四人で別行動をさせてもらいますわ。皆様の前で、これ以上言い争いをさせるわけにもいきませんから。はあ、当家のメイドともあろう者が恥ずかしいですわ。ごめんあばずれ」
^chara04,file4:0_,file5:00





％v_miz0144
【花之宮瑞穂】
「北斗も私のためとは言え、いつまでも怒っていてはいけませんよ」
^chara04,file4:1_,file5:06
^chara05,file4:2_,file5:05






^chara02,file0:none
^chara03,file0:none
^chara04,file0:none
^chara05,file0:none





　八人行動かと思っていたら、二組は休み時間の遺恨がまだ残っていたみたいだ。パワーバランスを保つために、四人で外へ向かってしまった。
^se01,file:SE305











　となると、僕を含めて残るは四人。
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:01,x:390
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:1_,file5:01,x:890
^chara04,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:02,x:1140





％v_lun0388
【桜小路ルナ】
「この授業ほど意味のない時間もないな」
^chara01,file5:08





　ルナ様は不機嫌顔だった。
^se01,file:none





％v_lun0389
【桜小路ルナ】
「この高度に発達した情報化社会で、足を使って店を回るだと？　馬鹿げてる。昭和か。時間の無駄だ」
^chara01,file4:0_




％v_asa0504
【小倉朝日】
「ルナ様、ノートの提出もありますので、どうかご理解ください。特別授業ですから、一度単位を取りのがすと成績に響く可能性も……」
^chara07,file5:01





％v_lun0390
【桜小路ルナ】
「私は、絶対、行かない」
^chara01,file4:2_





　わかりやすいまでにツーンとそっぽを向かれた。擬音が聞こえてくるようだった。
^chara01,file5:02





　でも仕方ない。今日は太陽が燦燦と輝く快晴だ。日傘を持って歩いたとしても、ルナ様の肌に良くないかもしれない。





％v_lun0391
【桜小路ルナ】
「朝日が私の分まで調べて来るように。というよりも、こんな時のために朝日がいるんだ。私は教室でデザイン画を描いているから、この授業は完全に任せる」
^chara01,file4:0_,file5:01





％v_min0337
【柳ヶ瀬湊】
「ん？　ルナが一人になるの？　だったら朝日も一緒に残っていいよ。私のやつ後で写させてあげる」
^chara02,file4:0_,file5:00





％v_min0338
【柳ヶ瀬湊】
「お店見て回るだけでいいんでしょ？　今までパターンとか縫製が全然だった私でも、これならみんなと同じようにできるもんね。任せたまえよ任せたまえよ」
^chara02,file5:04





　湊は「祓給え清め給え」の動作で近づいてきた。ルナ様を一人にするわけにもいかないし、ここは好意に甘えた方が……。
^chara04,file5:01
^se01,file:SE023A,loop:2





％v_lun0392
【桜小路ルナ】
「私のことは気にするなよ？　デザイン画を描く時は一人でいい」
^chara01,file4:2_





　主人の側にいようと思ったら、ルナ様から突っぱねられた。うーん、だけど、一人にしちゃっていいのかなあ……。





％v_min0339
【柳ヶ瀬湊】
「私が教室に残ると、七愛と朝日が二人きりでしょ？　それはお互いに困るよね？」
^chara02,file5:03





％v_nan0035
【名波七愛】
「刺してしまいそう……」
^chara04,file5:06
^se01,file:none





　名波さんと二人きりで歩くのは、彼女から嫌われてる間はキツいなあ。刺されても嫌だし……ルナ様の下で残るか、湊に連れていってもらおうか？





@@SecneBack
^message,show:true





^select,ルナと一緒にいる,湊に同行を依頼する
^selectset1
^selectjmp



























^include,fileend






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
