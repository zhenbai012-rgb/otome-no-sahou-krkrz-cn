@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootAfter.s"
\cal,_SelectFile = "Scenario\selectAfter.s"

































^Filedmon

















^checkpoint,0
^savescene,"そして輝かしき日々を","３月下旬"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG58aS","小倉朝日／桜小路ルナ／大蔵衣遠"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\cal,ResultStr[0]=ResultStr[0] + "_skip" 
	\jmp,ResultStr[0],_RouteFile
\end
















\cal,AVG_SceneOnSkip=1
















\end
















\if,AVG_SceneOnSkip==1,\then

















^include,allset
















^message,show:true
^bg01,file:bg/BG58aS
^chara01,file0:ルナ/,file1:LUN_,file2:M_,file3:6_,file4:0_,file5:04,show:false
^chara06,file0:朝日/,file1:ASA_,file2:S_,file3:8_,file4:1_,file5:06,show:false
^chara07,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:04,show:false
^music01,file:BGM90
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
















\end
















\cal,AVG_SceneOnSkip=0



















@@REPLAY01
\scp,sys	\?sr
\if,ResultStr!=""\then

















^include,allset
















^message,show:true
^bg01,file:bg/BG58aS
^chara01,file0:ルナ/,file1:LUN_,file2:M_,file3:6_,file4:0_,file5:04,show:false
^chara06,file0:朝日/,file1:ASA_,file2:S_,file3:8_,file4:1_,file5:06,show:false
^chara07,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:04,show:false
^music01,file:BGM90
















\end


































































































％v_aeo31234
【大蔵衣遠】
「遊星。どうやらおまえたち二人の為に、曲を流してくれるという」
^chara07,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:00,show:false
















％v_asa31739
【小倉朝日＠大蔵遊星】
「えっ。曲……ですか？」
^chara06,file0:朝日/,file1:ASA_,file2:S_,file3:8_,file4:1_,file5:16,show:false
^chara01,show:false
^chara07,show:true
















％v_aeo31235
【大蔵衣遠】
「そうだ。だから踊れ。皆がおまえたちに注目する。下手な踊りをすれば、次から何処へ行っても笑われることになるぞ」
^chara07,file5:03
















　兄からも困った顔を見て笑われてしまった。
^chara07,show:false
















　だけど今度はルナも人事ではなくなり唸っていた。ちなみに僕はダンスもひと通り教わっているけど、ルナは踊れるのかな。
















％v_asa31740
【小倉朝日＠大蔵遊星】
「ルナ、大丈夫だよ。僕がリードするから」
^chara06,file5:07
















％v_lun31598
【桜小路ルナ】
「それ以前の問題だ。私はダンスのダの字も知らない」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:6_,file4:0_,file5:06,show:True
















　やっぱり。こんなに素敵な人なのに、全てを完全にこなすことができないのも彼女の魅力だ。
















　だけど僕の足を踏んで困った顔をする彼女の顔を周りのみんなが楽しむだろう。それはとても微笑ましい光景じゃないか。
















％v_aeo31236
【大蔵衣遠】
「では始めよう」
^chara07,file5:04
















^sentence,$wipe_08,fade:rule:1000:wipe_08:$01
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^music01,file:BGM91,time:3000

















^sentence,$wipe_08,fade:rule:1000:wipe_08:$01
^bg01,file:ev_after/LUN37A
^face,show:false
















　流れるクラシックに乗り、僕たちは不器用なダンスを踊った。
















　彼女の生まれたこの家で、多くの人に祝福を捧げられながら、夜桜の散る中でステップを踏んだ。
















　ルナはその言葉通り全くの素人で、とても僕には制御することができず、何度も足を踏んで、何度も僕の胸に鼻をぶつけ、最後には抱きあってしまった。
















　だけど楽しかった。ルナの表情からも笑顔が消えることはなかった。この幸せな空気に浸り、僕たちは目が合う度に微笑みあった。
















　全てが美しく輝くこの世界の中で。僕たちはいまとても幸せな安穏を手に入れた。
















％v_asa31741
【小倉朝日＠大蔵遊星】
「今日はとても良い日になったね」
















％v_lun31599
【桜小路ルナ】
「ああ。だが夫、言いにくいことだが、一つだけ困ったことがある」
















％v_asa31742
【小倉朝日＠大蔵遊星】
「うん？　なんだろう。気にしなくてもいいから言ってみて」
















％v_lun31600
【桜小路ルナ】
「この服、ダンスに向いてない。裾を踏んだら破けた」
















％v_asa31743
【小倉朝日＠大蔵遊星】
「うわあ。でも大丈夫だよ、僕が直せるから」
















　やっぱり全てが順調とまではいかないみたいだ。
















　でも良かった。僕は彼女に困らされるのが大好きだから。そして衣装に関わることが大好きだから。
















　この人が側にいてくれるのなら、全てを一から作りなおしても構わない。そんな風に思った。



















































^include,last1
















^include,last2
















^checkpoint,1

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
