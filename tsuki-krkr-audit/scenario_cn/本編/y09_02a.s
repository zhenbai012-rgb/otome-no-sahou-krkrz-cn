@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"衣远「我校绝无欺凌」","9月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG12a","柳ヶ瀬湊"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲





































































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG19a,y:$centery





^music01,file:BGM50





　今天是举行菲利亚女子学院文化祭的日子。
^message,show:true





　我们班的节目是Cosplay咖啡店。





　大家穿着Cosplay的衣服来迎接顾客们，只是这时──





％v_lun6483
【樱小路露娜】
「无聊。谁会穿这衣服啊？」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:2_,file5:01,x:$left
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:00,x:$right
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:05,x:$center





　露娜大人断然拒绝了。
^chara01,x:$c_left
^chara02,x:$c_right
^chara03,file0:none





％v_miz6030
【花之宫瑞穗】
「男客人也会来的吧？」
^chara01,file5:03,x:$c_left





　瑞穗大人躲在里面。
^chara01,file0:none
^chara02,x:$center





％v_ufj6435
【尤希尔】
「祭典的话，就让我好好地把瑞士的祭典之美传授给你们。等着看吧，哦呵呵呵呵」
^chara02,file5:04





　尤希尔大人转眼就消失了。
^chara02,file0:none





　嗯，剩下的只有凑了，去哪里了呢。





％v_min6281
【柳之濑凑】
「朝、朝日——」



％v_asa4420
【小仓朝日】
「诶？」
^face,file:朝日/ASA_F_1_0_01





^sentence,fade:rule:300:wipe_08:$00
^message,show:false
^bg01,file:bg/BG_wh







^sentence,fade:rule:300:wipe_08:$00
^bg01,file:ev/MIN07A
^music01,file:BGM02





％v_min6282
【柳之濑凑】
「给、给你传单哟」





　转过头，看到了穿着兔女郎衣服的凑。





　但，但是这个，也太过刺激了。





％v_min6283
【柳之濑凑】
「啊哈哈，是不是不太合适，我这种……」




％v_asa4421
【小仓朝日】
「没这回事，很合适啊」





％v_min6284
【柳之濑凑】
「诶」
^bg01,file:ev/MIN07B




％v_asa4422
【小仓朝日】
「所、所以，不太想给别人看到……」





％v_min6285
【柳之濑凑】
「诶诶！」





　正在说话时，背后传来了尖锐的声音。











％v_yat6018
【山吹八千代】
「你、你在干什么！」
^music01,file:none





％v_yat6019
【山吹八千代】
「柳之濑同学……？」





％v_yat6020
【山吹八千代】
「你这样品行端正的学生，光天化日下在神圣的学校里，怎能穿着如此寡廉鲜耻的衣服！」





％v_min6286
【柳之濑凑】
「诶」
^music01,file:BGM31





％v_min6287
【柳之濑凑】
「不是，这是，我们班级的模拟店的服装……」





％v_yat6021
【山吹八千代】
「虽然是服装，但学生的家长也会来文化祭的，你这是搞什么！」





％v_min6288
【柳之濑凑】
「但，但是……服装提案事前给上面看过，学校也许可了的……」





％v_yat6022
【山吹八千代】
「没这样的申请，而且就算有，学校也不会通过的」





％v_min6289
【柳之濑凑】
「骗人！这不可能，班级里的执行委员们应该是申请过的」





％v_yat6023
【山吹八千代】
「不，没收到过」





　在众人的围观下，凑就像是掺杂于Cosplay小组中高度暴露的小丑般。





　路过的人们嗤之以鼻一笑而过。





％v_y016001
【女学生】
「什么的嘛，这样子」












％v_y026002
【女学生】
「果然庶民就是不适合在这个学校啊」











％v_min6290
【柳之濑凑】
「……呃」
^bg01,file:ev/MIN07C





　凑的脸很明显地变红了。





　我们围在凑的身边，换了个地方向八千代小姐说明她的清白。





^sentence,fade:rule:500:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh






％v_yat6024
【山吹八千代】
「这样啊…」
^sentence,fade:rule:500:wipe_09:$02
^bg01,file:bg/BG19a
^chara02,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:03,x:$c_right
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:08,x:$c_left





％v_yat6025
【山吹八千代】
「这件事很严重啊，是该给执行委员的学生们一些处罚了」





％v_lun6484
【樱小路露娜】
「不……现在先等等。既然没有具体物证，就会被『啊不小心忘了』『抱歉抱歉』这种说完绕弯糊弄过去的」
^chara03,file4:2_,file5:05





　这种问题很纠结，我们抱头烦恼着。





％v_ufj6436
【尤希尔】
「哎呀？大家怎么了，明明是节日，怎么像守灵的说啊」
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:01,x:$left
^chara02,file5:02,x:$right
^chara03,file4:0_,file5:02,x:$center
^music01,file:none




　在上天注定般的糟糕时机，尤希尔大人也回来了。
^music01,file:BGM03
^se01,file:SE826





％v_ufj6437
【尤希尔】
「哎呀凑！你这个打扮太棒了的说！兔女郎，是这么叫的吧！」
^chara01,file5:04




