@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"序章　～我死去的那天～","少年时代"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG34d","スタンレー"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲




































































^message,$full01
^layout,"full"





　前略。[n]
^se01,file:SE038





　因为母亲去世了，我也不想活了。[n]
^music01,file:BGM30
^se01,file:se09_42
^se02,file:SE908,vol:50





　如果是渺小到这种程度的愿望，只要现在迈出一步走出这个地下室，让自己暴露在光天化日之下，凶手那不加区别的子弹就会替我实现了吧。[n]





　虽然还残留着些许的恐惧，但是现在我认为，自己遭遇到这样的状况，是上天赐予我的机会。[n]
^se01,file:battle_fx_71
^se02,vol:0,time:3000











　长期与病魔斗争的母亲已经辞世一个月了。[n]
^message,trans:cls





　现在无论是谁都已经不再对我抱有任何期待了，而这个名为大藏游星的不孝子也没有什么特别值得苟延残喘于世的理由了。[n]





　我虽然不曾去过学校之类的地方，为了给即将到来的「面世」作准备，整天都有来自各种领域的优秀的家庭教师给我授课，多亏这样，好歹还不算是个彻头彻尾的笨蛋。[n]





　家主大人、老爷、夫人，还有其他声名熠熠的大藏家的显赫人物，都把我这个污秽的孩子当成极其碍眼的存在，这一点我心知肚明。[n]





　所以不要等到几年后再「面世」了，现在我就赶快一命归天，如果这样能使得大家都能心安平静地生活的话，我作为一个祈愿着一族繁荣的人也会喜出望外──[n]
^message,show:false







^message,show:false,trans:cls
^bg01,file:bg/BG34d
^music01,$fadeout
^se01,file:SE237





％v_sta0001
【史丹利＠法语的声音】
「呼——真可惜……！」[n]





　突然。[n]





　正思考着遗书该怎么写的时候，突然，不安的感觉从暗处的小房间那边冷不防袭来。[n]










％v_yuu0001
【大藏游星】
「呜！」[n]
^message,show:false,trans:cls
^se01,file:SE055





^sentence,fade:cut,wait:click:500
^bg04,file:effect/フラッシュ,pri:1100





　我依然没有下定决心——但生存的本能——让我不假思索就将右手拿着的厨刀扔了出去。[n]











　深夜的酒窖里发出了细微的响声。[n]
^effect,motion:僒僀儞怳摦,value1:3,value2:3
^se01,file:SE317,vol:50





　虽然因为太黑看不清楚，但如果击中了我瞄准的地方，那把刀应该刚好擦过距离入侵者的鼻尖3英寸的地方，扎在盛有自家酿葡萄酒的木桶上。[n]





％v_sta0002
【史丹利＠法语的声音】
「啊？」[n]
^message,trans:cls





　对方的脚步停下了，是注意到无言的警告了吧。[n]
^se01,file:gravel_65,vol:200





^sentence,fade:rule:300:wipe_02
^message,show:false,trans:cls
^bg01,file:none
^se02,file:SE207





　瞬间，我脱下浸染着母亲气息的夜色毛毯，像猫一样悄无声息地蹬了一下地板。[n]
^music01,file:BGM33,vol:100





　黑暗中作战，生死在伊始就已经分晓──正如教我防身术的伊万诺夫老师所灌输给我的那样，要是不能像这样出人意料地先发制人，无力的我只要被反击的子弹打中的话就完蛋了。[n]





　也就是说，刚刚还在考虑着这样的结局也不算坏的我，事到如今已经没有任何犹豫了。[n]





　正面扑向对方的胸膛，拔出扎在木桶里的刀，顺势将刀尖对准暗中的对方刺过去。[n]
^sentence,fade:cut
^bg01,$zoom_near,file:bg/BG34d
^se02,file:SE023






^se01,file:SE035




