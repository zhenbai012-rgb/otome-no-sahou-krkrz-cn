@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"頭隠して尻隠さず","７月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG23a","山吹八千代"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







































































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG23a





^music01,file:BGM11





　はあ。





　終業式から戻った夜更け。今日も一日最後の癒しの時間を満喫していた。





　楽しみだなあフィリコレ。





　デザイナーの道は半ば諦めていたけど、このチャンスを生かしてがんばるぞ！





　今日の夜からばりばりデザイン画を描くつもりだ。大蔵遊星の最高のデザインを作りあげてみせるんだ！





　癒しを満喫しつつ、僕の体にはエネルギーが漲っていた。





　でもそんな情熱が内側で燃えていたから。






^music01,file:none





^sentence,fade:rule:300:wipe_07:$02
^message,show:false
^bg01,file:bg/BG_bl





　僕はうっかりお風呂の中で眠ってしまった。





　今までの疲れもあったし、学期末ということで気も緩んでいたんだと思う。





　そんな油断をしたせいで――





^sentence,fade:rule:300:wipe_06:$02
^message,show:false
^bg02,file:ev/ZZZ08A











　自分が体にタオルを巻かずに入っていたことも忘れていた。





％v_yat3040
【山吹八千代】
「あ……？」




％v_asa1374
【小倉朝日】
「あ……」





　時すでに遅し。目が覚めたときには全てが終わっていた。
^music01,file:BGM30




％v_asa1375
【小倉朝日】
「あ、あああのこれは……その」





％v_yat3041
【山吹八千代】
「まさか……いやそんな馬鹿なとは思ったけど」





％v_yat3042
【山吹八千代】
「付いてんじゃん」
^music01,file:none





　こちらはこちらでかなりの衝撃だったご様子。僕が聞いてきた中でも珍しい部類に入る八千代さんの日常言葉だった。





％v_yat3043
【山吹八千代】
「ああもう。やっぱり最初の時点で採用を蹴っておけばよかった……」
^music01,file:BGM22





　八千代さんがはあと深い溜め息を吐く。申し訳ありません。





％v_yat3044
【山吹八千代】
「小倉さん」




％v_asa1376
【小倉朝日】
「はい」





％v_yat3045
【山吹八千代】
「警察には連絡しないから、出てって」





％v_yat3046
【山吹八千代】
「温情なんてものは全くないけど、このことが公になれば、当家はお客様としてお越しいただいてる三家に言い訳ができないでしょ」





％v_yat3047
【山吹八千代】
「皆さんには、小倉さんが激務のあまり病んでしまったと伝えておくから、今夜中に荷物まとめて出てって」




％v_asa1377
【小倉朝日】
「は、はい。ただあの、最後になにかできることは――」
^music01,file:none







^sentence,fade:cut
^message,show:false
^bg02,file:ev/ZZZ08B
^bg04,file:effect/集中線1
^effect,motion:振動継続
^se02,file:SE314





％v_yat3048
【山吹八千代】
「いいから出てけッッ！！！」
^message,fontsize:36:36
^music01,file:BGM21
^se01,file:SE027





　こうして僕の桜屋敷での生活はあっさりと幕を閉じた。
^sentence,fade:cut
^message,fontsize:24:24
^bg04,file:none
^effect,motion:def





　暗転。
^bg02,file:none
^music01,file:none
^se01,file:none,time:1000
^se02,file:none,time:1000





　喜劇、大蔵遊星の夢。





　今度こそおしまい。





　この番組は大蔵グループの提供でお送りいたしました。
^se01,file:SE155






^message,show:false
^se01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/シャッター縦,show:false,pri:900,rep0:bg/EC01






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,シャッターエンド2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
