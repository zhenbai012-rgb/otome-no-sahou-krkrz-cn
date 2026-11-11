@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"当不了偶像","6月上旬"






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






^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^message,show:false
^bg01,file:ev/MIZ04A
^music01,file:BGM11





\end





\cal,AVG_SceneOnSkip=0





































































％v_asa1217
【小仓朝日】
「真是对不起，我果然还是对偶像没有兴趣」





％v_miz3099
【花之宫瑞穗】
「是吗？」





　我虽然有想让瑞穗大人高兴的想法，但是刚刚知道她讨厌撒谎，所以我还是老实回答了。




％v_asa1218
【小仓朝日】
「但是作为从事服装行业的人，我对衣服构造、表现手法，还有颜色的用法很有兴趣」





％v_miz3100
【花之宫瑞穗】
「啊，朝日是从那种角度来看的啊……嗯，那种享受的方式感觉也很有意思呢」




％v_asa1219
【小仓朝日】
「没错。所以，我虽然无法想象自己载歌载舞的场面，但是试着设计那样的服装的想法还是有的。最近做纸样的想法可能也有一点吧？」





％v_miz3101
【花之宫瑞穗】
「嗯，真有朝日风格呢。不过做衣服的话，朝日说不定也有可能去试穿吧？」




％v_asa1220
【小仓朝日】
「说的也是呢……虽然偶像的服装是很特殊的，不过若以此为主题制作服装的话，说不定会有试穿的机会」





％v_miz3102
【花之宫瑞穗】
「那么我期待着那一时刻的到来」





　在那之后瑞穗大人不知道是不是有什么顾虑，总之没有继续聊偶像的话题了。





　取而代之地，她问我了些关于憧憬的恋爱和过去的恋爱经历之类的事，这让我有些为难。因为我两方面都没有经验，所以没法回答。






^message,show:false
^music01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞ー廲,rep0:bg/EC02








^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