％v_yuu0002
【大藏游星】
「请不要轻举妄动」[n]
^message,trans:cls





％v_sta0003
【史丹利＠法语的声音】
「噢噢！？」[n]
^se02,file:SE208





　从大约高出我三个头的位置，传来了怪里怪气的悲鸣。[n]





％v_sta0004
【史丹利＠法语的声音】
「喂喂，我还以为这里是酒窖，原来是鬼屋吗？有人在就说有人在嘛，这样会吓人一跳的吧」[n]
^chara01,file0:スタンレー/,file1:STA_,file2:S_,file3:0_,file4:0_,file5:07,x:640,y:884,scalex:120,scaley:120,mulcolor:$444444,texfilter:linear
^face,show:false
^se01,file:gravel__3
^se02,file:none





　在黑暗的前方，高大的身影从短刀的空隙处退了一步。[n]
^chara01,file5:07,x:$center,y:$bottom,scalex:93,scaley:93




％v_yuu0003
【大藏游星】
「我说过了请不要轻举妄动」[n]
^message,trans:cls
^se01,file:飛び出しナイフ





％v_sta0005
【史丹利＠法语的声音】
「哈？」[n]
^chara01,file5:08





　就像法语老师马塞尔老师曾经严厉地训斥过我的那样，果然我的法语还带着很重的日语口音，也许很难听懂也说不定。[n]





％v_sta0006
【史丹利＠法语的声音】
「…………」[n]
^message,trans:cls
^chara01,file5:01,time:1000,mulcolor:$AAAAAA




％v_yuu0004
【大藏游星】
「…………」[n]





　半夜里入室抢劫的强盗，对，将地下仓库当作睡床的我。[n]





　好一阵子，两人互相紧盯眼前的黑暗，对峙着。[n]





^message,trans:cls
^bg04,file:effect/白加算,alpha:$50,mulcolor:$001C1C
^face,show:true





　在地下通道绿幽幽的应急灯光的掩映下，黑暗中的人影隐约浮现出来。入侵者好像是个年轻的白人。[n]
^face,show:false





％v_sta0007
【史丹利＠法语的声音】
「那个……您是谁？家住在这里的人吗？？」[n]
^chara01,file5:03,x:$center,time:0





　如果在这个问题上作出肯定回答的话，我还能被原谅吗。[n]




％v_yuu0005
【大藏游星】
「我是看守仓库的」[n]











　我既没有说[rb,Oui,是]也没有说[rb,Non,不是]，就这么答道。[n]





　同时，向着漆黑得如同密林深处的暗处，将细小的刀刃用力扎了过去。[n]
^se01,file:飛び出しナイフ
^se02,file:SE023




％v_yuu0006
【大藏游星】
「我有守卫这个家的义务，请缴枪投降。否则，就算与你同归于尽，我也非要阻止你不可」[n]
^message,trans:cls





％v_sta0008
【史丹利＠法语的声音】
「哎呀？这家伙竟然充当着勇敢武士的角色哦」[n]
^chara01,file5:09
^se01,file:SE208
^se02,file:none





％v_sta0009
【史丹利＠法语的声音】
「吓了一跳呢。真不愧是臭名昭著的大藏家的别墅呢，竟然用这么刺激的特别节目迎接不小心走错地方的客人，真是恶趣味」[n]
^message,trans:cls
^chara01,file5:07





　很明显，他虽然不会再向前踏出一步，却也没有把我这边的觉悟当成是认真的。[n]





％v_sta0010
【史丹利＠法语的声音】
「说来，为了慎重起见确认一下，你……」[n]
^message,trans:cls
^chara01,file5:08





　他伸出脖子，用逐渐习惯了黑暗的双眼目不转睛地盯着我。[n]
^music01,file:none,time:2000





％v_sta0011
【史丹利＠法语的声音】
「你，还是个小孩子吧？」[n]
^chara01,file5:02




