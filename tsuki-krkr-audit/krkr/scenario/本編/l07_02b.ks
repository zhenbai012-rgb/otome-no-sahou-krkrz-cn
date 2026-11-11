; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"ジュネーヴ市民は怒った\"|\"７月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L08_01A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg31c.png"]
[position layer=1 page=fore left=$left top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_05.png"]
[position layer=2 page=fore left=$right top=0]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_05.png"]
[position layer=3 page=fore left=$center top=0]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
[voice storage="data1/ボイス/v_min3142.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日とルナがいないからつまんない」
[p]
[playbgm storage="data1/音楽/bgm13.ogg"]
[voice storage="data1/ボイス/v_miz3178.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうです」怒られた。製作序盤から苦戦していた僕の数少ない安らぎの場、そしてみんなとの交流の場は、説教タイムと化していた。
[p]
[voice storage="data1/ボイス/v_min3143.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「今日もう朝からいなくてびっくり家中さがしまわったよ？　え、なにどこいたの二人」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]
[voice storage="data11/ボイス/v_asa2418.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「昼食の際にも説明しましたがアトリエです」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_min3144.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「聞いたけどもさあ、製作に集中するとは言ってたけどさーあ？　ほんとに一日中出てこないとは思わんかったよ？　もう滋賀県民びっくり」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_05.png"]
[voice storage="data1/ボイス/v_miz3179.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「京都府民もびっくりしました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_03.png"]
[voice storage="data1/ボイス/v_lun3319.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。たった一日いなかっただけでこんなに文句を言われるとは、東京都民もびっくりだ。だが跪け県民府民。君たち地方民が大都会東京都の人間に口答えする権利など最初からない」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_07.png"]
[voice storage="data1/ボイス/v_min3145.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あっ、反撃できないこと言われやがった私。どうしよう、こういうときに滋賀県民はなんて言えばいいのかな。だって事実田舎だし新幹線の駅も一つしかないよ」
[p]
[voice storage="data1/ボイス/v_miz3180.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「京都も一つしかありません。そんなところで戦っては駄目です、歴史を主張しましょう。昔は近畿が首都だったんですよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_05.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_04.png"]
[voice storage="data1/ボイス/v_min3146.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、そうなんだよ。滋賀県も紫香楽宮とか近江宮とか首都になったことがあるんだよ？　えへん」
[p]
[voice storage="data1/ボイス/v_lun3320.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「瑞穂はともかく、湊は紫香楽宮にも近江宮にも住んでないだろう。過去の首都からも離れた滋賀の片田舎じゃないか。もう一度言うが、田舎じゃないか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_min3147.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「すごいようちの田舎！　いま住んでるとこは人口けっこう多くてスーパーとかもあるけど、お爺ちゃんの住んでる地域は人口１００人いないよ！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
[voice storage="data1/ボイス/v_lun3321.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「平安時代から人口変わってなさそうだな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa2419.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、柳ヶ瀬家全体への批判にもなりかねませんので、そろそろご容赦ください」
[p]
[voice storage="data1/ボイス/v_min3148.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、これだあ……ルナの毒舌に朝日のフォロー。今日一日求めていたものはこれだあ」
[p]
[image layer=2 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_s_3_0_09.png"]
[voice storage="data1/ボイス/v_miz3181.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「これでこそ休日です。安心しますね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_00.png"]
[voice storage="data1/ボイス/v_min3149.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なのに二人とも全然遊んでくれないし」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_09.png"]
[voice storage="data1/ボイス/v_lun3322.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「仕方ないだろう。朝日が型紙を引かなければ、君たちが縫製することもできない。そのために、彼女は文字通り一日中製図用紙とにらめっこしていたんだ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_min3150.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、じゃあこれから毎日こう？　二人ともずっとアトリエの中にこもる感じになんの？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_07.png"]
[voice storage="data11/ボイス/v_asa2420a.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。私が終わらなければ製作が進みませんので、しばらくは集中したいと思います。完成まではアトリエで寝食をとることも厭いません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
湊と瑞穂様は絶望的な顔をした。そんなに遊びたかったんだろうか。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_07.png"]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]
[voice storage="data1/ボイス/v_min3151.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、じゃあ私たちの富士登山は？　車で行く東京二十三区食べ巡りツアーは？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]
[voice storage="data1/ボイス/v_lun3323.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「遠慮する。それでも私を連れていくというなら絶交する」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_miz3182.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「とは言いつつ、いくらルナでも鎌倉へあんみつを食べには行きたいでしょう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_04.png"]
[voice storage="data1/ボイス/v_lun3324.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかった。今すぐ取りよせる。冷凍バイク便が嫌なら、材料と料理人をここへ呼びよせよう。だから製作が終わるまでは遠慮したい。他のみんなは私たちに気を使わず、存分に遊んできてほしい」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
[cm]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"]
[playse storage="data5/効果音/se146.ogg" channel="1"]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"]
[voice storage="data1/ボイス/v_min3152.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「せっかくの夏休みなのにー……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"]
湊はぐってりとしながら机に顔を載せた。教室だと他のお嬢様方の目が怖いけど、この屋敷だとその辺は気が楽だ。
[p]
[stopse channel="1"]
[cm]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
[voice storage="data1/ボイス/v_min3153.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、でもお盆くらいは休むよね？　私、さっき話したお爺ちゃんの家行くの大好きなんだ。超田舎だけど超楽しいよ。川あるよ山あるよ湖あるよ」
[p]
あ、それは楽しそう。昔の湊は実家の話をよくしてくれたけど、のどかな田園風景なんて僕の知らない世界だからずっと憧れてた。
[p]
[voice storage="data11/ボイス/v_asa2421.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですね、ぜひ一度行ってみたいと思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min3154.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、ほんと？　そっか、朝日と二人で実家かあ……」
[p]
[image layer=2 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_s_3_1_14.png"]
[voice storage="data1/ボイス/v_lun3325.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　さっきまで全員が前提の話じゃなかったか？　そしてなぜ顔を赤くする」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_03.png"]
[voice storage="data1/ボイス/v_miz3183.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「その後は私の実家にも来てね。両親に紹介するから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_14.png"]
[voice storage="data1/ボイス/v_lun3326.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「瑞穂もなぜ顔を赤くする」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
ルナ様はふうと溜息をついた。そしてやや仰々しく頭を下げる。
[p]
[voice storage="data1/ボイス/v_lun3327.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「本当にすまない。せっかく期待していただろう夏休みの企画を潰すのは心苦しいんだが、本人が休みたいと希望するまでは、朝日をそっとしておいて欲しい」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun3328.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もしどうしても退屈だというのであれば、午後の紅茶で良ければ私が付きあおう。朝日は今日一日の間、ほとんど休憩も取らずに進めていたんだ。集中させてやりたい」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data1/ボイス/v_min3155.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え？　じゃあほんとに休みなしなの？　お盆も？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_03.png"]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]
湊の目がまっすぐ僕に向けられた。とても楽しみにしていたっぽいところをすごく断りにくいんだけど……。アトリエまで提供してくれて、僕に大切な役目を与えてくれたルナ様が頭まで下げてるんだ。今の僕には、どうしても無碍にできない。
[p]
[voice storage="data11/ボイス/v_asa2422.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません。よほど順調に進まない限りは、製作を続けたいと思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
再びの湊と瑞穂様の絶望顔だった。しかも今度はやや真面目気味の。
[p]
[image layer=1 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_s_3_0_06.png"]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
それを見て顔を歪めたのは、今まで黙っていたユルシュール様だった。
[p]
[voice storage="data1/ボイス/v_ufj3188.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「二人とも、いい加減にしたらどうなんですの。ルナがショーに対して、どれほど真剣に向きあっているかわかっているんですの？」
[p]
[layopt layer=3 page=fore visible=false]
[position layer=4 page=fore left=890 top=0]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_05.png"]
[voice storage="data1/ボイス/v_lun3329.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェ、いいんだ」
[p]
[voice storage="data1/ボイス/v_ufj3189.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「よくないですわ。私とルナの立場が逆なら、貴女が言ってくれていたはずですもの。ですから私が言いますわ。二人とも、朝日の邪魔をするなら実家へ戻って友人と遊べばいいのですわ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_05.png"]
ユルシュール様の言葉の剣はいつにも増して鋭い。今朝からずっと、彼女は口数が少なかった。できるだけ表へ出さないようにしてるみたいだけど、自分の作品が選ばれなかったことは、彼女にとって相当痛恨の出来事だったんだろう。それでも、自分が負けた相手の応援をしてくれるところを見ると、ルナ様と本当に仲がいいんだと安心する。とはいえ、ちょっと言い方がキツすぎる気もするけど。
[p]
[cm]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_min3156.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ごめんなさい……」
[p]
[voice storage="data1/ボイス/v_miz3184.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「申し訳ありません……夏休みだからと、浮かれていました。『休みたいときはいつでも遊びましょう？』と言うだけのつもりが、一日も休みがないと聞いたら、朝日が辛くないものかと思ってしまって……」
[p]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_03.png"]
[voice storage="data1/ボイス/v_ufj3190.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「あ、あら。こちらこそ言いすぎましたわ、ごめんあばずれ」
[p]
[position layer=1 page=fore left=815 top=0]
[image layer=1 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_s_3_0_06.png"]
[position layer=3 page=fore left=465 top=0]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[position layer=4 page=fore left=1140 top=0]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_03.png"]
[voice storage="data1/ボイス/v_lun3330.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェ、日本語が間違ってる」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
助かったとでも言いたげに、ルナ様が笑う。確かにこの場面でユルシュール様の天然には、救われるものがあった。
[p]
[voice storage="data1/ボイス/v_lun3331.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もう一度謝るが、すまない。私だって、自分のデザインした衣装の縫製を頼むのだから、もっと朝日とみんなを交えさせて、コミュニケーションを大切にするべきだとわかっているんだ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data1/ボイス/v_lun3332.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただ実際に作業をするのも朝日で、しかも彼女は、こちらが願う以上の働きを見せてくれた。それなら私ができることは、他のことに気を使わず、集中できる環境を用意することだけだ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data1/ボイス/v_lun3333.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「というわけで、私のために尽くしてくれる朝日の時間を奪わないでやってほしい」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data1/ボイス/v_min3157.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん……ごめんね。私も自分の出番がきたらがんばるから」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"]
[voice storage="data1/ボイス/v_miz3185.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私もです。皆で大文字焼きを見るのは来年にします」
[p]
[image layer=1 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_s_3_0_06.png"]
[voice storage="data11/ボイス/v_asa2423.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「皆様、ありがとうございます。明日は今日以上に、自分の役目を精一杯こなします」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
今年の夏休みは製作に掛かりきりだけど、それも青春みたいで楽しそうだ。みんなで一つのものを製作すると、こんな気持ちになれることもあるんだな。
[p]
[voice storage="data1/ボイス/v_lun3334.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「フフ。これじゃ朝日は、休みたくてもとても休めないな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa2424.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、休みがなくても構いません。望むところです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3335.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか、じゃあ任せた」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
あれ？　あっさり？というか今さら気付いた。ルナ様の言ったとおりの気がしてきた。ここまで仰々しい話になってしまった以上、一日ならともかく、二日連続の休みなんて入れられない空気だ。もちろん最初からそのつもりだったけど……あれ？　もしかして僕、手の平の上で転がされてる？
[p]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg05a.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
夕食後に一服はしたものの、それからはずっと型紙を引いていた。
[p]
[layopt layer=1 page=fore visible=false]
[playbgm storage="data1/音楽/bgm01.ogg"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
ルナ様は机の前でずっとデザイン画を描いている。恐らく視界の隅で僕が動いてたり、製図用紙を広げる音やハサミで切る音でうるさいだろうけど、邪魔になってないだろうか。でもルナ様には「気を使うな」と言われてる。半ば僕からお願いしてここに居てもらってるようなものなので、こちらが遠慮するわけにもいかない。というより、気を使って自分の作業にもたついたりしたのがバレると、ルナ様から叱られるのは目に見えてる。そういう勘の働き方は神懸かってるからなあ、僕のご主人様。
[p]
[voice storage="data1/ボイス/v_lun3336.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いま私のことを考えてるだろう。自分が立てた製図用紙の音でも気になったのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data11/ボイス/v_asa2425.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なんでわかるんですか！　怖いです！」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
これはもう勘が鋭いとか、そういう次元じゃない。なんで？　もしかして僕は、自分じゃ気付いてないだけで考えてることをぼそぼそ呟いてる？
[p]
[voice storage="data1/ボイス/v_lun3337.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今まで机とにらめっこしていたのに、急に私の方を見て動きを止めていたら馬鹿でもわかる。しかも途中まで授業と同じように使っていた製図用紙を丁寧に扱いはじめたしな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa2426.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うう、ルナ様の推察通りです。デザイン画を描くときに気が散ったりしないかと」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3338.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「メインは朝日だと言っただろう、私が描けるかどうかは二の次だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data1/ボイス/v_lun3339.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それに、今日一日側にいたが、その程度の雑音で描けなくなるようなことはない。むしろ気を使われていると気付いたときの方が意識をもっていかれる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa2427.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3340.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いいんだ。ちょうどいま部屋へ戻ろうと思っていた。どうも今日は、私自身の集中力がいまいちだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data11/ボイス/v_asa2428.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それはやはり私がいるせいでは？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3341.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから違うと……あ、いや。そうでもないか。ただ君のことが気になっているのは、ネガティブな意味合いじゃない。どうしても自分の作品ができていくのを見るのは楽しい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
[voice storage="data11/ボイス/v_asa2429.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
まだ平面上の図形でしかないとは言え、いま僕が引いている型紙は紛れもなくルナ様のデザインした衣装だ。
[p]
[voice storage="data1/ボイス/v_lun3342.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だんだん形になっていくところを見ていると心が踊る。かと言って、あまりじろじろ見ているのも自分のデザイン大好きっ子みたいでカッコ悪いしな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_04.png"]
[voice storage="data11/ボイス/v_asa2430.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ、そんなことはありません。喜んでいただければ、やる気がより湧いてきます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3343.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ありがとう。だけど私に見つめられては、朝日がやりにくいだろう？　こちらも気持ちが浮ついてしまうし、今日はここで止めることにした」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
ルナ様がうわついている……普段クールなルナ様が？　しかも、僕が衣装を作るところを見たらわくわくした、なんて理由で？
[p]
[voice storage="data1/ボイス/v_lun3344.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「フフ。これじゃまるで、遠足が楽しみで寝られない子どもと同じだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_04.png"]
はい、その通りです。そしてルナ様が童心に近い気持ちでいてくれてると思うと、こちらの心まで明るくなってきました。
[p]
[voice storage="data1/ボイス/v_lun3345.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日はどうする？　今日は終わりにして、一緒に部屋へ戻るか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data11/ボイス/v_asa2431.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ。なんだかやる気がむんむん湧いてきました。今日はもう少し遅くまでやっていきます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3346.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まだ初日だから、あまり飛ばしすぎないようにな。衣装製作にどれだけの時間がかかるかわからないが、最低でも二ヵ月は必要だろうから無理はするな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2432.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ご期待に添えるようがんばります」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3347.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうだろうな。君に対する私の期待は大きいんだ。それに応えようとすれば身がもたないぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_09.png"]
[voice storage="data11/ボイス/v_asa2433.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、今回の私は、ルナ様からの期待が大きければ大きいほどモチベーションに繋がります」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3348.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか、それなら嬉しい。私には朝日が必要なんだ、力を貸してほしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
必要……自分の存在に対して、これほど頼もしい言葉が他にあるだろうか。
[p]
[voice storage="data1/ボイス/v_lun3349.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……まさか、泣かないよな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_08.png"]
[voice storage="data11/ボイス/v_asa2434.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ！？　ななななに突然言ってるんですか、感動はしましたけど泣きませんよ」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3350.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや君、自分に前科があるのを忘れたのか。めっちゃウル目になってたことがあっただろう」
[p]
[voice storage="data11/ボイス/v_asa2435.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ないです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3351.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「すごいな。絶対覚えてるくせに、さっぱりした顔で平然と嘘をついたな。無駄な言い訳を付けないあたりに、誤用の意味での確信犯的なものを感じさせる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
だって恥ずかしいですから。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa2436.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも、ルナ様から力を貸してほしいと言われたことは本当に嬉しいです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3352.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_07.png"]
[voice storage="data11/ボイス/v_asa2437.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「以前にも話しましたが、ルナ様はいわゆる天才と呼ばれる部類の人間だと思います。その人に頼られているのかと思うと、諦めかけていたこの業界でやっていけるという自信が生まれてきます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2438.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「実は、今回のショー用のデザインに自分のものが選ばれなければ、デザインは諦めようと思っていたんです。自分ではもう少し引きずるものかと思っていたのですが、それさえも気にならなくなるほど今が楽しいです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2439.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こうしてルナ様に必要とされて、この世界で自分にできることが見つかり幸せです。この作品に関われて本当によかったと思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
思いがけず自分のことを語ってしまった。だけどルナ様は部屋へ戻らずに聞いてくれている。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa2440.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私には実力がありませんでした。でもルナ様には間違いなくそれがあります」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2441.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私が諦めた夢を、ルナ様が叶えてくれればと……自分の夢をルナ様に託したいです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
僕の話に耳を傾けてくれていたルナ様は、これ以上言葉が続かないことを知ると、うんと頷いて組んでいた腕を解いた。
[p]
[voice storage="data1/ボイス/v_lun3353.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。裾を汚さないようにしゃがめ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_0_01.png"]
[voice storage="data11/ボイス/v_asa2442.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「すそ？　ですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
汚さないようにと言われると、正座はできないな。体育座りのように体を畳みつつ、お尻を浮かせて、スカートを押さえるように膝を抱える。
[p]
[voice storage="data11/ボイス/v_asa2443.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「しゃがみました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3354.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自分勝手に夢を託すな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_0_05.png"]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se108.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa2444.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「縦に痛いです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
頭の中心線にチョップが落ちてきた。実際には痛くないけど、気持ち的には真っ二つにされた。
[p]
[voice storage="data1/ボイス/v_lun3355.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうして私が他人の諦めた夢を押しつけられなくちゃいけないんだ。そんなものを抱えていたら、私まで挫折することになりそうだ。いい迷惑だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_05.png"]
[voice storage="data11/ボイス/v_asa2445.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「迷惑ですか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3356.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大体なんだ今のは。『この作品に関われて幸せだ』って、まだ作品はできてもいないし、途中で満足されても困る。あまりに私が置いてけぼりで、呆然とさせられたじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_08.png"]
[voice storage="data11/ボイス/v_asa2446.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「仰るとおりです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3357.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんな状態で夢を託しますなんて言われた私は、どう反応すればいいんだ。ただただぽかんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_0_01.png"]
手厳しい。今日は比較的優しいと思っていたのに、ルナ様はルナ様だ。
[p]
[voice storage="data1/ボイス/v_lun3358.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「人に望まれた道を進むのは、実家を出たときにもうやめた。私には私のやりたいことがある」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_0_00.png"]
[voice storage="data11/ボイス/v_asa2447.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ごもっともです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
本当だ。迷惑だった。自分に置きかえてみれば、ある日突然お兄様から「今日から俺の覇道は託した！　遊星、貴様は俺の道を行け！」なんて言われたら、心の底から迷惑だ。
[p]
[voice storage="data1/ボイス/v_lun3359.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから私に託すのではなく、君の新しい夢を見つけるといい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2448.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「新しい夢、ですか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3360.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん。君が一つの夢を諦めたというのなら、いま歩んでいる進路の先にある新しい夢を見つければいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_01.png"]
いま歩んでいるということは、たとえばパタンナーとして？　確かに今は、それが一番楽しい。
[p]
[voice storage="data1/ボイス/v_lun3361.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日の夢の場所が私の目指す先と同じ方向を向いているのなら、それほど嬉しいことはないな」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ルナ/lun_m_3_2_04.png"]
[voice storage="data11/ボイス/v_asa2449.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは私に、これから先も側にいろと言ってくださってるのでしょうか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3362.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そこまではっきり言われると恥ずかしいな。だけどそういうことだ。何十年もの時間を共にして構わないと思える相手は、一生の内で何人も見つかるわけじゃないだろう。偏屈な私なら尚更だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_00.png"]
[voice storage="data1/ボイス/v_lun3363.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから私は君がいい。一生の内の数人の一人が、私の求める才能を持っていてくれたなんて、そんな奇跡は一度きりかもしれない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_0_04.png"]
[voice storage="data1/ボイス/v_lun3364.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大切にするよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_0_00.png"]
両の頬がルナ様の左右の手で包まれた。しゃがんでいる僕はルナ様を見上げる格好になっていた。彼女の言うとおり、こんなに素敵な出会いが一生の内で他にあるだろうか。やがて、僕に幸福を与えてくれた両の手は離れていった。僅かな時間だったのか、それがとても長い時間だったのか、まるで感覚がない。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data11/ボイス/v_asa2450.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様の夢と……私の夢が同じ場所で重なるために、必要な実力を付ける努力をします」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3365.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん。自信を持て。君が才能を認めた私が、君のことを必要だと言ってるんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_09.png"]
[voice storage="data1/ボイス/v_lun3366.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今回なんて将来の夢のいい予行練習になるじゃないか。スケールの小さいコレクションだと思えばいい。力を合わせて成功させよう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_04.png"]
[voice storage="data11/ボイス/v_asa2451.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3367.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「じゃ、私はそろそろ部屋へ戻る。朝日も無理はしないように」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data11/ボイス/v_asa2452.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ルナ様の言葉は守ります」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[layopt layer=1 page=fore visible=false]
はあ、どきどきした……頬に触れられたときは、不思議な神々しさと紅い瞳の高貴な色気に頭を染められて、脳が溶けるかと思った。でも嬉しかった。自分が役に立てることもそうだけど、僕もルナ様を必要としていいと言われたことで、独り善がりじゃないんだという安心感が生まれた。ここのところ使用人としての自分に納得しちゃってたから、気持ち的な部分で対等になれたのは大きい。ルナ様からただ与えられるだけじゃなく、今の立場のまま、僕からも彼女に何かを与えることができるんだ。今は技術と献身しか手元にないけど、その力は惜しみなく彼女の衣装製作に注ぎたい。服飾生としての希望と、僕の居場所を与えてもらったんだから、それは当然だ。だけど他にも、たとえば物理的なものでもお返しができるといいな。この屋敷にいる僕としてできることで彼女に認められる何かを贈りたい。となると服？と言っても、僕がデザインした服を贈っても、彼女にセンスで劣ってるからなあ。喜んではくれるだろうけど、それなら本人に欲しい服を描いてもらって、それを形にした方が技術の向上という部分でも有意義だ。うん、そうしよう。彼女のデザイン画を服にしよう。実はアトリエに来たときから気になっていた。昨日、ショー用の衣装を決めるときに持ちよったデザインは三点。それとは別に、恐らく没作にしたデザイン画がアトリエには何枚も重ねてある。その比較的描いた日が新しいと思われるもの……つまりショーに出す予定で描いたデザイン画が、割と無造作に机の上へ出してあるから驚いた。選ばれたのは、いま僕が作っている衣装だけど、この没の中にも良いデザインがいくつもある。というよりも、この中の一着が僕はとても気に入っていた。月をテーマにした淑やかだけど妖しい雰囲気を纏ったドレス。ただ、この衣装を着るなら、瑞穂様じゃなくてルナ様に着てほしい。綺麗だけど着るひとを選びそうなデザインだった。だから描いた本人のルナ様も、ショー用の衣装としては推せなかったんだと思う。そんなデザイン画だから、もしルナ様が与えてくれるなら、欲しいなと思ってたんだ。それが衣装製作中は、このアトリエを使っていいことになった。それならデザイン画を貰わなくたって、いつでも見ることができる。この衣装を形にしたら、ルナ様は驚いてくれるんじゃないかな。この衣装を贈ったら、ルナ様は子どものように笑ってくれるかもしれない。そして僕の前だけでいいから、この衣装を着てほしい。今の僕にはこのデザインを形にできる自信が生まれてる。型紙も、縫製も、一人でも全部やろう。優先すべきはショーのための衣装だから、完成がいつになるかはわからない。でも裏でこつこつと作ってみよう。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg01c.png"]
ショーの衣装の製作中は、個人的な製作の時間は一日に二時間までと決めることにした。無理をするなと言われたばかりなのに、寝る時間を削っている僕をお許しください、お優しいルナ様。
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
[jump storage="scenario/本編/L08_01A.ks" target="*MAIN"]
