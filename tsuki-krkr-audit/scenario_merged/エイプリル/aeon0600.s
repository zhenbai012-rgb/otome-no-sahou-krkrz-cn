@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootApril.s"
\cal,_SelectFile = "Scenario\selectApril.s"


































^checkpoint,0
^savescene,"『衣遠兄様の華麗なる一日（６時～）』","日付不定"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG32a","大蔵衣遠／小倉朝日／大蔵りそな"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end
















^include,allset




































































































































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦

















％ap_v_asa0007
【小倉朝日＠　】
「おにいさま……」
















％ap_v_aeo0035
【大蔵衣遠】
「ん……」
















％ap_v_asa0008
【小倉朝日＠　】
「おにいさま、朝です……起きてください」
















％ap_v_aeo0036
【大蔵衣遠】
「うっ、くっ……この、声は……」
















％ap_v_asa0009
【小倉朝日＠　】
「おにいさま……目を開けてください」
















％ap_v_aeo0037
【大蔵衣遠】
「この声は、もしや……覚えのある、この女の声は……くっ」
















％ap_v_aeo0038
【大蔵衣遠】
「この声はっ……貴様は誰だ！」
















％ap_v_asa0010
【小倉朝日＠　】
「私ですか？　私は――」

































^sentence,fade:overlap:1500,wait:click:1500
^message,show:false
^bg01,file:bg/BG_wh

































^bg01,file:bg/BG32a
^se02,file:布～はためく
^se01,file:SE768,loop:infinity,vol:50


















































％ap_v_asa0011
【小倉朝日＠大蔵朝日】
「――私は、朝日です」
^chara02,file0:朝日/,file1:ASA_,file2:M_,file3:1_,file4:1_,file5:06,show:false,id:朝日

































^se01,file:布～はためく

































％ap_v_aeo0039
【大蔵衣遠】
「はっ！」
^chara01,file0:大蔵衣遠/,file1:AEO_,file2:M_,file3:0_,file4:0_,file5:08,show:false,x:$center
















％ap_v_asa0012
【小倉朝日＠大蔵朝日】
「私は朝日です。あなたの妹の大蔵朝日です」
^chara02,file5:07,show:true
^music01,file:BGM00
















％ap_v_asa0013
【小倉朝日＠大蔵朝日】
「おはようございます、衣遠兄様。悪い夢でもご覧になっていらしたのでしょうか？　随分とうなされておいででしたが……今朝は少し早めにお部屋へ来て良かった」
^chara02,file5:06
















【大蔵衣遠】	
「…………」
^chara01,file5:01
















％ap_v_asa0014
【小倉朝日＠大蔵朝日】
「６時になったので起こしに参りました。さ、今日一日を始めましょう」
^chara02,file5:00
















％ap_v_aeo0040
【大蔵衣遠】
「貴様が何故ここにいる？」
^chara01,file5:06
















％ap_v_asa0015
【小倉朝日＠大蔵朝日】
「えっ？」
^chara02,file5:16
















％ap_v_asa0016
【小倉朝日＠大蔵朝日】
「もしかして私は勘違いをしていたのでしょうか。今日はお休みでしたか？　だとすれば大変な失礼をいたしました」
^chara02,file5:04
















％ap_v_aeo0041
【大蔵衣遠】
「本日のスケジュールも、無駄口の時間がないほど埋まっている」
^chara01,file5:01
















％ap_v_asa0017
【小倉朝日＠大蔵朝日】
「毎日の激務をこなすお兄様を尊敬しております。私たち姉妹を学校へ通わせていただきありがとうございます、お優しい衣遠兄様」
^chara02,file5:06
















％ap_v_aeo0042
【大蔵衣遠】
「無駄口を叩く時間はないと言ったはずだ。俺の質問に答えろ。遊星、なぜ貴様がここにいる」
^chara01,file5:06
















％ap_v_asa0018
【小倉朝日＠大蔵朝日】
「ゆうせい？　というのはよく分かりませんが……」
^chara02,file5:04
















％ap_v_asa0019
【小倉朝日＠大蔵朝日】
「私がここにいるのは、毎日お務めになられている衣遠兄様のお世話をするためです。お兄様を起こしに参りますのは、毎日の私の務めです」
^chara02,file5:00

































％ap_v_asa0020
【小倉朝日＠大蔵朝日】
「務め……というよりは、私からお願いして始めたことなのですが」
^chara02,file5:21
















％ap_v_aeo0043
【大蔵衣遠】
「戯れはいい。貴様には部屋を出るなと言いわたしたはずだ。勝手な行動は許していない」
^chara01,file5:09
















％ap_v_asa0021
【小倉朝日＠大蔵朝日】
「は？　そのようなことは申しつかっておりませんが……もしかして、お兄様の秘書の方へお命じになられたのでしょうか。伝達ミスがあったのかもしれません」
^chara02,file5:16
















％ap_v_aeo0044
【大蔵衣遠】
「ふさけるなと言っている。貴様はこの俺が部屋へ閉じこめたはずだ、愚かなる弟よ」
^chara01,file5:06
















