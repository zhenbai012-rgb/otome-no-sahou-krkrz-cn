@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"日暮れに（１９０２）結んだ日英同盟","３月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG04a","桜小路ルナ／柳ヶ瀬湊／ユルシュール／山吹八千代"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end





^include,allset

















































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG04c
^chara01,file0:ルナ/,file1:LUN_,file2:M_,file3:2_,file4:2_,file5:01,ay:50






^music01,file:BGM13











％v_lun0200
【桜小路ルナ】
「というわけだ。以前にも話したと思うが、この屋敷にもう一人の住人が増えることになる」
^sentence,wait:click:100






^chara03,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:12,show:false




％v_asa0298
【小倉朝日】
「はい。本日お見えになると、八千代さんから聞いております」
^face,file:朝日/ASA_F_5_0_12





％v_lun0201
【桜小路ルナ】
「部屋の準備は済んでいるな？　ユーシェや瑞穂と同じく、同級生となる朝日に案内してもらうつもりだ。君は家事全般の腕は立つが、どこか抜けている部分がある。くれぐれも粗相のないようにな」
^chara01,file4:0_
^face,file:ルナ/LUN_F_2_0_01




％v_asa0299
【小倉朝日】
「はい。桜小路家の名前を汚さないようにいたします」
^chara03,file5:09
^face,file:朝日/ASA_F_5_0_09











％v_ufj0083
【ユルシュール】
「な、何故あなたたちは、夕食も済んでいない内から公開ＳＭプレイをしているんですの？　それは何かの罰ですの？」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:2_,file4:0_,file5:00,x:$c_right





　四つん這いになった僕の上でルナ様が座っている。この構図を見て、通りがかりのユルシュール様が顔を顰めていた。





％v_lun0202
【桜小路ルナ】
「勘違いするな。私は本来、体罰など大嫌いだ。人を暴力で屈服させるなど吐き気がする」
^chara01,file4:2_
^face,file:ルナ/LUN_F_2_2_01





％v_ufj0084
【ユルシュール】
「その体勢のまま体罰ではないと言われても、では好きでやっているのかという回答にしか結びつかないですわ。お楽しみ中でしたらお邪魔しました。ごめんあばずれ」
^chara02,file4:1_,file5:06





％v_lun0203
【桜小路ルナ】
「日本語間違えてるぞ。それとお楽しみはしてないし、嫌いと言っただけで、体罰を加えている事実は否定しない」
^chara01,file5:02
^face,file:ルナ/LUN_F_2_2_02





％v_lun0204
【桜小路ルナ】
「朝日が自分のミスの責任をどうしても取りたいというから、色々と協議した結果、今回はこの形になっただけだ」
^chara01,file4:0_,file5:01




％v_asa0300
【小倉朝日】
「ルナ様から仰せつかったご用命を果たせず、大変な責任を感じております。申し訳ありません……申し訳ありません」
^chara03,file5:14
^face,file:朝日/ASA_F_5_0_14





％v_ufj0085
【ユルシュール】
「そ、そうですの、双方合意の上ですのね。でしたら、私から申し上げることは何もございませんか？」
^chara02,file5:07
^face,file:ユルシュール/UFJ_F_2_1_07




％v_asa0301
【小倉朝日】
「ユルシュール様、文末が疑問形になっております。『ございませんわ』と仰りたかったのですね」
^chara03,file5:06
^face,file:朝日/ASA_F_5_0_06





％v_ufj0086
【ユルシュール】
「人の馬になっている女性から、真顔でアドバイスされるこの光景は、とてもシュールですわ……」
^chara02,file4:0_,file5:03





　ユルシュール様は呆れているのか、半目になりながら僕たちを見つめた。でも実際のところ、ルナ様が極端に軽いせいで、罰としてはあまり成り立ってない気もする。






^sentence,fade:cut
^chara01,file5:00





^sentence,wait:click:150
^chara01,motion:頷く,time:200





％v_lun0205
【桜小路ルナ】
「さて。人に見つかったし、そろそろ止めるか。朝日、よく耐えたな。買い物の件はこれで許そう」
^chara01,ay:0





