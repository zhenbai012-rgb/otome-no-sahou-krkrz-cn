@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootAfter.s"
\cal,_SelectFile = "Scenario\selectAfter.s"

































^Filedmon

















^checkpoint,0
^savescene,"『月に寄りそう乙女の作法』アフターストーリー直前","不定"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG30f","小倉朝日／桜小路ルナ／柳ヶ瀬湊／大蔵りそな／メリル／ブリュエット／家なき子"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end
















^include,allset




















































































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦

















^bg01,file:bg/BG04a
^music01,file:BGM50
















％v_asa41001
【小倉朝日】
「あ、ルナ様。おはようございます、今日はリビングでお過ごしですか？」
^chara01,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:06,show:false,x:$left
















％v_lun41001
【桜小路ルナ】
「やあ朝日、おはよう。パリの旅は楽しかったか？」
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:2_,file5:04
















％v_asa41002
【小倉朝日】
「は？　パリですか？　彼の地で過ごしたのは、かれこれ５年も昔のことになりますが」
^chara01,file5:16
















％v_lun41002
【桜小路ルナ】
「ははは、朝日は面白いことを言うな。昨日、パリから帰ってきたばかりじゃないか」
^chara02,file4:0_,file5:04
















％v_asa41003
【小倉朝日】
「昨日？　さっぱり心当たりがありません、私は毎日を桜屋敷のメイドとして勤めています。ルナ様は夢でもご覧になったのでしょうか」
^chara01,file5:04
















％v_lun41003
【桜小路ルナ】
「はは、全く朝日はとぼけるのが上手いな。おーい湊、聞いてくれ。朝日が昨日も桜屋敷で過ごしたなどと馬鹿げたことを言うんだ」
^chara02,file4:2_,file5:09

















^sentence,fade:cut
^chara02,file5:00
















^sentence,wait:wait:300
^chara02,motion:頷く,x:$c_left,time:300
















％v_min41001
【柳ヶ瀬湊】
「えー、うっそだあー。朝日はパリにいたじゃん。まったまたこいつぅー。土産物よこせよ」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:04,x:$c_right
















％v_asa41004
【小倉朝日】
「え？　あの、湊様まで何を？　心当たりが全くありません」
















％v_min41002
【柳ヶ瀬湊】
「おいおい冗談は胸だけにしろよ」
^chara03,file5:08
















％v_asa41005
【小倉朝日】
「ちょ、よりにもよって何言いだすんですか湊様。事と次第によってはいかにお客様と言えど許しませんよふんがー」
^chara01,file5:09
















％v_asa41006
【小倉朝日】
「お二人ともどうしてしまったんですか、まるで話が通じません。興奮しはじめた瑞穂様のようです」
^chara01,file5:04
















％v_lun41004
【桜小路ルナ】
「なにげにさらりと失礼なことを言うな君は。話が通じないのは君の方だ」
^chara02,file5:01
















^sentence,fade:cut
^chara03,file4:1_,file5:07
















％v_min41003
【柳ヶ瀬湊】
「あ、もしかして！　ルナ、この朝日、パリに行かない内からアフターストーリーの世界へ入ってきちゃったんじゃない？」
^chara03,motion:ぷるぷる,speed:200
^se01,file:SE131

































％v_lun41005
【桜小路ルナ】
「なに、本当か。全く、あれほどＲＥＡＤＭＥや取説に書いてあるというのに」
^chara02,file5:05
















％v_lun41006
【桜小路ルナ】
「まるで君は和風ピリ辛カップ焼きそばの説明書をよく読まず、かやくと一緒に七味唐辛子の袋を先に開けてしまい、お湯を捨てる時に流してしまうタイプだな」
^chara02,file4:0_,file5:05
















％v_asa41007
【小倉朝日】
「ルナ様、カップ焼きそばなどお召し上がりになったことすらないのに、ネット上の小ネタをさも自分の知識のように振る舞うのはやめてください」
^chara01,file5:03
















％v_lun41007
【桜小路ルナ】
「違う、うるさい、朝日は私に対してそんな口答えなんてしない。もういい、素直じゃない朝日なんて嫌いだ。つーん」
^chara02,file4:2_
















％v_asa41008
【小倉朝日】
「あ、申し訳ありませんでしたルナ様。私はルナ様に嫌われたくありません。どうかお許しください、お優しいルナ様。ご覧ください、三回まわってアァン」
^chara01,file5:01
^se02,file:SE021,loop:3
















