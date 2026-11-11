@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootApril.s"
\cal,_SelectFile = "Scenario\selectApril.s"


































^checkpoint,0
^savescene,"『衣遠兄様の華麗なる一日（２２時～）』","日付不定"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG15c","大蔵衣遠／大蔵りそな"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end
















^include,allset


























































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG15c
















％ap_v_aeo0197
【大蔵衣遠】
「はっ」
^chara01,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:08,show:false
















％ap_v_aeo0198
【大蔵衣遠】
「ここは……フィリア女学院か。うたた寝をしていたようだ……」
^chara01,file5:02
















％ap_v_aeo0199
【大蔵衣遠】
「だがはっきりと目が覚めた。どうやら今までの現は、一時の夢だったということか」
^chara01,file5:03
















％ap_v_aeo0200
【大蔵衣遠】
「この俺としたことが、くだらない夢を見たものだ。クク、遊星を家族として愛するなどと馬鹿げている……覇道を進む上であってはならないことだ」
^chara01,file5:00
^music01,file:BGM34,time:10000
















％ap_v_aeo0201
【大蔵衣遠】
「覇道とは鬼畜の所業。最も手に入れたいものを握りつぶしてこそ王者。夢幻郷の理想に惑わされ、覇道を踏みはずすわけにはいかない」
^chara01,file5:01
















％ap_v_aeo0202
【大蔵衣遠】
「残念だったな遊星。あと一日分の悪夢があれば、この俺ですら陶酔の末に堕落させることができただろうよ。もはや俺が迷うことはない……クククク、クハアアァーッハッハッハ！」
^chara01,file5:05
















％ap_v_aeo0203
【大蔵衣遠】
「クク……ハハハ」
^chara01,file5:03
















％ap_v_aeo0203_a
【大蔵衣遠】
「……だが」
^music01,file:BGM40,time:10000
















％ap_v_aeo0204
【大蔵衣遠】
「だが、そうだな。夢の残り香に刹那の現として酔う程度なら、俺の歩む道にさほどの影響はあるまいよ」
^sentence,wait:click:16142
^chara01,file5:00

















^sentence,wait:click:4000
^message,show:false
^se01,file:SE641,loop:2
















^se01,file:SE642
















％ap_v_aeo0205
【大蔵衣遠】
「もしもし、りそなか。俺だ、貴様の兄だ。もう夕食は済ませたか。今日は俺に付きあえ」
^chara01,file5:02
















％ap_v_aeo0206
【大蔵衣遠】
「クク、そう嫌がるな……今の俺に悪意や打算などない。貴様が用意した一食分の借りを返そう」
^chara01,file5:04
















％ap_v_aeo0207
【大蔵衣遠】
「いや、こちらの話だ。イベリコ豚のとんかつが美味い、中々に良い店を知っている。今から支度を始めろ、すぐに向かう」
^chara01,file5:00
















％ap_v_aeo0208
【大蔵衣遠】
「クク……この俺が妹のために、か」
^sentence,wait:click:8794
^chara01,file5:03

















^message,show:false
















^sentence,wait:click:2000
^se01,file:SE235

































^sentence,fade:anime:2000:アニメーション/3DTile,wait:click:3000
^bg01,file:bg/BG33c,y:0,imgfilter:sepia
^bg02,file:bg/BG_wh
















^sentence,fade:anime:1000:アニメーション/3DTile,wait:click:2000
^bg02,file:none
















^sentence,wait:click:7000
^bg01,y:720,time:5000
















^camera,ax:3,ay:-169,zoomx:200,zoomy:200,time:5000,move:outquart,texfilter:linear
^sentence,wait:click:5000


































^include,last1
















^include,last2
















^checkpoint,1

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile


































^sentence,fade:anime:3000:アニメーション/3DTile,wait:click:5000
^bg02,file:bg/BG_wh
^music01,file:none,time:3000

















^camera,$reset,gmode1:random,gtarget1:position,gfade1:out,gtime1:500,gcycle1:25,gx1:10,gy1:10,gz1:0
^sentence,wait:click:2500
^bg01,file:none,y:$centery,time:100
^bg02,file:motion/シャッター縦,rep0:bg/乙女理論_アイキャッチ


















^sentence,fade:anime:300:アニメーション/シャッターオープン縦
^bg01,file:bg/BG60aS,imgfilter:none
^bg02,file:none
















^sentence,fade:overlap:50,wait:click:50
^bg04,file:bg/BG_wh,mulcolor:$242f88
^se02,file:SE025
^se01,file:SE204A,loop:2
















^sentence,fade:overlap:50,wait:click:400
^bg04,file:none,mulcolor:$FFFFFF,addcolor:$000000
