％v_asa4423
【小仓朝日】
「尤、尤希尔大小姐！请小点声！」
^chara02,file5:03
^chara03,file5:06
^face,file:朝日/ASA_F_1_0_09





　现在这是敏感话题啊！





％v_ufj6438
【尤希尔】
「哈？你在说什么啊朝日，凑明明这么适合穿兔女郎服的！」
^chara01,file5:05




％v_ufj6439
【尤希尔】
「凑穿成兔女郎真大胆的说！但是凑是兔女郎也很适合！想必很多人会变成她的奴隶吧，因为是凑的兔女郎的说啊！」
^message,fontsize:28:28
^chara01,file4:1_,file5:04




％v_lun6485
【樱小路露娜】
「那家伙没有恶意的时候反而更过分啊……」
^message,fontsize:24:24
^chara02,file5:08
^chara03,file4:2_,file5:08





^message,show:false
^music01,file:none,time:1000






^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー拫_廲
^bg01,file:bg/BG09c
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none






　这天晚上，我去了凑的房间。





^sentence,fade:rule:500:wipe_08:$00
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:wipe_08:$00
^bg01,file:ev/MIN08A
^music01,file:BGM30






％v_min6291
【柳之濑凑】
「没想到居然会这么被别人讨厌」





　凑第一次叫苦。





％v_min6292
【柳之濑凑】
「我，果然还是太碍眼了吧…去普通的学校更好吧」




％v_asa4424
【小仓朝日】
「凑能来到这个学校，能与你再会真的是太好了」




％v_asa4425
【小仓朝日】
「以男生而言，我已经迷上现在的凑了，大概这就是恋爱吧」





％v_min6293
【柳之濑凑】
「诶……」
^bg01,file:ev/MIN08B





％v_min6294
【柳之濑凑】
「既然小游你这么说，我就一直能坚持到毕业」
^bg01,file:ev/MIN08C





　凑笑了。





　这个时候有人敲门了。
^music01,file:none
^se01,file:SE227






％v_miz6031
【花之宫瑞穗】
「凑，在吗？」





^sentence,fade:rule:350:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:350:wipe_09:$00
^bg01,file:bg/BG09c
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:2_,file5:03,x:$c_left
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:00,x:$c_right






　打开门，是瑞穗大人。
^music01,file:BGM11
^se01,file:SE234





％v_miz6032
【花之宫瑞穗】
「这么晚了很抱歉，我觉得应该尽快告诉给你……」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:2_,file5:03,x:$c_left
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:00,x:$c_right





％v_miz6033
【花之宫瑞穗】
「咦，朝日也在啊？」
^chara01,file4:0_,file5:01




％v_asa4426
【小仓朝日】
「诶、诶诶啊，是……是什么急事呢？」
^face,file:朝日/ASA_F_5_0_05





％v_miz6034
【花之宫瑞穗】
「嗯，那个，不是什么好的新闻……」
^chara01,file5:03





^sentence,fade:rule:500:wipe_07:$00
^message,show:false
^bg01,file:bg/BG_bl
^chara01,file0:none
^chara02,file0:none






　瑞穗大小姐说的内容简直是晴天霹雳。
^sentence,fade:rule:500:wipe_07:$00
^bg01,file:bg/BG30c





　凑的家──柳之濑运输的经营状态，已经到了一个糟糕的地步了。





％v_min6295
【柳之濑凑】
「电话……不敢打啊……」
^face,file:柳ヶ瀬湊/MIN_F_5_0_06





　话虽这么说，凑还是鼓起勇气打了电话。





％v_min6296
【柳之濑凑】
「喂，姐姐吗？啊，那个……」
^face,file:柳ヶ瀬湊/MIN_F_5_0_00





％v_min6297
【柳之濑凑】
「嗯，但是……」
^face,file:柳ヶ瀬湊/MIN_F_5_1_03





　电话的对面，似乎是在对凑诉说着什么。





％v_min6298
【柳之濑凑】
「那，我先挂了……嗯，如果发生了什么马上告诉我……」
^face,file:柳ヶ瀬湊/MIN_F_5_1_03





^sentence,fade:rule:500:wipe_06:$00
^message,show:false
^bg01,file:bg/BG_bl






　凑挂断电话后，我向她问及了柳之濑家的状况。
^sentence,fade:rule:500:wipe_06:$00
^bg01,file:bg/BG09c
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:2_,file5:03
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:03





　大叔和大婶似乎在全国的分店来回奔走。





％v_min6299
【柳之濑凑】
「朝日和瑞穗，谢谢你们……说是没啥事……嘿嘿」
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:03





　但是凑的脸色看上去明显不是没事的样子。





％v_miz6035
【花之宫瑞穗】
「虽然我觉得会很困难……打起精神来。如果要我帮助尽管说啊？」
^chara01,file5:01





％v_min6300
【柳之濑凑】
「嗯，没事没事……现在还在努力，所以没事」
^chara02,file4:1_,file5:04





％v_min6301
【柳之濑凑】
「嗯……谢谢……」





％v_min6302
【柳之濑凑】
「嗯……」
^chara02,file5:00




　凑似乎并没有在听我们说的话。
^music01,file:none





^sentence,fade:cut
^message,show:false
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,rep0:bg/EC02






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2







@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