^sentence,wait:click:200
^chara01,x:390,time:200




％v_asa0302
【小倉朝日】
「はい。ありがとうございます、お優しいルナ様」
^chara03,file5:08
^face,file:朝日/ASA_F_5_0_08





％v_ufj0087
【ユルシュール】
「ハ……完全にルナの犬ですわね。まあ料理の腕は認めますし、駄犬とは申しません。我が家のモトカレ同様、そこそこに賢い知能をお持ちなのではなくて？」
^chara01,file2:S_
^chara02,file5:00




％v_asa0303
【小倉朝日】
「お褒めにあずかり光栄です。お優しいユルシュール様」
^chara03,file5:06
^face,file:朝日/ASA_F_5_0_06





％v_lun0206
【桜小路ルナ】
「朝日、その女の嫌味にまともな返答などしなくていい。私の付き人を飼い犬扱いされて実に腹立たしい」
^chara01,file5:08
^face,file:ルナ/LUN_F_2_0_08





％v_ufj0088
【ユルシュール】
「あら、珍しくルナを腹立たせることができましたの？　オホホホ、それは気分がいいですわ。そうですわね、私の実家の優秀なメイドたちと比べれば、私たちの猿真似の日本人メイドなど比べ物になりませんものね」
^chara02,file4:1_
^face,file:ユルシュール/UFJ_F_2_1_04





％v_ufj0089
【ユルシュール】
「日本の女性使用人がお粗末だということは欧州の人間が言及していますものね、オーッホッホッホ！」
^chara02,file5:04





％v_lun0207
【桜小路ルナ】
「いつの話だ。幕末の、それも開国したばかりの時期だろう」
^chara01,file4:2_,file5:02
^face,file:ルナ/LUN_F_2_2_02





^sentence,wait:click:300
^chara02,motion:頷く,time:200





％v_ufj0090
【ユルシュール】
「歴史が浅いことに変わりはありませんわ。それと家事使用人の種類はあっても、やはりメイドと名乗るからには、本場である欧州を見習っていただきたいですわ。オーッホッホッホ！」
^chara02,motion:頷く,time:200




％v_asa0304
【小倉朝日】
「あ。私、生まれはマンチェスターです」
^chara03,file5:07
^face,file:朝日/ASA_F_5_0_07





　一瞬にしてユルシュール様の顔が暗くなった。それとは対照的に、ルナ様の顔はキラキラと輝き、まるで数秒前の二人の表情を入れ替えたようだった。
^chara01,file5:04
^chara02,file5:06
^music01,file:BGM23





％v_lun0208
【桜小路ルナ】
「朝日、私は君を雇って本当によかった。非常に、心から、この上なく気分がいい。望むものがあれば、今すぐにでも与えたい気分だ」
^chara01,file4:0_




％v_asa0305
【小倉朝日】
「あ、ではルナ様のデザイン画を数枚いただきた……」
^chara03,file5:08
^face,file:朝日/ASA_F_5_0_08











^chara02,file2:L_,file5:05,pri:570




％v_asa0306
【小倉朝日】
「わっ！？」
^effect,file:effect/effect01,motion:縦衝撃
^chara03,file5:15
^face,file:朝日/ASA_F_5_0_15





^sentence,wait:click:200
^chara02,file4:0_





^sentence,wait:click:200
^effect,file:effect/effect01,motion:縦揺れ





％v_ufj0091
【ユルシュール】
「くっ、このメイド……よくも私に恥をかかせてくれましたわね！　所詮はルナのメイドですわね！」
^effect,file:effect/effect01,motion:縦揺れ





　肩を掴まれた。ゆっさゆっさと何度も前後に揺らされる。
^effect,file:effect/effect01,motion:縦揺れ




％v_asa0307
【小倉朝日】
「そ、そう言われましても、出身地がイギリスであることは事実なので……」
^chara01,file2:L_,file5:00
^chara03,file5:05
^face,file:朝日/ASA_F_5_0_05





