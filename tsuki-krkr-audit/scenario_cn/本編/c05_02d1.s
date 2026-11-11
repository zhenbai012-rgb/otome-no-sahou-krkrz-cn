@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"请使唤我吧","5月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG04c","嶗彫楬ルナ乛柳ヶ瀬湊乛ユルシュール乛花之宮瑞穂"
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
^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲:$4,wait:click:300,pri:990,bgcolor:$000000,autowait:true











\end





\cal,AVG_SceneOnSkip=0




































































亾v_asa0996
亂小仓朝日亃
「要是真有五月病的话，就会影响明天的课程了，所以今天就请让我先听听凑大人要说什么吧」
^face,file:朝日/ASA_F_5_0_03

^sentence,fade:cut
^chara04,file5:04



亾v_min0721
亂柳之濑凑亃
「太好了」
^chara04,motion:桴偔,speed:200








亾v_ufj0438
亂尤希尔亃
「如果对话很快就结束的话，再到我的房间来一下也可以」
^chara03,file5:04






亾v_miz0219
亂花之宫瑞穗亃
「那之后如果能来我房间和我通宵聊天的话，感觉应该会很开心的」
^chara05,file5:04





亾v_lun0680
亂樱小路露娜亃
「不要白白浪费朝日的时间」
^chara01,file5:05




　三个人好像之后还想在这里闲聊，我和凑便先离开了。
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




亾v_asa0997
亂小仓朝日亃
「仔细想想，没有人台和粗纺棉布的话，就没办法教立体剪裁了啊」
^chara07,file5:02





亾v_min0722
亂柳之濑凑亃
「啊哈哈，嘛，那就没有办法了」
^chara01,file5:03





　人台放在了客厅里，粗纺棉布在我房间里或布料房中有。




亾v_asa0998
亂小仓朝日亃
「我去取一下」
^chara07,file5:01





亾v_min0723
亂柳之濑凑亃
「啊，稍等一下，既然没有教材，今天就没有办法了。嗯，随便说说话吧」
^chara01,file5:00




亾v_asa0999
亂小仓朝日亃
「诶？不是想学立体剪裁吗？」
^chara07,file5:16





亾v_min0724
亂柳之濑凑亃
「嗯，虽然那个也很想拜托你，不过我偶尔也想要点那种，只属于两人的闲聊时间之类的？」
^chara01,file4:2_,file5:04




亾v_asa1000
亂小仓朝日亃
「五月病呢……」
^chara07,file5:04





亾v_min0725
亂柳之濑凑亃
「治好了。嘛嘛，好啦，坐在这吧」
^chara01,file5:01




　凑慌张地寻找着靠垫，我同样慌张地阻止了凑。
^chara01,file0:none

^sentence,fade:cut
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:2_,file5:01

亾v_asa1001
亂小仓朝日亃
「好、好了，凑可是客人，我自己来找吧」
^chara01,motion:傉傞傉傞,speed:200
^chara07,file5:16




亾v_min0726
亂柳之濑凑亃
「为什么？我自己房间里的东西在哪里，当然是我自己最清楚了。话说小游你才是客人吧，真是的快坐下」
^chara01,file5:05




亾v_asa1002
亂小仓朝日亃
「但是，我可是露娜大人的佣人，凑是——」
^chara07,file5:04




^sentence,fade:cut
^chara01,file4:0_
^se01,file:SE108





亾v_min0727
亂柳之濑凑亃
「嘿！」
^chara01,motion:桴偔,speed:200





　被凑用手指指着了，身高有10cm的差距，说是眼前倒不如说是鼻尖。




亾v_min0728
亂柳之濑凑亃
「在客厅的时候就很在意了，小游当露娜的佣人时那是在演戏吧？」
^chara01,file4:1_




亾v_asa1003
亂小仓朝日亃
「诶？」
^chara07,file5:01





亾v_min0729
亂柳之濑凑亃
「像是说为了露娜的纸样而努力啦，听到露娜说会雇用你一辈子感觉很高兴啦之类的表现……现在也是，有必要在我面前继续演佣人吗？」
^chara01,file4:1_,file5:03




亾v_min0730
亂柳之濑凑亃
「虽然我也觉得不太可能。但小游，你应该不会真的认为自己是佣人了吧？」
^chara01,file5:05
^se01,file:none




　呃……
^se01,file:SE134A





亾v_min0731
亂柳之濑凑亃
「小游是大藏家的人，不是樱小路家的佣人哦？」
^chara01,file5:03





　虽然没有那样的想法，不过在凑看来居然是那样，真让我吃惊……咦？但是仔细想想的话，我刚刚是因为得到了露娜大人的期待而在高兴吧？





　不、不，不是的！被期待而感到高兴，只是因为自己找到了新的可能性而已，不可能是身心都变成佣人了。




亾v_asa1004
亂小仓朝日亃
「不是的啊，只是因为自己纸样方面的技术得到了表扬才高兴的。在凑面前像佣人一样的言行，该说是演技的延长吧，只是不小心演过头了」
^chara07,file5:04





亾v_min0732
亂柳之濑凑亃
「嗯？」
^chara01,file5:05




　被凑目不转睛地盯着，心想不能避开眼睛，所以正面迎上了她的目光。
^se01,file:none





亾v_min0733
亂柳之濑凑亃
「嘛，小游明白的话，这就算了！」
^chara01,file4:0_,file5:04






^chara01,show:false





　互相对视了数秒后，凑很快相信了我。又重新开始找靠垫。





　但真要说的话，无法释然的是我。不能有作为佣人的想法，明明到现在为止已经否定过很多次了。





　被露娜大人认可的时候，真的很高兴。但这只是因为我找到了自己的归宿，应该不是因为被露娜大人使唤而感到高兴。





　没错，我不要紧的。我是大藏游星，不是小仓朝日。






^chara01,file4:0_,show:true





亾v_min0734
亂柳之濑凑亃
「小游，给你靠垫」




亾v_asa1005
亂小仓朝日亃
「啊，非常感谢」
^chara07,file5:08

^chara01,motion:桴偔,file2:M_,file5:05
^se01,file:SE108



亾v_min0735
亂柳之濑凑亃
「还用敬语——！」




亾v_asa1006
亂小仓朝日亃
「不是啊！刚刚真的只是一不小心啦！」
^chara07,file5:10




　必、必须要注意了啊……
^se01,file:none





^message,show:false






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞乕廲,show:false,pri:900,rep0:bg/EC02






^include,僔儍僢僞乕僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞乕僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