^sentence,fade:overlap:50,wait:click:50
^bg04,file:bg/BG_wh
^se02,file:SE025
















^sentence,fade:overlap:50,wait:click:150
^bg04,file:none
















^sentence,fade:overlap:50,wait:click:50
^bg04,file:bg/BG_wh,mulcolor:$F83126
















^sentence,fade:overlap:50
^bg04,file:none,mulcolor:$FFFFFF
^se02,file:SE025
















^music01,file:BGM51
















^chara02,file0:メリル/,file1:MER_,file2:M_,file3:0_,file4:0_,file5:04,x:$c_left
^chara03,file0:エッテ/,file1:BNP_,file2:M_,file3:0_,file4:0_,file5:00,x:$c_right
















^sentence,wait:click:500
















％ap_v_mer0001
【メリル】
「こんばんはー！　動画をご覧の皆さん、お疲れ様でした」
^camera,ax:-109,ay:22,zoomx:120,zoomy:120,time:500,move:outquart,texfilter:linear
^sentence,wait:click:500
^chara02,motion:上ちょい
















^sentence,fade:cut
^chara03,file5:04
















％ap_v_bnp0001
【ブリュエット】
「ここまでお付き合いいただいてありがとうございまーす！　エイプリル動画はこれで一先ず終わりです」
^camera,ax:120,ay:-29,time:300,move:outquart,texfilter:linear
^sentence,wait:click:300
^chara03,motion:上ちょい
















％ap_v_mer0002
【メリル】
「はい、終わりなんです。ではどうしてまだ動画が続いているかと言いますと？」
^camera,$reset,time:300
^sentence,wait:click:300
^chara02,file5:00

















































































































































％ap_v_bnp0004
【ブリュエット】
「もう少しだけお付きあいいただいて、新作の宣伝をさせていただこうと思ったんですね」
^chara03,file5:00

































％ap_v_mer0006
【メリル】
「[rb,はじめまして,ｓａｌｕｔ]、私たちが新作のキャラです。亜麻色の髪をした私がメリル・リンチです、よろしくお願いします」
^chara02,file2:S_,file5:04
^chara03,file2:S_

































％ap_v_bnp0005
【ブリュエット】
「[rb,こんばんは,Ｓａｌｕｔ]、オレンジブラウンの私がブリュエット・ニコレット・プランケットです。長いのでエッテと呼んでください」
^chara03,file5:04
















％ap_v_mer0007
【メリル】
「えー、私たちは先月発表された『月に寄りそう乙女の作法』の続編『乙女理論とその周辺』のキャラなんですね」
^chara02,file5:00

































％ap_v_bnp0006
【ブリュエット】
「続編なんだ。ＦＤじゃないんだ」
^chara03,file5:02
















％ap_v_mer0008
【メリル】
「はい。舞台を一新するので、登場キャラもガラッと変わります」
^chara02,file5:02
















％ap_v_bnp0007
【ブリュエット】
「なんで舞台もキャラも変えるの？　そのままのキャラじゃＦＤも出せないほど前作不評だったの？」
^chara03,file5:01
















％ap_v_mer0009
【メリル】
「いいえ、前作『月に寄りそう乙女の作法』はお陰さまで大好評発売中です。ただせっかく好評だから、もっと広い世界の物語を見ていただこうと思ったんです」
^chara02,file5:00
















^sentence,fade:cut
^chara03,file5:07
















％ap_v_bnp0008
【ブリュエット】
「なるほど、最近はＦＤよりも続編構成の方が流行ってことか！」
^chara03,motion:ぷるぷる,speed:200
^se01,file:SE131
















％ap_v_mer0010
【メリル】
「ううん、そんな意味に取れる発言はしてないよ。世界を広げたいって言ったの」
^chara02,file5:08
















％ap_v_bnp0009
【ブリュエット】
「でも漠然と世界なんて言われたところで伝わってこなくて」
^chara03,file5:08

































％ap_v_mer0011
【メリル】
「それをいまから説明するんだよ。はい、今回の舞台は日本ではありません。[rb,パリ,Ｐａｒｉｓ]です」
^chara02,file5:00
















^effect,motion:フラッシュ
^se01,file:SE126
















％ap_v_bnp0010
【ブリュエット】
「パリってる？」
^chara03,file5:04
















^sentence,fade:cut
^chara02,file5:04
















％ap_v_mer0012
【メリル】
「それでは軽く舞台の紹介をいたしますね」
^chara02,x:$left,time:300
^chara03,x:$right,time:300

































％ap_v_bnp0011
【ブリュエット】
「１０００年の歴史を持つバリ島は現地の言葉で[rb,プラウ,Ｐｕｌａｕ]・[rb,バリ,ｂａｌｉ]と言います」
^chara03,file5:00
