％v_yuu0007
【大藏游星】
「虽然我是个小孩，但听到枪声的话，大人们很快就会赶过来的。就算你开枪也没用」[n]





　我保持着刺出刀刃的姿势不慌不忙地向前走。[n]
^message,trans:cls
^bg01,scalex:140,scaley:140,time:300
^chara01,scalex:100,scaley:100,time:300
^music01,file:BGM34,time:2000
^se01,file:飛び出しナイフ,delay:50





　就算被打中也无所谓。对方会开枪也不错。甚至还有点想被打中。[n]





　想被打中。[n]











％v_sta0012
【史丹利＠法语的声音】
「O Mon Dieu（哦，我的上帝）……」[n]
^message,trans:cls
^chara01,file5:09





　他摇着头对天祈祷。[n]





％v_sta0013
【史丹利＠法语的声音】
「这个家里的人，果然兴趣很糟糕啊。你也挺不容易的吧？连胸部都没好好地发育起来，就已经被他们培养成一个全身心都绝对顺从的保镖了呢」[n]
^chara01,file5:07




％v_yuu0008
【大藏游星】
「请您保持安静，Monsieur（先生）」[n]
^message,trans:cls











　愚弄老爷和家主大人的发言绝对不可以被无视。我转而使用比法语多少更有些自信的英语开始对话。[n]




％v_yuu0009
【大藏游星】
「我再说一遍。请您保持安静，先生。您能听懂我说的话吗」[n]





　我故意踩了踩地板发出大声响。同时像蛇吐信子那样向对方展示着尖锐的武器。[n]





％v_sta0014
【史丹利＠英语的声音】
「Uh……sorry」[n]
^message,trans:cls
^chara01,file5:03





　男人的回答也变成了英语。[n]





％v_sta0015
【史丹利＠英语的声音】
「没关系的，放心吧。除了追求美人之外，我向来都是很安静的类型啦」[n]
^chara01,file5:04





％v_sta0016
【史丹利＠英语的声音】
「当然，你将来一定会成为大美人的。嘛，虽然因为太暗看不清脸罢了，但光听声音就知道的。所以就容我啰嗦几句，希望您能宽容地原谅我，lady」[n]
^message,trans:cls




％v_yuu0010
【大藏游星】
「我是男的」[n]











％v_sta0017
【史丹利＠英语的声音】
「啊是吗？那真是失礼了。哎呀，听不出来呢，声音完全没有感情呢，你」[n]
^chara01,file5:02




％v_yuu0011
【大藏游星】
「你可刚刚才说过，一听声音就知道了」[n]
^message,trans:cls





％v_sta0018
【史丹利＠英语的声音】
「哎呀出现了呢，青春期的著名台词『不是你说的吗』，真是美好呢。这个就是所谓年轻的特权哦，用自己正确的意见，顶撞成年人没道理的话什么的」[n]
^chara01,file5:05





％v_sta0019
【史丹利＠英语的声音】
「嘛，学到东西了吧？这就是社会的缩影哦。虽然长辈说乌鸦是白的，那乌鸦就是白的；说海豚是鱼类，那么海豚就是鱼类；不过说后辈很坦率的话，后辈也就是很坦率了。啊，你有烟吗？」[n]
^message,trans:cls
^chara01,file5:00





　像唱歌一样的调子，好像正在内侧口袋里找什么。[n]
^se01,file:SE217,vol:200




％v_yuu0012
【大藏游星】
「不要轻举妄动」[n]
^message,trans:cls
^se01,file:飛び出しナイフ





　我放出了警告。[n]





　用爽朗的东拉西扯以降低对方的警惕心──这是为了改变局面而装出来的吧。不能听信他的话，不能被对方牵着鼻子走是关键所在，教我谈判的史密斯老师也这样说过。[n]




％v_yuu0013
【大藏游星】
「请把枪放下」[n]
^message,trans:cls











