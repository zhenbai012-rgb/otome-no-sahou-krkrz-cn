@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"俄罗斯蓝猫（大概）","9月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13a","嶗彫楬ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂／彈惗搆俙"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset






































































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG19a
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:01












％v_lun3594
【樱小路露娜】
「无聊……」
^music01,file:BGM50





　教室的一角，露娜大人用其他同学听不到的声音，小声地对着我一个人开始发牢骚。





％v_lun3595
【樱小路露娜】
「这是从事服装业的学生该做的事情吗。假如咖啡厅的衣服是自己做的，那我还能点头」
^chara01,file5:08




％v_asa2711
【小仓朝日】
「嘛，也没多少时间去做」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:0_,file5:00,show:false





％v_lun3596
【樱小路露娜】
「这不就只是过家家而已吗」
^chara01,file5:06




％v_asa2712
【小仓朝日】
「我觉得过家家对于提高对同伴的意识、培养协调性还是比较有用的」
^chara07,file5:06





％v_lun3597
【樱小路露娜】
「协调性不足还真是对不起啊，因为我没有玩过过家家什么的」
^chara01,file4:2_,file5:05




％v_asa2713
【小仓朝日】
「如果小时候我就在您身边的话就好了」
^chara07,file5:00











【樱小路露娜】
「…………」
^chara01,file5:02





　哎呀？没有被否定？





　莫非露娜大人也想和我玩过家家吗。下次两个人独处的时候，虽然希望不大，但还是试着邀请一下她吧。





％v_lun3598
【樱小路露娜】
「嘛，文化祭的意义我姑且接受了。比起那个，我说的无聊乃是另有所指」
^chara01,file5:01





％v_lun3599
【樱小路露娜】
「猫耳那算什么呀，完全搞不明白。假如我进入咖啡厅，头上戴着那个的人过来服务，我就把猫耳摘下来摔到地上哦」
^chara01,file5:08




％v_asa2714
【小仓朝日】
「那个是戴在头上的，露娜大人的手够得着吗？」
^chara07,file5:04





　被瞪了一眼。这回确实是我不好。
^chara01,file4:2_,file5:05





％v_lun3600
【樱小路露娜】
「原来如此，为什么是猫耳，我稍微明白其中的趣味了。如果朝日感到害羞的话，在你头上戴上猫耳也很有趣啊。也就是说，这其实是享受观赏害羞女性的咖啡厅，这不就成了风俗店了吗」
^chara01,file5:00




％v_asa2715
【小仓朝日】
「不，客人的目的是身上戴着可爱道具的可爱女孩子，绝不是为了嗜虐爱好或者羞耻play的目的而光顾的」
^chara07,file5:03




％v_asa2716
【小仓朝日】
「而且，由于是自己喜欢而那样做的，所以不会变成羞耻play」
^chara07,file5:04





％v_lun3601
【樱小路露娜】
「朝日戴着那种东西出现在大众面前，不觉得害羞吗」
^chara01,file5:08





　没错，比猫耳更羞耻的女装都已经在制作中了。




％v_asa2717
【小仓朝日】
「如果露娜大人命令我去做的话，我是完全不介意的。要戴上试试吗？」
^chara07,file5:06




　手里拿着刚才领到的猫耳试着戴在头上，露娜大人只是发出嗯的声音，并没有什么特别的反应。
^chara01,file5:01




％v_lun3602
【樱小路露娜】
「我要是被要求戴上那个的话绝对不干。朝日也摘下来，不像样子」
^chara01,file4:0_
^chara02,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:0_,file5:08,x:1600





^sentence,wait:click:100
^chara02,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:0_,file5:08,x:790,time:100
^se02,file:SE112

^chara02,motion:傉傞傉傞,speed:200

％v_miz3226
【花之宫瑞穗】
「摘下来了吗！？」
^message,fontsize:29:29
^chara02,motion:桴偔,x:$c_right,time:200
^se01,file:SE810
^se02,file:SE113


　从远处用温暖的目光注视着这里的瑞穗大人飞奔了过来。我在摘下猫耳的同时，说了对不起。
^message,fontsize:24:24





％v_miz3227
【花之宫瑞穗】
「啊，真浪费……朝日和可爱的道具什么的，非常合适，非常完美……就像偶像一样」
^chara02,file5:03

^sentence,fade:cut
^chara01,file4:2_,file5:02