％ap_v_mer0013
【メリル】
「それ[rb,インドネシア,Ｉｎｄｏｎｅｓｉａ]」
^chara02,file5:02
^music01,file:BGM52,time:3000

















^camera,ax:116,ay:-29,zoomx:120,zoomy:120,time:300,move:outquart,texfilter:linear
^sentence,wait:click:300
















％ap_v_bnp0012
【ブリュエット】
「バリ島には[rb,キンタマーニ,Ｋｉｎｔａｍａｎｉ]という有名な高原があります」
^chara03,file5:04

















^sentence,fade:cut
^chara02,file5:03
















％ap_v_mer0014
【メリル】
「[rb,バリ,Ｂａｌｉ]島の説明必要ありません。[rb,バリ,Ｂａｌｉ]じゃなくて[rb,パリ,Ｐａｒｉｓ]です」
^chara02,motion:頷く
















％ap_v_bnp0013
【ブリュエット】
「パリってる？」
^camera,ax:219,ay:-61,zoomx:150,zoomy:150,time:300,move:outquart,texfilter:linear
^sentence,wait:click:300
^chara03,file5:00
















％ap_v_mer0015
【メリル】
「そのネタは流行らないと思います。あと日本の先輩方は、作品の品性にとても気を使っていたので、なんとか高原とか低俗なネタはやめてください」
^chara02,file5:01
















^sentence,fade:cut
^chara03,file5:18
















^camera,ax:-2,ay:-40,time:100,move:outquart,texfilter:linear
^sentence,wait:click:100
^chara03,x:815,time:100
^se01,file:SE104
















^sentence,wait:click:100
^chara03,x:$c_right,time:100
















^sentence,wait:click:100
^chara03,x:815,time:100
















％ap_v_bnp0014
【ブリュエット】
「おやま何を想像したのかな？　私はただ地名を口にしただけだよクヒヒ」
^sentence,wait:click:100
^chara03,x:$c_right,time:100
















^sentence,fade:cut
^chara02,file5:02
















％ap_v_mer0016
【メリル】
「お下品ギャグもこなせるフランクなキャラでいくのはいいけど、この作品に求められるものはノーブルなイメージだと思うから、そのままだと発売前に人気が下がっちゃうよ」
^chara02,motion:頷く,x:$c_left,time:300
















^sentence,fade:cut
^chara03,file5:09
















^sentence,wait:click:200
^chara03,motion:ぷるぷる,speed:200
^se02,file:SE135
















％ap_v_bnp0015
【ブリュエット】
「自己紹介の時に言いそびれましたが、私は前作に登場したジャンメール家の家格に劣らない欧州の旧貴族、プランケット家の出身です」
^camera,$reset,time:300,move:outquart,texfilter:linear
^sentence,wait:click:300
^chara03,file5:00
















％ap_v_mer0017
【メリル】
「うん、そういうお嬢様イメージの方がいいと思う。あ、私はブリュエット様に仕えるメイドなんです」
^chara02,file5:00
















％ap_v_bnp0016
【ブリュエット】
「メイドっていうか幼なじみだけどね」
^chara03,file5:02
















％ap_v_mer0018
【メリル】
「そうなんですけど、人前では立場を弁えたいと思います」
^chara02,file5:02

































％ap_v_bnp0017
【ブリュエット】
「よくできた娘だね。どこへ出しても恥ずかしい自慢のメイドだよ」
^chara03,file5:04
















^sentence,fade:cut
^chara02,file5:05,imgfilter:mosaic20
















％ap_v_mer0019
【メリル】
「恥ずかしくないよ」
^chara02,motion:上下永久,speed:200
















％ap_v_bnp0018
【ブリュエット】
「いや今のは掴みだよ。ここで恥ずかしいポーズくらい決めてもらわないと」
^chara02,motion:0,imgfilter:none
^chara03,file5:02
















％ap_v_mer0020
【メリル】
「自己紹介に掴みなんていらないと思う」
^chara02,file5:02
















％ap_v_bnp0019
【ブリュエット】
「じゃあ恥ずかしいポーズだけでも決めてもらわないと」
^chara03,file5:04
















％ap_v_mer0021
【メリル】
「絶対そんなポーズはしないけど、イベントシーンの画像は届いてるよ。この場で少し紹介させてもらおうよ」
^chara02,file5:00
















^sentence,fade:rule:1000:wipe_14:$00,wait:click:1000
^message,show:false
^bg02,file:ev/MER01A
^bg03,file:bg/BG_wh
^chara02,show:false
^chara03,show:false

















^sentence,fade:rule:1000:wipe_14:$00,wait:click:1000
^bg03,file:none
















