@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootAfter.s"
\cal,_SelectFile = "Scenario\selectAfter.s"

































^Filedmon

















^checkpoint,0
^savescene,"人生模様","８月下旬"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG10c","小倉朝日／桜小路ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂／山吹八千代／名波七愛／サーシャ／杉村北斗／大蔵りそな／女子生徒Ｃ"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end
















^include,allset

































































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:ev_after/UFJ31A
^face,show:false
















％v_ufj33001
【ユルシュール】
「ですわー……」
















「ですわ」が出ちゃった。
















　今この部屋には二人きり。僕と僕の恋人だけだ。
















　その恋人と言えば、恋愛対象の前ではあまり見せてはいけない系のだらしなさで、ベッドへ横たわっていた。
















％v_ufj33002
【ユルシュール】
「出ませんわー……」
















％v_ufj33003
【ユルシュール】
「やる気、出ませんわー……」

































^message,show:false
^face,show:true
















^sentence,fade:rule:500:wipe_09:$01
^bg01,file:bg/BG10c
















　僕の恋人――ユーシェは、体をごろりと傾けて天井を仰いだ。ますます他人には見せられない格好に進化……いや、珍化した。
















　普段はあれほど貴族としての振る舞いに気を付けているのに。
















　あ、気を付けてはいないか。ユーシェの立ち振る舞いは、彼女の中でそれが自然な動きになるほど、その体に馴染んでるように見える。
















　つまり、生まれついての貴族という奴だ。お姫様、なんて単語が似合うひとだ。
















　実際、上流階級の子女が集まる僕たちのクラスの中において、ユーシェほど「お姫様」に相応しい女性は、恋人の贔屓目で見ても、とんとんで瑞穂様ひとりだろう。
















　そんな彼女がまるで、りそ……一般家庭において家族同士でしか見せないような、だらしない体勢で寝転がっている。
















　ただ、それでも一定のオーラは失わないから凄いと思う。その衣服から伸びる白い手足は、冗談のように細く、長く、他の女性が美容の修練を放りなげたくなる程度に、神様は不公平だった。

































％v_asa33001
【小倉朝日＠大蔵遊星】
「ユーシェ……せっかくの美人が台無しだから、座ったらどうかな？」
^face,file:朝日/ASA_F_5_0_06
















^message,show:false
^face,show:false

















^sentence,$wipe_08,fade:rule:500:wipe_08:$01
^bg01,file:ev_after/UFJ31B
















％v_ufj33004
【ユルシュール】
「遊星さんが私を美人だと誉めてくれるんですか？」
^music01,file:BGM03
















　体がごろりと動いて僕の正面に向いた。でも寝転がるのはやめないみたいだ。
















％v_ufj33005
【ユルシュール】
「ようやく少し活力が湧きました。キスしてくれたら、もっとしゃんとするかもしれませんよ？」
















％v_asa33002
【小倉朝日＠大蔵遊星】
「日本人はそんな簡単にキスをしたりはしないよ。大切な時にするから、気持ちが伝わると思うんだ」
















％v_ufj33006
【ユルシュール】
「それでは恋人に愛情を伝えられないじゃありませんか」
















％v_asa33003
【小倉朝日＠大蔵遊星】
「言葉で伝えるよ。ユーシェが好きだって」
















％v_ufj33007
【ユルシュール】
「日本人の恋愛観で私の気持ちを測らないでください。言葉よりも行動が先です。好きだという前にキス、キスです、キスしてください」
















　ユーシェは、その長い手足をばたつかせて、子どものような駄々をこね始めた。
^se01,file:SE221

















^bg01,file:ev_after/UFJ31A
















％v_ufj33008
【ユルシュール】
「キスしたいです……ううっ、キス……恋人同士の熱いキス……遊星さんのキス……」
















　そしてまたおだらけモードへ戻ってしまった。というよりも、さらに酷くなった気さえする。
















　でもそれが仕方のないことだというのは、実のところ僕もわかっていた。

































^sentence,$wipe_09,fade:rule:500:wipe_06:$01
^message,show:false
^bg01,file:bg/BG_wh
^face,show:true
^music01,file:none
















^sentence,fade:rule:500:wipe_06:$01
^bg01,file:bg/BG30c
^music01,file:BGM11
















　その理由は今日の夕食時に遡る。あの、八千代さんからの報告のせいで――


































^sentence,fade:anime:500:アニメーション/3DTile
^message,show:false
^bg01,file:bg/BG_wh
















^sentence,fade:anime:500:アニメーション/3DTile
^bg01,file:bg/BG04b,imgfilter:none
^ef02,file:effect/回想_白枠
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:3_,file4:0_,file5:04,x:$center

































