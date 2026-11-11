@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"アイドらない","６月上旬"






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





































































％v_asa1217
【小倉朝日】
「申し訳ありません、やはりアイドルに興味はありません」





％v_miz3099
【花之宮瑞穂】
「そう？」





　瑞穂様を喜ばせてあげたい気持ちはあるけど、彼女から嘘が嫌いだと聞いたばかり。だから正直に答えた。




％v_asa1218
【小倉朝日】
「でも服飾に携わる人間として、衣装の構造や見せ方、色の使い方には興味があります」





％v_miz3100
【花之宮瑞穂】
「あ、朝日はその角度から見ちゃうんだ……うん、そういう楽しみ方も面白いかもね」




％v_asa1219
【小倉朝日】
「はい。ですから、自分が歌ったり踊ったりする場面は想像できませんが、衣装のデザインをしてみたいという気持ちはあります。最近はパターンも？」





％v_miz3101
【花之宮瑞穂】
「うん、朝日らしい。だけどもし衣装を作ることになったら、朝日が試着することもあるかもね？」




％v_asa1220
【小倉朝日】
「そうですね……アイドルの衣装なんて特殊だとは思いますが、たとえばテーマとしてそういうものを作ることになれば、試着する機会はあるかもしれません」





％v_miz3102
【花之宮瑞穂】
「じゃあその時を楽しみにしてる」





　それ以降は思うところがあったのか、瑞穂様はアイドルの話を続けなかった。





　代わりに憧れの恋愛や過去の恋話を聞かれて困ったりした。両方とも経験がないから答えようがない。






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
