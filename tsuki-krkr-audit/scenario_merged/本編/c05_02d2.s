@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"僕を使わないでください","５月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG04c","桜小路ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then






^include,allset

^message,show:false
^bg01,file:bg/BG04c
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:5_,file4:2_,file5:01,x:140
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:5_,file4:1_,file5:05,x:1140
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:1_,file5:05,x:465
^chara05,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:5_,file4:0_,file5:09,x:815
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:00,show:false,hide:true,x:1100
^music01,file:BGM13
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦:$4,wait:click:300,pri:990,bgcolor:$000000,autowait:true










\end





\cal,AVG_SceneOnSkip=0






























































％v_asa1007
【小倉朝日】
「大切な話とのことですし、ユルシュール様にお付きあいいたします」
^face,file:朝日/ASA_F_5_0_06






％v_ufj0439
【ユルシュール】
「損はさせませんわよ」
^chara03,file5:04








％v_min0736
【柳ヶ瀬湊】
「むー。じゃあ私とは明日ね」
^chara04,file5:09






％v_miz0220
【花之宮瑞穂】
「私とは明日の夜ですね」
^chara05,file5:04





％v_lun0681
【桜小路ルナ】
「だから朝日の邪魔をするなと言っている」
^chara01,file5:05



　二人に説教するルナ様を横目に、僕はユルシュール様の後に続いて、彼女の部屋へ向かった。
^chara03,file0:none
^chara05,file5:09





^music01,file:none





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none
^chara04,file0:none
^chara05,file0:none






^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG10c
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:5_,file4:0_,file5:04,x:640,time:0












^chara01,show:true




％v_ufj0440
【ユルシュール】
「そこへ座るといいですわ。今日は私と対等な立場で話すことを許可します」
^music01,file:BGM03




％v_asa1008
【小倉朝日】
「はい……ありがとうございます？」
^chara07,file5:01





　ユルシュール様は子どもみたいに笑って機嫌が良さそうだった。





％v_ufj0441
【ユルシュール】
「朝日。貴女の[rb,立体裁断,ドレーピング]の腕を、私は高く評価します」
^chara01,file5:00




％v_asa1009
【小倉朝日】
「はい。ありがとうございます」
^chara07,file5:00





％v_ufj0442
【ユルシュール】
「宝石の原石を見つけた気分ですわ。ルナも気付いていなかったようですわね。全く迂闊な話ですわ」
^chara01,file5:04





　どうしよう。認めてもらえるのは嬉しいけど、まだ結果も出してないのに過剰評価という気がする。





％v_ufj0443
【ユルシュール】
「というわけで、朝日がルナの下にいるのは勿体無いですわ。私の家へ来なさい」
^chara01,file4:1_


％v_asa1010
【小倉朝日】
「は！？」
^effect,motion:横衝撃,mulcolor:$FFFFFF
^chara07,file5:16
^se01,file:SE134A





％v_ufj0444
【ユルシュール】
「話というのはこのことですわ。この業界では、引き抜きなんて珍しいことでもありませんわよ。良い人材がよりよい環境を求めるのは当然のことですわ」
^chara01,file5:00





％v_ufj0445
【ユルシュール】
「桜小路家では、朝日に幾らお給金を払ってますの？　うちなら倍額出してもいいですわ。使用人の仕事も求めません。私のパタンナーとして雇われてくれればいいですわ」
^chara01,file4:0_,file5:04




％v_asa1011
【小倉朝日】
「えっ？　いや、あのっ！？」
^chara07,file5:15




　無理。ルナ様を裏切るなんてできないし、そもそも僕は使用人じゃないから。
^se01,file:none




％v_asa1012
【小倉朝日】
「あ、あの、ユルシュール様の側にはサーシャさんがおられますので」
^chara07,file5:04





％v_ufj0446
【ユルシュール】
「サーシャには身の回りの世話をしてもらいます。朝日に頼みたいのは別のことですわ」
^chara01,file5:00