％v_min33001
【柳ヶ瀬湊】
「おーっす、今年も滋賀のお土産持ってきたぜー！　今年はなにかな？　なにかな？」
















％v_min33002
【柳ヶ瀬湊】
「なんと去年と代わり映えしない、土山のお茶とおいしいバームクーヘンでしたー！」
^chara03,file5:08
^se02,file:SE152
















％v_min33003
【柳ヶ瀬湊】
「でも他にも色々もらってきたんだよ。朝宮のお茶とか、水羊羹みたいな和菓子もあるよ。ほらユーシェ、食べなよ」
^chara03,file5:00
















％v_ufj33009
【ユルシュール】
「これから夕食ですよ？　全く……なんです、この黒い塊は。ゼリーにしては色が黒すぎるんじゃありません？　まあ湊だから信用しますけど、私を騙しているわけではありませんよね？」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:1_,file5:03,x:$c_right
^chara03,file4:2_,x:$c_left,time:300
















％v_ufj33010
【ユルシュール】
「ふおおおおおいしいですうううぅー！　とても甘いのに不思議と甘すぎず、つるんと滑るような舌触りと歯ごたえの良さ！　フランスにもこんなお菓子はありません、なんなのですこれはー！？」
^chara02,motion:ぷるぷる,file2:L_,file4:0_,file5:04,x:$center
^chara03,show:false
















％v_lun33001
【桜小路ルナ】
「ちっ。気に入るのがわかっていたから、今まであえて出さずにイロモノ系のデザートばかり食べさせてきたのに。全く、なんてことをしてくれるんだ湊」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:05,x:$c_left
^chara02,show:false
^chara03,file4:0_,file5:03,show:true,x:$c_right,time:0
















％v_miz33001
【花之宮瑞穂】
「羊羹にはまた、お茶がとても合うの。滋賀の朝宮茶は、宇治に住む親戚が、地元のお茶より好んで飲む場合もあるほどだから試してみて？」
^chara01,show:false
^chara02,file2:S_,file4:1_,file5:01,show:true,x:$c_right
^chara03,show:false
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:2_,file5:04,x:$c_left
















％v_ufj33011
【ユルシュール】
「ああ……とても心が落ちつく……これが日本の心……」
^chara02,file5:00

































％v_sbj33001
【サーシャ】
「本当に、なんて美しい色なんだろう。僕の目利きでは、１００ｇで三千円は下らない代物だね」
^chara02,show:false
^chara04,show:false
^chara05,file0:サーシャ/,file1:SBJ_,file2:S_,file3:1_,file4:0_,file5:00
















％v_miz33002
【花之宮瑞穂】
「サーシャさん、凄い！　外国の方がこの茶葉の価値を見抜けるなんて……私の目利きとほぼ同じですね」
^chara04,file4:0_,file5:07,show:true,x:$c_left
^chara05,x:$c_right,time:300
















％v_min33004
【柳ヶ瀬湊】
「えっ、そんなすごいものだったの？　私、近所のおっちゃんに持たされただけだったんだけど」
^chara03,file4:1_,file5:07,show:true,x:$center
^chara04,show:false
^chara05,show:false
















％v_min33005
【柳ヶ瀬湊】
「え、七愛。私、もしかしてもったいないことしてる？」
^chara03,file5:02
















％v_nan33001
【名波七愛】
「はっきり言っても良いのでしょうか……スイス人に飲ませるには、勿体ないことこの上ない程のお茶っ葉です……最高級の品質です……」
^chara03,x:$c_left,time:300
^chara06,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:01,x:$c_right
















％v_min33006
【柳ヶ瀬湊】
「こら七愛！　ユーシェのこと悪く言わない！」
^chara03,file5:03
















％v_miz33003
【花之宮瑞穂】
「私はお菓子だと湊と被るかなと思って、お香を買ってきたんだ。ユーシェは特に鼻が利くから、日本の香りも楽しんでもらいたくて」
^chara03,show:false
^chara04,file5:00,show:true,x:$center
^chara06,show:false
















％v_ufj33012
【ユルシュール】
「あら、本当……火を点ける前から、オリエンタルな香りが漂ってきて……うーん、素敵です……」
^chara02,file4:0_,file5:04,show:true
^chara04,file4:2_,file5:04,x:$c_left,time:300
















％v_lun33002
【桜小路ルナ】
「随分と幸せそうだな。良かったな、この世の天国を味わえて」
^chara01,file5:06,show:true
^chara04,show:false
















％v_ufj33013
【ユルシュール】
「ええ、嗅覚も味覚も満たされて幸せです。お土産とは素晴らしいものですね、オーッホッホッホ！」
^chara02,file4:1_
















