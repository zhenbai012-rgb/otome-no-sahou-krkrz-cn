@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootAfter.s"
\cal,_SelectFile = "Scenario\selectAfter.s"

































^Filedmon

















^checkpoint,0
^savescene,"お熱いのがお好き","９月下旬"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13a","小倉朝日／柳ヶ瀬湊／ユルシュール／花之宮瑞穂／名波七愛／サーシャ／大蔵りそな"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\cal,ResultStr[0]=ResultStr[0] + "_skip" 
	\jmp,ResultStr[0],_RouteFile
\end
\end
















^include,allset

















































































^message,show:false
















^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG13a
^music01,file:BGM50

































％v_min33070
【柳ヶ瀬湊】
「やる気ー……」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:06,show:false

































％v_res33053
【大蔵りそな】
「出ませんねー……」
^chara07,file0:大蔵りそな/,file1:RES_,file2:S_,file3:2_,file4:0_,file5:06,show:false

































％v_lun33150
【桜小路ルナ】
「うわ、なんだこの死体」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:2_,file5:08,x:$center
















　土曜日のうららかの午後。その[rb,長閑,のどか]さに似付かわしくない女性の遺体が、二つほど机にもたれかかっていた。

































％v_lun33151
【桜小路ルナ】
「こちらの気力まで削がれそうだ……はっ。これは私の班のやる気を奪うための[rb,精神攻撃,マインドトラップ]か」
^chara01,file5:03
















％v_min33071
【柳ヶ瀬湊】
「うへへー。ルナもだらけてしまうといいぜー」
^chara03,file5:09,show:true,x:$right
^chara07,file5:04,show:true,x:$left
















％v_res33054
【大蔵りそな】
「だらけ最高ですねー……もうこのまま溶けてしまいたいです」
















％v_lun33152
【桜小路ルナ】
「怠惰は唾棄すべき感情だ。朝日、この二つの死体を今すぐ廊下へ捨ててきて欲しい」
^chara01,file4:0_,file5:01
















％v_asa33403
【小倉朝日】
「それが、休日にも関わらず付きあっていただいているため、乱暴に扱うわけにもいかず……」
^face,file:朝日/ASA_F_1_0_04

































％v_nan33003
【名波七愛】
「お嬢様を粗略に扱うのは七愛が許さない許さない許さない……」
^message,fontsize:8:8
^chara06,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:08,show:false
















％v_lun33153
【桜小路ルナ】
「七愛、私の頼みだ。この二人を廊下、もしくはサロンへ連れていけ」
^message,fontsize:24:24
^chara01,file4:2_,file5:05
















％v_nan33004
【名波七愛】
「湊お嬢様。さ、立ちあがって教室の外へ向かいましょう。もしくは二人でルナ様の靴を舌で磨きましょう」
^chara06,file5:07
^se01,file:SE310
















　名波さんはルナ様に逆らわなかった。忠誠は湊にあれど、逆らってはいけない相手をよく知っている。
















％v_min33072
【柳ヶ瀬湊】
「こちとらやる気がないんじゃーい。ルナがなんぼのもんじゃーい」
^chara03,file4:1_
















％v_lun33154
【桜小路ルナ】
「ほう。これはこれは面白いことを仰る。朝日、湊の今夜の夕食には、必ず食用蜘蛛を混ぜること。カニのような味がするらしいから、うまくごまかせ」
^chara01,file5:09
















^sentence,fade:cut
^chara03,file5:07
















％v_min33073
【柳ヶ瀬湊】
「ごごごごごめんなさい。そういうの無理です。イナゴはいいけどクモを食べるのは無理です」
^chara03,motion:ぶるぶる永久,speed:200
















　湊にしては珍しい、敬語を使ってしまうほどの謝罪っぷりだった。
^chara03,motion:0
















％v_min33074
【柳ヶ瀬湊】
「でもさー。私たちはいまちょっぴり傷心気味なわけだよ。だから一日くらい死んでても見逃して」
^chara03,file4:0_,file5:06
















％v_res33055
【大蔵りそな】
「まあここ一週間くらいずっと死んでますけどね、私たち」
^chara07,file5:08
















