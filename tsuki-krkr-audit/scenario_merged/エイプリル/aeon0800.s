@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootApril.s"
\cal,_SelectFile = "Scenario\selectApril.s"


































^checkpoint,0
^savescene,"『衣遠兄様の華麗なる一日（８時～）』","日付不定"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG32a","大蔵衣遠／小倉朝日／大蔵りそな"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end
















^include,allset



























































^bg01,file:bg/BG32a
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦

































％ap_v_aeo0090
【大蔵衣遠】
「おのれ木下め、なぜ電話に出ない」
^chara01,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:06,show:false,x:$right
















％ap_v_asa0067
【小倉朝日＠大蔵朝日】
「いかがなさいました、お兄様」
^chara02,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:1_,file5:00,id:朝日,x:$c_right
^chara03,file0:大蔵りそな/,file1:RES_,file2:S_,file3:0_,file4:0_,file5:01,x:$c_left
^music01,file:BGM10
















％ap_v_aeo0091
【大蔵衣遠】
「今日の予定を知りたいのだが、なぜか一向に秘書と連絡が取れんのだ。いや、待て……仮にこれが夢の中だというのなら、そもそもやつが存在しない世界かもしれないわけか」
^chara01,file5:01
















％ap_v_res0009
【大蔵りそな】
「夢の主が、意識下で登場人物を制限している可能性はありますね。たとえば、これが、部下にはよっぽど見られたくない夢だったりしたら……」
^chara03,file5:02
















％ap_v_aeo0092
【大蔵衣遠】
「黙れ、愚かなる家鴨の子。この俺に、覗かれて困るような恥などあろうものか。なにが駄目だよお兄ちゃんだ、屑が！」
^camera,ax:-109,ay:23,zoomx:120,zoomy:120,time:500,move:outquart,texfilter:linear
^sentence,wait:click:500
^chara01,file5:06
















％ap_v_res0010
【大蔵りそな】
「あの、妹そんなこと言ってませんけど」
^chara03,file5:03

































％ap_v_aeo0093
【大蔵衣遠】
「黙れ、愚かなる[rb,灰かぶり姫,シンデレラ]」
^camera,$reset,time:500,move:outquart,texfilter:linear
^sentence,wait:click:500
^chara01,file5:01
















％ap_v_asa0068
【小倉朝日＠大蔵朝日】
「あの、それではお兄様、大切にされている手帳をご覧になってはいかがでしょう」
^chara02,file5:06
















％ap_v_aeo0094
【大蔵衣遠】
「む、本当だ、あったぞ。なるほど、思い入れの強い物は夢の中にも持ちこんでいるわけだな。いいところに目を付けた、さすがは俺の妹と誉めておこう」
^chara01,file5:00
^se01,file:SE131
















％ap_v_res0011
【大蔵りそな】
「それほどでもありませんよ」
^chara03,file5:04
















％ap_v_aeo0095
【大蔵衣遠】
「黙れ、愚かなる裸の王様」
^chara01,file5:09
















％ap_v_asa0069
【小倉朝日＠大蔵朝日】
「お兄様、それでは秘書の方に代わりまして、私が読みあげます。ええと本日の予定は──」
^camera,ax:123,ay:-11,zoomx:120,zoomy:120,time:500,move:outquart,texfilter:linear
^sentence,wait:click:500
^chara02,file5:00
^chara03,file5:01
















％ap_v_asa0069a
【小倉朝日＠大蔵朝日】
「『先日妹に声を掛けたナンパ男の正体を突きとめ飛行機で轢く』」
^chara02,file5:02
















％ap_v_asa0070
【小倉朝日＠大蔵朝日】
「ええっ！」
^chara02,motion:上ちょい,file5:15,speed:200
















％ap_v_aeo0096
【大蔵衣遠】
「違う。それは俺が書いたものではない。この世界の俺が書いたものだ。従って俺が妹に執着しているわけではない」
^camera,$reset,time:500,move:outquart,texfilter:linear
^sentence,wait:click:500
^chara01,file5:06
















％ap_v_res0012
【大蔵りそな】
「そんな、照れないでください。妹、嬉しいです」
^camera,ax:-106,ay:14,zoomx:120,zoomy:120,time:500,move:outquart,texfilter:linear
^sentence,wait:click:500
^chara03,file5:14
















％ap_v_aeo0097
【大蔵衣遠】
「黙れ、愚かなるビッチ売りの少女」
^chara01,file5:07
















％ap_v_res0013
【大蔵りそな】
「あの、ツッコミ厳しいです。養っていただいてますし、妹、お兄様のこと好きなんですが」
^chara03,file5:03
















％ap_v_aeo0098
【大蔵衣遠】
「ほう？　言われてみれば、この世界の貴様の言動には、偉大なる俺に対する畏怖の念が感じられんな。図々しいのではないか？」
^camera,$reset,time:500,move:outquart,texfilter:linear
^sentence,wait:click:500
^chara01,file5:04
^chara02,file5:02
