％v_min33007
【柳ヶ瀬湊】
「そんじゃお返し」
^chara01,show:false
^chara02,show:false
^chara03,file4:0_,file5:04,show:true,x:$center,time:0
















％v_ufj33014
【ユルシュール】
「は？」
^chara02,file4:0_,file5:01,show:true,x:$center
^chara03,show:false
















％v_min33008
【柳ヶ瀬湊】
「今年はユーシェも朝日と一緒に実家へ帰ったんでしょ？　じゃあスイス土産。私、交換するの超楽しみにしてたんだ」
^chara02,file4:1_,x:$c_right,time:300
^chara03,file4:2_,file5:00,show:true,x:$c_left
















％v_min33009
【柳ヶ瀬湊】
「出せや」
^chara03,file5:04
















　湊は近江商人の顔でユーシェに迫った。背後に信楽焼のタヌキが見えた。
















％v_ufj33015
【ユルシュール】
「オホホホホ、ご安心あばずれ。もちろん私も朝日からアドバイスを受けて、皆さんへのお土産を用意しましたとも！」
^chara02,file5:04
















％v_min33010
【柳ヶ瀬湊】
「えっ、ほんと？　やあやあ、なんか気を使わせちゃって悪いねえ」
^chara03,file4:0_,file5:08
















％v_miz33004
【花之宮瑞穂】
「ううん。気を使わなくても、出さざるを得ないと思う。帰省して戻ってくる度にさっきの顔で何度も迫られたら」
^chara02,show:false
^chara03,show:false
^chara04,file4:1_,file5:03,show:true,x:$center,time:0
















％v_lun33003
【桜小路ルナ】
「経験者は語る、か」
^chara01,file5:00,show:true,x:$c_right
^chara04,x:$c_left,time:300
















％v_min33011
【柳ヶ瀬湊】
「私、スイスのお菓子とか超楽しみにしてたんだあ。チーズでもいいよ！」
^chara01,x:$center,time:300
^chara03,show:true,x:$right,time:0
^chara04,x:$left,time:300
















％v_ufj33016
【ユルシュール】
「はい、どうぞ。スイスの高級入浴剤です。とても良い香りがして、肌がつやつやになりますよ。みんなで使いましょう」
^chara01,show:false
^chara02,file4:0_,show:true,x:$center,time:0
^chara03,show:false
^chara04,show:false
^music01,file:none
















％v_asa33004
【小倉朝日】
「わあ、素敵ですね！　お風呂へ入るのが楽しくなりそうです！　スイスの入浴剤には有名なものが沢山あるんですよ！」
^face,file:朝日/ASA_F_5_0_08

































【柳ヶ瀬湊】
「…………」
^chara02,show:false
^chara03,file4:2_,file5:04,show:true,x:$center
















％v_min33012
【柳ヶ瀬湊】
「これ、完全におまえの趣味だろ。お？　おォ？　日頃からお風呂大好きって言ってるもんねえ。私のチーズ返せよ」
^chara03,file2:L_,file4:2_,file5:08
^music01,file:BGM21


































％v_asa33005
【小倉朝日】
「い、いたっ、脇を横から手刀で突かれると痛いです、湊様。許してくださ……いたっ！」
^effect,motion:振動
^face,file:朝日/ASA_F_5_0_15
^se01,file:SE003,loop:infinity
















「フランス菓子の有名店がジュネーヴにあるんです」と言っていたユーシェを説得して、お土産に大量の入浴剤を僕が選ばせたことは即座にバレた。
^se01,file:none
















　だって南米からエーデルワイスを取りよせた時に大量の貯金を使っちゃったし、今回のスイス旅行にも結構なお金を使ったから……それでも、どうしても使ってみたかったんだもん。
















％v_min33013
【柳ヶ瀬湊】
「あ、というかスイスどーだった？　楽しかった？」
^chara03,file2:S_,file5:00
^music01,file:none
















％v_ufj33017
【ユルシュール】
「最高でした！」
^chara02,show:true,x:$c_right
^chara03,x:$c_left,time:300
^music01,file:BGM11
















　尋ねられたのは僕だけど、ユーシェが踊るような……いや、実際にターンを決めながら答えた。
















％v_ufj33018
【ユルシュール】
「こんなに楽しい旅行はありませんでした！　あ、そういえば皆さんは見たことがないかと思って、本物のエーデルワイスの写真も撮ってきましたよ」
















％v_min33014
【柳ヶ瀬湊】
「あ、去年のドレスに使った花だね……って、あれは違う花だっけ？」
^chara03,file4:2_,file5:04
















％v_asa33006
【小倉朝日】
「はい。あれは『ウスユキソウ』という花です。エーデルワイスは『セイヨウウスユキソウ』という同じ科の花になります。よほど親しんだ人でなければ、ぱっと見では区別がつかないほどに似た花ですが」
^face,file:朝日/ASA_F_5_0_07,imgfilter:none
















