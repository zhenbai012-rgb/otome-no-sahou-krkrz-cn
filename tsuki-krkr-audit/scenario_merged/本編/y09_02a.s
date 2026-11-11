@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"衣遠「我が校にいじめはありません」","９月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG12a","柳ヶ瀬湊"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦





































































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG19a,y:$centery





^music01,file:BGM50





　今日はフィリア女学院文化祭。
^message,show:true





　僕らのクラスの出し物はコスプレ喫茶だ。





　みんなでコスプレ衣装に着替えてお客様をお迎えしたいのだけど──





％v_lun6483
【桜小路ルナ】
「くだらん。誰がやるか」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:2_,file5:01,x:$left
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:00,x:$right
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:05,x:$center





　ルナ様は断固拒否した。
^chara01,x:$c_left
^chara02,x:$c_right
^chara03,file0:none





％v_miz6030
【花之宮瑞穂】
「男性のお客さまがいらっしゃるのでしょう？」
^chara01,file5:03,x:$c_left





　瑞穂様は引き籠った。
^chara01,file0:none
^chara02,x:$center





％v_ufj6435
【ユルシュール】
「祭りでしたら私がスイスのお祭りの美しさを教えてあげますわ。待っていなさい、ホーホホホ」
^chara02,file5:04





　ユルシュール様はどこへともなく去った。
^chara02,file0:none





　うーん、残るは湊ぐらいなんだけど、どこへ行ったのかなあ。





％v_min6281
【柳ヶ瀬湊】
「あ、あさひー」



％v_asa4420
【小倉朝日】
「え？」
^face,file:朝日/ASA_F_1_0_01





^sentence,fade:rule:300:wipe_08:$00
^message,show:false
^bg01,file:bg/BG_wh







^sentence,fade:rule:300:wipe_08:$00
^bg01,file:ev/MIN07A
^music01,file:BGM02





％v_min6282
【柳ヶ瀬湊】
「ち、チラシあげるぴょん」





　振りかえると、バニーガール姿の湊がいた。





　で、でもこれ、ずいぶん刺激的な格好だな。





％v_min6283
【柳ヶ瀬湊】
「たはは、似合わないよね、私がこんなの……」




％v_asa4421
【小倉朝日】
「ううん、すごく似合う」





％v_min6284
【柳ヶ瀬湊】
「えっ」
^bg01,file:ev/MIN07B




％v_asa4422
【小倉朝日】
「だ、だから、あんまり他のひとに見せてほしくない……」





％v_min6285
【柳ヶ瀬湊】
「ええっ！」





　なんて話していたら、背後から鋭い声がかけられた。











％v_yat6018
【山吹八千代】
「な、何をやってるんです！」
^music01,file:none





％v_yat6019
【山吹八千代】
「柳ヶ瀬さん……？」





％v_yat6020
【山吹八千代】
「あなたのような素行の良い子が、神聖な学び舎で白昼堂々、なんて破廉恥な格好をしてるんです！」





％v_min6286
【柳ヶ瀬湊】
「えっ」
^music01,file:BGM31





％v_min6287
【柳ヶ瀬湊】
「いえ、これは、うちのクラスの模擬店の衣装で……」





％v_yat6021
【山吹八千代】
「いくら衣装とは言え、生徒の家族も来る文化祭で何事ですか！」





％v_min6288
【柳ヶ瀬湊】
「で、でも……事前に衣装をお見せして、学校側の許可をいただいてるんですけど……」





％v_yat6022
【山吹八千代】
「そんな申請は出てませんし、出たところで学園が通すわけないでしょう」





％v_min6289
【柳ヶ瀬湊】
「うそ！　そんなはずありません、うちの実行委員の子たちが申請してるはずです」





％v_yat6023
【山吹八千代】
「いいえ、受けとっていません」





　衆人環視の中、露出の高い道化じみたコスチュームで説教されている湊。





　通りすがるひとたちがくすくす笑って通り過ぎる





％v_y016001
【女生徒】
「なんですの、あのはしたない格好」












％v_y026002
【女生徒】
「やっぱり庶民の方はこの学校に相応しくありませんわね」











％v_min6290
【柳ヶ瀬湊】
「……っ」
^bg01,file:ev/MIN07C





　湊の顔が目に見えて真っ赤になった。





　僕たちはみんなで湊の周りを囲み、場所を変えて八千代さんに潔白を説明した。





^sentence,fade:rule:500:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh






％v_yat6024
【山吹八千代】
「そうだったの…」
^sentence,fade:rule:500:wipe_09:$02
^bg01,file:bg/BG19a
^chara02,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:03,x:$c_right
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:08,x:$c_left





％v_yat6025
【山吹八千代】
「これはゆゆしき問題ね。実行委員の生徒を呼びだして、なんらかの処置を取るべきかしら」





％v_lun6484
【桜小路ルナ】
「いや……いまは待ってくれ。物的証拠がないことには、どうせ『うっかり忘れてた』『ごめんごめん』などと、のらりくらりかわすだろう」
^chara03,file4:2_,file5:05





　こういう問題は根が深い。僕たちは頭を抱えた。





％v_ufj6436
【ユルシュール】
「あら？　どうなさったの皆さん、フェスティバルだと言うのに、お通夜のような雰囲気ですのね」
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:01,x:$left
^chara02,file5:02,x:$right
^chara03,file4:0_,file5:02,x:$center
^music01,file:none




　天才的な間の悪さでユルシュール様も戻ってきた。
^music01,file:BGM03
^se01,file:SE826





％v_ufj6437
【ユルシュール】
「あら湊！　その格好、素敵ですわね！　バニーガール、というのでしたわよね！」
^chara01,file5:04




