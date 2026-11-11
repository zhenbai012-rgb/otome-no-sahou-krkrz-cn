@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"細い方","４月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13f","桜小路ルナ／ユルシュール／花之宮瑞穂／山吹八千代"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then






^include,allset





^format,vol:100,pan:50,log:stack,trans:mute
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,$base_bg,file:bg/BG13f,show:true,x:640,y:360,align:center:center,time:0
^effect,file:effect/effect01,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^chara02,base:motion/motion01,motion:def,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:01,file6:none,show:true,hide:false,id:none,x:890,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:200,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,base:motion/motion01,motion:def,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:2_,file5:03,file6:none,show:true,hide:false,id:none,x:390,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM50,loop:true,vol:100,pan:50,time:800,delay:0,seek:0,voltype:bgm
^se01,file:none,loop:2,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se
^se02,file:none,loop:false,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se





\end





\cal,AVG_SceneOnSkip=0




















































％v_asa0435
【小倉朝日】
「サーシャさんの代わりということですので、ユルシュール様をお助けするのが筋かと……」
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:00,show:false





％v_miz0117
【花之宮瑞穂】
「そうなのですか？　朝日は真面目なのですね」
^chara03,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:2_,file5:04





％v_ufj0186
【ユルシュール】
「ま、私に奉仕したいという気持ちは理解できますわ。朝日は貴族の立場から見ても良いメイドですわね」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:00





％v_lun0374
【桜小路ルナ】
「朝日、ユーシェなんて首回りを測る時にメジャーで首をきゅっと絞めて……ひゃっ！　ややや八千代っ！？　自分で脱ぐから余計な真似をするなっ！」
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:09,show:false





　ルナ様は八千代さんにガーターベルトを引っぱられてもがいていた。どのみち脱ぐことには変わりないんだけど、自分で脱ぐのと八千代さんに脱がされるのでは、意味が大きく違うように思う。












％v_ufj0187
【ユルシュール】
「オーッホッホッホ、相変わらずルナは貧相な身体ですわね。それでは朝日、よろしく頼みますよね」
^chara02,file5:04





　日本語変です。そして勢いの良い脱ぎっぷりだった。サーシャさんはナルシストらしいけど、もしかしたら彼だけではなく、この主従は似た者同士なんじゃないだろうか。
^chara02,file0:none
^se01,file:SE207





^message,show:false
^music01,file:none






^sentence,fade:rule:800:wipe_08:$00
^bg03,file:ev/UFJ02A
^chara03,file0:none
^chara04,file0:none
^chara07,file0:none





　でも自信を持つだけあって、スタイルは抜群にいい。
^message,show:true
^music01,file:BGM03
^se01,file:none





　それと、ルナ様は事情があるから別にしても、肌の白さの質がやはり日本人と違う。その透きとおるような色に見とれかけた。





％v_ufj0188
【ユルシュール】
「朝日、よろしくてよ」




％v_asa0436
【小倉朝日】
「え？」











％v_ufj0189
【ユルシュール】
「以前から、朝日は使用人にしては堂々としていて、サーシャや北斗とは別の類の落ちつき方……そう、まるで貴族のような余裕があると思っていたのですわ」






^se01,file:SE159A





　う。使用人でないことは確かです。





　でも他のメイドさんとそれほど差はないと思っていたのに。ユルシュール様の目から見れば違うとわかってしまうんだ……気を付けないと。
^se01,file:none





％v_ufj0190a
【ユルシュール】
「今日の朝日は良い目をしていますわ。貴族を見る時の平民の目はそうでなければ」





％v_ufj0190b
【ユルシュール】
「私を敬うのは良いことです。オーッホッホッホ」





　敬ってる表情に見えたんだ。ユルシュール様の肌に見とれていたからかな？　この人は、自信を口にするだけのものを持っているし。





　過去にデッサンの練習でヌードモデルの人も見たことがあるけど、それとも違う。芸術とも性的ともまた違う女性の魅力が……うーん？





％v_ufj0191
【ユルシュール】
「いいでしょう。朝日の態度は気に入りました」





％v_ufj0192
【ユルシュール】
「貴女でしたらいつでも雇ってあげます。ルナに愛想を尽かして桜小路家から離れたときは、当家を頼ってスイスへ来るといいですわ」





　それなりの立場にある人だから、肌ひとつ取っても、本人の言うとおり貴族の品格みたいなものが備わってるのかもしれない。
^effect,motion:横衝撃





％v_ufj0193
【ユルシュール】
「朝日？　先ほどから返事がありませんけど、私の話を聞いてますの？　というより、ちょっと胸がきつ……締め付けられて痛いのですけど」





　その時、ふと自分の芸術が閃いた。メジャーが紐のようになり、この美しい肌へ食いこむ様には独特の美しさがある。
^effect,motion:横揺れ






^message,show:false
^bg03,file:ev/UFJ02B,time:300





％v_ufj0194
【ユルシュール】
「あた、あいたたたたたっ！　ちょ、あのっ！　痛いですわよっ！？」
^message,show:true
^effect,motion:振動継続,value1:10,value2:0,value3:30
^se01,file:SE124,loop:true





％v_ufj0195
【ユルシュール】
「なんですの痛いですわ苦しいですわっ！　ちょ、手の力を緩めて……イタタタタタ」




％v_asa0437
【小倉朝日】
「はっ。あ……ももも申し訳ありません！　ええと８８です」
^effect,motion:def
^se01,file:none





　他人の肌で新しい芸術を発見してる場合じゃない。僕は咄嗟にサイズを測るために仕方なくといった風を装った。





　それにしても、痛いときでも日本語なんだ……体に染みつかせてきたんだな。