％v_min33015
【柳ヶ瀬湊】
「ほんとだ。あの時の写真の花と比べても、ぜんぜん違いがわかんない」
^chara03,file5:00
















　だからこそ、あのお兄様も騙すことができた。実際のところ、僕だって目の前に並べられでもしない限り、ほとんど違いはわからない。
















　スイスに住んで、小さい頃から親しんでいたユーシェだから、見分けることができた花だ。
















％v_ufj33019
【ユルシュール】
「記念になる花ですから、ウスユキソウも鉢植えにして、こちらのお庭で栽培しています……今年は上手く咲きませんでしたが」
^chara02,file4:1_,file5:03,x:$center,time:300
^chara03,show:false
















％v_ufj33020
【ユルシュール】
「でもやはり本物のエーデルワイスは美しかったです！　ああ、また機会があれば実家へ帰りたい……でも、次に帰れるとすれば冬休みですね。ちらっ」
^chara02,file5:04


































^sentence,fade:anime:500:アニメーション/3DTile
^message,show:false
^bg01,file:bg/BG_wh,imgfilter:mono
^ef02,show:false
^chara02,show:false
















^sentence,fade:anime:500:アニメーション/3DTile
^bg01,file:bg/BG30b,imgfilter:mono
^bg02,file:ev/UFJ20C,x:740,imgfilter:mono
















　と言われても。エーデルワイスはさておき、ユーシェは果たしてスイスだから喜んでいたんだろうか。
















　旅行中、ユーシェはずっと、僕が男の格好をしていることばかりに喜んでいたからなあ。
















　あの様子を見ていると、海外であればどこでも良さそうだ。次は僕のお母様に挨拶できると嬉しいから、マンチェスターへ行けるといいな。
















　そのために、お兄様からお母様の眠る場所を聞いておかないといけない。次に会った時はお願いしよう。


































^sentence,fade:anime:500:アニメーション/3DTile
^message,show:false
^bg01,file:bg/BG_wh
^bg02,file:none,x:$centerx
















^sentence,fade:anime:500:アニメーション/3DTile
^bg01,file:bg/BG04b,imgfilter:none
^ef02,show:true

































　あ、でも……今回、みんなが帰省してる間、ルナ様はお屋敷でどうしてたのかな。それはちょっと気になる。
















％v_lun33004
【桜小路ルナ】
「ユーシェ。朝日は冬休みに私を一人にするのが嫌みたいだ。いまとても申し訳なさそうな目を私に向けた」
^chara01,file4:2_,file5:01,show:true,x:$center
















　気付かれた！　そういえばルナ様、僕の考えてることを読みとることにかけては、いつも天才的な勘を働かせていた。
^se01,file:SE134

































％v_res33001
【大蔵りそな】
「というより一人じゃありませんし。皆さんがいない今週は、私が一緒でしたよ」
^chara01,x:$c_left
^chara07,file0:大蔵りそな/,file1:RES_,file2:S_,file3:3_,file4:0_,file5:01,x:$c_right
















％v_lun33005
【桜小路ルナ】
「一緒というか、お互い部屋かアトリエにこもっていたから、顔を合わせるのは食事の時くらいだったけどな」
^chara01,file4:0_,file5:01
















　フィリア女学院の一年生になったりそなは、今年から桜屋敷でご厄介になっていた。
















　彼女がいるから、この夏休みは旅行できた部分がある。ただ、冬休みはそういうわけにもいかず……。
















％v_lun33006
【桜小路ルナ】
「正月はりそなも実家へ顔を出すだろう？　それを朝日は心配してるんじゃないか」
^chara01,file5:00
















％v_res33002
【大蔵りそな】
「あー。まあそうですね。うちのお祖父様は年始の集まりとか妙に拘るもので」
^chara07,file5:00
















％v_lun33007
【桜小路ルナ】
「こんな真夏に冬休みの話をするのもなんだが、正月は湊も瑞穂も実家へ帰省するだろう。また朝日を連れていくなら、その辺の妙な気遣いをなんとかさせた方がいいぞ」

































％v_ufj33021
【ユルシュール】
「えっ、そうなんです？　ルナも子どもじゃないんですから、そんな心配をしなくても……」
^chara01,show:false
^chara02,file4:0_,show:true,time:0
^chara07,show:false
















％v_asa33007
【小倉朝日】
「い、いえその、お正月は使用人の数も少なくなりますし、私がいなくてはルナ様が不便ではないかと思っただけで、あの」
^face,file:朝日/ASA_F_5_0_16
















