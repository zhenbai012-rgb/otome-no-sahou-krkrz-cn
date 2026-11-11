@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"序章　～僕が生まれた日～","少年時代"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG34d","大蔵衣遠／スタンレー／遊星の母"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^face,show:false
































































^message,$full01
^layout,"full"





　悲劇、大蔵遊星の生涯。[n]





　最終章、第三幕。[n]





『死後の世界』[n]
^message,trans:cls






^message,show:false,trans:cls
^bg01,file:bg/BG34d











％v_sta0056
【スタンレー】
「よう、いい[rb,走馬灯,ユメ]見てきたかい？　死にたがりの少年」[n]
^message,trans:cls
^chara01,file0:スタンレー/,file1:STA_,file2:S_,file3:0_,file4:0_,file5:00
^music01,file:BGM31




％v_yuu0103
【大蔵遊星】
「…………」[n]





　すぐには言葉が出なかった。[n]





　頭も真っ白だったし、口の中はからからだった。[n]





　横たわった体を起こす気力もなかった。[n]





　たったの一瞬で全身からすべての力が吹きだしていったようで、自分が抜け殻になったみたいだった。[n]
^message,trans:cls





　だけど心臓だけは、痛いぐらいに狂おしく拍動していた。[n]




％v_yuu0104
【大蔵遊星】
「はぁ……はぁ……はぁ……」[n]
^message,trans:cls





　すぐには現状を整理しきれないけれど、ひとつだけ確かなことがあった。[n]





　ぼくは生きている。[n]





％v_sta0057
【スタンレー】
「いやあ、驚かせて悪いね。暗くて見えなかったんだろうけど、コレ銃とかじゃなくて、ただの指鉄砲だから。バァーン！」[n]
^chara01,file5:05





％v_sta0058
【スタンレー】
「おっと、よくも騙したななんて怒ってくれるなよ？　俺は最初にちゃんと伝えたぜ、そんなモノは持ってないってね」[n]
^message,trans:cls
^chara01,file5:04





％v_sta0059
【スタンレー】
「しかしまた、ずいぶん派手にブッ跳んだなあ、少年。君は今後、その芸風を磨いた方がいい。才能を感じさせる、素晴らしいオーバーリアクションだったぜ」[n]
^message,trans:cls
^chara01,file5:05





　違う。[n]





　ぼくは避けたんだ。[n]





　ショックで倒れたんじゃない。[n]





　ぼくは「銃」が火を吹く瞬間、射線から逃れるために体ごと大きく横へ跳んだんだ。[n]
^message,trans:cls





　意識的にか無意識的にか忘れたけれど。[n]





　あの瞬間、なぜかぼくは、生きることを選んでしまったんだ。[n]





　なぜだろう。[n]





　なぜぼくは──[n]





％v_sta0060
【スタンレー】
「おっ、なんだ少年、君なかなかファンタスティックなもの持ってるじゃないか。ちょっと見せてくれよ」[n]
^message,trans:cls
^chara01,file2:M_,file5:08
^se01,file:gravel_65





　冷たい地下室の床に頬を付けたまま、ぼくは彼の靴が目の前まで接近してくるのをぼんやり眺めていた。[n]





％v_sta0061
【スタンレー】
「へええ、こりゃあ素晴らしい！」[n]
^message,trans:cls
^chara01,file5:05
^se01,file:SE208





　頭上でばさりと風を切る音がして、あの優しい香りが鼻腔を撫でた。[n]
^se01,file:SE207





　見なくたって分かる。アルコールの臭気が満ちた中でもこの匂いだけは分かる。[n]





％v_sta0062
【スタンレー】
「うーん……なんだろうなあ、この胸の奥をキュッて優しく触られる感じ。いいよなあ、ずるいよなあ。技術とかセンスとかじゃないんだよなあ、この味は」[n]
^chara01,file5:04





％v_sta0063
【スタンレー】
「当ててみせるぜ。少年を愛してる誰かさんからの贈り物だろ、コレ」[n]
^message,trans:cls
^chara01,file5:06





