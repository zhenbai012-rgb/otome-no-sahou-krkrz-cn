@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootApril.s"
\cal,_SelectFile = "Scenario\selectApril.s"


































^checkpoint,0
^savescene,"『衣遠兄様の華麗なる一日（２１時～）』","日付不定"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG32d","大蔵衣遠／小倉朝日／大蔵りそな"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end
















^include,allset











































































^bg01,file:bg/BG32d
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
















％ap_v_aeo0174
【大蔵衣遠】
「フゥー……」
^chara01,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:02,show:false,x:$left

































％ap_v_aeo0175
【大蔵衣遠】
「さて、風呂も済み、後は意識を脳から切りはなすだけだが……ん？」
^chara01,file5:01
















％ap_v_asa0132
【小倉朝日＠大蔵朝日】
「お兄様、就寝前に申し訳ありません。お話しする時間をいただきたいのですが」
^chara02,file0:朝日/,file1:ASA_,file2:S_,file3:4_,file4:1_,file5:19,id:朝日
^music01,file:BGM41
















％ap_v_aeo0176
【大蔵衣遠】
「構わない。俺もおまえに声を掛けるべきか考えていたところだ」
^chara01,file5:00
















％ap_v_asa0133
【小倉朝日＠大蔵朝日】
「お兄様も、ですか？」
^chara02,file5:07
















％ap_v_aeo0177
【大蔵衣遠】
「そうだ。だがまずはおまえの話を聞こう。もう寝る時間のはずだが何の用だ」
^chara01,file5:04
















％ap_v_asa0134
【小倉朝日＠大蔵朝日】
「はい。今日はお兄様が、ずっと気になることを口にしていたので……このまま朝が来れば、いなくなってしまうのではないかと心配になりました」
^chara02,file5:00
















％ap_v_aeo0178
【大蔵衣遠】
「それは俺にも判断がつかない。明晰夢には、次に俺がこの世界を訪れるまでの時間の経過があるのか。それとも文字通り泡沫の夢となるのか」
^chara01,file5:02
















％ap_v_aeo0179
【大蔵衣遠】
「これほどはっきりとした、長時間続く明晰夢の経験はかつてない。尤も、記憶がないだけで、普段からこの程度のものかもしれないが」
^chara01,file5:01
















％ap_v_asa0135
【小倉朝日＠大蔵朝日】
「私には理解しかねますが、私が男性として存在する世界へお兄様が帰るということを仰りたいのですね」
^chara02,file5:01
















％ap_v_asa0136
【小倉朝日＠大蔵朝日】
「お兄様の仰ることを妄言などと思う気持ちはありません。ただひとつ気になるのは、今朝の言動から想像するに、男性としての私は、お兄様の愛を注がれていないように思えました」
^chara02,file5:00
















％ap_v_asa0137
【小倉朝日＠大蔵朝日】
「できれば私がどのような姿であっても、お兄様からは愛されたいと思います」
^chara02,file5:03
















％ap_v_aeo0180
【大蔵衣遠】
「それはできない」
^chara01,file5:02
















％ap_v_asa0138
【小倉朝日＠大蔵朝日】
「何故でしょう？」
^chara02,file5:16
















％ap_v_aeo0181
【大蔵衣遠】
「朝日……いや、遊星として語ろう。遊星、目の前に二つの宝があったとしよう。それが片方しか得られないとすればどうする」
^chara01,file5:01
















％ap_v_asa0139
【小倉朝日＠大蔵朝日】
「得られるものにもよりますが……より欲するものを選ぶと思います」
^chara02,file5:01
















％ap_v_aeo0182
【大蔵衣遠】
「では具体的なものにしよう。両親……はいないのだったな。俺とりそな、二人が左右の崖にぶら下がり、どちらか片方しか助けられないのであればどうする」
^chara01,file5:00
















％ap_v_asa0140
【小倉朝日＠大蔵朝日】
「えっ」
^chara02,file5:16
















％ap_v_aeo0183
【大蔵衣遠】
「大抵の人間は同時に助ける方法を探すと綺麗事を口にするだろう。だがそれは凡庸な生涯を送る者の使う言葉だ。何故ならその時点で選択肢の根本を放棄し、一度きりの機会を逃しているからだ」
^chara01,file5:01
















％ap_v_aeo0184
【大蔵衣遠】
「そして俺は凡庸なる人間だ。既に覇道を選んだにも関わらず、今なお貴様の存在を無視できずにいる」
^chara01,file5:03
















％ap_v_aeo0185
【大蔵衣遠】
「貴様に構う必要などなかった。だがあまりに危険だった。貴様の血液だけではない。表情、言動、本質、全てを俺の手の中に収めなければ、到底安心などできなかった」
^chara01,file5:02
