％v_lun33008
【桜小路ルナ】
「ユーシェの言うとおり、私は子どもじゃない。そもそも朝日が来る前と同じ状況になるだけだ、不便というほどのものじゃない」
^chara01,show:true
^chara02,x:$c_right,time:300
















％v_lun33009
【桜小路ルナ】
「念の為に言っておくが、私は一人で寂しいなんて思ったことは一度もないからな。むしろデザインが捗るくらいだ」
^chara01,file4:2_,file5:00
















％v_lun33010
【桜小路ルナ】
「ユーシェがスイスで呑気にチーズフォンデュを食べている間に、私は一枚でも多くのデザイン画を描いて、さっさと先に対外的な賞をとってやる」
^chara01,file5:01
















％v_ufj33022
【ユルシュール】
「う」
^chara02,file5:03
















　ユーシェが困った顔をした。事実、旅行中にデザイン画は一枚も描けていない。


































^sentence,fade:rule:500:wipe_06:$01
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^chara02,show:false
^face,imgfilter:none
















^sentence,fade:rule:500:wipe_06:$01
^bg01,file:bg/BG30b,imgfilter:mono
^ef02,show:false
















　昨年のショー以降、ルナ様もユーシェも目立った実績は残せていない。今年五月のクワルツ賞も落選した。
















　ただルナ様に関しては、一度辞退したことが審査員の印象をかなり悪くしたとは、関係者でもあるお兄様の談。フォローしようにも、自分の学院の生徒のことだから口を出せなかったらしい。
















　ユーシェはクワルツ賞に限定せず、コンクールがあれば精力的に参加した。雑誌をチェックして応募できるものがないかよく調べていたし、夏休み前には都主催のコンクールにフィリア女学院から推薦してもらった。
















　だけどそうそう選ばれるようなものでもなく、未だ鳴かず飛ばず……ユーシェの現在の評価は「フィリア女学院の中で一等賞」に留まっていた。
















　ちなみに僕も同じコンクールに応募したけど、今のところ全く花が咲いていない。しょんぼり。


















^sentence,fade:rule:500:wipe_07:$01
^message,show:false
^ef02,file:effect/回想_白枠
^bg01,file:bg/BG_wh
















％v_yat33001
【山吹八千代】
「ルナ様、ただいま戻りました……皆さま、ご歓談中のところにお邪魔いたします」
^sentence,fade:rule:500:wipe_07:$01
^bg01,file:bg/BG04b,imgfilter:none
^chara08,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:00
















％v_lun33011
【桜小路ルナ】
「ん、八千代。お帰り、当直の仕事ご苦労」
^chara01,file4:0_,file5:00,show:true,imgfilter:none
^chara08,x:$c_right,time:300
















％v_yat33002
【山吹八千代】
「ありがとうございます。それで、ユルシュール様に少しお話が……」
















％v_ufj33023
【ユルシュール】
「私です？」
^chara01,show:false
^chara02,file5:00,show:true,x:$c_left,time:0,imgfilter:none

















^chara02,show:false
^chara08,show:false
















　八千代さんはユーシェを連れて廊下へ出ていった。
















　なんだろう……というより、実は話の内容がなんとなく想像できる気がするけど……もしかして……。

















^chara02,file5:06,show:true,x:$center,time:0
















　そして僕の想像は当たっていたんだろう。少し前までの天国にいたユーシェの面影は消え、今は全てのやる気を失くしたげっそりとした顔になって帰ってきた。
















％v_hok33001
【杉村北斗】
「ユ、ユルシュールお嬢様、いかがされました。いつになく覇気のない顔をされていますが……良ければこのアピオスをお食べください。大地の民はこれで元気百倍！　ポゥ！」
^chara02,x:$c_right
^chara09,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:01,x:$c_left,time:300
















％v_ufj33024
【ユルシュール】
「おいしいですわー……」
















　ユーシェは北斗さんに差しだされたアピオスをぼりぼりと齧った。元気百倍とはいかなかったみたいだ。
















　言葉遣いも「ですわ」になってるし、これは……。
















％v_lun33012
【桜小路ルナ】
「で、何があった」
^chara01,show:true
^chara09,show:false
















％v_ufj33025
【ユルシュール】
「夏休み前に学院推薦で出したデザイン画……」
















％v_ufj33026
【ユルシュール】
「コンクールに落選しましたわー……」
















　やっぱり。


































^sentence,fade:rule:500:wipe_14:$01
^message,show:false
^bg01,file:bg/BG_wh
^ef02,file:none
^chara01,show:false,imgfilter:none
^chara02,show:false,imgfilter:none
^face,imgfilter:none
^music01,file:none
















^sentence,fade:rule:500:wipe_14:$01
^bg01,file:bg/BG10c,imgfilter:none
















