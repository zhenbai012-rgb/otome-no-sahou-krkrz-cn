@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"みんなとミナト！","３月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG04c","桜小路ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂／名波七愛／サーシャ"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end





^include,allset

















































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG04c
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:M_,file3:2_,file4:0_,file5:04













^music01,file:BGM02
^se01,file:SE1009





％v_min0126
【柳ヶ瀬湊】
「じゃ、改めまして！」
^sentence,wait:click:100





％v_min0127
【柳ヶ瀬湊】
「滋賀県から来ました柳ヶ瀬湊です！　ルナとはお父さん同士が知りあいだったんで仲良くなりました！　特技は物を運ぶことです！　実家は運送会社です！　ここ笑うとこです！」
^chara01,file2:L_
^se01,file:SE1009





％v_min0128
【柳ヶ瀬湊】
「服飾業界を目指してる理由は、憧れの人の影響を受けてです！　まだ勉強を始めて一年ちょっとですが、ジャンパーをブルゾンと言える程度にはオシャレになりました！　カットソーの定義はわかりません！」
^chara01,file5:05
^se01,file:SE1009





％v_miz0062
【花之宮瑞穂】
「お久しぶりです湊さん。父の誕生日会の折は、湊さんのお父様と我が家までお越しいただきありがとうございました」
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:2_,file4:1_,file5:04,show:false,x:890





^sentence,fade:cut
^chara01,file4:2_,file5:04
^chara04,file5:00





^sentence,wait:click:100
^chara01,x:440,ay:50,time:100





^sentence,wait:click:300
^chara01,x:240,ay:0,time:200





％v_miz0063
【花之宮瑞穂】
「あの時は挨拶を交わした程度であまり話すことはできませんでしたが、縁は異なものとでも言えばいいのか、これから三年間、同じ家から同じ学び舎へ通う間柄になりました。どうか仲良くしてください」
^chara04,show:true





％v_min0129
【柳ヶ瀬湊】
「はい！　その折は！　お誘いいただいてありがとうございました！　ところで私、花之宮さんみたいにすらすら丁寧言葉出てこないので、時々無礼な発言とかあっても許していただけるでしょうか！」
^chara01,file2:S_,file5:05





％v_miz0064
【花之宮瑞穂】
「ええ、もちろん。それに、ルナと比べれば大抵のことは失礼だと思わなくなりますし」
^chara04,file4:0_,file5:04





％v_lun0232
【桜小路ルナ】
「その発言の方が失礼だ。私は敬語を使わないだけで、瑞穂に対しては比較的甘い方だ。大きい、柔らかい、と思ってはいても口に出さないはずだ」
^chara01,file5:04
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:2_,file4:0_,file5:00,x:1140
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:0_,file5:01





％v_lun0233
【桜小路ルナ】
「私が失礼なことを言うのは、自分に対して無礼な女、つまりこっちのスイス人だけだ。ああ湊、紹介しよう。こっちの金髪はユルシュール。ユルシュール＝ムキニナール＝スグマケールだ」
^chara03,file4:2_,file5:02
^se01,file:none











％v_sbj0011
【サーシャ】
「ルナ様？　自己紹介から、私の主人の名前を適当に伝えてもらっては困っちゃうわ。私の主人の名前は、ユルシュール＝スグテガデール＝ケルナグールでございます」
^chara07,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:05,show:false





^sentence,fade:cut
^chara02,file5:05





％v_ufj0117
【ユルシュール】
「ジャンメールですわ！」
^chara02,motion:驚き,speed:200
^face,file:ユルシュール/UFJ_F_2_0_05






^effect,file:effect/effect01,motion:フラッシュ,speed:300
^se01,file:SE106





％v_sbj0012
【サーシャ】
「ぶっ飛ばサレール！」
^effect,file:effect/effect01,motion:振動,value0:300,value1:50,value2:50
^chara07,file5:19





％v_ufj0118
【ユルシュール】
「欧州の名門ジャンメール伯爵家の三女、ユルシュール＝フルール＝ジャンメールですわ。世界に名立たる国際都市・ジュネーヴから来ましたの」
^chara02,file5:00
^chara04,file5:02
^chara07,file0:none





^sentence,fade:cut
^chara01,file4:0_,file5:04





％v_min0130
【柳ヶ瀬湊】
「わーっ、ジュネーヴってスイス？　ヨーロッパの中でも特に有名だよね。国際連合の機関とかいっぱいあるよね？　それも伯爵家！　すごい！　小説の中の人みたい！」
^chara01,motion:頷く,time:100
^se01,file:none











％v_ufj0119
【ユルシュール】
「気に入りました。湊さんとは仲良くできそうですわ。これからはひとつ屋根の下で暮らすのですし、私のことはユーシェと呼んでいただいて構いませんわ」
^chara02,file4:1_,file5:10





％v_lun0234
【桜小路ルナ】
「今の今まで湊を警戒していたのに、一度誉められただけで手の平を返すあたり、ユーシェは愛すべき単細胞だな。見ていて面白いから特に直そうとは思わないが」
^chara03,file4:0_,file5:08





