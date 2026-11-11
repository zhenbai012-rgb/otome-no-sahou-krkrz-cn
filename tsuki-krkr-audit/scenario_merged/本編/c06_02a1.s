@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"アイドる","６月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07d","花之宮瑞穂"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then





^include,allset






^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^message,show:false
^bg01,file:ev/MIZ04A
^music01,file:BGM11





\end





\cal,AVG_SceneOnSkip=0











































































％v_asa1212
【小倉朝日】
「興味はあります」





％v_miz3091
【花之宮瑞穂】
「本当？」




％v_asa1213
【小倉朝日】
「ですが、私の立場は使用人ですし、何より服飾の世界で成功したいという夢がありますから、その道を目指そうとは思いません」





　瑞穂様の好みを否定せず、自分の立場を根拠にして現実的な回答。これが一番角の立たない答え方だと思う。





％v_miz3092
【花之宮瑞穂】
「それじゃああいう衣装を着てみたいとは思うってことでいい？」





　あっ。





　読み間違えた。ここでもしＹｅｓに準ずる回答をしたら、それがいつになるかはわからないけど、アイドルの衣装とやらを着せられてしまう未来が見える。





　でもここで否定すると、ちぐはぐを嫌う瑞穂様の心を傷付けかねない。首を僅かに縦方向へ振りつつ、はい着てみたいですと返事をした。





％v_miz3093
【花之宮瑞穂】
「わあ、きっと……ううん絶対似合う。チェックの衣装もかわいいし、ドレスっぽいのも似合いそう。どんな衣装なら朝日が喜んでくれるか、楽しみ」





　もう着ることが決定してる！
^se01,file:SE811





％v_miz3094
【花之宮瑞穂】
「制服デザインの衣装もいいし、水着も似合いそう。朝日もその気でいてくれて良かった」





　制服と水着は衣装というより、ただのコスプレだと思います……。





　ちょっと困ったことになったかも？　と思っていたら、瑞穂様は僕が黙っていることに気付いたのか、はしゃいでいた声を一時停止した。





％v_miz3095
【花之宮瑞穂】
「あ」





％v_miz3096
【花之宮瑞穂】
「ご、ごめんなさい。一人で盛りあがるなんて……私の悪い癖です」
^bg01,file:ev/MIZ04C





　僕は笑顔を崩してなかったとは思うけど、瑞穂様は怒ってるとでも捉えてしまったのか敬語で謝りはじめた。





％v_miz3097
【花之宮瑞穂】
「朝日の気持ちも考えずに……申し訳ありません」




％v_asa1214
【小倉朝日】
「あっ、いえ！　謝る必要なんてありません。え、ええと、私いま、つまらなそうな顔に見えました？　そんなことないんですよ？　えいこの紛らわしい顔め！」






^se01,file:SE001,loop:2




％v_asa1215
【小倉朝日】
「瑞穂様を不安にさせたのはこの顔か！　この顔か！」





％v_miz3098
【花之宮瑞穂】
「ああそんな、せっかくの綺麗な顔を叩かなくても。でも少し面白かったかも。くすっ」




％v_asa1216
【小倉朝日】
「本当ですか？　よかった」





　でもそれきり、瑞穂様がアイドルの衣装の話の続きをしてくれることはなかった。





　不安そうな表情だったけど、なにを思ったんだろう？
^se01,file:none





　だけど理由を聞けるはずもなく、瑞穂様の笑顔を取り戻すために、できるだけ明るい方向へ話題はシフトしていった。












^message,show:false
^music01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/シャッター縦,rep0:bg/EC02







^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