^sentence,wait:click:400
^chara01,x:490,time:300
^chara02,x:1140,time:300





^sentence,wait:click:300
^chara01,x:90,time:200





^chara02,pri:550,time:300





^sentence,wait:click:300
^chara01,x:390,time:300
^chara02,x:890,time:300





^sentence,fade:cut
^chara02,file5:07




％v_asa0308
【小倉朝日】
「わわっ！？」
^effect,file:effect/effect01,motion:横揺れ,time:200
^chara03,file5:17
^face,file:朝日/ASA_F_5_0_17
^se01,file:SE108





％v_lun0209
【桜小路ルナ】
「おやおやユーシェ、私のメイドに八つ当たりはやめてもらえないか？」
^chara01,file4:2_,file5:09,x:390,time:200
^chara02,file2:M_,file5:07
^face,file:ルナ/LUN_F_2_2_09





　今度はルナ様の手に掴まれた。ただユルシュール様のように攻撃的なものではなく、腰に手を回して優しく抱き寄せられた。





％v_lun0210
【桜小路ルナ】
「私は以前からメイドの本場は英国だと思っていた。やはり朝日のようなレベルの高いメイドは、仕える家を自分で選ぶんだな。ようこそ当家へ。私はいま非常に朝日が愛しい」
^chara01,file5:00
^face,file:ルナ/LUN_F_2_2_00





　ユルシュール様に対抗するためとはいえ、ここまで愛でてもらえると嬉しいなあ……はっ！　喜んじゃいけない、僕はそもそもメイドじゃない！





％v_ufj0092
【ユルシュール】
「くっ、ルナとそのメイドのくせに生意気ですわ……マンチェスターなんて英国の中でも人口ばかりが多く、それも学生だらけの田舎町ですわよ。本場の出身だと言うなら、ロンドンで過ごさなければ話になりませんわ」
^chara02,file4:1_,file5:05




％v_asa0309
【小倉朝日】
「あ、はい。ロンドンには半年ほど滞在いたしました」
^chara03,file5:07
^face,file:朝日/ASA_F_5_0_07





^sentence,fade:cut
^chara02,file5:15





　そんなはずはないのに、ユルシュール様の髪が燃えあがるように広がって見えた。その反面、ルナ様の腕はより強く優しく僕の腰を抱きしめた。
^effect,file:effect/effect01,motion:横衝撃
^chara01,file5:10
^se01,file:SE758





^sentence,fade:cut
^chara02,file4:0_,file5:05





％v_ufj0093
【ユルシュール】
「半年程度で付けあがらないでいただきたいですわ！　大体、私はイングランドをそれほど評価しているわけではありませんのよ。欧州の中心はパリですわ！」
^chara02,motion:ぶるぶる永久,speed:200
^se01,file:none





^sentence,fade:cut
^chara02,motion:0





％v_lun0211
【桜小路ルナ】
「いや、パリが中心でも構わないが、ユーシェの生まれはジュネーヴだろう。スイスだ。ただ友好都市というだけで、パリとは何の関係もない。しかもロンドンの方がジュネーヴよりパリに近いじゃないか」
^chara01,file2:M_,file5:02
^face,file:ルナ/LUN_F_2_2_02





％v_lun0212
【桜小路ルナ】
「その上、スイスと言えば欧州では田舎の国扱いなんだろう？　天下の大英帝国様を田舎扱いするなど、恥を知れ山間民族。たとえマンチェスターが英国の田舎であっても、ジュネーヴはスイスというだけで山賊扱いだ」
^chara01,file5:09
^chara02,file4:1_,file5:15
^face,file:ルナ/LUN_F_2_2_09





％v_lun0213
【桜小路ルナ】
「我が国でも、例の有名なアニメと永世中立国ということ以外にスイスの特徴を挙げられる者など少数だ。ああ、国名が回文になっている珍しい国だな。すごいすごい」
^bg03,file:cutin/CUT006A,x:1600,time:0
^chara01,file5:00
^face,file:ルナ/LUN_F_2_2_00











^sentence,wait:click:300
^bg03,x:640,time:300





