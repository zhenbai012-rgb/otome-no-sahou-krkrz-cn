@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"序章　～我出生的那一天～","少年时代"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG34d","大蔵衣遠／スタンレー／梀惎偺曣"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^face,show:false
































































^message,$full01
^layout,"full"





　悲剧，大藏游星的一生。[n]





　最终章，第三幕。[n]





『死后的世界』[n]
^message,trans:cls






^message,show:false,trans:cls
^bg01,file:bg/BG34d











％v_sta0056
【史丹利】
「哟，看到了[rb,走马灯,美梦]了么？想死的少年」[n]
^message,trans:cls
^chara01,file0:スタンレー/,file1:STA_,file2:S_,file3:0_,file4:0_,file5:00
^music01,file:BGM31




％v_yuu0103
【大藏游星】
「…………」[n]





　立刻说不出话来。[n]





　脑海里一片空白，喉咙里也一阵干涩。[n]





　连支起横卧着的身体的力气都没有了。[n]





　只是一瞬间，全身的力气都像是被抽干了一样，自己也好像变成了一具空壳。[n]
^message,trans:cls





　然而只有心脏，仍然疯狂地鼓动到近乎疼痛。[n]




％v_yuu0104
【大藏游星】
「哈啊……哈啊……哈啊……」[n]
^message,trans:cls





　虽然没办法立刻理清现状，但只有一件事我可以确定。[n]





　我还活着。[n]





％v_sta0057
【史丹利】
「哎呀，不好意思吓了你一跳呢。可能因为太暗看不太清楚吧，不过这个可不是真枪，只是用手指比出来的枪而已。砰——！」[n]
^chara01,file5:05





％v_sta0058
【史丹利】
「哎呀，是不是被骗得很惨，有些生气啊？我最开始不就好好说了吗，没有拿着那种东西啊」[n]
^message,trans:cls
^chara01,file5:04





％v_sta0059
【史丹利】
「不过啊，这一跳还真是带感呢，少年。从今以后，要继续磨炼这项特技比较好哦。我感觉你很有天分，真是相当出色的过激反应呢」[n]
^message,trans:cls
^chara01,file5:05





　不对。[n]





　我避开了。[n]





　并不是由于惊吓而倒下的。[n]





　我在「枪」喷出火苗的瞬间，为了避开弹道，整个人用力向旁边跳开了。[n]
^message,trans:cls





　虽然不记得这是下意识的还是无意识的。[n]





　那个瞬间，不知为什么，我选择了活下去。[n]





　这是为什么呢。[n]





　为什么我会──[n]





％v_sta0060
【史丹利】
「哦，什么嘛少年，难得你拥有一样梦幻般的东西啊。让我见识下吧」[n]
^message,trans:cls
^chara01,file2:M_,file5:08
^se01,file:gravel_65





　脸就这样贴在地下室冰冷的地板上，我恍惚地看着他的鞋尖来到我眼前。[n]





％v_sta0061
【史丹利】
「哎呀，这个真不错！」[n]
^message,trans:cls
^chara01,file5:05
^se01,file:SE208





　头上响起「唰啦」划破空气的声音，那股温柔的香味拂过鼻腔。[n]
^se01,file:SE207





　就算看不见也知道，就算充满酒精的臭味，只有这个气息我能分辨出来。[n]





％v_sta0062
【史丹利】
「唔——嗯……是什么呢，这种能让胸口深处突然一紧的温柔感触，真好啊，太狡猾了。既不是技术也不是感觉呢，这个味道」[n]
^chara01,file5:04





％v_sta0063
【史丹利】
「让我来猜猜看吧，是爱着少年的某人送给你的东西吧，这个」[n]
^message,trans:cls
^chara01,file5:06





　尘埃飞舞着，用温柔的黑暗将我的身体包裹起来。[n]
^sentence,fade:rule:900:塤:$02
^bg01,file:bg/BG_bl
^chara01,file0:none