　ほこりが舞って、ぼくの体を優しい暗闇が包みこんだ。[n]
^sentence,fade:rule:900:雲:$02
^bg01,file:bg/BG_bl
^chara01,file0:none





　抜け殻みたいな体が、懐かしいぬくもりで満たされてゆく気がした。[n]





　目を閉じれば、頭には白い霞が広がって、黒い雑念を塗りつぶす。[n]
^sentence,fade:rule:700:wipe_13:$00
^bg01,file:bg/BG_wh





　気が付けばいつの間にか非道な蛮声や銃声が聞こえなくなっていた。[n]
^message,trans:cls
^music01,$fadeout_long





　すでに無法者たちは、地上階の金庫や事務所から満足な収穫を得て去ったみたいだ。[n]





　ぼくは世俗の騒音から隔絶されてまどろみをたゆたう。[n]





　そういえば、まともに睡眠を取ったのはいつ以来だろう。[n]
^message,trans:cls





　体を丸めて毛布を掻きいだくと、ぼくはマンチェスターの屋根裏部屋で母の腕の中にいた。[n]











　暗転。[n]
^sentence,fade:overlap:1200
^message,trans:cls
^bg01,file:none





　悲劇、大蔵遊星の生涯。[n]





『走馬灯Ｒ』[n]
^message,trans:cls






^message,show:true,trans:cls






^bg01,$base_bg,file:bg/BG_bl,show:true





^sentence,wait:click:500





^bg01,file:bg/BG33c,show:true,x:640,y:250,time:0




％v_yuu0097
【大蔵遊星】
「女の子がいじめられてたんです」[n]
^music01,file:BGM34,vol:100





　あの夜、いつもの屋根裏部屋。[n]





　母との約束を破ったぼくの記憶。[n]




％v_yuu0098
【大蔵遊星】
「下で小さい女の子がいじめられてて、わんわん泣いてて……だからぼく、ごめんなさい、助けなきゃって思っちゃったんです」[n]
^message,trans:cls




％v_yuu0099
【大蔵遊星】
「ぼくは誰かの為になる子だから。自分の為じゃなくて、誰かの為になる子だって」[n]
^message,trans:cls




％v_yuu0100
【大蔵遊星】
「そういう立派な大人になる子だって、ぼくはお母さまがそう願って産んでくれた子だからって、勝手にそんなふうに思って──」[n]
^message,trans:cls




％v_yuu0101
【大蔵遊星】
「──気が付いたら約束を破ってしまいました。お母さま、ごめんなさい」[n]
^message,trans:cls





％v_y090030
【遊星の母】
「遊星……」[n]





　うつろな母の瞳に、幽かな色が戻った。[n]





％v_y090031
【遊星の母】
「そうなの……うん、そうだったのね……」[n]
^message,trans:cls





　優しい声が戻った。[n]





％v_y090032
【遊星の母】
「ええ、ほんとに、あなたそれは──」[n]
^message,trans:cls





　笑顔が戻った。[n]





％v_y090033
【遊星の母】
「──それはとても良いことをしたわね」[n]





　けれど涙は一層あふれて止まらなかった。[n]




％v_yuu0110
【大蔵遊星】
「ごめんなさい」[n]
^message,trans:cls





　なお謝罪を続けると、母は涙まみれの笑顔を左右に振りみだした。[n]





％v_y090034
【遊星の母】
「いいの、謝らないで。お母さんこそ、ごめんなさい。あなたは間違ってないわ、とっても正しいことをしたのよ。胸を張っていいわ」[n]





％v_y090035
【遊星の母】
「あなたはもう十分、誰かの為になれる強い男の子。よかった。お母さん安心したわ」[n]
^message,trans:cls





　掠れた涙声でそう囁いて、力いっぱい抱きしめてくれた。[n]
^effect,motion:横衝撃
^se01,file:SE207





　泣きたくなるぐらい温かくて柔らかかった。[n]




％v_yuu0111
【大蔵遊星】
「お母さま、ありがとうございます」[n]
^message,trans:cls





　ぼくも母の体に腕をまわして言った──[n]





　──言った、ような。言わなかったような。[n]




