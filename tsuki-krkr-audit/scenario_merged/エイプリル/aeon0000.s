@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootApril.s"
\cal,_SelectFile = "Scenario\selectApril.s"


































^checkpoint,0
^savescene,"『衣遠兄様の華麗なる一日（０時～）』","日付不定"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG32a","大蔵衣遠／小倉朝日／大蔵りそな／秘書Ａ"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end
















^include,allset


























































^sentence,fade:overlap:500
^bg01,file:cutin/CUTa000
^se01,file:SE155

















^sentence,wait:click:1500





















































^sentence,fade:overlap:2000,wait:click:2000
^bg01,file:bg/BG_wh

































^sentence,fade:overlap:1500,wait:click:1500
^bg01,file:bg/BG32a
^music01,file:BGM30

































％ap_v_asa0001
【小倉朝日＠大蔵遊星】
「ひとを幸せにするには、自分も幸せになることが大事なのだと気付きました」
^chara02,file0:朝日/,file1:ASA_,file2:S_,file3:6_,file4:1_,file5:01,id:小倉朝日
^face,file:朝日/ASA_F_6_1_01
















％ap_v_asa0002
【小倉朝日＠大蔵遊星】
「僕がお兄様の為になるのなら、あなたから愛されたいと思います」
^chara02,file5:03
^face,file:朝日/ASA_F_6_1_03
















％ap_v_aeo0001
【大蔵衣遠】
「図に乗るな雌犬の子！　俺が貴様を愛するだと？　天地がひっくり返っても有りえない！」
^chara01,file0:大蔵衣遠/,file1:AEO_,file2:M_,file3:0_,file4:0_,file5:06,show:false
















％ap_v_aeo0002
【大蔵衣遠】
「俺は貴様を手に入れるだけだ！　貴様が俺に施せるものなど何もない、ただ俺が一方的に与えるだけだ！」
^chara01,file5:07
















^message,show:false
^effect,motion:フラッシュ点滅2
^chara01,show:false
^chara02,file5:15
^music01,file:none
















^sentence,fade:rule:300:集中_中央
^bg03,file:bg/BG_wh
















^effect,motion:フラッシュ点滅
^chara02,show:false
^se01,file:SE015
















^sentence,fade:rule:300:集中_中央
^effect,motion:サイン振動
^bg03,file:none

































％ap_v_asa0003
【小倉朝日＠大蔵遊星】
「う……けほっ」
^chara02,file5:12
^face,file:朝日/ASA_F_6_1_12
^se01,file:none
















％ap_v_aeo0003
【大蔵衣遠】
「愛してほしいなどと、その声と顔で口にするとは……まるで本当にあの雌犬だ」
^sentence,wait:click:11487
^chara01,file2:S_,file5:06

































^sentence,fade:anime:1500:アニメーション/シャッター昼_縦,wait:click:1500
^message,show:false
^bg01,file:bg/BG_bl


















































^se01,file:SE420,loop:infinity,vol:50

































％ap_v_aeo0004
【大蔵衣遠】
「ちっ、腹立たしい。なにが愛されたいだ、雌犬の子めが」
















％ap_v_aeo0005
【大蔵衣遠】
「よもや何かしら画策する気力などないだろうが……」
^chara01,file5:09
















％ap_v_aeo0006
【大蔵衣遠】
「…………」
^chara01,file5:02
















％ap_v_aeo0007
【大蔵衣遠】
「おい。遊星が外部の者と接触している様子はないのだな」
^chara01,file5:01

































％ap_v_his0001
【秘書Ａ】
「はっ。社長のお申し付け通り、弟君は我々で監視……あ、いえ、見守らせていただいております」
















％ap_v_aeo0008
【大蔵衣遠】
「やつの通信記録はすべてこちらにも回せ。念のため、俺が直接確認しよう」
^chara01,file5:03
















％ap_v_his0002
【秘書Ａ】
「かしこまりました」
















％ap_v_aeo0009
【大蔵衣遠】
「まったく家名の恥だ、愚かなる弟め。いっそ大蔵の後継者たりえぬ、女として生まれてくれば良かったものを」
^chara01,file5:09
















％ap_v_aeo0010
【大蔵衣遠】
「尤も、雌犬の子がまた雌ならば、親娘ともに同じ運命を辿っていただろうがな。ククク……クハハハハ！」
^chara01,file5:03
















【秘書Ａ】	
「…………」
















％ap_v_his0003
【秘書Ａ】
「（後部座席で笑ってるよ……怖わぁ）」

















^message,show:false
















^sentence,fade:anime:1500:アニメーション/シャッター昼_縦,wait:click:1500
^bg01,file:bg/BG32a
^se01,file:none

















^sentence,fade:rule:800:wipe_14:$00,wait:click:800
^bg02,file:bg/BG_wh
















^sentence,fade:rule:800:wipe_14:$00,wait:click:800
^bg02,file:none
^bg01,file:bg/BG30g
















^sentence,fade:rule:800:wipe_06:$00,wait:click:800
^bg02,file:bg/BG_wh

