％v_ufj0196
【ユルシュール】
「くっ、一度は私を油断させるために敬愛の眼差しを見せておきながら……最後に締めつけて苦しめようとするなんて、やはりルナの使用人ということですわですわですわ！」





　あ、怒ると「ですわ」の回数が増えることもあるんだ……。





％v_ufj0197
【ユルシュール】
「どうせ、その８８という数字も嘘なのですわよね。本当は８９……いいえ、９０台に載っていてもおかしくありませんわ。ルナに自慢するため、スイスではブラウン種の牛乳を毎日飲んでいましたのよ」




％v_asa0438
【小倉朝日】
「いえ、下着の上からで８８です」





％v_ufj0198
【ユルシュール】
「お黙るなさい！」
^message,fontsize:29:29
^se01,file:SE108




％v_asa0439
【小倉朝日】
「ユルシュール様、連用形をお使いください。黙ら黙り黙るです」
^message,fontsize:24:24





％v_ufj0199
【ユルシュール】
「お黙らない！」
^message,fontsize:29:29
^se01,file:SE108





　もしかして間違った日本語を覚えた理由は、ルナ様のせいだけじゃないのかな？
^message,fontsize:24:24











％v_ufj0200
【ユルシュール】
「私が８９と言えば、朝日は黙って言われた通りの数字を採寸表へ書けば良いのですわ。おかわり？」





％v_yat0109
【山吹八千代】
「おわかりません。正しい数字を書きなさい」
^se01,file:none





％v_ufj0201
【ユルシュール】
「ですわ」






^sentence,fade:rule:500:wipe_09:$00
^message,show:false
^bg01,file:bg/BG13f
^bg03,file:none





　八千代さんに見つかってしまったから、僕は正しい数字を書きこんだ。ウエストの数字が彼女の納得のいくものでなかったことは、僕が水増しをしたと非難された。
^message,show:false











％v_ufj0202
【ユルシュール】
「全く、これだからルナのメイドは卑怯ですわ。そんなことをしても、あの女の数字が増えるわけではないのですわよ」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:05











％v_lun0375
【桜小路ルナ】
「別に胸の大きさで人間の価値が決まるわけではないだろう。その程度でプライドを保てるなどと、よく臆面も無く言えたものだ。その浅はかな充足感をせいぜい満たせばいい」
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:0_,file5:01,x:$c_left





％v_ufj0203
【ユルシュール】
「ええ満足ですわ。他の方ならともかく、ルナに数字という絶対的な指標で勝つと大変に気持ちいいですわ。いつもの屁理屈もこねられないでしょう？」
^chara02,file5:00





％v_lun0376
【桜小路ルナ】
「だから私は悔しくないと言ってるだろう」
^chara03,file5:08





％v_ufj0204
【ユルシュール】
「自己満足で構いませんの。オーッホッホッホ！」
^chara02,file5:04











％v_lun0377
【桜小路ルナ】
「…………」
^chara03,file4:2_,file5:05





％v_lun0378
【桜小路ルナ】
「どれ、そこまで言うなら採寸表を見せてみろ。勝負してやろう。私が勝ったら、二度と胸の大きさなど話題にするな」
^chara03,file5:01





「勝負してやろう」の辺りで、数人の同級生がおったまげた顔でルナ様とユルシュール様の体を見比べた。
^chara02,file5:07





％v_ufj0205
【ユルシュール】
「え……あの、何の根拠を持って、その貧相な胸で数字の勝負を挑んだんですの……」
^chara02,file5:03










％v_asa0440
【小倉朝日】
「ルナ様、数字は絶対的なものです。現実から目を逸らすのはおやめください。台東区とスイスの国土面積を比べるようなものではありませんか」
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:04





％v_lun0379
【桜小路ルナ】
「誰が台東区だ。せめて２３区と言え馬鹿者、君の主人は誰だ。もういいしばらく黙れ、これは命令だ。ほらユーシェ、私の採寸表だ。君のもよこせ」
^chara03,file5:08





^sentence,wait:click:300
^chara03,x:540,time:300





％v_ufj0206
【ユルシュール】
「か、構いませんけど、本当に良いんですの？　手加減はしなくていいんですの？　あの、私の数字を半分にしても良いですわよ？」
^chara02,file4:0_





^sentence,fade:cut
^chara03,file4:0_





％v_lun0380
【桜小路ルナ】
「ふざけるな馬鹿、真顔で言うな。同い年で胸囲が半分って、どれだけ私は不健康児なんだ。それだけのことを言うからには、ユーシェの身体はさぞかしご大層な数字なんだろうな！　８８、５４、８０……ご大層だな」
^chara03,x:$c_left,time:300





　ルナ様の声が聞こえた生徒全員が目を丸くしていた。規格外の数字だった。





％v_ufj0207
【ユルシュール】
「ではルナの採寸表も読みあげますわよ。１７２、４９、１７４……」
^chara02,file5:01





％v_ufj0208
【ユルシュール】
「何をナチュラルに一桁追加してるんですの……」
^chara02,file5:06





％v_lun0381
【桜小路ルナ】
「なんだその目は。八千代が嘘の数字を書きこんだとでも言いたいのか。仮にも教職にあるものが、そのような真似をするはずないだろう。それともユーシェは私の数字をその目で見て確かめたのか？」
^chara03,file4:2_





％v_yat0110
【山吹八千代】
「桜小路さん……いえルナ様、ズルはいけません」
^chara06,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:03,show:false





　結局ルナ様の採寸表は書きなおされていた。でもユルシュール様が数字を半分にしてもいいと言ったので、ルナ様的には負けてないと言い張っていたけど負けですルナ様。
^chara02,file4:1_
^chara03,file5:05





^message,show:false
^music01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/シャッター縦,rep0:bg/EC01






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none
^chara02,file0:none
^chara03,file0:none
^chara06,file0:none
^chara07,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
