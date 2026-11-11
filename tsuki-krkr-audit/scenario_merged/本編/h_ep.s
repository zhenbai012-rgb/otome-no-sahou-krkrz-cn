@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"未来への第一歩","エピローグ"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG12a","花之宮瑞穂／桜小路ルナ／ユルシュール／柳ヶ瀬湊／山吹八千代"
\if,ResultBtnInt[0]==1\then
	
	\scp,sys	\lk,0
	\sub,@@!Avg_Create





	^sentence,wait:click:2000





	\sub,@@!Avg_Free





	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end

^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦,wait:click:1500










\end











^include,allset







^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦

















































^bg01,file:bg/BG_wh





^bg01,file:bg/BG12a
^music01,file:BGM90





　――そして時は流れて……学院で迎える、二度目の春がやってきた。







^message,show:false
^bg01,file:bg/BG_bl





　僕と瑞穂がどうしているかというと……フィリア学院の、春のコレクションに参加してる。





　前回のショーが評判になって、冬だけだったコレクションが春にも行われることになった。生徒たちは準備で悲鳴を上げてるけど、充実した日々を送ってる。





　ショーの舞台のバックヤードで、僕は瑞穂が準備を済ませるのを待っていた。着替えは終わっているけど、彼女は出番に向けて一人で意識を高めている。





^sentence,wait:click:1000
^message,show:false
^bg01,file:bg/BG_bl





％v_lun5306
【桜小路ルナ】
「まったく……いいのか、本当に。他の女子も普通に着替えてるところで……」
^chara01,$faceonly_on,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:08,show:false
^chara02,$faceonly_on,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:0_,file5:00,show:false
^chara06,$faceonly_on,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:00,show:false
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:00,show:false





％v_ufj4392
【ユルシュール】
「お固いことはもう言いっこなしですわ。朝日は朝日として、卒業まで過ごすのですから」
^chara02,file5:08




％v_asa2350
【小倉朝日】
「それはお兄様の今後次第でもありますけど……今のところ、大丈夫そうですね」





％v_yat3218
【山吹八千代】
「彼はあくまで、スタンレーの代理ですから。スタンレー自身が小倉さんを認めたのですから、彼もこれ以上言うことはないでしょう」





　パタンナーとしての評価は、僕はフィリア女学院においては最高の位置にあった。





　もちろん、花形のデザインでは認められてないけれど、勉強は続けている。瑞穂と一緒に服を作るには、僕も凡才なりにセンスを磨かないといけないから。





％v_min3485
【柳ヶ瀬湊】
「あ……瑞穂、準備出来たみたい。朝日、行ってあげたら？」
^chara03,$faceonly_on,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:00,show:false





　控え室から瑞穂が出てきたところで、湊が教えてくれる。僕はステージの裾で出番を待つ瑞穂の元に向かった。





^message,show:false
^bg04,file:bg/BG_wh






^bg04,file:ev/MIZ13A





　春のコレクションでは、瑞穂は珍しく洋装のドレスをデザインした……場面に応じて、どちらのニーズにも答えていくのがデザイナーだと言って。





％v_miz3624
【花之宮瑞穂】
「……今度こそ、朝日に出てもらおうと思ったのに。仕立て直す時間が足りなくて残念ね」
^face,show:false





　このドレスを僕に着せたい……なんて、瑞穂は思っていたんだけど。僕は瑞穂に着て欲しかったから、彼女のサイズに合わせて作ってしまった。




％v_asa2351
【小倉朝日】
「私がそういった衣装を着るのは、ふたりだけの時にしたいです。皆さんには、とても見せられるものではないので」





％v_miz3625
【花之宮瑞穂】
「そんなことないのに……これは、元はあなたのためにデザインしたものなんだから」




％v_asa2352
【小倉朝日】
「けれど、瑞穂のために作ってあります……私が着たら、胸が余っちゃいますよ」





％v_miz3626
【花之宮瑞穂】
「もう……自分でそんなふうに作っておいて。朝日の意地悪」





　そう言いながら、瑞穂は笑ってる……僕だって。今はどんな話をしていたって、楽しくて笑いが耐えない。






^se01,file:SE_拍手_ホール01,loop:true





　そのとき、会場の方から拍手が聞こえてきた……前回のショーで最高評価を取った、瑞穂のことを紹介するアナウンスが会場に響いている。




％v_asa2353
【小倉朝日】
「いよいよだね……めいっぱい楽しんできて」





％v_miz3627
【花之宮瑞穂】
「うん。朝日も見ていて、あとで思うところがあったら聞かせて」
^se01,vol:50,time:1000






^bg04,file:ev/MIZ13B





　瑞穂の笑顔が、眩しくこの目に焼きつく。彼女はこれからも、その衣装と……モデルとしての完璧さで、輝かしい道を歩き続けるだろう。





　そうして辿りついた先には、きっと僕らのまだ知らない光景が待っている。





　僕は割れんばかりの拍手が響く会場に向けて……彼女の姿を待っている人たちのところへ、送り出す言葉をかけた。




％v_asa2354
【小倉朝日】
「行ってらっしゃい、瑞穂」





％v_miz3628
【花之宮瑞穂】
「はい。行ってきます！」







^bg04,file:bg/BG_wh



















^include,last1





^include,last2





^checkpoint,1






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