％ap_v_asa0022
【小倉朝日＠大蔵朝日】
「弟だなんて……私は、お兄様の妹です」
^chara02,file5:05
















％ap_v_asa0023
【小倉朝日＠大蔵朝日】
「それとも妹にはりそながいますから、一人は弟がお望みでしたか？」
^chara02,file5:01
















％ap_v_aeo0045
【大蔵衣遠】
「そんなことは言っていない」
















％ap_v_asa0024
【小倉朝日＠大蔵朝日】
「よかった……私も、衣遠兄様の妹として生まれたことを嬉しく思っています」
^chara02,file5:08
















％ap_v_aeo0046
【大蔵衣遠】
「そんな話はしていないと言っている！　いい加減、馬鹿な真似はやめろ！　あまり俺を怒らせるなよ。貴様の小芝居に付きあっている暇は、ない！」
^chara01,file5:07
^music01,file:none
^se01,file:SE314
















％ap_v_asa0025
【小倉朝日＠大蔵朝日】
「お兄様？　なにを怒っておられるのですか？　私はなにか悪いことをしたのでしょうか」
^chara02,file5:16
















％ap_v_aeo0047
【大蔵衣遠】
「わからないのなら言ってやる。貴様は雌犬の子にして、恥すべき俺の愚弟、大蔵遊星だ！」
^chara01,file5:05
^music01,file:BGM05

































％ap_v_asa0026
【小倉朝日＠大蔵朝日】
「…………」
^chara02,file5:12
















％ap_v_asa0027
【小倉朝日＠大蔵朝日】
「もし私が何かをしたのであれば、叱っていただけると嬉しく思います。このままでは、お兄様が何をお怒りになっているのかもわかりません」
^chara02,file5:03
















％ap_v_asa0028
【小倉朝日＠大蔵朝日】
「私は朝日です。お兄様から見れば、何の才能もない不肖の家族かもしれませんが、確かな妹です。あなたと共に暮らせる日々、喜ばしく思っています」
^chara02,file5:04
















％ap_v_asa0029
【小倉朝日＠大蔵朝日】
「今朝も、お兄様に僅かでも喜んでいただければと期待をして参りました。それが気に入らなかったのであれば、どうかお許しください」
^chara02,file5:12
















％ap_v_aeo0048
【大蔵衣遠】
「目を覚ませ愚弟！　それとも本気で頭がおかしくなったのか。であれば言え、今すぐに然るべき処置をしてやる！」
^effect,motion:サイン振動
^chara01,file5:07
^chara02,file5:16
^se01,file:SE314
















％ap_v_asa0030
【小倉朝日＠大蔵朝日】
「お兄様……大好きな衣遠兄様。私はあなたの肉親として生まれたことを悲しく思った日もありました。兄妹として生まれてしまったこの身では、敬愛する以上の感情を持ってはいけないのだと」
^chara02,file5:11
















％ap_v_asa0031
【小倉朝日＠大蔵朝日】
「それがいけなかったのでしょうか。申し訳ありません。お兄様の側にいられるのであれば、二度といま以上の贅沢は申しません」
^chara02,file5:13
















％ap_v_asa0032
【小倉朝日＠大蔵朝日】
「どうか私を捨てないでください。お兄様の妹でいさせてください」
^chara02,file5:09
















％ap_v_aeo0049
【大蔵衣遠】
「その顔と声でふざけたことを言うな。まるで……まるで本物だ」
^chara01,file5:09

















^bg02,file:bg/BG_wh
^chara02,file2:S_
^chara03,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:0_,file5:06,show:false,alpha:$80
^chara04,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:0_,file5:06,show:false,alpha:$80
















^sentence,wait:click:300
^chara03,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:0_,file5:06,show:true,x:$c_left,time:300
^chara04,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:0_,file5:06,show:true,x:$c_right,time:300
















^sentence,wait:click:300
^chara03,x:$center,time:300,alpha:$00
^chara04,x:$center,time:300,alpha:$00
















％ap_v_aeo0050
【大蔵衣遠】
「くっ……一度そう思うと、髪が遊星のままでさえ、あの雌犬同然の顔に見えてくる……恐ろしいことだ」
^chara01,file5:06
^chara03,file0:none,alpha:$FF
^chara04,file0:none,alpha:$FF
















％ap_v_aeo0051
【大蔵衣遠】
「そうか、普段と違う点は、その詰め物か！　貴様、気色の悪い胸の詰め物を、今すぐに外せ！」
^bg02,file:none
^chara01,file5:05
















％ap_v_asa0033
【小倉朝日＠大蔵朝日】
「えっ？　こ、これは……外せません。それとも下着を外せということでしょうか？」
^chara02,motion:ぷるぷる,file5:16,speed:200
















％ap_v_asa0034
【小倉朝日＠大蔵朝日】
「お兄様に許していただけるのであれば、は、外します。どうか後ろを向いてください」
^chara02,file5:30
















