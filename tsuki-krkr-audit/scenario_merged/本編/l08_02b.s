@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"その日、ユルシュールは祝杯をあげた","８月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG31c","桜小路ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset






































































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG31c
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:3_,file4:0_,file5:04,x:$c_left
^chara02,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:0_,file5:04,x:$c_right
















％v_min3186
【柳ヶ瀬湊】
「やー、久しぶりに帰ると地元もいいね。言うても新幹線で２時間半だけど、半年ぶりだとなんかこう歓迎とかされてさ！」
^music01,file:BGM13

^sentence,fade:cut
^chara01,file5:00


％v_min3187
【柳ヶ瀬湊】
「はいこれお土産の超おいしいバームクーヘン！　歓迎はされながらも、並ばないと買わせてもらえなかったやつ！」
^chara01,motion:頷く,speed:200





％v_miz3195
【花之宮瑞穂】
「私からもお土産です。地元の銘菓アジャーリ餅です、たくさん買ってきたから皆で食べてください」
^chara02,file4:1_

^sentence,fade:cut
^chara01,file5:08


％v_min3188
【柳ヶ瀬湊】
「ひぃやっはー！　私はみんなが遠慮する中、一人で次から次へと他人のお土産を食べることで地元じゃ有名だった女だぜぇ！」
^chara01,motion:ぶるぶる永久,speed:200








^chara01,motion:0



％v_ufj3244
【ユルシュール】
「えっ。旅行から帰ってきた側が遠慮なく食べるんですの？　二人は故郷も近いのですわよね？」
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:1_,file5:03,x:1140,pri:570
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:01,x:140,pri:580

^sentence,fade:cut
^chara01,file5:00
^chara02,file5:00

％v_min3189
【柳ヶ瀬湊】
「スイスのお土産は？」
^chara01,x:465,time:300
^chara02,x:815,time:300



％v_ufj3245
【ユルシュール】
「ありませんわ。私は帰ってませんの」
^chara03,file5:01












％v_lun3518
【桜小路ルナ】
「山岳民族で湖のほとりという点では、滋賀県もスイスも似たようなものだろう。ユーシェも連れていってやればよかったものを」
^chara04,file5:02





％v_ufj3246
【ユルシュール】
「滋賀県にはとても行ってみたいのですけど、なんだか引っかかる言い方をされましたわね。刺がありましたわよね？」
^chara03,file5:05




％v_lun3519
【桜小路ルナ】
「ない。純粋に、山岳部は豪雪地帯で、標高が高いと言いたかっただけだ。ちなみに海岸線がないという部分でも共通している」
^chara04,file5:00





％v_lun3520
【桜小路ルナ】
「ユーシェにとっては海産物はさぞ珍しいだろう。ほら私のタコをあげよう。好きなだけ食べるといい」
^chara04,file4:0_,file5:04





％v_ufj3247
【ユルシュール】
「私、タコは食べられませんわ。あなた、私にタコ焼きを食べさせて悲鳴をあげさせたから知っていますわよね？」
^chara03,file5:02





％v_lun3521
【桜小路ルナ】
「ああすまない、すっかり忘れていた。ここは素直に謝るシュ～ル」
^chara04,file4:2_,file5:09






【ユルシュール】
「…………」
^chara03,file4:1_,file5:05,show:true



　ユルシュール様は無言でルナ様を睨んだけど、睨まれた側は平然とした顔で、瑞穂様のお土産の一つである漬け物をぱりぱり食べていた。
^chara04,file5:00
^se01,file:SE259






％v_ufj3248
【ユルシュール】
「朝日に甘えていたくせに生意気ですわ」

^sentence,fade:cut
^chara04,file0:none



　ばりん。ルナ様の咥えていた漬け物が、大きな音を立てて割れた。
^se01,file:SE041


　そしてすぐに振りむいたかと思ったら、後ろにいた僕が睨まれた。もちろん何も言ってないので、何度も何度も首を横に振る。
^chara01,file4:1_,file5:02
^chara02,file5:02
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:05