％v_lun0235
【桜小路ルナ】
「ただし湊の勘違いに付いては色々と修正しておこう。まず大切なことだが、スイスでは貴族を制度として認めていない。それと瑞穂の実家の旧爵位はユーシェより上だ」
^chara03,file5:02





％v_lun0236
【桜小路ルナ】
「ちなみにスイスの建国は１２９１年となっているが、実際にはスイス連邦が成立した１８４８年が国家の成立とみなしていいだろう。つまり大した歴史はないということだな」
^chara01,file5:00
^chara03,file5:00





^sentence,fade:cut
^chara02,file5:05
^chara04,file5:04





％v_ufj0120
【ユルシュール】
「もう許せませんわ！　サーシャ、今すぐトマトを用意しなさい、ルナの顔にぶつけて血まみれのようにしてやります！」
^chara02,motion:頷く,time:200





％v_min0131
【柳ヶ瀬湊】
「やーでも、私そういう歴史背景とかよくわかんないし、なんかもう見た目から貴族オーラ出てるし、ユーシェは生まれつきの貴族だなって普通に思うよ！　私と違って本物のお嬢様だ！」
^chara01,file5:04





^sentence,fade:cut
^chara02,file5:04





^sentence,wait:click:300
^chara02,motion:頷く,time:200





％v_ufj0121
【ユルシュール】
「大変に気分がよろしくてよ！　オーッホッホッホ！」
^chara02,motion:頷く,time:200





％v_lun0237
【桜小路ルナ】
「ユーシェ。その単純さと笑い方は面白すぎるぞ。まあこれで同級生の紹介は終わりだ。次はそれぞれの使用人の紹介に移りたいんだが……」
^chara03,file5:03





％v_min0132
【柳ヶ瀬湊】
「うん？　お願いするよ。どうぞ」
^chara01,file5:00





％v_lun0238
【桜小路ルナ】
「いや、私付きのメイドがだな……朝日。さっきから黙っているが、私たちの会話を聞いていたか」
^chara03,file5:08




％v_asa0315
【小倉朝日】
「はいっ！？　え、あの、もも、ももちろん聞いてましたよ？　どんなご用件でしょうか」
^chara02,file5:01
^face,file:朝日/ASA_F_5_0_15
^chara04,file5:00
^chara06,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:15,show:false
^se01,file:SE134






^sentence,fade:cut
^chara01,file2:L_,file4:2_,file5:04





％v_min0133
【柳ヶ瀬湊】
「聞いてないじゃん！」
^effect,file:effect/effect01,motion:横揺れ
^music01,file:none
^se01,file:SE107











　湊のツッコミに助けられたけど、ルナ様は僕のことをしかめ面で睨んでいた。
^chara01,file2:M_,file5:00
^chara03,file4:2_,file5:05
^music01,file:BGM10





　というかごめんなさい、全然聞いてませんでした。湊の自己紹介の辺りから、声だけは耳に入ってくるけど、内容は全く頭の中に残ってません。





　だって湊が……昼に会った時はなんとか無事に話が済んで、学校が始まるまでに対策を考えなくちゃと思ってたところだったのに、湊がルナ様の知りあいだったなんて。





　どうしよう。ボロを出さない自信がない。迂闊なことを話せば、正体がバレてしまうかもしれない。





％v_lun0239
【桜小路ルナ】
「朝日。黙っているだけならともかく、ここへ座ってから、何故ずっと顔を伏せている」
^chara03,file5:08
^chara04,file5:01
^se01,file:none




％v_asa0316
【小倉朝日】
「お客様の顔を正面から見つめては、失礼かと思いまして」
^face,file:朝日/ASA_F_5_0_05
^chara06,file3:5_





％v_lun0240
【桜小路ルナ】
「ユーシェと瑞穂のときは普通だっただろう」
^chara03,file4:0_,file5:01





％v_min0134
【柳ヶ瀬湊】
「てか、顔なんか全然見ていいよ。だって朝日とは、この家へ来る前から仲良くなったんだしさ。友達友達！」
^chara01,file4:0_,file5:04





％v_miz0065
【花之宮瑞穂】
「ふふふ、私もこの家へ来る前に仲良くなったんですよ」
^chara04,file5:04





％v_lun0241
【桜小路ルナ】
「面識があるなら紹介はしなくてもいいと思うが、何故こんな態度で湊と接するのかわからない。先に知りあっていたのなら、なおさら話もしやすいだろう。朝日、その陰気な態度をいい加減にやめろ」
^chara03,file5:08




％v_asa0317
【小倉朝日】
「も、申し訳ありませんっ」
^face,file:朝日/ASA_F_5_0_04
^chara06,file5:04





　ルナ様の言ってることはよくわかる。だけど無理だよ。だって湊と……子どもの頃に一年間過ごした相手と、三年間過ごして正体バレないようにするなんて。
^chara01,file5:00





　湊は「女の子らしくなる」のを目標にしてると言ってた。それに僕が初恋……どころか、今も恋愛の対象だって。その相手が女らしくどころか、女のふりをしていたらどう思うだろう。





