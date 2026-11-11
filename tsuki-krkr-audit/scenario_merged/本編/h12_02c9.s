@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"嘘をつかない部族","１２月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07c","花之宮瑞穂"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset




















































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG07c





^music01,file:BGM11





　僕たちは交代でシャワーを浴びてから休むことにした。一緒に入らないのは、お屋敷の皆の手前もあるからだ。





％v_miz0893
【花之宮瑞穂】
「……朝日のこと、洗ってあげたかったんだけど……でも、もし見られたら心配だから」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:5_,file4:0_,file5:13





　シャワーの後も、瑞穂は自分の部屋に帰らずに居てくれた……北斗さんは承諾済みだ。





　でも……僕と瑞穂が結ばれたことまでは知ってるだろうか。彼女もそういう話題に慣れてないところがあったから、ちょっと心配だ。




％v_asa2162
【小倉朝日】
「瑞穂、北斗さんは……その、僕らのことは知ってるの？」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:4_,file4:0_,file5:20,show:false





％v_miz0894
【花之宮瑞穂】
「ううん、北斗に言ったりしたら気絶しちゃうから。でも、薄々と分かってはいるみたい」
^chara01,file5:10




％v_asa2163
【小倉朝日】
「そ、そうなんだ……よく許してくれたね」
^chara07,file5:16





％v_miz0895
【花之宮瑞穂】
「それが……私が実家で啖呵を切った時から、北斗が前よりずっと言うことを聞いてくれるようになったの」
^chara01,file4:1_,file5:02




％v_asa2164
【小倉朝日】
「相当の迫力があったんだね……私も見てみたかったな」
^chara07,file5:00





％v_miz0896
【花之宮瑞穂】
「……そんな、人ごとみたいに。朝日と結婚するって言って出てきたのよ？」
^chara01,file4:2_,file5:12




％v_asa2165
【小倉朝日】
「……うん。プロポーズは、時期を見て改めてするよ」
^chara07,file5:00





　ためらいもなく答える。彼女がいなくなることなんて考えられない……僕の全部を捧げたい相手だから。
^chara01,file5:14





％v_miz0897
【花之宮瑞穂】
「……その時は、もう一度言ってくれる？　私のこと……」
^chara01,file4:0_




％v_asa2166
【小倉朝日】
「うん。瑞穂は、私のアイドル……ううん。僕のアイドルだよ」
^chara07,file5:06





％v_miz0898
【花之宮瑞穂】
「……あのね。私、必要なときが来たら……朝日を『遊星さん』って呼ぶこと、いやじゃないから」
^chara01,file4:1_,file5:12





％v_miz0899
【花之宮瑞穂】
「私はあなたのことを愛してる……男の人のかっこうでも、好きなようにしてね。最初は意識しちゃうと思うけど……」
^chara01,file5:10




％v_asa2167
【小倉朝日】
「卒業してからは、元に戻ると思ってたけど……だんだん、女装を解く想像ができなくなってきてるんだ」
^chara07,file5:05





％v_miz0900
【花之宮瑞穂】
「……考えてみたら、解いても顔はそのままだから……かつらを取っても平気かも」
^chara01,file4:1_,file5:01





％v_miz0901
【花之宮瑞穂】
「寝る時は取っていてもいいのよ。少し煩わしいかな、と思うから」
^chara01,file5:00





　そうか……外していいのか。でも瑞穂と一緒に休む時にかつらを取らないのも、もうすっかり慣れてしまった。





％v_miz0902
【花之宮瑞穂】
「……あっ。やっぱりだめ……お屋敷にいるうちは、男の人に戻るのは……」
^chara01,file4:0_,file5:03





％v_miz0903
【花之宮瑞穂】
「間違えてみんなに見られちゃったら……遊星さんのこと、好きになっちゃいそうだから……」
^chara01,file5:13




％v_asa2168
【小倉朝日】
「えっ……そ、そうかな？」
^chara07,file5:35





％v_miz0904
【花之宮瑞穂】
「例えば湊は感激して抱きつきそうだし……あ、もう聞いてるのよ。遊星さんが好きだったっていうこと」
^chara01,file4:2_,file5:11







^effect,motion:縦揺れ
^se01,file:SE135





　いつの間に……そうか、さっきお嬢様方でお風呂に入ってたからな。僕の知らないガールズトークがあったに違いない。





％v_miz0905
【花之宮瑞穂】
「ルナだって、ユーシェだって……それに、うちの北斗だって朝日を意識してるみたいだし」
^chara01,file5:18
^se01,$fadeout,file:none




％v_asa2169
【小倉朝日】
「そ、それは……」
^chara07,file5:04





％v_miz0906
【花之宮瑞穂】
「……北斗はね、裸を見られた相手と結婚しなきゃいけないって家訓があるのよ。もしかして、朝日……」
^chara01,file5:19







^message,show:false
^bg01,file:bg/BG07c,time:0,imgfilter:mono
^effect,motion:横揺れ
^se01,file:SE138





^bg01,file:bg/BG07c,time:1500,imgfilter:none





　だから北斗さん、あんなに動揺して……ただ恥ずかしがっているだけにしては、倒れたりするのは変だよな……言われてみれば。





％v_miz0907
【花之宮瑞穂】
「……朝日？　人の話はちゃんと聞きなさい」
^chara01,file4:0_,file5:03
^se01,$fadeout,file:none




％v_asa2170
【小倉朝日】
「あっ……う、うん。聞いてるよ？」
^chara07,file5:05





％v_miz0908
【花之宮瑞穂】
「もう……ふらふらしてたら、さらわれていっちゃいそうだから。私が、傍についてないと」
^chara01,file4:1_





％v_miz0909
【花之宮瑞穂】
「……だから今日からは、一日おきくらいでいっしょに寝たいな。私の部屋に来てもいいし」
^chara01,file5:14




％v_asa2171
【小倉朝日】
「あ、あはは……一日おきなんだ」





％v_miz0910
【花之宮瑞穂】
「ルナもみんなも、本当は気にしてると思うから……このお屋敷に住まわせてもらっているうちは、規律はある程度守ろうと思って」
^chara01,file4:1_,file5:11





％v_miz0911
【花之宮瑞穂】
「……卒業して一緒に暮らせたら、その時は……ね？」
^chara01,file5:10




％v_asa2172
【小倉朝日】
「……うん」
^chara07,file5:06





　もしかすれば、ルナ様のところでパタンナーとして雇用されて……ということもあるけど。何だかんだで、僕たちが桜屋敷から離れる日は、遠い未来の話になりそうだった。














^sentence,fade:cut
^bg04,$base_bg,file:motion/シャッター縦,show:false,pri:900,rep0:bg/EC02






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,シャッターエンド2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
