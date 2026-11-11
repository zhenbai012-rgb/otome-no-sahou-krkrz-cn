@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootApril.s"
\cal,_SelectFile = "Scenario\selectApril.s"


































^checkpoint,0
^savescene,"『衣遠兄様の華麗なる一日（１２時～）』","日付不定"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG15a","大蔵衣遠／小倉朝日／大蔵りそな"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end
















^include,allset


























































^bg01,file:bg/BG15a
^chara02,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:1_,file5:00
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦

































％ap_v_aeo0117
【大蔵衣遠】
「俺はこの学院の男女の教室は別々にしようと考えている」
^chara01,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:01,show:false,x:$c_right
^music01,file:BGM50
















％ap_v_asa0084
【小倉朝日＠大蔵朝日】
「そうなのですか。でもどうして急に？」
^chara02,file5:01,id:朝日,x:$center
















％ap_v_aeo0118
【大蔵衣遠】
「貴様たちの年頃では、男女を同じ教室にすれば勉学以外のことばかり考える。それでは意味がない」
^chara01,file5:02
















％ap_v_asa0085
【小倉朝日＠大蔵朝日】
「そうでしょうか。そういった生徒はごく一部だと思いますが」
^chara02,file5:02
















％ap_v_aeo0119
【大蔵衣遠】
「ところでその話とはまるで関係ないが、妹よ、男子から告白されたことがあるらしいな」
^chara01,file5:01
















％ap_v_asa0086
【小倉朝日＠大蔵朝日】
「えっ」
^sentence,wait:click:200
^chara02,motion:驚き,file5:16
^se01,file:SE135
















％ap_v_asa0087
【小倉朝日＠大蔵朝日】
「えっ、ええっ！？　だ、誰からそんな話を……！？」
^chara02,motion:ぷるぷる,file5:35,speed:200
















％ap_v_aeo0120
【大蔵衣遠】
「ククク、俺を甘くみないことだ。裏の世界には裏の情報網というものが存在している」
^chara01,file5:03
















％ap_v_asa0088
【小倉朝日＠大蔵朝日】
「あ、りそなですか」
^chara02,file5:00
















％ap_v_aeo0121
【大蔵衣遠】
「裏の情報網だ」
^chara01,file5:01
















％ap_v_asa0089
【小倉朝日＠大蔵朝日】
「りそなはまたそういうことをお兄様に吹きこんで……酷いなあ」
^chara02,file5:04
















％ap_v_aeo0122
【大蔵衣遠】
「俺がその情報を得たのは裏の組織によるものだが『吹きこむ』と口にしたということは、告白されたのは事実だな？」
^chara01,file5:01
















％ap_v_asa0090
【小倉朝日＠大蔵朝日】
「告白ではありませんが、それに近いものはありました」
^chara02,file5:05
















％ap_v_aeo0123
【大蔵衣遠】
「どの生徒だ」
^chara01,file5:04
















％ap_v_asa0091
【小倉朝日＠大蔵朝日】
「先ほどのお兄様のお言葉を聞く限り、注意や、謹慎の処分を受けるかもしれません。だから教えられません」
^chara02,file5:09
















％ap_v_aeo0124
【大蔵衣遠】
「八つ裂き程度の処分にしかしない」
















％ap_v_asa0092
【小倉朝日＠大蔵朝日】
「それ以上の処分なんてありません。それと告白をされる以前に、私には好きなひとがいると周りにはあらかじめ伝えてあります」
^chara02,file5:04
















％ap_v_aeo0125
【大蔵衣遠】
「フン、それは聞き捨てならないな。学院長の妹が恋愛などしていては示しがつかない。今ここで、その男の名前を明かしてもらおう」
^chara01,file5:03
















％ap_v_asa0093
【小倉朝日＠大蔵朝日】
「いえ、身近にいる兄が素敵すぎて、他の男性は目に入らないと伝えています。私の好きなひとはお兄様ということにさせていただいてます」
^chara02,file5:06
















％ap_v_aeo0126
【大蔵衣遠】
「くだらないことを言いふらすな。ところで先ほどの話に戻るが、俺も八つ裂きはやり過ぎだと思っていたところだ。処分等は無しとしよう」
^chara01,file5:09
















％ap_v_aeo0127
【大蔵衣遠】
「だが処分しないのであれば、今までどれだけ告白紛いに声を掛けられたかも言えるだろう。俺には把握しておく義務がある。数を言え。言わなければ、俺が教室へ出向いて直々に調べる」
^chara01,file5:01
















％ap_v_asa0094
【小倉朝日＠大蔵朝日】
「それは困ります。教室の中では１８人です」
^chara02,file5:04
















