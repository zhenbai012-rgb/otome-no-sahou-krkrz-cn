; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"対面\"|\"１１月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U11_03B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg14b.png"]
[cm]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4089.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「失礼いたします。事前にお約束をいただきました小倉朝日です」
[p]
[voice storage="data1/ボイス/v_aeo3261.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「入れ」
[p]
[faceimg file="大蔵衣遠/AEO_F_0_0_01"]
ここのところ、ずっと製作に掛かりきりだったから、放課後が訪れた頃は日が暮れていることに気付かなかった。朱色の光が降りそそぐ中、お互いに顔を見て頷きあう。僕も緊張しているし、ユーシェの顔も固い。だけどお互いの緊張を半分ずつ受けもてば、最初の一歩目を強く踏みだせる気がした。
[p]
[voice storage="data11/ボイス/v_asa4090.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「失礼します――」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg15b.png"]
[playse storage="data5/効果音/se234.ogg" channel="1"]
学院長室の奥に座る兄は薄く笑いながら部屋へ入ってきた僕たちをまっすぐに見ていた。
[p]
[playbgm storage="data1/音楽/bgm34.ogg"]
そこに意外なものを見たという様子は少しもない。やはり僕が遊星だと知っていたんだ。
[p]
[voice storage="data11/ボイス/v_asa4091.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「――昨日、桜小路ルナ様が申しあげた件についてお話に伺いました……」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[stopse channel="1"]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo3262.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クッ……」久しぶりに見る兄の姿は嫌になるほど変わっていなかった。この半年弱の間に、もしかしたら天変地異が起こって丸くなっていないか、なんて期待もしたけど、そうやすやすと奇跡は起こらないみたいだ。
[p]
[voice storage="data1/ボイス/v_aeo3263.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クハッ、クハハハハハ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3264.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クァハ！　クァハハハハハハハァ！　遊星！　なんだそのみっともない格好は！」遠目からだったり後ろ姿なら誤魔化せたかもしれないけれど、正面から向きあってしまえば隠すことなど不可能だった。
[p]
[voice storage="data1/ボイス/v_aeo3265.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クハァ……貴様が第一声でどう出るか楽しみにしていたが、まだ女を演じようとするとはな。やはり貴様は愚かなる弟だ、遊星」
[p]
[voice storage="data11/ボイス/v_yuu1021.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい。私はお兄様の言うとおり愚か者です。ですからこのような行為も別段、恥と思わなくなりました」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_aeo3266.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ほう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data11/ボイス/v_yuu1022.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「たとえば私が大蔵遊星としての風体を整え、賢い真似をしてこの部屋を訪れたとしても、お兄様は私を小倉朝日ではないと追いだし、後日、今と同じ格好で現れる私を嗤い、二重に愉しむつもりであったでしょう」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data11/ボイス/v_yuu1023.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「愚か者には愚か者の格好で充分です。このような姿でお話させていただくことをお許しください」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_aeo3267.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「なるほど、雌犬の子は自らの毛を斑に扮することで憐れみを誘い生きてきたか。嘲られるのも一つの才能なら、貴様の滑稽さは認めざるを得まいよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
僕の髪の先から足の爪先までを兄の視線がなめていった。
[p]
[voice storage="data1/ボイス/v_aeo3268.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だが遊星、何らかの間違いであろうと、貴様にも大蔵の血が流れていることを思いだすと、その滑稽さを目の当たりにしていては身の毛が弥立つ。気色の悪い偽の髪の毛を今すぐ取れ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu1024.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
僕は兄の言葉に従いウィッグに手を当てた。
[p]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「…………」
[p]
[voice storage="data1/ボイス/v_aeo3269.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「いや、やはりそのままでいろ。取る必要はない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data11/ボイス/v_yuu1025.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「は？」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data1/ボイス/v_aeo3270.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「貴様はあの女に生き写しの如く容姿が似てきた。その姿は雌犬の哀れさを連想させる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data1/ボイス/v_aeo3271.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「大蔵の血族としてより、あの女の産みおとした生き物だと思えば、俺の不快さも多少は和らぐ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu1026.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい。かしこまりました」
[p]
[faceimg file="朝日/ASA_F_0_0_03"]
兄の狙いはわからないけど、逆らう必要もないと思ったので、このままでいることにした。
[p]
[voice storage="data11/ボイス/v_yuu1027.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そういえば、りそなに電話が繋がりませんでしたが……」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data1/ボイス/v_aeo3272.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「あの愚かなる妹の協力なしに、貴様がその格好で入学などできるわけがないだろう。貴様がここへ来るまで連絡ができないよう、携帯電話は取りあげてある」なるほど……りそなは兄に相当責められたんだろうな。
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data1/ボイス/v_aeo3273.ogg"]
[font color="#99ccff"]大蔵衣遠[/font][r]「さて、貴様の供は二人か。この時点で驚いていないということは、貴様の性別は最初から知っていたということになるな。乳臭い子どもは取るに足らないが……」
[p]
[position layer=1 page=fore left=1090 top=0]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[position layer=2 page=fore left=$left top=0]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[position layer=3 page=fore left=$center top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[voice storage="data1/ボイス/v_aeo3274.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「もう一人はおまえか……この学院にいるのは知っていたが、まさか愚かなる弟とつるんでいたとはな」
[p]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
え？
[p]
[voice storage="data11/ボイス/v_yuu1028.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「サーシャさんは兄の知りあいだったんですか？」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_sbj3166.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「知りあいねえ……もうちょい深い関係よねえ？　他人の人生変えたくらいには」
[p]
[voice storage="data1/ボイス/v_aeo3275.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺とおまえの間に利害で語られる以外の関係などを作るな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data11/ボイス/v_yuu1029.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あの、それはどういう……」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data1/ボイス/v_aeo3276.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「愚かなる弟よ。いま貴様と過去の話などするつもりはない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo3277.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「本題へ移る。その必要がなければここから出ていくといい」兄とサーシャさんの関係は気になるけど、その話の間に自分の気勢が殺がれるのは僕としても本意じゃない。改めて覚悟を決め、目の前の兄の顔を正面から見た。
[p]
[voice storage="data11/ボイス/v_yuu1030.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「用件は一つです。ここにいるユルシュール＝フルール＝ジャンメールさんのショーへの参加を認めてください」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_aeo3278.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「うン？　誰が参加を認めないと言った？　当学院の生徒には、漏れなく平等な参加の機会を与えているはずだが？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data11/ボイス/v_yuu1031.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕たちの班は桜小路ルナさんの衣装をショーに出す予定です」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_aeo3279.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「あの女の作品か。楽しみにしている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu1032.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい。桜小路さんの作品は、この学院のショーを大いに盛りあげてくれると思います」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data11/ボイス/v_yuu1033.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ですが、それに劣らずここにいる彼女の作品も素晴らしいデザインです。どうか同時に参加することを認めてもらえないでしょうか」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_aeo3280.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それは俺の関知するところではないな。貴様たちが内輪で決めればいいことだ。今回のショーに参加できるのは、どちらか一つだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data11/ボイス/v_yuu1034.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「一着に限定することの意味が感じられません。複数の衣装を舞台に出して、何の問題があるのでしょうか」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_aeo3281.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それは学院長の俺が決めるべきことで、貴様が口を出すことではない……が、あえて答えてやるとすれば、自分たちの衣装の中で一番良いと思えるコーディネートの力を見る為だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
たとえ思いつきでも、学院長である兄にある程度まっとうな理由を付けられては反論のしようがない。
[p]
[voice storage="data11/ボイス/v_yuu1035.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「今回のコレクションの規定が渡されたときには存在しないルールでした」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
[voice storage="data11/ボイス/v_yuu1036.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「最初からその条項が規定に盛りこまれていれば、桜小路さんとジャンメールさんは別の班として参加していたかもしれません。これは学院側のミスではないでしょうか？」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
[voice storage="data1/ボイス/v_aeo3282.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「貴様たちの目的は舞台へ上がることか？　一番優れた衣装をショーに出したいというのなら、最初から貴様の班員全員が納得するデザインをこの女が描けば良かっただけの話だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo3283.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「先ほども言ったが、それは貴様たちが内輪で決められるレベルの話だ。こちらが規定を変える必要はない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
わかってはいたけど、兄は僕の考える理責め程度には「学院長」という権限を盾にした無茶な反論を幾つも用意していた。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
このまま僅かな理を探したところで、兄が認める気配はない。
[p]
[voice storage="data1/ボイス/v_aeo3284.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それと遊星、どうやら大切なことを忘れているようだが、貴様は当学院に『女性』として登録されている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo3285.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「この重大な違反を桜小路は知っているのか？　ショーへの参加が一着二着などという問題ではない。場合によっては貴様らの参加取り消し、桜小路への罰則も考えられる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
[voice storage="data1/ボイス/v_aeo3286.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「むろん貴様の退学は前提だがな。その上にどれだけ負荷を付けるかという話だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj4092.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そんな！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_08.png"]
ユーシェが悲鳴をあげた。自分が参加するしないの問題が、こんな話に発展するとは思っていなかったんだろう。
[p]
[voice storage="data11/ボイス/v_yuu1037.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「たとえ罰則があったとしても、それは私の起こした問題に関わることであって、あなたが気にかけることではありません」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_ufj4093.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですが、遊星さんが退学というだけでも……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_05.png"]
明らかに親密な相手に向けられた今の表情と声を兄が聞き逃すはずもない。彼はニヤリと頬を歪ませた。
[p]
[voice storage="data1/ボイス/v_aeo3287.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ほう？　貴様らは交際でもしていたのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data1/ボイス/v_aeo3288.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「なるほど、道理でよく躾たはずの貴様が、俺によく刃向かってみせるものだと思っていた。恋愛は人間を馬鹿にするというが、今の貴様たちが正にそうだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_sbj3167.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「変わんないわねえー。あんた言ってることが昔と同じじゃない。恋愛感情があるから人間は性に対して高尚でいられんのって前から言ってんでしょ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_sbj3168.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「子孫繁栄の為だけにセックスすんなら動物でもできんのよ。あ、あんたできないっけ不能だから。じゃ、動物以下だわ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
喧嘩をしても不快な表情を見せないサーシャさんが、兄に対しては明らかに挑発的な態度をしてみせた。
[p]
[voice storage="data1/ボイス/v_aeo3289.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「いま俺を挑発する意味はないと思うが？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data1/ボイス/v_sbj3169.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「や、挑発じゃなくて、これ本音垂れながしただけだから。メンゴメンゴ。お詫びにセックスしてやろうか？　あんたの不能のソレ勃たせてやるよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
[voice storage="data1/ボイス/v_aeo3290.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クク、残念だが俺は、大蔵家の血統を守ること以外に性行為の理由を持たない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_sbj3170.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「これだから不能は……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3291.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「性行為には危険が付きまとう。得られる快感よりもデメリットの方が遥かに大きい。その結果がそこにいる雌犬の子だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
兄らしい考え方だ。性欲を簡単に自制するだけの精神力をこのひとは持ちあわせている。
[p]
[voice storage="data1/ボイス/v_aeo3292.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「快感を得たいだけなら、現代においては他にいくらでも方法がある。損得を考えれば、性行為や恋愛行為は時間的、金銭面、体力的な面でデメリットが多すぎる」
[p]
[voice storage="data1/ボイス/v_aeo3293.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「恋愛が精神的に高尚だと？　損得を図ることのできない人間こそが、俺は下等だと思うがなクハハハハ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_05.png"]
兄は僕とユーシェを見比べて笑った。まるでいま正に性行為中の家畜を見るような目をしていた。
[p]
[voice storage="data11/ボイス/v_yuu1038.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「では衣遠兄様。もしも彼女がショーへ出ることで、お兄様にメリットが生ずるのであれば、参加を認めていただけるでしょうか」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_aeo3294.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
兄の説に乗った上での発言。それは意外にも彼の興味を引くことができた。珍しく兄の機嫌が良くなった。ちょうどいい話の流れだ。勝負をかけるならいまだと思った。
[p]
[voice storage="data11/ボイス/v_yuu1039.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お兄様は才能のない私が、過ぎた夢を持つことに腹を立てておいでです」
[p]
[faceimg file="朝日/ASA_F_0_0_03"]
[voice storage="data1/ボイス/v_aeo3295.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「その通りだ。屑は屑らしく身のほどを弁えろ、愚かなる弟よ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data11/ボイス/v_yuu1040.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ではこれでいかがでしょう。彼女の衣装が最優秀賞を取れなかった場合は、私はお兄様の言うことに何でも従うことにいたします」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_aeo3296.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それはメリットではないな。俺は元々そのつもりで貴様を日本へ連れてきたが、まるで役に立たないが故に愚かなる妹のお守りを任せた」
[p]
[voice storage="data1/ボイス/v_aeo3297.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だがそれすら満足にこなせなかった。そんな貴様が、俺の為に僅かでも役に立てると本気で思ったのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu1041.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい。今のままでは満足なお役には立てません」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data11/ボイス/v_yuu1042.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ですから再度教育を授けていただき、お役に立てるようになるまでは幼年時代を過ごした屋根裏部屋にて自活して暮らしたいと思います」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_aeo3298.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ほう……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_07.png"]
兄の目に興味が湧いたようだった。
[p]
[voice storage="data11/ボイス/v_yuu1043.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ショーへの参加を認めていただいたにも関わらず、最後に与えられた機会の場でさえも醜態を晒すのであれば、大人しく実家へ戻ります」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data11/ボイス/v_yuu1044.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そうすればお兄様の目に付くこともなく、そのお心を煩わせることもなく、ただ大蔵家の為に尽くせるかと思います」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_ufj4094.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それはどういうことですか？　負ければ遊星さんと私が二度と会えないということですか？　そんな条件を付けるくらいなら、私はショーに出なくても構いません！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_07.png"]
[voice storage="data1/ボイス/v_ufj4095.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「たとえ退学になろうと、他に参加できる賞やコンテストはいくらでもあります。今回に拘る必要はありません」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_05.png"]
兄は焦るユーシェの姿を愉しそうに見ていた。学生なりに悩み苦しんでいる僕たちという見世物に、彼は興味を持ってくれているようだ。
[p]
[voice storage="data1/ボイス/v_aeo3299.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「この女はこう言っているが、どうする遊星？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data11/ボイス/v_yuu1045.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「説得します。今すぐには無理かもしれませんが、これからよく話しあいます」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
[voice storage="data1/ボイス/v_aeo3300.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ふン……だが、貴様の言葉だけでは不安が残るな。俺は貴様もその乳臭い女も信用していない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
兄はしばらく考えた。そして彼なりの理論が完成したみたいだ。
[p]
[voice storage="data1/ボイス/v_aeo3301.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ならばこの女が条件を飲みたくなるようにしてやろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo3302.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「自ら明かしてしまった場合に責任は取らないが、もし最優秀賞を本当に取れるのであれば、在学中の三年間は女として遊星を扱ってやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data1/ボイス/v_ufj4096.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……え？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_07.png"]
[voice storage="data1/ボイス/v_aeo3303.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「女子校に男をメイドとして登録した桜小路の責任も問わない」
[p]
[voice storage="data1/ボイス/v_aeo3304.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それがこの女の一番の望みだろう？　この男と卒業までいられるのなら、条件として悪くないはずだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
これには少し僕も驚いた。せいぜいがショーまでの間は在学を認める程度の話だと思っていたのに。
[p]
[voice storage="data11/ボイス/v_yuu1046.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「随分と破格の条件ですが……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
[faceimg file="朝日/ASA_F_0_0_16"]
[voice storage="data1/ボイス/v_aeo3305.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「桜小路の衣装より優れているものを作れると言ったな？　それだけの才能が本当にあるのなら、この女は俺が期待していないのとは裏腹に、人類の宝ということになる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
兄の才能至上主義は、たとえ現段階で見下している相手でも、可能性があればその対応は寛大だった。
[p]
[voice storage="data1/ボイス/v_aeo3306.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それと遊星、貴様の才能ももう一度だけ試してやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3307.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「衣装製作に参加するのは、貴様たち二人のみだ。他の人間の協力は認めない。その上で最優秀賞が取れるのであれば、貴様にも才能があるということになる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu1047.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「二人……サーシャさんの参加は認められませんか」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data1/ボイス/v_aeo3308.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「そいつはスタンレーが独立し、今のような名声を得るまで、毎日が修羅場だった《始まりの二年間》を支えた[ruby text="スタッフ"]伝説の七人[/ruby]の一人だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data11/ボイス/v_yuu1048.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え！？」
[p]
[faceimg file="朝日/ASA_F_0_0_16"]
僕の憧れのジャンの下で働いてた？　それも最古参のスタッフの一人だったって……。
[p]
[voice storage="data1/ボイス/v_aeo3309.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「一人でも実力が高すぎる。従って二人で製作を行ってもらう。これが条件のひとつだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
聞きたいことが増えたけど、兄はサーシャさんのことは些細な問題であるかのように話を進めた。確かに今はそれどころじゃないんだけど……。
[p]
[voice storage="data1/ボイス/v_aeo3310.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「もうひとつの条件は桜小路が全く手を抜かないこと。俺が明らかにクワルツ賞の時よりも劣っているものを製作したと判断した場合は無効だ」
[p]
[voice storage="data11/ボイス/v_yuu1049.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それは問題ありません。彼女の衣装は完成しています」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_aeo3311.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ならば近々確かめに行くと桜小路に伝えておけ。縫製の出来が悪い場合、俺が直々に指導を加えてやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
それは贔屓に当たらないでしょうか。とは思ったけど、兄は思いの外ルナ様を気に入っているみたいなので、特に余計な口は出さずにおいた。
[p]
[voice storage="data1/ボイス/v_aeo3312.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「最後の条件は……そうだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data1/ボイス/v_aeo3313.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「遊星、貴様が敗れればどのみち故郷へ送りとどけることになる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu1050.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_0_0_03"]
[voice storage="data1/ボイス/v_aeo3314.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「万が一にも日本に未練が残らないよう、貴様の性別は全校生徒に明かす……そうだな、貴様の肛門に経文を突きさし、全裸で校門の前に縛りつけ胸に『女の格好をしていました』と書いて晒してやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data11/ボイス/v_yuu1051.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ええっ！？」
[p]
[faceimg file="朝日/ASA_F_0_0_15"]
[voice storage="data1/ボイス/v_aeo3315.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「警察に捕まったときは『個人的な趣味だ』と答えろ。これが最後の条件だ」
[p]
[voice storage="data11/ボイス/v_yuu1052.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そ、その条件は、あまりお兄様にメリットがないと判断しますが？」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data1/ボイス/v_aeo3316.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「そこの愛し愛される女の前で、貴様が無様を晒す。これ以上の愉しみはそうそうない。俺は大蔵家の血を引きながら才能のない貴様が反吐が出るほど嫌いだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
とうとうはっきり言われた……そうでもなければ、そもそもこんなちょっかいはかけてこなかっただろうけど。
[p]
[voice storage="data1/ボイス/v_sbj3171.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「はっ。メリットデメリット言ってるあんたも感情で動いてんじゃない」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3317.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「その通り。この愚かなる弟の存在は、自らの恥部とでも言うべき汚点だ。この俺の唯一の弱点と言っていい。それ故に視界から消しさりたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
何か言える立場ではないけど、兄にここまではっきり嫌われると少しだけ胸が苦しい。無能な弟でごめんなさい。
[p]
[voice storage="data1/ボイス/v_aeo3318.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「貴様たちが勝てば、俺は二つの才能の原石を見つけたことになる。もし敗れれば、遊星、貴様を俺の視界から排除できる。俺にはメリットしかないな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data1/ボイス/v_aeo3319.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「いいだろう。この条件で納得するのなら、この俺の特別推薦枠という名目で貴様たち二人の参加を認めてやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu1053.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい。私はそれで構いません」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
ルナ様と別枠の方が、勝敗がはっきりとわかりやすい。
[p]
[voice storage="data1/ボイス/v_aeo3320.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「本当にいいんだな？　俺は審査員の一人で、確実に桜小路を支持すると思うが、それでも構わないな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data11/ボイス/v_yuu1054.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_0_0_03"]
[voice storage="data1/ボイス/v_aeo3321.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ならば後は、そこの女が納得するかだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」ユーシェは黙りこんでしまっていた。僕と離れ離れになることはありえない。だけど三年間を共に過ごせることが一番の理想だ。兄と僕がユーシェを置いて話を進めていくから、少し考えつかれてしまったのかもしれない。
[p]
[voice storage="data1/ボイス/v_aeo3322.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「貴様が納得しないのであれば、この男は退学処分になり、行く宛はなしだ。ジャンメール家で抱えるつもりかも知れないが……貴様たちが交際していることを俺からジャンメール伯に伝えてやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data1/ボイス/v_ufj4097.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「やめて！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
ユーシェの目が見開いた。大切な娘と勝手に付きあい始めた帰る宛のない男を住まわせてくれる家があるとは思えない。
[p]
[voice storage="data1/ボイス/v_ufj4098.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そんな……ことはやめて」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
[voice storage="data1/ボイス/v_aeo3323.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ふン。貴様には才能の可能性があるという。ならば手は出さずにいてやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data1/ボイス/v_aeo3324.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ただし貴様自身が無能の類ならば、遊星との関係など破綻させてやる。無能な人間同士が新たなる無能な人類を生みだすなどこの世の癌だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data1/ボイス/v_ufj4099.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ああ……どうしてこんなことに」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg14b.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[playse storage="data5/効果音/se235.ogg" channel="1"]
兄との対談は終わった。残ったものは大きな希望と圧倒的な絶望。弱り切ったユーシェを支えるのに僕は必死だった。だけど二人きりで話せば、きっと安心させてあげられる。むしろ絶望はいま乗りきったんだと僕は信じていた。
[p]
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
[jump storage="scenario/本編/U11_03B.ks" target="*MAIN"]