％v_lun33155
【桜小路ルナ】
「それならどうして休日に登校してきた。私たちのように、コンクールやフィリコレの衣装を作るためでもないだろう？」
^chara01,file5:01
















　ルナ様からその単語が出ると、それまでぐったりしていた湊とりそなはたちまち嬉しそうな表情を浮かべた。
^chara03,file4:0_,file5:00
^chara07,file5:04
















％v_min33075
【柳ヶ瀬湊】
「ところがそういうわけでもなくてね」
^chara03,file5:04















％v_res33056
【大蔵りそな】
「はい。今日中にデザインを仕上げるというので見届けにきたんです」
^chara07,file5:00
















％v_lun33156
【桜小路ルナ】
「ほう。どうりでツッコミどころ満載の会話をしているのに、まるで加わってこないほど集中しているはずだ」
^chara01,file5:00















　ルナ様がちらりと視線を向けた。そのタイミングと、彼女がペンを置いたのは、ほぼ同時だった。
^chara01,show:false
^chara03,show:false
^chara07,show:false
^se02,file:SE1012
















％v_ufj33413
【ユルシュール】
「できました」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:00,show:false

















^sentence,$wipe_08,fade:rule:1000:wipe_08:$01
^message,show:false
^bg01,file:bg/BG_wh
^face,show:false
^music01,file:none
















^sentence,$wipe_08,fade:rule:1000:wipe_08:$01
^bg01,file:ev_after/UFJ38A
^music01,file:BGM90
















％v_ufj33414
【ユルシュール】
「今年一番の自信作です」
















　ユーシェは描きあがったばかりのデザイン画を両手でつまんで僕たちに披露した。
















％v_lun33157
【桜小路ルナ】
「ほう」
















％v_min33076
【柳ヶ瀬湊】
「おお！」
^message,fontsize:30:30
















％v_res33057
【大蔵りそな】
「おおおー」
^message,fontsize:24:24
















　湊とりそなは、これまで待たされた嫌味をちょっぴり口にしたかったのかもしれない。
















　だけど見せられたデザインの素晴らしさに、彼女を認めるしかなくなった。それはライバルであるルナ様も、もちろん恋人である僕だって。
















％v_min33077
【柳ヶ瀬湊】
「いいねいいね！　なんかこう、見てるだけで元気の出る、いい色使いだね！」
















％v_res33058
【大蔵りそな】
「だけどまたディテールの多い、ドレスなんか描いて……作る私たちも大変ですよ？　まあ気に入ったから手伝ってあげますけど」
















％v_miz33033
【花之宮瑞穂】
「ルナ、どうしよう？　こんなに素敵なデザインだと、私たち負けちゃうかも」
















％v_lun33158
【桜小路ルナ】
「それはない。だけど私と勝負になる相手がいなくてもつまらないからな。完成するのを楽しみにしておいてやろう」
















％v_ufj33415
【ユルシュール】
「素晴らしいと思ったのなら、素直に言えばいいんです。いま想う私の最大の愛をデザインに込めました」

















^message,show:false
^bg01,file:ev_after/UFJ38B
















％v_ufj33416
【ユルシュール】
「この世で最も尊い感情を知らないルナの衣装に、美しく深い愛を表す私のデザインが負けるはずありません！　オーッホッホッホ！」
















　ユーシェは絶好調だ。先月まで生みの苦しさにもがいて、どん底まで落ちこんでいたことなんて忘れてる。
















　だけど彼女はこれでいいんだと思う。いつでも笑顔でいさせてあげたい。
















　その為には、彼女のやりたいこと、行きたい場所、してほしいことを叶えてあげなくちゃいけない。それは恋人兼パートナーである僕の役目だ。
















　愛を与えてあげればあげるだけ、素晴らしいものを生みだしてくれる。
















　彼女は愛を求める。僕は見返りにデザインを求める。そして良いデザインが生まれる。なんて素敵な恋人同士だろう。
















％v_ufj33417
【ユルシュール】
「良いものが評価されるのは当然のことですけど、やはり皆さんに理解していただけると嬉しいものです」
