　あああ、バレるバレちゃう。バレたらがっかりさせるし、嫌われる。そして当然この家には居られなくなるし、もうどうすればいいのかわかんないよ。
^se01,file:SE157,loop:true





％v_min0135
【柳ヶ瀬湊】
「あ、てゆかルナは聞いてないの？　朝日はずっと体調悪かったんだって。私と会ってた時も貧血起こしたみたいに一度倒れたんだよ」
^chara01,file5:02
^se01,file:none





％v_lun0242
【桜小路ルナ】
「ん、そうだったのか。午前中は元気だったから気付かなかった。今日は気温が高かったし、相当な人混みだっただろうから、それで体調を崩したのか？」
^chara03,file5:07
^chara04,file4:1_,file5:07





　ルナ様の声が柔らかくなった。これは素の音に近いんだろうか。顔色が悪い理由は健康上の理由じゃないから、騙してるみたいでとても申し訳ない。





　でも今は男であることを隠すために……ごめんなさい、嘘をつきます。




％v_asa0318
【小倉朝日】
「申し訳ありません。お客様が来ると聞いていたので、役目を放棄するわけにもいかず、言いだせませんでした」
^face,file:朝日/ASA_F_5_0_13
^chara06,file5:13





％v_lun0243
【桜小路ルナ】
「そうか、無理をさせて悪かった。強い陽の光の下を歩く辛さは私もよく知っている。すまなかったな」
^chara03,file5:06





　ルナ様がすごく優しい……だから余計に心が痛む。嘘をついてごめんなさい。明日はとびきりの料理を作ってお返しします。
^se01,file:SE124





％v_min0136
【柳ヶ瀬湊】
「朝日」
^chara01,file2:L_,file4:2_,file5:01
^se01,file:none






^chara01,file2:L_,time:300




％v_asa0319
【小倉朝日】
「はっ」
^face,file:朝日/ASA_F_5_0_16
^chara06,file5:16
^se01,file:SE131





　ルナ様に感謝してたら、気付いたときには湊が間近まで近付き、僕の顔を覗きこんでいた。






^se01,file:SE134





　え、なにして……あんまり近付かれると正体バレそうで怖いよ？
^se01,file:none





％v_min0137
【柳ヶ瀬湊】
「目はしっかりしてるね。でも、一度倒れてるんだから、ちゃんと言わなくちゃ駄目だよ？　お姉さんとの約束だ！」
^chara01,file5:00
^se01,file:SE108





　どうやら湊も僕の身体の心配をしてくれたみたいだ。この幼なじみの優しさは相変わらずだ。





^sentence,fade:cut
^chara04,file5:05





^sentence,wait:click:300
^chara03,motion:ぷるぷる,time:200
^chara04,x:790,time:200
^se01,file:SE103





^sentence,fade:cut
^chara03,file5:07
^chara04,file4:2_





^sentence,wait:click:300
^chara02,motion:ぷるぷる,time:200
^chara03,x:465,time:200
^chara04,x:990,pri:545,time:200
^se01,file:SE103





^sentence,fade:cut
^chara02,file5:07
^chara04,file4:0_,file5:04





^sentence,wait:click:200
^chara02,x:1240,time:200
^chara04,x:815,pri:555,time:200






^chara04,file2:L_





　そして何故か瑞穂様まで顔を間近に寄せてきた。僕との親密度の高さで湊への対抗心があるみたいだけど、僕がどうして彼女にそこまで気に入られてるのかは未だにわからない。





　東京で最初に知りあった友人、ってのが大きいんだろうけど、嬉しい反面複雑だ。だって僕は男だから。











％v_lun0244
【桜小路ルナ】
「湊への紹介も済んだし、朝日は部屋へ戻るといい。それと明日は無理せず、朝の体調を八千代に報告すること。これは命令だ、わかったな？」
^chara03,file5:01




％v_asa0320
【小倉朝日】
「はい。畏まりました」
^chara01,file2:S_,x:140
^face,file:朝日/ASA_F_5_0_03
^chara04,file2:S_,file5:01
^chara06,file5:03





^sentence,fade:cut
^chara02,file5:01





　ルナ様は普段が厳しいけど、根っこは優しい。たとえ「ツッパリが雨の日に捨て犬を抱きしめると優しく見える法則」だとしても、ルナ様になら騙されてもいい。
^chara02,x:1140,time:300
^se01,file:none





^sentence,fade:cut
^chara01,file5:07





％v_min0138
【柳ヶ瀬湊】
「あ、もうちょっとだけ」
^effect,file:effect/effect01,motion:横衝撃
^se01,file:SE108





　だけど部屋へ戻ろうと立ったら、湊に服の裾を掴まれた。





％v_min0139
【柳ヶ瀬湊】
「朝日が部屋へ戻る前に、うちのメイドの紹介だけしておきたいんだ。体調のことがあるし、手短に済ませるから」
^chara01,file5:04