％v_lun3603
【樱小路露娜】
「是吗，那么朝日就任由你使用了，只要放过我。虽然不知道你们什么时候安排的，把我的大厅值班时间换成了朝日，把朝日的厨房值班时间换成了我」
^chara01,x:$c_left,time:300
^se01,file:none
^se02,file:none












％v_min3224
【柳之濑凑】
「真是的，露娜不配合真让人困扰！大家都想要自由行动的时间呢。认真做好自己的工作哦，给你猫耳」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:05

^sentence,fade:cut
^chara01,file5:01
^chara02,file5:01

　露娜大人把交给她的猫耳接了过来，然后直接转递给我，没办法，我只能戴上。
^chara01,motion:桴偔,x:$left,time:300
^chara02,motion:桴偔,x:$right,time:300


％v_miz3228
【花之宫瑞穗】
「哇，好可爱」
^chara02,file4:1_,file5:19
^se01,file:SE153





％v_min3225
【柳之濑凑】
「呜、虽然很可爱，但是心情上难以接受……朝日都帮忙了，露娜也来吧。给你，戴上吧」
^chara03,file5:06

^sentence,fade:cut
^chara03,file4:1_,file5:02

^sentence,wait:click:300
^chara03,x:465,time:300

^sentence,fade:cut
^chara01,file4:0_

％v_lun3604
【樱小路露娜】
「不要，我去里面转转。我和我的女仆交换了任务，应该没什么问题吧。况且，你们应该很清楚我不适合接待吧，朝日倒是很适合」
^chara01,x:140,time:300



^se01,file:none




％v_ufj3276
【尤希尔】
「哦呵呵呵呵，全班同学决定的事情却不能遵守，露娜真是个小孩子的说呢」
^chara04,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:04,x:815

^sentence,fade:cut
^chara02,file5:00

^sentence,wait:click:300
^chara02,motion:桴偔,x:1140,time:300

％v_lun3605
【樱小路露娜】
「别围过来。为什么一个个都跑到这边来了，稍微认真点去做开店准备怎么样」
^chara01,file4:2_,file5:05



％v_ufj3277
【尤希尔】
「才不想被什么也不做、就知道和朝日说话的露娜这样说呢」
^chara04,file5:01





％v_lun3606
【樱小路露娜】
「吵死了。明明只是个尤希，说话却正儿八经的，真是太自大了」
^chara01,file5:08





％v_ufj3278
【尤希尔】
「但是作为班级的一员，忘记了平常的立场，连自己的任务都完成不了，真让人困扰啊」
^chara04,file5:00





％v_min3226
【柳之濑凑】
「有道理」
^chara03,file4:0_,file5:07

^sentence,fade:cut
^chara01,file5:05

^sentence,wait:click:150
^chara01,motion:桴偔,speed:200

％v_lun3607
【樱小路露娜】
「不要啊！我不想戴猫耳之类的！」
^chara01,motion:桴偔,speed:200

^sentence,fade:cut
^chara03,file5:05

％v_min3227
【柳之濑凑】
「你真是太任性了！」
^chara03,motion:傉傞傉傞,speed:200
^se01,file:SE810



％v_lun3608
【樱小路露娜】
「我明白了，既然你们都这么说了，我会完成自己的任务的。只是，多余的装饰我是不会戴的。很普通地戴上围裙当个女服务员不行吗？」
^chara01,file4:0_,file5:01

^sentence,fade:cut
^chara02,file5:05


％v_miz3229
【花之宫瑞穗】
「不行。给，戴上吧」
^chara02,x:1040,time:100

^sentence,fade:cut
^chara01,file5:07
^chara04,file5:09

％v_ufj3279
【尤希尔】
「好像很有趣的说，我给你戴上哦」
^chara04,x:715,time:100

^sentence,fade:cut
^chara01,file5:03
^chara02,file5:14
^chara03,file5:08
^chara04,file5:14

^chara02,x:840,time:100
^chara03,x:250,time:100
^chara04,x:615,time:100

％v_lun3609
【樱小路露娜】
「我都说了这么多不要了，就饶了我不好吗。你们什么时候觉醒了嗜虐的爱好……」
^chara01,motion:傉傞傉傞,speed:200
^se01,file:SE108





　露娜大人想逃离手里拿着猫耳靠近的尤希尔大人，但是被从侧面逐渐移动过来的凑用两手抓住了。
^chara01,file5:07

^sentence,fade:cut
^chara01,file5:05

％v_lun3610
【樱小路露娜】
「什！？」
^chara01,motion:傉傞傉傞,speed:200
^se01,file:SE811