％ap_v_asa0141
【小倉朝日＠大蔵朝日】
「……言っていただければ、私ならお兄様に全てを捧げる覚悟はできるつもりです」
^chara02,file5:09
















％ap_v_aeo0186
【大蔵衣遠】
「クク……貴様が女であればな」
^chara01,file5:03
















％ap_v_asa0142
【小倉朝日＠大蔵朝日】
「は？」
^chara02,file5:16
















％ap_v_aeo0187
【大蔵衣遠】
「女であれば、肉体の交わりは強固な鎖となるだろうよ。兄妹ならば尚更、その秘密性から貴様を縛ることができる。その程度の矛盾は、覇道と愛憎を共に呑みこめるのであれば問題になどならない」
^chara01,file5:01
















％ap_v_asa0143
【小倉朝日＠大蔵朝日】
「お兄様……」
^chara02,file4:1_,file5:34
















％ap_v_asa0144
【小倉朝日＠大蔵朝日】
「そ、それはその、私と今夜……」
^chara02,file5:30
















％ap_v_aeo0188
【大蔵衣遠】
「だが忘れるな。俺の知る貴様は弟だ。言葉のみの鎖など、栄華や恐怖の前にはまるで無力。その硬度を俺は信じない」
^chara01,file5:02
















％ap_v_aeo0189
【大蔵衣遠】
「故にこれがたとえ夢の中であっても、俺が貴様を抱くことはない。己の弱さなどとうに自覚した。愛に溺れて覇道を捨てるのであれば、俺の生きる理由はその先に無い」
^chara01,file5:01
















％＋ap_v_asaXXXX
【小倉朝日＠大蔵朝日】	
「…………」
^chara02,file5:04
















％ap_v_asa0145
【小倉朝日＠大蔵朝日】
「わかりました。お兄様をこれ以上困らせるわけにはいきません。私は――」
^chara02,file5:03
















％ap_v_aeo0190
【大蔵衣遠】
「――だが！」
^chara01,file5:06
















％ap_v_aeo0191
【大蔵衣遠】
「空疎な愛であろうと、この夢はまさに俺の手にし得ないものだった。もし明日の朝の世界が今と同じ景色ならば、この甘さに耽るのも俺の人生だろうよ」
^chara01,file5:02
















％ap_v_aeo0192
【大蔵衣遠】
「朝日」
^chara01,file5:00
















％ap_v_asa0146
【小倉朝日＠大蔵朝日】
「はい」
^chara02,file5:19
















％ap_v_aeo0193
【大蔵衣遠】
「俺はこの世界を信じない。故に溺れない。だが望みがあるのならば口にするがいい。何故ならそれは今の瞬間にしか存在しないからだ」
^chara01,file5:03
















％ap_v_aeo0194
【大蔵衣遠】
「俺の望みは覇道。果たしてそれを一瞬でも忘れさせるものが俺と貴様の中にあるのか、みせてみろ」
^chara01,file5:01
















％ap_v_asa0147
【小倉朝日＠大蔵朝日】
「私は……」
^chara02,file5:03
^music01,file:none,time:1500
















％ap_v_asa0148
【小倉朝日＠大蔵朝日】
「私の望みは、お兄様から愛されることです」
^chara02,file5:27
^music01,file:BGM42
















％ap_v_asa0149
【小倉朝日＠大蔵朝日】
「ですが、お兄様にはご自分の夢をかなえていただきたいと思います」
^chara02,file5:00
















％ap_v_asa0149a
【小倉朝日＠大蔵朝日】
「どうか私が世界をこの目蓋で覆う間、私の夢が叶いませんように」
^chara02,file5:06

































【大蔵遊星】	
「…………」
^chara02,file5:03
















％ap_v_aeo0195
【大蔵衣遠】
「朝日……」
^chara01,file5:03
^chara02,file2:L_

































^sentence,fade:rule:2000:wipe_14:$00,wait:click:2000
^message,show:false
^bg01,file:bg/BG_bl
^bg02,file:bg/BG_wh
^chara02,show:false

































^bg01,file:bg/BG_wh
















％＋ap_v_asaXXXX
【小倉朝日＠大蔵朝日】	
「…………」
















％ap_v_asa0150
【小倉朝日＠大蔵朝日】
「あ、ところで一つだけ確認したいことが……妹でも抱けるのなら、お兄様はりそなでも良かったのでしょうか」
^chara02,file5:02
















％ap_v_aeo0196
【大蔵衣遠】
「黙れ、愚かなる白雪姫。あの妹に対しての愛情は、今日一日で芽生えた、とんかつ分の量しかない」
^sentence,wait:click:13104
^chara01,file5:09





































































^sentence,fade:cut
^ef02,$reset_ef,file:motion/シャッター縦,show:false,pri:950,rep0:bg/EC01

















^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^ef02,show:true

















^include,シャッターエンド2

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
