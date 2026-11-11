@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"两条路","10月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07b","花之宮瑞穂乛嶗彫楬ルナ乛悪懞北斗"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset



















































^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲
^bg01,file:bg/BG07b





　今天我不用去厨房，准备去露娜大人的房间候着。于是我换好衣服就出了房间。





^sentence,fade:rule:500:僽儔僀儞僪_墶:$00
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:僽儔僀儞僪_墶:$00
^bg01,file:bg/BG04b





　我向楼梯走去准备上楼，经过客厅时，听见了说话声。

















亾v_miz0638
亂花之宫瑞穗亃
「谢谢……」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:2_,file4:0_,file5:03,show:false
^music01,file:BGM30





　瑞穗在门口和其他的女仆们说着话……怎么了。






^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG03b





　等说话的女仆走远后，我走近站在那里一动不动的瑞穗。




亾v_asa1894
亂小仓朝日亃
「……怎么了，瑞穗」
^chara01,show:true
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:01,show:false





亾v_miz0639
亂花之宫瑞穗亃
「……朝日」
^chara01,file5:07





　在瑞穗的手中有封信。看样子是从本家那寄过来的……印着花之宫的家纹。





亾v_miz0640
亂花之宫瑞穗亃
「没……抱歉，没什么」
^chara01,file4:2_,file5:06





　瑞穗说完就走开了，但是在上楼梯前停了下来。
^chara01,show:false





亾v_miz0641
亂花之宫瑞穗亃
「……不好，突然这么客气。说过是挚友的……」
^chara01,file4:1_,show:true




亾v_asa1895
亂小仓朝日亃
「我……要是瑞穗不想说的话，就不勉强你了。但是，如果可以的话……」
^chara01,file4:2_,file5:03
^chara07,file5:04





　希望你说给我听。在这么说之前，瑞穗无力地笑了。
^chara01,file5:00





^sentence,fade:anime:300:傾僯儊乕僔儑儞/僋儕僢僩
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false







^sentence,fade:anime:300:傾僯儊乕僔儑儞/僋儕僢僩
^bg01,file:bg/BG02g
^se01,file:SE_晽偲梩嶤傟





　因为瑞穗想在外面说，我便跟着她走到了外面。





　有好一会儿，瑞穗一言不发地看着花。似乎是要在说话之前，让自己激动的心情平静下来。





　别急，心平气和地等待平静下来……之后瑞随转了过来，终于说道。





亾v_miz0642
亂花之宫瑞穗亃
「……我家呢，本来是和服店。追溯历史的话，差不多是江户时代就起家了哦」
^chara01,file4:0_,file5:01,show:true
^se01,$fadeout_long,file:none




亾v_asa1896
亂小仓朝日亃
「……花之宫家，不是侍奉朝廷的贵族吗？」





亾v_miz0643
亂花之宫瑞穗亃
「啊，那是本家。我们的祖上和花之宫家定下亲事……我们家，也就成为了花之宫的分家」
^chara01,file5:06





亾v_miz0644
亂花之宫瑞穗亃
「我的祖上，过去是一户在堺市无人不知的大商人。有了钱以后，人就会开始追求名誉，这在哪个时代都一样……也就是无法轻易得到的『血统』」
^chara01,file4:1_,file5:01





亾v_miz0645
亂花之宫瑞穗亃
「我们家是分家，在结婚后就把一家之长的位子让给了本家的人。而那个人，以前是日本传统舞蹈的掌门人」





亾v_miz0646
亂花之宫瑞穗亃
「于是在我家，代代都会继承舞蹈掌门人之位。虽然最开始是由男性继承，但后来没了男性的继承人，只能让女性继承……」
^chara01,file5:06





　……瑞穗是花之宫分家的出身，家里还是日本传统舞蹈的掌门人身份。





　那和她看起来有些消沉有什么关联吗……这么想着，我想到了一件事。





　既然要由女性继承掌门人……那瑞穗应该是继承人。
^chara01,file4:0_,file5:01




亾v_asa1897
亂小仓朝日亃
「……瑞穗，要继承掌门人吗？」





亾v_miz0647
亂花之宫瑞穗亃
「……不。因为，我并不拥有继承掌门人最重要的资格」
^chara01,file5:00





　我犹豫着是否该询问那是什么。又隐隐约约地想到了些什么……更加无法忍受了。
^chara01,file5:03





亾v_miz0648
亂花之宫瑞穗亃
「似乎掌门人的血统断绝过……之后的继承人，需要有继承了血统的资质」
^chara01,file5:06





亾v_miz0649
亂花之宫瑞穗亃
「我也因为那个原因才强制地接受了婚约。不过，我绝对无法那样接受男人……」
^chara01,file5:05





亾v_miz0650
亂花之宫瑞穗亃
「……打我懂事的时候就在练习日本舞蹈。但是要我为了继承掌门人而决定结婚的话，我没办法把自己的一切都奉献出来」
^chara01,file5:06