％v_asa4423
【小倉朝日】
「ユ、ユルシュールお嬢様！　どうかお静かに！」
^chara02,file5:03
^chara03,file5:06
^face,file:朝日/ASA_F_1_0_09





　その話題はいま非常にデリケートな問題です！





％v_ufj6438
【ユルシュール】
「ハア？　なに言ってますの朝日、湊はこんなにバニーガールが似合っていますのよ！」
^chara01,file5:05




％v_ufj6439
【ユルシュール】
「湊がバニーガールだなんて大胆ですわ！　でも湊ならバニーガールもよく似合っていてよ！　さぞかし多くの殿方をとりこにしたのでしょうね、なにしろ湊のバニーガールですもの！」
^message,fontsize:28:28
^chara01,file4:1_,file5:04




％v_lun6485
【桜小路ルナ】
「あいつは悪意がないときの方がよっぽどひどいな……」
^message,fontsize:24:24
^chara02,file5:08
^chara03,file4:2_,file5:08





^message,show:false
^music01,file:none,time:1000






^sentence,fade:anime:$timeshutter:アニメーション/シャッター昼_縦
^bg01,file:bg/BG09c
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none






　その夜、僕は湊の部屋を訪れた。





^sentence,fade:rule:500:wipe_08:$00
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:wipe_08:$00
^bg01,file:ev/MIN08A
^music01,file:BGM30






％v_min6291
【柳ヶ瀬湊】
「ここまであからさまに嫌がらせされるとは思ってなかった」





　湊が初めて弱音を吐いた。





％v_min6292
【柳ヶ瀬湊】
「私、やっぱり目に付くのかな…普通の学校へ行けばよかったのかな」




％v_asa4424
【小倉朝日】
「この学校に湊が来てくれて、再会できて良かった」




％v_asa4425
【小倉朝日】
「今は湊に男として惹かれ始めてる、もしかしたら恋かもしれない」





％v_min6293
【柳ヶ瀬湊】
「え…」
^bg01,file:ev/MIN08B





％v_min6294
【柳ヶ瀬湊】
「ゆうちょがそんな風に言ってくれるなら、卒業までずっと頑張れる」
^bg01,file:ev/MIN08C





　湊は笑った。





　そのときドアがノックされた。
^music01,file:none
^se01,file:SE227






％v_miz6031
【花之宮瑞穂】
「湊、いる？」





^sentence,fade:rule:350:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:350:wipe_09:$00
^bg01,file:bg/BG09c
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:2_,file5:03,x:$c_left
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:00,x:$c_right






　ドアを開けると瑞穂さまだった。
^music01,file:BGM11
^se01,file:SE234





％v_miz6032
【花之宮瑞穂】
「夜遅くにごめんね、急いで伝えた方がいいと思って……」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:2_,file5:03,x:$c_left
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:00,x:$c_right





％v_miz6033
【花之宮瑞穂】
「あれ、朝日もいたの？」
^chara01,file4:0_,file5:01




％v_asa4426
【小倉朝日】
「え、ええまあ、ちょっと……それで急用というのは？」
^face,file:朝日/ASA_F_5_0_05





％v_miz6034
【花之宮瑞穂】
「うん、あの、いいニュースではないのだけど……」
^chara01,file5:03





^sentence,fade:rule:500:wipe_07:$00
^message,show:false
^bg01,file:bg/BG_bl
^chara01,file0:none
^chara02,file0:none






　瑞穂お嬢様の話はまさに凶報だった。
^sentence,fade:rule:500:wipe_07:$00
^bg01,file:bg/BG30c





　湊の実家──柳ヶ瀬運輸の経営状態が、いよいよの段階まで下がってきたという。





％v_min6295
【柳ヶ瀬湊】
「電話……するの恐いな……」
^face,file:柳ヶ瀬湊/MIN_F_5_0_06





　そう言いながらも湊は勇気を出して電話した。





％v_min6296
【柳ヶ瀬湊】
「もしもし、お姉ちゃん？　あ、あの……」
^face,file:柳ヶ瀬湊/MIN_F_5_0_00





％v_min6297
【柳ヶ瀬湊】
「うん、でも……」
^face,file:柳ヶ瀬湊/MIN_F_5_1_03





　電話の向こうで、なにか湊を諭しているみたいだった。





％v_min6298
【柳ヶ瀬湊】
「じゃあ、切るけど……うん、なにかあったらすぐ報せてね……」
^face,file:柳ヶ瀬湊/MIN_F_5_1_03





^sentence,fade:rule:500:wipe_06:$00
^message,show:false
^bg01,file:bg/BG_bl






　湊が電話を切ったあと、柳ヶ瀬の状態を聞いた。
^sentence,fade:rule:500:wipe_06:$00
^bg01,file:bg/BG09c
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:2_,file5:03
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:03





　おじさんもおばさんも全国の支店を回っているらしい。





％v_min6299
【柳ヶ瀬湊】
「朝日も瑞穂もありがとね……だいじょうぶなんだって……へへ」
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:03





　だけど湊の顔色は明らかに大丈夫じゃなかった。





％v_miz6035
【花之宮瑞穂】
「大変だとは思うけど……気をしっかりね。協力できることがあったらなんでも言って？」
^chara01,file5:01





％v_min6300
【柳ヶ瀬湊】
「うん、へーきへーき……今は頑張れるから大丈夫」
^chara02,file4:1_,file5:04





％v_min6301
【柳ヶ瀬湊】
「うん……ありがと……」





％v_min6302
【柳ヶ瀬湊】
「うん……」
^chara02,file5:00




　湊は僕らの話をほとんど聞いていなかった。
^music01,file:none





^sentence,fade:cut
^message,show:false
^bg04,$base_bg,file:motion/シャッター縦,show:false,pri:900,rep0:bg/EC02






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,シャッターエンド2







@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