　あ、そういえば。さっきから、湊の隣に静かなメイドさんが控えている。せっかくの紹介の場を僕の体調のせいで予定を狂わせちゃって申し訳なかったかもしれない。
^chara01,file0:none













^sentence,fade:cut
^chara01,file0:名波七愛/,file1:NAN_,file2:S_,file3:1_,file4:0_,file5:08,show:false,x:15,time:0





％v_nan0001
【名波七愛＠湊のメイド】
「うちのお嬢様が訪ねてきた日に体調崩してんじゃねえよ。それがおまえの仕事だろうが。お陰で私も考えてた挨拶を短くしなくちゃいけねえじゃねえか。あーもう、うざってえな。死ね。犬小屋で」
^message,fontsize:2:2
^chara01,file0:名波七愛/,file1:NAN_,file2:S_,file3:1_,file4:0_,file5:08,show:true,x:15
^music01,file:BGM22





　え？
^message,fontsize:24:24
^se01,file:SE134





　何かいま……小声だけど、僕への批判が聞こえたような……。




％v_asa0321
【小倉朝日】
「あ、あの。まだご挨拶しておりませんでした。ルナ様付きの小倉朝日です。よろしくお願いいたします」
^face,file:朝日/ASA_F_5_0_06
^chara06,file5:06





^sentence,fade:cut
^chara01,file5:02





％v_nan0002
【名波七愛＠湊のメイド】
「小倉朝日……？　ええと小倉朝日は、湊お嬢様に近づきすぎ……」
^message,fontsize:19:19
^chara01,x:90,time:100




％v_asa0322
【小倉朝日】
「はい……は？」
^message,fontsize:24:24
^chara02,file5:02
^chara03,file5:02
^face,file:朝日/ASA_F_5_0_07
^chara04,file4:1_,file5:02
^chara06,file5:07





％v_nan0003
【名波七愛＠湊のメイド】
「私がホテルで準備してる間、湊様が一人のところを狙って、取り入ろうとでもしてたの……帰ってから『朝日』って名前ばかり聞いていたせいで、気分が悪い……明日の朝日も嫌いになりそう……」
^message,fontsize:19:19
^chara01,file5:04







^message,fontsize:24:24





％v_min0140
【柳ヶ瀬湊】
「な、七愛？　よく聞こえないけど、失礼なこと言ってないよね？　朝日に失礼なこと言ったら怒るよ！」
^chara01,file5:01
^chara03,file5:04
^chara05,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:1_,file5:03,show:false,x:290
^se01,file:none





％v_nan0004
【名波七愛】
「…………」
^chara01,file5:03





　僕には聞こえるけど、湊には届かないように音量と顔の向きを調節して……。





％v_min0141
【柳ヶ瀬湊】
「ごめんね皆。この子、すごく丁寧にお世話してくれるんだけど、ちょっと声が小さかったり、口が悪いのが玉に瑕で。たは、たははー」
^chara05,file4:0_,show:true





^sentence,fade:cut
^chara06,file5:08




％v_asa0323
【小倉朝日】
「いえ、気にしておりません」
^chara02,x:1140,time:300
^chara03,x:640,time:300
^face,file:朝日/ASA_F_5_0_08
^chara04,x:890,time:300
^chara05,x:390,time:300





％v_nan0005
【名波七愛＠七愛】
「七愛もあなたから気にされたくないし」
^message,fontsize:19:19
^chara01,file5:02






^se01,file:SE811




％v_asa0324
【小倉朝日】
「ええっ！？」
^message,fontsize:24:24
^chara06,file5:15











【七愛】
「…………」
^chara01,file5:03





　な、なにこの人？　何故か僕とても嫌われてる？　ていうか憎悪？　憎まれてる！？





^sentence,fade:cut
^chara01,file5:06





％v_nan0006
【名波七愛】
「皆様、はじめまして。柳ヶ瀬家メイド、名波七愛でございます……この度は私が虫垂炎を起こして入院したために、湊お嬢様の到着を遅らせ、予定を狂わせて申し訳ありません……」
^chara01,x:140,time:300





％v_nan0007
【名波七愛】
「本来なら、私の事情で湊お嬢様の予定を狂わせるなど万死に値するのですが、これから三年間お世話をする使命を考えると、まだすべきことがあると気付き……『生きようと私は思った』」
^chara01,file5:02











％v_nan0008
【名波七愛】
「趣味は首刈り、武器は鉞、好きなものは遠距離からの闇討ち……大好きなものは三島……三島、由紀夫」
^chara01,file5:06





　あ……さっきの「生きようと私は思った」って、三島由紀夫の「金閣寺」の一文だ。











^sentence,fade:cut
^chara01,file5:05





％v_nan0009
【名波七愛】
「嫌いなものは大蔵遊星。あの男だけは、七愛許さない……そして今日から小倉朝日も嫌い」
^message,fontsize:19:19
^chara01,x:15,time:100










　嫌われてる！
^message,fontsize:24:24
^chara05,file4:1_
^chara07,file0:emotions/,file1:？,x:240,y:640,rotz:90
^se01,file:SE812