％ap_v_aeo0128
【大蔵衣遠】
「１８人だと？　ククク、すぐに見破られる嘘をつくな。先ほど教室を見たが、男子は１クラスにつき１４名しかいなかった」
^chara01,file5:04
















％ap_v_asa0095
【小倉朝日＠大蔵朝日】
「ですから告白されたうちの４名は女子です」
^chara02,file5:05
















％ap_v_aeo0129
【大蔵衣遠】
「名前を言え。さもなければ教室へ行って一人ずつに問いただす」
^effect,motion:縦衝撃
^chara01,file5:01
^se01,file:SE310
















％ap_v_asa0096
【小倉朝日＠大蔵朝日】
「それはあまりと言えばあんまりです。お許しください」
^chara02,file5:04
















％ap_v_aeo0130
【大蔵衣遠】
「フン、一名には心当たりがある。桜小路という生徒ではないだろうな」
^chara01,file5:02
















％ap_v_asa0097
【小倉朝日＠大蔵朝日】
「どうしてそこまでご存知なのですか」
^chara02,file5:09
















^message,show:false
^bg02,file:bg/BG13a,imgfilter:mono
^bg03,file:bg/BG_wh
^chara02,show:false
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:2_,file5:09,imgfilter:mono
















^bg03,file:none
















％ap_v_aeo0131
【大蔵衣遠】
「やはりあの女か……奴だけは許さない。全く駄目だ、認められない。何故なら、貴様が桜小路に少し惹かれていることを知っているからだ」
^chara01,file5:06
















％ap_v_asa0098
【小倉朝日＠大蔵朝日】
「そ、そんなことはありません。彼女は女性で、私も女性です。彼女の才能は素晴らしいと思いますが、不純な関係は求めません」
^chara02,file5:05
^chara03,file5:08
















^sentence,fade:anime:500:アニメーション/3DTile,wait:click:500
^message,show:false
^bg03,file:bg/BG_wh
^bg02,file:bg/BG15a
^chara03,file0:none,imgfilter:none
















％ap_v_aeo0132
【大蔵衣遠】
「黙れ！　あの女に二度も機会を与えるわけにはいかない。奴は危険過ぎる……貴様は俺のものだ！」
^sentence,fade:anime:500:アニメーション/3DTile,wait:click:500
^bg03,file:none
^chara01,file5:09,show:true,imgfilter:mono
^face,file:大蔵衣遠/AEO_F_0_0_06
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:05,x:$c_left,imgfilter:mono
















^sentence,fade:anime:500:アニメーション/3DTile,wait:click:500
^message,show:false
^bg03,file:bg/BG_wh
^bg02,file:none,imgfilter:none
^chara01,show:false
^chara04,file0:none,imgfilter:none
















^sentence,fade:anime:500:アニメーション/3DTile,wait:click:500
^bg03,file:none
^chara02,file5:07,show:true
















％ap_v_asa0099
【小倉朝日＠大蔵朝日】
「えっ。私がお兄様のもの、ですか？」
















％ap_v_aeo0133
【大蔵衣遠】
「ちっ……誤解をするな、俺の妹を女にやるわけにはいかないという意味だ」
^chara01,file5:06
















％ap_v_asa0100
【小倉朝日＠大蔵朝日】
「それでも構いません。今の言葉をもう一度お聞かせ願えないでしょうか」
^chara02,file5:26
















％ap_v_aeo0134
【大蔵衣遠】
「断る。俺は同じことを二度言うのが嫌いだ。記憶の才能がない己の海馬の出来を悔やむことだな」
^chara01,file5:03
















％ap_v_asa0101
【小倉朝日＠大蔵朝日】
「お兄様、お願いいたします。もう一度言っていただけるなら、私にできることはなんでもいたします」
^chara02,file5:24
















％ap_v_aeo0135
【大蔵衣遠】
「ならば哀れにねだってみせろ。あまりに甘え方が情けなければ、考えてやらないこともない」
^chara01,file5:04
















％ap_v_asa0102
【小倉朝日＠大蔵朝日】
「あ、甘えるのですか……少し苦手ではありますが、お兄様に自分のものだと言っていただけるのであれば、思いつく限りのことをやってみたいと思います。どうかお付きあいください」
^chara02,file5:34
^music01,file:none,time:10000
















％ap_v_asa0103
【小倉朝日＠大蔵朝日】
「『お兄ちゃんに「俺のものだ」って言って欲しいなっ』」
^sentence,wait:click:300
^bg01,file:effect/強調大拡大1a,scalex:200,scaley:200,time:300,imgfilter:blur10,rep0:bg/BG15a
^chara02,file2:M_,file5:26
^music01,file:BGM42
