％v_ufj0094
【ユルシュール】
「なんですの、それがなにかすごいことですの？　他にも誉めるべき点は沢山あるでしょう、歴史あるジュネーヴ、芸術の街ローザンヌ、世界的な金融都市チューリッヒなど」
^chara02,file5:00






^bg03,file:cutin/CUT006B





％v_lun0214
【桜小路ルナ】
「嘘をつくな。ジュネーヴとローザンヌはフランス領だろう。それとチューリッヒはドイツ領だ。うちのメイドが勘違いしてしまうだろう、捏造はやめてくれ」
^chara01,file5:08
^face,file:ルナ/LUN_F_2_2_08





^sentence,wait:click:300
^bg03,x:-320,time:300






^sentence,fade:cut
^chara02,file5:05
^se01,file:SE027





％v_ufj0095
【ユルシュール】
「全てスイス領ですわ！　ぬくく、日本も英国も島国じゃありませんの！　いずれ海面上昇に伴い沈んでいく国民たちが、大陸の主要機関を多く有する我がスイスを馬鹿にするなんて許されませんよ！」
^chara02,motion:ぶるぶる永久,speed:300
^music01,file:BGM21




％v_asa0310
【小倉朝日】
「ユルシュール様、文末だけが丁寧っぽくなってます」
^bg03,file:none,x:640,time:0
^chara02,motion:0
^chara03,file5:01
^face,file:朝日/ASA_F_5_0_01





％v_ufj0096
【ユルシュール】
「島民たちのくせにうるさいですわ！　大陸に住む私から見れば、ポリネシアの未開の島も、日本列島もグレートブリテン島も大して変わらないのですわ！」
^chara02,file4:0_





％v_lun0215
【桜小路ルナ】
「島国を馬鹿にしたな？　ならばその島国に立っているのはどこの大陸人様だ。あと三年間暮らすんだぞ？　それとも今から大陸へ帰るか？　私は構わないぞ、ほらほらどうする？」
^chara01,file5:09
^face,file:ルナ/LUN_F_2_2_09





^sentence,fade:cut
^chara02,file4:1_





％v_ufj0097
【ユルシュール】
「くくっ、なんて横暴なんですの！　大陸の最東端の先に浮かぶ島国のくせに！　私たちの文化を猿真似した分際で！」
^chara02,motion:ぶるぶる永久,speed:200





％v_lun0216
【桜小路ルナ】
「ほほう、猿真似？　いまユーシェが使っている言葉は何語だ？　我々の文化の猿真似をするのが嫌ならフランス語を使っても構わないが？　その代わり、この屋敷内では日本語以外での用命は受けつけないが？」
^chara01,file5:00
^chara02,motion:0
^face,file:ルナ/LUN_F_2_2_00





％v_ufj0098
【ユルシュール】
「うっ、ぬくくく……！」
^chara02,file5:15





％v_lun0217
【桜小路ルナ】
「ほら、使え、猿語を。というより今まで使ってたわけだから、自他ともに認める猿だな。サルシュール＝サルール＝サルメールだ」
^chara01,file5:09
^face,file:ルナ/LUN_F_2_2_09
^se01,file:SE784






^sentence,fade:cut
^chara02,motion:0,file4:0_
^se02,file:SE028





^sentence,wait:click:200
^chara02,scalex:0,scaley:500,time:100,addcolor:$F0F0





％v_ufj0099
【ユルシュール】
「ムムムムッキー！　ユルシュール＝フルール＝ジャンメールですわーっ！」
^chara02,motion:ジャンプイン,y:740,scalex:100,scaley:100,time:100,addcolor:$000000
^se01,file:SE068





　ああユルシュール様、なんてテンプレ的な怒り方を。「ムッキー」って単語も、ルナ様から教えられたものなのかな。





％v_ufj0100
【ユルシュール】
「ああもう、腹立たしいですわ！　どうしてルナはいつも、私のことを馬鹿にするんですの？」
^chara02,file4:1_,file5:05