^sentence,fade:cut
^chara01,file5:03
^chara07,file0:none




％v_nan0010
【名波七愛】
「七愛は死なない。あいつを殺すまで……よろしく」
^message,fontsize:19:19
^chara01,x:140,time:100



％v_asa0325
【小倉朝日】
「どどっ、どうして遊星様や私はそこまで名波さんに嫌われているのでしょうか。心当たりがありません」
^message,fontsize:24:24
^face,file:朝日/ASA_F_5_0_04
^chara06,file5:04





％v_nan0011
【名波七愛】
「七愛は湊お嬢様に害ある人を許さない……七愛は、お嬢様が好き。お嬢様のためだけに生きてるから……お嬢様がいつも名前を口にする大蔵遊星は許さない……そして今日は、小倉朝日の名前ばかりを聞いたから」
^chara01,file5:00




％v_asa0326
【小倉朝日】
「湊様、助けてください……」
^face,file:朝日/ASA_F_5_0_14
^chara06,file5:14
^se01,file:SE826





^sentence,fade:cut
^chara05,file4:0_,file5:05





％v_min0142
【柳ヶ瀬湊】
「こら七愛！　朝日になにかしたら私が怒るよ！」
^chara05,motion:頷く,time:100





^sentence,fade:cut
^chara03,file5:09





^sentence,wait:click:200
^chara03,x:490,time:200





^sentence,fade:cut
^chara03,pri:560





％v_lun0245
【桜小路ルナ】
「いいや七愛、私が許す。好きにするがいい、私は朝日の困る顔をもっと見たい」
^chara03,x:640,time:200











　ルナ様酷い！
^chara05,file4:2_,file5:03
^se01,file:SE809





％v_nan0012
【名波七愛】
「ルナ様ありがとうございます、この御恩は忘れません……私はもう決して、ルナ様には逆らいません。靴は一日に何回舐めればよろしいでしょうか」
^chara01,file5:07











　そして絶対権力者には逆らわないこの要領の良さ！
^se01,file:SE810
^message,fontsize:24:24





％v_lun0246
【桜小路ルナ】
「朝日を困らせてもいい……が、今日は朝日の体調が悪いから手を出すな。そうだな、ちょっかいを出すなら学校が始まるまで待て。その場合も身体に傷を付けるのは許さない。それと私の靴は舐めなくていい」
^chara03,file5:02





％v_nan0013
【名波七愛】
「わかりました。ルナ様のお言葉には、湊お嬢様の言い付けと同じように従います……」
^chara01,file5:01





^sentence,fade:cut
^chara02,file5:04





^sentence,wait:click:200
^chara02,x:1290,time:200





^sentence,fade:cut
^chara02,pri:557





％v_ufj0122
【ユルシュール】
「オーッホッホッホ！　それでは私の言うことにも従ってくださるわね！」
^chara02,x:1140





％v_nan0014
【名波七愛】
「うるさいスイス人。全身の血を献血でもしてろ」
^chara01,file5:04






^sentence,fade:cut
^chara02,file5:07





％v_ufj0123
【ユルシュール】
「ですわ！？」
^message,fontsize:29:29
^chara02,motion:ぷるぷる,time:100
^se01,file:SE811





　ああ……名波さんの格付けでは、ルナ様≧湊≧瑞穂様＞＞＞ユルシュール様なんだ。
^message,fontsize:24:24
^chara02,file5:06











％v_lun0247
【桜小路ルナ】
「では七愛。悪いが朝日を部屋まで送ってやってくれ」
^chara03,file5:09




％v_asa0327
【小倉朝日】
「ルナ様！？　お許しください、私が殺されちゃいます！」
^face,file:朝日/ASA_F_5_0_15
^chara06,file5:15
^se01,file:SE812





％v_nan0015
【名波七愛】
「大丈夫、まだ手を出さないから……休戦の言い付けは守るの。胸糞は悪いけど、お嬢様のためだから……」
^chara01,file5:00
^chara04,file4:0_,file5:01
^chara05,file5:01





％v_nan0016
【名波七愛】
「さ、私の肩へ掴まって。大丈夫、怖くない……まだ何もしない……『まだ』『まだ』『まだ』」
^chara01,file2:L_,file5:02,x:30




％v_asa0328
【小倉朝日】
「ル、ルナ様、ルナ様ああああっ！」
^effect,file:effect/effect01,motion:縦揺れ
^chara01,file0:none
^face,file:朝日/ASA_F_5_0_10
^se02,file:SE221
^se01,file:SE020





　だけどルナ様は、悲しむ僕の顔を恍惚の表情を浮かべながら見つめるだけで、救いの手は差しのべてくれなかった。ぐすん。
^chara01,file0:名波七愛/,file1:NAN_,file2:L_,file3:1_,file4:0_,file5:01,show:false,x:640
^chara03,file5:04





^message,show:false







^sentence,fade:anime:$timeshutter:アニメーション/シャッター夜_縦
^bg01,file:bg/BG06c
^chara01,file0:名波七愛/,file1:NAN_,file2:L_,file3:1_,file4:0_,file5:01,show:true
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none
^chara05,file0:none
^music01,file:none
^se01,file:none
^se02,file:none










