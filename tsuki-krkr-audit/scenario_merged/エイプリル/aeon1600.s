@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootApril.s"
\cal,_SelectFile = "Scenario\selectApril.s"


































^checkpoint,0
^savescene,"『衣遠兄様の華麗なる一日（１６時～）』","日付不定"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG12b","大蔵衣遠／小倉朝日／大蔵りそな"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end
















^include,allset











































































^bg01,file:bg/BG12b,ay:-360
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦

































％ap_v_asa0110
【小倉朝日＠大蔵朝日】
「遅くなりまして申し訳ありません。教室を出ようとしたら友人に捕まってしまいまして」
^chara02,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:1_,file5:08,id:朝日,x:$center
^music01,file:BGM12
















％ap_v_aeo0140
【大蔵衣遠】
「また桜小路か」
^chara01,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:06,show:false,x:$left
















％ap_v_asa0111
【小倉朝日＠大蔵朝日】
「お兄様は何故それほど彼女を意識されるのですか」
^chara02,file5:00
















^sentence,fade:rule:300:wipe_07:$00,wait:click:300
^message,show:false
^bg02,file:bg/BG13b
^bg03,file:bg/BG_wh
^chara02,show:false
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:2_,file5:00,show:false,x:465
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:08,show:false,x:815
^chara05,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:04,show:false,x:1140
^chara06,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:2_,file5:04,show:false,x:140
















％ap_v_aeo0141
【大蔵衣遠】
「やはり奴か。どうせ他には柳ヶ瀬の小娘やジャンメール家の末妹、花之宮の分家の娘などがいるのだろう」
^sentence,fade:rule:300:wipe_07:$00,wait:click:300
^bg03,file:none
^chara01,file5:01
^chara03,show:true
^chara04,show:true
^chara05,show:true
^chara06,show:true
















^sentence,fade:rule:300:wipe_06:$00,wait:click:300
^message,show:false
^bg02,file:none
^bg03,file:bg/BG_wh
^chara03,file0:none
^chara04,file0:none
^chara05,file0:none
^chara06,file0:none
















％ap_v_asa0112
【小倉朝日＠大蔵朝日】
「はい。彼女たちに、お茶でもして帰らないかと誘っていただきました。寄り道などしては学院長であるお兄様はお叱りになるでしょうか」
^sentence,fade:rule:300:wipe_06:$00,wait:click:300
^bg03,file:none
^chara02,file5:06,show:true
















％ap_v_aeo0142
【大蔵衣遠】
「罰則を加えてやりたいところだが、登校、下校どちらの時でも、学生の行動に制限を加えた覚えはない」
^chara01,file5:02
















％ap_v_aeo0143
【大蔵衣遠】
「デザインを想像する限られた時間を服飾以外のことに使うのであれば、それは本人の責任だ」
^chara01,file5:01
















％ap_v_aeo0144
【大蔵衣遠】
「俺に言わせれば無駄以外の何物でもないがな」
^chara01,file5:03
















％ap_v_asa0113
【小倉朝日＠大蔵朝日】
「ではお兄様とお茶をしてみたいなどと思うのは我儘でしょうか。一度で良いから経験してみたかったのですが」
^chara02,file5:05
















％ap_v_aeo0145
【大蔵衣遠】
「おまえと茶を飲むだと？　クク、実にくだらないな、俺では浮かぶことのない発想だ」
^chara01,file5:04
















％ap_v_aeo0146
【大蔵衣遠】
「だが俺にはない思考回路を理解すれば、新たなるデザインを創造するきっかけとなるかもしれない。よって渋々ではあるものの、クリエイターとしての自身の成長のために今回だけは付きあおう」
^chara01,file5:00
















％ap_v_asa0114
【小倉朝日＠大蔵朝日】
「本当ですか？　ありがとうございます、お優しい衣遠兄様。思いきってお誘いしてよかった」
^chara02,file5:06
















％ap_v_aeo0147
【大蔵衣遠】
「クク、この俺も、留学していた際には、馬鹿な友人に付きあわされて悪い遊びなども経験したものだ」
^chara01,file5:03
















％ap_v_asa0115
【小倉朝日＠大蔵朝日】
「わ、悪い遊びですか。そこには女性との恋愛なども含まれるのですか」
^chara02,file5:16
















％ap_v_aeo0148
【大蔵衣遠】
「クク、だとすればどうする」
^chara01,file5:04
















％ap_v_asa0116
【小倉朝日＠大蔵朝日】
「少し悲しくなりました。今日はもうこのまま帰りましょう」
^chara02,file5:13

































％ap_v_aeo0149
【大蔵衣遠】
「馬鹿を言うな、俺のデザインのためだと言っただろう。大体、寄り道をしたいと言ったのはおまえだ。大蔵家の誇りにかけて、前言を翻すことなど俺が許さない。自分の発言には責任を持て、甘ったれるな妹よ」
^chara01,file5:06
^chara02,file2:M_,file5:16
