％v_lun41008
【桜小路ルナ】
「素直だから許す。朝日かわいい」
^chara02,file4:2_,file5:00
















％v_lun41009
【桜小路ルナ】
「そんなかわいい朝日に免じて教えてやろう。この世界は『乙女理論とその周辺』より先に『月に寄りそう乙女の作法アフターストーリー』を始めてしまったいけない朝日に向けての警告ワールドだ」
^chara02,file4:0_,file5:01
















％v_min41004
【柳ヶ瀬湊】
「この先はパリのネタバレが満載なんだぜ。りそなと過ごしたり、メリルちゃんと仲良くしたり、湊ちゃんと愛しあうために一度戻りなよ。できれば湊ちゃんのもとには何回も戻りなよ。ていうかそれ以外やるなよ」
^chara03,file4:0_,file5:04
















％v_lun41010
【桜小路ルナ】
「パリにはないけどな、湊ちゃんとの恋愛。おっといけない、早速ネタバレしてしまった。この先にはこんな危険がいっぱいだ」
^chara02,file4:2_,file5:02
















％v_lun41011
【桜小路ルナ】
「さ、まだ大切なことを終えていなければ、一度ここから出てパリへ戻るがいい。もっともこの世界が終わる前にパリへ戻ると、今の私たちのやり取りをもう一度最初から見ることになるが」
^chara02,file5:00
















％v_asa41009
【小倉朝日】
「なるほど、私のために忠告してくださったのですね。ありがとうございます、お優しいルナ様。それと湊様も」
^chara01,file5:08
















％v_asa41010
【小倉朝日】
「ところでせっかくのパラレル空間なのに、お二人としか話せないのですね。こんな機会はあまりないので色々な方と話をしてみたいのですが、皆様はいまどちらに？」
^chara01,file5:02
















％v_lun41012
【桜小路ルナ】
「ああ、パラレル空間と言えど、みんなそれぞれ忙しいからな。誰に会いたいんだ？」
^chara02,file4:2_,file5:01
















％v_asa41011
【小倉朝日】
「そうですね、ユルシュール様はいま何をしていらっしゃるのですか？」
^chara01,file5:00
















^bg02,file:bg/BG30a,imgfilter:mono
^chara02,show:false
^chara03,show:false
^chara04,file0:ユルシュール/,file1:UFJ_,file2:L_,file3:0_,file4:0_,file5:09,imgfilter:mono
















％v_lun41013
【桜小路ルナ】
「ユルシュールか。奴は三日前に死んだ」
^chara02,file5:08
















％v_asa41012
【小倉朝日】
「ええええ！　一大事じゃないですか！」
^camera,gmode1:square,gtarget1:position,gfade1:out,gtime1:500,gcycle1:25,gx1:20,gy1:0,gz1:0
^chara01,file5:17
^se03,file:SE811
















^bg02,file:none
^chara02,file4:0_,file5:06,show:true
^chara03,file5:06,show:true
^chara04,show:false
















％v_lun41014
【桜小路ルナ】
「パラレル空間だからな、そういった事態が起こってもおかしくない。まさか断末魔の叫びが『私の生まれはスイスではなく男鹿半島です！』だとは思わなかったが」
















％v_asa41013
【小倉朝日】
「で、では瑞穂様は？　まさかユルシュール様と同じようなことに？」
^chara01,file5:15
















^bg02,file:bg/BG30a
^chara02,show:false
^chara03,show:false
^chara05,file0:花之宮瑞穂/,file1:MIZ_,file2:L_,file3:0_,file4:0_,file5:04,imgfilter:mono
















％v_lun41015
【桜小路ルナ】
「瑞穂か。奴は神になった」
^chara02,file5:04
















％v_asa41014
【小倉朝日】
「ええええ！　一大事じゃないですか！」
^camera,gmode1:square,gtarget1:position,gfade1:out,gtime1:500,gcycle1:25,gx1:20,gy1:0,gz1:0
^chara01,file5:17
^se03,file:SE811

















^bg02,file:none
^chara02,file4:2_,show:true
^chara03,file5:08,show:true
^chara05,show:false
















