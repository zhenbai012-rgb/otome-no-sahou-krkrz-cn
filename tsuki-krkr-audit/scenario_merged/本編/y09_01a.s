@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"柳ヶ瀬、処女やめるってよ","９月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG18a","柳ヶ瀬湊"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset






































































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦,wait:click:2000
^bg01,file:bg/月切り替わり画面_09月





^sentence,fade:cut,wait:click:1500





^sentence,fade:overlap:800
^bg01,file:bg/BG_wh





^bg01,file:bg/BG12a,y:600











　夏休みが明けて、二学期が始まっていた。
^music01,file:BGM13





　十二月のショーに向けての衣装作りは、ときに座礁に乗りあげながらも、少しずつ着実に進んでいる。





　学園で作業をするとき、僕らはだいたいサロンに集まる。





　あの特別な空間は、事実上、いまや僕たちの占有領域だった。





　授業が終わったあと、そのまま全員が容易に合流でき、部外者に気を遣うこともなく集中できる場というのはとても恵まれた環境だ。





　ちなみにお茶やお茶菓子も食べ放題です。ときおり学び舎にいるという現実を忘れ、自宅と錯覚することさえあります。そろそろソファーに寝転がって漫画を貪り読む妹の幻覚が見えそうです。





^sentence,fade:rule:350:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh,y:$centery






　というわけで、今日も放課後サロンに集まった朝日班なのです。
^sentence,fade:rule:350:wipe_09:$00
^bg01,file:bg/BG18a,y:$centery
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:2_,file5:01,x:$left
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:00,x:$right





％v_ufj6429
【ユルシュール】
「あら？　今日は一人足りませんのね。なんと言ったかしら、あの存在感のない小さい方……あ、ちなみに小さいというのは身体的なことではなく、人間性のことですのよ」
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:02,x:$center





％v_ufj6430
【ユルシュール】
「サーシャ？　あの人間が小さい方は、大事な作業をサボタージュしてどこへ逃げたんですの」
^chara03,file5:01











％v_sbj6038
【サーシャ】
「イェス、マイレディ。真面目なルナ様のお姿が見えず心配なら、素直にそう言ってしまった方が早いんじゃないかな？」
^face,file:サーシャ/SBJ_F_1_0_00





　学内では決して女装を解かないことがポリシーだったサーシャさんも、最近は「この空間だけは私の美を思いのまま解き放てるわ！」と鼻息荒いです。





％v_min6276
【柳ヶ瀬湊】
「ルナだったら、どうしても外せない所用だとか言って、もんのすごぉーく不本意な顔して先に帰ったよ！」











％v_ufj6431
【ユルシュール】
「あら、そうでしたの……それは慶ばしい限りですわね……あの人間の小さい方がいらっしゃらないのなら、今日は作業が捗りそうですわ……ほうほう」
^chara03,file5:06





％v_miz6027
【花之宮瑞穂】
「ユーシェ、寂しそう……よっぽどルナと遊びたかったんだね。いつもの元気な高笑いが、夏バテしたフクロウみたいになってる」
^chara01,file5:03




％v_asa4411
【小倉朝日】
「ルナ様も然りですよ。不本意な顔で帰った理由の３０％ぐらいは、ユルシュール様と遊べなかったことですからね」
^face,file:朝日/ASA_F_1_0_04











％v_ufj6432
【ユルシュール】
「さあ皆さーん。今日はきびきびやりますわよー。鬼のいぬ間に洗濯ですわよー」
^chara03,file5:00











％v_min6277
【柳ヶ瀬湊】
「ユーシェがことわざを間違えなかった！」
^chara02,file4:1_,file5:07
^se01,file:SE137




％v_asa4412
【小倉朝日】
「そんなにショックだったんですね。ユルシュール様、お可哀そうに……」
^face,file:朝日/ASA_F_1_0_04





％v_sbj6039
【サーシャ】
「今日、うちのプリンセスは新しいパンプスを買ったのさ」
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none
^chara04,file0:サーシャ/,file1:SBJ_,file2:S_,file3:1_,file4:0_,file5:00





％v_sbj6040
【サーシャ】
「それをルナ様に見せびらかしてやいのやいの言いあらそい、十の罵倒の末に、一の賞賛をいただいて帰る遊びを楽しみにしていたんだ」





　ルナ様の誉め言葉って、そんなパンドラの底の希望レベルに稀少だったんだ……。





％v_miz6028
【花之宮瑞穂】
「ユーシェ？　しっかりして、大丈夫？」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:2_,file5:05,x:$left
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:03,x:$right
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:00,x:$center
^chara04,file0:none











