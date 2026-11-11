@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootApril.s"
\cal,_SelectFile = "Scenario\selectApril.s"


































^checkpoint,0
^savescene,"『衣遠兄様の華麗なる一日（２０時～）』","日付不定"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG32c","大蔵衣遠／小倉朝日／大蔵りそな"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end
















^include,allset











































































^bg01,file:bg/BG32c
^chara03,file0:大蔵りそな/,file1:RES_,file2:S_,file3:0_,file4:0_,file5:00,x:$center
^music01,file:BGM11
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦

































％ap_v_res0038
【大蔵りそな】
「お帰りなさい。ずいぶんゆっくりとしたお帰りですね」
















％ap_v_aeo0160
【大蔵衣遠】
「フン、貴様たちになんと言われようと、ここは俺の知る世界ではない。それ故に、この妹から情報を入手していた。その分だけ時間が掛かったに過ぎない」
^chara01,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:03,show:false,x:$left
















％ap_v_res0039
【大蔵りそな】
「とか言いつつ、お互いにお互いの気持ちを確かめあう、甘酸っぱい学生のような話でもしてたんじゃないですか」
^chara03,file5:09
















％ap_v_aeo0161
【大蔵衣遠】
「くだらないことを口にするな」
^chara01,file5:01
















％ap_v_res0040
【大蔵りそな】
「どうせ、こういう――」
^chara03,file5:04


















































^sentence,fade:anime:500:アニメーション/3DTile,wait:click:500
^message,show:false
^bg01,file:bg/BG28b
^bg02,file:bg/BG_wh
^chara03,show:false

































^chara03,x:$c_left,time:10
















％ap_v_aeo0162
【大蔵衣遠】
「おまえは何故男子からの誘いを断る？　人気があるのだろう？」
^sentence,fade:anime:500:アニメーション/3DTile,wait:click:500
^bg02,file:none
^chara01,file5:03,show:true,x:$c_right
^chara02,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:1_,file5:00,id:朝日,x:$c_left
















％ap_v_asa0123
【小倉朝日＠大蔵朝日】
「からかわないでください。まだ特定の方とお付きあいするつもりはありません」
^chara02,file5:09
















％ap_v_aeo0163
【大蔵衣遠】
「それでも好意ある相手なら少しはその心も動くだろう。どのような男なら認める？」
^chara01,file5:00
















％ap_v_asa0124
【小倉朝日＠大蔵朝日】
「そ、それは……兄妹でこのような会話はよくありません。それもお兄様は私の通う学院の教師です。お許しください」
^chara02,file5:34
















％ap_v_aeo0164
【大蔵衣遠】
「では教師として振舞った方が良いだろうか？　今日はもうおまえの兄とはしては接しない」
^chara01,file5:04
















％ap_v_asa0125
【小倉朝日＠大蔵朝日】
「ひ、ひどいです！　で、でも私の好みは……そういう酷いところも含めて、お兄様、です……」
^chara02,file5:22
















％ap_v_aeo0165
【大蔵衣遠】
「フン、気分は悪くない――」
^chara01,file5:13

















^sentence,fade:anime:500:アニメーション/3DTile,wait:click:500
^message,show:false
^bg02,file:bg/BG_wh
^chara01,show:false
^chara02,show:false

































^sentence,fade:anime:500:アニメーション/3DTile,wait:click:500
^bg01,file:bg/BG32c,imgfilter:none
^bg02,file:none
^chara01,imgfilter:none
^chara02,imgfilter:none
^chara03,show:true

































％ap_v_res0041
【大蔵りそな】
「とかそういう、自分で言ってて妹の顎が、がくがくになる会話でもしてたんでしょう」
















^chara02,x:$c_right,time:10
















％ap_v_aeo0166
【大蔵衣遠】
「カマをかけようとしているのなら無駄だ。この俺にその手の誘導尋問は通じない」
^chara01,file5:03,show:false
















^camera,ax:190,ay:-65,zoomx:150,zoomy:150,time:300,move:outquart,texfilter:linear
^sentence,fade:cut,wait:click:300
^chara02,file5:32,show:true
















％ap_v_asa0126
【小倉朝日＠大蔵朝日】
「そっ、そんにゃっ！　そんにゃこと、な、ななな、どこで見てたの！？」
^chara02,motion:ぶるぶる永久,speed:200
^se01,file:SE221,loop:true
















^camera,ax:-111,ay:42,zoomx:120,zoomy:120,time:300,move:outquart,texfilter:linear
^sentence,wait:click:300
^chara02,motion:0
^se01,file:none
















％ap_v_res0042
【大蔵りそな】
「兄にカマなんてかけません。敵の弱点を叩くのは戦いの常道、狙うなら姉を狙うに決まってるでしょう」
^chara03,file5:09
















％ap_v_aeo0167
【大蔵衣遠】
「クク、妹よ……貴様は俺が知るよりも賢かったようだ。よく弱点を見抜いたものだ」
^camera,$reset,time:300,move:outquart,texfilter:linear
^sentence,wait:click:300
^chara01,file5:05
