％ap_v_aeo0052
【大蔵衣遠】
「気色が悪いと言っている！　今すぐに服を脱いで、この頭のおかしくなりそうな寸劇を終わらせろ。いや、この俺が終わらせてやる！」
^chara01,file5:09
















％ap_v_asa0035
【小倉朝日＠大蔵朝日】
「えっ？」
^chara02,file2:L_,file5:16
















％ap_v_aeo0053
【大蔵衣遠】
「手をどけろ！　この気味の悪い胸を握りつぶして――！」
^effect,motion:横揺れ
^chara01,file5:07
^se02,file:布～はためく

































^sentence,wait:click:300
^chara02,motion:驚き
^se01,file:SE103,loop:2
















^sentence,wait:click:300
^chara02,motion:驚き
















％ap_v_asa0036
【小倉朝日＠大蔵朝日】
「あっ、やっ！」
^sentence,wait:click:300
^chara02,motion:ぷるぷる,file5:33,speed:200
^music01,file:none
















％ap_v_aeo0054
【大蔵衣遠】
「ん？　潰れない……どころか、肌に密着している？　どういう作りをすればこうなる？」
^chara01,file5:08
















％ap_v_asa0037
【小倉朝日＠大蔵朝日】
「やっ……だ、駄目ですお兄様。痛い……以上に、恥ずかしいです。お兄様の手で、私の……」
^chara02,file5:30
^music01,file:BGM22
















％ap_v_aeo0055
【大蔵衣遠】
「よくできている……というより外れない。どういうことだ、引きちぎってやる」
















％ap_v_asa0038
【小倉朝日＠大蔵朝日】
「いたああっ！　いたいですお兄様……あまり乱暴には……」
^chara02,motion:ぷるぷる,file5:28,speed:300
^se01,file:SE103
















％ap_v_aeo0056
【大蔵衣遠】
「なんだこれは……遊星、貴様はすでに手術済みだったということか？　頭がおかしくなりそうだ……もういい、脱げ。いや、脱がせる」
^chara01,file5:06
















^se01,file:SE135
















％ap_v_asa0039
【小倉朝日＠大蔵朝日】
「えええっ！？　そんな、やっ……できればこんな形ではなく、お兄様からの告白を……」
^chara02,motion:上ちょい,file5:33,speed:200
^chara03,file0:大蔵りそな/,file1:RES_,file2:S_,file3:0_,file4:0_,file5:03,show:false,x:1600,time:0

















^se02,file:SE234
















％ap_v_res0001
【大蔵りそな】
「あのう、私の部屋まで騒いでいる音が聞こえてきました。随分と大きな声ですが、なにかありましたか？」
^camera,ax:221,ay:20,zoomx:150,zoomy:150,time:500,move:outquart,texfilter:linear
^chara03,motion:頷く,show:true,x:$right,time:300,speed:200
















^se01,file:SE149
















％ap_v_res0002
【大蔵りそな】
「えっ……え、えええ、朝から近親相姦……妹、どん引きです。なんですかこの光景、血の繋がった妹には残酷すぎます」
^chara03,motion:ぶるぶる永久,file5:07,speed:200
^music01,file:BGM21
















^chara03,motion:0
















^camera,$reset,time:500,move:outquart,texfilter:linear
^sentence,wait:click:100
^chara02,motion:ぷるぷる,file5:35,speed:200
^se02,file:SE135
















％ap_v_asa0040
【小倉朝日＠大蔵朝日】
「えっ？　わっ……！　り、りそな、違うよこれは……！」
^chara02,x:$c_left,time:300
















％ap_v_res0003
【大蔵りそな】
「これで違ったら大したものです。はいそれじゃあ、十秒でサルでも分かる状況説明開始、どーん」
^chara03,file5:05
















^sentence,wait:click:300
^effect,motion:フラッシュ点滅
^se02,file:SE127
















％ap_v_aeo0057
【大蔵衣遠】
「遊星！　まさか下も処置を施したというのか！」
^effect,motion:振動継続
^chara01,file5:07
^se01,file:SE207
















％ap_v_asa0041
【小倉朝日＠大蔵朝日】
「やああっ！　そこ、だけは駄目ですお兄様、あああっ！」
^chara02,file5:28
















％ap_v_aeo0057_a
【大蔵衣遠】
「ええい、力を抜け！　脱げ、脱ぐんだ遊星！　兄に見せられぬというのか！　言うことを聞けえええェ！」

































^effect,motion:def
^chara02,show:false
^se01,file:SE130
















％ap_v_res0004
【大蔵りそな】
「なるほど、十秒で理解できました。これは犯罪。アウトアウト、アウトです」
^camera,ax:111,ay:37,zoomx:120,zoomy:120,time:500,move:outquart,texfilter:linear
^sentence,wait:click:7155
^chara03,file5:09

















^message,show:false



















































^sentence,fade:cut
^ef02,$reset_ef,file:motion/シャッター縦,show:false,pri:950,rep0:bg/EC01

















^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^ef02,show:true

















^include,シャッターエンド2

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