％ap_v_res0014
【大蔵りそな】
「妹、ブラコンですから。まあ姉みたいに、恋愛感情の好きとまでは言いませんが」
^chara03,file5:00

































％ap_v_asa0071
【小倉朝日＠大蔵朝日】
「ちょっ！　なに言ってんの、りそな！？　やめてよ、恋愛感情とかじゃ、ない、ないよ！？」
^chara02,motion:ぷるぷる,file5:33
^se01,file:SE134
















％ap_v_res0015
【大蔵りそな】
「あれだけのブラコンぶりを発揮しといて、今さらなに言ってるんですか。まあ妹も兄のことは好きですが」
^chara03,file5:08
















％ap_v_asa0072
【小倉朝日＠大蔵朝日】
「わ、私だってりそなと同じ種類の好きだよ？　そんな、恋愛とか、だって兄妹なんだし」
^chara02,file5:23
















％ap_v_res0016
【大蔵りそな】
「自分から毎朝起こしにいってるほどじゃないですか。素直に好きと認めなさい」
^chara03,file5:00
















％ap_v_asa0073
【小倉朝日＠大蔵朝日】
「もーっ。そんなこと言われたらお兄様だって、きっと困るよ？」
^chara02,file5:22
















％ap_v_res0017
【大蔵りそな】
「妹、普段からブラコン認めてますよ。姉のことも嫌いではないので、別に兄とくっついてもらう分には問題ないですが」
^chara03,file5:01
















^camera,ax:98,ay:-44,zoomx:150,zoomy:150,time:500,move:outquart,texfilter:linear
^sentence,fade:cut,wait:click:500
^chara02,file5:28
















^sentence,wait:click:100
^chara02,x:815,time:100
^se01,file:SE102
















^sentence,wait:click:100
^chara02,x:$c_right,time:100
















^sentence,wait:click:100
^chara02,x:815,time:100
















^sentence,wait:click:100
^chara02,x:$c_right,time:100
















％ap_v_asa0074
【小倉朝日＠大蔵朝日】
「やめてってばーあ！　もう……」
^camera,$reset,time:500,move:outquart,texfilter:linear
^sentence,wait:click:500
^chara02,motion:ぷるぷる,file5:28
















％ap_v_asa0075
【小倉朝日＠大蔵朝日】
「朝からお騒がせして申し訳ございません、お優しい衣遠兄様。そろそろ時間ですので、私は家を出ようと思います」
^chara02,file5:23
















％ap_v_aeo0099
【大蔵衣遠】
「学院長の妹が遅刻しては示しがつかない。早く行け」
^chara01,file5:03
















％ap_v_asa0076
【小倉朝日＠大蔵朝日】
「はい、行ってまいります。あ、台所にお兄様のお弁当を置いておきました。よかったら昼食に召しあがってください」
^chara02,file5:08

















^chara02,show:false
















^sentence,fade:cut
^chara03,file5:09
^se01,file:SE232
















％ap_v_res0018
【大蔵りそな】
「あの照れ顔でブラコン否定とは、まったくとんでもない姉ですね。それにしても我が姉ながら彼女、兄に対しては完璧な妹です。下の妹、見習いたいくらいです」
^chara02,x:$center
^chara03,motion:頷く,x:$center,time:300
















％ap_v_aeo0100
【大蔵衣遠】
「フン、これが一般庶民の家における兄妹というものか。良い経験にはなった。が、くだらぬ会話に興味はない。好きだの何だのどうでもよいわ、馬鹿馬鹿しい……」
^chara01,file5:00
















％ap_v_res0019
【大蔵りそな】
「姉もあのブラコンさえなければ、とっくに彼氏の一人でもいるでしょうに。というよりも、既に同じクラスの男子をばっさばっさと切りすててるみたいですが」
^chara03,file5:02
















％ap_v_aeo0101
【大蔵衣遠】
「なに、同じクラスの男子……？　待て。我らがフィリアの園は女子校のはずだが」
^chara01,file5:01
















％ap_v_res0020
【大蔵りそな】
「いえ共学です」
^chara03,file5:01
















％ap_v_aeo0102
【大蔵衣遠】
「む、そうか……まあ、男子編入の案もジャンと検討してはいるからな、さもありなんな夢だ」
^chara01,file5:02
















％ap_v_aeo0103
【大蔵衣遠】
「むろん教室は別なのだろう？」
^chara01,file5:03
















％ap_v_res0021
【大蔵りそな】
「いいえ。別どころか、同じクラスの男子が、朝日姉さまを駅まで迎えに来るほどの人気ぶりです」
^chara03,file5:02
















％ap_v_aeo0104
【大蔵衣遠】
「なぜ送迎の車を使わない」
^chara01,file5:06
















％ap_v_res0022
【大蔵りそな】
「特別扱いはしないと言って、電車で行くことを義務付けたのは兄です」
^chara03,file5:01
















％ap_v_res0023
【大蔵りそな】
「今ごろ地下鉄の混雑に揉まれているのでしょうね。あの美貌ですから、くたびれた朝のおじ様たちの目には、さぞ爽やかな清涼剤として映ることでしょう」
^chara03,file5:02
