　空壳一般的躯体，好像渐渐被令人怀念的温暖填满了。[n]





　闭上眼睛，一片迷蒙的白色就在脑海中蔓延开来，覆盖掉了黑色的杂念。[n]
^sentence,fade:rule:700:wipe_13:$00
^bg01,file:bg/BG_wh





　回过神来，不知什么时候已经听不见那些残暴的吼叫和枪声了。[n]
^message,trans:cls
^music01,$fadeout_long





　好像那些暴徒已经从地上的金库和事务所中得到了满意的收获而离去了。[n]





　我听不见那些世俗的嘈杂声，摇摇晃晃地打起了瞌睡。[n]





　说起来，有多久没有好好睡过了呢。[n]
^message,trans:cls





　我周身被毛毯轻轻包裹起来，在那曼彻斯特的阁楼小屋中，仿佛睡在母亲的臂弯里。[n]











　场景转换。[n]
^sentence,fade:overlap:1200
^message,trans:cls
^bg01,file:none





　悲剧，大藏游星的一生。[n]





『走马灯R』[n]
^message,trans:cls






^message,show:true,trans:cls






^bg01,$base_bg,file:bg/BG_bl,show:true





^sentence,wait:click:500





^bg01,file:bg/BG33c,show:true,x:640,y:250,time:0




％v_yuu0097
【大藏游星】
「因为有女孩子被欺负了」[n]
^music01,file:BGM34,vol:100





　那个夜晚，一直住着的阁楼小屋。[n]





　打破了和母亲约定的我的记忆。[n]




％v_yuu0098
【大藏游星】
「在楼下有个小女孩被欺负了，哇哇地哭着……所以我，非常抱歉，就想要去帮助她」[n]
^message,trans:cls




％v_yuu0099
【大藏游星】
「因为我是个要为谁派上用场的孩子。不是为了自己，而是要为了别人而派上用场的孩子」[n]
^message,trans:cls




％v_yuu0100
【大藏游星】
「因为我是要变成这样出色大人的孩子，因为我是母亲大人这样祈愿着而生下的孩子，所以就自作主张这样想了──」[n]
^message,trans:cls




％v_yuu0101
【大藏游星】
「──回过神来已经打破了约定。母亲大人，真的非常对不起」[n]
^message,trans:cls





％v_y090030
【游星的母亲】
「游星……」[n]





　母亲空洞的瞳孔中，幽暗的颜色重新凝聚起来。[n]





％v_y090031
【游星的母亲】
「这种事……嗯，是这样啊……」[n]
^message,trans:cls





　声音恢复了原来的温柔。[n]





％v_y090032
【游星的母亲】
「嗯嗯，真的，你这是──」[n]
^message,trans:cls





　重新露出了笑容。[n]





％v_y090033
【游星的母亲】
「──这是做了一件非常好的事情呢」[n]





　然而泪水却止不住地越流越多。[n]




％v_yuu0110
【大藏游星】
「非常对不起」[n]
^message,trans:cls





　我继续重复着谢罪的话语，母亲却以沾满泪水的笑脸不停地左右摇头。[n]





％v_y090034
【游星的母亲】
「没关系，不需要道歉。妈妈才是，对不起啊。你并没有错，做了非常正确的事呢。可以挺起胸来哦」[n]





％v_y090035
【游星的母亲】
「你已经成为足以为别人派上用场的可靠的男孩子了，太好了，妈妈放心了呢」[n]
^message,trans:cls





　母亲带着嘶哑的哭腔这样在我耳边低语着，用力地抱紧了我。[n]
^effect,motion:墶徴寕
^se01,file:SE207





　那是会让人想要哭出来的温暖与柔软。[n]




％v_yuu0111
【大藏游星】
「母亲大人，非常感谢您」[n]
^message,trans:cls





　我也将母亲的身体用手臂环绕起来说道──[n]