^sentence,fade:rule:800:wipe_06:$00,wait:click:800
^bg02,file:none
^bg01,file:bg/BG32b
^chara02,file5:00,show:true
















％ap_v_asa0004
【小倉朝日＠大蔵遊星】
「よかった……さすがに監視役のひとは消えてくれた」
^music01,file:BGM11
















％ap_v_asa0005
【小倉朝日＠大蔵遊星】
「と言っても電話は取りあげられてるし……ＰＣはネットが繋がってるけど、どうせ管理されてるだろうから迂闊なことは出来ないな。お兄様のことだから、履歴もキャッシュも全部確認しそうな気がする」
^sentence,fade:cut
^chara02,file5:04
















％ap_v_asa0006
【小倉朝日＠大蔵遊星】
「悔しいから適当にリンクを踏みまくって、無駄にログを増やしとこっと。えいえいえい」
^sentence,wait:click:9514
^chara02,file5:09
















^music01,file:none

















^message,show:false
















^sentence,fade:anime:1500:アニメーション/シャッター夜_縦,wait:click:1500
^bg01,file:bg/BG30g
^chara02,show:false

































^sentence,fade:rule:800:wipe_14:$00,wait:click:800
^bg02,file:bg/BG_wh
















^sentence,fade:rule:800:wipe_14:$00,wait:click:800
^bg02,file:none
^bg01,file:bg/BG30h

















^sentence,fade:rule:800:wipe_06:$00,wait:click:800
^bg02,file:bg/BG_wh
















^sentence,fade:rule:800:wipe_06:$00,wait:click:800
^bg01,file:bg/BG15c
^bg02,file:none




















































％ap_v_aeo0012
【大蔵衣遠】
「ん、もうこんな時間か。学院に長居し過ぎたな、そろそろ戻らねば──」
^chara01,file5:01
^music01,file:BGM34
















％ap_v_aeo0013
【大蔵衣遠】
「──いや、遊星の通信記録が届いていたな。念のため確認しておくか」
^chara01,file5:02

















^sentence,fade:cut
^bg02,show:false,scalex:10,scaley:10
^se01,file:SE673,loop:true
















^bg02,file:cutin/CUT9000,show:true,scalex:100,scaley:100,time:200
















％ap_v_aeo0014
【大蔵衣遠】
「ほう？　随分と熱心にウェブの海を掛けずり回っていたと見える。ククク、愚かなる弟がいったい何を調べたのやら……ダイナマイトの作成法か？　巨万の富の築き方か？」
^chara01,file5:03
















％ap_v_aeo0015
【大蔵衣遠】
「何を知ったところで無駄な足掻きよ。遊星、傍流の貴様がその卑しき運命を変えたくば、正統なる大蔵を継ぐさだめのこの俺の、愚かなる弟として人生をやり直すしかないのだ！　ククク、クハハハハハハ──」
^chara01,file5:04
















％ap_v_aeo0016
【大蔵衣遠】
「──ハアあッ！？」
^sentence,wait:click:1835
^message,fontsize:36:36
^effect,motion:サイン振動
^textani,motion:テキスト振動継続
^chara01,file5:07
^music01,file:none
^se01,file:none
















^sentence,fade:rule:100:集中_中央
^message,show:false
^bg03,file:bg/BG_wh

































^camera,az:925,texfilter:linear
^sentence,fade:cut,wait:click:10
^bg01,file:cutin/APZZZ01
^bg02,file:none
^bg03,file:none
















^camera,az:0,time:700,move:outquart
^sentence,wait:click:700
















^camera,$reset,texfilter:linear
^sentence,wait:click:1000
^se01,file:SE811


































^sentence,wait:click:1000
















％ap_v_aeo0017
【大蔵衣遠】
「……！」
^message,fontsize:24:24
^textani,motion:テキスト振動

















^message,show:false
^bg01,file:none
















^sentence,fade:cut
^bg01,file:effect/強調小拡大1a,rep0:cutin/APZZZ02
^se01,file:SE811


































^sentence,wait:click:1000
















％ap_v_aeo0018
【大蔵衣遠】
「…………！」
^textani,motion:テキスト振動
^chara01,file5:06

















^message,show:false
^bg01,file:none
















^sentence,fade:cut,wait:click:1500
^bg01,file:effect/強調大拡大1a,rep0:cutin/APZZZ03
^se01,file:SE812

















^camera,ax:-420,ay:240,zoomx:300,zoomy:300,time:300,texfilter:linear
^sentence,wait:click:800
















^camera,ax:-10,ay:240,time:2000,move:outquart
^sentence,wait:click:1500

















^camera,$reset,time:300,texfilter:linear
^sentence,wait:click:800
^bg01,file:effect/強調大拡大1a,rep0:cutin/APZZZ03
















％ap_v_aeo0019
【大蔵衣遠】
「………………！」
^textani,motion:テキスト振動
^chara01,file5:07

































^message,$font36

































％ap_v_aeo0020
【大蔵衣遠】
「なんだこれはァァァ──ッ！」
^message,fontsize:36:36
^effect,motion:振動
^textani,motion:テキスト振動継続
^music01,file:BGM20
^se01,file:SE149

































