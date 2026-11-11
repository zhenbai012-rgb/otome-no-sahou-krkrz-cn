; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"夜明けのモーニング緑茶\"|\"６月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C07_01A0.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[playse storage="data5/効果音/se768.ogg" channel="1" loop="true"]
ん……。目が覚めた。この日のあたり具合から考えて、今は５時くらい……かな。でもなんだろう。いつもより肩がこってる。なんだか首の辺りがわしゃわしゃするし、何か寄りかかっているかのように体が重たい。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopse channel="1"]
[image layer=0 page=back storage="data2/画像/ev/miz04d.png"]
[playbgm storage="data1/音楽/bgm04.ogg"]
あ、気のせいじゃなかった……物理的に人が寄りかかってた。完全に抱きつかれているせいで、体の密着度がすごい。下半身なんて、お互いの足を挟みあってぴったりと絡みあってる。きのう話しこんだ後、そのまま寝ちゃったんだ。慌てはしたものの、瑞穂様を起こさないよう、そうっと自分の後頭部へ触れる。ピンの位置はずれてるけど、ウィッグそのものは外れてない。奇跡かも。だけど迂闊にも程がある。人生が懸かってるっていうのに。でもこれなら瑞穂様が夜中目覚めてたとしても気付かれないだろう。念のためブラの位置も確認。うん、ずれてない。ああ……とうとう男に戻る時間が一時間に満たないまま一日を過ごしてしまった……しかもナチュラルにブラの位置の確認なんて単語を思い浮かべた自分になんていうかもう。最近「ここまでは譲っちゃいけないライン」が日に日に後退してるんだけど、初日と比べてどの程度の位置まで下がってしまったんだろう。初日はブラを着けるのも嫌だったなあ。昨日は慌てていたから普通に急いで着けたなあ。そこに躊躇はなかったなあ。今日も線引きを下げよう。ブラを見られて恥ずかしいと思ったら自殺……うん、普通にありそう。色や形にこだわるようになったら自殺。これでいこう。
[p]
[voice storage="data1/ボイス/v_miz3103.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ん……」あ。ヘコんでる場合じゃなかった。瑞穂様が息を漏らしたのに気付いて、ウィッグを固定させるためにピンの位置を手早く直す。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_08.png"]
[voice storage="data1/ボイス/v_miz3104.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ぉはよう朝日……私、朝日の部屋で寝ちゃって……」
[p]
[voice storage="data11/ボイス/v_asa1221.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「おはようございます、瑞穂様。お目覚めはいかがですか？」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_miz3105.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん、起きたら朝日の顔があって……すごくいい気持ちで目が覚めた」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_5_2_00.png"]
瑞穂様の指が僕の頬へ触れて、くすぐるように何度か撫でていった。その感触が心地いい。
[p]
[voice storage="data1/ボイス/v_miz3106.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日と一晩、一緒に過ごしちゃった……お友達と二人で寝るのに憧れていたから、なんだか嬉しい。でもごめんなさい、ちゃんと部屋へ戻るって言ったのに」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa1222.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、過ぎたことを謝っていただく必要はありません。楽しい夜を過ごせました、ありがとうございます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3107.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「もしルナや北斗に何か言われたら、私が説明するから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_00.png"]
よかった。この様子なら、僕の性別に疑いを持たれた形跡は微塵もないみたいだ。でも油断していたことに変わりはないから、今後はもっと用心しよう。バレたら一巻の終わりなんだ。もっと慎重に、注意を払って。
[p]
[voice storage="data1/ボイス/v_miz3108.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日？　急に真面目な顔してる？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_01.png"]
[voice storage="data11/ボイス/v_asa1223.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、申し訳ありません。少し考え事に耽っただけで、何の問題もありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3109.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふ。真面目な顔もかわいい。やっぱり朝日は向いてる……と思うなあ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_5_0_04.png"]
向いてるっていうのは、昨日少し話したアイドルの話かな？　でもごめんなさい。向き不向き以前に、性別的な問題があって無理なので。男性アイドルなら話は別だけど。
[p]
[voice storage="data1/ボイス/v_miz3110.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「実は夜中にも何度か起きて、しばらく朝日の寝顔を見つめたりしてた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_04.png"]
えっ……そ、それはなんて大変危険な状態に……ウィッグがずれなくて良かった……。
[p]
[voice storage="data1/ボイス/v_miz3111.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「その時にね、一度だけ寝言で私の名前を呼んでくれて。すごく嬉しかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_00.png"]
[voice storage="data11/ボイス/v_asa1224.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　名前……呼んだ？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3112.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん。『瑞穂様』って。私だけじゃなくて、湊やルナの名前も出てきたから、少しだけ残念だったけど。『ルナ様、湊様』って」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_5_0_04.png"]
愕然とした。
[p]
[playse storage="data5/効果音/se1010.ogg" channel="1"]
別に寝言を聞かれたことが恥ずかしかったんじゃない。いまショックを受けたのは、自分が睡眠時にも他人を「様付け」で呼んでいるという、心まで使用人に染まっているという事実だ。瑞穂様やルナ様は普段からその呼び方だから、まだ許容できるけど……湊は駄目だ。湊に様付けしちゃったら、完全にただの使用人だ。あああ……とうとう無意識下ですら心が使用人に……違うのに。今の立場は、あくまで演技なのに。ああ、あああ、あああぁ……。
[p]
[stopse channel="1"]
僕が受けたそんな衝撃なんて露知らず、瑞穂様はにこにこと笑っている。
[p]
[voice storage="data1/ボイス/v_miz3113.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「寝てる朝日は天使みたいにかわいかった……ああ、写真に撮っておけばよかった」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_5_2_00.png"]
[voice storage="data1/ボイス/v_miz3114.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ただ、こんなにかわいいんだから、寝間着ももっとかわいいものを……あ、ごめんなさい。今のものが駄目って言ってるわけじゃなくて、もっと似合うものがあるかなって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_03.png"]
[voice storage="data11/ボイス/v_asa1225.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？　あ、ありがとうございます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
動揺しているせいで、普段の通りに対応できない。言葉がすらすら出てこない。
[p]
[voice storage="data11/ボイス/v_asa1226.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ええと、せっかくですが、使用人が屋敷内で派手な寝間着を着るわけにはいきません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3115.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう？　うん、そうかもね……でも下着くらいはかわいいものを着けていいかも？　今もずっと見えてるけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_00.png"]
[voice storage="data11/ボイス/v_asa1227.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ひゃっ」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
あっ。うわあああああっ！　いま恥ずかしいと思っちゃったああああぁ！　モロじゃなくて、襟口から肩紐が見えてる程度なのに……。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
事前の線引きだと、この段階で自殺するところだった。男として譲っていいラインを少し下げといてよかった。しかもそれだけじゃなくて、とうとう悲鳴まで女用に作った声が先に出ちゃった……使用人であること、女性であることが潜在的に刷りこまれていく……。うう。既に一線は超えてしまった気がするけど、ここからさらにもう一線まで跨がなければ大丈夫……まだ大丈夫！　ここまでは本能的な行動だ。きっと生きるために仕方なかったんだ。自分から求めなければ大丈夫。それこそ、下着の色や形にこだわらなければ……そこを超えたら今度こそ自殺だ。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz3116.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうだ朝日、今度一緒に下着を見に行こう？　かわいいのを買ってあげるから。朝日もせっかくなら、かわいい下着を着けたいよね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_04.png"]
[voice storage="data11/ボイス/v_asa1228.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　あ、はい。かわいいの着けてみたいです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
はい自殺ー！
[p]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se156.ogg" channel="1"]
[cm]
[stopbgm]
[stopse channel="1"]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C07_01A0.ks" target="*MAIN"]