％v_miz3196
【花之宮瑞穂】
「え、ユーシェはいまなんて言ったんですか？　興味をそそられる話題だった気がするんです」
^chara02,file5:07





％v_lun3522
【桜小路ルナ】
「聞かなくていい。事実に基づかない誹謗中傷冒涜だ。全く腹立たしい、裁判になったら私の金の力を舐めるなよ」
^chara04,file5:02





％v_ufj3249
【ユルシュール】
「瑞穂ならわかりますわよね？　ルナがまるで子どもの頃のように、朝日に甘えていたのですわ」
^chara03,file5:09






％v_lun3523
【桜小路ルナ】
「朝日、今すぐあの女の口をふさげ。あの適当極まりない日本語をこれ以上喋らせるな。命令だ」
^chara04,file5:05,show:true
^se01,file:none




％v_asa2630
【小倉朝日】
「ですが、食事中に口をふさぐのはあまりにも……」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:04,show:false





％v_lun3524
【桜小路ルナ】
「朝日。君はユーシェの食事と私のプライドとどちらが大切だ。このままでは桜小路家の沽券に関わる。やれ」
^chara04,file5:08



％v_asa2631
【小倉朝日】
「ええと……」
^chara07,file5:12





％v_lun3525
【桜小路ルナ】
「朝日は私のお願いが聞けないのか？」
^chara04,file4:0_




％v_miz3197
【花之宮瑞穂】
「あ、本当。いつもよりお願い口調になってる」
^chara02,file4:0_,file5:04




％v_ufj3250
【ユルシュール】
「ですわよね？」
^chara01,file4:0_
^chara03,file5:00





^sentence,fade:cut
^chara04,file4:2_,file5:05
^se01,file:SE310




　度重なるルナ様イジリに、とうとう本人が耐えきれなくなった。大きな音を鳴らして席を立つ。
^chara04,motion:頷く,speed:200






％v_lun3526
【桜小路ルナ】
「私は他人をイジるのは好きだが、自分がイジられるのは苦手だ」

^sentence,fade:cut
^chara01,file5:08


％v_min3190
【柳ヶ瀬湊】
「とんでも傲慢だね！」
^chara01,motion:上ちょい,speed:200
^se01,file:none





％v_lun3527
【桜小路ルナ】
「特に今日は座っているのも耐えかねる。朝日、食事は部屋まで運んでくれ」
^chara04,file4:0_,file5:01



％v_asa2632
【小倉朝日】
「え？　はい……あ、でも」
^chara07,file5:04





％v_lun3528
【桜小路ルナ】
「朝日……」
^chara04,file5:08




％v_asa2633
【小倉朝日】
「あ、はい。かしこまりました」
^chara07,file5:01





　ルナ様のねだるような目にこちらが耐えかねて、多少の行儀の悪さは許容してしまった。





％v_lun3529
【桜小路ルナ】
「悪いが失礼する。君たちはこれに懲りて、二度と今日と同じ話題を出さないように。山吹教諭もイジメは駄目だと言っていた。それが私のためでもあるし、君たちのため、引いては人類のためになる。わかるな？」
^chara04,file4:0_,file5:01





％v_ufj3251
【ユルシュール】
「ルナが私をからかわなければ済むだけの話ですわ。私はかませ犬じゃありませんの」
^chara03,file5:05






％v_lun3530
【桜小路ルナ】
「いいだろう、今後は控えめにする。では」
^chara04,file4:2_,file5:02










　手をシュピっと立てて、ルナ様は食堂から出ていった。
^chara04,file0:none
^se01,file:SE108






％v_ufj3252
【ユルシュール】
「ルナに二連勝ですわ……」
^chara03,file5:14
^se02,file:SE153





　ルナ様が姿を消したあと、ユルシュール様は感動に打ちふるえていた。今までよほど悔しい思いをしてきたんだと思う。
^se01,file:none

