@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"身边的温暖","12月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07d","花之宮瑞穂"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\cal,ResultStr[0]=ResultStr[0] + "_skip" 
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset

























































^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲
^bg01,file:bg/BG30h





　那天晚上，我们几乎在大家的公认下，两人在同张床上睡下了。





^bg01,file:bg/BG_wh






^bg01,file:bg/BG07d





　到了夜晚更冷了，不过两人在一起的话这点冷算不了什么。近在咫尺的瑞穗身上，散发着好闻的香味。





^bg04,file:bg/BG_wh






^bg04,file:ev/MIZ04A
^music01,file:BGM40





亾v_miz3615
亂花之宫瑞穗亃
「……呵呵」




亾v_asa2344
亂小仓朝日亃
「怎么了？   瑞穗……看起来很高兴呢」





亾v_miz3616
亂花之宫瑞穗亃
「我想起了第一次和朝日一起睡的时候。觉得真让人怀念呢」





亾v_miz3617
亂花之宫瑞穗亃
「……今后也，能一直和朝日在一起呢」




亾v_asa2345
亂小仓朝日亃
「嗯……我再也，不会背叛你了。我和你约定」





亾v_miz3618
亂花之宫瑞穗亃
「真的吗？    那……再，拉钩钩」




亾v_asa2346
亂小仓朝日亃
「……如果我说谎的话，那就离开瑞穗家……是这么预定的吧。结果变成真的了」






^bg04,file:ev/MIZ04B





亾v_miz3619
亂花之宫瑞穗亃
「的确有那么一回事呢……不过那时候我是在开玩笑啦」





亾v_miz3620
亂花之宫瑞穗亃
「富含感情的话语，或许会成为现实。朝日所说的全部，也会变成现实吧？」





　梦境不会降临在现实中。也曾放弃过无法实现的事情。





　……但是，如今的我可以肯定地说那是错的。梦想一直都存在于那遥远的彼方，寻找去往那里的道路，这就是所谓的生存。




亾v_asa2347
亂小仓朝日亃
「我的梦想……曾经是成为一名设计师。不过现在，有了些许的改变」




亾v_asa2348
亂小仓朝日亃
「……从今往后在不断闪耀的瑞穗身边，一直守护着你。你的梦想，也是我的梦想」




亾v_miz3621
亂花之宫瑞穗亃
「……谢谢你，朝日。另外……游星」
^bg04,file:ev/MIZ04A





　瑞穗羞涩地说着。游星么……果然还是会开心啊，能够作为男生被认可这件事情。






^bg04,file:ev/MIZ04D





亾v_miz3622
亂花之宫瑞穗亃
「……我……也喜欢朝日的设计哦。能让人感到温暖……」





亾v_miz3623
亂花之宫瑞穗亃
「……呼……呼……」




亾v_asa2349
亂小仓朝日亃
「……谢谢」





　在快要睡着之前，瑞穗所说的那些话，让我有了全新的目标。并且，也成为了不可动摇的誓言。





　我想把和瑞穗共同的设计制成衣服。并且，让她穿上。





　如果花之宫家和大藏家要联姻的话……不，在那之前还有很多需要渡过的难关。





　只要和她在一起，我就不会迷茫。我想一直守护她……那么，便就能获得幸福。





　「能来到这个世界我很幸福」。嗯，和母亲大人说出这般话的时候，我在心里开心的笑了。





　如今的我，能够挺起胸膛地对那时候的我说。





　会有痛苦，会有悲伤……不过你将会和重要的人相遇，一生幸福美满下去。


















^include,longend






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