　瑞穗有些寂寥地笑着。而我对于那笑容中所包含的感情，察觉到了些许。
^chara01,file4:1_,file5:00





　一次都没有说过练习舞蹈的事情……是因为她放弃了继承人的身份吗。而那则成为了如今在她心中还占有很大地位的存在的证据……





亾v_miz0651
亂花之宫瑞穗亃
「但是……就算远离了日本舞蹈，我果然还是喜欢艺事」
^chara01,file5:01





亾v_miz0652
亂花之宫瑞穗亃
「和自己演起来一样，我也喜欢看。看到站在舞台上的偶像，心情就很愉快」
^chara01,file5:04





亾v_miz0653
亂花之宫瑞穗亃
「在那期间我就想到了，我家和服装的关系很大，那么就学习服装制作……想要做出让偶像穿的服装」
^chara01,file4:2_





　如此想着便开始学习服装制作……她参加了『和服制作大赛』并获了奖。就是这样吧。
^chara01,file5:00




亾v_asa1898
亂小仓朝日亃
「所以，要以和服来做成偶像的服装啊……」
^chara07,file5:00





亾v_miz0654
亂花之宫瑞穗亃
「……一开始并不是那样打算的。因为家里的规定，才只能用和服参加比赛啊」
^chara01,file5:03





亾v_miz0655
亂花之宫瑞穗亃
「我……或许那个时候，只是在顶嘴吧。反抗着什么都在束缚我的家，他们大吃一惊」





亾v_miz0656
亂花之宫瑞穗亃
「我并不知道那算不算成功……但获奖的时候，我很高兴。我也可以做自己喜欢的事情，如此想着」
^chara01,file5:00





　看着这样说话的瑞穗，我单纯地觉得她非常了不起。我就是那样才无法走出自己的道路啊。
^chara01,file4:0_,file5:10




亾v_asa1899
亂小仓朝日亃
「……日本舞蹈，现在你怎么想？」
^chara07,file5:01





亾v_miz0657
亂花之宫瑞穗亃
「……因为我不会继承，所以由堂妹来继承。这封信肯定是……」
^chara01,file5:06





　瑞穗边说边拆开了信封想确认下。是她所想的内容吗，那阴沉的表情一眼就能看出来。





亾v_miz0658
亂花之宫瑞穗亃
「光说不继承……就消沉起来。我还不够成熟呢……」
^chara01,file4:1_




亾v_asa1900
亂小仓朝日亃
「……没那回事哦。我才……」
^chara07,file5:12





　明明曾经放弃过，明明被哥哥大人用汤勺砸过……而我，还是没能舍弃梦想。





　瑞穗走近我。接着张开双臂，从正面抱住了我。
^chara01,file2:M_,file4:0_,file5:13





亾v_miz0659
亂花之宫瑞穗亃
「……再待在我身边一会。朝日……」
^chara01,file4:2_,file5:16




亾v_asa1901
亂小仓朝日亃
「……没关系。我会一直等到你冷静下来」
^chara07,file5:00





　在香甜的芬芳中，触碰女性柔软的身体……我只有现在无法冷静下来。
^chara01,show:false





　瑞穗喜欢上偶像的原因……对服装感兴趣的原因。那些都掩藏在她至今没有说出的那些话里。





　每知道一个秘密……我便感觉，更接近她的内心一点。





　同时，生长在内心中的刺，也更加疼痛。





　……瑞穗之所以会放弃日本舞蹈，都是由于对男性的不信任。所以当我听到这些后，还得继续欺骗下去吗……






^sentence,fade:rule:300:wipe_06:$00
^message,show:false
^bg01,file:bg/BG30g





　总有一天，那样的日子会到来……我，会无法待在瑞穗的身边。





　再也没有烦恼过我是『大藏游星』的事……我把它当成理所当然的事并为之高兴。





　为了梦想而捏造出来的虚假身份『小仓朝日』，则开始拥有了实体。当它消失的时候，我自身也会消失。







^message,show:false
^bg01,file:bg/BG_bl,time:1000
^music01,file:none







^bg01,file:bg/BG01m






^sentence,wait:click:1000












^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG08c
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:5_,file4:0_,file5:01





　入夜后，我向露娜大人报告了学校发生的事。我们正在被人监视动向……之类的，感觉很危险。
^music01,file:BGM01





亾v_lun1027
亂樱小路露娜亃
「……原来如此。设计图对设计师来说就是财产。我也被别人盯上了吗，也不得不这样考虑啊」
^chara02,file5:00




亾v_asa1902
亂小仓朝日亃
「是的。要严防死守，杜绝泄露」
^chara07,file5:01





亾v_lun1028
亂樱小路露娜亃
「你如此断言，那么有自信？大藏的女仆真是优秀呢……居然会说出用自己的身体保护数据这种话」
^chara02,file5:03





