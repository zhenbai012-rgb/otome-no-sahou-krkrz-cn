; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"僕たちの桜屋敷\"|\"１１月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L11_02G.ks" target="*MAIN"]
[endif]
[endif]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg26g.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
僕の目指すものはルナ様のドレス。本来はショーに使う予定のなかった個人的なプレゼント。時間としては相当厳しい。今まで作ってきた衣装は、八人掛かりで一ヵ月半。メインで作業していたのは五人で、今回は途中まで進んでいることを考慮にいれても、残り時間が一ヵ月なのはキツい。でも一日中、時間はあるわけだし……とにかくやるしかない。生活に必要な時間を除いて、他の一切を製作に注ぎこむとしても。できれば誰か一人でも協力してくれると嬉しい……けど、ひとが僕の部屋へ出入りすれば目立つし、難しいかもしれない。事前に連絡もしておきたいけど、今もこうして兄の監視が付いていて、外へ出ても電話ができない（さっき電話ボックスへ入ろうとしたら制止された）。りそなの携帯は取りあげられたらしいし、パソコンもメールを全てチェックすると言われている。僕は桜屋敷を直接訪れるしか手がなかった。どのみち鞄は手に入れなくちゃいけないんだ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg01l.png"]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
桜屋敷に……えっ。インターホンの前に北斗さんが立っていた。普段の空気とは違う印象、だけど……。まだ門の前に着くまでは、屋敷の屋根を見て胸に込みあげるものがあった。今朝は同じ建物の中で普段通りの……幸せな毎日を送っていた時間を思いだすと涙が出そうだった。そんな郷愁にも似た感情で頭を埋めつくしていたところに、予想外の光景と出会ったから、僕は多少なりとも面を食らった気持ちになった。
[p]
[voice storage="data1/ボイス/v_hok3019.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……来たな」
[p]
[voice storage="data14/ボイス/v_yuu0457.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「北斗さん……どうしてここに――」
[p]
[layopt layer=7 page=fore visible=false]
[fx kind="effect" motion="フラッシュ点滅2"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[playse storage="data5/効果音/se006.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu0458.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「――ぶッ！？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se018.ogg" channel="1"]
有無を言わさぬままの鳩尾への一撃。その余りの衝撃に、膝の力が抜けて膝をついてしまった。
[p]
[voice storage="data14/ボイス/v_yuu0459.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「かはっ……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
無防備な状態での急所への攻撃はよく効いた。気を失いそうになったけど、ここで倒れたら終わりだという気持ちが意識を繋いだ。声を、出さないと……。
[p]
[voice storage="data14/ボイス/v_yuu0460.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「北斗さん、これは……？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playbgm storage="data1/音楽/bgm31.ogg"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_hok3020.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「貴様を待っていた。今を逃せば、二度と会うことはないかもしれないからな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data1/ボイス/v_hok3021.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「よくも瑞穂お嬢様を騙してくれたな……私は嘘が嫌いだが、今回貴様のしたことは、好き嫌いの問題じゃあない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data1/ボイス/v_hok3022.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「私の誇りがかかった問題だ。よくも私の愛するひとを傷付けてくれたな」それは……。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=11 page=fore storage="data2/画像/bg/bg15a.png"]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_06.png"]
瑞穂様が僕の性別を知って……気を失ってしまったことだろうか。いや、それだけに収まる話じゃないのかもしれない。今までの楽しかった全てが不実の下に行われていたことだと知って、とても僕を許すことなど出来なかったのかもしれない。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=11 page=fore visible=false]
そうか……僕は、自分とルナ様のことばかり考えていたけど……傷付いたひともいるという現実を忘れていた……。
[p]
[voice storage="data14/ボイス/v_yuu0461.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「申し訳、ありません……けふっ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[voice storage="data1/ボイス/v_hok3023.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「謝って済むかああっ！」
[p]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data14/ボイス/v_yuu0462.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ごふっ！」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se006.ogg" channel="1"]
今度は爪先が腹部へ刺さった。もはや体重を支えることができず、僕は地面へうつ伏せになった。
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se018.ogg" channel="1"]
僕を監視に来た兄さまの使いは黙って見ている。この状況になれば手を出すなと言いつけられていたんだろうか。
[p]
[voice storage="data1/ボイス/v_hok3024.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「立て、この卑怯者！　戦いもせずに負けを認めるつもりか！」
[p]
[voice storage="data14/ボイス/v_yuu0463.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ごめ、んなさい……許して、ください……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data1/ボイス/v_hok3025.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「許せるか！　たとえ他の全員が許したとしても、お嬢様を悲しませた貴様を私だけは許さん！」
[p]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se008.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu0464.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「すみま、せん……すべて、僕の勝手です……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data1/ボイス/v_hok3026.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「相手に許しを乞うだけか！？　貴様に正義はないのか！」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se006.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu0465.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「正義……僕の、正義は……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
ない。如何なる事情があっても、自分の都合で彼女たちに不誠実を働いたことだけは、正義の証明のしようがない。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_bl.png"]
謝るしかない。だけど瑞穂様に会いたいと言っても、北斗さんは許してくれないだろう。こうして何度でも打ちのめされるだけだ。もしこの問題を解決してくれるものがあるとすれば、膨大な時間……だけど今は時間がない。ここで諦めるわけにもいかない。
[p]
[voice storage="data14/ボイス/v_yuu0466.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「正義は……いま許しを乞える理由があるとすれば……」
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data1/ボイス/v_hok3027.ogg"]
[font color="#99ccff"]杉村北斗[/font][r]「聞こえない！　言いたいことがあるなら顔を上げろ！」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se008.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu0467.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「僕の、正義はっ……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[stopbgm]
[voice storage="data14/ボイス/v_yuu0468.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「僕の正義は……過去にはありません！」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_hok3028.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「なに？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
顔を上げた。殴られて、痛くて、考えなんてまとまらないけど、せめて何かを言わなくちゃいけないのなら、思いつくままに告白するしかない。たとえそれで相手をより怒らせるとしても、黙っていたら何も進まない。
[p]
[voice storage="data14/ボイス/v_yuu0469.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「服を作ります！」
[p]
[font size="29:29"]
[playbgm storage="data1/音楽/bgm33.ogg"]
[voice storage="data1/ボイス/v_hok3029.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「なにっ……」
[p]
[font size="24:24"]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[cm]
ここが告白できるギリギリだった。監視が付いている以上、ショーのことは言えない。だけど北斗さんに納得してもらうには本音しかない。
[p]
[stopse channel="1"]
[voice storage="data14/ボイス/v_yuu0470.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「それしかできないので、服を作ります！　皆の笑顔を取りもどせるような……これが作りたかったんだと、僕たち全員が一目でわかる服を作ります」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data14/ボイス/v_yuu0471.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「今までの楽しかった日を思いだせるような服を作ります」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_hok3030.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「それがどうして正義になる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data14/ボイス/v_yuu0472.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「それしか瑞穂お嬢様や、他のみんなの笑顔を取りもどす方法が思いつかないからです」
[p]
[voice storage="data14/ボイス/v_yuu0473.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「今朝までのことは、何度考えても言い訳できません。だから何度でも謝ります。でも今は、みんなをもう一度笑わせるためのきっかけを作りたいんです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「…………」
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se006.ogg" channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30g.png"]
ごつん、と爪先が脇に当たった。そして僕は仰向けにひっくり返された。
[p]
[stopbgm]
[voice storage="data1/ボイス/v_hok3031.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「全てあなたの勝手な言い分ですね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[stopse channel="1"]
[voice storage="data14/ボイス/v_yuu0474.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「はい……その通りだと思います」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
僕の言葉が通る道理がないんだ。謝って、謝って、許しを乞う。それ以外にできることが思いうかばない。
[p]
[playbgm storage="data1/音楽/bgm32.ogg"]
だけど彼女が許してくれるきっかけがあるとすれば、ルナ様の力添えがないと無理だ。彼女が笑ってくれれば、瑞穂様だってくすりとしてくれるかもしれない。今は僕のことをどう思っているかわからない他のひとたち……湊やユルシュール様にも言えることだ。僕はルナ様の力を借りないと、友情を回復することもできない。だからルナ様ともう一度会うための服を作りたい……。でもそれらを望むのは僕の勝手だ。瑞穂様は僕と仲直りしたいわけじゃない。ルナ様も僕に服を作って欲しいだなんて言ってない。全て僕が今朝までの日々を取りもどしたいと願っているからだ。
[p]
[voice storage="data1/ボイス/v_hok3032.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……痛いですか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data14/ボイス/v_yuu0475.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「はい……痛いです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
本音を言えば、今にも意識が飛びそうだ。頭が揺れて、胃の中のものを全て吐きだしそうだ。
[p]
[voice storage="data1/ボイス/v_hok3033.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「瑞穂様はもっと深く傷付いたと思います」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_06.png"]
[voice storage="data14/ボイス/v_yuu0476.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「はい……申し訳ありません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_hok3034.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「謝って許される問題ではありません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data14/ボイス/v_yuu0477.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_hok3035.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「が、問題をどうにかしたいという意思がお嬢様にはあります」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_06.png"]
[voice storage="data14/ボイス/v_yuu0478.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「え？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_hok3036.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「先ほど心を癒そうとお嬢様に話しかけたところ、またあなたに会いたいと仰るのです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data14/ボイス/v_yuu0479.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「え……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
瑞穂様が？　それはとても嬉しいけど……でも。
[p]
[voice storage="data1/ボイス/v_hok3037.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「いえ、あなたを許すと仰られたわけではありません。嫌いにもなったし、しばらくは顔が見られそうもないと仰られました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data1/ボイス/v_hok3038.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ですが気絶している間に見た夢は、あなたを交えて、桜屋敷の全員でお茶を囲んでいる風景だったそうです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_08.png"]
[voice storage="data1/ボイス/v_hok3039.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「矛盾していますが、瑞穂お嬢様はあなたが許せないのと同時に、昨日までの日々をまた送りたいと願っているのです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data14/ボイス/v_yuu0480.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「それは……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
なんてありがたい想いだろう。瑞穂様も僕と同じように、今朝までの時間を掛け替えのないものと思ってくれていた。僕が男だったことは、思い出の強さの分だけ彼女を傷付けたけど、その反面、取りもどしたいと願う未練として可能性を残してくれた。お礼を言いたい。でもいまそれを口にしたら、北斗さんから叩かれてしまいそうだ。
[p]
[voice storage="data1/ボイス/v_hok3040.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「一番の解決策は、あなたが性転換手術を受けることなのですが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data14/ボイス/v_yuu0481.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ひっ」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
北斗さんの声が冗談を言う口調ではなかったから寒気が走った。
[p]
[voice storage="data1/ボイス/v_hok3041.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「まあ性転換は次善策としましょう。あなたは一度倒れても顔を上げました。戦士の誇りを見せたとかろうじて認めます」正義を聞かれて叫んだことか……言ってる内容はともかく、出せるだけの大声を出した甲斐はあったみたいだ。
[p]
[voice storage="data1/ボイス/v_hok3042.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「あなたに正義があると言うなら、それをやってみればいいでしょう」
[p]
[voice storage="data1/ボイス/v_hok3044.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ですが、もし、お嬢様をより傷付けるのであれば……こんなものでは済まないと思ってください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data14/ボイス/v_yuu0482.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg01l.png"]
[playse storage="data5/効果音/se237.ogg" channel="1"]
僕が痛む体を押さえてなんとか頷くと、北斗さんは門を開いて屋敷の敷地内へ足を踏みいれた。
[p]
[voice storage="data1/ボイス/v_hok3045.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「わかっているとは思いますが、私は君を許していない。体が痛むとは思いますが手助けはしません。後は一人でなんとかしてください」
[p]
[voice storage="data14/ボイス/v_yuu0483.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「はい……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[layopt layer=1 page=fore visible=false]
言葉通り、北斗さんは僕を寝転がらせたままにして、門を閉じて行ってしまった。
[p]
[playse storage="data5/効果音/se238.ogg" channel="1"]
北斗さんが怒るのは当然だ。だから僕を見捨てていっても、厳しいどころか当然……なんだけど、彼女は最後まで顔だけは攻撃しなかった。それが情によるものだったらとても嬉しい。入学する前の三月から数えて、九ヵ月間も一つ屋根の下で毎日合わせていた相手の顔は攻撃できなかった……なんてのは図々しいか。でも困ったなあ。監視のひとは鞄を持ってくれたりはしないだろうし、インターホンを押すこともできない。このままじゃ警察のご厄介になるかもしれない。体が、動かない……このままじゃ、鞄を持って帰る力なんてとても……。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_y123024.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「朝日！？」
[p]
[voice storage="data14/ボイス/v_yuu0484.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「えっ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
上から降ってきた声に思考を中断された。出所へ視線を向けてみれば、メイドの先輩だった二人が驚いた表情で僕の顔を覗きこんでいる。
[p]
[voice storage="data1/ボイス/v_y123025.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「髪は短いけど、朝日……だよね？　どうしたの？　なんでこんなところで倒れてるの！？」
[p]
[voice storage="data1/ボイス/v_y133016.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「お腹押さえて痛いの？　い、いま、救急箱持ってきてあげるからね、手当てしなくちゃ！」北斗さんが呼んでくれた……？　だけど彼女たちは、僕の性別と、今日なにが起こったのかを知って声を掛けてくれているんだろうか。何も知らずにいたとして、胸もない今の僕を見れば明らかに普段とは違うことがわかるはずだ。それを知って、どう思うのか……そしてどういう扱いに変わってしまうのかが怖い。
[p]
[voice storage="data1/ボイス/v_yat3173.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「待ちなさい！」
[p]
[layopt layer=3 page=fore visible=false]
[voice storage="data1/ボイス/v_y123026.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「あ、八千代さん……」だけど僕のもとへ辿りつく前に、門を開けようとした二人はメイド長に止められた。
[p]
[voice storage="data1/ボイス/v_yat3174.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「先ほど話した通り、そこで寝ている方はもう当家のメイドではありません。敷地内へ入れることは許しません」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
あ……そんな通達がされていたんだ。
[p]
[voice storage="data1/ボイス/v_yat3175.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「鞄を取りに来ると連絡は受けています。いま部屋へ取りに向かわせてますから、それを渡したら帰ってもらいます」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
今さらながらに、僕はもうこの家の人間じゃないんだという実感が湧いてきた。小倉さんじゃなくて大蔵さん。使用人じゃなくてお客様。本来の立ち位置だ。そのことをこれほど残念に感じるとは思わなかった。心まで使用人になりきってしまうことを嫌った時期もあった。だけど今は一番下っ端のままでいいからこの屋敷の中へ入りたい。でもその時間は永遠になくしてしまった。たとえこの先、僕がこの屋敷へ戻れる日が来たとしても「朝日」として先輩たちに接することは二度とない。事実を知れば彼女たちも僕のことを厭うだろう。男が女性の中にひとり混じって平然としていたんだ。快く思うはずがない。
[p]
[voice storage="data14/ボイス/v_yuu0485.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ごめんなさい……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
呟くことしかできなかったから、僕の謝罪は大音量で喋る二人の先輩の声に遮られてその耳に届かなかっただろう。
[p]
[voice storage="data1/ボイス/v_y123027.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「なんでですか！　手当てくらい、いいじゃないですか！」
[p]
[voice storage="data1/ボイス/v_y133017.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「怪我してるんですよ？　そんなの赤の他人でもほっとかないじゃないですか！」
[p]
[voice storage="data1/ボイス/v_yat3176.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「いけません。お嬢様が部屋へ閉じこもっているのは誰のせいだと思っているんですか。お客様の中に深く傷付いている方がいます」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
ルナ様は、部屋の中にいるんだ……しかも閉じこもりきり。全て僕のせいで……それじゃあ八千代さんが怒るのも無理はない……。
[p]
[voice storage="data1/ボイス/v_y123028.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「大体、私たちの中で一番朝日を大切にしてたのは八千代さんですよ？」
[p]
[voice storage="data1/ボイス/v_y133018.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「そうですよ！　実家の妹と、ルナ様と、新しい妹ができた、っていつも喜んでたのに」えっ。
[p]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
八千代さんが？　僕のことを……。
[p]
[voice storage="data1/ボイス/v_y123029.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「自分の後継者ができたって嬉しそうに言ってたじゃないですか」
[p]
[voice storage="data1/ボイス/v_y133019.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「そりゃ朝日が男だってのは私たちも驚いたけど……」解雇ってことだけじゃなく……性別も男だってことを全員が知ってる？
[p]
[stopse channel="1"]
なのに怒ってない？　気色悪いとも思わずに、庇って、手当てまでしてくれようとしてる？
[p]
[voice storage="data1/ボイス/v_y133020.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「男だって聞いて驚いたけど……でも、それとこれとは別ですよ！　朝日が今までしてきたことを思いだして、それでも手当てしちゃいけないんですか」
[p]
[voice storage="data1/ボイス/v_y123030.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「こんないい子ほかにいませんよ！　いっつも笑って、嫌な顔ひとつせずに毎日毎日雑用やって、学校だって忙しいのに……朝日が大蔵さんだったからって何か問題ありますか？」
[p]
[voice storage="data1/ボイス/v_y133021.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「お嬢様がよく喋るようになって、みんなの前に顔を出すようになって、屋敷の中が明るくなったのだって、朝日が来てからじゃないですか！」
[p]
[voice storage="data1/ボイス/v_y123031.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「朝日をやめさせないでくださいよ！　せめてこんなすぐの解雇は考えなおしてください！」
[p]
[voice storage="data1/ボイス/v_y133022.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「休憩のときに話しました。私たち、朝日にいてほしいと思ってます！　全員ですよ！？」
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_bl.png"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
顔を手で覆った。鼻を啜ると打撃を受けた脇腹が痛い。それでも涙が止まらない。何度も顎をしゃくりあげた。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
僕はこの桜屋敷へ来てよかった。
[p]
[image layer=11 page=fore storage="data2/画像/bg/bg03a.png"]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[stopse channel="1"]
これほど多くのひとに歓迎されたことなんてなかった。ここで僕がやってきた全てのことが報われたんだ。
[p]
[image layer=11 page=fore storage="data2/画像/bg/bg06a.png"]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
こんなに美しい屋敷が他にあるだろうか。花が咲いた春は目を見張った。夏の青さも快かった。今はとうとう葉が散ったというのに、それでもこの場所から見上げるこの屋敷は美しい。
[p]
[image layer=11 page=fore storage="data2/画像/bg/bg02a.png"]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_y123032.ogg"]
[font color="#99ccff"]メイドＡ[/font][r]「八千代さん！？」
[p]
[layopt layer=11 page=fore visible=false]
[voice storage="data1/ボイス/v_y133023.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「八千代さん、救急箱だけでも……八千代さん？」
[p]
[voice storage="data1/ボイス/v_yat3177.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……あなたたちは」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_y123033.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「え？　なんですか？」
[p]
[voice storage="data1/ボイス/v_yat3178.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「あなたたちは、私が納得しているとでも思っているんですか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_yat3179.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「あなたたちよりも、私の方が小倉さんと付き合ってきた時間は長いんです。それなのに、悔しくないとでも思ってるんですか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_yat3180.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「私が、どんな気持ちでお嬢様を任せたと思ってるんですか！？　小倉さんを一番大切に思ってるのなんて私に決まってるじゃないですか！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
八千代さんまで……。充分です。最初は雇うのに反対だと言っていた八千代さんに、そう言ってもらえただけで。
[p]
[voice storage="data1/ボイス/v_yat3181.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「だけどお嬢様を守るためには仕方ないんです、あなたたちもこらえなさい！」そう。もし屋敷内へ入って、ルナ様と鉢合わせたりすれば、監視のひとになんて言われるか……兄は退学にするとまで言ったんだ。
[p]
[layopt layer=3 page=fore visible=false]
みんなに迷惑を掛けないためにも、一度引きあげるべきなんだろうか……鞄だけは手に入れたかったけど……。
[p]
[voice storage="data1/ボイス/v_sbj3035.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「探し物はこれ？」
[p]
[layopt layer=4 page=fore visible=false]
[stopbgm]
[voice storage="data14/ボイス/v_yuu0486.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「えっ……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[position layer=12 page=fore left=0 top=640]
[image layer=12 page=fore storage="data9/画像/cutin/cut026.png"]
[playse storage="data5/効果音/se071.ogg" channel="2"]
[layopt layer=12 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
[stopse channel="2"]
[voice storage="data14/ボイス/v_yuu0487.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「わっ！」
[p]
[layopt layer=12 page=fore visible=false]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
動けない僕の頭上数センチの場所へ、投げつけたらひとを殺せそうなサイズの鞄が降ってきた。
[p]
[layopt layer=12 page=fore visible=false]
作りかけの衣装が入った、僕の鞄だ。
[p]
[layopt layer=12 page=fore visible=false]
[stopse channel="1"]
[layopt layer=12 page=fore visible=false]
[position layer=4 page=fore left=$c_left top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[position layer=5 page=fore left=$c_right top=0]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data1/ボイス/v_nan3019.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「持ってけ……」
[p]
[voice storage="data14/ボイス/v_yuu0488.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「名波さん、サーシャさん……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_sbj3036.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ここのおうちの方の替わりに、鞄を持ってきてあげたよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data1/ボイス/v_sbj3037.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「桜小路家のメイドが身動き取れない以上、他所者の僕たちがなんとかするしかないよねえ？　うちとこのお嬢様は、彼の味方をしても退学にされるだけの美由がないしね」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[voice storage="data1/ボイス/v_nan3020.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ようやく会えた大蔵遊星……滅すべき七愛の怨敵……必滅、滅殺、ああ殺してえ、こいつマジ殺してえ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_08.png"]
[voice storage="data1/ボイス/v_sbj3038.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「えええーと、殺しちゃ駄目だよ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_17.png"]
[voice storage="data1/ボイス/v_nan3021a.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「うるせえ馬鹿、こいつを殺すことだけを願いながら七愛はここ数年生きてきたんだよ。地面に寝転がりやがって最高のチャンスじゃねえか。チャンス！　チャンス！　いま殺害チャンス！」
[p]
[cm]
もはや小声じゃなかった。よほど僕が憎いのか、音量マックスで名波さんがはしゃぐ。
[p]
[voice storage="data1/ボイス/v_sbj3039.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「はいそこまで。君のお嬢様もきっと窓から見てるよ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[voice storage="data1/ボイス/v_nan3022.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……ちっ。お嬢様に手助けを頼まれてなければ、遠慮無く頭の上へ鞄を落としたのに……」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_sbj3040.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ま、ぞろぞろ連れだっていくのもそっちに迷惑が掛かりそうだし、私が担いでいっちゃおうかな」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg30g.png"]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se017.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu0489.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「え……わっ！」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_sbj3041.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「そこのストーカーのお兄さん。彼は歩けないんだから、今の住処まで連れてってあげるくらいはいいよねえ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
サーシャさんは監視役に一言注意してから僕を担ぐと、片手に鞄を持って歩きはじめた。その光景を三人のメイドと名波さんが見守っている。
[p]
[fx kind="effect" motion="振動継続" value1="0" value2="20" value3="40" shake="1" shake="1"]
[playse storage="data5/効果音/se705a.ogg" channel="2"]
[playse storage="data5/効果音/se017.ogg" channel="1" loop="true"]
大っぴらに僕の味方ができない八千代さんだったけど、その力強い瞳はまっすぐに僕の目と繋がっていた。
[p]
[fx kind="effect" motion="def"]
[voice storage="data1/ボイス/v_y123034.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「朝日！　また一緒に働けるのを待ってるからね！」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_y133024.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「負けないでね！　それとお嬢様のこと見捨てないで！」
[p]
[stopse channel="2"]
遠ざかっていく桜屋敷。またここへ帰ってきたい。いや、きっと帰ってくる。
[p]
[voice storage="data1/ボイス/v_sbj3042.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「どん底は味わったかい？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[voice storage="data14/ボイス/v_yuu0490.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「え？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_sbj3043.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「打ちのめされて、誰一人味方がいなくて辛かっただろう？　痛くて寂しかっただろう？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[voice storage="data14/ボイス/v_yuu0491.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「はい……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_sbj3044.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「それじゃあここからは上がっていくだけじゃない。さあ美返しの始まりだ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
そうだ。光が見えてきた。名波さんとサーシャさんがいるってことは、湊やユルシュール様は僕を見捨てないでいてくれてるってことだ。いや、サーシャさん風に言うなら美捨てないか。頼もしい美カタたち。
[p]
[voice storage="data1/ボイス/v_sbj3045.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「歩きながら話そうか。美しい声でね」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
監視役のひとは必死に付いてきたけど、サーシャさんは長い足を大股に開いて歩く。いつも僅かな距離が開いた。それも都会の雑踏の中じゃ、僕たちが小声で話せば会話なんて聞こえない。ここが勝負だ。気を引きしめて伝言を頼もう。
[p]
[cm]
[stopbgm]
[layopt layer=13 page=fore visible=false]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[layopt layer=13 page=fore visible=false]
[cm]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[camera clear="def"]
[facehide]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef01" clear="def"]
[fx kind="ef02" clear="def"]
[fx kind="effect" clear="def"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[layopt layer=8 page=fore visible=false]
[layopt layer=9 page=fore visible=false]
[layopt layer=10 page=fore visible=false]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/L11_02G.ks" target="*MAIN"]
