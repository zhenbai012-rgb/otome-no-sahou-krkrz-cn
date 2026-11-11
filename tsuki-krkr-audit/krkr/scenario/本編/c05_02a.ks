; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"みんな大好きクワルツドロッシュ\"|\"５月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C05_02B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[playbgm storage="data1/音楽/bgm10.ogg"]
洗濯、洗濯。朝はいくら時間があっても足りない。メイドの数はある程度いるから手は足りてるんだけど、僕は未だに一番新入りだから、とにかく動かなくちゃいけない。これが済んだらゴミ出しに行って、それから雑巾掛け、その後で朝食の準備をしないと……。
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
あ、名波さんだ。
[p]
[voice storage="data11/ボイス/v_asa0890.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「おはようございます名波さん、今朝も早いですね」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_nan0076.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「洗濯……湊お嬢様の服は私が干すことになってるから……どいて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data11/ボイス/v_asa0891.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ。ごめんなさい、ついまとめて取りこんじゃって」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
そうだった。湊は自分の洗濯物を、男である僕には触ってほしくないんだった。
[p]
[voice storage="data1/ボイス/v_nan0077.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……前から思ってたけど、湊お嬢様に何かした？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0892.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ま、まさか」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_nan0078.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様がどうして御自分の洗濯物を私だけに任せるか分からない……昔から、潔癖症というわけでもなかったし……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_nan0079.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「もしかして小倉さん、ヘンタイ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0893.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「違います」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
この件に関しては僕も対応に困る。まさか湊に正面から「僕、別に湊の下着見てもなんとも思わないから普通に干していい？　名波さんから疑問に思われるのも困るし」とは言えない。だけど彼女の下着だけ僕が触れないことに対して、公表できる理由がない。名波さんの言うとおり、湊は潔癖症というわけでもないわけで、だから突っ込んだことを聞かれると、とても困ってしまう。
[p]
[voice storage="data1/ボイス/v_nan0080.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「小倉さんが湊お嬢様から嫌われるのは歓迎だけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0894.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、仲良くさせていただいてます」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_nan0081.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ちっ。七愛はそれが気に食わない。これだから人に疎まれることを知らない奴は……誰からも愛されやがって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_03.png"]
うーん、それは桜屋敷の人が優しいってだけで、僕も基本的には疎まれる側なんだけどな。
[p]
[voice storage="data1/ボイス/v_nan0082.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「『男性にも人気あるんだろう？　その性格と顔ならさぞかしモテたはずだろう』」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0895.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いえ……全くです。今までずっと内に籠った生活だったので。名波さんは？　恋人がいたことはあるんですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_nan0083.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「『七愛は絶対に人から愛されないことを信じていた。それはそうと、君はまだ処女かい？』」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0896.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええと、そうなりますね。男性経験はありませんので」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_nan0084.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「『そうだろうな。君は処女だ。ちっとも美しい処女じゃない』」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_03.png"]
名波さんは目を逸らしながらぶつぶつと呟いた。これは名波さんなりの恋話なのかな？
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
[playbgm storage="data1/音楽/bgm02.ogg"]
[voice storage="data1/ボイス/v_min0673.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんの話してんのー。あ、おはよー」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data1/ボイス/v_nan0085.ogg"]
[font color="#99ccff"]名波七愛[/font][r]「湊お嬢様……？　まだ起きる時間では……いつもより一時間もお早く……」
[p]
[position layer=1 page=fore left=390 top=0]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data1/ボイス/v_min0674.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、たまたまなんだけどね！　せっかくだから、ちょっと遠くまで走ってこようかなーと思って」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_04.png"]
[voice storage="data1/ボイス/v_nan0086.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様がお出かけになるのなら七愛もすぐに準備をいたします……トレーニングウェアに着替えますので、もう少々お待ちください……それと、洗濯もありますので」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_min0675.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「洗濯？　家事だったら朝日が……あ、そっか、それは七愛にやってもらわないと困るなあ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_02.png"]
[voice storage="data1/ボイス/v_nan0087.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「はい、お任せください……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_07.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
[voice storage="data1/ボイス/v_nan0088.ogg"]
[font color="#99ccff"]名波七愛[/font][r]「うふふ、この女にはさせられない仕事を七愛が任せられるなんて、とても快感……ざっまみろ、ぴーすぴーす」
[p]
[voice storage="data1/ボイス/v_min0676.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「こら七愛！　朝日に失礼なこと言わない！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
[voice storage="data1/ボイス/v_nan0089.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「申し訳ありません……七愛は洗濯物を干して、その後すぐに着替えてきますから、もうしばらくお待ちください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[layopt layer=1 page=fore visible=false]
名波さんはにこにこ笑顔で去っていった。喜んでもらえたなら、僕への敵愾心が少しは薄れるかもしれない。そうだと嬉しい。
[p]
[cm]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
[position layer=2 page=fore left=765 top=0]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
[voice storage="data1/ボイス/v_min0677.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ごめんねえ。ほんと、私に対してはすごくいい子なんだよ。本当は運動苦手なのに、私を一人にはさせられないって言って、滋賀の頃から毎日ジョギング付きあってくれてるし」
[p]
[position layer=2 page=fore left=640 top=0]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
[voice storage="data11/ボイス/v_asa0897.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「毎日！　すごい、それは中々できないかも」
[p]
[faceimg file="朝日/ASA_F_5_0_15"]
[voice storage="data1/ボイス/v_min0678.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でしょ？　なのに、もう、どうして朝日とは仲良くしてくれないかな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_03.png"]
[voice storage="data11/ボイス/v_asa0898.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊が僕と仲良くするから？」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_min0679.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「仲良くするのは普通でっしゃろ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_01.png"]
[voice storage="data1/ボイス/v_min0680.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「って、あれ？　今更だけど、朝日いま、ゆうちょの話し方だ……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_07.png"]
[voice storage="data11/ボイス/v_asa0899.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、二人きりになったから、つい。迂闊だったかな？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_14.png"]
[voice storage="data1/ボイス/v_min0681.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「う、ううん！　朝日も好きだけど、私はそっちのが嬉しい！　たは、たははっ！」
[p]
話し方を変えた途端に、湊の顔がぱっと明るくなった。眠気の残るそれまでの表情はうっちゃって、８勝７敗、辛くも勝ち越しを遂げた力士もかくやという笑みだ。
[p]
[voice storage="data11/ボイス/v_asa0900.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「無事に千秋楽を終えられてよかったね」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_min0682.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんと？　ゆうちょ、いま私のこと何に例えた？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_05.png"]
[voice storage="data11/ボイス/v_asa0901.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊には笑顔が似合うなって話」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_min0683.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そんな甘い言葉には騙されないぜ。どすこい、どすこい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_2_08.png"]
[cm]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se007.ogg" channel="1"]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se007.ogg" channel="1"]
湊の張り手が僕を突っ張った。子どもの頃と比べて見た目は女性らしくなったけど、力はまだまだ結構強かった。
[p]
[voice storage="data11/ボイス/v_asa0902.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、でも、洗濯物干さなくちゃいけないから、あんまり話してる時間ないかも」
[p]
[faceimg file="朝日/ASA_F_5_0_02"]
[voice storage="data1/ボイス/v_min0684.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「洗濯物……ううーん、私本当は、それもあんまりして欲しくないんだけどな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_2_03.png"]
[voice storage="data11/ボイス/v_asa0903.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、なんで？　湊の分は名波さんに任せてるよ？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[stopse channel="1"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_2_09.png"]
[voice storage="data1/ボイス/v_min0685.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いや他の子の洗濯物も！　だって、した、下着とかもゆうちょが干して畳んでるんでしょ？　それ、どうしてもやらなくちゃいけないの？」
[p]
[voice storage="data11/ボイス/v_asa0904.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もちろんそうだよ。洗濯なんてメイド仕事の基礎の基礎だよ」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_min0686.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でも他の人に任せるとかさあ、ゆうちょは別の仕事するとか方法あるじゃーん」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_2_08.png"]
[voice storage="data11/ボイス/v_asa0905.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ないよ。僕が一番新人だから。こういう簡単な家事は進んでやらないと」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_2_09.png"]
[voice storage="data1/ボイス/v_min0687.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、お、だ、け、ど、も！　なんかやだ」そんなこと言われても、どうしろって言うんだろう。少し困ってたら、湊が両手を伸ばして近付いてきた。
[p]
[voice storage="data1/ボイス/v_min0688.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「今日から私がやったげる。てか七愛が来るまで、実家では私がやってたし。ほい、貸してみ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_2_00.png"]
[voice storage="data11/ボイス/v_asa0906.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「駄目だよ。そんなことお客様にさせたってルナ様に知られたら、僕だけじゃなくて八千代さんも他のメイドさんも、みんなが叱られるんだよ」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_min0689.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うううぅ……でもだでもだよ？　ゆうちょがユーシェや瑞穂のかわいい下着畳んでる絵面は、なんかすごくヤだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_0_06.png"]
[voice storage="data11/ボイス/v_asa0907.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なんで。そこに畳む以外の意図はないし、服飾の世界にいて今さら下着単体で興奮するほど単純じゃないよ。もし興味を持つとしたら、生地の素材とか、縫製かデザインかじゃないかな」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_1_05.png"]
[voice storage="data1/ボイス/v_min0690.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ううううー」
[p]
湊はまだ納得してないみたいだけど、認めるしかないのも分かってるんだろう。唸りながら地団駄踏んで悔しがっていた。
[p]
[voice storage="data1/ボイス/v_min0691.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょが下着マニアになっちゃわないといいなあ。頭に被んないでね？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_1_03.png"]
[voice storage="data11/ボイス/v_asa0908.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめん。その発想が浮かんだ湊の方こそおかしいと、僕は思う」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
この話題を続けるとどんどん妙な方向へ行きそうだ。湊には悪いけど、仕事を理由にこの場を去ろう。
[p]
[voice storage="data1/ボイス/v_min0692.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「てか何の興味もないって言うけど一つ聞きたい。瑞穂のブラ見てどう思った？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_1_05.png"]
[voice storage="data11/ボイス/v_asa0909.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうも思わないってば。すごいね、大きいね、ってくらい」
[p]
[faceimg file="朝日/ASA_F_5_0_02"]
[voice storage="data1/ボイス/v_min0693.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そこはやっぱり気付くんだ……ううぅ、数字は最強だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_0_06.png"]
[layopt layer=2 page=fore visible=false]
[stopbgm]
申し訳ないけど、呟きつづける湊を残して僕はこの場を去った。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg01a.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
[playse storage="data5/効果音/se020.ogg" channel="1"]
よっしょ。
[p]
[fx kind="effect" motion="頷き"]
洗濯物を干した後はゴミ捨て。今日は新聞・雑誌の回収だけだから匂いで困ったりはしないけど、純粋にそこそこ重かった。よいしょ、よいしょ……本ってどうして少量でも重いんだろう……ん？
[p]
[fx kind="effect" motion="頷き２"]
よく見ればいちばん上に重ねられていたのはファッション誌……というよりも服飾総合の雑誌。『クワルツ・ド・ロッシュ』だ。こっちは『荘園』……あれ、僕これ読んだっけ。こっちは『防具』……あっ、この記事面白かったよね。
[p]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[voice storage="data1/ボイス/v_ufj0394.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日……こんな玄関先にしゃがみ込んで捨てられた古雑誌をあさるなんて……ううっ、なんとひもじい生活を……」
[p]
[playbgm storage="data1/音楽/bgm03.ogg"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa0910.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あはは……おはようございます、ユルシュール様」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
僕は誘惑に負けて、束ねられた雑誌類の紐を解いてしまっていた。典型的な掃除が長引くパターン。これじゃいけない。
[p]
[voice storage="data1/ボイス/v_ufj0395.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら？　その雑誌、たしか今月号ではなくて？　もう捨ててしまってよろしいの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
桜屋敷では、[ruby text="あるじ"]主[/ruby]であるルナ様が、毎月各誌の最新号を共同購読用に備えさせている。
[p]
[voice storage="data11/ボイス/v_asa0911.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええ。お屋敷用のはまだ書庫にありましたから、これはたぶん、どなたかが個人でお買いになった分だと思います」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
たぶん八千代さんかな。以前に職業柄、ファッション誌のチェックは欠かせないって言ってたし。
[p]
[voice storage="data11/ボイス/v_asa0912.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、ユルシュール様がもし御所望でしたら、お持ちいただいて構いませんよ」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_ufj0396.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どういう意味ですの……私、そんな物欲しそうな目をしていましたかしら……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0913.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いっ、いえ、そういうわけでは」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj0397.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「一度は廃品として出された物を拾うなど、貴族にあるまじき行いですわ。この程度の大衆誌、欲しければ出版社ごと──」
[p]
[voice storage="data1/ボイス/v_ufj0398.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「──あら、そういえば、もうすぐ次号発売ですわね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
ユルシュール様は僕の手から『クワルツ・ド・ロッシュ』誌を取りあげ、ぱらぱらとめくりだした。
[p]
[playse storage="data5/効果音/se622.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0914.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうでしたか。私はいつもお屋敷の書庫で読ませていただいてるので、あまり発売日を気にしたことがありませんでした」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
ちなみに桜屋敷へ来る前は、僕のために定期購読してくれてた、りそなに毎月見せてもらってた。ファッション誌ではなく、服飾の雑誌の中では一、二の発行部数のこの雑誌。やっぱり面白い記事が多い。
[p]
[voice storage="data1/ボイス/v_ufj0399.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あと一週間……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa0915.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様？　発売日を気にされるということは、何か気になる記事でもあるのですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj0400.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いえ。気になるという程のものでもないのですけど……そういえば次号は『クワルツ賞』一次審査の発表でしたわと思いまして」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0916.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「クワルツ賞ですか」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
クワルツ賞────数十年もの歴史があり、僕たち服飾生にとっては最も身近で知名度の高いコンテストのひとつだ。メジャー誌の主催だから大々的な宣伝効果も期待でき、入賞するだけでも国内では充分な実績となりえ、そして優勝者には賞金のほか副賞パリ留学まで付いてくるという、まさにビッグイベント。日本人デザイナーの多くが通過している、いわば新人の登竜門。この道を目指す者なら、誰もが一度は入賞を夢見るはずだ。僕も近年、外部デザイナーとの腕比べとして何度か応募させられたことがあったけど、結果はお兄さまがお怒りのとおりだ。
[p]
[voice storage="data11/ボイス/v_asa0917.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様、お詳しいのですね。参加されてみてはいかがですか」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_ufj0401.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「まあ、レベルの高い競争相手がいるなら考えてあげてもいいですけど。募集は年二回おこなうようですし」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data1/ボイス/v_ufj0402.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも所詮、こちらのお国の方ばかりなのでしょう？　世界を見据える私にはちょっと物足りないですわね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0918.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですか……でも外国の方の受賞って聞いたことありませんし、ユルシュール様が賞をお獲りになれば、初めての快挙になるかもしれませんよ？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj0403.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、そうですの？　『初めて』という響きは悪くありませんわね。私が先鞭をつけてさしあげますわ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0919.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様は色んな日本語をご存知なのですね」
[p]
[faceimg file="朝日/ASA_F_5_0_08"]
[voice storage="data1/ボイス/v_ufj0404.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、この国の慣用句はたくさん知っていてよ。『傍若無人』『厚顔無恥』『曖昧模糊』『臥薪嘗胆』」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
なんだか四字熟語のチョイスに悪意を感じるのは気のせいかなあ。そもそも日本産じゃない言葉もあるし。
[p]
[voice storage="data11/ボイス/v_asa0920.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それを教えてくれたのは誰ですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj0405.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0921.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やっぱり……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
その後、屋敷へ戻るまでに、もっと綺麗な言葉を幾つか教えてさしあげた。
[p]
[layopt layer=1 page=fore visible=false]
大層「一期一会」が気に入ったらしく「イチゴイチエ、イチゴイチエ」と間違ったアクセントで繰りかえしていた。
[p]
[cm]
[stopbgm]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[image layer=13 page=fore storage="motion/シャッター縦"]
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
[jump storage="scenario/本編/C05_02B.ks" target="*MAIN"]