％v_asa0329
【小倉朝日】
「あの、できれば名波さんとも仲良くしたいのですが……」
^message,show:true
^face,file:朝日/ASA_F_5_0_05
^chara06,file5:05
^music01,file:BGM11













％v_nan0017
【名波七愛】
「うるせえな、話し掛けんじゃねえよ雌豚。どうせ男に突っこまれたらひぃひぃ口にするビッチの癖に。湊お嬢様に悪い男なんか紹介したらブッ殺してやる。殺すじゃねえ、バラしてやる。みじん切りにしてやる」
^message,fontsize:2:2
^chara01,file5:08





　小声だけど、今度は間近にいるせいで、何を言ってるかよく聞こえる……うう、僕はビッチになれません。男なので。
^message,fontsize:24:24





％v_nan0018
【名波七愛】
「部屋はどこ？」
^chara01,file5:02




％v_asa0330
【小倉朝日】
「一階の南側です……ごめんなさい、一番遠くて」
^face,file:朝日/ASA_F_5_0_13
^chara06,file5:13





％v_nan0019
【名波七愛】
「ああ重い……でも好きでやってるわけじゃないから。言い付けだから仕方なくやってるだけ……でも気分がいいから、もっと謝って……」
^chara01,file5:06,show:true





^sentence,fade:rule:300:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^se01,file:SE234







^sentence,fade:rule:300:wipe_01:$00
^bg01,file:bg/BG07c











％v_asa0331
【小倉朝日】
「んぷっ！」
^message,show:false
^effect,file:effect/effect01,motion:縦揺れ
^se02,file:SE208





％v_nan0020
【名波七愛】
「ん……もっとかわいい声出すのかと思ったら下品。そういうカワイ子ぶらないところは嫌いじゃない」
^chara01,file2:S_,file5:03,show:true





　怪我の功名。普段は気を付けてるつもりの男の声が、名波さんから好意的に捉えられたみたいだ。





　それなら攻めこんでみよう。このまま黙って嫌われ続けるよりも、せめてマイナスからゼロへ戻る努力だけはしないと。




％v_asa0332
【小倉朝日】
「あ、あの」
^face,file:朝日/ASA_F_5_0_08
^chara06,file5:08
^se01,file:none





％v_nan0021
【名波七愛】
「あ、言い忘れたけど、湊お嬢様に指一本でも触れたら、私の胸が痛んだ分と同じだけの嫌がらせ……そうだ、胸の痛みだと分かりやすいよう、同じ数、同じ時間だけ、あなたの乳房を掴むから……」
^chara01,file5:02




％v_asa0333
【小倉朝日】
「明らかに故意じゃない場合は許してください」
^face,file:朝日/ASA_F_5_0_14
^chara06,file5:14





％v_nan0022
【名波七愛】
「恋じゃない場合？　んー……そこに愛がなければ許してあげる……」
^chara01,file5:04





　平にご容赦を願うと、名波さんは蔑んだ目をこちらへ向けつつ部屋から出て行った。僕は放りすてられたベッドの上からそれを見ていた。
^chara01,file0:none
^se01,file:SE235
^se02,file:none




％v_asa0334
【小倉朝日】
「つっ……」
^face,file:朝日/ASA_F_5_0_03
^chara06,file5:03





　疲れたあ。





　ああ、でも。名波さんの性格には驚いたけど、きっと彼女から誤解される要素が僕にあるのがいけないんだろうな。





　それにもし彼女と争ったりすれば、湊が悲しむかもしれない。それに恨みを買って監視されたりしても、自分が損するだけだから喧嘩はしない方がいい。





　そう。現状だと、名波さんも含めて僕の性別はバレてない。りそなの援護があったにしても、昼間だって隠し通せたじゃないか。





　そうだ、まだ大丈夫。湊が知ってる僕は子どもの頃の姿だ。従姉妹の設定も効いて、露程も大蔵遊星だとは思ってないはずなんだ。
^se01,file:none





　そう、男だとは思われてない……。





　……そこに喜んでる僕ってどうなんだろう。むしろ全く疑われてないことに、男として反省を覚えるべきじゃ……いや、そんなことを考えたら本当にバレるかもしれない。この考え方は封印しよう。





　これからより一層、女として見られるように努力しなくちゃいけない。





　ふう。卒業式まで女として過ごして、三年後に性別を戻して生活する日が来たとして……ちゃんと男らしくできるのかな。少し心配だ。





　それと性別を戻したら、ルナ様や湊と今みたいに仲良く話したりはできるのかな……。
^sentence,fade:rule:300:wipe_10
^bg02,file:bg/BG_bl
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:2_,file5:01,x:390
^chara05,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:1_,file5:01,x:890





　まだ一ヵ月も過ぎていないけど、ルナ様も久しぶりにあった湊も、優しかったり楽しかったりいい人ばかりだ。その温かさは、今までの僕の生活にはないものだった。