％v_asa1013
【小倉朝日】
「申し訳ありません。せっかくのお誘いですが、その期待には応えられません」
^chara07,file5:03





％v_ufj0447
【ユルシュール】
「ルナを裏切れないからですの？　朝日は元々、あの子のデザインに憧れただけですわよね？　代々仕えているわけでもなし、ルナへの義理がそこまで強いわけではありませんわよね？」
^chara01,file4:1_,file5:01




％v_asa1014
【小倉朝日】
「え？」
^chara07,file5:01





　言われてみれば、僕は今後の一生をルナ様に捧げるわけじゃない。ユルシュール様から言われるまで、まるでそのつもりでいた。





　もちろんお世話になった恩はあるとしても、だからと言って自分の全てを捧げるなんてのは極端だ。





　というよりも、自分が一瞬でも、使用人としての立場を全うしようとしたことに驚く……僕はあくまで仕えている振りをしているだけなのに。





％v_ufj0448
【ユルシュール】
「私のデザインの方がルナよりも優れていると思ったら、いつでもこちらへ来ていただいて構いませんわよ」
^chara01,file5:00




％v_asa1015
【小倉朝日】
「い、いえ、私は卒業した後のことなら自分で……」
^chara07,file5:04





％v_ufj0449
【ユルシュール】
「その本棚の三段目の棚から、ファイルを抜きだしてくださらない？」
^chara01,file4:0_




％v_asa1016
【小倉朝日】
「えっ？　これ……ですか？」
^chara07,file5:16





　というか、言われるまで気付かなかったけど、ユルシュール様の本棚にはフランス語、ドイツ語、イタリア語、各国の本が並んでいるけど、全てファッションに関するものだ。





　ユルシュール様は服飾の勉強に関しては本当にストイックなんだな……。





　そして、彼女から言われた三段目には、似たような背表紙が沢山並んでる。これは一体？




％v_asa1017
【小倉朝日】
「中を見てもよろしいのですか？」
^chara07,file5:01





％v_ufj0450
【ユルシュール】
「構いませんわ」
^chara01,file5:01





　ぱら……と一頁をめくって、すぐに気が付いた。これはユルシュール様のデザイン画だ。
^chara01,show:false





　続けて、ぱらぱらとめくっていく。奇抜ではないけれど、どれもデザイン性に富んだ……既成品としても充分に通用するものが多い。やや前衛的なルナ様よりキャッチーだ。





　色の使い方もいい。どれもが高レベルのデザインとして仕上がっている。





　以前にリビングで見せてもらった時も思ったけど、色彩の能力に関してはルナ様より上かもしれない……これはどちらかと言えば、着物のデザインが天才的な、瑞穂様の才能に近いのかもしれない。





　そして何より、この棚に並んだファイルの数……五十冊は並んでるように見える。いま手にしているものにデザイン画が二十枚入ってるから、日本へ来てから描いたと考えると、二ヵ月で千枚以上！？





　そんな素振りは全く見えなかったのに。短い時間でこれだけのレベルのものを仕上げたとすれば、この人もやはり天才だ。もちろん僕とは比べ物にならない。





　デザイン画に見惚れる僕の表情が嬉しかったのか、ユルシュール様は上品に微笑んだ。





％v_ufj0451
【ユルシュール】
「悪い話ではなかったでしょう？」
^chara01,file5:08,show:true




％v_asa1018
【小倉朝日】
「あ、いえ……あの」
^chara07,file5:04





％v_ufj0452
【ユルシュール】
「今すぐにという話ではありませんの。よく考えて、答えはその後でも構いませんわ」
^chara01,file5:04





　初めはきっぱりと否定できたのに、二度目の彼女の誘いは咄嗟に否定できなかった。





　才能というものは恐ろしい。一度でも魅了されれば、人の理性なんて簡単に崩壊する。僕はぶるんと首を振った。





