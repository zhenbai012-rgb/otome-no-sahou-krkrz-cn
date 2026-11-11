@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"いいひと。","３月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG03a","桜小路ルナ"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end





^include,allset

















































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG03a






^music01,file:BGM13





　はあ。よく考えたら、この屋敷内にいる男性は僕だけなんだ。もっと色々なことに気を配って生活しないといけない。





　背後から狙撃されるなんて、どう気を配ればいいのかわからないけど。











％v_lun0117
【桜小路ルナ】
「ああ、朝日。さっきはよくも裏切ってくれたな。それで、撃たれた尻は大丈夫か？」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:0_,file5:08





　ルナ様……僕をお叱りになられているのですか、それとも身体の心配をしていただけたのですか。





％v_lun0118
【桜小路ルナ】
「肉体攻撃はやりすぎたと反省していたところだ、すまなかった。私が手当てしてやる。部屋まで来て尻を出せ」
^chara01,file5:01




％v_asa0163
【小倉朝日】
「それはもういいです！」
^chara04,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:10,show:false





％v_lun0119
【桜小路ルナ】
「ん？　『もう』？」
^chara01,file5:07




％v_asa0164
【小倉朝日】
「あ、いえその……もう痛みはありませんし、さっき確認をしたら痣になってはいませんでした」
^chara04,file5:05





　スポンジに近いものだったから、スカートのクッションも相まって痣にはなってないはず。





％v_lun0120
【桜小路ルナ】
「そうか、傷が残らないのなら良かった。安心した……ただ、瑞穂を案内してからそれほど時間が経ってないような気もするが、いつ確認したんだ？」
^chara01,file5:00




％v_asa0165
【小倉朝日】
「それはあの、廊下の隅でこっそりと」
^chara04,file5:02





％v_lun0121
【桜小路ルナ】
「大胆だな？」
^chara01,file5:07





　これ以上突っこまれると辻褄が合わなくなりそうだ。ルナ様が瑞穂様の名前を出してくれたし、そっち方向に話をシフトしよう。




％v_asa0166
【小倉朝日】
「そういえば瑞穂様に身体の心配をしていただきました。お優しい方ですね」
^chara04,file5:00





％v_lun0122
【桜小路ルナ】
「だろう？　私と友人関係を継続してるだけのことはある。広い心の持ち主だ」
^chara01,file4:2_,file5:00





　ルナ様はご自分でご自分のことを性格に難アリと捉えて、しかもそれを受けいれてるみたいだ。卑屈になるよりはよほどいいと僕も思う。





％v_lun0123
【桜小路ルナ】
「瑞穂はその優しさの中に、無用の気遣いがないからな。その裏表の無さが私は嬉しい。それは瑞穂だけでなくユーシェもだが……あの二人は私の数少ない友人だよ」
^chara01,file4:0_




％v_asa0167
【小倉朝日】
「はい……ただ、ユルシュール様の」
^chara04,file5:04





％v_lun0124
【桜小路ルナ】
「ん？　ユーシェがどうした。何か気に入らない点でもあったのか」
^chara01,file4:2_,file5:01




％v_asa0168
【小倉朝日】
「とんでもありません、違います。ただ……ユルシュール様の、その」
^chara04,file5:15





％v_lun0125
【桜小路ルナ】
「じれったいな、はっきり言え。悪口や陰口の類ではないなら言えるはずだ」
^chara01,file5:05




％v_asa0169
【小倉朝日】
「はい。ルナ様の体に関わることで、捉え方によっては言われた側を傷付けかねない幾つかの言葉は……気になりました」
^chara04,file5:12





％v_lun0126
【桜小路ルナ】
「ん？　私の体というと……」
^chara01,file4:0_,file5:07





^sentence,fade:anime:500:アニメーション/3DTile
^bg01,file:bg/BG_wh
^chara01,file0:none







^sentence,fade:anime:500:アニメーション/3DTile
^bg01,file:bg/BG03a,imgfilter:mono
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:2_,file5:00,x:240,imgfilter:mono
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:2_,file4:1_,file5:07,x:840,imgfilter:mono
^chara03,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:2_,file4:1_,file5:04,x:1140,imgfilter:mono