％v_sta0020
【史丹利＠英语的声音】
「这就难办了，真是可悲的矛盾局面呀。作为成年人，虽然很想尽可能满足小子你任性的要求，不过就算是我也没办法把本来就没带的东西丢掉啊。记得在遥远东方的某个认真的国家里确实有着这样的谚语呢」[n]
^chara01,file5:02





　巧妇难为无米之炊。[n]




％v_yuu0014
【大藏游星】
「不要说话。请先将两手举起来」[n]
^message,trans:cls





％v_sta0021
【史丹利＠英语的声音】
「不许动·不要说话·举起手来。真是个要求很多的酒窖看守呢，下一个命令是什么呢」[n]
^chara01,file5:07




％v_yuu0015
【大藏游星】
「今晚擅自闯入这个家的罪过，请向你的神忏悔去吧。然后请你老老实实地投降」[n]





％v_sta0022
【史丹利＠英语的声音】
「可以啊，如果是这种程度的愿望，就算是善良的市民也能实现哦。阿门」[n]
^chara01,file5:00





　对方好像漫不经心地弯下了身子。[n]
^sentence,fade:overlap:500
^message,trans:cls
^chara01,show:false
^se01,file:SE207,vol:200





　眼睛基本上也习惯了深绿色的暗处，所以知道男人弯下了腰。[n]
^chara01,ay:20





％v_sta0023
【史丹利＠英语的声音】
「哎呀哎呀，那么在大人们或者谁谁谁找来之前，我就悠闲地等着吧」[n]
^sentence,fade:overlap:800
^bg01,y:283,time:1000
^chara01,file2:M_,file5:04,show:true,ay:0,time:1000











％v_sta0024
【史丹利＠英语的声音】
「啊啊，我是让·皮埃尔·史丹利。相识不久，请你多多指教咯少年」[n]
^message,trans:cls
^chara01,file5:05





　他盘腿坐下来，大大地舒了一口气。[n]




％v_yuu0016
【大藏游星】
「…………」[n]





　我不知为什么也松了口气。[n]




％v_yuu0017
【大藏游星】
「只要知错就改就再好不过了，就算是迷途的狼也能得到主的指引」[n]
^message,trans:cls





　虽然因为用英语交谈而说出了那种在英语里很常用的话，其实我并不太相信神明这种东西。[n]





　因为，我的母亲明明是那样虔诚的信徒，却还是凄惨地被病魔吞噬而夺去了生命。[n]





％v_sta0025
【史丹利】
「别用这种死人一样的语气说话哟，少年」[n]
^message,trans:cls
^chara01,file5:00





　从脚边传来了不怀好意的声音。[n]





％v_sta0026
【史丹利】
「这样的话，总觉得会让我想要试试更加拼命地抵抗一下哦」[n]
^chara01,file5:04




％v_yuu0018
【大藏游星】
「…………」[n]





　男人向上方投来的视线中，闪烁着仿佛看穿了什么似的冷笑……隐约能看得出来。虽然入侵者已经投降了，但我仍然没有把灯点亮。[n]





　虽然没有什么特别的理由。[n]




％v_yuu0019
【大藏游星】
「请您老老实实地呆着，我现在就叫大人们来」[n]
^message,trans:cls





^sentence,fade:rule:700:wipe_03:$00
^bg01,file:none
^chara01,show:false
^se01,file:gravel_65





　我为了寻找能用来绑住他的东西，回头向地下室的暗处看去。[n]





％v_sta0027
【史丹利】
「喂喂，不要这么不加遮掩地把后背朝向别人啊，少年」[n]
^sentence,$cut
^message,trans:cls
^chara01,file5:09




％v_yuu0020
【大藏游星】
「…………」[n]





％v_sta0028
【史丹利】
「难道说，你想那样？像当初计划的那样，被发出巨大枪声的子弹打中然后死掉吗」[n]
^sentence,fade:overlap:700
^bg01,file:bg/BG34d
^chara01,file5:08,show:true




