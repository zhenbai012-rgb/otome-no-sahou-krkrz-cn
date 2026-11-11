; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"太陽は罪な奴\"|\"９月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L09_02A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="bg/月切り替わり画面_09月"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[playse storage="data5/効果音/se768.ogg" channel="1"]
あ……。しまった、朝だ……今日から学校なのに……。
[p]
[playbgm storage="data1/音楽/bgm10.ogg"]
完撤しちゃった……。今日から学校が始まる。ということは夏休みとは違い、当然授業中は衣装製作ができなくなる。だから夏休み最後の日に少しでも進めておこうと思っていた。それが、あと一時間、あと一時間で進めていく内に、気付けば取りかえしのつかない時間にまで達していた。とうとう太陽が……朝日は輝いてるのに、僕という名の朝日は沈みそうだよ……。
[p]
[stopse channel="1"]
そんな駄ギャグを考えてしまう程度には、頭が疲れきっていた。とりあえず顔を洗って……でもこのままだと、くたびれた顔を晒すことに……？　少し、多めにファンデでも塗ろうかな……。メイクの技術はアイリーン先生から学んで身に付けてる。冷たい水で身を引きしめ、新学期早々気を緩めないよう、ルナ様を起こしに彼女の部屋へ向かった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg31a.png"]
[position layer=1 page=fore left=140 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[position layer=2 page=fore left=1140 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[position layer=3 page=fore left=465 top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_00.png"]
[position layer=4 page=fore left=815 top=0]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_00.png"]
[voice storage="data1/ボイス/v_lun3535.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「こうして制服で食事をするのも４０日ぶりか」
[p]
[cm]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_min3194.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「制服はいいね！　なんかこう、心も身体も引きしまるね！」
[p]
[voice storage="data1/ボイス/v_ufj3256.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「夏の間に痩せたみたいで困りますわ。また胸がしぼんでしまいますわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_03.png"]
[voice storage="data1/ボイス/v_miz3200.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お肉を食べればいいのに」
[p]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_01.png"]
[cm]
[layopt layer=0 page=back visible=false]
う……。
[p]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=0 page=back visible=false]
お嬢様方が会話されているのに、話の流れが全く追えない……その瞬間でしか記憶力が働かない……。
[p]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
いま何か質問されたら、受けこたえができそうにない……ルナ様付きのメイドとして、ぼーっとしていたなんてことになったら恥ずかしい。ルナ様に恥をかかせるわけには……でも、頭が働かない。どうしよう……。
[p]
[voice storage="data1/ボイス/v_min3195.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ね？　朝日もそう思うよね？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_03.png"]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_01.png"]
[voice storage="data11/ボイス/v_asa2637.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[layopt layer=7 page=fore visible=false]
しまった、いま完全に意識がトンでた……質問の内容どころか、話の主題がなにかすらわからない……。
[p]
[voice storage="data1/ボイス/v_sbj3015.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「朝日さんは海外育ちだから、朝食はパンの方が好みなんじゃないかな」
[p]
[layopt layer=5 page=fore visible=false]
[voice storage="data11/ボイス/v_asa2638.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_sbj3016.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あれ、ごはん食が好きだった？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2639.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ええと、どちらも好きですけど、最近はごはん食が好きです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min3196.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほらやっぱごはんだよ。日本人の心に訴えかけてくるなにかがあるから」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_miz3201.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい。私もごはん食でないと、特に朝は落ちつかなくて」
[p]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_01.png"]
[voice storage="data1/ボイス/v_ufj3257.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「チーズのない食事なんて日本へ来るまで想像できませんでしたわ……そうですわ、ごはんにチーズをのせて、醤油をかけてみたらどうですの？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_03.png"]
[voice storage="data1/ボイス/v_miz3202.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ありえません……」
[p]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_01.png"]
[voice storage="data1/ボイス/v_ufj3258.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ではチーズと海苔を重ねて、納豆をくるんで……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_03.png"]
どんな流れでこんな話になったのかはわからないけど……サーシャさんがフォローを入れてくれたお陰で助かった……。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
食事の終わり際、お嬢様方が部屋へ戻る間に、サーシャさんを捕まえてお礼を言うことにした。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg31a.png"]
[voice storage="data11/ボイス/v_asa2640.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「サーシャさん、さっきはすみません……助かりました。朝から頭がぼーっとしていて……」
[p]
[layopt layer=5 page=fore visible=false]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_sbj3017.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ん？　なんの話？」
[p]
[voice storage="data11/ボイス/v_asa2641.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私が答えに困っていたら、質問の内容を教えてくれたので……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_sbj3018.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「話の流れで普通に聞いてみただけだけど？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
サーシャさんとぼけてくれてる……なんて優しいんだろう。ありがとうございます……。
[p]
[position layer=6 page=fore left=$c_left top=0]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data1/ボイス/v_hok3012.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「それはそれとして、頭がぼーっとしてるのは何故ですか？　見たところ顔色も悪いようですね」
[p]
[cm]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data1/ボイス/v_sbj3019.ogg"]
[font color="#99ccff"]サーシャ[/font][r]「衣装製作に焦るあまり寝てない、とか？」
[p]
[position layer=5 page=fore left=890 top=0]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2642.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……お恥ずかしい話ですが、一睡もしてません……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
僕の健康状態を聞いた二人は、目に心配そうな色を浮かべつつ、厳しさの表れた顔を向けてきた。
[p]
[voice storage="data1/ボイス/v_hok3013.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「他家の方に仕事の在り方を説くのも失礼かと思いますが、この道の先達としてのアドバイスです。いくら主人のためとはいえ、普段の生活を疎かにするのはいかがなものかと」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data11/ボイス/v_asa2643.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……ごもっともです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok3014.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「しかも今日は新学期初日ですよ。もっと体調に気を配るべきでしたね。同情はしますが、助けられません。今日一日をどう過ごすかは、小倉さんがよく考えて決めることです」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data1/ボイス/v_sbj3020.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ま、使用人生活を長く続ければ、誰でもこういう無理をしなくちゃいけない場面があるけどね。ルナ様に休みを乞うのも大切だよ？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2644.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、よく考えて……決めたいと思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
でもよく考えてみようとしても、僕はいま思考力が低下してるんだった。少しずつルナ様と良い関係を築けてきているのに……新学期初日から主人を一人にしてしまうのは……僅かながらでも得た信頼をなくすことになるんじゃ……？そう思うと、無理をしてでも学校へ行かなくてはいけない気がする……若いんだから、一日くらい大丈夫だ……。
[p]
[layopt layer=5 page=fore visible=false]
[voice storage="data1/ボイス/v_nan3012.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「無理をして、道端で倒れてしまうといい……そしてそのまま朽ちていくといい。誰にも助けてもらえず『薄情者！』と叫んで地べたに寝転がっているといい……」
[p]
[font size="24:2"]
というか僕が道端で寝てたら……名波さんが車道へ捨ててしまいそうですね……でもお陰で、少しだけ目が覚めました、ありがとうございます……。
[p]
[font size="24:24"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[voice storage="data1/ボイス/v_lun3536.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「それじゃ朝日、また後で。と言ってもほんの５分だが」
[p]
[voice storage="data11/ボイス/v_asa2645.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。教室でお会いできるのを楽しみにしています」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3537.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大げさだな……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[layopt layer=1 page=fore visible=false]
メイクをし直す必要はあったけど、顔を洗ったら、かなり目が覚めた。これでしばらくは意識をはっきりさせられる。
[p]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
最近は、ルナ様、ユルシュール様は車で、湊と瑞穂様は徒歩でというのが登校の常になっていた。
[p]
特に湊がいるのは心強い。彼女の明るさは、きっと学校へ着くまでに元気を分けてくれるはずだ。
[p]
[cm]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_min3197.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「よっし！　それじゃ私たちも学校へ行こう！」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg01a.png"]
[stopbgm]
あつっ！
[p]
[cm]
[font size="29:29"]
[fx kind="effect" motion="フラッシュ"]
[playse storage="data5/効果音/se814.ogg" channel="1"]
九月だからと思って油断してた……しまった、今はまだ残暑厳しい太陽光がギラギラ眩しい季節……うう、太陽は罪なやつ……。
[p]
[font size="24:24"]
さっきルナ様に、教室で会えるのを楽しみにしていますと言ったけど……あながち間違ってないかもだ……無事に辿りつけると、いいなあ……。
[p]
[stopbgm]
[voice storage="data1/ボイス/v_miz3203.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日？　元気がないみたいだけど、もしかして体調が悪い？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_01.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_nan3013.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あの日ですからご心配なく」
[p]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2646.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、問題ありません……あまりの暑さに、少し目眩を覚えただけで……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
登校するからには自分の身体に責任を持たないと……だけど名波さんにツッコミを入れる元気すらないのは、我ながら少し心配かも……。
[p]
[voice storage="data1/ボイス/v_min3198.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、朝日のあの日ってどの日？　もしかして、瑞穂の言ってた通り体調悪いの？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data11/ボイス/v_asa2647.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「多少寝不足なだけで……授業が始まれば集中します。大丈夫です」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3204.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「えっと、無理は駄目だよ？」
[p]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_01.png"]
[voice storage="data11/ボイス/v_asa2648.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。自分の健康の管理はいたします。もう教室にルナ様も着いているはずですし、急ぎましょう」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
学校に着いて、一時間目で様子を見よう。もしどうしても駄目そうなら、今日は本当にギブアップした方がいいのかもしれない……。そんな弱音が頭をよぎる程度に、太陽光は僕の体力を奪っていった。瑞穂様に腕を抱かれているはずが、軽く寄りかかるほど足がふらつき始めた。
[p]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_01.png"]
[voice storage="data1/ボイス/v_miz3205.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日が私に寄りかかってる……嬉しい。支えてあげるね。なんだかとっても親友みたい」
[p]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_01.png"]
瑞穂様は嬉しそうだけど……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[position layer=6 page=fore left=$center top=0]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[stopbgm]
[voice storage="data1/ボイス/v_yat3052.ogg"]
[font color="#99ccff"]山吹八千代[/font][r]「新学期は色々なイベントが続きます。メインは十二月のファッションショー。これは来年以降のクラス替えにも関わるので、充分に準備をして臨んでください」
[p]
[playbgm storage="data1/音楽/bgm50.ogg"]
[voice storage="data1/ボイス/v_yat3053.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「他にも歌舞伎鑑賞やアパレル企業の見学などもありますが、まずは再来週の文化祭です」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_yat3054.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ただ、今年は初年度ということもあり、展示できるような成果物はありません。また、皆さんの作品はショーで披露することになりますから、文化祭は本当にお祭りと考えていただいた方が良いですね」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_y043002.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「せんせー！　文化祭には、他校の男子を招待しても良いって本当ですかー？」
[p]
[voice storage="data1/ボイス/v_yat3055.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「その言い方は語弊があります。招待するのは、あくまで生徒関係者と当校で認めたファッション業界の関係者のみです。風紀を乱す行為は許しません」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_y013002.ogg"]
[cm]
[font color="#99ccff"]女生徒Ａ[/font][r]「とは言ってもねえ？」
[p]
[voice storage="data1/ボイス/v_y023002.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｂ[/font][r]「ルナ様のご家族や、名のある男性方がいらっしゃるのかと思うと、ねえ？」
[p]
[layopt layer=6 page=fore visible=false]
なんだか教室が色めきたっている……。でも僕は、背筋をまっすぐ伸ばすのに意識を向けることで精一杯だった。
[p]
[cm]
[layopt layer=0 page=back visible=false]
この机に……突っぷしてしまいたい……もう……。
[p]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[voice storage="data1/ボイス/v_lun3538.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「服飾のイベントが行われない服飾学校の文化祭になんの意味があるんだ。くだらない」
[p]
[voice storage="data1/ボイス/v_min3199.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「絶対言うと思った」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_lun3539.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「こうして声を抑えて話すだけ良心的だと思ってほしい。いくら私でも、同級生たちが楽しみにしているイベントを面と向かって馬鹿にするつもりはない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_ufj3259.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その言い方は、ここにいる私たちは文化祭を楽しみにしていないことが前提ですわね？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data1/ボイス/v_lun3540.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「少なくとも、私と瑞穂は全く期待していない。瑞穂なんて見てみろ、今からブルーになっているじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_miz3206.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「男性が……せっかく空気の良い女学院なのに、どうして男性が……文化祭でも来校禁止にすればいいのに」
[p]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_01.png"]
[voice storage="data1/ボイス/v_min3200.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いやいや私は楽しみだよ？　模擬店とかそういうの好きだからね！　何やるかは知らないけど、なんかもう焼いたり回したり上からソース塗ったり色々するよ？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_01.png"]
[voice storage="data1/ボイス/v_ufj3260.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「言っておきますけど、タコ焼きを作るのでしたら、私は文化祭を休みますわよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[voice storage="data1/ボイス/v_min3201.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「海外の人ってほんとにタコ食べないんだね？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_ufj3261.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「食べる人もいますけど、私は駄目ですわ。でも他のことなら楽しそうですから、積極的に参加させてもらいますわよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"]
[cm]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_min3202.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お、さすがユーシェ！　そだよね、楽しまないとね！」
[p]
[voice storage="data1/ボイス/v_lun3541.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「本当に、楽しみにしているお祭りを邪魔するのは心苦しいんだが、衣装製作にも力を入れてくれよ？　ショーは十二月だが、早くできあがるに越したことはないんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_lun3542.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「強制できることではないが、二人は少し朝日を見習え。昨日だって夜遅くまでミシンを走らせる音が聞こえていたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
え……ミシンの音？突然、意識がクリアになった。頭の中が怖いほど冴えわたる。どうしてルナ様が……そんな遠くまで……彼女の部屋までミシンの音が聞こえるはずはないのに。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=0 page=back visible=false]
[image layer=11 page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=11 page=fore visible=false]
「どうして」と声に出そうとした。けれど、驚いたことで頭におかしな脳汁でも流れこんできたのか、澄んでいたはずの頭はたちまちサイケな色に渦巻いて、最後に視界を強烈なフラッシュが襲った。
[p]
[fx kind="effect" motion="フラッシュ"]
[stopbgm]
[voice storage="data1/ボイス/v_min3203.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うんまあ朝日は頑張ってるね」
[p]
[layopt layer=0 page=back visible=false]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj3262.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でもそれは私たちが怠けているのではなく、朝日が勤勉なのですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data1/ボイス/v_miz3207.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そのせいで今朝まで無理をしていたようですし」
[p]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_01.png"]
[voice storage="data1/ボイス/v_lun3543.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだ。朝日がどれだけ私の衣装に尽くしてくれているか知っているだろう？　その姿を見て健気だと思うなら、私のためではなく、朝日のために――」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
ルナ様が誇らしげに僕の顔を見たところまでが、視界として捉えた最後の記憶だった。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3544.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「――え、今朝まで？」
[p]
[fx kind="effect" motion="フラッシュ点滅2"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[playse storage="data5/効果音/se018.ogg" channel="1"]
視界が遮断された次は触覚だった。体がなにかにぶつかったんだとは思うけど、痛みを全く感じない。
[p]
[voice storage="data1/ボイス/v_lun3545.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日っ！？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
[voice storage="data1/ボイス/v_min3204.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わああああ、ゆっ――朝日いいいぃ！？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz3208.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「人工呼吸しなくちゃ！」
[p]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_01.png"]
[voice storage="data1/ボイス/v_ufj3263.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「余計な真似をしてはいけませんわ！　サーシャ、先生を呼んできなさい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[voice storage="data1/ボイス/v_min3205.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あああああだめだめだめ先生呼んじゃ絶対駄目！　わたっ、私が医務室まで運ぶからいいよ！　私の実家、ほら、運送屋だから運ぶの得意だし！」あ……性別がバレないよう、湊が……僕を、助けてくれてる……。ありが、とう……。だけど聴覚からの情報もそこまでだった。僕の意識は粘り気のある重力に取りつかれ、暗い世界へと落ちていった。
[p]
[stopbgm]
[cm]
[cm]
「あさひ」
[p]
[playbgm storage="data1/音楽/bgm40.ogg"]
はい。「あさひ。ここを見てくれ」はい、ルナ様。レースですか？「皺が寄って上手くいかない」アイロンをしっかりあてて、潰してから縫うんです。ほら綺麗にできました。「朝日」はい。「朝日。また縫い代を開かずに縫ってしまった」はい、ルナ様。私が解きます。その間にルナ様は、袖をしつけで止めておいてください。「朝日」…………。「朝日」ルナ様。私は「朝日」ではありません。「君は朝日だ」ルナ様、申し訳ありません。私は朝日ではないんです。「なにを言っている。君は朝日だ」本当に申し訳ありません。私は……僕は朝日じゃないんです。「君は朝日だ」「もし君が朝日じゃないというなら、今までの君のままでいて欲しい。君が朝日じゃないと名乗っても、私に尽くしてくれる君だけが、私にとっての朝日なんだ」「私には朝日という君が必要なんだ」ルナ様……。ルナ様に許していただけるなら、私は……朝日のまま側にいたいです。「私も側にいて欲しい。君とはもっと色んなことを話したい」「もっと……私のことを知ってほしい」ルナ様……。ルナ様の……お側にいたいです。「いま側にいる」いま側に……？　いえ、もっと近くに……。「これ以上ないほど近くにいる」これ以上？　私にはルナ様が見えませ……。「目を開いたらどうだ？」あ……。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun05a.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[stopbgm]
[voice storage="data11/ボイス/v_asa2649.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[voice storage="data1/ボイス/v_lun3546.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「やっと目を覚ましたか」……あれ？
[p]
[voice storage="data11/ボイス/v_asa2650.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ここは……」
[p]
[playbgm storage="data1/音楽/bgm01.ogg"]
[voice storage="data1/ボイス/v_lun3547.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　大丈夫か？　もしかして、自分が倒れたことを覚えてないのか？」
[p]
[voice storage="data11/ボイス/v_asa2651.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そこまでは覚えています……ただ、そのあとは……そして今の状況も全く……」
[p]
[voice storage="data1/ボイス/v_lun3548.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ここは医務室だ」
[p]
[voice storage="data11/ボイス/v_asa2652.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「医務室？」
[p]
[voice storage="data1/ボイス/v_lun3549.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだ。サーシャが倒れた君をここまで運んだ。ジャンメール家と縁のある医師を呼び、ここで診察をさせた」
[p]
[voice storage="data11/ボイス/v_asa2653.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「サーシャさんが……ここまで」
[p]
[voice storage="data1/ボイス/v_lun3550.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ジャンメール家は医療機器の販売で大きくなった家だからな。ユーシェとサーシャの紹介なら信用できる」
[p]
[voice storage="data1/ボイス/v_lun3551.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「学院付きの医師もいたが、朝日は私の大切なメイドだ。今後、通院する可能性も考えて、こちらで用意した人間を使わせてもらった」
[p]
[voice storage="data11/ボイス/v_asa2654.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですか、サーシャさんがここまで……それと診察……」診察っ！？
[p]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa2655.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「し、診察したというのはいつの話ですか！？　私は、そのっ……」あ、やば。大きな声出したら、頭がふらついた。
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[voice storage="data1/ボイス/v_lun3552.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大丈夫か？　いつの話も何も、君が倒れたのは朝のＨＲの直後だ。私たちは授業があるから教室へ残り、サーシャのみが付き添って、診察にも立ちあった」
[p]
[voice storage="data11/ボイス/v_asa2656.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「サーシャさんはなんと言っていましたか……？」
[p]
[voice storage="data1/ボイス/v_lun3553.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「医師の診断では、寝不足と過労とのことだ。少し寝て休み、今日一日を安静にして栄養のある食事を摂れば、すぐに回復すると言っていたそうだ」
[p]
[voice storage="data11/ボイス/v_asa2657.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……」寝不足に過労。やっぱり夏の完撤はよくなかった。今日は大人しく休んでいよう。
[p]
[voice storage="data11/ボイス/v_asa2658.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ！　いえその、そ、それだけでしょうか？　サーシャさんは他に何も？」
[p]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
思わず頭のてっぺんを確かめた。ウィッグは、ずれてない。奇跡だ……それか、誰かが普段よりさらに強く固定してくれたか。
[p]
[voice storage="data1/ボイス/v_lun3554.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　ああ、それだけだったと思う。何か気になることでもあるのか？　蒙古斑が残っているとか」
[p]
[voice storage="data11/ボイス/v_asa2659.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お見せすることはできませんが、大人のお尻をしています……」どういうことだろう？　医師に診断されて、性別がバレてないはずがない……それとも、顔だけを見て判断したとか？どちらにしても僕が男だということをルナ様は知らないみたいだ。そうでなければ、こんなに優しい顔を向けてはくれないだろう。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa2660.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「よかった……」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun05c.png"]
[voice storage="data1/ボイス/v_lun3555.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ良かった。朝日が無事で何よりだ」ルナ様とは安堵した部分が違うけど、自分の安全に自信が生まれて、気持ちが落ちついた。気持ちが落ちつけば、頭の中もようやく正常稼動し始めた。柔らかなベッドが心地いい。
[p]
[voice storage="data11/ボイス/v_asa2661.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、では今は食事休憩の時間ですか？　ルナ様がここにいるということは……」
[p]
[voice storage="data1/ボイス/v_lun3556.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや三時間目の途中」
[p]
[voice storage="data11/ボイス/v_asa2662.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[voice storage="data1/ボイス/v_lun3557.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日のことが心配になって授業を抜けてきた。なに、どうせつまらない服飾史の講義だ。それほど真面目にやらなくても問題ないだろう」
[p]
[voice storage="data11/ボイス/v_asa2663.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いけません、私のために単位を一つ落とすなんて。使用人のために成績優秀者のルナ様が……」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun05b.png"]
[voice storage="data1/ボイス/v_lun3558.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「せっかく人が心配してやったのに、その言い方はなんだ？」
[p]
[voice storage="data11/ボイス/v_asa2664.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？　あ、いえ、そんなつもりでは……」
[p]
[voice storage="data1/ボイス/v_lun3559.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日が心配で、具合が悪いふりをしてまでここへ来たというのに」
[p]
[voice storage="data11/ボイス/v_asa2665.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……心配してくださり、ありがとうございます。ご迷惑をお掛けしました」
[p]
[image layer=11 page=fore storage="data2/画像/ev/lun05c.png"]
[voice storage="data1/ボイス/v_lun3560.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「迷惑じゃない。実際、講義もつまらなそうだったんだ」
[p]
[voice storage="data11/ボイス/v_asa2666.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「まさか講義を休みたかっただけではありませんよね？」
[p]
[voice storage="data1/ボイス/v_lun3561.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうだろうな？」ルナ様がくすくすと笑う。その邪気のない笑顔に困ったけど、今も僕の服を握るルナ様の手は心配そうに力が入ったままだから、僅かに苦味を交えつつ微笑みを浮かべた。
[p]
[voice storage="data1/ボイス/v_lun3562.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「悪かった」
[p]
[image layer=11 page=fore storage="data2/画像/ev/lun05a.png"]
[voice storage="data11/ボイス/v_asa2667.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_lun3563.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日があまりに楽しそうな顔で製作を続けてくれるから嬉しかった」
[p]
[voice storage="data11/ボイス/v_asa2668.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、毎日が充実しています。ルナ様は間違っておりません」
[p]
[voice storage="data1/ボイス/v_lun3564.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だけどそのせいで、君が無理していることに気付けなかった」
[p]
[voice storage="data11/ボイス/v_asa2669.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、たった一ヵ月で音を上げる私の身体が弱かったんです」それにこうして心配していただけるだけで充分です。先ほど、夢の中でまで声を掛けつづけてくださいました。
[p]
[voice storage="data1/ボイス/v_lun3565.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「毎日四時間しか寝ずに、指示を出すのにも気を使いつつ、全体の進行をしていれば誰でもそうなる」
[p]
[voice storage="data11/ボイス/v_asa2670.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですが、この仕事を本気で目指すなら、今後もこのような場面は多々あると思います。今の内に慣れておかなくてはいけません」
[p]
[voice storage="data1/ボイス/v_lun3566.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「とはいえ、無理をさせたのは事実だ。それに、その……今」
[p]
[voice storage="data11/ボイス/v_asa2671.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いま？」今、なんだろう。二時間以上ベッドの上で休んだせいか、体に痛みや疲れは感じない。
[p]
[voice storage="data11/ボイス/v_asa2672.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私に対して心配が？」
[p]
[voice storage="data1/ボイス/v_lun3567.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ。君が寝ている間、ずっと心配になる寝言を繰りかえしていた。自分は朝日じゃない、と」
[p]
[voice storage="data11/ボイス/v_asa2673.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……」
[p]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
えっ。えっ、ええええええ。もしかして、目が覚める前の呼びかけと問いかけは、現実に僕が口にしていた……全部ではないだろうけど、途中からは夢現のまま会話していたのか。うっ、うわあ……僕、かなりとんでもないことを口にしていたような……朝日じゃないって何度も……。
[p]
[voice storage="data1/ボイス/v_lun3568.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うつ気味になっているのではないかと心配した。君の普段の性格からすれば想像しにくいんだが、あれほど何度も本人であることを否定されれば不安にもなる」女ではありません……どころか、男ですとはっきり口にしていればおしまいだった。もっと気を張らなくちゃ……。
[p]
[stopse channel="1"]
違う、気を張れなくなっていたんだ。最近は慣れてきたと思っていたけど、性別を隠しつづけることに、ずっとストレスを抱えてたんだ。何ともないときは気付かなくても、弱っていれば表に出てくる。これからも、この格好を続ける限りは無理をしちゃいけないってことだ。自己管理が甘かったと思わざるをえない。
[p]
[voice storage="data1/ボイス/v_lun3569.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さっきは自覚をさせるため、たとえ自身が否定しても、君は私にとって朝日だと言ったが」
[p]
[voice storage="data1/ボイス/v_lun3570.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が君でいてくれれば、名前なんてどうだっていいんだ。今は主人として君の名を呼ぶ必要があるから『朝日』のレーベルを大事にしてるのであって、本当に大切なのはその中身だ」
[p]
[image layer=11 page=fore storage="data2/画像/ev/lun05c.png"]
[voice storage="data1/ボイス/v_lun3571.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「たとえ朝日であることを否定しても、私に仕える君自身までは否定しないで欲しい」
[p]
[voice storage="data11/ボイス/v_asa2674.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」まるで、僕の正体を知っても、側にいて良いと言ってくださっているようです。人を抱きしめたいと初めて思った。感謝なのか、感激なのかはわからないけど、目の前の人を抱きしめたい。だけどそんな大それたことを口にしていいのだろうか。男女を抜きにしても、お互いに何かを求めていいのは彼女で、僕にはその権利がない。
[p]
[image layer=11 page=fore storage="data2/画像/ev/lun05b.png"]
[voice storage="data1/ボイス/v_lun3572.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「眉間に皺が寄っている……また何かおかしなことを考えてないか」
[p]
[voice storage="data11/ボイス/v_asa2675.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、考えてました……あ」
[p]
[voice storage="data1/ボイス/v_lun3573.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「『あ』ってなんだ。いまおかしなことを考えていると発言した件はスルーするつもりか」
[p]
[voice storage="data11/ボイス/v_asa2676.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そういえば、ルナ様はなぜベッドの中に？　看病していただいたことには感謝の気持ちで胸がいっぱいですが、なにもこんな窮屈なベッドへ入らなくても良かったのでは？」
[p]
[voice storage="data1/ボイス/v_lun3574.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いやこれ、学院のベッドにしてはゆとりがある方だと思う。まあただ、正直に理由を言うなら」ルナ様は何度かそうしているように、僕の頬へ手で触れた。ベッドで温まっていたせいか、指の先にうっすらと桃色の彩りが見える。
[p]
[image layer=11 page=fore storage="data2/画像/ev/lun05c.png"]
[voice storage="data1/ボイス/v_lun3575.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「気を失うほど私に尽くしてくれた君が愛しくなった。その奉仕の美しさを愛でたくなった」
[p]
[voice storage="data11/ボイス/v_asa2677.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[voice storage="data1/ボイス/v_lun3576.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから触れたくなった。実際、寝顔は見ていて飽きないほど可愛かった」
[p]
[voice storage="data11/ボイス/v_asa2678.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
なんだろう、この心地は。胸の奥が手で握られたように、とても切なくなった。
[p]
[voice storage="data11/ボイス/v_asa2679.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だ」
[p]
[voice storage="data1/ボイス/v_lun3577.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[voice storage="data11/ボイス/v_asa2680.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「抱きしめて、良いでしょうか」
[p]
[stopse channel="1"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=11 page=fore storage="data2/画像/ev/lun05a.png"]
[voice storage="data11/ボイス/v_asa2681.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様の身体を、抱きしめさせていただいても、よいでしょうか」何故だろう、言えば言うほど胸が締めつけられる。そんなことをしていいのだろうかと、自分の言ったことにまるで反するような不安さえ浮かんできた。
[p]
[voice storage="data1/ボイス/v_lun3578.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや……その。別に勢いで『抱きしめちゃいますね』くらいの軽い聞き方なら、私は何も言わなかったと思うんだが」
[p]
[image layer=11 page=fore storage="data2/画像/ev/lun05b.png"]
[voice storage="data11/ボイス/v_asa2682.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[voice storage="data1/ボイス/v_lun3579.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんか今の言い方はガチっぽくて嫌だ」
[p]
[voice storage="data11/ボイス/v_asa2683.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ガチっぽく……」胸の「握り」の力が弱まっていった。というより全然切なくはなくなった。
[p]
[voice storage="data1/ボイス/v_lun3580.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ええと君、本当にそっちのケはないよな？」
[p]
[voice storage="data11/ボイス/v_asa2684.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありません」
[p]
[voice storage="data11/ボイス/v_asa2685.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありませんが、先にベッドへ入ってきて、私の身体に触れたり、頬を撫でたりしたのはルナ様です」
[p]
[voice storage="data1/ボイス/v_lun3581.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日が反抗的なことを言っている……！　やはり過労のあまり、心が病んでしまっていたのか」
[p]
[voice storage="data11/ボイス/v_asa2686.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様から嬉しい言葉を幾つもいただいたので……」
[p]
[voice storage="data1/ボイス/v_lun3582.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あーわかった。疑った私が悪かった。今日は許す。朝日がそうしたいなら抱きしめていい」
[p]
[voice storage="data11/ボイス/v_asa2687.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se122.ogg" channel="1"]
その小さな肩を抱きしめた。緊張も抵抗もない。自然と僕の両腕の中へ包まれてくれた。
[p]
[image layer=11 page=fore storage="data2/画像/ev/lun05c.png"]
[voice storage="data1/ボイス/v_lun3583.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日」
[p]
[voice storage="data11/ボイス/v_asa2688.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[voice storage="data1/ボイス/v_lun3584.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「製作のことだが、十二月までまだまだ時間はある。君のお陰で何日分も早く進んだんだ」
[p]
[voice storage="data1/ボイス/v_lun3585.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今日の件もあるし、しばらくは体調をよく考慮して作業すること」
[p]
[voice storage="data11/ボイス/v_asa2689.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ご心配をお掛けしました」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3586.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「謝られるよりお礼がいいな」
[p]
[voice storage="data11/ボイス/v_asa2690.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。私を引き立てていただいて、ありがとうございます」
[p]
[voice storage="data1/ボイス/v_lun3587.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君こそ私のもとへ来てくれてありがとう」
[p]
[voice storage="data11/ボイス/v_asa2691.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」時計を見たら授業は四時間目に入っていた。本来なら僕は諫めなければいけない立場だけど、そんなことも忘れて残り一時間を抱きしめ続けた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[layopt layer=13 page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[position layer=5 page=fore left=$center top=0]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[layopt layer=7 page=fore visible=false]
[stopbgm]
[playbgm storage="data1/音楽/bgm12.ogg"]
[voice storage="data11/ボイス/v_asa2692.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「サーシャさん、ちょっと……お時間いいですか」
[p]
[voice storage="data1/ボイス/v_sbj3021.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ん、なに？　どうしたの、親からはぐれた仔羊みたいな顔して」僕が復帰したあとの休憩時間。ルナ様とユルシュール様がお手洗いへ行った隙に、二人で秘密の話ができる場所までサーシャさんに来てもらった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg18a.png"]
[layopt layer=5 page=fore visible=false]
本当はサロンをメイドだけで使うのは違反だけど……こっちも今後の生活が関わってるから躊躇はできなかった。
[p]
[voice storage="data11/ボイス/v_asa2693.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえあの……医務室まで運んでいただいたそうで、ありがとうございました……ご面倒をお掛けいたしました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_sbj3022.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「いいんだよ？　朝の時点で、自己責任だからといって突き放しちゃった責任も感じてるしね」
[p]
[image layer=5 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
真面目な話だとわかっているのか、格好こそ女装をしているけど、サーシャさんの声と口調は素の時のものだ。
[p]
[voice storage="data11/ボイス/v_asa2694.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえそれは、当然のことなので……それで、その」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
なんて聞けばいいんだろう。とりあえずお礼も言わなくちゃいけなかったし、捕まえて話しはしたものの「診察のときに僕の体見ましたか？」なんて自爆めいたことは聞けない。
[p]
[voice storage="data11/ボイス/v_asa2695.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ええと……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_sbj3023.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ハハ、意地悪はよくないかな。うん、わかってるよ。だってホラ、僕は肉体的に男だから」
[p]
[image layer=5 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data11/ボイス/v_asa2696.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それってやっぱり……その」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_sbj3024.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「というより最初からわかってたよ。よく出来ているとは思うけどね。僕からすれば、まだまだ甘いよん」
[p]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa2697.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……それで黙っていてくれたのは、あの。何か理由が……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_sbj3025.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ああ、全然悪いことは考えてないよ。僕は気持ちがわかる立場の人間だからね？　君がどこまでそのままでいられるか、全面的に味方してあげたいと思ってんの」
[p]
[image layer=5 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa2698.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
そっか……それで色々と便宜を計ってくれたんだ。もしかして僕が気付いてなかっただけで、今までも陰に応援をしてくれてたのかな。湊の他にも味方がいたんだ……それも見返りを求めない、無償の人が。本当にありがとうございます。だけどごめんなさい。唯一違う点といえば、サーシャさんは進んでやっている側ですが、僕は卒業したら二度と女装はしないと思います。
[p]
[voice storage="data1/ボイス/v_sbj3026.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「それにしても、可愛い顔した朝日さんが、まさか想像以上に大きな――」
[p]
[image layer=5 page=fore storage="data9/立ち絵/サーシャ/sbj_s_0_0_12.png"]
[voice storage="data1/ボイス/v_sbj3027.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ううん、なんでもない。いいよ、私は全て知らなかったことにするんだ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data11/ボイス/v_asa2699.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なにを見たんですか！？」
[p]
[font size="29:29"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playse storage="data5/効果音/se310.ogg" channel="1"]
[voice storage="data1/ボイス/v_sbj3028.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「それとは全く関係ないんだけど、乳首は顔の見た目通りとてもかわいかったよ」
[p]
[font size="24:24"]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa2700.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
べっ、別に、男同士で胸を見られたくらいで恥ずかしがる必要ないし。必要ない……んだけど、何故か胸を腕で覆ってしまった時点で、自らの尊厳を恥じるべきだと思った。
[p]
[playse storage="data5/効果音/se207.ogg" channel="1"]
あ、でもサーシャさんは法的に異性だから恥ずかしがっても問題ない。よかった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=5 page=fore visible=false]
[stopse channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_02.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_03.png"]
[image layer=4 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_m_1_0_14.png"]
サーシャさんとの話の後、安心して廊下へ出たら、ルナ様たちは僕たちがいないので探していたらしく、ちょうどばったりと出会した。
[p]
[voice storage="data1/ボイス/v_miz3209.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「え、なんですか？　朝日がかわいかったと聞こえましたが、一体なにが？」
[p]
[voice storage="data1/ボイス/v_ufj3264.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「最近の瑞穂は、朝日が製作で忙しいせいか、どこかがおかしくなっていますわね……朝日、うちの使用人が迷惑を掛けていたら、お詫びいたしますわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_03.png"]
[voice storage="data11/ボイス/v_asa2701.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ、迷惑どころか助けていただいたので、お礼を言っていたところです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min3206.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「よかった……朝日が無事で、本当によかった」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_2_04.png"]
湊も心配そうに何度も声を掛けてくれた。彼女にも感謝しなくちゃいけない。
[p]
[voice storage="data1/ボイス/v_min3207.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、講義のノートはとってあるから。二人とも写していいよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_00.png"]
[voice storage="data1/ボイス/v_lun3588.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「助かる。この礼は返すから、私で助けられることがあればいつでも言ってほしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[cm]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_min3208.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「てか私、いっつもルナや朝日に教えてもらってばかりだけどねー！」
[p]
[voice storage="data1/ボイス/v_miz3210.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ、それと授業以外のことも伝えておいた方が良いのでは？　二人が戻ってくる前に、軽く教室のみんなで多数決を採って」
[p]
[image layer=4 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_m_1_1_02.png"]
[voice storage="data1/ボイス/v_lun3589.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「多数決？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_miz3211.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう。文化祭の出し物を何にするか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_02.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_02.png"]
[image layer=4 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_m_1_1_04.png"]
ルナ様の眉毛がぴくりと上がった。興味がないとはいえ、参加させられる以上、自分にも何らかの役目が回ってくると思ったんだろう。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data1/ボイス/v_lun3590.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あまり低俗な内容だと困るが、私が反対すると影響力が出てしまうことは自覚しているからな。いいだろう、どんな出し物でも受けいれよう」
[p]
[voice storage="data1/ボイス/v_miz3212.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「わ、よかった。きっとルナが嫌がると思って、二人が戻ってくる前に決を採りましょうと私が提案したんだ」
[p]
[image layer=4 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_m_1_1_00.png"]
[voice storage="data1/ボイス/v_lun3591.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちょっと待て、おかしいだろう。今の時点で私が嫌がることだと決定してるじゃないか。どういうことだ、今すぐ山吹教諭を呼べ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_05.png"]
[voice storage="data1/ボイス/v_min3209.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「山吹先生、関与してないよ。文化祭実行委員が話を進めたから」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_04.png"]
[voice storage="data1/ボイス/v_miz3213.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私たちのクラスは猫耳喫茶をやることに決定したから」
[p]
[image layer=4 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_m_1_1_04.png"]
[voice storage="data1/ボイス/v_lun3592.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「反対だ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_08.png"]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz3214.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「授業を休んだのに、我儘言っちゃいけません」
[p]
[image layer=4 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_m_1_1_01.png"]
ルナ様と言えど、あまりにさぼりが明らかだったため反論ができなかった。僕たちのクラスはみんなで猫耳を付けてお客様をお迎えする「猫耳喫茶」で決定らしい。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_03.png"]
[cm]
[stopbgm]
[stopse channel="1"]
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
[jump storage="scenario/本編/L09_02A.ks" target="*MAIN"]