　露娜大人被牢牢地按住了肩膀，身体动不了了。凑真厉害，不愧是过去以我为对手练习过关节技的人。压住身体的哪些部位就会使人无法活动，她对此很清楚。
^chara01,motion:桴偔,speed:200
^chara02,x:740,time:100
^chara04,x:515,time:100





％v_lun3611
【樱小路露娜】
「凑，你在干什么？这可是明显的暴力行为哦？」
^chara01,motion:傇傞傇傞塱媣,speed:200

^chara01,motion:0


％v_min3228
【柳之濑凑】
「不，这是为了把不遵守规则的露娜固定住哦」
^chara03,file5:04
^se01,file:none

^sentence,fade:cut
^chara02,file5:19
^chara03,file5:08

％v_miz3230
【花之宫瑞穗】
「对对，只要一旦戴上了，之后应该怎么样都好了。来吧，现在围观的只有我们。做好觉悟吧？」
^chara02,x:640,time:100
^chara04,x:465,time:100

^sentence,fade:cut
^chara01,file5:08

^sentence,wait:click:100
^chara01,motion:傉傞傉傞,speed:200

^sentence,wait:click:100
^chara01,motion:桴偔,speed:200

％v_lun3612
【樱小路露娜】
「住、住手，朝日救我！啊、啊——！」
^chara01,motion:傉傞傉傞,speed:200


^chara01,file0:none,show:false
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none


％v_asa2718
【小仓朝日】
「露娜大人……对不起」
^chara07,file5:14





　我也被北斗小姐抓住了手腕。用了不得的怪力hold住我的同时，北斗小姐用温柔的声音在我耳边小声说「非常抱歉」，如果我的心也是女人的话，肯定会被魅惑的。
^chara07,file0:none





^message,show:false
^music01,file:none






^sentence,fade:rule:800:wipe_08:$00
^bg02,file:ev/LUN06A



％v_ufj3280
【尤希尔】
「哎呀，挺适合的」
^effect,motion:廲梙傟
^music01,file:BGM20
^se01,file:SE108





％v_min3229
【柳之濑凑】
「真的啊，挺可爱的」





％v_miz3231
【花之宫瑞穗】
「这么可爱，就算客人来了也没问题。已经不害怕了吧？」





％v_lun3613
【樱小路露娜】
「……～～～！！」





　头上戴着猫耳的露娜大人，眼含泪水，紧咬牙关忍受着羞耻play。




％v_lun3614
【樱小路露娜】
「你们啊……搞这种精神性的私刑，真的很开心吗……」
^se01,file:none





％v_ufj3281
【尤希尔】
「明明全班同学都做着同样的事，连会议也不出席的露娜一个人想拒绝，你觉得可能的说吗？」





　无法反驳的公理。





　但是，对露娜大人来说，被尤希尔大人驳倒绝不是什么好事，只能无可奈何地咬牙切齿。




％v_y013003
【女学生A】
「啊，露娜大人戴着猫耳？真是太完美了，我是江里口金属的」
^se01,file:SE153




％v_y023003
【女学生B】
「真的，能看到这么可爱的样子，真是无上的眼福，我是成松重工的」
^se01,file:SE153




％v_y033001
【女学生C】
「樱小路同学，我是成富控股集团的可美子哦，今天的你很完美呢」
^se01,file:SE153





％v_y043003
【女学生D】
「我说啊，这种可爱系道具和她的皮肤、头发的颜色真的非常适合呢。是不是让她今天一天都在大厅接客比较好呢？」




　而且还很难得地被大家夸奖了，啊，露娜大人的脸已经不能再红了。
^se02,file:黄色い歓声～きゃーきゃー





％v_min3230
【柳之濑凑】
「朝日呢？」




％v_asa2719
【小仓朝日】
「哈？」





％v_min3231
【柳之濑凑】
「朝日的感想呢？看到现在的露娜有什么想法吗？」


　露娜大人立刻用视线之刃抵住了我的喉咙。察言观色的话，应该是想说「胆敢多嘴就送你上断头台」。
^effect,motion:フラッシュ揰柵2
^se01,file:SE143
^se02,file:none





　但是，就算这样我也不能说谎，而且否定露娜大人的容姿什么的我也做不到。




％v_asa2720
【小仓朝日】
「非常可爱，连我都想疼爱自己的主人了」





　这句话当然是多余的。
^music01,file:none




