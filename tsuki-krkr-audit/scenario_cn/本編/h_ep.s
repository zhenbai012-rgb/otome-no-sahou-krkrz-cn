@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"未来的第一歩","尾声"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG12a","花之宮瑞穂乛嶗彫楬ルナ乛ユルシュール乛柳ヶ瀬湊乛山吹八千代"
\if,ResultBtnInt[0]==1\then
	
	\scp,sys	\lk,0
	\sub,@@!Avg_Create





	^sentence,wait:click:2000





	\sub,@@!Avg_Free





	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end

^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲,wait:click:1500










\end











^include,allset







^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲

















































^bg01,file:bg/BG_wh





^bg01,file:bg/BG12a
^music01,file:BGM90





　——接着时光流逝……学校迎来了第二年的春天。







^message,show:false
^bg01,file:bg/BG_bl





　说到我和瑞穗怎么样了……我们参加了菲利亚学院的春季时装展。





　在上一次的菲利展中评判的、只在冬季举办的时装展，在春季也要举办了。学生们虽然在一片哀嚎中准备着，但每天都过得十分充实。





　在菲利展舞台的后台上，我等着瑞穗准备完毕。虽然已经换好了衣服，但她对于一个人出场这件事情太过于在意了。





^sentence,wait:click:1000
^message,show:false
^bg01,file:bg/BG_bl





亾v_lun5306
亂樱小路露娜亃
「真是的……真的可以吗。其他的女孩子都换了衣服……」
^chara01,$faceonly_on,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:08,show:false
^chara02,$faceonly_on,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:0_,file5:00,show:false
^chara06,$faceonly_on,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:00,show:false
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:00,show:false





亾v_ufj4392
亂尤希尔亃
「你们就不要再说这些严肃的了，朝日会用自己的方式坚持到毕业的说」
^chara02,file5:08




亾v_asa2350
亂小仓朝日亃
「那得看哥哥大人今后是怎样打算的了……不过现在没什么大事」





亾v_yat3218
亂山吹八千代亃
「说到底，他只是史丹利的代理人。连史丹利都认同了朝日，他也不会再说些什么了吧」





　对于作为版型师的我的评价，那是菲利亚女子学院的最高荣誉。





　当然，虽然花朵的设计没能被认同，我还得继续努力学习。要和瑞穗大人一起做衣服，平凡的我也必须用自己的方式多多磨练自己的审美才是。





亾v_min3485
亂柳之濑凑亃
「啊……瑞穗，好像准备完毕了。朝日，你去看看吧？」
^chara03,$faceonly_on,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:00,show:false





　就在瑞穗从等候室里出来的时候，凑告诉了我。我走向了在舞台下等候出场的瑞穗。





^message,show:false
^bg04,file:bg/BG_wh






^bg04,file:ev/MIZ13A





　在春季时装展上，瑞穗出乎意料地设计了洋装礼服……服装设计师就是要能够根据场面，面对怎样的新闻都能给予回应。





亾v_miz3624
亂花之宫瑞穗亃
「……我还以为，这次终于能让朝日出场了呢。准备时间不够真遗憾啊」
^face,show:false





　希望我来穿这件礼服…… 虽然瑞穗是这么想的。但我还是希望由瑞穗来穿，因为都是按照她的尺寸做的。




亾v_asa2351
亂小仓朝日亃
「这件礼服，我只想在我们独处的时候穿。因为这实在不能被大家看见」





亾v_miz3625
亂花之宫瑞穗亃
「明明就没有那回事……因为这件礼服，本来就是为了你而设计的」




亾v_asa2352
亂小仓朝日亃
「但是，也是为了瑞穗而做出来的……要是我穿的话，胸部就多余了哦」





亾v_miz3626
亂花之宫瑞穗亃
「真是的……自己摆出那副模样。朝日坏心眼」





　瑞穗边说边笑了起来……我也是。如今不管说什么，都抑制不住心中的喜悦。






^se01,file:SE_攺庤_儂乕儖01,loop:true





　就在这时，我听见了从会场方向传来的掌声……在上次菲利展获得的最高评价，会场中回荡着关于瑞穗的介绍之词。




亾v_asa2353
亂小仓朝日亃
「终于要开始了呢……好好享受一番吧」





亾v_miz3627
亂花之宫瑞穗亃
「嗯。朝日也要看着，之后有什么想到的地方要告诉我」
^se01,vol:50,time:1000






^bg04,file:ev/MIZ13B





　瑞穗灿烂的笑容刺痛着我的双眼。她在这之后，也会以服装……与模特的这份完美，在这条闪耀的道路上一直走下去吧。





　并且，在到达的尽头之处，一定是我们不曾知晓的光景。





　我向着掌声雷鸣的会场……向着等待她出现的那群人，道出了送别的话。




亾v_asa2354
亂小仓朝日亃
「一路走好，瑞穗」





亾v_miz3628
亂花之宫瑞穗亃
「嗯。我去了！」







^bg04,file:bg/BG_wh



















^include,last1





^include,last2





^checkpoint,1






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