　僕は今の生活を好きになり始めているのかもしれない。
^sentence,fade:rule:300:wipe_09
^bg02,file:none
^chara02,file0:none
^chara05,file0:none




％v_asa0335
【小倉朝日】
「好き……」
^face,file:朝日/ASA_F_5_0_01
^chara06,file5:01
^se01,file:SE134





　す、好きって単語で思いだした。そういえば湊って僕のこと好きなんだ。





　でもそれは忘れるようにしなくちゃ。いま男に戻ったとしても気持ち的に湊と付きあえるわけじゃないし、本人もまだ僕には知られたくないはずだ。







^se01,file:SE227





％v_min0143
【柳ヶ瀬湊】
「あさひー」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:00,show:false






^se02,file:SE134





　わああああ！
^effect,file:effect/effect01,motion:横揺れ





　湊のことを考えていた時に本人がやってきた。心臓がどくんと大きく跳ねた。




％v_asa0336
【小倉朝日】
「はいなんでしょう……ドアは開いてます」
^face,file:朝日/ASA_F_5_0_05
^chara06,file5:05







^se01,file:SE245





％v_min0144
【柳ヶ瀬湊】
「ほんと？　じゃあお邪魔しまーす」
^chara01,file5:04,show:true





　湊は相変わらずの笑顔で、でも少し心配そうな色を混ぜた表情を浮かべながら部屋へ入ってきた。
^se02,file:none





％v_min0145
【柳ヶ瀬湊】
「ごめんね、うちのメイドがきついこと言ってるみたいで。いつも声が小さいから、よく聞こえないんだけど……でもあの子、本当は悪い子じゃないんだよ。許してあげて」
^chara01,file4:2_,file5:03





　そうだね、きっと湊のことを心配してるから故の言動なんだよね。





％v_min0146
【柳ヶ瀬湊】
「てか、顔色戻ったね！　横になったからかな？　さっきよりも体調良さそうに見える」
^chara01,file5:04




％v_asa0337
【小倉朝日】
「え？　あ、そ、そうですね。はい、楽になりました」
^face,file:朝日/ASA_F_5_0_16
^chara06,file5:16






^se01,file:none





　湊はベッドの縁へ座りながら、僕を見てにこにこし始めた。割と顔は近かった。
^chara01,file2:M_,file4:2_





％v_min0147
【柳ヶ瀬湊】
「ね、朝日」
^chara01,file5:00




％v_asa0338
【小倉朝日】
「はい」
^face,file:朝日/ASA_F_5_0_01
^chara06,file5:01





％v_min0148
【柳ヶ瀬湊】
「朝日と話してると、昔のゆうちょと話してるみたいに思う瞬間があるんだあ」
^chara01,file5:04





　うん、本人だからね。正解だよ。





％v_min0149
【柳ヶ瀬湊】
「私が振りまわしたり……あ、物理的にじゃなくてね。うん、無茶言ったり馬鹿やったりしても、ゆうちょは少し困った顔で笑って、でも付いてきてくれて……」
^chara01,file5:02





％v_min0150a
【柳ヶ瀬湊】
「でもずっと後を付いてくるのかと思ったら、私が花瓶を割ったとき、手を引いて二人で謝りに行ってくれたり、はっとするような男らしさを見せてくれる時もあったんだ」
^chara01,file5:00





　男らしい……そうだったかな。その一つ一つは思いだせないけど。





％v_min0151
【柳ヶ瀬湊】
「だから『かわいい』って言われた時はムッとしたけど、自分のどこかで『男の子に女の子として扱ってもらった』って気持ちはあったんだろうね」
^chara01,file5:04
^chara03,file0:大蔵りそな/,file1:RES_,file2:S_,file3:0_,file4:0_,file5:01,show:false,x:$c_right





^sentence,fade:anime:300:アニメーション/3DTile
^bg02,file:bg/BG28a,imgfilter:mono
^chara01,show:false
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:10,x:$c_left,imgfilter:mono
^chara03,file0:大蔵りそな/,file1:RES_,file2:S_,file3:0_,file4:0_,file5:01,show:true,x:$c_right,imgfilter:mono





　かわいい……そういえば昼に喫茶店で話したときに、僕がそう言ったと話してた。僕自身はその、申し訳ないことに、その時の会話をはっきりと覚えてるわけじゃないけど。





％v_min0152
【柳ヶ瀬湊】
「その時は『かわいくなんかない！』ってゆうちょのこと叩いちゃったけど、次はもうそんなことしない。『ありがとう、ゆうちょのために頑張ったよ』って答えたいんだ」
^sentence,fade:anime:300:アニメーション/3DTile
^bg02,file:none
^chara01,file5:00,show:true
^chara02,file0:none
^chara03,file0:none





％v_min0153
【柳ヶ瀬湊】
「そのためには、もう一度『かわいい』って言ってもらえるだけの見た目にならないとねえ……たはは、これでも努力したんだもん。ゆうちょが自然にかわいいと認めちゃうくらいの女になりたいよ」
^chara01,file4:0_