％v_yuu0112
【大蔵遊星】
「ぼくはこのお屋敷に産まれて良かったです。ありがとうございます」[n]
^message,trans:cls





　違う。[n]





　それは違う、それは言ってない。言いたかったけど、言ってないんだ。[n]




％v_yuu0113
【大蔵遊星】
「ぼくはお母さまの子に産まれて本当に良かったです。今までありがとうございました」[n]
^message,trans:cls





　違う。そうじゃない。それは言えなかったんだ。[n]





　これはなんだ。これは嘘だ。これは記憶じゃなくて願望だ。まぼろしだ。[n]





　だって、本当はあのとき、お母さまにちゃんとお礼なんて言ってないのだから。[n]
^message,trans:cls





　だって、まさかこれが今生の別れになるだなんて、夢にも思わなかったのだから。[n]





　住むところが離れ離れになったって、たまには逢えると思っていた。[n]
^message,trans:cls





　がんばって旅費を稼げば年に一回ぐらいは会えると思っていた。[n]





　いつか大人になれば、またふたりで一緒に暮らせると思っていた。[n]





　だからあのとき、ぼくはちゃんとしたお礼なんか、言ってないんだ。[n]
^message,trans:cls





　だからぼくはあの日に帰って言いたかったんだ。[n]





　ずっとずっと言いたかったんだ。[n]











　告げられなかった言葉が、伝えたかった思いが、ずっとずっと[rb,錘,おもり]みたいにぶら下がっている。[n]
^message,trans:cls





　それはとても重いんだ。[n]





　どうせ都合のいいまぼろしなら言わせてほしい。[n]





　力のかぎり叫んでみたい。[n]




％v_yuu0114
【大蔵遊星】
「お母さま！　ありがとう！」[n]
^message,show:true,trans:cls,fontsize:30:30




％v_yuu0115
【大蔵遊星】
「産んでくれてありがとう！」[n]
^message,trans:cls






^message,trans:cls





　記憶の中の母が[rb,微笑,わら]った。[n]
^message,show:false,fontsize:24:24





　過去が変わってぼくも笑った。[n]




％v_yuu0116
【大蔵遊星】
「ぼくは！　誰かの為になる、立派な大人になります！」[n]
^message,show:false,trans:cls,fontsize:30:30




％v_yuu0117
【大蔵遊星】
「お母さまのように毎日笑いながら生きていきます！」[n]
^message,trans:cls




％v_yuu0118
【大蔵遊星】
「生まれて来て幸せです！」[n]
^message,trans:cls






^message,trans:cls





％v_y090036
【遊星の母＠声】
「ありがとう」[n]
^message,show:false,fontsize:24:24





　ごめんねじゃなかった。[n]
^music01,file:none





　母が初めて──[n]





　──ぼくにありがとうを言ってくれた。[n]
^message,trans:cls






^message,trans:cls
^bg01,file:bg/BG_bl





　暗転。[n]





　悲劇、大蔵遊星の生涯。[n]





　最終章、最終幕。[n]





『生還』[n]
^message,trans:cls






^message,show:false,trans:cls





^sentence,wait:click:500





^bg01,$base_bg,file:bg/BG34d





％v_sta0064
【スタンレー】
「少年、少年」[n]
^message,trans:cls
^effect,motion:横揺れ
^chara01,file0:スタンレー/,file1:STA_,file2:M_,file3:0_,file4:0_,file5:02,show:false
^music01,file:BGM91





　体を乱雑に揺すぶられていた。[n]





％v_sta0065
【スタンレー】
「そろそろ起きろ。危機は去り、救いが訪れる」[n]
^effect,motion:横衝撃
^chara01,file5:00





　彼の言うとおり、遠くにパトカーのサイレンが聞こえた。[n]





　朝が来たみたいだ。[n]
^chara01,show:true




％v_yuu0119
【大蔵遊星】
「……すみません……失礼しました」[n]
^message,trans:cls





　ぼくは目を開けた。[n]





　母の匂いが沁みこんだ夜色の毛布を被っているうちに眠っていたようだ。[n]
^message,trans:cls