％v_ufj6433
【ユルシュール】
「え？　ええ……もちろん大丈美大丈美ですわ……」
^chara03,file5:04





％v_sbj6041
【サーシャ】
「重症だな……公衆の面前であんな薄ら寒いギャグを口にする奇人は初めて見た、正気じゃない」
^face,file:サーシャ/SBJ_F_1_0_06




％v_asa4413
【小倉朝日】
「今日はルナ様に代わって、ユルシュール様に陣頭指揮を執ってもらおうと思っていたのですが……」
^face,file:朝日/ASA_F_1_0_04





％v_ufj6434
【ユルシュール】
「えっ？　でも悪いですわよ。そんな、ご不在の間に抜け駆けするようなやり方……」
^chara03,file5:03





％v_miz6029
【花之宮瑞穂】
「だめだね」
^chara01,file5:06




％v_asa4414
【小倉朝日】
「だめですね」
^face,file:朝日/ASA_F_1_0_05





　仕方ないので今日は解散することになった。
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none





％v_min6278
【柳ヶ瀬湊】
「朝日、それじゃ今からデートしない？」
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:2_,file5:04




％v_asa4415
【小倉朝日】
「えっ……デ、デートですか？」
^face,file:朝日/ASA_F_1_0_16






^message,show:false
^chara04,file0:none






^sentence,fade:anime:$timeshutter:アニメーション/シャッター昼_縦
^bg01,file:bg/BG27a






　なかば強引に湊に引っ張られて、カフェやショップをまわった。
^music01,file:BGM51





％v_min6279
【柳ヶ瀬湊】
「女の子同士ならいいかな？」
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:1_,file5:10





　湊はさらに手を絡めてくる。恋人繋ぎだ。
^chara04,file2:M_




％v_asa4416
【小倉朝日】
「ちょ、ちょっと、湊っ……」
^face,file:朝日/ASA_F_1_0_15





　小声で幼馴染みの名前を呼んだ。




％v_asa4417
【小倉朝日】
「なに、今日はちょっとヘンだよ……」
^face,file:朝日/ASA_F_1_0_04





％v_min6280
【柳ヶ瀬湊】
「私、ゆうちょを落としにかかってるから」
^chara04,file5:04





　湊は物怖じもせずに言った。





　僕はどきどきと高鳴る鼓動を抑えきれなかった。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara04,file0:none






^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG01c
^music01,file:none






　桜屋敷に戻ってから、湊からたくさんメールが来た。
^music01,file:BGM11





　それにすべて返信する僕も、満更ではないってことなんだろう。

^sentence,fade:rule:350:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh










^sentence,fade:rule:350:wipe_09:$00
^bg01,file:bg/BG07c






　今まで知らなかった甘い感情。





　なんだかまるで恋人同士になったみたいだ。





　これが付き合うってことなら、僕はいま間違いなくその魅力に惹かれている。







^se01,file:SE227





％v_lun6477
【桜小路ルナ】
「朝日、入るぞ」
^face,file:ルナ/LUN_F_3_0_00





　部屋にルナ様がやってきた。
^se01,file:SE234





％v_lun6478
【桜小路ルナ】
「単刀直入に聞こう。もしかして最近、湊は浮かれてるのか？」
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:01




％v_asa4418
【小倉朝日】
「え？」
^face,file:朝日/ASA_F_5_0_00





％v_lun6479
【桜小路ルナ】
「最近クラスの者から、立て続けにそういう意味合いの質問をされた」
^chara04,file4:0_,file5:02





％v_lun6480
【桜小路ルナ】
「調子に乗っている、などというあからさまな言葉ではなかったが、明らかにそう言いたげな口ぶりだった」





％v_lun6481
【桜小路ルナ】
「私は普段なら人の陰口など気にしないんだが……どうも胸騒ぎがする」
^chara04,file5:08




％v_asa4419
【小倉朝日】
「気のせい……だと思いますが」
^face,file:朝日/ASA_F_5_0_04





％v_lun6482
【桜小路ルナ】
「とりあえず十分注意しろ」
^chara04,file4:2_,file5:05





　ルナ様はそう言って去った。
^chara04,file0:none





　湊は、そして僕は、恋におぼれはじめているだろうか。




^sentence,fade:cut
^message,show:false
^bg04,$base_bg,file:motion/シャッター縦,show:false,pri:900,rep0:bg/EC02
^music01,file:none






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,シャッターエンド2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
