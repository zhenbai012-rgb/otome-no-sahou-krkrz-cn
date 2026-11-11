@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"听说柳之濑要破处（小说·电影《听说桐岛要退部》）","9月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG18a","柳ヶ瀬湊"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset






































































^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲,wait:click:2000
^bg01,file:bg/寧愗傝懼傢傝夋柺_09寧





^sentence,fade:cut,wait:click:1500





^sentence,fade:overlap:800
^bg01,file:bg/BG_wh





^bg01,file:bg/BG12a,y:600











　暑假结束，第二学期开始了。
^music01,file:BGM13





　为了十二月的展览会的服装制作虽然有时也会搁浅暂停，进展缓慢，但很平稳。





　我们大多是聚在学校的沙龙里做作业。





　那个特殊的空间，事实上已成了我们独占的领地。





　是一个下课后所有人都很容易聚齐、不用在乎会有局外人、能集中精神，而且环境优雅的地方。





　值得一提的是茶和点心都能随便吃。有时都忘了这是在学校里，有种在自己家的错觉，差不多也会有看见躺在沙发上看着漫画的妹妹的幻觉了。





^sentence,fade:rule:350:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh,y:$centery






　总而言之，今天朝日班放学后也在沙龙聚会着。
^sentence,fade:rule:350:wipe_09:$00
^bg01,file:bg/BG18a,y:$centery
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:2_,file5:01,x:$left
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:00,x:$right





亾v_ufj6429
亂尤希尔亃
「咦？今天少了一个人哎。叫啥来着，那个没有存在感的小人……啊，顺便一提，说小人不是身体方面，而是品格方面的说」
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:02,x:$center





亾v_ufj6430
亂尤希尔亃
「萨莎？那个小人，旷了重要的工作逃到哪里去了的说？」
^chara03,file5:01











亾v_sbj6038
亂萨莎亃
「Yes，my lady。因为看不到全神贯注的露娜大人的身影而感到担心，这样坦率地说不是更快吗？」
^face,file:サーシャ/SBJ_F_1_0_00





　在学校里以「绝对不会不穿女装」为信条的萨莎小姐，最近粗犷地以「在这个空间就让我释放原本的美吧！」为由换上了男装。





亾v_min6276
亂柳之濑凑亃
「露娜的话，说是有一件绝对脱不开身的事务，一脸不爽地回去了哦！」











亾v_ufj6431
亂尤希尔亃
「哎呀，这样啊……这可真的是可喜可贺……那个小人不在，今天作业可以进展更顺利的说啊……吼吼」
^chara03,file5:06





亾v_miz6027
亂花之宫瑞穗亃
「尤希看上去好寂寞……看来是很想露娜一起玩啊。平常总是精神抖擞地开怀大笑，现在变得像倦夏的猫头鹰的哀鸣一般了」
^chara01,file5:03




亾v_asa4411
亂小仓朝日亃
「露娜大人也是这样啊，表情不爽的理由，大概有30%是想和尤希尔大人一起玩吧」
^face,file:朝日/ASA_F_1_0_04











亾v_ufj6432
亂尤希尔亃
「好了，大家，今天要麻利地干活了——趁着严厉的人不在喘口气的说啊（注：鬼のいぬ間に洗濯，多用于严厉上司不在时候可以放松休息的说辞）」
^chara03,file5:00











亾v_min6277
亂柳之濑凑亃
「尤希居然没有用错俗语！」
^chara02,file4:1_,file5:07
^se01,file:SE137




亾v_asa4412
亂小仓朝日亃
「对她而言，刺激是就是如此之大吧。尤希尔大人，太可怜了……」
^face,file:朝日/ASA_F_1_0_04





亾v_sbj6039
亂萨莎亃
「今天，我家的公主买了新的轻便女鞋」
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none
^chara04,file0:サーシャ/,file1:SBJ_,file2:S_,file3:1_,file4:0_,file5:00





亾v_sbj6040
亂萨莎亃
「把它给露娜大人看了之后追问再三，被骂了十句之后，带着一句赞美高兴地回去，她如此期待着」





　露娜大人赞扬的话语，就像潘多拉盒子里的希望一样，数量稀少啊……





亾v_miz6028
亂花之宫瑞穗亃
「尤希？打起精神来，没事吧？」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:2_,file5:05,x:$left
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:03,x:$right
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:00,x:$center
^chara04,file0:none