％ap_v_mer0022
【メリル】
「ほら全然恥ずかしくない。これが私の登場シーンだよ」
^chara02,file5:04
















％ap_v_bnp0020
【ブリュエット】
「ほんとだ普通にかわいい。このシーンは早く見たいね」
















％ap_v_mer0023
【メリル】
「じゃあ次はブリュエット様の登場シーンどうぞ！」
^chara02,file5:00

















^sentence,fade:rule:500:wipe_14:$00,wait:click:500
^message,show:false
^bg03,file:bg/BG_wh
^bg02,file:ev/BNP01A
















％ap_v_bnp0021
【ブリュエット】
「これはたぶん何かを作ってるところだ。今作も服飾やるんだね」
^sentence,fade:rule:500:wipe_14:$00,wait:click:500
^bg03,file:none
^chara03,file5:00
















％ap_v_mer0024
【メリル】
「はい。前作の世界を受け継ぎつつ、楽しい雰囲気はそのままにパリの『フィリア女学院』を体験してもらおうと思います」
^chara02,file5:04

















^sentence,fade:rule:1000:wipe_14:$00,wait:click:1000
^message,show:false
^bg03,file:bg/BG_wh
^music01,file:none,time:1000
















％ap_v_mer0025
【メリル】
「はい。それではいかがだったでしょうか。新作の紹介コーナーでした」
^sentence,fade:rule:1000:wipe_14:$00,wait:click:1000
^bg03,file:none
^bg02,file:none
^chara02,show:true
^chara03,show:true
^music01,file:BGM51,time:1000
















％ap_v_bnp0022
【ブリュエット】
「今のは紹介として成立してたの？」
^chara03,file5:08
















％ap_v_mer0026
【メリル】
「詳しい情報は作品ＨＰや、掲載されている各雑誌で公開しておりますのでそちらをご覧ください」
^chara02,file5:00
















％ap_v_bnp0023
【ブリュエット】
「最初からそれだけ紹介しとけば良かったって話だね」
^chara03,file5:00
















％ap_v_mer0027
【メリル】
「花の都で皆さんと出会えるのを楽しみにしていまーす」
^chara02,motion:頷く,file5:04
















％ap_v_bnp0024
【ブリュエット】
「パリってる？」
^chara03,motion:頷く,file5:04
















％ap_v_mer0028
【メリル】
「ただいま全国の販売店様にて、大好評予約受付中です。それじゃブリュエット様、最後にタイトルの紹介をお願いします」
^chara02,file5:00




















































％ap_v_bnp0025
【ブリュエット】
「どこへ出しても恥ずかしい。新展開・決戦バリ島編『乙女理論とその周辺』乞うご期待！」
^chara03,file5:18

































^sentence,fade:cut
^chara02,file5:05
^chara03,file5:09
















％ap_v_mer0030
【メリル】
「もういいです」
^chara02,x:$center,time:100
^chara03,motion:ぷるぷる,speed:200
^se01,file:SE107

















^sentence,fade:cut
^chara02,file5:04
^chara03,file5:04
















％ap_v_mer0031
％ap_v_bnp0026
【メリル＠メリル＆エッテ】
「ども、ありがとうございましたー」
^chara02,motion:頷く
^chara03,motion:頷く



















^message,show:false

































^sentence,fade:overlap:3000,wait:click:3000
^bg01,file:bg/BG_bl
^chara02,show:false
^chara03,show:false
^music01,file:none,time:2000
















％ap_v_mer0032
【メリル】
「はー、台本難しかった。こういう場所で挨拶するのって大変だね」
^chara02,file5:03
















％ap_v_bnp0027
【ブリュエット】
「うん。私たちこんなキャラじゃないしね。コントなんてしないし」
^chara03,file5:03
















％ap_v_mer0033
【メリル】
「あ、でもエッテは普段からそんな感じかも」
^chara02,file5:02
















％ap_v_bnp0028
【ブリュエット】
「私、シモネタなんて言わない。『パリってる？』　くらい」
^chara03,file5:02
















％ap_v_mer0034
【メリル】
「流行らないと思うー」
^chara02,file5:00
















^sentence,fade:overlap:2000,wait:click:2000
^message,show:false
















^sentence,fade:overlap:5000,wait:click:5000
^bg02,file:bg/乙女理論_告知画像
^bg03,file:bg/BG_wh
^music01,file:BGM50,time:10000
















^sentence,fade:overlap:5000,wait:click:5000
^bg03,file:none
















^sentence,wait:click:7500
^se01,file:ASA_SP22
















^sentence,wait:click:5000
^se01,file:ASA_SP23
















^sentence,wait:click:15000
^se01,file:ASA_SP26

































^include,last1
















^include,last2
















^checkpoint,1


































@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
