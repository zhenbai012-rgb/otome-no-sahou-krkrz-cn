@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootAfter.s"
\cal,_SelectFile = "Scenario\selectAfter.s"

































^Filedmon

















^checkpoint,0
^savescene,"僕は男の子だから","３月下旬"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG57cS","小倉朝日／桜小路ルナ／桜小路家メイド"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
















\cal,AVG_SceneOnSkip=1
















\end
















\if,AVG_SceneOnSkip==1,\then

















^include,allset
















^message,show:true
^bg01,file:bg/BG57cS
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:6_,file4:0_,file5:04,show:false
^music01,file:BGM30
^se01,file:SE717,loop:infinity,vol:0,time:1200
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
















\end
















\cal,AVG_SceneOnSkip=0




































































































％v_asa31704
【小倉朝日＠大蔵遊星】
「ルナ、ごめん」
^chara06,file0:朝日/,file1:ASA_,file2:S_,file3:8_,file4:1_,file5:13,show:false
^music01,file:none
















　僕は謝った。こんなことをすれば彼女は喜ばないとわかっているからだ。

















^chara01,show:false
^se01,file:SE401
















　だけどこのままにはしておけない。驚いた顔のルナに止められるまでもなく、僕は車外へ出て、桜小路本家のメイドの前に立った。
















％v_y3531001
【桜小路家メイド】
「な、なんでしょうか。私はただ、主人より仰せつかったことを申し上げただけです」
















％v_asa31705
【小倉朝日＠大蔵遊星】
「聞いていました。ですが私は今の話を承服できません。すぐに門を開いて、私たちを通してください」
^chara06,file5:09
^music01,file:BGM36
^se01,$fadeout
















％v_y3531002
【桜小路家メイド】
「主人の命がなければできません」
















％v_asa31706
【小倉朝日＠大蔵遊星】
「私は大蔵家次男、遊星です。あなたが逆らうのならば、私が大蔵家の力を使ってできる最大限の報復をあなた自身の身柄において覚悟してください」
^chara06,file5:03
















％v_y3531003
【桜小路家メイド】
「そ、そんな理不尽な話がありますか！　一体どういうつもりで……脅迫じゃないですか！　それでも大蔵家の人間なのですか？」
















％v_asa31707
【小倉朝日＠大蔵遊星】
「私はいま本気で怒っています。この後で多くの人に頭を下げることになっても、目の前のことが許せないと考えています」
^chara06,file5:09
















％v_asa31708
【小倉朝日＠大蔵遊星】
「それを受け止めるだけの覚悟があなたにありますか」
















　一歩詰め寄ると、目の前のメイドはごくりと唾を飲んだ。それでも後に下がらないのは、それなりに肝が据わっているのか。
















％v_y3531004
【桜小路家メイド】
「で、では主人に確認してきます。それまでお待ちください」
















％v_asa31709
【小倉朝日＠大蔵遊星】
「その時間は充分に待ちました。今すぐ入れて欲しいと言っています」
^chara06,file5:03
















％v_y3531005
【桜小路家メイド】
「それはできません。この家に仕える人間として、主人の命もなく、門を開けることだけはできません」
















％v_asa31710
【小倉朝日＠大蔵遊星】
「では名前を教えてください。嘘をついても、山吹メイド長がいるのだから後でわかることです。その名前は忘れません」
^chara06,file5:09
















【桜小路家メイド】
「…………」
















　彼女はやがて、観念したようかのように警備員の下へ行って何事かを告げた。

















^music01,file:none
^se01,file:SE239
















^bg01,file:bg/BG57fS
　すぐに自動で門が開いた。かわいそうな被害者のメイドには、後で正式な謝罪をすることを告げて、僕たちが乗ってきた車の、自分が降りた側とは反対のドアへ回った。
















％v_asa31711
【小倉朝日＠大蔵遊星】
「ルナ、開いたよ。行こう」
^chara06,file5:01


































％v_lun31575
【桜小路ルナ】
「君は怒ると意外にも大人気ない真似をするな……まるであの義兄みたいだ」
^chara01,file5:00,show:true
^music01,file:BGM01
















％v_asa31712
【小倉朝日＠大蔵遊星】
「お兄様ほど迫力もないし、威圧感も足りないよ。身長だって僕の方が低いし」
^chara06,file5:05
















％v_lun31576
【桜小路ルナ】
「私はもう、君を怒らせたりはできないな。ああ怖い怖い」
^chara01,file5:02
















％v_asa31713
【小倉朝日＠大蔵遊星】
「え？」
^chara06,file5:16
















　それまで少し責めるような口調だったにも関わらず、急にルナはおどけた声を出して車を降りた。
















　そして僕の前に立って、気持ちの良い笑顔を見せてくれた。

































％v_lun31577
【桜小路ルナ】
「だけど大変に気分がいい。少なからずすっきりした」
^chara01,file5:09,show:true
















％v_lun31578
【桜小路ルナ】
「ここまで来たら君に身体を預ける。日和見主義な私に代わって、好きなようにやってくれ」
^chara01,file5:04
















％v_asa31714
【小倉朝日＠大蔵遊星】
「うん。行こう！」
^chara06,file5:06

















^chara01,show:false
















　屋敷の中へ入っていく僕たちを八千代さんは微笑ましそうに眺めてくれていた。
















　もし迷惑が掛かったらごめんなさい。後から死ぬほどごめんなさいします。
















　左手でルナの手を握り、右手はスマホを使いながら会場へ入った。途中でお兄様と連絡を付け、彼に指定される場所へ早足で向かった。


















^message,show:false


































^sentence,fade:cut
^ef02,$reset_ef,file:motion/シャッター縦,show:false,pri:950,rep0:bg/EC01

















^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^ef02,show:true

















^include,シャッターエンド2

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
