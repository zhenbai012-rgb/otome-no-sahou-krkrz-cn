@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"僕を使ってください","５月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG04c","桜小路ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then






^include,allset


^message,show:false
^bg01,file:bg/BG04c
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:5_,file4:2_,file5:01,x:140,time:0
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:5_,file4:1_,file5:05,x:1140
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:1_,file5:05,x:465,time:0
^chara05,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:5_,file4:0_,file5:09,x:815
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:00,show:false
^music01,file:BGM13
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦:$4,wait:click:300,pri:990,bgcolor:$000000,autowait:true











\end





\cal,AVG_SceneOnSkip=0




































































％v_asa0996
【小倉朝日】
「本格的な五月病ですと明日の授業にも関わりますし、今日は湊様のお話を聞きます」
^face,file:朝日/ASA_F_5_0_03

^sentence,fade:cut
^chara04,file5:04



％v_min0721
【柳ヶ瀬湊】
「やたっ」
^chara04,motion:頷く,speed:200








％v_ufj0438
【ユルシュール】
「話が早く済んだら、私の部屋を訪ねてくるといいですわ」
^chara03,file5:04






％v_miz0219
【花之宮瑞穂】
「その後、私の部屋で夜通しお話するのも楽しいと思う」
^chara05,file5:04





％v_lun0680
【桜小路ルナ】
「朝日の時間を無駄に奪うな」
^chara01,file5:05




　三人はこの後も雑談するみたいだ。僕は湊と二人でその場から離れた。
^chara04,file0:none




^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none
^chara03,file0:none
^chara05,file0:none
^music01,file:none





^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG09c
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:00,x:640,time:0
^music01,file:BGM02






^chara01,file5:00,show:true




％v_asa0997
【小倉朝日】
「よく考えたら、ボディとシーチングがないと、立体裁断は教えられない……」
^chara07,file5:02





％v_min0722
【柳ヶ瀬湊】
「たはは。まあ仕方ない」
^chara01,file5:03





　ボディはリビングに置いてきたし、シーチングは僕の部屋か生地置き場だ。




％v_asa0998
【小倉朝日】
「取りに行ってくる」
^chara07,file5:01





％v_min0723
【柳ヶ瀬湊】
「あ、ちょい待って。教材がないなら今日は仕方ない。うん、普通にお話ししよう」
^chara01,file5:00




％v_asa0999
【小倉朝日】
「え？　立体裁断の勉強がしたかったんじゃ？」
^chara07,file5:16





％v_min0724
【柳ヶ瀬湊】
「うん、それもお願いしたいけど。たまにはこう、二人で話す時間も欲しいなって？」
^chara01,file4:2_,file5:04




％v_asa1000
【小倉朝日】
「五月病は……」
^chara07,file5:04





％v_min0725
【柳ヶ瀬湊】
「治った。ままいいから、そこ座って」
^chara01,file5:01




　湊が慌ててクッションを探しはじめた。僕も同じくらい慌てて湊を止めた。
^chara01,file0:none

^sentence,fade:cut
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:2_,file5:01

％v_asa1001
【小倉朝日】
「い、いいよ、湊はお客さんなんだし、僕が探すから」
^chara01,motion:ぷるぷる,speed:200
^chara07,file5:16




％v_min0726
【柳ヶ瀬湊】
「なんで。私の部屋のものがどこにあるかは、私が一番知ってるに決まってるって。てかお客さんはゆうちょの方だからね？　座ってってば」
^chara01,file5:05




％v_asa1002
【小倉朝日】
「でも、僕はルナ様の使用人で、湊は――」
^chara07,file5:04




^sentence,fade:cut
^chara01,file4:0_
^se01,file:SE108





％v_min0727
【柳ヶ瀬湊】
「それっ！」
^chara01,motion:頷く,speed:200





　湊にズビしと指を突きつけられた。身長１０ｃｍ差。目の前というよりは鼻の先。




％v_min0728
【柳ヶ瀬湊】
「リビングで話してた時も気になってたけど！　ゆうちょがルナの使用人してるのって演技なんだよね？」
^chara01,file4:1_




％v_asa1003
【小倉朝日】
「え？」
^chara07,file5:01





％v_min0729
【柳ヶ瀬湊】
「ルナのために型紙がんばるとか言ったり、一生使ってやるとか言われて喜んでたり……今だって、私相手に使用人の演技する必要ないよ？」
^chara01,file4:1_,file5:03




％v_min0730
【柳ヶ瀬湊】
「まさかとは思うけど、ゆうちょ、本気で自分のこと使用人だと思ってないよね？」
^chara01,file5:05
^se01,file:none




　えっ……。
^se01,file:SE134A





％v_min0731
【柳ヶ瀬湊】
「ゆうちょは大蔵家の人間で、桜小路家の使用人じゃないんだよ？」
^chara01,file5:03





　そんなつもりはないし、湊からそう見えてたなんて驚きだけど……あれ？　でも言われてみれば、ルナ様から期待されて喜んでた？





　や、や、それは違う！　期待されて喜んだのは、新しい自分の可能性を見つけたってだけで、そんな、身も心も使用人なんてことはない。




％v_asa1004
【小倉朝日】
「違うよ、型紙に関しては、自分の技術を誉められたのが嬉しかっただけで。それと湊の前で使用人みたいなことを言ったのは、演技の延長っていうか、勢いでつい」
^chara07,file5:04





％v_min0732
【柳ヶ瀬湊】
「ふうん？」
^chara01,file5:05




　湊にじっと睨まれた。目を逸らしちゃいけないと思って、真っ向から受けとめた。
^se01,file:none





％v_min0733
【柳ヶ瀬湊】
「ま、ゆうちょがわかってるならいっか！」
^chara01,file4:0_,file5:04






^chara01,show:false





　そして数秒見つめあっていたら、湊はすぐに納得してくれた。クッション探しを再開する。





　でもどっちかって言うと、しこりが残ったのは僕の方だ。使用人的な考えにはならないよう、今まで何度も否定してきたつもりだったのに。





　ルナ様から認められた時、すごく嬉しかった。でもそれは、自分の居場所を見つけたからで、ルナ様に使ってもらえることを喜んだんじゃないはずだ。





　そうだ。僕は大丈夫。大蔵遊星だ。小倉朝日じゃない。






^chara01,file4:0_,show:true





％v_min0734
【柳ヶ瀬湊】
「はいゆうちょ、クッション」




％v_asa1005
【小倉朝日】
「あ。ありがとうございます」
^chara07,file5:08

^chara01,motion:頷く,file2:M_,file5:05
^se01,file:SE108



％v_min0735
【柳ヶ瀬湊】
「敬語だ――！」




％v_asa1006
【小倉朝日】
「違うよ！　今のは本当にうっかりだよ！」
^chara07,file5:10




　き、気を付けないと……。
^se01,file:none





^message,show:false






^sentence,fade:cut
^bg04,$base_bg,file:motion/シャッター縦,show:false,pri:900,rep0:bg/EC02






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,シャッターエンド2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