　十分にも満たないほんのわずかな仮眠だったけれど、不思議なほど寝覚めは悪くない。[n]





　なにか憑き物が落ちたような心地さえした。[n]





％v_sta0066
【スタンレー】
「いやあ、なんだかんだ言って今夜は楽しかったなあ。そう思わない少年？」[n]
^message,trans:cls
^chara01,file5:05




％v_yuu0120
【大蔵遊星】
「思いません」[n]





　ぼくは横たわったまま即答した。[n]





　だけど。[n]
^message,trans:cls




％v_yuu0121
【大蔵遊星】
「だけど……なにか、意義のある一夜、だったかもしれま」[n]





％v_sta0067
【スタンレー】
「あ、そう。そりゃ結構」[n]
^chara01,file5:08





　彼はぼくの言葉を遮って、退屈そうに携帯電話を開いた。[n]
^se01,file:SE649B,loop:4





％v_sta0068
【スタンレー】
「まだ圏外か……やれやれ、こんなところへ呼びだした悪友イオンに、早いとこ文句のひとつも言ってやりたいものだ」[n]
^chara01,file5:07




％v_yuu0122
【大蔵遊星】
「…………」[n]
^message,trans:cls





　なるほど、彼は悪逆な強盗団の仲間などではなく、単なる大蔵の客人だったようだ。[n]




％v_yuu0123
【大蔵遊星】
「類は友を呼ぶ」[n]





　ぼくは毛布に顔を埋めて、桜の国のことわざをつぶやいた。[n]
^se01,file:SE207





％v_sta0069
【スタンレー】
「ところで君、まだ起きないの？」[n]
^message,trans:cls
^chara01,file5:01




％v_yuu0124
【大蔵遊星】
「お許しいただけるなら、すみません。このところ色々あって、あまりにも疲れました」[n]





％v_sta0070
【スタンレー】
「ああ、なに、まだ死にたいんだ？」[n]
^chara01,file5:08




％v_yuu0125
【大蔵遊星】
「…………」[n]
^message,trans:cls
^bg01,show:false
^chara01,show:false





　ぼくは一度まぶたを閉じて、また開いた。[n]




％v_yuu0126
【大蔵遊星】
「いいえ」[n]
^message,trans:cls
^bg01,show:true
^chara01,file5:03,show:true




％v_yuu0127
【大蔵遊星】
「生きたいです」[n]
^message,trans:cls





％v_sta0071
【スタンレー】
「あ、そう」[n]
^chara01,file5:08





％v_sta0072
【スタンレー】
「…………」[n]
^message,trans:cls
^chara01,file5:07





％v_sta0073
【スタンレー】
「うん、イイじゃない。こうしたい、こうなりたいっていう思い。そんなのが胸の奥にポッと芽生えた時点で、それは誰のものでもない。それこそを君の意思って呼ぶんだぜ、少年」[n]
^message,trans:cls
^chara01,file5:04





％v_sta0074
【スタンレー】
「まあ、『生きたい』ってのはちょっと、夢とか希望とかっていうには大雑把すぎるけど……それは追々な」[n]
^message,trans:cls
^chara01,file5:03





　夢とか希望とか。[n]





　そんな大それたものを持てる日が、ぼくにも来るんだろうか。[n]
^bg01,file:bg/BG34d





％v_sta0075
【スタンレー】
「少年はいま一歩目を踏みだした。何事も最初の一歩目はどうにも足が重いけど、二歩目三歩目は成り行きと勢いでなんとかなるもんさ」[n]
^message,trans:cls
^chara01,file5:00











％v_sta0076
【スタンレー】
「ま、それだけじゃ五歩目で[rb,躓,つまず]いて、十歩目で骨折るけどね」[n]
^chara01,file5:06





　縁起でもないことを楽しそうに言うひとだ。[n]





％v_sta0077
【スタンレー】
「さて、ぼちぼち大丈夫だろ」[n]
^message,trans:cls
^chara01,file5:05





　地下室の天井を見上げる。[n]





％v_sta0078
【スタンレー】
「じゃあ少年、お先に。俺は俺の夢と希望に向けて、果てしない道程の百何歩目かを踏みだそう」[n]
^chara01,file5:04