　身为男生的我，有能够自保的能力。但是，如今的我没有留给别人那种印象吧。





　而且，也被非常严格地教育过要如何保密。若是泄密了，作为大藏家一员的我就没有履行好职责。




亾v_asa1903
亂小仓朝日亃
「……只是，要是说，让人不安的事情」
^chara07,file5:04





亾v_lun1029
亂樱小路露娜亃
「菲利展的服装，需要提前提交进行审查……吗」
^chara02,file5:08





　对……虽然我相信学校的人，但还是对一件事感到不安。





^message,show:false
^bg01,file:bg/BG_wh
^chara02,show:false














^sentence,fade:rule:500:儌僓僀僋:$00
^bg01,file:bg/BG13a,imgfilter:sepia
^bg04,$base_bg,file:effect/崟懷,show:true,pri:900
^chara06,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:00,imgfilter:sepia





　露娜大人通过Quartz奖的第一次选拔时，哥哥大人很快便赶了过来。





　哥哥大人会借由获得Quartz最优秀奖这件事，让她走上知名时尚设计师这条路。





　也就是说，哥哥大人本人才是最理解Quartz奖价值的人。这才对露娜大人可能获奖的服装价值，进行了高度评价……





^message,show:false
^bg01,file:bg/BG_wh
^chara06,show:false







^sentence,fade:rule:500:儌僓僀僋:$00
^bg01,file:bg/BG08c,imgfilter:none
^bg04,show:false






^chara02,file5:01,show:true





亾v_lun1030
亂樱小路露娜亃
「……嘛，参加菲利展和Quartz奖的衣服也不一样。万一被盗用的话，也没什么意义」




亾v_asa1904
亂小仓朝日亃
「不……以菲利展为目的而设计的东西，估计会有很多吧。和以Quartz奖为目的而设计的一样吗，我觉得有所不同」
^chara07,file5:01





亾v_lun1031
亂樱小路露娜亃
「唔……是吗。你撇除私情客观考虑的话……也就是说，菲利展和Quartz奖，是在同一条线上的吗……」
^chara02,file5:00





　不过，要是被哥哥大人知道了我的事情的话……他一定会摧毁我的。





　露娜大人，还有瑞穗大人的设计，我们的菲利展一帆风顺……这种事情，我想他绝不会袖手旁观的。





　对于一度受挫的我，哥哥大人是如何看待的呢。那些都在开学典礼的谈话中了解得很清楚了。




亾v_asa1905
亂小仓朝日亃
「……不过，这全部都是推测。只是在我进行作业的时候，不知道被谁在窥视着」
^chara07,file5:04





亾v_lun1032
亂樱小路露娜亃
「也是啊。不过，北斗也有感觉的话，就不能视而不见了」
^chara02,file5:05





亾v_lun1033
亂樱小路露娜亃
「谢谢你提醒我要注意这点，告诉瑞穗也要注意」
^chara02,file5:09




亾v_asa1906
亂小仓朝日亃
「我明白了。那么，今晚我就先退下了」
^chara07,file5:00





亾v_lun1034
亂樱小路露娜亃
「嗯，好好休息」
^chara02,file5:00





^message,show:false
^chara02,show:false







^sentence,fade:rule:300:wipe_01:$00
^bg01,file:bg/BG06c
^se01,file:SE246










亾v_asa1907
亂小仓朝日亃
「……是」
^se01,$fadeout,file:none





　居然对哥哥大人抱有怀疑……明明是他养育了我和里想奈，这是我对哥哥的不义。





亾v_hok0206
亂杉村北斗亃
「……说了今天的事吗，朝日。怎么样了？」
^chara03,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:01




亾v_asa1908
亂小仓朝日亃
「北斗小姐……」
^chara07,file5:01





　在一楼的楼梯旁，北斗小姐正等着我。她走到我身旁，有些担心地向我搭话。




亾v_asa1909
亂小仓朝日亃
「要我注意点。也只能这样了」
^chara07,file5:04





亾v_hok0207
亂杉村北斗亃
「果然会这样呢……只能注意点了。不知道是不是在追击我们，自从发生了今天的那件事后，总有些坐立不安啊」
^chara03,file5:06





亾v_hok0208
亂杉村北斗亃
「星象也暗示着山雨欲来风满楼。请务必注意……说这些莫名其妙的事情真是不好意思」
^chara03,file5:05





　北斗小姐说完便回了自己房间。
^chara03,show:false
^se01,file:SE707





　……北斗小姐，究竟感觉到什么了呢，我还没迟钝到那种程度。





　她最近肯定回想起来了吧。和我在浴室碰见的那个时候……看到了我卸下假发的男性姿态。
^se01,$fadeout_long,file:none














^include,僔儍僢僞乕僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,$base_bg,pri:900,file:motion/僔儍僢僞乕廲,rep0:bg/EC01






^include,僔儍僢僞乕僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