％v_lun0218
【桜小路ルナ】
「反応が面白いからに決まっているしゅ～る。ムキになるところが笑えるしゅ～る」
^chara01,file5:00
^face,file:ルナ/LUN_F_2_2_00





％v_ufj0101
【ユルシュール】
「人の名前を終止形の最後に繋げないでいただきたいですわ？」
^chara02,file5:03





％v_lun0219
【桜小路ルナ】
「そうか？　わかった、気をつけることにするしゅ～る」
^chara01,file5:09
^face,file:ルナ/LUN_F_2_2_09






^sentence,fade:cut
^chara02,file4:0_,file5:15
^chara04,file0:ユルシュール/,file1:UFJ_,file2:M_,file3:2_,file4:0_,file5:15,x:890,pri:580,addcolor:$e00030
^se01,file:SE860





^sentence,wait:click:200
^chara04,scalex:300,scaley:300,time:300,alpha:00,mulcolor:$ff,addcolor:$ff0000
^se02,file:SE029





％v_ufj0102
【ユルシュール】
「ムッキー！」
^message,fontsize:48:48
^chara04,file0:none





　これは放っておいたら、いつまでも続きそうだなあ……。
^message,fontsize:24:24
^chara01,file4:0_,file5:14





　ルナ様にお願いしても止めそうもないから、ユルシュール様に向けて深々と頭を下げた。




％v_asa0311
【小倉朝日】
「ユルシュール様、申し訳ありません。どうか機嫌を直されますよう」
^chara03,file5:03
^face,file:朝日/ASA_F_5_0_03





％v_ufj0103
【ユルシュール】
「あら、こっちは素直ですわね……まあ、英国出身というだけで責めるのもおかしな話ですわね。いいですわ、朝日に免じて、ルナの無礼な発言は許してあげますわ」
^chara02,file5:00
^music01,file:BGM13
^se01,file:none
^se02,file:none





％v_ufj0104
【ユルシュール】
「はあ。朝日の方が、ルナよりよほど教養があって上品に見えますわ。主従を逆転した方がよろしいですわよ？」
^chara01,file2:S_,file4:2_,file5:01
^chara02,file2:S_,file4:1_,file5:06











％v_lun0220
【桜小路ルナ】
「それは日本の諺にある『判官贔屓』というやつだ。立場が哀れに見えるから美化したいのであって、朝日が使用人であることに変わりはない。教養で私が劣るとは思ってない」
^chara01,file5:02
^face,file:ルナ/LUN_F_2_2_02





％v_ufj0105
【ユルシュール】
「ああもう、次に来る方も日本人と聞いていますが、今より屋敷内に教養のない方が増えるのかと思うと、気が重いですわ……瑞穂か朝日のような、例外的に清らかな女性であることを祈りますわ」
^chara02,file5:03




％v_asa0312
【小倉朝日】
「新しくお見えになるお客様とユルシュール様はご面識がないのですか？」
^chara03,file5:02
^face,file:朝日/ASA_F_5_0_02





％v_ufj0106
【ユルシュール】
「ですの。面識があるのは、ルナと……瑞穂も会ったことがあると言っていましたわ」
^chara02,file4:0_,file5:02





％v_lun0221
【桜小路ルナ】
「朝日のようにいいやつだ」
^chara01,file4:0_,file5:00
^face,file:ルナ/LUN_F_2_0_00





　ルナ様の言葉にユルシュール様は眉を顰めた。
^chara02,file5:03





％v_lun0222
【桜小路ルナ】
「気さくで裏表のない、性格のいいやつだ。彼女の実家の会社は私と付きあいがあるんだ。彼女とは年が近いこともあって、何度か顔を合わせてる内に仲良くなった」
^chara01,file4:2_
^face,file:ルナ/LUN_F_2_2_00





％v_ufj0107
【ユルシュール】
「ルナが……人と、仲良く？」
^chara02,file4:1_





　ユルシュール様は徐々に眉間の皺を深くし、とうとう怪訝そうな表情で固まった。ルナ様に友達が一人できたということは、それほど一大事なんだろうか。





