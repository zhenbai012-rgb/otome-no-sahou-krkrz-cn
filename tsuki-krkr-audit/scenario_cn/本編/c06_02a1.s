@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"偶像","6月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07d","花之宮瑞穂"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then





^include,allset






^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^message,show:false
^bg01,file:ev/MIZ04A
^music01,file:BGM11





\end





\cal,AVG_SceneOnSkip=0











































































％v_asa1212
【小仓朝日】
「兴趣还是有的」





％v_miz3091
【花之宫瑞穗】
「真的？」




％v_asa1213
【小仓朝日】
「但是我的立场是佣人，而且更重要的是我还有想在服装界获得成功的梦想，所以我不想朝着偶像这条路发展」





　我没有否定瑞穗大人的喜好，并以自己的立场为根据作出了现实的回答。我想这是最圆滑的回答方式了。





％v_miz3092
【花之宫瑞穗】
「那么我是不是可以理解成，比如想要穿之前说的那件衣服呢？」





　啊。





　失算了。如果我现在回答Yes的话，虽然不知会在何时，但我能够预见到在不远的将来她肯定会让我穿上那种叫『偶像服装』的玩意儿的。





　不过若是否定的话，可能会伤害到讨厌表里不一的人的瑞穗大人。我微微点头，表示出「是的，我想要穿上试试」的意思。





％v_miz3093
【花之宫瑞穗】
「哇哈，肯定……不，绝对会很合适。方格花纹的服装也很可爱，礼服式的好像也很合适。什么样的服装会让朝日高兴呢，真是期待」





　已经在决定让我穿些什么了！
^se01,file:SE811





％v_miz3094
【花之宫瑞穗】
「制服式的衣服设计也很不错，泳装似乎也很合适，朝日也有这方面的想法实在是太好了」





　制服和泳衣与其说是服装，倒不如说只是单纯的Cosplay了……





　事情说不定会变得有点麻烦啊？我正在这么想时，瑞穗大人好像注意到了我正一言不发，欢快的声音顿时停了下来。





％v_miz3095
【花之宫瑞穗】
「啊」





％v_miz3096
【花之宫瑞穗】
「对、对不起。我一个人在那儿瞎起劲……这是我的坏习惯」
^bg01,file:ev/MIZ04C





　虽然我觉得自己一直保持着笑容，但是瑞穗大人好像认为我在生气，所以开始用敬语向我道歉。





％v_miz3097
【花之宫瑞穗】
「完全没有去考虑朝日的想法……真是对不起」




％v_asa1214
【小仓朝日】
「啊啊，不是！没必要道歉啊。啊、啊啊那个，我刚刚的表情看起来是觉得很无聊的样子吗？完全没有那回事呀？啊啊，都是这张容易让人误会的脸不好！」






^se01,file:SE001,loop:2




％v_asa1215
【小仓朝日】
「让瑞穗大人不安的就是这张脸吗！这张脸吗！」





％v_miz3098
【花之宫瑞穗】
「啊啊怎么会，不要打如此漂亮的脸啊。但是感觉稍微有点好玩呢，哈哈」




％v_asa1216
【小仓朝日】
「真的吗？太好了」





　不过在那之后，瑞穗大人没有继续偶像服装的话题。





　她的表情看起来稍微有点不安，是在想些什么呢？
^se01,file:none





　但是我也不能去问理由，所以为了让瑞穗大人再次露出笑脸，我尽可能地把话题往明朗的方向转移。












^message,show:false
^music01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞ー廲,rep0:bg/EC02







^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