％ap_v_aeo0168
【大蔵衣遠】
「だがこの俺が怒りのあまり、実力行使に出るところまでは予想ができていなかったようだ。脳天と顎を同時に叩き割られるのと、鼻と後頭部を同時に叩き潰されるのと、好きな運命を選べ」
^chara01,file5:06
















^sentence,fade:cut
^chara03,file5:06
















％ap_v_res0043
【大蔵りそな】
「待ってください。それは怒りのあまりというより、ただの照れ隠しでしょう。妹、一人で夕食を用意して待っていたんですから許してください」
^chara03,motion:ぶるぶる永久,speed:200
^se01,file:SE221,loop:true
















^chara03,motion:0
^se01,file:none
















^sentence,fade:cut
^chara02,file5:16
















％ap_v_asa0127
【小倉朝日＠大蔵朝日】
「えっ、夕食？　りそなが？」
^chara02,motion:ぷるぷる,speed:200
















％ap_v_res0044
【大蔵りそな】
「はい。愛情たっぷりイベリコ豚のとんかつに、滋賀のしじみを使ったお味噌汁を作りました。妹、滅多に料理なんてしないんですが、今日はなんだか兄の調子が面白いので特別です」
^chara03,file5:00
















％ap_v_aeo0169
【大蔵衣遠】
「クク……とんかつとはな。悪くない」
^chara01,file5:03
















％ap_v_asa0128
【小倉朝日＠大蔵朝日】
「いっつも夕ごはんを作るのは私の役目なのに……」
^chara02,file5:04

































％ap_v_res0045
【大蔵りそな】
「だって今から作った場合、食べるのは２１時になるじゃないですか。ゆっくり帰ってきた姉が悪いんです」
^chara03,file5:05
















^sentence,fade:cut
^chara02,file5:05
















％ap_v_asa0129
【小倉朝日＠大蔵朝日】
「私にもなにか手伝わせて。一品だけでもいいから」
^camera,ax:101,ay:-51,zoomx:120,zoomy:120,time:500,move:outquart,texfilter:linear
^sentence,wait:click:500
^chara02,x:765,time:200
















％ap_v_res0046
【大蔵りそな】
「好きにすればいいんじゃないですか。作ってる間に私たちの夕食は済んでしまいそうですけど」
^camera,ax:-111,ay:14,time:300,move:outquart,texfilter:linear
^sentence,wait:click:300
^chara03,file5:08
















％ap_v_aeo0170
【大蔵衣遠】
「俺は腹が減った。今すぐに食べる」
^camera,$reset,time:300,move:outquart,texfilter:linear
^sentence,wait:click:300
^chara01,file5:00
















％ap_v_asa0130
【小倉朝日＠大蔵朝日】
「そんな。うう、私だって今日は腕によりをかけて作ろうと思ってたのに」
^chara02,file5:12

































^sentence,fade:rule:800:wipe_14:$00,wait:click:800
^message,show:false
^bg02,file:bg/BG_wh
^chara02,show:false
^chara03,show:false

















^chara02,x:$c_right,time:10
















^sentence,fade:rule:800:wipe_14:$00,wait:click:800
^bg01,file:bg/BG32c
^bg02,file:none
^chara02,file5:03,show:true
^chara03,file5:00,show:true

































％ap_v_aeo0171
【大蔵衣遠】
「ほう、これは悪くない。貴様も料理ができるとは、少し意外だ」
^chara01,file5:00
















％ap_v_res0047
【大蔵りそな】
「でしょう？　妹もやればできるんです。というよりこそこそ練習してましたから。突然作って兄を驚かせるために」
















％ap_v_aeo0172
【大蔵衣遠】
「くだらない真似をする奴だ。だが驚いたのは事実だ、貴様の狙いにまんまと乗ってしまったことを認めよう。朝日、おまえもだろう？」
^chara01,file5:04
















％ap_v_asa0131
【小倉朝日＠大蔵朝日】
「おいしいですけど、つーん」
^camera,ax:203,ay:-62,zoomx:150,zoomy:150,time:300,move:outquart,texfilter:linear
^sentence,wait:click:300
^chara02,motion:頷く
^se01,file:SE126
















^sentence,fade:cut
^chara03,file5:09
















％ap_v_res0048
【大蔵りそな】
「うわ、なんですかこの姉。感じ悪っ」
^camera,$reset,time:300,move:outquart,texfilter:linear
^sentence,wait:click:300
^chara03,motion:ぷるぷる,speed:200
















％ap_v_aeo0173
【大蔵衣遠】
「クク……意外と器の狭いやつだ。許してやれ」
^sentence,wait:click:6791
^chara01,file5:03





































































^sentence,fade:cut
^ef02,$reset_ef,file:motion/シャッター縦,show:false,pri:950,rep0:bg/EC01

















^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^ef02,show:true

















^include,シャッターエンド2

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