^sentence,fade:cut
^bg01,file:bg/BG15c
^effect,motion:縦揺れ
^se01,file:SE118
















％ap_v_his0004
【秘書Ａ】
「社長っ！？　いかがなさいました！？」
^message,$fontdef
^textani,motion:def
















％ap_v_aeo0021
【大蔵衣遠】
「おい、何だこのインモラルな検索ワード群は。これをあの遊星が検索したというのか」
^chara01,file5:06
















％ap_v_his0005
【秘書Ａ】
「は？　もちろん遊星様は部屋にお一人でしたから、他の何者かがということは有りえませんが、いったい……なになに、駄目だよお兄ちゃん僕たち男の子……」
















^sentence,fade:rule:2000:wipe_12:$00,wait:click:2000
^message,show:false
^bg02,file:bg/BG_wh
^bg03,file:effect/集中線1
^se01,file:SE031
















^bg03,file:none
^bg02,file:none
^se01,file:none
















％ap_v_aeo0022
【大蔵衣遠】
「屑がァァァ！」
^message,fontsize:30:30
^effect,motion:サイン振動
^chara01,file5:07
^se02,file:SE015
















％ap_v_his0006
【秘書Ａ】
「ひっ……」
^message,fontsize:24:24
















％ap_v_aeo0023
【大蔵衣遠】
「だ、誰が見ていいと言った！　ましてや誰が音読していいと言った！　他人のプライバシーを侵すなど衆愚の行いだ、恥を知れ俗物！　俺の前から失せろ、屑がッ！」
^se02,file:none

































^se01,file:SE231
















％ap_v_his0007
【秘書Ａ】
「（あんたに言われたくねえよ、恐わぁ）」

































％ap_v_aeo0024
【大蔵衣遠】
「くっ、なんだこれは。どういうつもりだ……もしや遊星め、この兄自らがログを調べると知って、かくもおぞましい[rb,精神攻撃,マインドトラップ]を？」
^chara01,file5:06
^se01,file:none
















％ap_v_aeo0025
【大蔵衣遠】
「しかし、待て……いまの腑抜けたあやつに、果たして反骨の気概などあろうか。俺への恭順を誓い、愛されたいなどとまでほざいた、あの愚かなる弟に……」
^chara01,file5:09
















％ap_v_aeo0026
【大蔵衣遠】
「では……よもやこれは、あの愚かなる弟の偽らざる本心！？　馬鹿な……」
^chara01,file5:08
















％ap_v_aeo0027
【大蔵衣遠】
「愛されたい……愛してほしい……馬鹿な、こういう意味だったとでも言うのか……兄と弟……禁断の……駄目だよお兄ちゃん……」
^chara01,file5:06

































^se01,file:SE235
















％ap_v_his0008
【秘書Ａ】
「社長？　なにが駄目とおっしゃいまし……」
















^sentence,wait:click:300
^effect,motion:フラッシュ点滅
















％ap_v_aeo0028
【大蔵衣遠】
「屑がァァァ！」
^message,fontsize:30:30
^effect,motion:振動
^chara01,file5:07
^se02,file:SE015
















％ap_v_his0009
【秘書Ａ】
「ひいぃぃぃ！」
^se01,file:SE019
















％ap_v_aeo0029
【大蔵衣遠】
「お、おのれ、忌まわしき雌犬め！　死してなおこの俺を惑わすとは、呪うべき毒婦の遺伝子！　親子揃って、どこまでも我が覇道に立ちふさがるつもりか！」
^message,fontsize:24:24
^chara01,file5:16
















％ap_v_his0010
【秘書Ａ】
「社長、ひょっとして熱でもおありでは？　少々お顔が上気していらっしゃる御様子で……」
















^se02,file:SE314
^se01,file:none
















％ap_v_aeo0030
【大蔵衣遠】
「屑が！　あらぬことをほざくな、凡人。この大蔵衣遠、駄目だよお兄ちゃんごときで頬を染めるほど惰弱な精神は持ちあわせておらぬわ！」
^effect,motion:縦衝撃
^chara01,file5:07
















％ap_v_aeo0031
【大蔵衣遠】
「ふン、まあいい、このまま床に入っては夢見が悪そうだ。対策を考えるのは明日以降にしよう」
^chara01,file5:03
^se02,file:none
















％ap_v_his0011
【秘書Ａ】
「社長、明日の起床時刻は？」
















％ap_v_aeo0032
【大蔵衣遠】
「ふむ、６時だ。６時にクルマを回せ」
^chara01,file5:02
















％ap_v_his0012
【秘書Ａ】
「はっ。畏まりました、お兄ちゃん」
















^effect,motion:縦衝撃
^se01,file:SE314
















％ap_v_aeo0033
【大蔵衣遠】
「屑がァァァ！」
^chara01,file5:06
















％ap_v_aeo0034
【大蔵衣遠】
「まったく、気色の悪い。これも奴が気色の悪い格好をしていたためだ。まるであの雌犬のような声、姿で……ちっ、忌々しい……」
^chara01,file5:09
^music01,file:none,time:5000
^se01,file:none


















































^include,longend

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