　食事を終えたあと、心配になった僕はユーシェの部屋を訪ねた。
















^message,show:false
^bg01,file:ev_after/UFJ31A
^face,show:false

































　その時には手遅れだった。この状態で寝転んでいた。
^music01,file:BGM03
















　何度か励ましたけど、あまりユーシェには響かなかったみたいだ。元気な声は返ってこなかった。
















％v_asa33008
【小倉朝日＠大蔵遊星】
「ユーシェ、元気出して。コンクールなんて入選する方が大変なんだから。さ、次の作品をより良くするために、今回の反省点を話しあおう？」
















％v_ufj33027
【ユルシュール】
「うう……でもここのところずっとです……結果の出ないまま八ヵ月も……いい加減気力もなくなります……」
















％v_ufj33028
【ユルシュール】
「だけど遊星さんがキスしてくれれば、少しだけ回復するかもしれません」
















％v_asa33009
【小倉朝日＠大蔵遊星】
「もー。ユーシェは本当にキスが好きだね」

















^bg01,file:ev_after/UFJ31C
















％v_ufj33029
【ユルシュール】
「ええ好きです。特に遊星さんからのものに限りますけど。さ、早く」
















％v_asa33010
【小倉朝日＠大蔵遊星】
「本当に元気が出る？」

















^message,show:false
^bg01,file:ev_after/UFJ31D
















％v_ufj33030
【ユルシュール】
「出ます！　絶対出ます！　恋人からのキスだけが、今の私の支えです！」
















％v_asa33011
【小倉朝日＠大蔵遊星】
「止まらなくなると困るから、一度でもいい？」
















％v_ufj33031
【ユルシュール】
「はい、一度でも構いません。遊星さんからキスしてもらえるのなら」
















％v_asa33012
【小倉朝日＠大蔵遊星】
「……ん」

































^message,show:false
^face,show:true
















^sentence,$wipe_09,fade:rule:500:wipe_09:$01
^bg01,file:bg/BG10c
















　ベッドの脇まで移動して、ユーシェに唇をそっと重ねると、それまで力を失っていた手足がみるみる輝きを取りもどしはじめた。

















^chara02,file5:18,show:true,x:$center
















％v_ufj33032
【ユルシュール】
「元気が出ました」
















　復活したユーシェは、ベッドの脇へ腰掛けた。そして何故か僕に向けて両手を広げている。
















％v_ufj33033
【ユルシュール】
「でもまだ足りません。もっとください」
^chara02,file2:M_,file5:14,time:300
















％v_asa33013
【小倉朝日＠大蔵遊星】
「一度でもいいって言ったのに」
^chara10,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:04,show:false
















％v_ufj33034
【ユルシュール】
「一度きりで私が満足すると思っていたんですか？　遊星さんが私をまだまだ理解してくれていなかったことが残念です……」
^chara02,file4:1_,file5:06
















％v_ufj33035
【ユルシュール】
「でもいいです。これから教えてあげます。さあもっと甘い時間を過ごしましょう」
^chara02,file5:04,time:300
















％v_asa33014
【小倉朝日＠大蔵遊星】
「待って。その前にコンクールの結果は？　もういいの？」
^chara10,file5:01
















％v_ufj33036
【ユルシュール】
「もちろん落ちこんではいますけど、今からではどうしようもありません。それより次のデザインを描くための活力を確保することの方が大切だと思いません？」
^chara02,file2:M_,file4:1_,file5:01
















％v_asa33015
【小倉朝日＠大蔵遊星】
「それには賛成だよ。でもその元気が前向きなものなのか、今だけのものなのか、どっち？」
^face,file:朝日/ASA_F_5_0_00
















％v_ufj33037
【ユルシュール】
「うー……ん、遊星さんがいる間は、自分でもよくわかりません。一人になってはじめて、悔しいだったり、次は必ずという気持ちが湧いてきそうです」
^chara02,file5:02
















％v_ufj33038
【ユルシュール】
「でもとりあえず今は遊星さんのキスで元気が出ました。モチベーションを保つためにも、もう一度ください」
^chara02,file5:00
















％v_asa33016
【小倉朝日＠大蔵遊星】
「キスしたらデザイン画を描くの？」
^face,file:朝日/ASA_F_5_0_01
















％v_ufj33039
【ユルシュール】
「それどころじゃなくなるかもしれませんけど？」
^chara02,file5:02
















％v_asa33017
【小倉朝日＠大蔵遊星】
「うーん……」
^chara02,file5:00
^face,file:朝日/ASA_F_5_0_04
















　僕が言えた義理でもないけど、果たしてこんな具合で大丈夫なんだろうか。
