^sentence,fade:rule:1000:wipe_10:$00,wait:click:1000
^message,show:false
^bg02,file:bg/BG_wh
^chara02,file2:M_,file5:00,show:true
^chara03,show:false
















^se01,file:SE153
















％ap_v_res0024
【大蔵りそな】
「品のある佇まい。従順そうな所作。清潔感溢れる容姿。痴漢ものを撮影するＡＶ監督が、こんな子探してきてとプロダクションに資料写真を提出するレベルです」
^chara03,file5:04
















^sentence,fade:rule:500:wipe_11
^message,show:false
^bg02,file:none
^chara02,show:false
^chara03,show:true
















％ap_v_aeo0105
【大蔵衣遠】
「黙れ、愚かなるパンを踏んだ少女。俺はこれから学院へ向かう」
^chara01,file5:09
















％ap_v_res0025
【大蔵りそな】
「え、何しに」
^chara03,file5:03
















％ap_v_aeo0106
【大蔵衣遠】
「クク、この世界での俺が建てたという学び舎を、一目確かめてみたくなっただけだ。言うなれば創立者としての使命といったところか」
^chara01,file5:03
















％ap_v_res0026
【大蔵りそな】
「もしかして姉に群がる男子が許せませんか」
^chara03,file5:00
















％ap_v_aeo0107
【大蔵衣遠】
「創立者としての使命だ」
^chara01,file5:01
















％ap_v_res0027
【大蔵りそな】
「他に大切な仕事があるんじゃないですか」
^chara03,file5:02
















％ap_v_aeo0108
【大蔵衣遠】
「創立者としての使命だ」
















％ap_v_res0028
【大蔵りそな】
「あ、ところでいつもの時間だと、今くらいに渋谷行きの電車に乗りますね。その後は地下鉄だから連絡付きにくくなるかもしれません」
^chara03,file5:01
















％ap_v_aeo0109
【大蔵衣遠】
「もしもし、ゆうせ……朝日か。今から俺が駅まで行く、電車に乗らず待ってい――もう乘った？　ならば渋谷で待っていろ」
^chara01,file5:02
















％ap_v_aeo0110
【大蔵衣遠】
「理由？　創立者としての使命だ」
^chara01,file5:01
















％ap_v_res0029
【大蔵りそな】
「うわー、このひとシスコンだったんですか。妹、知ってましたけど」
^sentence,wait:click:5797
^chara03,file5:07

































^sentence,fade:anime:1500:アニメーション/シャッター昼_縦,wait:click:1500
^message,show:false
^bg01,file:bg/BG27a
^chara02,file2:S_,file5:06,show:true
^chara03,show:false
^music01,file:none,time:1000



















































％ap_v_asa0077
【大蔵朝日】
「お兄様と並んで登校できるなんて、初めてのことなので緊張します」
^face,file:朝日/ASA_F_1_1_06
^music01,file:BGM51
















％ap_v_asa0078
【小倉朝日＠大蔵朝日】
「でも今まで特別な目で見られては困ると一緒には行かなかったのに、どうして今日だけ？」
^chara02,file5:01
















％ap_v_aeo0111
【大蔵衣遠】
「創立者としての使命だ。今日は学院で一日過ごすことにした。貴様の行動を監視する」
^chara01,file5:01
















％ap_v_asa0079
【小倉朝日＠大蔵朝日】
「私を監視？　ではできるだけお兄様の側にいた方が良いということでしょうか？」
^chara02,file5:16
















％ap_v_aeo0112
【大蔵衣遠】
「その言い方では俺が貴様の側にいたいと言っているようだな。創立者としての使命だと言っているだろう」
^chara01,file5:02
















％ap_v_asa0080
【小倉朝日＠大蔵朝日】
「でも私はお兄様と一緒にいられて嬉しいです」
^chara02,file5:07
















％ap_v_aeo0113
【大蔵衣遠】
「創立者としての使命だ」
^chara01,file5:01
















％ap_v_asa0081
【小倉朝日＠大蔵朝日】
「さっきからそればかり……お兄様の口から会いたいと一言聞ければ私は嬉しいです」
^chara02,file5:04
















％ap_v_aeo0114
【大蔵衣遠】
「創立者としての使命だ」
^chara01,file5:01
















％ap_v_asa0082
【小倉朝日＠大蔵朝日】
「わかりました。お昼休みになった１２時頃に、私の方から学院長室へお邪魔してもよいですか？」
^chara02,file5:06
















％ap_v_aeo0115
【大蔵衣遠】
「創立者としての使命だ」
















％ap_v_asa0083
【小倉朝日＠大蔵朝日】
「えっ」
^chara02,file5:16
















％ap_v_aeo0116
【大蔵衣遠】
「えっ」
^chara01,file5:08





































































^sentence,fade:cut
^ef02,$reset_ef,file:motion/シャッター縦,show:false,pri:950,rep0:bg/EC01

















^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^ef02,show:true

















^include,シャッターエンド2

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
