; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"序章　～僕が生まれた日～\"|\"少年時代\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C02_01A.ks" target="*MAIN"]
[endif]
[endif]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[facehide]
[qlie tag="layout" arg="\"full\""]
悲劇、大蔵遊星の生涯。
[p]
[cm]
最終章、第三幕。
[p]
[cm]
『死後の世界』
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
[voice storage="data1/ボイス/v_sta0056.ogg"]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「よう、いい[ruby text="ユメ"]走馬灯見てきたかい？　死にたがりの少年」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_00.png"]
[playbgm storage="data1/音楽/bgm31.ogg"]
[voice storage="data11/ボイス/v_yuu0103.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「…………」
[p]
[cm]
すぐには言葉が出なかった。
[p]
[cm]
頭も真っ白だったし、口の中はからからだった。
[p]
[cm]
横たわった体を起こす気力もなかった。
[p]
[cm]
たったの一瞬で全身からすべての力が吹きだしていったようで、自分が抜け殻になったみたいだった。
[p]
[cm]
だけど心臓だけは、痛いぐらいに狂おしく拍動していた。
[p]
[voice storage="data11/ボイス/v_yuu0104.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「はぁ……はぁ……はぁ……」
[p]
[cm]
すぐには現状を整理しきれないけれど、ひとつだけ確かなことがあった。
[p]
[cm]
ぼくは生きている。
[p]
[voice storage="data1/ボイス/v_sta0057.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「いやあ、驚かせて悪いね。暗くて見えなかったんだろうけど、コレ銃とかじゃなくて、ただの指鉄砲だから。バァーン！」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_05.png"]
[voice storage="data1/ボイス/v_sta0058.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「おっと、よくも騙したななんて怒ってくれるなよ？　俺は最初にちゃんと伝えたぜ、そんなモノは持ってないってね」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_04.png"]
[voice storage="data1/ボイス/v_sta0059.ogg"]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「しかしまた、ずいぶん派手にブッ跳んだなあ、少年。君は今後、その芸風を磨いた方がいい。才能を感じさせる、素晴らしいオーバーリアクションだったぜ」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_05.png"]
違う。
[p]
[cm]
ぼくは避けたんだ。
[p]
[cm]
ショックで倒れたんじゃない。
[p]
[cm]
ぼくは「銃」が火を吹く瞬間、射線から逃れるために体ごと大きく横へ跳んだんだ。
[p]
[cm]
意識的にか無意識的にか忘れたけれど。
[p]
[cm]
あの瞬間、なぜかぼくは、生きることを選んでしまったんだ。
[p]
[cm]
なぜだろう。
[p]
[cm]
なぜぼくは──
[p]
[voice storage="data1/ボイス/v_sta0060.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「おっ、なんだ少年、君なかなかファンタスティックなもの持ってるじゃないか。ちょっと見せてくれよ」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
[playse storage="data5/効果音/gravel_65.ogg" channel="1"]
冷たい地下室の床に頬を付けたまま、ぼくは彼の靴が目の前まで接近してくるのをぼんやり眺めていた。
[p]
[voice storage="data1/ボイス/v_sta0061.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「へええ、こりゃあ素晴らしい！」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_05.png"]
[playse storage="data5/効果音/se208.ogg" channel="1"]
頭上でばさりと風を切る音がして、あの優しい香りが鼻腔を撫でた。
[p]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[cm]
見なくたって分かる。アルコールの臭気が満ちた中でもこの匂いだけは分かる。
[p]
[voice storage="data1/ボイス/v_sta0062.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「うーん……なんだろうなあ、この胸の奥をキュッて優しく触られる感じ。いいよなあ、ずるいよなあ。技術とかセンスとかじゃないんだよなあ、この味は」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_04.png"]
[voice storage="data1/ボイス/v_sta0063.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「当ててみせるぜ。少年を愛してる誰かさんからの贈り物だろ、コレ」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
ほこりが舞って、ぼくの体を優しい暗闇が包みこんだ。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=1 page=fore visible=false]
抜け殻みたいな体が、懐かしいぬくもりで満たされてゆく気がした。
[p]
[cm]
目を閉じれば、頭には白い霞が広がって、黒い雑念を塗りつぶす。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
気が付けばいつの間にか非道な蛮声や銃声が聞こえなくなっていた。
[p]
[cm]
[stopbgm]
すでに無法者たちは、地上階の金庫や事務所から満足な収穫を得て去ったみたいだ。
[p]
[cm]
ぼくは世俗の騒音から隔絶されてまどろみをたゆたう。
[p]
[cm]
そういえば、まともに睡眠を取ったのはいつ以来だろう。
[p]
[cm]
体を丸めて毛布を掻きいだくと、ぼくはマンチェスターの屋根裏部屋で母の腕の中にいた。
[p]
[cm]
暗転。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=false]
悲劇、大蔵遊星の生涯。
[p]
[cm]
『走馬灯Ｒ』
[p]
[cm]
[cm]
[msgshow]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=640 top=250]
[image layer=base page=fore storage="data2/画像/bg/bg33c.png"]
[voice storage="data11/ボイス/v_yuu0097.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「女の子がいじめられてたんです」
[p]
[playbgm storage="data1/音楽/bgm34.ogg" vol="100"]
[cm]
あの夜、いつもの屋根裏部屋。
[p]
[cm]
母との約束を破ったぼくの記憶。
[p]
[voice storage="data11/ボイス/v_yuu0098.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「下で小さい女の子がいじめられてて、わんわん泣いてて……だからぼく、ごめんなさい、助けなきゃって思っちゃったんです」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0099.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ぼくは誰かの為になる子だから。自分の為じゃなくて、誰かの為になる子だって」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0100.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「そういう立派な大人になる子だって、ぼくはお母さまがそう願って産んでくれた子だからって、勝手にそんなふうに思って──」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0101.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「──気が付いたら約束を破ってしまいました。お母さま、ごめんなさい」
[p]
[cm]
[voice storage="data1/ボイス/v_y090030.ogg"]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「遊星……」
[p]
[cm]
うつろな母の瞳に、幽かな色が戻った。
[p]
[voice storage="data1/ボイス/v_y090031.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「そうなの……うん、そうだったのね……」
[p]
[cm]
優しい声が戻った。
[p]
[voice storage="data1/ボイス/v_y090032.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「ええ、ほんとに、あなたそれは──」
[p]
[cm]
笑顔が戻った。
[p]
[voice storage="data1/ボイス/v_y090033.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「──それはとても良いことをしたわね」
[p]
[cm]
けれど涙は一層あふれて止まらなかった。
[p]
[voice storage="data11/ボイス/v_yuu0110.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ごめんなさい」
[p]
[cm]
なお謝罪を続けると、母は涙まみれの笑顔を左右に振りみだした。
[p]
[voice storage="data1/ボイス/v_y090034.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「いいの、謝らないで。お母さんこそ、ごめんなさい。あなたは間違ってないわ、とっても正しいことをしたのよ。胸を張っていいわ」
[p]
[voice storage="data1/ボイス/v_y090035.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「あなたはもう十分、誰かの為になれる強い男の子。よかった。お母さん安心したわ」
[p]
[cm]
掠れた涙声でそう囁いて、力いっぱい抱きしめてくれた。
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[cm]
泣きたくなるぐらい温かくて柔らかかった。
[p]
[voice storage="data11/ボイス/v_yuu0111.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お母さま、ありがとうございます」
[p]
[cm]
ぼくも母の体に腕をまわして言った──
[p]
[cm]
──言った、ような。言わなかったような。
[p]
[voice storage="data11/ボイス/v_yuu0112.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ぼくはこのお屋敷に産まれて良かったです。ありがとうございます」
[p]
[cm]
違う。
[p]
[cm]
それは違う、それは言ってない。言いたかったけど、言ってないんだ。
[p]
[voice storage="data11/ボイス/v_yuu0113.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ぼくはお母さまの子に産まれて本当に良かったです。今までありがとうございました」
[p]
[cm]
違う。そうじゃない。それは言えなかったんだ。
[p]
[cm]
これはなんだ。これは嘘だ。これは記憶じゃなくて願望だ。まぼろしだ。
[p]
[cm]
だって、本当はあのとき、お母さまにちゃんとお礼なんて言ってないのだから。
[p]
[cm]
だって、まさかこれが今生の別れになるだなんて、夢にも思わなかったのだから。
[p]
[cm]
住むところが離れ離れになったって、たまには逢えると思っていた。
[p]
[cm]
がんばって旅費を稼げば年に一回ぐらいは会えると思っていた。
[p]
[cm]
いつか大人になれば、またふたりで一緒に暮らせると思っていた。
[p]
[cm]
だからあのとき、ぼくはちゃんとしたお礼なんか、言ってないんだ。
[p]
[cm]
だからぼくはあの日に帰って言いたかったんだ。
[p]
[cm]
ずっとずっと言いたかったんだ。
[p]
[cm]
告げられなかった言葉が、伝えたかった思いが、ずっとずっと[ruby text="おもり"]錘みたいにぶら下がっている。
[p]
[cm]
それはとても重いんだ。
[p]
[cm]
どうせ都合のいいまぼろしなら言わせてほしい。
[p]
[cm]
力のかぎり叫んでみたい。
[p]
[voice storage="data11/ボイス/v_yuu0114.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お母さま！　ありがとう！」
[p]
[cm]
[font size="30:30"]
[msgshow]
[voice storage="data11/ボイス/v_yuu0115.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「産んでくれてありがとう！」
[p]
[cm]
[cm]
記憶の中の母が[ruby text="わら"]微笑った。
[p]
[cm]
[font size="24:24"]
過去が変わってぼくも笑った。
[p]
[voice storage="data11/ボイス/v_yuu0116.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ぼくは！　誰かの為になる、立派な大人になります！」
[p]
[cm]
[font size="30:30"]
[voice storage="data11/ボイス/v_yuu0117.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お母さまのように毎日笑いながら生きていきます！」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0118.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「生まれて来て幸せです！」
[p]
[cm]
[cm]
[voice storage="data1/ボイス/v_y090036.ogg"]
[font size=20 color=0xffffff]【遊星の母＠声】[/font][r]「ありがとう」
[p]
[cm]
[font size="24:24"]
ごめんねじゃなかった。
[p]
[stopbgm]
[cm]
母が初めて──
[p]
[cm]
──ぼくにありがとうを言ってくれた。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
暗転。
[p]
[cm]
悲劇、大蔵遊星の生涯。
[p]
[cm]
最終章、最終幕。
[p]
[cm]
『生還』
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
[voice storage="data1/ボイス/v_sta0064.ogg"]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「少年、少年」
[p]
[cm]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[layopt layer=1 page=fore visible=false]
[playbgm storage="data1/音楽/bgm91.ogg"]
体を乱雑に揺すぶられていた。
[p]
[voice storage="data1/ボイス/v_sta0065.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「そろそろ起きろ。危機は去り、救いが訪れる」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[cm]
彼の言うとおり、遠くにパトカーのサイレンが聞こえた。
[p]
[cm]
朝が来たみたいだ。
[p]
[voice storage="data11/ボイス/v_yuu0119.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「……すみません……失礼しました」
[p]
[cm]
ぼくは目を開けた。
[p]
[cm]
母の匂いが沁みこんだ夜色の毛布を被っているうちに眠っていたようだ。
[p]
[cm]
十分にも満たないほんのわずかな仮眠だったけれど、不思議なほど寝覚めは悪くない。
[p]
[cm]
なにか憑き物が落ちたような心地さえした。
[p]
[voice storage="data1/ボイス/v_sta0066.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「いやあ、なんだかんだ言って今夜は楽しかったなあ。そう思わない少年？」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0120.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「思いません」
[p]
[cm]
ぼくは横たわったまま即答した。
[p]
[cm]
だけど。
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0121.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「だけど……なにか、意義のある一夜、だったかもしれま」
[p]
[voice storage="data1/ボイス/v_sta0067.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「あ、そう。そりゃ結構」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[cm]
彼はぼくの言葉を遮って、退屈そうに携帯電話を開いた。
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1" loop="4"]
[voice storage="data1/ボイス/v_sta0068.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「まだ圏外か……やれやれ、こんなところへ呼びだした悪友イオンに、早いとこ文句のひとつも言ってやりたいものだ」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0122.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「…………」
[p]
[cm]
なるほど、彼は悪逆な強盗団の仲間などではなく、単なる大蔵の客人だったようだ。
[p]
[voice storage="data11/ボイス/v_yuu0123.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「類は友を呼ぶ」
[p]
[cm]
ぼくは毛布に顔を埋めて、桜の国のことわざをつぶやいた。
[p]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[voice storage="data1/ボイス/v_sta0069.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「ところで君、まだ起きないの？」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0124.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お許しいただけるなら、すみません。このところ色々あって、あまりにも疲れました」
[p]
[voice storage="data1/ボイス/v_sta0070.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「ああ、なに、まだ死にたいんだ？」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0125.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「…………」
[p]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=1 page=fore visible=false]
ぼくは一度まぶたを閉じて、また開いた。
[p]
[voice storage="data11/ボイス/v_yuu0126.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「いいえ」
[p]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0127.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「生きたいです」
[p]
[cm]
[voice storage="data1/ボイス/v_sta0071.ogg"]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「あ、そう」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data1/ボイス/v_sta0072.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「…………」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data1/ボイス/v_sta0073.ogg"]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「うん、イイじゃない。こうしたい、こうなりたいっていう思い。そんなのが胸の奥にポッと芽生えた時点で、それは誰のものでもない。それこそを君の意思って呼ぶんだぜ、少年」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data1/ボイス/v_sta0074.ogg"]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「まあ、『生きたい』ってのはちょっと、夢とか希望とかっていうには大雑把すぎるけど……それは追々な」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
夢とか希望とか。
[p]
[cm]
そんな大それたものを持てる日が、ぼくにも来るんだろうか。
[p]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
[voice storage="data1/ボイス/v_sta0075.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「少年はいま一歩目を踏みだした。何事も最初の一歩目はどうにも足が重いけど、二歩目三歩目は成り行きと勢いでなんとかなるもんさ」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data1/ボイス/v_sta0076.ogg"]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「ま、それだけじゃ五歩目で[ruby text="つまず"]躓いて、十歩目で骨折るけどね」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[cm]
縁起でもないことを楽しそうに言うひとだ。
[p]
[voice storage="data1/ボイス/v_sta0077.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「さて、ぼちぼち大丈夫だろ」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
地下室の天井を見上げる。
[p]
[voice storage="data1/ボイス/v_sta0078.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「じゃあ少年、お先に。俺は俺の夢と希望に向けて、果てしない道程の百何歩目かを踏みだそう」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[cm]
瓶詰めのワインを勝手に一本拝借して、彼が[ruby text="うえ"]地上への階段に向かう。
[p]
[voice storage="data11/ボイス/v_yuu0128.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「あの」
[p]
[cm]
ぼくは立ちあがった。
[p]
[voice storage="data11/ボイス/v_yuu0129.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ありがとうございました、ムッシュ・スタンレー」
[p]
[voice storage="data1/ボイス/v_sta0079.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「おいおい、一夜を共にした仲じゃないか、親しみを込めてジャンと呼んでくれたまえよ。でー、若き友人、君の名は？」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0130.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「遊星です。大蔵遊星」
[p]
[cm]
兄はよく思わないかもしれないけれど、ぼくはその名を告げた。告げたいから告げた。ぼくの意思だ。
[p]
[voice storage="data1/ボイス/v_sta0080.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「なるほど、そういうことね」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse storage="data5/効果音/se206.ogg" channel="1"]
[cm]
ジャンは指を鳴らした。
[p]
[voice storage="data1/ボイス/v_sta0081.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「では、あのむっつり兄さんには内緒で、我が新しき友に出逢った記念のプレゼントを贈ろう。遊星、そこにメモあるだろ」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
作業用の事務机に、雑に折りたたまれたＯＡ用紙がひとつ。
[p]
[voice storage="data1/ボイス/v_sta0082.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「こう見えて俺、なかなか文才あるんだぜ。残念ながら、現代の文壇にはまだまだ理解してもらえないんだが」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0131.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「なんです、これ」
[p]
[voice storage="data1/ボイス/v_sta0083.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「なにって……さっき文面を考えてたんだろ？　君の遺書だよ」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0132.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ぼくの？」
[p]
[voice storage="data1/ボイス/v_sta0084.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「ああ、遊星は何やらつまんない文章を考えてたみたいだから、俺が代わりに書いてやった。爺さんになってくたばる日まで、大事に取っておいてくれたまえ。アデュー」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[cm]
階段の金属音を響かせて、ジャンは地下室を出ていった。
[p]
[cm]
[playse storage="data5/効果音/se713.ogg" channel="1" vol="200"]
静寂が訪れ、急に淋しくなった。
[p]
[cm]
そしてぼくは、淋しいというその死んでいた感情を、いま興味深く受けとめていた。
[p]
[cm]
ぼくは一度死んで、生まれ変わったのだろうか。
[p]
[cm]
[playse storage="data5/効果音/se713.ogg" channel="1" vol="0" time="5000"]
変わってもいいのだろうか。
[p]
[cm]
いや、変わりたい。
[p]
[cm]
これがぼくの意思だ。
[p]
[cm]
強く願いながら、例の遺書とやらを開いた。
[p]
[cm]
いつか遠い将来、天寿をまっとうしたぼくが、遺してゆく大事なひとたちへ告げる最期の言葉。
[p]
[cm]
籠の中で生まれたぼくが、不条理な一生をがむしゃらに駆けぬけて、疲労困憊くたくたになった末の最期の最後に言う言葉。
[p]
[playse storage="data5/効果音/se654.ogg" channel="1" vol="200"]
[cm]
『ああ楽しかった！』
[p]
[cm]
[font size="36:36"]
[playbgm storage="data1/音楽/bgm90.ogg"]
[cm]
たった一言、豪快な殴り書きだった。
[p]
[cm]
[font size="24:24"]
今ぼくの生涯は、とつぜん出逢った年上の友人によってその方向性を定められてしまった。
[p]
[cm]
遺書に恥じぬよう、楽しく生きなければと思った。
[p]
[voice storage="data11/ボイス/v_yuu0133.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ジャン！」
[p]
[cm]
[font size="36:36"]
[playse storage="data5/効果音/se714.ogg" channel="1" vol="200"]
[cm]
ぼくは彼のあとを追って階段を駆けのぼった。
[p]
[cm]
[font size="24:24"]
なぜだろう。お礼ならもう言った。
[p]
[stopse channel="1"]
[cm]
そうだ、思いだした。
[p]
[cm]
これが友達と別れるときに感じる、名残惜しいという感情だ。
[p]
[voice storage="data1/ボイス/v_sta0085.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「やあ、また会ったね遊星」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_05.png"]
ジャンはステップの最上段にいた。
[p]
[cm]
まるで追ってくるぼくを待っていたように──
[p]
[cm]
──違った。そうじゃない。
[p]
[cm]
[stopbgm]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_aeo0018.ogg"]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「ふン……久しいな、雌犬の子」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
[layopt layer=2 page=fore left=940 top=0]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[playbgm storage="data1/音楽/bgm05.ogg" vol="100"]
合流相手が、ここへ来たんだ。
[p]
[voice storage="data1/ボイス/v_sta0086.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「遊星。俺の知るかぎり、君はこれから、ある一本の道を歩かされることになる」
[p]
[cm]
[msgshow]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu0134.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_sta0087.ogg"]
[cm]
[font size=20 color=0xffffff]【スタンレー】[/font][r]「その道は長く険しいが、見晴らしは上々だ。そしてその先には俺もいる。もし君がその道を生涯選びつづけるなら、少々遠いだろうが、いつか俺の場所まで来てくれ。そのときはここのワインで乾杯しよう」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0019.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「だまれ、スタンレー」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_09.png"]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_06.png"]
[layopt layer=1 page=fore left=390 top=0]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_09.png"]
[layopt layer=2 page=fore left=890 top=0]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_06.png"]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_06.png"]
[layopt layer=2 page=fore left=640 top=0]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_06.png"]
そして兄が、ぼくとジャンとの間に立った。
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
[voice storage="data1/ボイス/v_aeo0020.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「大蔵家の名を貶める薄汚いその姿で、貴様は何をしていた」
[p]
[cm]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu0135.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「はい、少々生まれ変わっておりました」
[p]
[cm]
ぼくは本質を答えた。
[p]
[voice storage="data11/ボイス/v_yuu0136.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ようこそボーヌへ、お兄様。このたびの御用向きは、お仕事ですか、観光ですか」
[p]
[cm]
[voice storage="data1/ボイス/v_aeo0021.ogg"]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「母上から貴様を奪いに来た」
[p]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_03.png"]
[voice storage="data11/ボイス/v_yuu0137.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「……は？」
[p]
[cm]
[voice storage="data1/ボイス/v_aeo0022.ogg"]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「ただちに旅支度をしろ、雌犬の子。この大蔵衣遠が、貴様の才能を試してやる。目指す地は……我らが祖国、日本！」
[p]
[cm]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[voice storage="data11/ボイス/v_yuu0138.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「に、日本……？　ぼくが……？　えっ……？」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0139.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「え？　ええっ！　えええええっ！？」
[p]
[cm]
[cm]
[font size="30:30"]
[voice storage="data11/ボイス/v_yuu0140.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ええええええええええええぇぇぇ──っ！？」
[p]
[cm]
[font size="36:36"]
[msgshow]
[fx kind="effect" motion="サイン振動" shake="1" shake="1"]
ぼくの──
[p]
[cm]
[stopbgm]
──僕の新しい人生が、オーバーリアクション気味に始まった。
[p]
[cm]
暗転。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=false]
[fx kind="effect" file="none"]
[layopt layer=2 page=fore visible=false]
[stopse channel="1"]
友よ、拍手を。悲劇は終わった。
[p]
[cm]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=13 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C02_01A.ks" target="*MAIN"]