％v_asa0339
【小倉朝日】
「それは、大丈夫だと思います。きっと、今の湊様なら」
^face,file:朝日/ASA_F_5_0_00
^chara06,file5:00





　だって湊だと気付かずに出会った時の僕の印象は「女の子らしくてかわいい」だったんだから。





％v_min0154
【柳ヶ瀬湊】
「たは、ありがと。なんかゆうちょの面影がある朝日に言われると自信湧くね」
^chara01,file5:03





^sentence,fade:cut
^chara01,file4:1_





％v_min0155
【柳ヶ瀬湊】
「てかごめん！　体の心配して見に来たのに、自分の恋愛話ばっかりしてて。朝日はゆうちょの従姉妹なんだから、そんなこと言われても困るよね」
^chara01,motion:頷く,speed:200




％v_asa0340
【小倉朝日】
「そんなことはありません。また私で良ければ、いつでも話しに来てくださ――」
^face,file:朝日/ASA_F_5_0_06
^chara06,file5:06





　あれっ、話しに来ていいのかな？　僕だと気付いてないのに、僕への恋心を語らせちゃ駄目なんじゃ？





　だけど答えが出る前に、湊はぱっと咲いた花のような明るい笑顔を浮かべていた。





％v_min0156
【柳ヶ瀬湊】
「ありがとっ！　お言葉に甘えて、これからもちょくちょく遊びに来るから仲良くしてね！」
^chara01,file4:0_,file5:04





　それに接触が増えると性別がバレる確率も高くなる……なんてことに気付いたけど後の祭りだった。せめて「仕事の手の空いたときならお付き合いします」程度にしておけばよかった。




％v_asa0341
【小倉朝日】
「は、はい。三年間よろしくお願いいたします。桜小路家の使用人として心を込めてお世話いたします」
^face,file:朝日/ASA_F_5_0_08
^chara06,file5:08





％v_min0157
【柳ヶ瀬湊】
「まーたそんなのいいって！　でも周りの目が気になるって言うなら、たまには二人でどこか出かけたりしよーね！　二人きりならお嬢様とか関係ないし！」
^chara01,file5:03





　湊はすっくと立ちあがった。話しに来たというより、僕の身体が心配で、軽く様子を見に来ただけみたいだ。
^chara01,file2:S_,file5:00





％v_min0158
【柳ヶ瀬湊】
「それじゃみんなのとこ戻るね。朝日は早く寝ないと駄目だよ？」
^chara01,file4:2_




％v_asa0342
【小倉朝日】
「はい。おやすみなさいませ」
^face,file:朝日/ASA_F_5_0_06
^chara06,file5:06





％v_min0159
【柳ヶ瀬湊】
「うん、おやすみ」
^chara01,file5:04





　最後に湊が、布団の上からぽんと体を叩いてくれた。






^chara01,file0:none





　湊は優しいな……一本気なところは変わってない。昔の僕は、湊のそんな性格が大好きだった。
^chara04,file0:名波七愛/,file1:NAN_,file2:S_,file3:1_,file4:0_,file5:08,show:false,x:1600,time:100





　性別は隠したままだけど、仲良くできるといいな……ん？　ドアに隙間が開いてる？
^chara04,file0:名波七愛/,file1:NAN_,file2:S_,file3:1_,file4:0_,file5:08,show:true,time:100








^music01,file:none





％v_nan0023
【名波七愛】
「お嬢様に触んなっつっただろうが、何いきなり人の言うこと無視してんだよあの馬鹿。虫か？　虫けらだから人の言うこと無視したのか？　ウェットに飛んだ冗句じゃねえか、だったら虫みてえに潰してやるよ」
^message,fontsize:4:4
^chara04,x:1300,time:100











％v_nan0024
【名波七愛】
「テメエは過去に見てきたどの女よりも可愛さが完成されているのに、何故かどこか女性らしさが欠けていて、そこにお嬢様が惹かれていくんじゃないかと思うと七愛は妬ましく憎らしくとても恐ろしい」





％v_nan0025
【名波七愛】
「『それは完全を夢みながら完結を知らず、次の美、未知の美へとそそのかされていた』。恋とは無縁そうだから今回は許してやるけど、次はない、七愛はもう許さない、二度と許さない許さない許さない……」











％v_nan0026
【名波七愛】
「『ポケットをさぐると、小刀と手巾に包んだ○○○○○の瓶とが出て来た』。七愛はいつでもクチュッとやれる。くたばれリア充、私は生まれた時から約束された幸福を猜む。貴様のことだアアアァー！　ウワァー！」
^message,fontsize:7:7







^message,fontsize:24:24
^chara04,x:1600,time:100





　やがてドアは自然に閉まったけど、その後も外から恨めしい声が聞こえてきた。僕はドアの前から、ごめんなさい、許してくださいと何度も、何度も謝った。
^se01,file:SE246





^message,show:false






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/シャッター縦,rep0:bg/EC02
^face,file:none
^se01,file:none






^sentence,fade:catch
^bg04,file:none,rep0:none
^bg01,file:none
^chara04,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