　好像说了——又好像，没能说出来。[n]




％v_yuu0112
【大藏游星】
「我能出生在这间公馆里真的太好了，非常感谢您」[n]
^message,trans:cls





　不对。[n]





　不是这样，我没有这么说。虽然想要这么说，但是没有说出来。[n]




％v_yuu0113
【大藏游星】
「我能身为母亲大人的孩子，真的太好了。直到现在我都心存感激」[n]
^message,trans:cls





　不对，不是这样，我没能说出这句话。[n]





　这是什么，这是骗人的，这不是记忆而是愿望，是幻觉。[n]





　因为，其实那个时候，我并没有好好地向母亲道谢。[n]
^message,trans:cls





　因为，今生竟然会就此永别这种事，就算做梦也没有想过。[n]





　还以为分开居住后，偶尔也能见面。[n]
^message,trans:cls





　还以为努力攒旅费的话，一年还是能见面一次的。[n]





　还以为总有一天长大成人以后，就能继续两个人一起生活了。[n]





　所以那个时候，我并没有好好地向母亲道谢。[n]
^message,trans:cls





　所以我才想回到那一天对母亲说。[n]





　一直一直都很想说出来。[n]











　没能说出口的话语，想要传达的思念，一直一直都像秤砣一样沉重地压在我胸口。[n]
^message,trans:cls





　很重很重。[n]





　反正只要有机会，就算是幻觉也想要说出来。[n]





　想要竭尽全力喊出来。[n]




％v_yuu0114
【大藏游星】
「母亲大人！谢谢你！」[n]
^message,show:true,trans:cls,fontsize:30:30




％v_yuu0115
【大藏游星】
「非常感谢您生下了我！」[n]
^message,trans:cls






^message,trans:cls





　记忆中的母亲微笑着。[n]
^message,show:false,fontsize:24:24





　改变了过去的我也笑了。[n]




％v_yuu0116
【大藏游星】
「我！要成为能为谁派上用场的、出色的大人！」[n]
^message,show:false,trans:cls,fontsize:30:30




％v_yuu0117
【大藏游星】
「要像母亲大人一样每天都笑着活下去！」[n]
^message,trans:cls




％v_yuu0118
【大藏游星】
「来到这个世界我很幸福！」[n]
^message,trans:cls






^message,trans:cls





％v_y090036
【游星的母亲＠声音】
「谢谢你」[n]
^message,show:false,fontsize:24:24





　不是对不起。[n]
^music01,file:none





　母亲第一次──[n]





　对我说了谢谢。[n]
^message,trans:cls






^message,trans:cls
^bg01,file:bg/BG_bl





　场景转换。[n]





　悲剧，大藏游星的一生。[n]





　最终章，最终幕。[n]





『生还』[n]
^message,trans:cls






^message,show:false,trans:cls





^sentence,wait:click:500





^bg01,$base_bg,file:bg/BG34d





％v_sta0064
【史丹利】
「少年、少年」[n]
^message,trans:cls
^effect,motion:墶梙傟
^chara01,file0:スタンレー/,file1:STA_,file2:M_,file3:0_,file4:0_,file5:02,show:false
^music01,file:BGM91





　身体被粗鲁地摇晃着。[n]





％v_sta0065
【史丹利】
「快点起来吧。危机过去了，救兵到了」[n]
^effect,motion:墶徴寕
^chara01,file5:00





　正如他所说的那样，从远处传来了巡逻车的警笛声。[n]





　好像已经是早晨了。[n]
^chara01,show:true




％v_yuu0119
【大藏游星】
「非常抱歉……我失礼了……」[n]
^message,trans:cls





　我睁开了眼睛。[n]





　好像盖着浸染着母亲体香的夜色毛毯，不知不觉中就睡着了。[n]
^message,trans:cls





　虽然只是连十分钟都不到的短暂假寐，不可思议地醒来后感觉并不坏。[n]





