; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"メイド・イン・ＷＣ\"|\"１月１３日\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/YAAS06.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg30f.png"]
次の日。日曜日なので早起きしなければいけないんだけど、起きたときにはどう見ても太陽の位置が高かった。
[p]
[voice storage="data13/ボイス/v_asa32267.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「っ……ち、遅刻っ！　湊……！」
[p]
[layopt layer=1 page=fore visible=false]
[playbgm storage="data1/音楽/bgm20.ogg"]
急がないと、と言う前に、僕はワンルームの中央に置かれたちゃぶ台に、メモ書きが置いてあるのを見つけた。『今日は好きなだけ寝てていいよ、私たちでやるから。ごはん冷蔵庫に入れてあるから、温めて食べてね』湊はもう出勤していて、僕の体調を気遣って休ませてくれたんだ……。スマートフォンを手に取ると、湊がお店の状況を区切りごとに連絡していてくれていた。昨日のキャンペーンの影響で今日も繁盛してる……僕もすぐ着替えて出なきゃ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg24f.png"]
[voice storage="data13/ボイス/v_asa32268.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「はぁっ、はぁっ……あ、あと少し……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
山手線原宿駅の竹下通り口にエスカレーターを設置して欲しいというのは、国民としての僕の切なる願いに変わりつつある。つい急いでしまうけれど、店に着いた時に息を切らしていたら湊に心配をかけてしまう。ここからは急ぎつつも、決して走らずに行くことにした。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data12/画像/bg/bg61as.png"]
[playbgm storage="data1/音楽/bgm13.ogg"]
[playse storage="data5/効果音/se615.ogg" channel="1"]
[voice storage="data12/ボイス/v_nan32172.ogg"]
[font color="#99ccff"]名波七愛[/font][r]「お帰り……じゃなかった。おはよう。でもない。帰れ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[voice storage="data13/ボイス/v_asa32269.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あはは……すみません、来ちゃいました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32272.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おかえりなさいませ、ご主人様！」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[position layer=3 page=fore left=$c_left top=0]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[voice storage="data13/ボイス/v_min32273.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃなくて、朝日？　なんだ、もう少し休んでても良かったのに」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data13/ボイス/v_asa32270.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「遅れてごめんなさい。私はもう大丈夫だから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_x2832007.ogg"]
[cm]
[font color="#99ccff"]男性客Ａ[/font][r]「朝日さん！　待ってましたよ、どうしたんですか！　僕はもう心配で心配で……」
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[stopse channel="1"]
[voice storage="data13/ボイス/v_x2932006.ogg"]
[cm]
[font color="#99ccff"]男性客Ｂ[/font][r]「心配でもう、乙女のフルーツパンケーキしか喉をとおらない有様で……」
[p]
[voice storage="data12/ボイス/v_y4232060.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「わりと健啖なご主人様だね。メイド長、早く着替えてきてください。私服姿で人気上がっちゃってます」
[p]
[voice storage="data12/ボイス/v_y4332056.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「私なんて、眼鏡かけてるとすぐに外せとか何とか……何なんでしょうね、男の人の眼鏡嫌いって。容姿だけで人を判断するというのは……」
[p]
[voice storage="data13/ボイス/v_y4432046.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「おはようございまーす、メイド長♪　みんな、今日はメイド長ちょっと貧血ぎみだから、優しくしてあげてね」
[p]
[voice storage="data13/ボイス/v_x2832008.ogg"]
[cm]
[font color="#99ccff"]男性客Ａ[/font][r]「そうだったんだ……貧血……そんな儚げなところもいい……何を言ってるんだ僕は、病弱萌えだなんてそんな……！」
[p]
[voice storage="data13/ボイス/v_x2932007.ogg"]
[cm]
[font color="#99ccff"]男性客Ｂ[/font][r]「何てことだ……朝日さんがそんなことになっていたなんて。毎日来てるのに見逃すなんて……俺のバカ！」
[p]
[voice storage="data13/ボイス/v_asa32271.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご、ご主人様方、そんなに悩まないでください。こうして元気になりましたので……皆さんも、ありがとうございます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_y4232061.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「持ちつ持たれつですよ。小泉とか、すっごい責任感じてる顔で出勤日を増やすって言ってました」
[p]
[voice storage="data12/ボイス/v_y4332057.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「いえ、それは試験が終わったあとの話ですけど。というか宝井先輩も増やすって言ってましたよね」
[p]
[voice storage="data13/ボイス/v_y4432047.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「明日菜っちやっさしーい。私わかってたんだぁ、明日菜っちは思いやりのある子だって」三人とも、ずっとお店に勤めていられるわけじゃない。けれど４月からの新スタッフが来るまでは、初めに言ったシフトを守り、それ以上に勤務してくれている。みんなが居なかったら、お店を始めることも出来なかった。キャロルさんも、時々手伝ってくれるサーシャさんも、店を気に入ってくれたお客さんたちも……。
[p]
[voice storage="data13/ボイス/v_min32274.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お、どした？　感動してる？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa32272.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。でも大げさだって言われちゃうかな……じゃあ、着替えてくるね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32173.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「そんなに急がなくていい、メイド長目当ての人はもう満足してるから」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
名波さんも、きのうから気を使ってくれている……ど、どうしたんだろう。この劇的な変化……。
[p]
[voice storage="data13/ボイス/v_min32275.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「七愛、きのう自分が帰ったあとに朝日が倒れたって聞いて、ちょっと気にしてるんだよ。後で大丈夫って言ってあげてね」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_00.png"]
[voice storage="data12/ボイス/v_nan32174.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お、お嬢様……いえ、副店長、目の前でそのような……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/名波七愛/nan_s_0_0_16.png"]
[voice storage="data13/ボイス/v_x3032009.ogg"]
[cm]
[font color="#99ccff"]ドＭな客Ａ[/font][r]「恥じらう七愛様もいい……ああ、あの生まれ変わったらあの顔の赤みになりたい……！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data12/ボイス/v_x3132009.ogg"]
[cm]
[font color="#99ccff"]ドＭな客Ｂ[/font][r]「くっ、先に言われた！　だ、だったら俺は……七愛様の眉毛の一本になりたい！」
[p]
[voice storage="data12/ボイス/v_nan32175.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あぁ？　人に聞こえる声で何を言ってる、クズども。せめて生物に生まれ変われ、ゾウリムシ程度の」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[voice storage="data13/ボイス/v_x3032010.ogg"]
[cm]
[font color="#99ccff"]ドＭな客Ａ[/font][r]「うぁぁぁ！　単細胞生物に愛情は存在するんですかぁぁ！」
[p]
[voice storage="data12/ボイス/v_x3132010.ogg"]
[cm]
[font color="#99ccff"]ドＭな客Ｂ[/font][r]「せめて光合成出来るように、ミドリムシにしてくださいィ！」阿鼻叫喚というか、いつものように喜んでいるお客さんたちの声を聞きながら、僕は更衣室に向かった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data12/画像/bg/bg62as.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
いつも一番早くこの部屋に入るから、気づかなかったけど……この部屋、すごくいい匂いがする。香水をつけすぎると無粋になるけど、みんなその加減を良くわかってて、ほのかに香る程度にしてる。だから、変にきつい感じもせず、乙女の園らしいバランスを保っている。そんなことをぼんやり考えながら、僕は服を脱いで、メイド服に袖を通した。最後にホワイトブリムをつけると、きりりと気持ちが引き締まる。
[p]
[playse storage="data5/効果音/se649a.ogg" channel="1"]
鏡の前で身なりを確認する。化粧くずれもないし、顔色も悪くない。小倉朝日、１００％復活だ……と考えたところで、スマートフォンが振動した。
[p]
[voice storage="data13/ボイス/v_asa32273.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、小倉ですが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[voice storage="data12/ボイス/v_x3532001.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「あ、小倉さん？　広橋です、しばらくぶりです。そっちの営業報告はメールで受けてますけど、順調ですね。嬉しいかぎりです」
[p]
[voice storage="data13/ボイス/v_asa32274.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。ありがとうございます、おかげさまで」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data12/ボイス/v_x3532002.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「原宿店は、他の所にお店を出すまでのつなぎにする予定だったんだけど、方針を変えることにしました。収支を見ながらだけど、一年過ぎても残したいと思ってます」
[p]
[voice storage="data13/ボイス/v_asa32275.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「このテナントは、一年縛りという話でしたよね。現状復帰はしなくていいとか……」
[p]
[faceimg file="朝日/ASA_F_5_0_02"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_x3532003.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「そう、そこのビル、所有者が変わってリフォームする予定だから、最後の一年は特別に安く使えるってことだったんだけど……」
[p]
[voice storage="data12/ボイス/v_x3532004.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「それが、今入ってるテナントの状況を見て、どうするか決めるって話に変わってね。うちの店が入って、すぐそういう話になったらしいんだけど」
[p]
[voice storage="data13/ボイス/v_asa32276.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……そうなんですか？　でも、二年目からは使用料が高くなるんじゃ……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data12/ボイス/v_x3532005.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「それも状況を見て、っていうことになるのかな。賃料を上げるかどうかは」
[p]
[voice storage="data13/ボイス/v_asa32277.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なるほど……それで、どうして予定が変わったんでしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data12/ボイス/v_x3532006.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「なんでも、そのビルってどこかの専門学校と経営者が同じらしいんだよね。学校の資材を保管する倉庫に使うために、ビルを買い取ってフロアをまっさらにしようとしてたんだ」
[p]
[voice storage="data12/ボイス/v_x3532007.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「倉庫が別に見つかったってことかもしれないね。だったら、ビルの所有者の審査を通れば、そのまま二号店は営業を続けられる」
[p]
[voice storage="data13/ボイス/v_asa32278.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「分かりました。その審査は、いつ行われるんですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data12/ボイス/v_x3532008.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「来週の金曜日でお願いしておいたけど……すまないが、木曜定休のうちに準備しておいてもらえるかな。都合が悪ければ、順延をお願いするよ」
[p]
[voice storage="data13/ボイス/v_asa32279.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、来週金曜で大丈夫です。どんな方がいらっしゃるんでしょうか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data12/ボイス/v_x3532009.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「詳しいことは後でメールするよ、こっちももうすぐ開店だから。ああ、もう一つ確認事項があったんだ。春から東京の学校に進学したいっていう希望を出してたよね」
[p]
[voice storage="data13/ボイス/v_asa32280.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。あの……やはり、店長を続けるのは難しいということでしょうか？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data12/ボイス/v_x3532010.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「学業に専念して欲しい気持ちはあるけど、小倉さんは二号店の象徴だからね。柳ヶ瀬さん、名波さんも一緒に抜けると、本当に骨抜きになる」
[p]
[voice storage="data12/ボイス/v_x3532011.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「だから僕としては、週に一度……出来れば二度、出勤してくれると助かるなと思ってる。うちで東京に行きたい子を育成してるから、２月になったらそっちに行かせるよ」
[p]
[voice storage="data13/ボイス/v_asa32281.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……ありがとうございます。そこまで考えてくださって……」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[stopbgm]
[voice storage="data12/ボイス/v_x3532012.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「小倉さんたちが抜けてから、本店の子たちも変わったよ。売り上げを落とすわけにいかないって、全然態度が変わってきた」
[p]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data12/ボイス/v_x3532013.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「君が教えてくれた本当のメイドの作法は、今もうちに伝統として残ってるよ。そんな恩人に、僕も出来る限りのことをしたいと思っている」
[p]
[voice storage="data12/ボイス/v_x3532014.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「小倉さん……いや、大蔵くん。君がうちの店に入ったのも、何かの運命……おっと、もう時間だ。それじゃ、後でメールするから」電話が切れる。服飾学校に行くには、そろそろ願書を提出しないといけない。
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
もう資料の準備はしてあるけれど、今後のことが決まってからにしようと思っていた。週に二日のバイトだけでは、東京で生活するには厳しい。柳ヶ瀬運輸は立て直しに成功したけれど、湊はあまりお父さんを頼らないようにしていた。僕も勿論、大蔵の力は借りられない……。あと一年資金を貯めて、それで進学する。湊と話し合ってそう決めていたけれど……僕らが進学すると思って、準備していてくれた広橋さんに申し訳なく思った。けれど時間がかかっても、着実に進むしかない。僕は頭を切り替えて、メイド長の『小倉朝日』に戻り、更衣室を後にした。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopbgm]
[stopse channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg30g.png"]
土曜に引き続き、日曜もお店は盛況だった。売り上げは土曜ほどではなかったけれど、アイドルＤＡＹの効果は想像を超えるほど大きかった。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
[voice storage="data13/ボイス/v_asa32282.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「行ってらっしゃいませ、ご主人様！」日曜はクローズが一時間早いので、時間の流れが凄く早く感じた。キャロルさんも慣れてきて、オーダーが多すぎて慌てたりはしなかった……だけど。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg61cs.png"]
[voice storage="data13/ボイス/v_min32276.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はっ。うー、やばい。立ったまま寝ちゃってた……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
僕のことを気遣って、メイド長の仕事を半分くらい請け負ってくれた湊は、夕方を過ぎた辺りから既に燃え尽きていた。
[p]
[voice storage="data12/ボイス/v_nan32176.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「小倉さん、お嬢様のことをお願い。私も限界が……アイドルＤＡＹはもう廃止して……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data13/ボイス/v_asa32283.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「大丈夫ですよ、一ヶ月に一回だけの予定ですから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32177.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「く……くくっ。少し甘くしたからと言って調子に乗るなよ……マシな企画にしないと絞めるからな……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
名波さんは黒いものをひとしきり放出すると、ゆっくり歩いて店を出て行った。ちょっぴり筋肉痛みたいだ。
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
他の子もみんな帰ってしまったし、湊は更衣室で着替えてるはずだ……僕もちょっと着替えたら、帰り支度をしよう。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopbgm]

*REPLAY01
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr!=\"\""]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[msgshow]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[stopse channel="1"]
[endif]
[voice storage="data13/ボイス/v_asa32284.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ふぅ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
湊の姿が見えないので、先に着替えさせてもらって、お手洗いにやってきた。どこに行ったんだろう。それにしても、やっぱり落ち着くなあ……学院のトイレの個室にこもった時のことを思い出してしまう。湊を中傷してた子たちの声が聞こえてきて、僕らの状況は転がるように変化して。学院を出ることになって……。お兄様の知らないところで、僕は人生の波に揉まれた。そんな僕を、今お兄様が見たのならば、どんな顔をするんだろう。畏怖の対象でしかなかったのに、今はどうしてか懐かしく思う。離れているから、思い出を美化しているんだろうか。それにしても……ここに来るまでは用を済ませようと思ってたのに、ズボンを降ろして便座に座ると、そんな気がなくなってしまった。開放感を味わうだけ、っていうのも必要なことだな。常に押さえつけてるわけだから。
[p]
[playse storage="data12/効果音/se249.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa32285.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
俯いていた僕は、前方でドアが開いて、反射的に顔を上げた。すると有無をいわさずに、白くて丸い大きいものが目の前に迫ってくる。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se122.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa32286.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「（えぇぇぇっ……！？）」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[qlie tag="savefilter" arg="1"]
[image layer=11 page=fore storage="data12/画像/ev_after/min35a.png"]
[fx kind="effect" file="effect/黒帯" pri="500"]
[facehide]
[playbgm storage="data1/音楽/bgm23.ogg"]
[stopse channel="1"]
[voice storage="data13/ボイス/v_min32277.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うぅーん……」
[p]
[playse storage="data5/効果音/se149.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa32287.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「み、みなっ、みな……と？」み、湊か……そうだ、もうお店には湊と僕しか残ってないから。良かった、正体がバレたりすることがなくて。
[p]
[playse storage="data5/効果音/se135.ogg" channel="1"]
――って落ち着いてる場合じゃ全然ない……ど、どうしたんだろう。湊の状況を確認しないと……。
[p]
[voice storage="data13/ボイス/v_asa32288.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊、あの、僕入ってるんだけど……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[stopse channel="1"]
[voice storage="data13/ボイス/v_min32278.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ええ？　ああ、そっか、ごめん……うー……このまましてもいい？」
[p]
[voice storage="data13/ボイス/v_asa32289.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「し、しちゃまずいよ、色々と……僕はいいけど、湊が後で恥ずかしい思いを……あの、小さいほうだよね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32279.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん……なんか便座がしゃべってる……ゆうちょ、録音した？」
[p]
[voice storage="data13/ボイス/v_asa32290.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ち、違うよ、僕の上に乗ってるんだよ？　そろそろ気づいてくれないと、僕……あっ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
いきなり柔らかいお尻が乗ってきて、湊のいい匂いがして……こんな特異な状況に、下半身が反応してしまう。
[p]
[voice storage="data13/ボイス/v_asa32291.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あっ……だ、だめ……ちょっと待って……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32280.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だいじょーぶ……いきなり出ないから……うぅー……」
[p]
[voice storage="data13/ボイス/v_asa32292.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊、起きて、起きてくれないと僕……僕っ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
止めようとすればするほど、僕の男性の部分が、言うことを聞かずに徐々に上を向いていく。僕は後ろから湊の身体を支えようとして、胸に手を触れさせてしまう。
[p]
[voice storage="data13/ボイス/v_min32281.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んっ……なんだー……？　いたずらはだめ……んしょっ……」
[p]
[voice storage="data13/ボイス/v_asa32293.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「（あっ……！）」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
湊は完全に寝ぼけていて、無意識でトイレに入ってきたみたいだ……そして小用を済ませようとしている。それも由々しき状態だけど、さっき身を捩った瞬間に……上を向いた僕のものが、湊の女の子の部分に思い切り当たってしまう。
[p]
[voice storage="data13/ボイス/v_min32282.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぁ……んん。そこだめ……そこにいると、出ない……」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[voice storage="data13/ボイス/v_asa32294.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「（ひぎぃぃぃっ……！）」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
湊は無造作に股間に手を伸ばして、僕のものを火照った手で握る。そして入り口から外すと、僕の先端には、いくらか濡れた感覚が残った。それが愛液なのかどうかはさておいて、僕は前にお店でした時のことを思い出してしまう。途中で終わってしまったのは仕方がないことだと、割り切ったはずだった。けれど、今は本当に、誰も僕らの様子を見に来る心配がない。でも湊が寝ぼけてる間に……っていうのは駄目だから、やっぱり起こしてあげないと。僕は後ろから、湊の肩に手を触れてそっと揺すってみた。
[p]
[voice storage="data13/ボイス/v_min32283.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んんー……だから出ないって……座ってるとこ、前すぎ……」
[p]
[voice storage="data13/ボイス/v_asa32295.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……だ、駄目だよ湊、それ以上下がったら……わぁっ……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
湊がお尻を後ろに突き出すようにして、じりじりと下がってくる。右、左と足を広げ気味に下がってくると、上を向いてる僕のものがちょうど、入り口にはまってしまった。
[p]
[voice storage="data13/ボイス/v_min32284.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「これ邪魔……んん……んしょっ……」
[p]
[voice storage="data13/ボイス/v_asa32296.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……あぁ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
どうしてなのか分からないけど、湊はとにかく後ろに下がりたがっている。僕の上に座ってるから、不安定な上に、座りが浅く感じるのは仕方のないことだ。
[p]
[voice storage="data13/ボイス/v_min32285.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んぁ……ぁっ……うぅっ……」
[p]
[voice storage="data13/ボイス/v_asa32297.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「くぅ……み、湊……それ以上きたら、入っちゃう……入っちゃうから……うぁぁっ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
もしかしたら、いつも使っている便座に発生した出っ張りとしか思われてないのかもしれない。ウォームレットで無かったら、温もりで感知してもらえたかもしれない……。
[p]
[cm]
[image layer=11 page=fore storage="data12/画像/ev_after/min35b.png"]
[stopbgm]
[voice storage="data13/ボイス/v_min32286.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぁ……！」
[p]
[fx kind="effect" file="effect/effect01"]
[voice storage="data13/ボイス/v_asa32298.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んぁぁっ……！」
[p]
[fx kind="effect" motion="縦揺れ" pri="0" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
考えてるうちに、徐々に侵入していた僕のものは、４分の３くらいまで湊の中に入ってしまう。
[p]
[playbgm storage="data1/音楽/bgm20.ogg"]
寝ぼけてても感じてるみたいで、それだけは幸いだった。入ったものがひくひく締め付けられて、僕は湊の腰に手を置き、久しぶりの快感に耐える。……というか僕のほうが声が大きかった。それで起きてくれたらいいのに、湊はまだむにゃむにゃしている。
[p]
[voice storage="data13/ボイス/v_min32287.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んぅ……なんか……入ってきた……ゆうちょに似てる……」
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min35c.png"]
[voice storage="data13/ボイス/v_asa32299.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、動いたら……湊……あっ……あぁ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32288.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「何か気持ちよくなってきた……あっ……夢にしてはリアルな……感触……っ、ふぁぁっ……！」途中までは事故だったけど、もう完全にエッチなことをしてしまっている。湊がゆっくり身体を前後に揺するたびに、喘ぎたくなるほどの快感が広がる。これで目を覚ましたら、僕は怒られてしまうだろうか……でも、動かずにいるのがじれったいくらい、湊の中は心地よかった。
[p]
[voice storage="data13/ボイス/v_asa32300.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふぅっ……うぅ……み、湊……ごめんね、こんなところで……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32289.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んぁ……うぅっ……くぅ……んっ……」湊は聞こえてるのかそうでもないのか、動いたり、止まったりを繰り返す。久しぶりにすると、こんなに……それに状況が状況だから、少し倒錯的なものを感じてしまう。じれったくて、自分から動いてしまいたくなる。
[p]
[voice storage="data13/ボイス/v_min32290.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んん……あ……」ついに湊が起きた気配がする。僕はその瞬間に、申し訳ないと思いながら、自分から初めて腰を使った。
[p]
[cm]
[image layer=11 page=fore storage="data12/画像/ev_after/min35b.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
[voice storage="data13/ボイス/v_min32291.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぁぁぁっ……ぁぁ……な、何これ……何がどうなったらこうなるの……？」
[p]
[voice storage="data13/ボイス/v_asa32301.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええと……湊、よっぽど疲れてたんだね……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32292.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、そういうことなの……？　は、恥ずかしい……ゆうちょがいるとこに入っちゃって、入れられちゃったっていうこと……？」
[p]
[voice storage="data13/ボイス/v_asa32302.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それはええと……湊の方からぐいぐい来てたというか……うぅ、気持ちいい……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32293.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わ、私の方から……トイレの便座に竹の子が生えてる夢とか見てたんだけど、もしかしてゆうちょの？　私、もぎ取ろうとしてたよ？」
[p]
[voice storage="data13/ボイス/v_asa32303.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうだったんだ……そこまで強く握られなかったけど……あ、あの。続けてもいいの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32294.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょがやる気になってくれるのって貴重だし……私も中途半端は嫌だから……ふぁぁっ……」湊の答えを聞いて、僕は彼女の身体を後ろから抱きしめる。それだけで湊は感じて、甘い声を個室の中に響かせてくれた。
[p]
[voice storage="data13/ボイス/v_asa32304.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとう……湊がいってから、僕もいくね。それまで絶対我慢するから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32295.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んんっ……そ、それは嬉しいんだけど、私、もうかなりきてるんだけど……い、いく手前からスタートしてるんだけど、そんな私をどう思う？」
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min35c.png"]
[voice storage="data13/ボイス/v_asa32305.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「すごく可愛いと思うよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32296.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んぁぁ……寝ぼけて上に乗っかっちゃうような子が可愛いの？　それはちょっとＭじゃない？」
[p]
[voice storage="data13/ボイス/v_asa32306.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん、個室でぼーっとしてた僕もいけないし……最初はびっくりしたよ、白くて丸いものが迫ってきたから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32297.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ヒップアタックの結果、入っちゃったとか……何そのマンガみたいな……ふぁっ、ぁ……気持ちいい……」僕は湊の身体を揺するようにして、ゆっくり、時間をかけて一体感を味わう。湊は途中から、僕に応えるように自分からも動き始める。湊が起きて、了承を得て動き始めてからどれだけも経ってないのに……僕はもう、熱いものがこみ上げてくるのを我慢するだけでいっぱいになっていた。
[p]
[voice storage="data13/ボイス/v_asa32307.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふぅっ……う……湊……あぁっ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32298.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょ……こんな時に言うのもなんだけど、好き……っ」
[p]
[voice storage="data13/ボイス/v_asa32308.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕も好きだよ……だからどんな恥ずかしいところを見せても……僕は……あぁっ……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32299.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん、ありがと……もう、私もいっちゃいそうなんだ……だからいっぱい動いて……ふぁぁぁっ……！」話すこともままならなくなり、僕の意識は白く霞んでいく。湊の一番奥に入りこんだ僕のものが、ずきずきと脈を打って、熱いものが溢れだそうとする。
[p]
[voice storage="data13/ボイス/v_asa32309.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……あぁ……いく……いくよ……湊……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32300.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぁぁっ……私も……私もっ……はぁ……あぁぁっ……！」
[p]
[cm]
[image layer=11 page=fore storage="data12/画像/ev_after/min35d.png"]
湊が達しそうになったところで、僕はその身体を支えて、自分が達するのを我慢して遅らせる。すると、湊が身体を仰け反らせて震えはじめた。
[p]
[voice storage="data13/ボイス/v_min32301.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はぁぁっ……あっ……あぁ……」絶頂の際の締め付けに耐えたあと、僕は湊に腰を浮かせてもらう。そして、彼女の身体を抱きしめることで、自分で絶頂のスイッチを押した。
[p]
[voice storage="data13/ボイス/v_asa32310.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「くぅぅっ……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
湊の太腿にかかってしまうけれど、この態勢だと他にしようがなかった。避妊の準備はしておかないと……反省は次に活かすべきものだ。それだけ僕が、湊とすることに関心を持ち始めてるってことでもある。もう、指を折っても足りないほど身体を重ねたのに。
[p]
[voice storage="data13/ボイス/v_min32302.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あったかい……ゆうちょの、すごい量だね。久しぶりだと、やっぱりたまるんだ……」
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min35c.png"]
[voice storage="data13/ボイス/v_asa32311.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「貯金を全部下ろしたっていうか……もうしばらくは出そうにないね……ごめん、かけちゃって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32303.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いいよ、替えもあるし……今の服はそろそろ、クリーニングに出そうと思ってたから……」気だるそうに答えて、湊は小さく苦笑する。何となく、彼女の考えていることは僕にも分かった。
[p]
[voice storage="data13/ボイス/v_min32304.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「クリーニング出すとき、ちゃんと綺麗にしとかないと……えっちな染みがついてるって、おばさんに笑われちゃいそう」
[p]
[voice storage="data13/ボイス/v_asa32312.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕がちゃんと染み抜きしておくよ、責任を持って」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32305.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん……お願い。私、きのうのゆうちょと一緒で、頑張りすぎちゃったみたいだから……んんっ……」ふるる、と湊が身体を震わせる。そ、そういえば……湊、寝ぼけてたけどトイレに来たってことは……。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopbgm]
[voice storage="data13/ボイス/v_min32306.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……くー」
[p]
[faceimg show="true"]
[voice storage="data13/ボイス/v_asa32313.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「み、湊？　そのままだと……あ、ああ、いいのか……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[playbgm storage="data1/音楽/bgm23.ogg"]
ここはトイレだし、湊をちゃんと座らせてあげれば……と思っていたけれど。寝ているままなら大丈夫かな……様子を見ているけど、湊が恥ずかしい姿を僕に見せることは、幸か不幸かないみたいだった。僕はこの後どうしようかと考えてから、当たり前のこととして、恋人としてするべき事後のお世話を始めた。
[p]
[cm]
[cm]
[qlie tag="savefilter" arg="0"]
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[return]
[endif]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg62cs.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
更衣室に戻ってきたあと、僕はオーナーからのメールをまだ見ていなかったことを思い出した。
[p]
[voice storage="data13/ボイス/v_min32307.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「来週だよね、その、ビルの所有者の審査って。みんな、木曜も準備に来てくれるって言ってたけど」
[p]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data13/ボイス/v_asa32314.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。詳しいことは、メールで知らせてくれるって言ってたんだけど……あ、来てる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
僕はスマートフォンを操作して、広橋さんから来たメールを表示する。審査の期日は、来週の木曜日。対象は、喫茶店『ジュエリーティアーズ』……どういうことだろう、他にも飲食店は入っているのに、僕たちの店だけなんて。
[p]
[voice storage="data13/ボイス/v_asa32315.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……え？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[stopbgm]
[voice storage="data13/ボイス/v_min32308.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ど、どういうこと……？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_07.png"]
さらにスライドしていって、僕はそこで目にするはずのない文字列を見つける。隣で覗き込んでいる湊も、驚きをそのまま言葉にした。
[p]
[layopt layer=2 page=fore visible=false]
『日頃のご愛顧を賜り、ありがとうございます。このたび本ビルは旧所有者の木下謙三より譲渡され、新会社の管理下に置かれることとなりました』『木下原宿第２ビル　所有者：ＯＫＵＲＡコーポレーション』『所有者の変更に伴い、テナントに入居審査が入ります。当初の契約期間に変更はありませんが、更新については新所有者の判断によるものとなります』そこまでが、ビルの所有者から送られてきたメール……『大蔵コーポレーション』は、大蔵傘下の不動産会社を取りまとめる元締めのような会社だ。そして、広橋さんが追記してくれた部分に、僕にとって駄目押しといえる名前が記載されていた。
[p]
[voice storage="data13/ボイス/v_asa32316.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「審査に来るのは……大蔵、衣遠……衣遠お兄さま……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32309.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、あのお兄ちゃんが……？　もしかしてゆうちょがここに居ることを知って、お兄ちゃんがビルごと買い取っちゃったとか……？」
[p]
[playbgm storage="data1/音楽/bgm22.ogg"]
専門学校と所有者が同じという時点で、ピンと来るべきだった。服飾専修機関、フィリア女学院……青山と原宿なら、まさに目と鼻の先だ。
[p]
[voice storage="data13/ボイス/v_asa32317.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうだろう……所有者が変わったというより、親会社に譲渡した形かもしれない。だからお兄さまが、僕の動向を察知していたのかも……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32310.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えっ……そ、それって。このビルの人が、ゆうちょのことをお兄ちゃんに報告したってこと？」
[p]
[voice storage="data13/ボイス/v_asa32318.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……お兄様は、いつ僕のことがわかってもおかしくなかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_asa32319.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どこかで気づいて、『小倉朝日』がどうなったのかを調べれば……いずれはここにたどり着いただろうね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
どんな経緯であっても、お兄様が僕の居場所を知っているのは確かだ。そうでなかったら、大蔵の傘下企業のテナント審査などに、直々に出向くわけがない。僕を連れ戻すのか、それとも……分からないけれど。店の存続もかかっている以上、お兄様に何とか、お店のことを分かってもらわないといけない。
[p]
[voice storage="data13/ボイス/v_min32311.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「よ、よーし……結構怖いお兄ちゃんだけど、今回だけは折れてもらおう！　ちゃんと黒字だし、いかがわしくもないって分かれば、なんとか……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[voice storage="data13/ボイス/v_asa32320.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……でも問答無用で連れ戻される気もしなくもないね」
[p]
[voice storage="data13/ボイス/v_min32312.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「何弱気になってんの！　ゆうちょの身体は、もうひとりだけのものじゃないんだから！」それは身重の女性に言ったりするのがメジャーな台詞ではないかなと思ったけれど、湊の言いたいことはしっかりと伝わった。
[p]
[voice storage="data13/ボイス/v_asa32321.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうだね……今回だけは、何をしてでもお兄さまに……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32313.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆ、ゆうちょ……何だか見たことのない目をしてるよ？　言うなれば、後ろに人が立つと撃っちゃう人みたいな？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[voice storage="data13/ボイス/v_asa32322.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……ご、ごめん。怖がらせちゃったかな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32314.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日のときはそういう目しちゃだめだよ、お客さんがびっくりしちゃうよ。むしろ、その鋭い目がいいっていう人もいそうだけど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
真剣になると、子供の頃のことを思い出してしまう。僕は昔、諦観が強く、血も冷たいほうの子供だった。どんなことをしてでも……というのは、あくまでメイド喫茶の店長としてだ。誠心誠意おもてなしをすれば、きっと兄様も分かって……。
[p]
[voice storage="data13/ボイス/v_asa32323.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……ごめん、湊。お兄様が相手だと、絶対大丈夫って言い切れない……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32315.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあゆうちょが大丈夫じゃない分、私達で穴埋めするよ。そうだ、ルナたちも呼んじゃおっか？　そしたらきっと心強いよ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[voice storage="data13/ボイス/v_asa32324.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それはちょっと、多忙な皆さんに迷惑が……ああっ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[stopbgm]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[voice storage="data13/ボイス/v_min32316.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「もしもしルナー？　来週金曜だけど、学校終わったあとって時間ある？　うちの店で一大事だから、ちょっと来て欲しいんだけど……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data13/ボイス/v_min32317.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんとね、あの学院長代理が、うちのビルの所有者になっちゃって……そうそう、ゆうちょがね。だから来てね、ゆうちょが頑張れるように」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_01.png"]
[voice storage="data13/ボイス/v_min32318.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「もしもしユーシェ？　なに？　身体が凝るからマッサージ椅子買った？　今度私にも使わせてよ、ってそれはいいんだけど」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[stopse channel="1"]
[voice storage="data13/ボイス/v_min32319.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんと、うちの店が一大事なんだ。そうそう、ちょっと顔出してね。めんどい？　ユーシェ、そこをなんとか。ゆうちょに、お礼にマッサージさせてあげるから」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"]
[voice storage="data13/ボイス/v_min32320.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「もしもーし。元気してた？　瑞穂の生き別れの妹だよ。なんちゃって、そうそう湊だよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data13/ボイス/v_min32321.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「出来れば北斗さんも連れて、来週うちの店に来てほしいんだ。大丈夫？　え、メイド服作ってた？　あ、あはは……分かった、ゆうちょに言っとくよ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
湊はあっという間に桜屋敷のお嬢様方全員に連絡してしまった。みんなに見られるのは恥ずかしいけれど……確かに、それ以上に心強さはある。
[p]
[voice storage="data13/ボイス/v_min32322.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「瑞穂、和風の要素を入れたメイド服作ってるんだって。２月から制服に取り入れてみる？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data13/ボイス/v_asa32325.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そっか……それはいいね。メイド服をデザインして披露する場所としては、メイド喫茶は最高の場所だね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32323.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私たちが最初にプライベートで作る服が決まったね。その前に、お兄ちゃんを倒さないと……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_02.png"]
[voice storage="data13/ボイス/v_asa32326.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊のおかげで、気力が湧いてきたよ。いきなり張り倒されたりしても、僕はお兄さまにすがりついていくから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32324.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そんな見てられない展開になったら、私お兄ちゃんにびんたしちゃうかもだよ。パーン！　って」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[voice storage="data13/ボイス/v_asa32327.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だ、だめだよ……僕はそれだけ、お兄様に心配をかけてるから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32325.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、そうだ。ゆうちょと一緒に住んでるから、衣遠さんは私のお義兄さんでもあります。みたいなこと言ったほうが、パンチが効いてるかな？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_08.png"]
[voice storage="data13/ボイス/v_asa32328.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは僕が言わなきゃいけないことだから。けど、お店の様子を見てもらってから、そこまで話せるかどうか……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32326.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「メイド喫茶がゆうちょの家に認められるかどうかの瀬戸際だね……明日から締まっていくよ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data13/ボイス/v_asa32329.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はいっ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32327.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「よし、いろいろすっきりしたし家に帰ろう！　美容のために、夜九時過ぎたからご飯は食べない！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[voice storage="data13/ボイス/v_asa32330.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ぼ、僕も……その、すっきりしたっていうか、嬉しかったよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32328.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「くはぁぁ……恥ずかしいからやめて。恥ずかしいけど元気にはなるよね、ああいうことすると」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_13.png"]
良かった……湊が喜んでくれて。やっぱり、コミュニケーションは大切だ。けれど今度からは、お店では自粛しよう……みんなにも悪いし。メイドとしての、当たり前すぎるたしなみだ。
[p]
[cm]
[fx kind="ef02" file="motion/シャッター縦" show="false" pri="950" rep0="bg/EC02"]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[fx kind="ef02" show="true"]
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
[jump storage="scenario/アフター/YAAS06.ks" target="*MAIN"]