％v_ufj0039
【ユルシュール】
『毛が？　毛がなんですの？　ルナが毛の処理でも怠ってボーボーですの？　はしたない女ですわね。まるで日本の白ウサギですわ、オホホホ』





％v_ufj0041
【ユルシュール】
『私よりも肌が白いとはいえ許せませんわ！　サーシャ、今すぐ絵の具を用意しなさい。ルナの肌をキャンバス代わりにして、悍ましいエイリアンの皮表のようなボディペイントを施してやりますわ！』
^chara01,file5:05
^chara02,file5:05
^chara03,file5:09






^sentence,fade:anime:500:アニメーション/3DTile
^bg01,file:bg/BG_wh,imgfilter:none
^chara01,file0:none,imgfilter:none
^chara02,file0:none,imgfilter:none
^chara03,file0:none,imgfilter:none





^sentence,fade:anime:500:アニメーション/3DTile
^bg01,file:bg/BG03a
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:0_,file5:00,x:$center





％v_lun0127
【桜小路ルナ】
「ああ、屋敷へ来た時のやり取りか……あれは私も言いかえしたし、肌について触れたのは私が先だったと記憶してる。恐らく君が思うほど、私は自分の健康状態を人につつかれても気にならないんだ」




％v_asa0170
【小倉朝日】
「ですが、その」
^chara04,file5:04





％v_lun0128
【桜小路ルナ】
「ま、そうか。私が気にしなくても、傍から聞いてる君の方が気になるのか。わかった、人前で自分の体をネタにするのは止めよう。ユーシェにも、当家の優しいメイドが私の心配をしていたと伝えておくよ」
^chara01,file5:02




％v_asa0171
【小倉朝日】
「い、いえ。それは、出過ぎたことを言う使用人だと思われそうで」
^chara04,file5:12





％v_lun0129
【桜小路ルナ】
「ユーシェが君を嫌うとでも？　彼女は正しいことを言われて人を嫌う奴じゃない。私の体を気遣う、心根の優しいメイドだと捉えるよ」
^chara01,file5:00





％v_lun0130
【桜小路ルナ】
「実際、朝日が心配をしてくれて私も嬉しかった。いい奴だな君」
^chara01,file2:M_,file4:2_





　おでこをこつんと腕にぶつけられた。軽いじゃれ合いのつもりなんだろうけど、使用人相手に気さくな人だ。





％v_lun0131
【桜小路ルナ】
「最初は家事さえできれば誰でもいいと思っていた。が、これは思わぬ拾い物をしたな。三年の間、授業中以外の時間でも学校生活をそこそこ愉快に過ごせそうだ。楽しみにしてる」
^chara01,file4:0_




％v_asa0172
【小倉朝日】
「はい。ありがとうございます。ご期待に添えるよう努力いたします」
^chara04,file5:00





　ルナ様に期待された。ちょっと嬉しいかもしれない。





　って喜んじゃ駄目だってば。心まで使用人になっちゃいけない。ああもうしっかりしないと！











％v_lun0132
【桜小路ルナ】
「しかし私の知らない間に、ユーシェや瑞穂と仲良くなっていたみたいだし、朝日も学校が楽しみになってきたんじゃないか？」
^chara01,file2:S_




％v_asa0173
【小倉朝日】
「あ、それはもう。皆様と一緒に通える日が待ち遠しいです」
^chara04,file5:06





　八千代さんが講師として忙しくなるから、学校が始まれば慣れるまでは大変な日々が続くだろう。でもサーシャさんや北斗さんと話して、皆さんいい人ばかりで安心した。





　今の面子なら、人数的にも性格的にも対応できそうだ。よし、頑張ろう。





％v_lun0133
【桜小路ルナ】
「あ、それと一週間後にもう一人……従者を入れて二人か。新しい住人が来るから、八千代に聞いて部屋の準備をしておいてくれ」
^chara01,file4:2_,file5:01






^se01,file:SE811




％v_asa0174
【小倉朝日】
「ええー！」
^chara04,file5:17





　もう一段階忙しくなるんですか。安心するにはまだ早かったんですね。





^message,show:false
^music01,file:none
^se01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/シャッター縦,rep0:bg/EC01






^sentence,fade:catch
^bg04,file:none,rep0:none
^bg01,file:none
^chara01,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