　瓶詰めのワインを勝手に一本拝借して、彼が[rb,地上,うえ]への階段に向かう。[n]




％v_yuu0128
【大蔵遊星】
「あの」[n]
^message,trans:cls





　ぼくは立ちあがった。[n]




％v_yuu0129
【大蔵遊星】
「ありがとうございました、ムッシュ・スタンレー」[n]





％v_sta0079
【スタンレー】
「おいおい、一夜を共にした仲じゃないか、親しみを込めてジャンと呼んでくれたまえよ。でー、若き友人、君の名は？」[n]
^chara01,file5:05




％v_yuu0130
【大蔵遊星】
「遊星です。大蔵遊星」[n]
^message,trans:cls





　兄はよく思わないかもしれないけれど、ぼくはその名を告げた。告げたいから告げた。ぼくの意思だ。[n]





％v_sta0080
【スタンレー】
「なるほど、そういうことね」[n]
^chara01,file5:06
^se01,file:SE206





　ジャンは指を鳴らした。[n]





％v_sta0081
【スタンレー】
「では、あのむっつり兄さんには内緒で、我が新しき友に出逢った記念のプレゼントを贈ろう。遊星、そこにメモあるだろ」[n]
^message,trans:cls
^chara01,file5:04





　作業用の事務机に、雑に折りたたまれたＯＡ用紙がひとつ。[n]





％v_sta0082
【スタンレー】
「こう見えて俺、なかなか文才あるんだぜ。残念ながら、現代の文壇にはまだまだ理解してもらえないんだが」[n]
^chara01,file5:03




％v_yuu0131
【大蔵遊星】
「なんです、これ」[n]





％v_sta0083
【スタンレー】
「なにって……さっき文面を考えてたんだろ？　君の遺書だよ」[n]
^message,trans:cls
^chara01,file5:02




％v_yuu0132
【大蔵遊星】
「ぼくの？」[n]





％v_sta0084
【スタンレー】
「ああ、遊星は何やらつまんない文章を考えてたみたいだから、俺が代わりに書いてやった。爺さんになってくたばる日まで、大事に取っておいてくれたまえ。アデュー」[n]
^chara01,file5:06





^chara01,file0:none
^music01,file:none,time:2000





　階段の金属音を響かせて、ジャンは地下室を出ていった。[n]
^message,trans:cls
^se01,file:SE713,vol:200





　静寂が訪れ、急に淋しくなった。[n]





　そしてぼくは、淋しいというその死んでいた感情を、いま興味深く受けとめていた。[n]





　ぼくは一度死んで、生まれ変わったのだろうか。[n]
^message,trans:cls
^se01,file:SE713,vol:0,time:5000





　変わってもいいのだろうか。[n]





　いや、変わりたい。[n]





　これがぼくの意思だ。[n]





　強く願いながら、例の遺書とやらを開いた。[n]
^message,trans:cls





　いつか遠い将来、天寿をまっとうしたぼくが、遺してゆく大事なひとたちへ告げる最期の言葉。[n]





　籠の中で生まれたぼくが、不条理な一生をがむしゃらに駆けぬけて、疲労困憊くたくたになった末の最期の最後に言う言葉。[n]
^se01,file:SE654,vol:200





『ああ楽しかった！』[n]
^message,show:false,trans:cls,fontsize:36:36
^music01,file:BGM90





^message,trans:cls





　たった一言、豪快な殴り書きだった。[n]
^message,show:false,fontsize:24:24





　今ぼくの生涯は、とつぜん出逢った年上の友人によってその方向性を定められてしまった。[n]





　遺書に恥じぬよう、楽しく生きなければと思った。[n]




％v_yuu0133
【大蔵遊星】
「ジャン！」[n]
^message,trans:cls,fontsize:36:36
^se01,file:SE714,vol:200





^message,trans:cls





　ぼくは彼のあとを追って階段を駆けのぼった。[n]
^message,show:false,fontsize:24:24





　なぜだろう。お礼ならもう言った。[n]
^se01,vol:0,time:3000