　甚至有种摆脱了心魔一样的感觉。[n]





％v_sta0066
【史丹利】
「哎呀，从各种方面来说今晚都很令人愉快呢。你不这么觉得吗，少年？」[n]
^message,trans:cls
^chara01,file5:05




％v_yuu0120
【大藏游星】
「不觉得」[n]





　我就这么躺着，斩钉截铁地回答。[n]





　不过。[n]
^message,trans:cls




％v_yuu0121
【大藏游星】
「不过……总觉得，这是有意义的一夜，可能也说不定」[n]





％v_sta0067
【史丹利】
「啊，是吗，那就够了」[n]
^chara01,file5:08





　他把我的话盖过去，百无聊赖地打开手机。[n]
^se01,file:SE649B,loop:4





％v_sta0068
【史丹利】
「还是没有信号吗……哎呀哎呀，真想快点对把我叫到这种地方的损友衣远说句话，哪怕说一句抱怨的话也好」[n]
^chara01,file5:07




％v_yuu0122
【大藏游星】
「…………」[n]
^message,trans:cls





　原来如此，他好像并不是凶恶的强盗团伙的同伴，只不过是大藏家的客人而已。[n]




％v_yuu0123
【大藏游星】
「物以类聚」[n]





　我把脸埋进毛毯里，嘟哝着樱之国度的成语。[n]
^se01,file:SE207





％v_sta0069
【史丹利】
「说起来，你啊，还不起来吗？」[n]
^message,trans:cls
^chara01,file5:01




％v_yuu0124
【大藏游星】
「如果您能允许的话。不好意思，在这里发生了各种各样的事，我很累了」[n]





％v_sta0070
【史丹利】
「啊啊，什么，你还想死吗？」[n]
^chara01,file5:08




％v_yuu0125
【大藏游星】
「…………」[n]
^message,trans:cls
^bg01,show:false
^chara01,show:false





　我闭上了眼睛，然后睁开。[n]




％v_yuu0126
【大藏游星】
「不」[n]
^message,trans:cls
^bg01,show:true
^chara01,file5:03,show:true




％v_yuu0127
【大藏游星】
「我想活下去」[n]
^message,trans:cls





％v_sta0071
【史丹利】
「啊，是吗」[n]
^chara01,file5:08





％v_sta0072
【史丹利】
「…………」[n]
^message,trans:cls
^chara01,file5:07





％v_sta0073
【史丹利】
「嗯，这不是很好嘛。想这样做、想变成这样的这种想法，当这种想法在你心中萌生的那一刻，它就不是别人的东西了。这正是被称为你的意志的东西哦，少年」[n]
^message,trans:cls
^chara01,file5:04





％v_sta0074
【史丹利】
「嘛、虽然『想活下去』这种东西要是称作梦想或者希望的话，稍微有点草率……从这里开始慢慢来吧」[n]
^message,trans:cls
^chara01,file5:03





　梦想或者希望。[n]





　居然拥有那种近乎妄想的东西，我也会有这么一天吗。[n]
^bg01,file:bg/BG34d





％v_sta0075
【史丹利】
「少年现在已经踏出了第一步，无论什么事，虽然最初的一步都是步履沉重的，但是顺着这个势头，第二步第三步就不成问题啦」[n]
^message,trans:cls
^chara01,file5:00











％v_sta0076
【史丹利】
「嘛，虽然如此，第五步会绊一跤，第十步还会骨折呢」[n]
^chara01,file5:06





　真是个会幸灾乐祸地说些不吉利话的人。[n]





％v_sta0077
【史丹利】
「那么，喝一点没关系吧？」[n]
^message,trans:cls
^chara01,file5:05





　我抬头看着地下室的屋顶。[n]





％v_sta0078
【史丹利】
「那么少年，你先来吧。我也要向着我的梦想和希望，在那没有终点的漫漫长路上踏出几百步了」[n]
^chara01,file5:04











