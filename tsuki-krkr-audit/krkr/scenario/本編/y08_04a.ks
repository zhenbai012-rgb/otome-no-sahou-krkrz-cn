; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"きゃっきゃウフフどっせーい\"|\"８月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/Y09_01A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg22a.png"]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[playbgm storage="data1/音楽/bgm52.ogg"]
[voice storage="data1/ボイス/v_min6241.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「七愛が朝からお父さんと大乱闘してたよ」
[p]
[msgshow]
[voice storage="data11/ボイス/v_asa4390.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どういうこと？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
さすがの名波さんも、自らの雇い主と乱闘できるとは思えないけど。
[p]
[voice storage="data1/ボイス/v_min6242.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんかあの、だからほら。今日でゆうちょ帰るじゃん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_02.png"]
[voice storage="data11/ボイス/v_asa4391.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。お見送りありがとう」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_min6243.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「七愛はね、ゆうちょのことを心からお見送りしたかったんだって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"]
絶対嘘だ。僕と湊を監視して、あわよくばホームから線路へ突きおとすためだ。
[p]
[voice storage="data1/ボイス/v_min6244.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でもお父さんがね、またなんかあの、二人きりで感動的な見送りしろとかなんとかでね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_13.png"]
はい。うん。それはなんとなく想像できる。
[p]
[voice storage="data1/ボイス/v_min6245.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そんでゆうちょをどうしても見送りたい七愛と、それを阻止するお父さんの間でとても派手な大乱闘が。七愛が今回ばかりは死を賭しても譲れないとかなんとか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_05.png"]
でも来られなかったってことは、あの体力派っぽいお父さんが力尽くで止めたんだ。ただしばらく会えないのに、名波さんと挨拶もできないのは寂しい……。
[p]
[voice storage="data1/ボイス/v_min6246.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「まあそんなわけで、私一人のお見送りになっちゃってごめんだよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]
[voice storage="data11/ボイス/v_asa4392.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ぜんぜん。むしろ見送りに来てもらっちゃってごめんだよ。あと一時間も待ってないといけないのに」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_min6247.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え？　あれ？　新幹線１０時のやつじゃなかったっけ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]
[voice storage="data11/ボイス/v_asa4393.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん１１時」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data1/ボイス/v_min6248.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えええええ。お母さんが早く行かないとゆうちょが間に合わないとか言うからてっきり！　それで私、時間ないわりにゆうちょはゆっくりしてるなーと思ってたら……そういうことかああ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_05.png"]
お母さんが故意だったのかどうかはわからない。
[p]
[voice storage="data11/ボイス/v_asa4394.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「一人でも大丈夫だよ。新幹線の駅まで行けばなにかあると思うし。本屋さんでもあれば……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_min6249.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「滋賀の駅なめんなよ。新幹線の駅だろうと何もないかもだぜ。本屋なんて夢見すぎ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_08.png"]
大げさに言ってるのかと思ってたら目がマジだった。
[p]
[voice storage="data1/ボイス/v_min6250.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それにここでサヨナラってなんか寂しーよ！　ちゃんと時間いっぱいまで見送らせてよ！」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"]
[voice storage="data11/ボイス/v_asa4395.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、湊がそんな風に言ってくれるなら。ありがとう」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
湊が、僕を送りたいと思ってる気持ちも少しは理解してるつもりだし。
[p]
[voice storage="data11/ボイス/v_asa4396.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも、じゃあ、どうしようか？　どこか喫茶店でも入ろうか」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data1/ボイス/v_min6251.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あー……でもこのへん、知りあいだらけだからなー。近所のお爺ちゃんお婆ちゃん集まってきて、その話聞いてたら一時間過ぎさりそう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]
[voice storage="data1/ボイス/v_min6252.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それも高校野球とか相撲とか、今ここでその話じゃなくてもいい話題で」
[p]
[voice storage="data11/ボイス/v_asa4397.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なるほど、そこまでわかってるってことは、過去にそのパターンが何度かあったんだね」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
湊ってお年寄りに好かれそうなタイプだから。ちなみに僕もお年寄りから気に入られることに関しては、ちょっぴり自信あったりする。
[p]
[voice storage="data11/ボイス/v_asa4398.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だけどこれだけ暑いと外っていうのもね」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_12"]
[voice storage="data1/ボイス/v_min6253.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ん？　あ、あー……外かあ。そっか、外でもいいね。要は外で涼しいとこか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]
[voice storage="data11/ボイス/v_asa4399.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「何か思いついた？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
ここは湊の地元だし、彼女のお勧めがあるなら、完全に任せようと思っていた。
[p]
[voice storage="data1/ボイス/v_min6254.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん、私が昔から遊んでたとこ。きっとゆうちょにも気に入ってもらえると思うんだ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
[voice storage="data11/ボイス/v_asa4400.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「へえ？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_min6255.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「山道だけどいい？　てか駅のすぐ裏が山道でごめんね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"]
その場所は駅から歩いて１０分程度らしい。僕は湊の後に付いて炎天下の山道を歩いた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/min06a.png"]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_min6256.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どっせーい！」
[p]
[font size="30:30"]
[playbgm storage="data1/音楽/bgm02.ogg"]
[playse storage="data5/効果音/se755.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4401.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あー」
[p]
[font size="24:24"]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
なるほど、こういうことか。湊が僕を連れてきれたのは山間に流れる川。子どもの頃に、湊から聞いたことがあった。春は桜が咲き、夏は鮎が釣れ、秋は紅葉が舞い、冬は少し寂しい日本の原風景。その頃はまだ、知識としては知っていても「水が流れる場所」を見たことがなかった僕は、湊の話にとても憧れを持った。本当、何のこともない他愛ない話の数々だった。だけど僕はとても憧れた。そして行ってみたいと思った。言わずに「思った」。それが口にしても実らない願いだと知っていたから。だけど湊は、何も言わずにいたにも関わらず、僕が行きたいと思っていることに決めつけていた。その思いは変わってないんだろう。僕が喜んでくれると思っているんだ。その通りだよ湊。ありがとう。その頃の口にしなかった思いを、僕よりも覚えていてくれたことが嬉しい。
[p]
[voice storage="data1/ボイス/v_min6257.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どっせーい！」
[p]
[font size="30:30"]
[playse storage="data5/効果音/se755.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4402.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは」
[p]
[font size="24:24"]
[faceimg file="大蔵遊星/ASA_F_6_1_08"]
[voice storage="data1/ボイス/v_min6258.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どっせーい！」
[p]
[font size="30:30"]
[playse storage="data5/効果音/se755.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4403.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「冷たくて気持ちいいね」
[p]
[font size="24:24"]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_min6259.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「よけろや！」
[p]
[font size="36:36"]
[image layer=0 page=back storage="data2/画像/ev/min06c.png"]
湊はご立腹だった。
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_min6260.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「普通こーゆーのよけたりするよね！　こう『やめろよ冷たいだろキャ☆』みたいなの！」
[p]
[voice storage="data11/ボイス/v_asa4404.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なんで男が最後に『キャ☆』って言うの？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[voice storage="data1/ボイス/v_min6261.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たとえだよ。そんなことより、もっと川辺の王道イベントを楽しもうよ！」
[p]
[voice storage="data11/ボイス/v_asa4405.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「他にはどんなイベントがあるの？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data1/ボイス/v_min6262.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「まあほんとならバーベキューと花火なんだけどね！　時間ないからそれはできないや、たはははは！」バーベキューと花火。すごいなあ、想像したこともない遊びだ。ルナ様やユルシュール様ならさぞかし呆れるだろうと思う。瑞穂様でかろうじて笑ってくれて、だけどとても肉なんて焼けないだろうなあ。湊らしい。こんな些細な、だからこそ僕が憧れてしまうようなイベントは、実に湊らしい。
[p]
[voice storage="data1/ボイス/v_min6263.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そんでさー、鮎釣ってその場で焼くのがおいしいんだー。塩かけてさー」
[p]
[voice storage="data11/ボイス/v_asa4406.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「来年も来たいね」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_min6264.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほ？」
[p]
[image layer=0 page=back storage="data2/画像/ev/min06b.png"]
[playse storage="data5/効果音/se755.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4407.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「来年も。一緒に来たいね」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
よほど意外な発言だったのか、湊の動きが止まってる。
[p]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「…………」
[p]
[voice storage="data11/ボイス/v_asa4408.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data1/ボイス/v_min6265.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「まあそれは……同じ学校にいれば、当然進学して二年生になるのも同じなんだけど」
[p]
[voice storage="data1/ボイス/v_min6266.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でもまたここまで来てくれるんだ？」
[p]
[image layer=0 page=back storage="data2/画像/ev/min06d.png"]
湊にしては珍しい、やや真面目なトーンの声だった。そういえば一年先の約束なんてしたことなかったなあ、と思ったのは昔の話か今のことか。
[p]
[voice storage="data1/ボイス/v_min6267.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「誘ったらまた遊びに来てくれるんだ？」
[p]
[voice storage="data11/ボイス/v_asa4409.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうだね……うん、湊となら」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_min6268.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「湊となら？」でないとここまでは来なかったと思う。二人きりになるのがわかっていてここまで来たというのは、期待を持たせてるということだ。湊に中途半端な期待は持たせたくない。だから僕はここにいるということは、色んな覚悟がそれなりにあってのことだ。
[p]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「…………」
[p]
[voice storage="data1/ボイス/v_min6269.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「た、たははは！　なんか私だけ特別みたいな言い方だな！　そっかそっか！　そんなにここ来て喜んでくれたんだ！」
[p]
[voice storage="data1/ボイス/v_min6270.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、じゃあさ！　じゃあまあ……あの、調子に乗って悪いんだけどさ！　まあうん、あの、少しだけ図に乗った質問していいなら……その」
[p]
[voice storage="data1/ボイス/v_min6271.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私のこと、いまどのくらい想ってる？」それはどこか逃げ道を用意した質問だった。期待値より低い答えを受けとって、軽い笑いと共に落胆と共に安堵し、次へ進む為の糧にする現在地確認みたいな儀式だ。あの湊でもこんな風に臆病になるんだと思った。でも当然か。僕は一度突き放してるんだから。
[p]
[voice storage="data11/ボイス/v_asa4410.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「昔とは違うと思う」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_02"]
だから僕は湊のぼんやりした期待値の範囲より、さらにあやふやな答えを投げた。湊も答えに困っている。それが良いことなのか、単純に喜んでいいことなのか。ただどちらにしろ、悪い方には進んでないと判断したみたいだ。
[p]
[voice storage="data1/ボイス/v_min6272.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そっか！」最初の期待値よりは高かったみたいで、喜んだ笑顔を見せてくれた。とりあえず今はこのくらいでいいのかなと思う。僕自身、湊の恋愛はあまりに健全すぎて、自分の環境から離れすぎていて気持ちと現実の隔離が大きすぎる。
[p]
[voice storage="data1/ボイス/v_min6273.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「もー、ゆうちょってばドキッとさせんなよ、へへへ！　どっせーい！」
[p]
[image layer=0 page=back storage="data2/画像/ev/min06a.png"]
[playse storage="data5/効果音/se755.ogg" channel="1"]
でもあの答えで嬉しそうな顔をするって、どれだけ低かったんだろう湊の期待値。
[p]
[voice storage="data1/ボイス/v_min6274.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どっせーい！」
[p]
[font size="30:30"]
[playse storage="data5/効果音/se755.ogg" channel="1"]
数日間は湊と離れるし、まずはお屋敷へ戻ったら、日々の生活へ意識を戻して考えてみよう。
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_min6275.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「よけろや！」
[p]
[font size="36:36"]
[image layer=0 page=back storage="data2/画像/ev/min06c.png"]
[cm]
[cm]
[layopt layer=13 page=fore visible=false]
[stopbgm]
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
[jump storage="scenario/本編/Y09_01A.ks" target="*MAIN"]