％v_lun3615
【樱小路露娜】
「朝——」
^message,fontsize:29:29






^message,show:false
^bg02,file:ev/LUN06B




％v_lun3616
【樱小路露娜】
「日——！！！」
^message,show:false,fontsize:36:36
^music01,file:BGM21
^se01,file:SE030




　怎么办，超恐怖，露娜大人非常生气。
^message,show:false,fontsize:24:24





　但是动不了。因为被凑压着所以动不了。这是压倒性的腕力差距。




％v_lun3617
【樱小路露娜】
「……！」
^effect,motion:墶徴寕












％v_lun3618
【樱小路露娜】
「…………」










％v_lun3619
【樱小路露娜】
「凑，松开手的话，今晚请你吃『种屋』的年轮蛋糕」
^se01,file:none


％v_min3232
【柳之濑凑】
「好」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:15,x:640,time:0
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:08,show:false,x:815,time:0
^face,show:false






^sentence,fade:rule:300:wipe_09:$00
^message,show:false
^bg02,file:none
^chara01,show:true
^chara02,show:true
^face,show:true


















　真是太过分了。凑就这样上钩了，轻易就放开了手。露娜大人摘下头上的猫耳，径直向我走来。
^chara01,file2:M_










　说了可爱的不是我一个啊，为什么。
^chara01,file4:2_
^chara02,file0:none

^chara01,file5:02



％v_lun3620
【樱小路露娜】
「朝日」
^chara01,file5:00




％v_asa2721
【小仓朝日】
「是」
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:0_,file5:12,show:false





％v_lun3621
【樱小路露娜】
「这个给你，在大厅值班时用吧」
^chara01,file4:0_,file5:04



　猫耳被交到我手上，露娜大人的指尖都红了，看到这个我赶紧低下头。
^effect,motion:廲徴寕
^se01,file:SE122




％v_asa2722
【小仓朝日】
「真、真是对不起」
^chara07,file5:05





％v_lun3622
【樱小路露娜】
「没有必要道歉。我可不想被当成在这种场合训斥你的不懂礼貌的人」
^chara01,file5:09





　哎呀？没有被骂？





　我没有得到允许就抬起头，看到她的眼睛还稍微有些湿润。




％v_lun3623
【樱小路露娜】
「没错，在众人面前可能会显得过于激烈，就不在这里训你了」
^chara01,file4:2_,file5:00
^se01,file:none





％v_lun3624
【樱小路露娜】
「但是我完全没打算原谅你，等回到家里之后再继续」
^chara01,file5:09



％v_asa2723
【小仓朝日】
「露娜大人，请原谅」
^chara07,file5:14





％v_lun3625
【樱小路露娜】
「不行。我会让你尝到比我更多的羞耻，我会充分地疼爱你的。那边的你们，不好意思，请把路让开」
^chara01,file5:05





　被露娜大人说了一顿之后，为了看热闹而围成一圈的同学们让开了一个口子。
^chara01,file0:none





％v_y013004
【女学生A】
「露娜大人，刚才很完美，我是江里口金属的」





％v_y023004
【女学生B】
「露娜大人，真让人怜爱，我是成松重工的」





％v_lun3626
【樱小路露娜】
「谢谢，感谢你们，我很高兴」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:04,show:false,x:1260,time:0




　一一回应了向她搭话的人后，露娜大人终于走到了教室门口，在开门出去之前，她转过身子，望着我一个人狰狞地笑了。
^chara01,file4:2_,file5:09,show:true
^se01,file:SE303





　意思恐怕是「我会还给你刚才被同班同学搭话次数那么多的屈辱」。










　啊……看来今天晚上做不了衣服了。到底会被怎么样呢，只是cosplay这种程度的话就还好。
^chara01,file0:none
^se01,file:none











％v_y013005
【女学生A】
「露娜大人说了『疼爱你』什么的……莫非那个女仆，和露娜大人有亲密的关系？」





％v_y023005
【女学生B】
「真好啊……如果是露娜大人和那个可爱的女仆的话，我就连百合也能允许哦。嗯，应该说太美了」





％v_y033002
【女学生C】
「可美子啊，丢下我独占露娜大人的爱什么的……那个女仆，真能干呢」





　我和露娜大人的关系被误解了，甚至能听到奇怪的声音。





　那种可爱的关系是不存在的，必须做好被蛋糕砸脸的准备了……






^message,show:false
^music01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,rep0:bg/EC01






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