％v_yuu0021
【大藏游星】
「怎么可能，您开玩笑了」[n]





％v_sta0029
【史丹利】
「啊，是吗？那要不要稍微试试看呢」[n]
^message,trans:cls
^chara01,file5:06





　男人的声音突然放低了八度。[n]
^music01,file:none





　男人挑衅地露出了白色的牙齿后，像魔术师一样，以优雅的动作不露声色地将右手插进了怀里。[n]
^chara01,motion:桴偔,file5:06,speed:40
^se01,file:布～すれる音,vol:200




％v_yuu0022
【大藏游星】
「不许动！」[n]
^message,show:false,trans:cls,fontsize:30:30
^effect,motion:僒僀儞怳摦,value0:50,value1:5,value2:5,value3:3
^se01,file:SE035,vol:200
^se02,file:SE207





　我心里一惊，叫了出来。[n]
^message,trans:cls,fontsize:24:24
^music01,file:BGM31,time:2000





　虽然已经做好了觉悟，当死亡的阴影突然袭来时，身体还是老实地做出了反应。[n]





％v_sta0030
【史丹利】
「不会动的啦，我的屁股现在就好好地坐在冰冷的地板上。不过，你可是用两条腿站着的。是这样吧，少年」[n]
^chara01,file5:04





　上衣的内侧发出了不祥的金属声，像乳房一样朝向这边鼓了起来。[n]
^se01,file:SE037
^se02,file:none





　在杀意的锋芒袭来的那个瞬间，仿佛闪过一阵刺眼的光，我的脑海被染成一片纯白。[n]
^sentence,fade:rule:500:wipe_08:$00
^message,trans:cls
^bg04,file:none
^bg03,file:bg/BG_wh
^se02,file:SE134
^se01,file:SE159,loop:true





　一到紧急关头，果然，还是害怕。[n]




％v_yuu0023
【大藏游星】
「请、请把枪，放下」[n]
^sentence,fade:rule:500:wipe_09:$00
^message,trans:cls
^bg03,file:none
^effect,motion:僒僀儞怳摦,value0:50,value1:5,value2:5,value3:3





　喉咙发干，舌头也有点打结。沸腾翻涌着的恐怖感在全身游走。[n]





％v_sta0031
【史丹利】
「动摇了呢。也好，就让爱管闲事的大哥哥给你解脱吧」[n]
^chara01,file5:06
^se01,file:none





％v_sta0032
【史丹利】
「像你这样的小鬼（的心思）我还是懂的。哈哈，我知道哦。要是作为会像这样完蛋的角色活着的话，对你来说这世界上的一切都没什么意思吧。还不如死掉比较好」[n]
^message,trans:cls
^chara01,file5:04





　还是死掉比较好。[n]





　那种事──[n]




％v_yuu0024
【大藏游星】
「我知道的——」[n]
^sentence,fade:overlap:500
^message,trans:cls





　我一直都知道的。[n]





　如果我没有被生下来就好了。[n]





　就算我活着也不会有任何人感到快乐。[n]




％v_yuu0025
【大藏游星】
「这种事，我知道的」[n]




％v_yuu0026
【大藏游星】
「还是死掉比较好，这种事，我一直都知道的」[n]
^message,trans:cls





　亲口承认了之后，有种从什么地方解脱出来松了口气的感觉。[n]





　手无力地垂下来。[n]





　总觉得抵抗也好颤抖也好，都懒得去做了。[n]





　我用苍白沙哑的声音说道。[n]
^message,trans:cls




％v_yuu0027
【大藏游星】
「请朝我开枪吧……」[n]





％v_sta0033
【史丹利】
「是吗。那我开枪了」[n]
^chara01,file5:08





　被遮盖隐藏起来的枪口，为了寻找射击点而上下移动着。[n]
^se02,file:SE502