％ap_v_asa0104
【小倉朝日＠大蔵朝日】
「こ、こんなのはどうでしょう。自分でも少し恥ずかしいのですが、もうやめた方がいいでしょうか」
^sentence,wait:click:300
^bg01,file:effect/強調小拡大1a,scalex:100,scaley:100,time:300,imgfilter:none,rep0:bg/BG15a
^chara02,file2:S_,file5:30

































^message,$font36


















































％ap_v_aeo0136
【大蔵衣遠】
「やめるな！」
^effect,motion:横衝撃
^chara01,file5:06
^se01,file:SE310
















％ap_v_aeo0137
【大蔵衣遠】
「フン……なかなかに哀れだ。研究対象として興味がある。いいだろう、続けろ」
^message,$fontdef
^chara01,file5:13
^chara02,file5:34
















％ap_v_asa0105
【小倉朝日＠大蔵朝日】
「で、ではお言葉に甘えて」
^chara02,file5:21
















％ap_v_asa0106
【小倉朝日＠大蔵朝日】
「『お兄ちゃん、私のこと独り占めしてっ』」
^sentence,wait:click:300
^bg01,file:effect/強調大拡大1a,scalex:200,scaley:200,imgfilter:blur10,rep0:bg/BG15a
^chara02,file2:M_,file5:22
^se01,file:SE811
















％ap_v_asa0107
【小倉朝日＠大蔵朝日】
「『私、今でも将来の夢はお兄ちゃんのお嫁さんだから！』」
^chara02,file5:27
^se01,file:SE811
















％ap_v_asa0108
【小倉朝日＠大蔵朝日】
「『お兄ちゃん以外の誰にも私の身体を見せるつもりなんてないからっ』」
^sentence,wait:click:300
^bg01,file:effect/強調小拡大1a,scalex:100,scaley:100,time:300,imgfilter:none,rep0:bg/BG15a
^chara02,file2:L_,file5:29
^chara03,file0:大蔵りそな/,file1:RES_,file2:S_,file3:0_,file4:0_,file5:04,show:false,x:1600,pri:20,time:0
^se01,file:SE812

















^se02,file:SE231
















^sentence,wait:click:100
^chara03,motion:頷く,show:true,x:$c_right,time:100,speed:200
















％ap_v_res0030
【大蔵りそな】
「『お兄ちゃんに会いたくて思わず仕事場まで遊びに来ちゃった』ＴＥ・ＨＥっ☆」
^sentence,fade:cut,wait:click:200
^bg01,scalex:100,scaley:100,imgfilter:none
^chara03,motion:頷く,x:$right,time:200
^se01,file:SE113
















^sentence,fade:overlap:100,wait:click:100
^chara02,show:false
^se02,file:SE019
















％ap_v_res0031
【大蔵りそな】
「なーんて、兄がお弁当忘れてたんで持ってきました。親切な妹に感謝してください」
^chara03,file5:00
^music01,file:none
















^sentence,fade:cut
^chara03,file5:03
















％ap_v_res0032
【大蔵りそな】
「あれ……どうして二人とも部屋の隅っこへ逃げたんですか」
^camera,ax:120,ay:29,zoomx:120,zoomy:120,time:500,move:outquart,texfilter:linear
^sentence,wait:click:200
^chara02,file2:S_,file5:05,x:-300
^chara03,x:$c_right,time:200
^music01,file:BGM23
















％ap_v_aeo0138
【大蔵衣遠】
「逃げてなどいない！　この俺に退却の二文字はない……だが見直したぞ妹よ。この俺を一瞬とは言え、窓際まで引きさがらせるとはな！」
^chara01,file5:17
^se01,file:SE314
















％ap_v_res0033
【大蔵りそな】
「逃げてるじゃないですか」
^chara02,show:true
^chara03,file5:08
















％ap_v_aeo0139
【大蔵衣遠】
「逃げてなどいない。ただし夢の中とはいえ、先へ進むことを躊躇ったのは事実だがな。初めて貴様に感謝しよう、妹よ」
^chara01,file5:03
















％ap_v_res0034
【大蔵りそな】
「はあ。妹、もしかして二人の邪魔をしましたか」
^chara03,file5:02
















％ap_v_asa0109
【小倉朝日＠大蔵朝日】
「ううん、邪魔なんてしてないよ！　でも話の途中だったから……お兄様、続きは放課後にいたしましょう。１６時頃でしょうか」
^camera,$reset,time:500
^sentence,wait:click:13939
^chara02,x:40,time:300




































































^sentence,fade:cut
^ef02,$reset_ef,file:motion/シャッター縦,show:false,pri:950,rep0:bg/EC01

















^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^ef02,show:true

















^include,シャッターエンド2

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