％v_lun41016
【桜小路ルナ】
「パラレル空間だからな、そういった事態が起こってもおかしくない。よもや女だけの世界を創るため、男鹿半島でお面と蓑と包丁を買い占めて南の国の侵略に乗りだすとは思わなかったが」

































％v_lun41017
【桜小路ルナ】
「ちなみに桜屋敷やフィリア女学院の面子は、大体が瑞穂の配下のなまはげとなって南方へ進撃した。時折、学院長代理や理事長氏が混ざっていたりもしたが、男だと発覚した時点でサーシャに討たれた」
^chara02,file5:01
















％v_min41005
【柳ヶ瀬湊】
「みんな、いいひとたちだったね」
^chara03,file4:0_,file5:06
















％v_asa41015
【小倉朝日】
「そ、そうですか。少し残念ですが、そのような事情があるなら仕方ありません」
^chara01,file5:01
















％v_lun41018
【桜小路ルナ】
「だがそんな君のために、日本編に登場した主要人物が一人だけ桜屋敷へ遊びに来てくれた」
^chara02,file4:0_,file5:00
















％v_asa41016
【小倉朝日】
「あ、りそなですか」
^chara01,file5:07
















％v_y5141001
【家なき子＠りそな？】
「あんちゃん」
^face,file:大蔵りそな/RES_F_0_0_00,imgfilter:mosaic20
















％v_asa41017
【小倉朝日】
「あなたは！」
^camera,gmode1:random,gtarget1:position,gfade1:out,gtime1:500,gcycle1:25,gx1:10,gy1:10,gz1:0
^message,fontsize:36:36
^chara01,file5:10
^face,imgfilter:none
^se03,file:SE812
















％v_min41006
【柳ヶ瀬湊】
「すごいりそなが来たな」
^message,fontsize:24:24
^chara03,file4:1_,file5:01
















％v_asa41018
【小倉朝日】
「違うよ、滲みでる優しさがちょっとだけ似てるけど、このひとはりそなじゃないよ。渋谷で困っていた僕に声を掛けてくれた、親切なおじさんなんだよ」
^chara01,file5:00
















％v_asa41019
【小倉朝日】
「お久しぶりです、遊星です。わあ、再会できて嬉しいなあ。あの時は兄が酷いことをしてすみませんでした」
^chara01,file5:06
^chara06,file0:エッテ/,file1:BNP_,file2:S_,file3:2_,file4:1_,file5:09,show:false,x:0
















％v_y5141002
【家なき子】
「あんちゃん、金くれや」
^face,file:大蔵りそな/RES_F_0_0_00,imgfilter:mosaic20
















％v_min41007
【柳ヶ瀬湊】
「親切か？　これ？」
^chara03,file4:1_,file5:03
^face,imgfilter:none
















％v_lun41019
【桜小路ルナ】
「しかしまさに彼がいたからこそ『乙女理論とその周辺』が始まったのも事実だ。心当たりがない者は、夏が来るまで徹底して私に尽くして、最後に湊たちとプールへ泳ぎに行くがいい」
^chara02,file5:01

































％v_res41001
【大蔵りそな】
「妹、パリで待ってますよー」
^chara04,motion:ジャンプイン,file0:大蔵りそな/,file1:RES_,file5:04,show:true,x:1240,ax:114,ay:34,rotz:-40,pri:600,texfilter:linear,imgfilter:none

































％v_mer41001
【メリル】
「私もパリで待ってますよー」
^chara04,show:true
^chara05,motion:ジャンプイン,file0:メリル/,file1:MER_,file2:S_,file3:2_,file4:1_,file5:03,show:true,x:1280,ax:94,ay:-353,rotz:-40,pri:600,addpri:-10,texfilter:linear,imgfilter:none

































％v_bnp41001
【ブリュエット】
「パリってる？」
^chara06,motion:ジャンプイン,file0:エッテ/,file1:BNP_,file2:S_,file3:2_,file4:1_,file5:09,show:true,ax:-140,rotz:20,pri:600,addpri:-20,texfilter:linear
















％v_lun41020
【桜小路ルナ】
「うわ、なんか出た」
^chara02,file4:2_,file5:07



















































^sentence,fade:cut
^ef02,$reset_ef,file:motion/シャッター縦,show:false,pri:950,rep0:bg/EC01

















^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^ef02,show:true

















^include,シャッターエンド2

















@@@AVG2\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