％v_lun0223
【桜小路ルナ】
「子どもの頃から仲のいいユーシェと瑞穂を除けば、私の友人はりそなと新しく来る客人くらいか」
^chara01,file5:01
^face,file:ルナ/LUN_F_2_2_01





　あ、一大事だ……。
^se01,file:SE1010











％v_ufj0108
【ユルシュール】
「欺瞞と詭弁と誹謗中傷冒涜で頭の中身が埋まっているような、このルナと仲の良い友人……？　もし人格的に問題がないのであれば、よほどの仁者、聖人のような女性ということになりますわね」
^chara02,file5:02





　真顔で言ってるということは、嫌味ではなく、本気でそう思ってるんですねユルシュール様……僕は馬にされて上に乗られましたけど、それでもルナ様はそこまで悪い人じゃないと思います。





％v_ufj0109
【ユルシュール】
「なるほど、よくわかりましたわ。とても安心できましたの。新しい方は、私か瑞穂に近い人種ということですわね」
^chara02,file5:00





％v_lun0224
【桜小路ルナ】
「瑞穂と自分を同じ扱いにするな。瑞穂が汚れるしゅ～る」
^chara01,file5:08
^face,file:ルナ/LUN_F_2_2_08





％v_ufj0110
【ユルシュール】
「……それ、気に入ったんですの？　まあ、汚れるでも何でも好きに言えばいいですわ。私が天使である事実は事実なのですし、ルナから自分がどう思われようと構いませんわ」
^chara02,file5:03
^se01,file:none





％v_lun0225
【桜小路ルナ】
「もうムッキーと叫びながら怒ってくれないのか」
^chara01,file5:02
^face,file:ルナ/LUN_F_2_2_02





％v_ufj0111
【ユルシュール】
「ええ。瑞穂のような女性が増えると聞いて、心が安らぎましたの。私と瑞穂と新しい方で、優雅で落ちつきのあるお付きあいをさせていただきますわ」
^chara02,file4:0_,file5:04





％v_lun0226
【桜小路ルナ】
「んー……性格の美しさでは瑞穂に匹敵するが、優雅で落ちつきがあるかと聞かれれば、むしろ対極に位置するタイプかもしれない」
^chara01,file4:0_
^face,file:ルナ/LUN_F_2_0_02





％v_ufj0112
【ユルシュール】
「どういうことですの？」
^chara02,file5:03





％v_lun0227
【桜小路ルナ】
「私が月のように深みのある慎ましさ、瑞穂は湖のように淑やかで穏やかな性格と形容するなら、南天の太陽のように明るく快活な性格と言えるしゅ～る」
^chara01,file5:09
^face,file:ルナ/LUN_F_2_0_09





％v_ufj0113
【ユルシュール】
「なんだかイラッとしますわね。快活と言えば聞こえはいいですが、つまりは賑やかな方ということですの？　私、うるさい方は苦手ですわ」
^chara02,file4:1_,file5:05
^face,file:ユルシュール/UFJ_F_2_1_05















％v_z000001
【朝日＆ルナ】
「えっ」
^chara01,file5:07
^chara03,file5:16
^face,file:朝日/ASA_F_5_0_16


％v_ufj0114
【ユルシュール】
「言っておきますけど、ルナと話してるときが特別なだけで、普段の私は落ちついた喋り方ですわよ」
^chara02,file4:0_





^sentence,fade:anime:300:アニメーション/3DTile
^bg02,file:ev/UFJ01B,imgfilter:mono
^chara01,show:false
^chara02,show:false





　僕と初めて会った時も大騒ぎしてたと思うけどなあ。





^sentence,fade:anime:300:アニメーション/3DTile
^bg02,file:none
^chara01,show:true
^chara02,file4:1_,file5:03,show:true





％v_ufj0115
【ユルシュール】
「で、どうなんですの？　騒がしい方ですの？」





％v_lun0229
【桜小路ルナ】
「日本の諺に『百聞は一見に如かず』というものがある。会えばすぐに仲良くなるよ。なにせ、私ですらメルアドを教えたくらいだからな」
^chara01,file5:00
^face,file:ルナ/LUN_F_2_0_00