亾v_ufj6433
亂尤希尔亃
「诶？嗯嗯……当然美（没）事美（没）事的说啊……」
^chara03,file5:04





亾v_sbj6041
亂萨莎亃
「病入膏肓啊……我第一次见在公众面前说这么轻薄的冷笑话的奇人，太不正常了」
^face,file:サーシャ/SBJ_F_1_0_06




亾v_asa4413
亂小仓朝日亃
「今天本想着露娜大人不在，让尤希尔大人担任阵地指挥的任务的……」
^face,file:朝日/ASA_F_1_0_04





亾v_ufj6434
亂尤希尔亃
「诶？但这不好的吧。这个，在她不在的时候偷跑……」
^chara03,file5:03





亾v_miz6029
亂花之宫瑞穗亃
「确实不行」
^chara01,file5:06




亾v_asa4414
亂小仓朝日亃
「看来是不行」
^face,file:朝日/ASA_F_1_0_05





　没办法，今天就解散吧。
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none





亾v_min6278
亂柳之濑凑亃
「朝日，现在就和我约会吧？」
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:2_,file5:04




亾v_asa4415
亂小仓朝日亃
「诶……约、约会吗？」
^face,file:朝日/ASA_F_1_0_16






^message,show:false
^chara04,file0:none






^sentence,fade:anime:$timeshutter:傾僯儊乕僔儑儞/僔儍僢僞乕拫_廲
^bg01,file:bg/BG27a






　中途被凑强行拉着去逛了逛咖啡店和商店。
^music01,file:BGM51





亾v_min6279
亂柳之濑凑亃
「都是女孩子，可以吗？」
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:1_,file5:10





　凑进一步拉紧了我的手，恋人的牵法。
^chara04,file2:M_




亾v_asa4416
亂小仓朝日亃
「稍、稍等，凑……」
^face,file:朝日/ASA_F_1_0_15





　小声地喊着青梅竹马的名字。




亾v_asa4417
亂小仓朝日亃
「怎么了，今天有点怪……」
^face,file:朝日/ASA_F_1_0_04





亾v_min6280
亂柳之濑凑亃
「我还肩负着攻略小游的使命啊」
^chara04,file5:04





　凑大胆地说出了这句话。





　我有些抑制不住自己小鹿乱撞的心跳声。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara04,file0:none






^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG01c
^music01,file:none






　回到樱公馆，收到了凑发来的很多短信。
^music01,file:BGM11





　而逐一回复的我，可能也是乐此不疲吧。

^sentence,fade:rule:350:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh










^sentence,fade:rule:350:wipe_09:$00
^bg01,file:bg/BG07c






　至今为止都不知道的这种甜蜜的感情。





　总觉得像恋人一样啊。





　如果这就是交往的话，毋庸置疑，我已被她的魅力迷住了。







^se01,file:SE227





亾v_lun6477
亂樱小路露娜亃
「朝日，我进来了」
^face,file:ルナ/LUN_F_3_0_00





　露娜大人来到了我的房间。
^se01,file:SE234





亾v_lun6478
亂樱小路露娜亃
「单刀直入问你吧，凑难道最近很兴奋吗？」
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:01




亾v_asa4418
亂小仓朝日亃
「诶？」
^face,file:朝日/ASA_F_5_0_00





亾v_lun6479
亂樱小路露娜亃
「最近班上的人都拦住我问了这样的问题」
^chara04,file4:0_,file5:02





亾v_lun6480
亂樱小路露娜亃
「太嚣张什么的，虽然没说这么明显的话，但确实是用这种口气来问的」





亾v_lun6481
亂樱小路露娜亃
「虽然我平时就不怎么在意闲言碎语……但是有点不爽」
^chara04,file5:08




亾v_asa4419
亂小仓朝日亃
「您多虑了……我觉得」
^face,file:朝日/ASA_F_5_0_04





亾v_lun6482
亂樱小路露娜亃
「总之你千万注意一下」
^chara04,file4:2_,file5:05





　露娜大人说完就离开了。
^chara04,file0:none





　凑，还有我，是陷入恋爱的泥潭里了吗。




^sentence,fade:cut
^message,show:false
^bg04,$base_bg,file:motion/僔儍僢僞乕廲,show:false,pri:900,rep0:bg/EC02
^music01,file:none






^include,僔儍僢僞乕僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞乕僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
