; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"チチキトク　スグカエレ\"|\"８月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/Y08_03A.ks" target="*MAIN"]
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
[position layer=0 page=back left=0 top=600]
[image layer=0 page=back storage="data2/画像/bg/bg12a.png"]
八月もなかばに差しかかり、いよいよ暑さがピークを迎えるころ。
[p]
[playse storage="data5/効果音/se765.ogg" channel="1"]
ほとんどの同級生が、国内外の避暑地で優雅な休暇を満喫しているころ。僕たち──通称「朝日班」は、フィリアコレクションに向けて、毎日のように桜屋敷あるいは学園に集まっていた。
[p]
[cm]
[cm]
[position layer=0 page=back left=0 top=$centery]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[msgshow]
[image layer=0 page=back storage="data2/画像/bg/bg18a.png"]
[position layer=1 page=fore left=$c_right top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"]
[position layer=3 page=fore left=$c_left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[playbgm storage="data1/音楽/bgm50.ogg"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj6419.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「ああもう、なんですの、この国の蒸し暑さったら。アルプスの涼やかな風が恋しいですわ」サロンは空調が効いて適温だと思うけれど、ユルシュール様には物足りないのだろうか。
[p]
[voice storage="data11/ボイス/v_asa4286.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もう少々、室温を下げた方がよろしいでしょうか？」
[p]
[faceimg file="朝日/ASA_F_1_0_04"]
本音をいえば、ルナ様のお体に障りそうだからこのぐらいでご勘弁いただきたいのだけど。主人の様子をうかがうと、視線がぶつかった。
[p]
[voice storage="data1/ボイス/v_lun6454.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ここは私の部屋じゃない。構わず好きにしろ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun6455.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……と言いたいところだが、構う必要はないぞ朝日。その女はただ不平をこぼしたいだけだ。温度を下げれば今度は寒いと言いだすに決まってる」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_05.png"]
[voice storage="data1/ボイス/v_ufj6420.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「な、なんですって！　つまりこのユルシュールが、フレキシブルに言を操る弁舌巧みな才女とでも言うつもり！？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[voice storage="data1/ボイス/v_lun6456.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言ってねえ言ってねえ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_03.png"]
[voice storage="data11/ボイス/v_asa4287.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様ってポジティブに怒るんですね」
[p]
[faceimg file="朝日/ASA_F_1_0_05"]
[voice storage="data1/ボイス/v_sbj6023.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ただの天然じゃない？」
[p]
[layopt layer=1 page=fore visible=false]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
[layopt layer=3 page=fore visible=false]
サーシャさんは首を傾けて苦笑した。
[p]
[voice storage="data1/ボイス/v_sbj6024.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ルナお嬢様のおっしゃる通りなのよ。うちの姫ったらちょっぴり退屈を催したものだから、誰かとお話がしたかっただけなの」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_sbj6025.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「もし瑞穂様や湊様がいらしたら、もうちょっと穏やかな滑り出しもあったのでしょうけど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa4288.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「相手がルナ様だけだと攻撃的なもの言いになっちゃうんですね」
[p]
[faceimg file="朝日/ASA_F_1_0_05"]
本当は仲いいのに。僕とサーシャさんはくすくす笑った。
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_sbj6026.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「瑞穂お嬢様と北斗が帰省中だから、しばらくこんな感じが続くかもしれないわね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa4289.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですね」
[p]
[faceimg file="朝日/ASA_F_1_0_04"]
班のみんなが頑張ってるのに自分だけ、なんて瑞穂様は気に病んでいらしたけど、彼女には花之宮としての公務があるのだから仕方がない。
[p]
[voice storage="data11/ボイス/v_asa4290.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様は、本当にお国へ帰らなくてよろしかったのですか？」
[p]
[faceimg file="朝日/ASA_F_1_0_00"]
ホームシックになるほどあの家に執着はありませんわ、とのことだったけれど。
[p]
[voice storage="data1/ボイス/v_sbj6027.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「私も長いことあのお嬢様に仕えてるから、本音と強がりの見分けぐらいは付くつもりよ。あの子はいま楽しくて仕方ないのね」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data11/ボイス/v_asa4291.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「桜屋敷での生活が、ですか？」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data1/ボイス/v_sbj6028.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「それもあるでしょうけど、何より服飾のお勉強が、よ。ああ見えて勤勉なんだから、うちのお姫さま」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
ああ見えて……っていう言い方は、貴族の従者として無礼が過ぎる気もするのだけど、サーシャさんが主人を自慢するその様はとても誇らしげだ。こういう主従の形もあるんだな、って思う。
[p]
[voice storage="data1/ボイス/v_sbj6029.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あら？　ところで、瑞穂お嬢様は京都なうとして……湊お嬢様は？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_07.png"]
[voice storage="data11/ボイス/v_asa4292.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、そういえば遅いですね」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
サーシャさんが来るちょっと前、ぶるぶる震える携帯電話を掴んで外へ出て行ったのだけど。
[p]
[voice storage="data1/ボイス/v_sbj6030.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ふふん？　オトコと長電話でもしてるのかしら」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa4293.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？　まさか」
[p]
[faceimg file="朝日/ASA_F_0_0_15"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
何故だか僕は、サーシャさんの冗談を笑って返せなかった。
[p]
[voice storage="data1/ボイス/v_sbj6031.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「そんな驚くことじゃないでしょ。あの子好きなオトコいるんだから、長電話ぐらいは」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_07.png"]
[voice storage="data11/ボイス/v_asa4294.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええっ」
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_1_0_17"]
何故だか僕は、不穏な焦燥感に駆られた。
[p]
[voice storage="data11/ボイス/v_asa4295.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だ、誰ですか、誰と長電話を……」
[p]
[faceimg file="朝日/ASA_F_1_0_12"]
[voice storage="data1/ボイス/v_sbj6032.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「湊様の想い人、オークラ・ユーセーだっけ？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_09.png"]
[voice storage="data11/ボイス/v_asa4296.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、ああ……そっか……」
[p]
[faceimg file="朝日/ASA_F_1_0_16"]
僕のことだ。何故だか僕は安堵していた。
[p]
[voice storage="data1/ボイス/v_sbj6033.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ふぅーん」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
そんな僕の百面相を、サーシャさんは大人の微笑で見守っていた。湊が戻ってきたのは、それから程なくしてだった。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[playbgm storage="data1/音楽/bgm02.ogg"]
[playse storage="data5/効果音/se233.ogg" channel="1"]
[voice storage="data1/ボイス/v_min6146.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やー諸君、長いこと席を外しちゃってメンゴメンゴ！」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
死語を振りまいてのご登場だった。
[p]
[voice storage="data1/ボイス/v_nan6038.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「失礼いたしました」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
名波さんも三歩後ろで小さく頭を下げる。
[p]
[voice storage="data1/ボイス/v_ufj6421.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「湊、遅いですわよ。貴女のせいで、私はルナに弁舌巧みな才女と罵られてしまいましたわ」
[p]
[faceimg file="ユルシュール/UFJ_F_1_0_05"]
[voice storage="data1/ボイス/v_min6147.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「メンゴメンゴ！　でもそれ誉められてるよ！」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_2_04.png"]
[voice storage="data1/ボイス/v_nan6039.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様、先ほどの件は……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_03.png"]
[voice storage="data1/ボイス/v_min6148.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「よーし、作業再開だ！　張りきってこー！　私、雑用だけど！」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_2_04.png"]
湊はいつにも増して元気だった。白々しいくらい元気だった。なにかあったのかな、と思ってしまう。
[p]
[voice storage="data1/ボイス/v_lun6457.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では湊、早速ですまないが──」
[p]
[faceimg file="ルナ/LUN_F_1_0_01"]
ルナ様は紙束の中からデザイン画を一枚引きぬいた。
[p]
[voice storage="data1/ボイス/v_lun6458.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「──こいつを職員室にいる八千代に見せて、感想を聞いてきてくれ」
[p]
[faceimg file="ルナ/LUN_F_1_0_00"]
[voice storage="data1/ボイス/v_nan6040.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「畏れながらルナ様、そのような雑務に湊お嬢様のお手を煩わせることはございません。どうぞこの七愛めにお申しつけください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_03.png"]
[voice storage="data1/ボイス/v_lun6459.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、湊に頼みたい。八千代の評を直接聞くことは、フィリアの生徒として得る物もあるはずだ」
[p]
[faceimg file="ルナ/LUN_F_1_0_00"]
[voice storage="data1/ボイス/v_min6149.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おっけー、お届け物なら柳ヶ瀬運輸にお任せだよーん！　ぶっとび～！」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[playse storage="data5/効果音/se112.ogg" channel="1"]
湊は死語を振りまきながら廊下へ飛びだしていった。やっぱりどこか白々しいように思える。
[p]
[voice storage="data1/ボイス/v_lun6460.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
そう感じたのは僕だけじゃなかったようだ。
[p]
[playbgm storage="data1/音楽/bgm01.ogg"]
[voice storage="data1/ボイス/v_lun6461.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「七愛。話したいことがあるなら話せ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_nan6041.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「は、ですが……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_lun6462.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「湊に口止めされてるのか？」
[p]
[voice storage="data1/ボイス/v_nan6042.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「いえ、明確には」
[p]
[voice storage="data1/ボイス/v_lun6463.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「みだりに他人のプライバシーへ踏みこむほど私は暇人じゃないが、君も湊も、なにか喉元に留めているのが傍で見ていてどうにも具合悪い。集中の妨げだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
例によってまたそんな憎まれ口を叩いてしまうのですね、お優しいルナ様。
[p]
[voice storage="data1/ボイス/v_ufj6422.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「お話しなさい、七愛。私たちは同じカマドウマを食した仲間ですのよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[voice storage="data1/ボイス/v_sbj6034.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「何かあったとしたら、湊お嬢様にかかって来た電話よね。誰からだったの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
みんなに心配されていると分かって、名波さんはためらいながらも口を開いた。
[p]
[voice storage="data1/ボイス/v_nan6043.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「柳ヶ瀬の奥様からです」
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[position layer=3 page=fore left=$center top=0]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_03.png"]
柳ヶ瀬夫人、すなわち湊のお母さま。ご主人ともども大蔵の家にいらしたことがあるから、僕も面識はある。二人とも気取ったところのない、大らかで明るいご夫妻だった。
[p]
[voice storage="data11/ボイス/v_asa4297.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは、どんなご用件で……」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data1/ボイス/v_nan6044.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「旦那様が過労でお倒れになったそうです」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data11/ボイス/v_asa4298.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[faceimg file="朝日/ASA_F_1_0_15"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=3 page=fore visible=false]
名波さんは説明した。
[p]
[cm]
[position layer=0 page=back left=0 top=720]
[image layer=0 page=back storage="data2/画像/bg/bg12a.png"]
幸い大事には至らなかったが、いまは検査入院として床に伏しているとのこと。しかし柳ヶ瀬運輸の業績不振など心労も重なって、目に見えて痩せほそってしまったらしい。近頃はひとりで大都会へ行ってしまった娘の話が増えたらしい。
[p]
[cm]
[cm]
[position layer=0 page=back left=0 top=$centery]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_sbj6035.ogg"]
[font color="#99ccff"]サーシャ[/font][r]「不幸中の幸いというべきかしらね。いまは夏休みだから、里に帰って元気な顔を見せてあげるといいわ」
[p]
[cm]
[position layer=0 page=back left=0 top=$centery]
[image layer=0 page=back storage="data2/画像/bg/bg18a.png"]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
珍しく真面目なことを言うサーシャさんの声は、まるで慈母のようだった。このひとは将来いいお母さん（お父さん？）になるなと思った。
[p]
[voice storage="data1/ボイス/v_nan6045.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「しかしお嬢様は電話口で、夏休みもショーに向けての準備で忙しいから、見舞いには行けないとおっしゃっていたんです」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa4299.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんな」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
たしかに、みんなで全力を出しきろうって誓いあったけど。
[p]
[voice storage="data1/ボイス/v_lun6464.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふん、半人前が一端の口を。湊が戻ってきたら帰省勧告を突きつけてやる。いいな？」
[p]
[faceimg file="ルナ/LUN_F_1_0_05"]
ルナ様が班員の同意を求めた。もちろん誰にも異論はなかった。
[p]
[voice storage="data1/ボイス/v_nan6046.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ありがとうございます、しかしそれだけではなく実は……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
不意に名波さんが僕の方を向いた。
[p]
[voice storage="data1/ボイス/v_nan6047.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「小倉さん、お願いがあります」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[voice storage="data11/ボイス/v_asa4300.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　え？　私？」
[p]
[faceimg file="朝日/ASA_F_1_0_16"]
一方的に怨敵と呼ばれて数ヵ月。僕に対してこんなにも神妙な名波さんを見たのは、これが初めてかもしれない。どんな願いでも叶えてあげようと思った。
[p]
[voice storage="data1/ボイス/v_nan6048.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あなたの親戚であるという、大蔵遊星……さんと連絡を取りたいのですが」
[p]
[voice storage="data11/ボイス/v_asa4301.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「無理です」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
それだけは叶えられない願いだった。つい考えるより先に答えが出てしまったけど、なぜここで突然その名が出たのだろう。理由だけでも聞いておこうと思ったそのとき、威勢よく扉が開かれた。
[p]
[playbgm storage="data1/音楽/bgm02.ogg"]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[voice storage="data1/ボイス/v_min6150.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ただいまー！」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_00.png"]
[position layer=3 page=fore left=$c_left top=0]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun6465.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「帰れ」
[p]
[faceimg file="ルナ/LUN_F_1_2_05"]
[voice storage="data1/ボイス/v_min6151.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんでっ！？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_07.png"]
[stopbgm]
[playse storage="data5/効果音/se137.ogg" channel="1"]
帰省勧告は言葉が足らなすぎて、ただのいじめだった。
[p]
[voice storage="data11/ボイス/v_asa4302.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊お嬢様、すぐにでも帰省なさってください」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
[voice storage="data1/ボイス/v_min6152.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「へ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_07.png"]
[voice storage="data1/ボイス/v_nan6049.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「申し訳ございません。実は皆さまに、旦那様の件をご報告させていただきました」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[voice storage="data1/ボイス/v_min6153.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「七愛っ……！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_05.png"]
[voice storage="data1/ボイス/v_lun6466.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、責めるな。七愛は私の命令を拒否できなかったまでだ」
[p]
[faceimg file="ルナ/LUN_F_1_0_08"]
[voice storage="data1/ボイス/v_nan6050.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「いいえ、この[ruby text="とが"]咎[/ruby]は命をもって償います」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_04.png"]
名波さんは床に坐して介錯を待っていた。
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj6423.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そんなことより、湊！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
そんなこと呼ばわりでスルーされたけれど。
[p]
[voice storage="data1/ボイス/v_ufj6424.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あなた、勘違いも甚だしくてよ。この天才ユルシュールが率いる優秀な我が班は、数日ばかり一人二人の欠員が出たところでどうということはありませんわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[voice storage="data1/ボイス/v_sbj6036.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「そうよ、湊お嬢様。貴女の不在期間は、うちのユルシュール様が馬車馬のように働きますもの」
[p]
[image layer=3 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_ufj6425.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「えっ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
[voice storage="data1/ボイス/v_sbj6037.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「えっ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_07.png"]
[voice storage="data11/ボイス/v_asa4303.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そこは私が馬車馬のように働きますので」
[p]
[faceimg file="朝日/ASA_F_1_0_05"]
[voice storage="data1/ボイス/v_lun6467.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「分かったか、湊。分かったらもう一度言う。帰れ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_03.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data1/ボイス/v_min6154.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たはは、みんなありがとね」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_03.png"]
[voice storage="data1/ボイス/v_min6155.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でも、だいじょぶだよ。ただの検査入院だって言うし。団結力が売りの朝日班なのに、私だけ何日も休むわけいかないよ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_lun6468.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「湊だけじゃない、瑞穂も帰省してる」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_lun6469.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、そうだな。君が帰省を拒むほど、すでに帰省してここにいない瑞穂を悪者扱いすることになるな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_min6156.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「み、瑞穂は仕方ないよ、事情があったんだもん」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_03.png"]
[voice storage="data1/ボイス/v_lun6470.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そう言うなら、君のそれだって事情だ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_min6157.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、そっか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_01.png"]
[voice storage="data1/ボイス/v_min6158.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……いやいやいや、じゃなくて。瑞穂の家には昔からの伝統とか、土地のしきたりとかあるんだもん」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_03.png"]
[voice storage="data1/ボイス/v_min6159.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でも、うちのお父さんのは、極論ただ娘に逢いたいってだけもん」
[p]
[voice storage="data11/ボイス/v_asa4304.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊お嬢様」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
[voice storage="data11/ボイス/v_asa4305.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「逢いたいと言ってくれる親がいるのは、とても幸せなことですよ。親孝行はできるうちに沢山しておくべきです」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
僕は本心を語った。
[p]
[voice storage="data1/ボイス/v_min6160.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん……そうだね……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_06.png"]
[voice storage="data1/ボイス/v_lun6470a.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まだごちゃごちゃと面倒を言うようなら、私もいよいよ『湊がいたところで役に立つことはない』などと非情を口にしなければならなくなる。君は私まで悪人にしたいのか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[faceimg file="ルナ/LUN_F_1_2_05"]
[voice storage="data1/ボイス/v_min6162.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「…………」湊はしばらく黙りこんでいたけど、やがてはっきりした声で言った。
[p]
[voice storage="data1/ボイス/v_min6163.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「みんな、ありがとう。だけどルナ、もうひとつ我儘を言わせて」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_1_00.png"]
[voice storage="data1/ボイス/v_lun6471.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_min6164.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日を貸して。お父さんはこの子にも逢いたがってるの」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_01.png"]
[voice storage="data11/ボイス/v_asa4306.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？」
[p]
[faceimg file="朝日/ASA_F_1_0_16"]
突然のことに僕は驚いた。しかし僕以上に目を丸くしたのが名波さんだ。
[p]
[voice storage="data1/ボイス/v_nan6051.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様？　あの、それは……」
[p]
[faceimg file="名波七愛/NAN_F_0_0_03"]
[voice storage="data1/ボイス/v_min6165.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あとで説明する」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_02.png"]
[voice storage="data1/ボイス/v_nan6052.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「は、はい……」
[p]
[faceimg file="名波七愛/NAN_F_0_0_02"]
だけど主人に制されて、ふたたび三歩後ろへ戻った。
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
僕は湊に目配せした。どういうこと？彼女も僕を見ていた。そういうこと。
[p]
[voice storage="data1/ボイス/v_lun6472.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日か……ふぅー……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
ルナ様は長い息をついていた。
[p]
[voice storage="data1/ボイス/v_lun6473.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「パタンナーを持っていかれるのは正直厳しいところだが、事情が事情だからな」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
[voice storage="data1/ボイス/v_ufj6426.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですわね。帰ってきたらその分、朝日には馬車馬のように働いていただかないと」
[p]
[faceimg file="ユルシュール/UFJ_F_1_1_05"]
[voice storage="data1/ボイス/v_lun6474.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……だそうだ。朝日、あとは君が決めろ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data11/ボイス/v_asa4307.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、私はルナ様にお仕えする身ですから……」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data1/ボイス/v_lun6475.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「[ruby text="やすみ"]休暇[/ruby]を取ればその限りではない。[ruby text="ひと"]他人[/ruby]のせいにするな、自分の意思で選べ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa4308.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
ルナ様は興味のなさそうな表情だった。だけどこの数ヵ月を共に過ごしてきて、彼女の表には出にくい心情を幾度か垣間見てきた。だから分かる。本心では僕に残ってほしいと思っている。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[layopt layer=4 page=fore visible=false]
僕はまぶたを下ろして深く呼吸した。彼女は「選べ」と言った。ルナ様か、湊か。自らの心に向きあったとき、最初に浮かんだのは──
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_00.png" opacity=$80]
──湊だった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg18a.png"]
[layopt layer=4 page=fore visible=false]
[voice storage="data11/ボイス/v_asa4309.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、すみません。二日ほど休暇を申請させてください」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
僕は選択の結果を告げた。
[p]
[voice storage="data11/ボイス/v_asa4310.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は湊お嬢様に随伴いたします」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
[voice storage="data1/ボイス/v_lun6476.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……了解した」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png" opacity=$FF]
返答は苦笑混じりの一言だけだった。何に対して笑ったんだろう。ルナ様を選ばなかった僕が、その理由を知ることはないような気がした。
[p]
[cm]
[position layer=0 page=back left=0 top=600]
[image layer=0 page=back storage="data2/画像/bg/bg12a.png"]
[layopt layer=4 page=fore visible=false]
[stopbgm]
それからしばらくして。湊が洗面所へ行くと言って席を立ったので、僕もちょっとの間を置いて後を追った。
[p]
[cm]
[cm]
[position layer=0 page=back left=0 top=$centery]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[voice storage="data1/ボイス/v_min6166.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やっぱり来てくれた」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_1_1_04"]
角を曲がったところで彼女が待っていた。
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_04.png"]
話したいことがあるのは同じだったんだろう。
[p]
[voice storage="data1/ボイス/v_min6167.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「とりあえず、ありがと。ゆうちょが来てくれるなら、お父さんも喜ぶよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_00.png"]
[voice storage="data1/ボイス/v_min6168.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いちばん喜んでるのは私だけど、なんて言ったら不謹慎かな」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_02.png"]
[voice storage="data11/ボイス/v_asa4311.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……どうかな……」
[p]
[faceimg file="朝日/ASA_F_1_0_02"]
正直に言えば、僕も喜んでいる部分はあった。このあいだ湊の故郷の話を聞いて、いつか一緒に行ってみたいなんて思っていたから。
[p]
[voice storage="data11/ボイス/v_asa4312.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「おじさんは本当に大丈夫なの？」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data1/ボイス/v_min6169.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん、それは全然。過労と心労は事実だろうけど、会社の規模を小さくする決心がついたら元気になって、もう毎日病院食おかわりしてるって」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_00.png"]
[voice storage="data11/ボイス/v_asa4313.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうなんだ、よかった……」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data1/ボイス/v_min6170.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でも、ゆうちょが親孝行しろって言ってくれたから、ちょっと娘のかわいい顔見せ行ったる」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_2_04.png"]
湊は白い歯を覗かせてにっかり笑った。
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
その笑顔は事実かわいくて、事実ひとを元気にする力があると思った。
[p]
[voice storage="data1/ボイス/v_min6171.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でもあのひと、本当は私よりゆうちょの顔を見たいんだよ、どーせ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_03.png"]
[voice storage="data11/ボイス/v_asa4314.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……それで、その件なんだけど」
[p]
[faceimg file="朝日/ASA_F_1_0_07"]
僕は湊の冗談を受けとめてから、気になっていたことを訊ねた。
[p]
[voice storage="data11/ボイス/v_asa4315.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうしておじさんは、子供のころ何度か顔を合わせただけの僕に、いまそこまで会いたがってるの？」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data1/ボイス/v_min6172.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それは……うん、まあ、会えば分かると思う。直接聞いて」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_02.png"]
[voice storage="data11/ボイス/v_asa4316.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふーん？　わかった」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
思えば陽気でおしゃべり好きなひとだった。単にわいわい昔話をしたいだけかもしれない。しかし問題はここからだ。
[p]
[voice storage="data11/ボイス/v_asa4317.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、聞くまでもないことだけど……僕は大蔵遊星として湊の実家へ行くんだよね？」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
当然だ。湊の家族が会いたがってるのはかつて会った懐かしい男の子であって、小倉朝日なんて名乗る知らない女じゃない。
[p]
[voice storage="data1/ボイス/v_min6173.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_02.png"]
当然のことなのに、湊の返事も歯切れが悪い。問題があると彼女も分かっているんだ。僕はさらに聞いた。
[p]
[voice storage="data11/ボイス/v_asa4318.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「帰省には名波さんも？」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data1/ボイス/v_min6174.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん……できれば……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_01.png"]
僕は大蔵遊星として湊の家族に会う。しかし名波さんの前では小倉朝日でいなければならない。それは難題だ。
[p]
[voice storage="data1/ボイス/v_min6175.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「今回のことでいちばん心配してくれたのはあの子だし、それでなくてもずっと私のそばにいてくれたのに、こういうときだけ仲間外れって言うのはちょっと……」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_1_00.png"]
[voice storage="data1/ボイス/v_min6176.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それに、なんか……なんて言ったらいいか分かんないけど……誰かいてくれないと、本当にただ好きな男の子と二人きりで旅行するみたいになっちゃうし……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_12.png"]
[voice storage="data11/ボイス/v_asa4319.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、えっと、うん、そっか、そうかもね」
[p]
[faceimg file="朝日/ASA_F_1_0_20"]
最近ちょっと変だ。前にも増して、湊から好きって言われると体が熱くなる。たしかに僕も、こんな状況で浮かれてたら、それこそ湊のお父さんに対して不謹慎だ。
[p]
[voice storage="data11/ボイス/v_asa4320.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そろそろ潮時なのかな」
[p]
[faceimg file="朝日/ASA_F_1_0_03"]
[voice storage="data1/ボイス/v_min6177.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えっ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_07.png"]
[voice storage="data11/ボイス/v_asa4321.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「名波さんには、そろそろ僕の秘密を明かした方がいいのかもしれない」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
僕の提案に、湊は口を開けて固まった。
[p]
[voice storage="data11/ボイス/v_asa4322.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どのみち不審がられてると思うんだ。おじさんは大蔵遊星に会いたいって言ったのに、湊は小倉朝日を連れて行く……名波さんにしてみれば、この時点ですでに話が合わないもん」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
[voice storage="data1/ボイス/v_min6178.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それは、そうなんだけど……でも」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_03.png"]
[voice storage="data11/ボイス/v_asa4323.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「不慮の事態でうっかりばれちゃうぐらいなら、こっちから打ちあけた方がまだましだと思う」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
いままでさんざん騙してきて、いまさら誠意がどうこう言える問題でもないだろうけど。でも、だからこそ。
[p]
[voice storage="data11/ボイス/v_asa4324.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕はこれからもずっと、湊と一緒にいたいって思ってる。だから湊と一緒にいる名波さんとも、誠実に向きあいたいんだ」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
[voice storage="data1/ボイス/v_min6179.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、そうなんだ……ありがと……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_17.png"]
湊は俯いて縮こまってしまった。
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_12.png"]
[voice storage="data1/ボイス/v_min6180.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん……そう言ってくれるなら、私も嬉しいけど……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_14.png"]
[voice storage="data1/ボイス/v_ufj6427.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あなた方なにしてますの、こんなところで」
[p]
[faceimg file="ユルシュール/UFJ_F_1_1_03"]
[voice storage="data11/ボイス/v_asa4325.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うわああああっ！」
[p]
[font size="30:30"]
[faceimg file="朝日/ASA_F_1_0_17"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_17.png"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
突然の乱入者によって極秘会議は中断された。
[p]
[font size="24:24"]
[layopt layer=4 page=fore visible=false]
だけど、なにか小さな一歩を踏みだした気がする。そのあとユルシュール様を交えて三人でお手洗いへ向かう途中、僕と湊は何度か視線を絡めてこっそり頬笑み合った。なんだろう、なんか、楽しいなあ。
[p]
[voice storage="data1/ボイス/v_ufj6428.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日、ニヤニヤしてどこ行きますの。そちらは男子トイレですわよ」
[p]
[position layer=5 page=fore left=$center top=0]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
[voice storage="data11/ボイス/v_asa4326.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「きゃあああ！」
[p]
[faceimg file="朝日/ASA_F_1_0_33"]
せめて悲鳴には女の子らしさを盛ってみました。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg01c.png"]
[layopt layer=5 page=fore visible=false]
桜屋敷に戻って、みんなで夕食をいただいたあと。部屋へ戻る前、僕は他のひとの目を盗んで、そっと湊に目配せした。昼間の続き、話す？彼女は待っていたように頷いた。うん、おっけー！だからお屋敷がまどろみに包まれるころ、僕は湊の部屋を訪れた。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg01d.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4327.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「朝日です。湊お嬢様、いらっしゃいま……」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg06d.png"]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_nan6053.ogg"]
[font color="#99ccff"]おぞましい声[/font][r]「どええええええええええっ！？」
[p]
[font size="36:36"]
[stopbgm]
その瞬間、ドアの向こうでから只ならぬ悲鳴がほとばしった。
[p]
[font size="24:24"]
[voice storage="data11/ボイス/v_asa4328.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「みなとっ！？」
[p]
[faceimg file="朝日/ASA_F_5_0_10"]
[playbgm storage="data1/音楽/bgm33.ogg"]
かつての血がたぎる──脳裏で元傭兵のイワノフ先生がＧＯと叫んだ。
[p]
[fx kind="effect" file="effect/effect01" motion="ドクン"]
[image layer=13 page=fore storage="data2/画像/effect/ノイズa.png"]
[playse storage="data5/効果音/se828a.ogg" channel="1"]
[fx kind="effect" file="effect/effect01" motion="横衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se233.ogg" channel="2"]
ぼくは右足でドアを蹴破り、左足で中へ踏みこむ。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg09c.png"]
[voice storage="data11/ボイス/v_asa4329.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「湊っ！　だいじょう──」
[p]
[faceimg file="朝日/ASA_F_5_0_10"]
[voice storage="data11/ボイス/v_asa4330.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「──ぶ？」
[p]
[layopt layer=13 page=fore visible=false]
[position layer=1 page=fore left=$c_right top=0]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_08.png"]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_07.png"]
[faceimg file="朝日/ASA_F_5_0_16"]
[stopbgm]
あれ……？押し入った先は、女子ふたりの和やかなティーパーティーだった。
[p]
[voice storage="data1/ボイス/v_min6181.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「び、びっくりしたぁ……どうしたの、突然」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_07.png"]
[playbgm storage="data1/音楽/bgm22.ogg"]
[voice storage="data11/ボイス/v_asa4331.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いや……てっきり非常事態かと思って、つい……ものすごい声がしたから」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_min6182.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ああ、それ七愛。ちょっと話してたら、びっくりさせちゃって」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_00.png"]
[voice storage="data11/ボイス/v_asa4332.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「へえ、どんな話？　ですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
さりげなく敬語を付けたしながら、名波さんの前にちょこんと座る。彼女はホラー映画のクリーチャーみたいな顔で微動だにしなかった。代わりに湊が答えた。
[p]
[voice storage="data1/ボイス/v_min6183.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「昼間の話」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
[voice storage="data11/ボイス/v_asa4333.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「昼間？　っていうと……」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
名波さんがこれほどのショックを受ける話。だらだらだら。嫌な汗が出た。
[p]
[voice storage="data11/ボイス/v_asa4334.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ひょっとして……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_min6184.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たはは、七愛ったら誘導尋問が上手くてさー……私も昼間ゆうちょがああ言ってくれたのが嬉しかったもんで、ついついヒント出しすぎちゃったよね。メンゴメンゴ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
[voice storage="data11/ボイス/v_asa4335.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ええええっ！？」
[p]
[faceimg file="朝日/ASA_F_5_0_15"]
がしっ──
[p]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_l_0_0_08.png"]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_07.png"]
[stopbgm]
[playse storage="data5/効果音/se117.ogg" channel="1"]
──恐ろしい形相の名波さんに頭頂を鷲掴みされた。
[p]
[voice storage="data11/ボイス/v_asa4336.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ひいっ！」
[p]
[faceimg file="朝日/ASA_F_5_0_17"]
[playbgm storage="data1/音楽/bgm31.ogg"]
殺意の滲んだおぞましい眼光が光る。脳裏でイワノフ先生もぶるぶる震えていた。
[p]
[voice storage="data1/ボイス/v_nan6054.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「大蔵遊星……」
[p]
[voice storage="data11/ボイス/v_asa4337.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は……いや、えっと……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
思わず返事をしそうになって途惑った。
[p]
[voice storage="data1/ボイス/v_nan6055.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様のお心を奪った、真の怨敵……その名は大蔵遊星ェェェ……」
[p]
[voice storage="data1/ボイス/v_nan6056.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「貴様だったのかああああああああ！」
[p]
[font size="30:30"]
[fx kind="effect" file="effect/effect01" motion="振動継続" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_l_0_0_09.png"]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
[playbgm storage="data1/音楽/bgm21.ogg"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4338.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「きゃああああああ！！」
[p]
[fx kind="effect" file="none"]
[faceimg file="朝日/ASA_F_5_0_35"]
らしさ、かなり盛ってみました。
[p]
[font size="24:24"]
頭皮、もといウィッグをズルッと持ってかれちゃって台無しだったけど。
[p]
[playse storage="data5/効果音/se215.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4339.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あわわわわ」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_17"]
[voice storage="data1/ボイス/v_nan6057.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「なにか……言いのこすことはあるか……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_l_0_0_08.png"]
[voice storage="data11/ボイス/v_asa4340.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、えっと……」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_17"]
僕は夏らしくサッパリしてしまった頭で必死に考える。何も思いつかなかった。
[p]
[voice storage="data11/ボイス/v_asa4341.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「メンゴメンゴ」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_06"]
[voice storage="data1/ボイス/v_nan6058.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「キエエエエエェェェ──ッ！！」
[p]
[font size="36:36"]
[fx kind="effect" file="effect/effect01" motion="振動継続" shake="1" shake="1"]
[image layer=0 page=back storage="data2/画像/bg/bg09c.png"]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_l_0_0_09.png"]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_08.png"]
[stopbgm]
ぶっとばされました。
[p]
[font size="24:24"]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[fx kind="effect" file="none"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se010.ogg" channel="1" loop="true"]
[cm]
[cm]
[layopt layer=13 page=fore visible=false]
[stopse channel="1"]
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
[jump storage="scenario/本編/Y08_03A.ks" target="*MAIN"]