　他擅自拿了一瓶瓶装红酒，朝通往地面的楼梯走去。[n]




％v_yuu0128
【大藏游星】
「那个」[n]
^message,trans:cls





　我站了起来。[n]




％v_yuu0129
【大藏游星】
「非常感谢您，Monsieur·史丹利」[n]





％v_sta0079
【史丹利】
「喂喂，我们不是共度了一夜的同伴嘛，为了加深友谊就叫我让吧。那么，年轻的朋友，你的名字是？」[n]
^chara01,file5:05




％v_yuu0130
【大藏游星】
「游星。大藏游星」[n]
^message,trans:cls





　虽然哥哥可能会觉得不太合适，但我还是说出了那个名字。因为想说就说了，这是我的意志。[n]





％v_sta0080
【史丹利】
「原来如此，是这样啊」[n]
^chara01,file5:06
^se01,file:SE206





　让打了个响指。[n]





％v_sta0081
【史丹利】
「那么，对那个总板着脸的哥哥保密，作为与我的新友人相遇的纪念，送你一个礼物吧。游星，那里有张便条吧」[n]
^message,trans:cls
^chara01,file5:04





　在工作用的办公桌上，有一张随随便便折起来的办公用纸。[n]





％v_sta0082
【史丹利】
「别看我这样，其实还是相当有文采的呢。不过很遗憾，现代文坛还不能理解我深邃的思想」[n]
^chara01,file5:03




％v_yuu0131
【大藏游星】
「什么啊，这是」[n]





％v_sta0083
【史丹利】
「什么呢……刚才你在想内容对吧？这是你的遗书哦」[n]
^message,trans:cls
^chara01,file5:02




％v_yuu0132
【大藏游星】
「我的？」[n]





％v_sta0084
【史丹利】
「啊啊，游星之前想的好像是一些无聊的文句，所以我就替你写出来了。要一直好好保管到你变成老爷爷死掉的那天哦。再见啦」[n]
^chara01,file5:06





^chara01,file0:none
^music01,file:none,time:2000





　伴随着楼梯上响起的金属声，让走出了地下室。[n]
^message,trans:cls
^se01,file:SE713,vol:200





　四周安静下来，突然觉得有些寂寞。[n]





　然后，这种名为寂寞、一度死去的感情，现在被我饶有兴致地感受着。[n]





　是因为我死过一次，脱胎换骨了吗。[n]
^message,trans:cls
^se01,file:SE713,vol:0,time:5000





　有所改变真的好吗。[n]





　不，我想要改变。[n]





　这是我的意志。[n]





　我一边强烈地祈愿着，一边打开了那份遗书。[n]
^message,trans:cls





　在遥远未来的某一天，终尽天年的我，要传达给留下来的重要之人的最后一句话。[n]





　生于鸟笼之中的我，冒冒失失地度过乱七八糟的一生，在筋疲力尽的终点所说出的最后的话。[n]
^se01,file:SE654,vol:200





『啊啊真愉快呢！』[n]
^message,show:false,trans:cls,fontsize:36:36
^music01,file:BGM90





^message,trans:cls





　只有一句以龙飞凤舞的笔迹写下的话。[n]
^message,show:false,fontsize:24:24





　现在，我一生的基调，就这样被突然邂逅的年长友人定下来了。[n]





　为了不让遗书蒙羞，我想我不得不愉快地生活下去了。[n]




％v_yuu0133
【大藏游星】
「让！」[n]
^message,trans:cls,fontsize:36:36
^se01,file:SE714,vol:200





^message,trans:cls





　我追在他后面，快步踏上了台阶。[n]
^message,show:false,fontsize:24:24





　为什么呢，道谢的话已经说过了。[n]
^se01,vol:0,time:3000





　这样啊，我想起来了。[n]





