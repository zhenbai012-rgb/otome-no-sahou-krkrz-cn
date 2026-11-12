@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"不会说谎的部落","12月下旬"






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




















































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG07c





^music01,file:BGM11





　我们轮流沐浴后就休息了，由于大家都在身边的缘故，不能一起洗。





％v_miz0893
【花之宫瑞穗】
「……虽然我想帮朝日洗澡……不过，我担心要是被看到的话」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:5_,file4:0_,file5:13





　沐浴之后，瑞穗没有回自己的房间，而是和我待在一起……看来北斗小姐已经默许了。





　不过……她还不知道我和瑞穗已经做过了吧。我想她还没有习惯这种话题，有些担心。




％v_asa2162
【小仓朝日】
「瑞穗，北斗小姐她……那个，知道我的事情吗？」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:4_,file4:0_,file5:20,show:false





％v_miz0894
【花之宫瑞穗】
「没有，要是都说了她绝对会晕倒的。不过，她好像隐约知道一些」
^chara01,file5:10




％v_asa2163
【小仓朝日】
「是、是那样么……居然还能放过我呢」
^chara07,file5:16





％v_miz0895
【花之宫瑞穗】
「那个因为……自从我在本家痛骂了一顿之后，北斗就比起以前更加偏向倾听我说的话了」
^chara01,file4:1_,file5:02




％v_asa2164
【小仓朝日】
「看来真是相当有迫力呢……我也想见识见识呢」
^chara07,file5:00





％v_miz0896
【花之宫瑞穗】
「……别说得像别人的事情。我可是说了要和朝日结婚这种话哦？」
^chara01,file4:2_,file5:12




％v_asa2165
【小仓朝日】
「……嗯。求婚，就等时机到了重新来过吧」
^chara07,file5:00





　我毫不犹豫地回答了。我无法想象没有她在身边的日子……因为她是让我愿意献出一切的那个人。
^chara01,file5:14





％v_miz0897
【花之宫瑞穗】
「……到那时，能够再说一遍吗？我……」
^chara01,file4:0_




％v_asa2166
【小仓朝日】
「嗯。瑞穗你是，[rb,我,私]的偶像……不，[rb,我,僕]的偶像哦」
^chara07,file5:06





％v_miz0898
【花之宫瑞穗】
「……那个呢。我，到必要的时候……并不讨厌称呼朝日为『游星』」
^chara01,file4:1_,file5:12





％v_miz0899
【花之宫瑞穗】
「我爱你……即使是男人的样子，我也会去喜欢。虽然一开始我以为自己了解到了这一点……」
^chara01,file5:10




％v_asa2167
【小仓朝日】
「虽然我打算在毕业后恢复原貌……不过渐渐地，我无法想象自己卸下女装的样子了」
^chara07,file5:05





％v_miz0900
【花之宫瑞穗】
「……仔细想想，就算卸去伪装，脸依然如此……或许把假发取下来也没关系」
^chara01,file4:1_,file5:01





％v_miz0901
【花之宫瑞穗】
「睡觉的时候取下来也没关系哦，不然那样会很麻烦吧」
^chara01,file5:00





　是么……取下来也没关系吗。不过和瑞穗一同休息的时候，已经习惯带着假发了。





％v_miz0902
【花之宫瑞穗】
「……啊。果然不行……在这座公馆里时恢复男儿身……」
^chara01,file4:0_,file5:03





％v_miz0903
【花之宫瑞穗】
「万一弄错了被大家看到的话……大家都会，喜欢上游星的……」
^chara01,file5:13




％v_asa2168
【小仓朝日】
「诶……是、是那样吗？」
^chara07,file5:35





％v_miz0904
【花之宫瑞穗】
「比如说会被凑感激地抱住……啊，我听说了哦。她曾经喜欢过游星的事情」
^chara01,file4:2_,file5:11







^effect,motion:縦揺れ
^se01,file:SE135





　究竟什么时候……对了，刚才大小姐们在入浴来着，一定是那种我不了解的女生会。





％v_miz0905
【花之宫瑞穗】
「露娜也好，尤希也好……而且，还有我家的北斗也好，看起来都很在意朝日的样子」
^chara01,file5:18
^se01,$fadeout,file:none




％v_asa2169
【小仓朝日】
「那、那是……」
^chara07,file5:04





％v_miz0906
【花之宫瑞穗】
「……北斗她呢，有要和被看到裸体的对象结婚的家训哦。难道说，朝日……」
^chara01,file5:19







^message,show:false
^bg01,file:bg/BG07c,time:0,imgfilter:mono
^effect,motion:横揺れ
^se01,file:SE138





^bg01,file:bg/BG07c,time:1500,imgfilter:none





　所以北斗小姐那么动摇啊……如果只是害羞的话，晕倒就太奇怪了呢……这么一说的话。





％v_miz0907
【花之宫瑞穗】
「……朝日？认真听别人说话啊」
^chara01,file4:0_,file5:03
^se01,$fadeout,file:none




％v_asa2170
【小仓朝日】
「啊……唔、嗯。我在听哦？」
^chara07,file5:05





％v_miz0908
【花之宫瑞穗】
「真是的……心不在焉的话，会被抢走的，当我不在你身边的时候」
^chara01,file4:1_





％v_miz0909
【花之宫瑞穗】
「……所以从今天开始，我想隔一天就两个人一起睡呢。反正也可以来我的房间」
^chara01,file5:14




％v_asa2171
【小仓朝日】
「啊、啊哈哈……隔一天吗」





％v_miz0910
【花之宫瑞穗】
「露娜和大家其实都是非常在意的……所以我想，只要还住在这座公馆里，就得遵守一定程度的约定」
^chara01,file4:1_,file5:11





％v_miz0911
【花之宫瑞穗】
「……毕业后能够住在一起的话，到那时再……好吗？」
^chara01,file5:10




％v_asa2172
【小仓朝日】
「……嗯」
^chara07,file5:06





　搞不好的话，还会被露娜大人雇用为版型师……不过无妨，距我们离开樱公馆的日子，还遥不可及呢。














^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,rep0:bg/EC02






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