％v_ufj0116
【ユルシュール】
「ルナのメルアド……スイスのプライベートバンクで管理されている口座番号よりも、機密性が高いと思っていましたのに」
^chara02,file5:07





％v_lun0230
【桜小路ルナ】
「それだけ信用してるということだ。万が一あれの中身が黒かったら、私は誰も信じられなくなる」
^chara01,file4:2_
^face,file:ルナ/LUN_F_2_2_00




％v_asa0314
【小倉朝日】
「ルナ様がそれほどまでに仰る方なのですか」
^chara03,file5:00
^face,file:朝日/ASA_F_5_0_00





　どんな人なんだろう。これから来るお客様に、会う前から期待が高まってきた。ユルシュール様や瑞穂様みたいに、話しやすい人だといいな。











％v_yat0082
【山吹八千代】
「お嬢様、お客様がお見えになられたようです」
^chara04,file0:山吹八千代/,file1:YAT_,file2:S_,file3:0_,file4:0_,file5:00,show:false
^face,file:山吹八千代/YAT_F_0_0_00





^sentence,fade:cut
^chara01,file4:0_,file5:02
^chara02,file5:02





　八千代さんから声を掛けられて、僕は玄関へ向かった。ルナ様が直接出迎えると言って一緒に移動しはじめたから、ユルシュール様まで興味が湧いたらしく付いてきた。
^chara01,x:190,time:300,alpha:00
^chara02,x:690,time:300,alpha:00





^sentence,fade:rule:300:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,x:815
^chara02,x:1140
^music01,file:none







^sentence,fade:rule:300:wipe_01:$00
^bg01,file:bg/BG03c
^chara01,time:100,alpha:$FF
^chara02,time:100,alpha:$FF





　あ、しまった。そういえば、名前だけは聞いておけば良かった。八千代さんが紹介してくれるだろうけど、その一度で聞き間違いなんてしたら大変だ。
^message,show:false












％v_yat0083
【山吹八千代】
「お嬢様、いけません。荷物は私どもがお運びいたします。どうか、ご容赦のほどを」
^chara04,file5:06
^face,file:山吹八千代/YAT_F_0_0_06











％v_min0122
【柳ヶ瀬湊＠お客様】
「いいんですいいんです！　私、そういうお嬢様とかじゃないし、力とか自信あるんで」





　ん？
^se01,file:SE134











％v_min0123
【柳ヶ瀬湊＠お客様】
「ものを運ぶのは得意なんですよ。ほらうち、実家が運送会社じゃないですか」





％v_yat0084
【山吹八千代】
「ご実家の家業と、ものを運ぶ力は関係ないと思いますが……」
^chara04,file5:02
^face,file:山吹八千代/YAT_F_0_0_02





　どこかで聞いた声……ていうか会話。それも最近、っていうか今日の内に？
^se01,file:SE134A,loop:true







^chara04,file0:none
^se01,file:SE237





％v_min0124
【柳ヶ瀬湊】
「おっ邪魔っしまああーす！　ルナ久しぶり、湊だよー！　いやあ何年ぶりかなあ……」
^effect,file:effect/effect01,motion:縦揺れ,time:200
^chara05,motion:頷く,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:04,x:190,pri:580
^music01,file:BGM02
^se01,file:none
^se02,file:SE018











^sentence,fade:cut
^chara05,file5:07





％v_min0125
【柳ヶ瀬湊】
「はれっ、朝日！？　なんでこんなところに？」
^chara05,motion:ぷるぷる,time:100





％v_lun0231
【桜小路ルナ】
「また知りあいか。朝日、君とんでもなく顔が広いな」
^chara01,file5:07
^chara02,file5:01





　僕はルナ様から声を掛けられたのに返事ができなかった。だって湊が屋敷へ入った瞬間に、立ったまま真横へ倒れていたから。
^se02,file:SE130





^message,show:false
^music01,file:none
^se02,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/シャッター縦,rep0:bg/EC02






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none
^chara05,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