％ap_v_asa0117
【小倉朝日＠大蔵朝日】
「で、ではひとつだけお願いがあります。この寄り道をお兄様との放課後デートと定めてもよろしいでしょうか」
^chara02,file5:20
















^sentence,wait:click:400
^message,show:false
^effect,motion:フラッシュ点滅
^se01,file:SE127
















％ap_v_aeo0150
【大蔵衣遠】
「甘ったれるな妹よ！」
^message,fontsize:32:32
^textani,motion:テキスト振動
^chara01,file5:07
















％ap_v_asa0118
【小倉朝日＠大蔵朝日】
「きゃっ！　申し訳ありません！」
^message,fontsize:24:24
^chara02,motion:上ちょい,file5:15
^se02,file:SE134
















％ap_v_aeo0151
【大蔵衣遠】
「だが己自身の心の中で放課後デートと規定するなら、たとえ俺が禁止しようと、その影響の及ぶところではあるまいよ。好きにしろとは言わないが、勝手にするといい……」
^chara01,file5:03
















％ap_v_asa0119
【小倉朝日＠大蔵朝日】
「は、はい。ありがとうございます、お優しい衣遠兄様。では兄妹仲良く、手など握ってみても良いでしょうか」
^chara02,motion:頷く,file5:26
















^sentence,wait:click:400
^message,show:false
^effect,motion:フラッシュ点滅
^se01,file:SE744
















％ap_v_aeo0152
【大蔵衣遠】
「甘ったれるな妹よ！」
^message,fontsize:36:36
^textani,motion:テキスト振動
^chara01,file5:07
















％ap_v_asa0120
【小倉朝日＠大蔵朝日】
「きゃっ！　申し訳ありません！」
^message,fontsize:24:24
^chara02,motion:上ちょい,file5:15
















％ap_v_aeo0153
【大蔵衣遠】
「手を握るなどと大の大人が恥ずかしい。だがどうしてもと言うなら仕方がない、肩を抱くのなら兄妹として許される範囲だろう。もっと寄り添え」
^chara01,file5:16
















％ap_v_asa0121
【小倉朝日＠大蔵朝日】
「は、はい……な、なんだか、こんなに近付くと、てて、照れてしまいますね」
^chara02,file2:L_,file5:23
















％ap_v_aeo0154
【大蔵衣遠】
「これはおまえの意思で行ったことだ。弱気なことを口にするな」
^chara01,file5:01
















％ap_v_asa0122
【小倉朝日＠大蔵朝日】
「はい。夢のような現実に、このまま自分が消えてしまわないか不安を覚えました。申し訳ありません」
^chara02,file5:29
















％ap_v_aeo0155
【大蔵衣遠】
「ではこのまま青山へ向かうとしよう……だがひとつだけ済ませておかなければならないことがある」
^chara01,file5:02
















％ap_v_aeo0156
【大蔵衣遠】
「このような場面が今日だけで二度あった。その度に、もう一人の妹の乱入があったものだが……俺は同じ過ちを繰りかえさない。奴がいまどこにいるか、あらかじめ確認しておくとしよう」
^chara01,file5:03
^chara02,file2:M_,file5:16
















％ap_v_aeo0157
【大蔵衣遠】
「もしもし。俺だ、貴様の兄、衣遠だ。りそなよ。貴様はいまどこで何をしている」
^chara01,file5:02
^chara02,file5:02

































％ap_v_res0035
【大蔵りそな】
「はあ。今は自宅でポテチなどを食しております」
^chara03,file0:大蔵りそな/,file1:RES_,file2:S_,file3:0_,file4:0_,file5:01,show:false
















％ap_v_aeo0158
【大蔵衣遠】
「ならばそれでいい。そのまま動くな、ではこれで通話を切る」
^chara01,file5:00
















％ap_v_res0036
【大蔵りそな】
「わざわざ確認のために掛けてきたということは、姉と二人で帰りにどこかで寄り道でもするつもりですかもしかして。こんな電話なんてしたらバレバレですよ」
^chara03,file5:03
















^effect,motion:サイン振動
^se01,file:SE105
















％ap_v_aeo0159
【大蔵衣遠】
「ぐああっ！　馬鹿な、この俺の完璧な作戦が、愚かなる妹に見透かされるとは……！　なんたる屈辱！」
^chara01,file5:07
^chara02,file5:16
^se02,file:SE018
















％ap_v_res0037
【大蔵りそな】
「別に邪魔しませんから、夕食の時間までには帰ってきてください。妹、お腹を空かせて待ってますから。２０時頃までゆっくりお茶してくるといいですよ」
^sentence,wait:click:12646
^chara03,file5:00




































































^sentence,fade:cut
^ef02,$reset_ef,file:motion/シャッター縦,show:false,pri:950,rep0:bg/EC01

















^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^ef02,show:true

















^include,シャッターエンド2

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