　ユーシェが服飾に対していい加減じゃないことはよく知っているけど、少し恋愛方面に気持ちが傾きすぎていないだろうか。恐らくルナ様は、今もデザイン画を描いているのに。
















％v_ufj33040
【ユルシュール】
「遊星さん？　あの、私いま、何気なくお誘いしたつもりなんですけど、それで考えこむのって失礼ではありません……？」
^chara02,file5:03
















％v_asa33018
【小倉朝日＠大蔵遊星】
「でもまだ、今年のショーのデザインすら決まってないし」
^face,file:朝日/ASA_F_5_0_01
















^sentence,fade:cut
^chara02,file5:05
















％v_ufj33041
【ユルシュール】
「うっ」
^chara02,motion:ぷるぷる,speed:200
^se01,file:SE135
















　それまでいちゃつきたい盛りだったユーシェも、この言葉には真面目にならざるを得なかった。
















　何故なら今は夏休み終盤。にも関わらず作成が始まってないのは、ユーシェがみんなを待たせているからだ。



































^sentence,fade:anime:500:アニメーション/3DTile
^message,show:false
^bg01,file:bg/BG_wh
^chara02,show:false
^face,imgfilter:mono
^music01,file:none
















^sentence,fade:anime:500:アニメーション/3DTile
^bg01,file:bg/BG13a,imgfilter:mono
^chara02,file2:S_,file3:1_,file4:0_,file5:00,show:true,imgfilter:mono
^music01,file:BGM12

































　今年のユーシェは、ルナ様とは最初から別の班を作った。
















　彼女たちはお互いをライバルと認めあっているから、二年目がこうなるのは当然だった。全力を出して競いあった、昨年のショーの感動をもう一度、と二人とも考えているだろう。

















^chara03,file3:1_,file4:1_,file5:01,show:true,x:$right,time:0,imgfilter:mono
^chara07,file3:2_,file5:01,show:true,x:$left,imgfilter:mono
















　班分けは、ルナ様の班に瑞穂様、それとルナ様を慕う同級生が二人。僕たちは、湊、りそな、成富ホールディングスのケメ子さん。
















　当然と言えば当然の人選だった。何故なら湊は僕が男性であることも、ユーシェと付きあっていることも知っている。
















　衣装製作をする上で、僕が男であることを知っている班員がいるのは何かと助かる。班を作るのに学年は問わないみたいだから、りそなは僕が誘った。ケメ子さんはあぶれてしまって、困っていたから声を掛けた。
















　ちなみに僕の立場はルナ様の付き人だけど、ユーシェが今回ばかりは返してもらうと直談判して、ユルシュール班となった。期待されるのは嬉しい反面、ルナ様と別の班になって少し残念。
















　肝心のデザイナーは、他に立候補者もいないし、僕も任せるつもりでいたから、ユーシェになる。昨年の最優秀賞をとっているし、資格としては充分だ。優勝候補の一人と言っていい。

































％v_res33003
【大蔵りそな】
「打倒ルナちょむのために力を合わせましょう。スイス先輩にはちょっと思うところもあるんですが、朝日と一緒の班になれるなら目を瞑ります」
^bg01,imgfilter:none
^chara02,imgfilter:none
^chara03,imgfilter:none
^face,imgfilter:none
^chara07,file5:03,imgfilter:none
















％v_min33016
【柳ヶ瀬湊】
「私もスイス同級生にちょっと思うところはあるけど、このメンバーで服を作れるのは楽しそうだから頑張る！」
^chara03,file5:04
















％v_y3733001
【女子生徒Ｃ】
「ユルシュールさん、今年も優勝を狙いましょう！　そうすれば来年も特別編成クラスに残れそうだし、期待しているわ……成富ホールディングスのケメ子よ！」
^face,file:その他/FAC_0021S
















％v_ufj33042
【ユルシュール】
「オーッホッホッホ、お任せください！　オー・ブネに乗ったつもりでいただきたいです！」
^chara02,file4:1_,file5:04
















　発音が微妙だったから、大船に乗ったつもりにはなれなかったけど、僕たちは頷いた。何しろ優勝候補筆頭なんだ。
^chara03,file5:00
^chara07,file5:09


































^sentence,fade:anime:500:アニメーション/3DTile
^message,show:false
^bg01,file:bg/BG_wh
^chara02,show:false,imgfilter:none
^chara03,show:false,imgfilter:none
^chara07,show:false,imgfilter:none
^music01,file:none
















^sentence,fade:anime:500:アニメーション/3DTile
^bg01,file:bg/BG10c,imgfilter:none
^chara02,file3:3_,file5:03,show:true

































　だけど、七月が過ぎても、八月の終わりに近付いても、ユーシェのデザインは完成しなかった。
^music01,file:BGM03
