　我的刀子从毫无力道的手中滑落。[n]
^se01,file:SE079





％v_sta0034
【史丹利】
「还有十秒就送你上路。来吧少年，要等你向上天祈祷完吗」[n]
^message,trans:cls
^chara01,file5:00
^se01,file:SE207




％v_yuu0028
【大藏游星】
「不用了」[n]
^se01,file:none
^se02,file:none





％v_sta0035
【史丹利】
「还有九秒。对家人和朋友有什么遗言吗？」[n]
^message,trans:cls
^chara01,file5:01




％v_yuu0029
【大藏游星】
「没有那种东西」[n]





％v_sta0036
【史丹利】
「还有八秒。诶，家人也没有？家人全都没有了吗？」[n]
^message,trans:cls
^chara01,file5:04




％v_yuu0030
【大藏游星】
「为我提供衣食住行的人们对我说过，不希望我不谨慎地将他们称为家人」[n]





％v_sta0037
【史丹利】
「啊是吗，真是沉重啊，还有七秒。那么，是谁都好啦，没有什么要留给这个世界的话了吗」[n]
^chara01,file5:08





　要留给这个世界的话。[n]
^message,trans:cls




％v_yuu0031
【大藏游星】
「刚才，正好在思考遗书要怎么写」[n]





％v_sta0038
【史丹利】
「刚才，正好。哼嗯，真是高尚的兴趣呢。还有六秒」[n]
^chara01,file5:03




％v_yuu0032
【大藏游星】
「不过到头来，还是变成了像对一族的讽刺般的东西，实在是无法作为遗书留下来」[n]





％v_sta0039
【史丹利】
「啊是吗。这样的话──」[n]
^chara01,file5:08





　没有在暗中拿着枪的那只手，在他装模作样的笑脸旁边伸展开来，摆出了还有五秒的姿势。[n]
^message,trans:cls
^chara01,file5:00
^se01,file:SE215











％v_sta0040
【史丹利】
「对了——有喜欢的人吗？临终前的告白什么的，可是很浪漫的哦？」[n]
^chara01,file5:06





　说不定是这样。曾几何时，侍奉老爷夫妇观看过的法国电影的一幕闪现在脑海中。[n]





　仅此而已，临死之前重新拾起的浪漫回忆，结束。[n]





％v_sta0041
【史丹利】
「就算不用仔细想，也有的吧？喜欢的一两个女人」[n]
^message,trans:cls
^chara01,file5:05




％v_yuu0033
【大藏游星】
「没有」[n]





％v_sta0042
【史丹利】
「到这时就不要害羞了，反正总归会死，就说出来吧，我会对你班上的同学们保密的」[n]
^chara01,file5:06





　我从来没去过学校这种地方，至今为止接受的教育都是在家里进行的。[n]





　男人虽然笑眯眯的，却坚定地放下了一根手指，标示着无情的倒计时。还有四秒。[n]
^message,trans:cls




％v_yuu0034
【大藏游星】
「抱歉。确实没有，真的」[n]





　我无法满足他想看八卦的愿望，感到有些惭愧。[n]




％v_yuu0035
【大藏游星】
「不要说恋爱了，梦也好希望也罢，一切拥有自我意志的事，在我的人生里都是不被允许的」[n]





％v_sta0043
【史丹利】
「啊，是吗」[n]
^chara01,file5:08





　还有三秒，他弯下了自己的食指上端──[n]
^message,trans:cls





％v_sta0044
【史丹利】
「嗯？」[n]
^chara01,file5:07





　然后又重新竖了起来，还是剩下四秒。[n]





％v_sta0045
【史丹利】
「不，等等啊少年。刚才你说什么？拥有自己的意志是不被允许的？」[n]
^chara01,file5:08