％v_ufj0453
【ユルシュール】
「オーッホホホホホ！　いいですわよ、その反応！　私のデザインが朝日を惑わせているのかと思うと、大変心地がいいですわ！」
^chara01,file4:1_





％v_ufj0454
【ユルシュール】
「ルナのものを奪うと思うだけで、より朝日が欲しくなってきましたの。私の方が朝日に執着してしまいそうですわ。快い返事をお待ちしておりますわよ」
^chara01,file2:M_,file5:00





　ユルシュール様はやや熱のこもった息を吐きながら、僕の頬へ手を触れた。




　う、ごめんなさいルナ様……一瞬でも心が動いてしまった僕は、とても不純です。
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:5_,file4:2_,file5:08,show:false,x:390,time:0








^music01,file:none
^se01,file:SE231






％v_lun0682
【桜小路ルナ】
「誰が誰を惑わせているんだこの悪シュール」
^chara02,show:true

^sentence,fade:cut
^chara01,file5:07



％v_ufj0455
【ユルシュール】
「ですわっ！？」
^chara01,motion:ぷるぷる,speed:200











％v_lun0683
【桜小路ルナ】
「人のメイドを拐かすんじゃない。君はビッチか、尻の軽い女め。カルシュール。ウルシュール。ハルシュール」
^chara02,file5:05
^music01,file:BGM23
^se01,file:none





％v_ufj0456
【ユルシュール】
「な、なぜ私が朝日を勧誘しているとわかったんですの！？」
^chara01,file5:05





％v_lun0684
【桜小路ルナ】
「たったいま大声でオホホと笑って、心地がいいとか叫んでいただろう。ほら帰るぞ朝日。ユーシェと二人きりにさせた私が馬鹿だった」
^chara02,file2:M_,file4:0_,file5:08

^sentence,wait:click:200
^chara01,x:840,time:200
^chara02,x:440,time:100

^chara02,pri:570,time:0

^sentence,wait:click:200
^chara01,x:640,time:200
^chara02,x:390,time:100

％v_ufj0457
【ユルシュール】
「朝日。良い返事をお待ちしていますわよ」
^chara01,file4:0_,file5:04

^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none
^chara02,file0:none





^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG06c





　最後に投げかけられた言葉を聞いて、首を横に振った後で頭を下げる。それが終わるか終わらないかの内に、ルナ様の手に引かれて廊下へ連れだされた。





％v_asa1019
【小倉朝日】
「はあ、驚きました。ルナ様、お騒がせして申し訳ありません……ルナ様？」
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:5_,file4:2_,file5:08,show:false,x:640,time:0





％v_lun0685
【桜小路ルナ】
「君、惑わされてないだろうな？」
^chara02,show:true




％v_asa1020
【小倉朝日】
「は？」
^chara07,file5:16





％v_lun0686
【桜小路ルナ】
「ユーシェの言葉に耳を貸したりするなよ？　君は私のものだ。彼女に渡すつもりはない」
^chara02,file5:01




％v_asa1021
【小倉朝日】
「は、はい」
^chara07,file5:01





％v_lun0687
【桜小路ルナ】
「全く、当家の使用人に手を出そうとするとは……油断も隙もないな」
^chara02,file5:02





　あ、やっぱり「朝日」じゃなくて、大切なのは「当家の使用人」か。当然と言えば当然だけど。





　でも守ってもらえるのは、必要とされてるってことで、それなりに嬉しかったかな……。





　って僕は使用人じゃない。この考えはいけない。





％v_lun0688
【桜小路ルナ】
「朝日は私の従順な使用人だからな」
^chara02,file5:01




％v_asa1022
【小倉朝日】
「はい、その通りですルナ様」
^chara07,file5:06





　認めちゃいけないのに、返事はしないといけないこの悲しさ……うう、染まらないようにしないと。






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
