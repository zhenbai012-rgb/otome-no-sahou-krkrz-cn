@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"藏头露尾","7月中旬"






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







































































^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲
^bg01,file:bg/BG23a





^music01,file:BGM11





　呼啊。





　从毕业典礼会场回来时已经是深夜了，今天也享受了每天最后的休闲时刻。





　菲利展真有意思啊。





　设计师之路虽然半途而废了，但现在要努力抓住这个机会才是！





　从今夜开始就要鼓足干劲画设计图了，让你们看看我大藏游星最巅峰的设计吧！





　随着心情的放松，活力也逐渐回到了我的体内。





　但这份热情还没来得及释放出来。






^music01,file:none





^sentence,fade:rule:300:wipe_07:$02
^message,show:false
^bg01,file:bg/BG_bl





　我就一不留神在浴池里睡着了。





　一方面是一直以来的疲惫，或许也有到了期末而不自觉松懈了的缘故。





　而正是因为这样的疏忽大意――





^sentence,fade:rule:300:wipe_06:$02
^message,show:false
^bg02,file:ev/ZZZ08A











　我甚至忘了应该用毛巾把自己的身体好好裹住再进去这件事。





亾v_yat3040
亂山吹八千代亃
「啊……？」




亾v_asa1374
亂小仓朝日亃
「啊……」





　为时已晚。当我发觉的时候一切都已经完了。
^music01,file:BGM30




亾v_asa1375
亂小仓朝日亃
「那、那那那个啥这其实……呃」





亾v_yat3041
亂山吹八千代亃
「真没想到……不，应该说居然有这种事情」





亾v_yat3042
亂山吹八千代亃
「这不是个带把的吗」
^music01,file:none





　听到这话我也是一脸的震惊，八千代小姐这次所用的日常词汇即使在我听过的那些里面也属于比较奇葩的类型。





亾v_yat3043
亂山吹八千代亃
「啊啊真是的，果然在最开始的时候就应该不录用你才对……」
^music01,file:BGM22





　八千代小姐说完以后长长地叹出一口气，真是对不起您了。





亾v_yat3044
亂山吹八千代亃
「小仓小姐」




亾v_asa1376
亂小仓朝日亃
「是」





亾v_yat3045
亂山吹八千代亃
「我不会叫警察来，但相对的，请你离开这里」





亾v_yat3046
亂山吹八千代亃
「这绝非出于人情，而是如果此事被公开的话，本家也无法对来此做客的另外三家做出交代」





亾v_yat3047
亂山吹八千代亃
「我会告诉大家，说小仓小姐是因为操劳过度而病倒了，请你今天夜里就收拾好行李离开这里」




亾v_asa1377
亂小仓朝日亃
「是、是。只不过，那个、最后还有什么我能做的事――」
^music01,file:none







^sentence,fade:cut
^message,show:false
^bg02,file:ev/ZZZ08B
^bg04,file:effect/廤拞慄1
^effect,motion:怳摦宲懕
^se02,file:SE314





亾v_yat3048
亂山吹八千代亃
「别说了赶快给我离开！！！」
^message,fontsize:36:36
^music01,file:BGM21
^se01,file:SE027





　就这样，我在樱公馆的生活便惨淡闭幕了。
^sentence,fade:cut
^message,fontsize:24:24
^bg04,file:none
^effect,motion:def





　舞台暗转。
^bg02,file:none
^music01,file:none
^se01,file:none,time:1000
^se02,file:none,time:1000





　喜剧，大藏游星之梦。





　这次到此结束了。





　本节目由大藏集团特约赞助播出。
^se01,file:SE155






^message,show:false
^se01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞乕廲,show:false,pri:900,rep0:bg/EC01






^include,僔儍僢僞乕僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞乕僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