％v_ufj33418
【ユルシュール】
「この衣装の出来が良ければ、来るべき私の結婚式の披露宴のドレスにしましょう！　その為にも丁寧かつ最高の縫製をお願いしますね！」
















％v_min33078
【柳ヶ瀬湊】
「あ、なんか急にやる気なくなってきた。私、裁断だけ手伝うね」
^se02,file:SE821
















％v_res33059
【大蔵りそな】
「こちらもです。私、生地にチャコを引くのだけやります。チャコ貸してください」
^se02,file:SE821


































％v_sbj33043
【サーシャ】
「私もレズビアン・パーティーの準美で忙しいのよねえ」
^se02,file:SE820


















^camera,gmode1:square,gtarget1:position,gfade1:out,gtime1:500,gcycle1:25,gx1:0,gy1:40,gz1:0
^sentence,fade:cut,wait:wait:500
^message,show:false
^bg01,file:ev_after/UFJ38C,imgfilter:nega
^se01,file:SE149,vol:50
















^camera,zoomx:300,zoomy:300,time:300,move:inquart,texfilter:linear
^sentence,wait:wait:250
^bg01,imgfilter:none















^sentence,wait:wait:300
^ef02,file:ev_after/UFJ38C,scalex:300,scaley:300,time:500,alpha:$00
^se03,file:SE811
















％v_ufj33419
【ユルシュール】
「ですわ！？」
^camera,zoomx:100,zoomy:100,time:300,move:outquart,texfilter:linear
^message,fontsize:30:50
^ef02,file:none
















　ただグループ製作の時は、周りに少し気を使った方がいいなとは思った。
^message,fontsize:24:24
















％v_min33079
【柳ヶ瀬湊】
「なーんて嘘だよ！　せっかくの良いデザインなんだから、精一杯手伝うよ！」
















％v_res33060
【大蔵りそな】
「はい。納得できない完成度ならやる気出なかったかもしれませんが、このデザインなら本気を出して手伝う甲斐があります」

















^bg01,file:ev_after/UFJ38A
^se01,file:none
















％v_ufj33420
【ユルシュール】
「よ、よかった……皆さん、ありがとうございます。本当に感謝します。今後は作業を遅らせて、迷惑を掛けるようなことはしません」
















％v_asa33404
【小倉朝日】
「良い友人に恵まれてよかったですね、ユルシュール様。私も昨年同様、この衣装が完成するまでは、自分の全てを捧げます」
^ef02,scalex:100,scaley:100,time:0,alpha:$FF
















％v_ufj33421
【ユルシュール】
「はい！　とても期待しています！　私も縫製がんばります！」
















　彼女が笑顔なら、きっと素晴らしい衣装ができる予感がする。
















　ただこんなに笑っていてくれるなら、次のデザインも進めてもらった方がいいのかな？　なんて期待も浮かぶ。
















％v_ufj33422
【ユルシュール】
「オーッホッホッホ！　これだけ頼りになる仲間と天才的な私がいれば、フィリコレで優勝した結果、業界のお偉方から声を掛けられてしまうかもしれませんね！」
















　だけどこれだけ素晴らしいデザインを生みだしたにも関わらず、すぐ調子に乗って、何故か不安な気持ちにさせられるのも、ユーシェらしいなあと僕は思った。
















％v_sbj33044
【サーシャ】
「えっ、みんな本気出して手伝う感じ？　私、適当に流して自分のドレス作るつもりだったのに。あらやだ、ど、どうしましょう」

















^sentence,fade:cut
^message,show:false
^bg01,file:ev_after/UFJ38D
^ef02,file:ev_after/UFJ38D
















^sentence,wait:wait:300
^ef02,scalex:300,scaley:300,time:300,alpha:$00
^se03,file:SE027
















％v_ufj33423
【ユルシュール】
「本来なら、あなたが一番私に尽くさなくてはいけないんですっ！」

















^se01,file:SE107
















　ユーシェは、うん。少し周りからイジられる、このくらいでちょうどいいのかもしれない。
















　顔を真っ赤にして頬を膨らませる僕の恋人を中心にして、みんなが笑った。


















































^include,last1
















^include,last2
















^checkpoint,1

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