　昨年にお兄様が規定したことにより、各班、作成するのは一着になった。だから製作時間にはまだ余裕がある。
















　でも始まりが決まらないのはなんともむず痒いもので、ユーシェもそれはわかっているのに、やはり昨年度最優秀賞の肩書きは重圧になるらしく、一向に筆は進まなかった。
















　デザインがなければ衣装は作れない。結局夏休みの間は、普通に遊んだだけで過ぎていってしまった。
^chara10,file0:none
















％v_asa33019
【小倉朝日＠大蔵遊星】
「今回の結果に落ちこんでなければ、すぐ次に意識を移そう？　ユーシェは素晴らしいデザインを生みだせる実力を持っているんだから、勿体ないよ」
^face,file:朝日/ASA_F_5_0_06
















％v_ufj33043
【ユルシュール】
「遊星さんがそこまで言ってくれるのなら……でも今日の分のデザイン画を描いたら、その時はいっぱい愛してもらいますよ？」
^chara02,file5:00
















％v_asa33020
【小倉朝日＠大蔵遊星】
「うん。それなら僕も遠慮しないよ」
^face,file:朝日/ASA_F_5_0_07
















^chara02,file5:07
















^sentence,fade:cut
^chara02,file4:0_,file5:18
















％v_ufj33044
【ユルシュール】
「本当です！？」
^chara02,motion:頷く
















　動機は不純だけど、デザインは発想力だ。正の感情、負の感情、綺麗な感情、利己的な感情、欲望、愛情、どんなものからでも良いデザインが生まれる可能性はある。
















　だから今のユーシェの心が恋愛で埋まっているなら、それをテーマに描きだせば良いものが生まれるんじゃないかと、期待することにした。
















％v_ufj33045
【ユルシュール】
「うふふふふ、遊星さんとの愛の一時……想像するだけで、活力が漲ってきます。濃厚で、充実した、情熱的な時間を過ごしましょう」
^chara02,file5:14

















^chara02,show:false
















　スイスでもいっぱい愛しあったのに……。
















　何にしても、１０分前まで、ベッドでぐったりしていたユーシェが復活したのは良いことだ。
















　今日この部屋へ来たのは元気付けるためで、デザイン画を本当に描くことまでは想像してなかった。けど、これほどやる気になってくれたなら来て良かった。
















　でもその後は……まだ旅行疲れが抜けてないし、ユーシェには悪いけど、何か理由を付けて、部屋へ戻らせてもらおうかな。



















^chara05,show:true,x:$center,time:0
















％v_sbj33002
【サーシャ】
「お嬢様、今回のコンクールは残念だったね。良いデザインだったのに選ばれなかったということは、もっと美しい作品があったということだよ。相手が悪かったのなら美方ない」
^music01,file:none
















％v_sbj33003
【サーシャ】
「だから少しでも元気付けるために、瑞穂お嬢様から聞いて、美味しい水羊羹を買ってきてあげたよ。湊お嬢様のお土産を食べ尽くしては申し訳ないからね、この最上級の水羊羹を三人で食べよう！」
^chara05,file5:05
















　あー……サーシャさんが帰ってきたんじゃ、デザイン画を描き終えても、いちゃいちゃするのは無理だなあ。


















^chara02,file4:1_,file5:15,show:true,x:$c_right
^chara05,x:$c_left,time:300
^music01,file:BGM21
^se01,file:SE021A
















％v_ufj33046
【ユルシュール】
「あなたがっ！　いてはっ！　遊星さんとの愛の一時が過ごせませんの、ムキーッ！」
^effect,motion:振動
^chara02,motion:上下永久


















^sentence,fade:cut
^chara05,file5:08
^se01,file:SE021A
















％v_sbj33004
【サーシャ】
「ちょ、なに！　やめて！　危ないって！　どういうことだよ、レイピアを振りまわすなんて、全然落美こんでないじゃないか！」
^chara05,motion:ぷるぷる,speed:200
















％v_asa33021
【小倉朝日＠大蔵遊星】
「あはー……」
^chara02,motion:0
^face,file:朝日/ASA_F_5_0_05
















　もうちょっと登場が遅いとユーシェがデザイン画に集中できたんですけど。残念です、サーシャさん。
















　でも僕の体力的には助かりました。ありがとうございます。

































^sentence,fade:rule:500:wipe_08:$01
^message,show:false
^bg01,file:bg/BG_wh
^chara02,show:false
^chara05,show:false
^music01,file:none
















^sentence,fade:rule:500:wipe_08:$01
^bg01,file:bg/BG01c
















　結局、その日ユーシェは、目標の半分しかデザイン画を描けなかった。だけど落ちこんで一枚も描けないよりは……うん、良かったかな。
^se03,file:SE826

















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