^sentence,fade:cut
^chara01,file5:03

^chara01,x:240,time:300
^chara02,x:$center,time:300
^chara03,x:1040,time:300

％v_min3191
【柳ヶ瀬湊】
「でも滋賀とスイスに海岸線がない事実は揺るがないよね！」
^se02,file:none


％v_ufj3253
【ユルシュール】
「そんなことは些細な問題ですわ」
^chara03,file5:00





％v_min3192
【柳ヶ瀬湊】
「些細か？」
^chara01,file4:2_





％v_ufj3254
【ユルシュール】
「ルナが素直になったというだけで進歩ですわ。可愛気が蘇ってきたではありませんの」
^chara03,file5:09





％v_miz3198
【花之宮瑞穂】
「本当。素直なルナはとてもかわいい。朝日と並べて愛でたい」
^chara02,file4:2_





％v_min3193
【柳ヶ瀬湊】
「今も思うことそのまま言ってるって意味では素直だと思うけど。子どもの頃はもっと素直だったん？」
^chara01,file5:01





％v_ufj3255
【ユルシュール】
「目がキラキラしてましたわ」
^chara03,file5:00





％v_miz3199
【花之宮瑞穂】
「表情の基本形は笑顔だった。手を握ったら、強く握りかえしてくれて、どこへ行くにも駆け足で」
^chara02,file5:00





　目をキラキラさせながら、手を握って笑顔で駆けるルナ様……そんな子がいたら、瑞穂様じゃなくても愛でたくなりそうだ。





　ルナ様、普通にしてればお人形さんと変わらないもんなあ。





％v_asa2634
【小倉朝日】
「あの、そのルナ様が、あまり表情を表に出さなくなった理由は――」














％v_lun3531
【桜小路ルナ】
「運んでくるのが遅い」
^face,file:ルナ/LUN_F_3_0_08

^sentence,fade:cut
^bg02,file:bg/BG31c,x:1920,time:0
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:0_,file5:08,x:1920,time:0

^sentence,wait:click:300
^bg01,x:-640,time:300
^bg02,x:640,time:300
^chara01,x:-890,time:300
^chara02,x:-640,time:300
^chara03,x:-390,time:300
^chara04,x:640,time:300

　もっと早く聞けばよかった。ルナ様が戻ってきてしまった。
^effect,motion:横衝撃
^se01,file:SE135

％v_lun3532
【桜小路ルナ】
「もういい、自分で運ぶ。君に運ばせて、また私が甘えてると言われても困るしな」
^chara04,file5:01

％v_asa2635
【小倉朝日】
「はい、申し訳ありません。ルナ様が持てない分のみ、私が運ぶことにいたします」
^chara07,file5:03


％v_lun3533
【桜小路ルナ】
「わかった。それと私は、君に甘えてなんてないからな」
^chara04,file4:2_,file5:05




％v_asa2636
【小倉朝日】
「はい。よく理解しております、ルナ様」
^chara07,file5:06




％v_lun3534
【桜小路ルナ】
「よろしい」
^chara04,file5:00
^se01,file:none



^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh,x:640,time:0
^bg02,file:none
^chara01,file0:none,x:640,time:0
^chara02,file0:none,x:640,time:0
^chara03,file0:none,x:640,time:0
^chara04,show:false





^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG08c
^chara04,file4:0_,file5:02,show:true





　それからのルナ様は、部屋で二人きりになっても普段通りだった。





　昼の安心できるルナ様もいいけど、やっぱり僕は少し偉そうなくらいのルナ様が落ちつく。もう半年間も一緒にいるんだから。





　あ、もう半年間もメイドのままだっていま気づいた……それと帰る気もないから、今年はずっとメイドのままかあ。






^message,show:false
^music01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/シャッター縦,show:false,pri:900,rep0:bg/EC02






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,シャッターエンド2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