　そうだ、思いだした。[n]





　これが友達と別れるときに感じる、名残惜しいという感情だ。[n]





％v_sta0085
【スタンレー】
「やあ、また会ったね遊星」[n]
^message,trans:cls
^chara01,file0:スタンレー/,file1:STA_,file2:M_,file3:0_,file4:0_,file5:05





　ジャンはステップの最上段にいた。[n]





　まるで追ってくるぼくを待っていたように──[n]





　──違った。そうじゃない。[n]
^message,trans:cls
^music01,$fadeout
^se01,file:SE134





％v_aeo0018
【大蔵衣遠】
「ふン……久しいな、雌犬の子」[n]
^message,trans:cls
^chara01,file5:08
^chara02,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:03,x:940
^music01,file:BGM05,vol:100





　合流相手が、ここへ来たんだ。[n]





％v_sta0086
【スタンレー】
「遊星。俺の知るかぎり、君はこれから、ある一本の道を歩かされることになる」[n]
^message,show:true,trans:cls
^chara01,file5:01




％v_yuu0134
【大蔵遊星】
「え？」[n]





％v_sta0087
【スタンレー】
「その道は長く険しいが、見晴らしは上々だ。そしてその先には俺もいる。もし君がその道を生涯選びつづけるなら、少々遠いだろうが、いつか俺の場所まで来てくれ。そのときはここのワインで乾杯しよう」[n]
^chara01,file5:00





％v_aeo0019
【大蔵衣遠】
「だまれ、スタンレー」[n]
^message,trans:cls
^chara01,file5:09
^chara02,file2:M_,file5:06





^sentence,wait:click:300
^chara01,x:390,time:300
^chara02,x:890,time:300





^chara02,pri:580





^sentence,wait:click:300
^chara01,motion:ぷるぷる,speed:300
^chara02,x:640,time:300





　そして兄が、ぼくとジャンとの間に立った。[n]
^chara01,file2:S_,file5:02





％v_aeo0020
【大蔵衣遠】
「大蔵家の名を貶める薄汚いその姿で、貴様は何をしていた」[n]
^message,trans:cls
^chara02,file5:01




％v_yuu0135
【大蔵遊星】
「はい、少々生まれ変わっておりました」[n]





　ぼくは本質を答えた。[n]




％v_yuu0136
【大蔵遊星】
「ようこそボーヌへ、お兄様。このたびの御用向きは、お仕事ですか、観光ですか」[n]
^message,trans:cls





％v_aeo0021
【大蔵衣遠】
「母上から貴様を奪いに来た」[n]
^chara02,file5:03




％v_yuu0137
【大蔵遊星】
「……は？」[n]





^sentence,wait:click:300





％v_aeo0022
【大蔵衣遠】
「ただちに旅支度をしろ、雌犬の子。この大蔵衣遠が、貴様の才能を試してやる。目指す地は……我らが祖国、日本！」[n]
^message,trans:cls
^chara01,file0:none
^chara02,file5:07
^se01,file:SE207




％v_yuu0138
【大蔵遊星】
「に、日本……？　ぼくが……？　えっ……？」[n]
^message,trans:cls




％v_yuu0139
【大蔵遊星】
「え？　ええっ！　えええええっ！？」[n]
^sentence,$cut
^message,show:false,trans:cls,fontsize:30:30




％v_yuu0140
【大蔵遊星】
「ええええええええええええぇぇぇ──っ！？」[n]
^sentence,$cut
^message,$font30,show:true,fontsize:36:36
^effect,motion:サイン振動





　ぼくの──[n]
^message,$fontdef,trans:cls
^music01,$fadeout_long





　──僕の新しい人生が、オーバーリアクション気味に始まった。[n]





　暗転。[n]
^sentence,fade:overlap:1200
^message,trans:cls
^bg01,file:none
^effect,file:none
^chara02,file0:none
^se01,file:none





　友よ、拍手を。悲劇は終わった。[n]





^message,show:false






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/シャッター縦,rep0:bg/EC02






^sentence,fade:catch
^bg04,file:none,rep0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