　这就是在与朋友分别时会感觉到的，名为依依不舍的感情。[n]





％v_sta0085
【史丹利】
「呀，又见面了呢游星」[n]
^message,trans:cls
^chara01,file0:スタンレー/,file1:STA_,file2:M_,file3:0_,file4:0_,file5:05





　让站在楼梯的最上层。[n]





　简直就像在等着我追上来──[n]





　不——不是这样。[n]
^message,trans:cls
^music01,$fadeout
^se01,file:SE134





％v_aeo0018
【大藏衣远】
「哼……好久不见了，母狗的儿子」[n]
^message,trans:cls
^chara01,file5:08
^chara02,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:03,x:940
^music01,file:BGM05,vol:100





　将与他会合的人，来到了这里。[n]





％v_sta0086
【史丹利】
「游星，据我所知，从今以后，你将走上某条道路」[n]
^message,show:true,trans:cls
^chara01,file5:01




％v_yuu0134
【大藏游星】
「诶？」[n]





％v_sta0087
【史丹利】
「这条道路漫长而艰险，却风光旖旎，而且我也在那条路的前方。如果你将这条路作为自己毕生的选择，虽然可能比较远，不过总有一天会来到我所在的地方吧。到那时就用这瓶酒干杯吧」[n]
^chara01,file5:00





％v_aeo0019
【大藏衣远】
「闭嘴，史丹利」[n]
^message,trans:cls
^chara01,file5:09
^chara02,file2:M_,file5:06





^sentence,wait:click:300
^chara01,x:390,time:300
^chara02,x:890,time:300





^chara02,pri:580





^sentence,wait:click:300
^chara01,motion:傉傞傉傞,speed:300
^chara02,x:640,time:300





　然后哥哥站到了我与让中间。[n]
^chara01,file2:S_,file5:02





％v_aeo0020
【大藏衣远】
「搞成这幅有损大藏家名声的邋遢样子，你这家伙在做什么」[n]
^message,trans:cls
^chara02,file5:01




％v_yuu0135
【大藏游星】
「是，我觉得自己有些脱胎换骨了」[n]





　我将本质答了出来。[n]




％v_yuu0136
【大藏游星】
「欢迎来到博纳，哥哥大人。您到这里来有何贵干呢，是工作呢，还是观光呢」[n]
^message,trans:cls





％v_aeo0021
【大藏衣远】
「来把你这家伙从母亲手中夺走」[n]
^chara02,file5:03




％v_yuu0137
【大藏游星】
「哈……？」[n]





^sentence,wait:click:300





％v_aeo0022
【大藏衣远】
「立刻准备出发，母狗的儿子。我大藏衣远，要考验你的才能。目的地是……吾等的祖国，日本！」[n]
^message,trans:cls
^chara01,file0:none
^chara02,file5:07
^se01,file:SE207




％v_yuu0138
【大藏游星】
「日、日本……？我吗……？诶……？」[n]
^message,trans:cls




％v_yuu0139
【大藏游星】
「诶？诶诶！诶诶诶诶诶！？」[n]
^sentence,$cut
^message,show:false,trans:cls,fontsize:30:30




％v_yuu0140
【大藏游星】
「诶诶诶诶诶诶诶诶诶诶诶诶诶诶诶──！？」[n]
^sentence,$cut
^message,$font30,show:true,fontsize:36:36
^effect,motion:僒僀儞怳摦





　我的──[n]
^message,$fontdef,trans:cls
^music01,$fadeout_long





　我的一段新人生，就以有点反应过激的方式开始了。[n]





　场景转换。[n]
^sentence,fade:overlap:1200
^message,trans:cls
^bg01,file:none
^effect,file:none
^chara02,file0:none
^se01,file:none





　朋友们，鼓掌吧，悲剧结束了。[n]





^message,show:false






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞ー廲,rep0:bg/EC02






^sentence,fade:catch
^bg04,file:none,rep0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
