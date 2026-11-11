; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"友情のまま\"|\"８月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/H08_04A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg01a.png"]
[playbgm storage="data1/音楽/bgm10.ogg"]
お盆の帰省から一日で戻ってくると、お屋敷は一層静かになっていた。常勤のメイドさんたちはほとんど休みを取っていて、八千代さんと数名しか残っていない。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
ルナ様も部屋で作業に集中することが多く、僕は一日の多くを自分の時間に当てることが出来た。ラフを描くためのスケッチブックに、思いついた形を書き起こしていく……うーん、楽しいなぁ。
[p]
[voice storage="data1/ボイス/v_yat0189.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さん、夏休みの課題の進み具合はどうですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa1660.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、ほとんど終わってます。今は趣味で作る服のデザインを考えてるところです」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
八千代さんは僕のスケッチブックを手に取ると、一ページずつじっくりと見てくれた。
[p]
[voice storage="data1/ボイス/v_yat0190.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ジャンのデザインの影響を強く受けていますね、小倉さんは」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
ジャン……僕の尊敬するデザイナー、ジャン・ピエール・スタンレー。彼の学院に通っているのに、久しぶりに名前を耳にしたな。
[p]
[voice storage="data11/ボイス/v_asa1661.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やっぱり分かってしまいますか。彼のデザインに憧れて、勉強を始めたようなものなので……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_yat0191.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「他のトップブランドの新作にも目を通しているようですね。勉強ぶりが伝わります」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa1662.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「何ごとも、真似からスタートするのが良いかなと思っているんです。私には、才能がありませんから」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_yat0192.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「一から絵を描くよりは、アレンジすることで構造と意図を理解して、自分のものにする方が勉強になります」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data1/ボイス/v_yat0193.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「私と瑞穂様は、どちらかというとアレンジが得意なタイプですね。ルナ様とユルシュール様は、一から作るほうが向いています」先生としての目線で、生徒のタイプごとに教え方を変えてるのかな……すごい観察眼だ。
[p]
[voice storage="data1/ボイス/v_yat0194.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「湊様はまだ勉強を始めたばかりにしては、飲み込みが早いですね。それでも進度が厳しいとは思いますが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa1663.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですね……でも、彼女は頑張っていると思います。こんな言い方をするのは失礼にあたりますが」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
八千代さんは何も言わず、ただ微笑んでくれる。彼女が僕と同じ気持ちで居てくれるなら、湊は勉強において置いていかれたりはしないだろう。
[p]
[voice storage="data1/ボイス/v_yat0195.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「さて……スケッチの評価をしても良いですが、どうします？　私は厳しいですよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa1664.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うぅ……お手柔らかにお願いします」
[p]
[faceimg file="朝日/ASA_F_5_0_14"]
[voice storage="data1/ボイス/v_yat0196.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さんはお仕事を頑張ってくれていますから、一割ほど優しくしましょう。それでは一枚目……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
僕は八千代さんに、細部に渡ってデザインをチェックされた。趣味の服なのに、クオリティがやたらと上がっていく。りそなと作る服のデザインを考えてたんだけど。見せてみたら何て言うかな……後で画像を送ってみよう。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg01a.png"]
[layopt layer=1 page=fore visible=false]
そんなこんなで毎日楽しく過ごしているうちに、お嬢様方が帰ってくる日になった。湊、ユルシュール様がまず到着して、お土産話を聞かせてくれる。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
[voice storage="data1/ボイス/v_min0836.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はー、移動だけでかなり疲れた。近畿地方ってなんだかんだ言って遠いよね」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_01.png"]
[voice storage="data1/ボイス/v_ufj0494.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「電車が大変なら、ジェット機を使えばいいじゃありませんの」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_01.png"]
[voice storage="data1/ボイス/v_nan0121.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様と長い時間ご一緒できたから、電車でいい。高速バスならもっと良かった」
[p]
[faceimg file="名波七愛/NAN_F_0_0_17"]
[voice storage="data1/ボイス/v_min0837.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「移動は楽しかったけど、実家はやっぱり肩がこるよね。朝日はどうだった？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[voice storage="data11/ボイス/v_asa1665.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は少しだけ実家に戻らせていただきました」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_lun0850.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日はすぐに帰ってきて、数日前から八千代に個人授業を受けてたぞ」
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[position layer=2 page=fore left=$right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_01.png"]
[position layer=3 page=fore left=$left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data1/ボイス/v_min0838.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「個人……ねえ朝日、私の目をじっと見てみ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_05.png"]
[voice storage="data11/ボイス/v_asa1666.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……ど、どうして？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
湊に言われて、彼女と正面から向き合う。相変わらず、きれいな目をしてるな……。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_15.png"]
[voice storage="data1/ボイス/v_min0839.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……よろしい、やましいことはなさそうね。瑞穂とも仲良いんだから、これ以上八方美人しないように」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_02.png"]
[voice storage="data1/ボイス/v_nan0122.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様と私の目の前で見つめ合うなんて……憎い。今の私は間違いなく、般若の形相……」
[p]
[faceimg file="名波七愛/NAN_F_0_0_18"]
[voice storage="data1/ボイス/v_sbj0061.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「女性同士で見つめ合う……それもまた、美しいものですね。今僕の中に生まれた感情を、『萌ゆる』と言うのでしょうか」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_05"]
[voice storage="data1/ボイス/v_lun0851.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「百合百合しいといえばそうだな。なあ、ユリシュール」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_09.png"]
[voice storage="data1/ボイス/v_ufj0495.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「思いついたから言ってみただけ、というのはやめてくださいまし。というか百合とは何なのです、花のことではないのですか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_02.png"]
[voice storage="data1/ボイス/v_nan0123.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「七愛は語らない。決して他人ごとではないから」
[p]
[faceimg file="名波七愛/NAN_F_0_0_01"]
[voice storage="data1/ボイス/v_min0840.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ユーシェのおみやげのチョコレート美味し。ああ、でも太っちゃいそう……でももう一個だけ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_08.png"]
湊はあからさまに聞こえてないフリをしてる。名波さんはしおらしい表情で残念がっていた。
[p]
[voice storage="data1/ボイス/v_lun0852.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「百合というのは、薔薇の対義語らしいぞ。今スマホで調べてみた」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_sbj0062.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「薔薇は美しい僕に最も似合う花……いえ、深い意味はないのですが」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[faceimg file="サーシャ/SBJ_F_0_0_05"]
[voice storage="data1/ボイス/v_ufj0496.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャも意味が分かっているんですのね。私だけ知らないというのは不愉快ですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_05.png"]
[voice storage="data1/ボイス/v_ufj0497.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日、教えてくださいませ。百合とは何の暗喩ですの？　暗喩って言葉を最近覚えたので使ってみましたわ」
[p]
[voice storage="data11/ボイス/v_asa1667.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ええと……その、女性同士の恋愛関係のことです。男性同士は薔薇って言うみたいですね」
[p]
[faceimg file="朝日/ASA_F_5_0_20"]
[voice storage="data1/ボイス/v_ufj0498.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんだ、瑞穂と朝日のことでしたのね。それならそうと早く……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_04.png"]
[voice storage="data1/ボイス/v_min0841.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆ、ユーシェ。そういうこと思っても、あんまりはっきり言っちゃダメ。皆が本気にしたらどうするの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_15.png"]
[voice storage="data1/ボイス/v_lun0853.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「瑞穂の名誉にかけて言っておくが、彼女は筋金入りの男嫌いだぞ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa1668.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、それは全然フォローになってません……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_nan0124.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「男嫌いだから女性を好きになるわけじゃない。たまたま好きになった人が女性だっただけ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_03.png"]
[faceimg file="名波七愛/NAN_F_0_0_05"]
[voice storage="data1/ボイス/v_sbj0063.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ウィ。いつの時代も愛こそが誠、全てを投げ打ってでも得る価値があるものです」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_05"]
[voice storage="data1/ボイス/v_lun0854.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「前に瑞穂と朝日は一緒に寝てたからな。私の胸ひとつに抱えておくには大きすぎる問題で、どうしたものかと思っていたんだ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_15.png"]
このタイミングでばらすなんて……そしてルナ様はもう気づいてたんだ。それでも言わずにいたのは、彼女なりの優しさだろうか。
[p]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0842.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日、私の部屋に来てくれる？　ちょうど、試したい技があるんだよね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_09.png"]
[voice storage="data11/ボイス/v_asa1669.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……ちょ、ちょっと待ってください湊様。これには重大な理由があって……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_15.png"]
[faceimg file="朝日/ASA_F_5_0_15"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0843.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「理由とかどーでもいいから。とにかくもうね、朝日をしばらく私の部屋から出さない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_02.png"]
[voice storage="data11/ボイス/v_asa1670.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんなっ……な、名波さんっ」
[p]
[faceimg file="朝日/ASA_F_5_0_17"]
名波さんは僕と湊を二人きりにしたがらない……と期待する。けれど名波さんの表情は静かだった。
[p]
[voice storage="data1/ボイス/v_nan0125.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様……頑張って。七愛はここで、いつまでも帰りを待っています」
[p]
[faceimg file="名波七愛/NAN_F_0_0_10"]
[voice storage="data1/ボイス/v_min0844.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん、ありがとう。行くよ朝日」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_1_00.png"]
[voice storage="data11/ボイス/v_asa1671.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……や、優しくしてください」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[faceimg file="朝日/ASA_F_5_0_14"]
[voice storage="data1/ボイス/v_min0845.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「何言ってるの、私はいつでも優しいよ？　女の子には」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_1_04.png"]
つまり男の僕には全く優しくないわけで。お仕置き、手加減してくれるといいなあ……。
[p]
[voice storage="data1/ボイス/v_lun0855.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああそうだ、言うのを忘れてた。今日の夕食、なんだっけ。あのピリ辛な奴で頼む。ハマったから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data1/ボイス/v_ufj0499.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「辛すぎるのはやめてくださいまし。私の舌はルナと違って繊細ですのよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_03.png"]
[voice storage="data1/ボイス/v_sbj0064.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ユルシュール様は、トリュフの匂いを遠くから嗅ぎ分けるほどに美食家でございますから」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_00"]
[voice storage="data1/ボイス/v_lun0856.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……あんまりなことを思いついたが、さすがの私でも言わないぞ。トリュフ豚か、などと」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_03.png"]
[voice storage="data1/ボイス/v_ufj0500.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「むぎぃぃぃーーっ！　というかサーシャ、それは美食家とはちょっと違うのではありませんことっ！？」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_05.png"]
[voice storage="data1/ボイス/v_sbj0065.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「大変失礼いたしました。ユルシュール様は松茸とエリンギの違いを見分けられるほどの……」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_05"]
[voice storage="data11/ボイス/v_asa1672.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「食感がわずかに似てなくはないですけど、全然違うような……」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_ufj0501.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「キノコ以外のことを言わないと、いつか日本に置き去りにしますわよ」
[p]
[voice storage="data1/ボイス/v_sbj0066.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「フォアグラとアンコウのキモ、キャビアと数の子を見分けられるほどの……というのはいかがでしょう」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_00"]
[voice storage="data1/ボイス/v_ufj0502.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、まあいいですわ。要は、私の舌がデリケートだと言いたかったんですの」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_08.png"]
満足そうなユルシュール様を見たルナ様は、後ろを向いて肩を揺らしていた。サーシャさんも狙ってやっているんだろうか……実は天然かもしれないな。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_09.png"]
[voice storage="data1/ボイス/v_min0846.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どれも食べたけど、高いだけでそんなに美味しくないよね。朝日の料理の方がずっと美味しいよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]
[voice storage="data11/ボイス/v_asa1673.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こ、光栄です……ところで湊様……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_04.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_min0847.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、それとこれとは話は別だから。朝日は私の部屋に来るの決定で」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
[voice storage="data1/ボイス/v_lun0857.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「湊は朝日に対してときどき過激だな……私のメイドを使い物にならなくしてくれるなよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data1/ボイス/v_nan0126.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……私もお嬢様に、一方的に技をかけられ続けたい。小倉朝日……妬ましい」
[p]
[position layer=1 page=fore left=$c_right top=0]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_18.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[position layer=4 page=fore left=$c_left top=0]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_14.png"]
ハンカチを噛んで悔しがる名波さんに見送られ、僕は湊に手を引かれて部屋に連行されていった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_2_18.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg09a.png"]
けれど湊は僕に技をかけたりはしなかった。どうやら僕とマンツーマンで一言言っておきたかったみたいだ。
[p]
[playbgm storage="data1/音楽/bgm12.ogg"]
[voice storage="data1/ボイス/v_min0848.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あのね、瑞穂はゆうちょが男だってこと知らないんだから。それをいいことに一緒に寝るとか……」
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_2_13.png"]
[voice storage="data1/ボイス/v_min0849.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……エッチなことしてない？　女の子同士だからいいじゃないぐへへ、とか」
[p]
[voice storage="data11/ボイス/v_asa1674.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「し、してないよ。してないしてない」
[p]
[faceimg file="朝日/ASA_F_5_0_17"]
[voice storage="data1/ボイス/v_min0850.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私たちがいない間、他には何もなかった？　例えば……で、デートしたりとか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_1_15.png"]
……二人でプールに行ったのは、デートなのかな。定義はともかく、今の湊には決して――、
[p]
[voice storage="data1/ボイス/v_min0851.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「女の子同士だからデートじゃないとか、そういう言い訳いいから。さあ言いなさい」
[p]
[voice storage="data11/ボイス/v_asa1675.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……一緒にプールに行ったんだ。アイドルとして、人に見られることに慣れようってことで」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data11/ボイス/v_asa1676.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「まずは二人きりから慣れていって、ショーの舞台に立てるように……」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_min0852.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「まさか……瑞穂のあの水着で？　ゆうちょと二人っきりで？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_1_07.png"]
[voice storage="data11/ボイス/v_asa1677.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……ぼ、僕急用を思い出したから。ごめんね湊っ！」
[p]
[faceimg file="朝日/ASA_F_5_0_17"]
[cm]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se_袖をつかむ、振り払う.ogg" channel="1"]
なんて、簡単に逃げられたら苦労しない。湊に腕をつかまれ、僕は無言でベッドに座らされた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_0_06.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0853.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……私もね、八つ当たりだって分かってるけど。好きな人が他の女の子と一緒にいたら、どうやったって割り切れないよ」
[p]
[voice storage="data1/ボイス/v_min0854.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「一緒に寝てるなんて、私とりそなくらいの特権だと思ったのに……追いつかれちゃったし」
[p]
[voice storage="data11/ボイス/v_asa1678.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……ごめん、湊」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_min0855.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ごめんってゆーな。言われたら傷つくと思ってたけど、やっぱり傷ついた。弱いなー私」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_0_05.png"]
[voice storage="data1/ボイス/v_min0856.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「第一、瑞穂はゆうちょのこと女の子だと思ってるのに……それで焼き餅焼いてるなんて。勝手だよね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_0_06.png"]
[stopbgm]
湊は僕の隣に座り、そのまま俯いてしまう。けれど、その状態は長くは続かなかった。
[p]
[voice storage="data1/ボイス/v_min0857.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……こっちこそごめんね、勝手に怒って。うん、別の話しよ」
[p]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data11/ボイス/v_asa1679.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_min0858.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うちの地元ってね、すっごい田舎なんだよ。ほら、写真撮ってきたから見せたげる。田んぼとか田んぼとか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_0_00.png"]
湊が見せてくれた携帯の画面には、田舎の美しい情景が写し出されていた。
[p]
[voice storage="data11/ボイス/v_asa1680.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「綺麗だね。こっちとは比べ物にならないくらい、自然が……この川なんて、水遊びできそうだ」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_min0859.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……それを、ほんとはあっちで聞きたかったんだけどね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_2_03.png"]
[voice storage="data11/ボイス/v_asa1681.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……湊、何て言ったの？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_min0860.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、なんにも言ってないよ。これから夏休みの課題やらないと、って言っただけだよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_2_04.png"]
[voice storage="data1/ボイス/v_min0861.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「瑞穂が帰ってきたら、みんなまとめて協力してもらっちゃおうかな。一人でやれるとこまでやったけど、結構しんどいから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_0_04.png"]
小さく舌を出して笑う湊。その笑顔に心を掴まれそうになって……けれど。決定的なところから、動いてゆかない。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_1_14.png"]
写真を一枚ずつ切り替えて解説してくれる湊の横顔を見ながら、僕はひとつのことを思う。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_1_00.png"]
もう一度、ここに来るときまで時間を巻き戻したのなら……僕は、彼女のことを好きになっていたのかもしれないと。
[p]
[cm]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=1 page=fore visible=false]
[stopse channel="1"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[fx kind="effect" clear="def"]
[stopbgm]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/H08_04A.ks" target="*MAIN"]