％v_sta0046
【史丹利】
「这样的解释是行不通的吧，你啊，恋爱啊梦啊希望啊，全都是从自己的内心涌现出来，在自己的内心渐渐膨胀起来的冲动。要是自己有了那样的心情，别人从外界可是阻止不了的哦」[n]
^message,trans:cls
^chara01,file5:00




％v_yuu0036
【大藏游星】
「是这样呢」[n]





　因为被相当平淡无奇的大道理给说教了，脸上不由得露出了宽慰的微笑。[n]





　第二次倒数三秒。我知道在死亡迫在眉睫时，人可以达到能饶恕一切的宽大境界，这就是所谓的神之爱吧。[n]
^message,trans:cls





％v_sta0047
【史丹利】
「明明什么都不知道，你是想要这样笑话我吧？少年」[n]
^chara01,file5:06





％v_sta0048
【史丹利】
「嗯，虽然我确实不知道你到底有多么不幸之类的。嘛，这样也好。那我现在就不说那些漂亮话了，给你讲点实在的吧」[n]
^message,trans:cls
^chara01,file5:01





　还有两秒。我短暂的人生，就要在入室抢劫的凶恶强盗假充圣人的高谈阔论中闭幕了。[n]





％v_sta0049
【史丹利】
「喂，少年。要是因为得不到自由就自暴自弃的话，可就确确实实变成死人了哦。无论被多么不可理喻的限制约束到什么程度，是我的话，至少也要把名为自我这个最低限度的意志守护到底呀」[n]
^chara01,file5:00





％v_sta0050
【史丹利】
「意志哦，意志，自己想要这样做的意志。意志产生希望，希望孕育梦想，梦想改变世界啊」[n]
^message,trans:cls
^chara01,file5:05





％v_sta0051
【史丹利】
「不幸·不合理，不都很好嘛。障碍也好困难也罢，人们都会把其中的一大部分转化为自己的动力哦。从整体着眼的话，人生中可没有什么大敌之类的，无论什么都是必要的呢」[n]
^message,trans:cls
^chara01,file5:06





％v_sta0052a
【史丹利】
「你到底在与谁战斗呢？那个，就是自己吧」[n]
^message,trans:cls
^chara01,file5:01




％v_yuu0037
【大藏游星】
「…………」[n]





　被狠狠地教训了一通，也只是陈词滥调而已。事到如今已经产生不了什么共鸣或者触动了。[n]





　即使如此，在临死前一秒，这些毫无新意的话仍然如鲠在喉，让我的心里莫名焦躁起来。[n]





　说老实话，我有些生气。为什么我迄今为止的人生，非要被一个完全不了解我、擅自闯入别人家的强盗否定到这种程度不可呢。[n]
^message,trans:cls




％v_yuu0038
【大藏游星】
「虽然您这么说」[n]
^se01,file:gravel_65





％v_sta0053
【史丹利】
「时间到」[n]
^chara01,file5:01
^se01,file:SE037





　然而正当我开口打算反驳的时候──不如说男人终于等到我把嘴张开的时候──他故意使坏地弯下了最后一根手指。[n]





％v_sta0054
【史丹利】
「再见了，没有梦想的少年。来世见吧」[n]
^message,trans:cls
^chara01,file5:00
^music01,$fadeout




％v_yuu0039
【大藏游星】
「诶」[n]





　好不容易战胜了恐惧感，明明已经做好觉悟的，在最后的最后，只是因为一点点的不甘心，怀有留恋的声音在无意识中脱口而出。[n]





　我的遗言是完全暴露出日本人身份的「诶」。[n]





　多么残酷的人啊。[n]
^message,trans:cls





％v_sta0055
【史丹利】
「砰！」[n]
^sentence,$cut
^bg03,file:effect/ホワイトアウト,blend:add,speed:300
^se01,file:SE038,delay:500





　枪口喷出火舌，我死了──[n]
^sentence,fade:overlap:1500
^bg03,file:none
^bg01,file:none
^chara01,file0:none
^se01,file:none

















^include,fileend






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
