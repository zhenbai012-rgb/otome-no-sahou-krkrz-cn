; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"私の下であがけ\"|\"１月８日\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/YAAS04.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data12/画像/bg/bg24f.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
翌日の営業は、開店からしばらくお客さまが絶えず、平日スタッフの僕と湊、名波さんと、天王寺さんとキャロルさんの５人でなんとか切り盛りしていた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg61as.png"]
[voice storage="data13/ボイス/v_asa32164.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「お帰りなさいませ、ご主人様。どうぞ、おくつろぎになってください」
[p]
[layopt layer=1 page=fore visible=false]
僕がテーブルを担当してるお客様だけで４組……平日でもこういうことがあるから気が抜けない。僕は４つのテーブルの状態をチェックして、オーダーに応じないといけない。キャロルさんひとりで回せるくらい、フードの注文に余裕があるのは助かった。飲み物が一番利益が出るわりに、提供は誰でも出来て時間がかからない。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg61as.png"]
昼の三時くらいまでは忙しかったけれど、僕の担当のご主人様方が帰られてから、スポットのようにお客さんの入りに空きが出た。
[p]
[voice storage="data13/ボイス/v_y4432033.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「そうなんですかぁ～、新しいカメラ買ったんですね。今度イベント出るから、絶対撮りに来てくださいね。あ、スタンプも溜まってる？　じゃあ撮っちゃおっかな～♪」天王寺さんの担当テーブルのお客さんが、コーヒーのお代わりで３時間目に突入している。彼女は平日も出ているので、宝井さんや小泉さんよりご主人様の人数が多い。今日も天王寺さんのお得意様だけで３組が同時に来店している。みんなライバルってわけでもなく、天王寺さんが間を取り持って、一緒になって楽しんでいた。
[p]
[voice storage="data13/ボイス/v_min32195.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「メイド長、休憩あがったよー。朝日と七愛、一緒に入ってきたら？　私と天王寺だけでもたせとくよ」
[p]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[position layer=4 page=fore left=$c_left top=0]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_01.png"]
お昼に僕が休憩を取れる日はすごく少ない。平日でも２０組くらいは担当することになる・・・湊は１５組で、名波さんはコアなファンの８組くらいが毎日来る。今日は奇跡的に時間が空いたといえるけど、湊はきのうのことをすっかり忘れてるみたいだった。
[p]
[voice storage="data13/ボイス/v_asa32165.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「みな……じゃなくて副店長、私はまだ平気ですから、フロアに……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32093.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「店長は働き過ぎだから、副店長の好意に甘えればいい。用事が済んだら、すぐに戻ります」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
[voice storage="data13/ボイス/v_min32196.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん、お疲れ様ー。あ、お帰りなさいませご主人様！　今日はちょっと早いねえ、仕事抜けてきちゃった？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
湊が接客を始めると、名波さんはこちらを振り返らず、更衣室に向かう。少し腰は引けていたけれど、僕もその後に続いた。
[p]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]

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
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[fx kind="ef02" file="none" show="true"]
[fx kind="effect" motion="def"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[faceimg show="true"]
[layopt layer=4 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[stopse channel="1"]
[stopse channel="2"]
[endif]
[image layer=0 page=back storage="data12/画像/bg/bg62as.png"]
[stopbgm]
名波さんは更衣室に入っても椅子に座らなかった。鏡に向かってメイクを確認する……それはプロのメイド店員としてのたしなみだろう。
[p]
[voice storage="data13/ボイス/v_asa32166.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お、お疲れ様です、名波さん……私も、メイクを直させてもらいますね」
[p]
[position layer=4 page=fore left=$center top=0]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_01.png"]
僕は鏡に向かって、化粧崩れなどを確認する。といっても僕はそんなにベタついたりテカったりもしないので、気にする必要は……、
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data12/ボイス/v_nan32094.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「大蔵遊星。私と二人になったからには、分かってるんだろうな？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_04.png"]
[voice storage="data13/ボイス/v_asa32167.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「っ……な、名波さん、もしかしてここで、『お仕置き』を……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[playbgm storage="data1/音楽/bgm20.ogg"]
[image layer=4 page=fore storage="data12/立ち絵/名波七愛/nan_l_0_0_04.png"]
名波さんはくっ、と退廃的なものを感じさせる微笑みを浮かべると、僕の座っている椅子の背もたれに手を置いてぐっと詰め寄ってきた。
[p]
[voice storage="data12/ボイス/v_nan32095.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「昨日、私が受けた屈辱がどれほどのものか分かるか？　お嬢様のパンツを拾った瞬間、私は三途の川の向こうにいる祖母と笑いあっていた。おばあちゃんはまだ生きているけど」
[p]
[image layer=4 page=fore storage="data12/立ち絵/名波七愛/nan_l_0_0_05.png"]
[voice storage="data13/ボイス/v_asa32168.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの……落ち着いてください名波さん、休憩はそんなに長くないですし、いつ誰が入ってくるか……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32096.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「大丈夫、見られたくないのはお嬢様だけ。天王寺もイギリス人も恐るるに足らない。『遊んでいるだけ』と言えば済むこと」
[p]
[image layer=4 page=fore storage="data12/立ち絵/名波七愛/nan_l_0_0_04.png"]
[voice storage="data13/ボイス/v_asa32169.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「遊ぶ……？　あの、私はお仕置きをされるんじゃなかったんですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32097.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「口答えは許さない。心配しなくてもいい、態度次第では潰しはしない」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_l_0_0_08.png"]
[voice storage="data13/ボイス/v_asa32170.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「つ、つぶ……あの、平和的解決はできませんか？　話せば分かり合えると思うんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32098.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「分かり合える？　私と？」
[p]
[image layer=4 page=fore storage="data12/立ち絵/名波七愛/nan_l_0_0_06.png"]
名波さんは本気で驚いたというように目を見開く。彼女には初めから嫌われているけど、平行線に少しだけ内向きの角度がついたと思っていたんだけれど……。
[p]
[voice storage="data12/ボイス/v_nan32099.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「そんな幻想をいつから抱いていたのかな？　私は湊お嬢様以外に理解されたいとは思わない」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_l_0_0_07.png"]
[voice storage="data13/ボイス/v_asa32171.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はぃ……」思わず語尾が小さくなってしまうほど、名波さんの笑顔からは全く迷いを感じなかった。
[p]
[voice storage="data12/ボイス/v_nan32100.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「仕事に支障があると、あとでお嬢様にばれる。靴だけは脱いであげよう」
[p]
[image layer=4 page=fore storage="data12/立ち絵/名波七愛/nan_l_0_0_03.png"]
[voice storage="data13/ボイス/v_asa32172.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「靴を……も、もしかして……名波さん、そんなことをしたらあなたの足が……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32101.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「侮蔑すべき人間を扱うとき、私は唾を吐きかけるようなことはしない。文字通り、踏みにじりたくなる」
[p]
[image layer=4 page=fore storage="data12/立ち絵/名波七愛/nan_l_0_0_04.png"]
[voice storage="data13/ボイス/v_asa32173.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それで満足していただけるんですね……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
僕は思わず敬語でお伺いを立てる。名波さんは一旦僕から離れると、僕の正面のテーブルの上にあった化粧道具を指さした。
[p]
[voice storage="data12/ボイス/v_nan32102.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「これは邪魔だから、その辺にどけて」
[p]
[image layer=4 page=fore storage="data12/立ち絵/名波七愛/nan_l_0_0_01.png"]
[voice storage="data13/ボイス/v_asa32174.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。それで、一体何を……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32103.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「私がお前より低い位置に座ると思う？　この状況で」
[p]
[image layer=4 page=fore storage="data12/立ち絵/名波七愛/nan_l_0_0_00.png"]
当たり前のことを聞くなとばかりに、名波さんは僕に顎で指示する。もはや反論する余地はない……僕は名波さんの怒りが収まる間は、彼女の奴隷だ。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=4 page=fore visible=false]
名波さんは靴を脱ぐと、僕に渡して床に置かせた。ひとつひとつの行動で僕を服従させるあたり、彼女の気質は根っからの女王様だ。
[p]
[voice storage="data12/ボイス/v_nan32104.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「まあいい、スカートの上からで。見せられたら切り落としたくなりそう」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_l_0_0_08.png"]
[voice storage="data13/ボイス/v_asa32175.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……な、名波さんっ……そこは……っ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
[facehide]
[image layer=11 page=fore storage="data12/画像/ev_after/min33a.png"]
化粧道具をどけたところに名波さんは座って、椅子に座ってる僕の股ぐらに足を伸ばす。そして、スカートの上から僕の股間を足の裏で踏みしめてきた。
[p]
[voice storage="data13/ボイス/v_asa32176.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うぁ……い、痛いです、名波さん……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
指を立てているから、指先が当たる部分がちょっぴり痛い。名波さんは少し足の力を緩めて、ふみふみとゆっくり足を上下させ始めた。
[p]
[voice storage="data12/ボイス/v_nan32105.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「これでは、何があるのかも分からないけど。痛がってるからいいか」
[p]
[layopt layer=11 page=fore visible=false]
[voice storage="data13/ボイス/v_asa32177.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「くぅ……名波さん、どうしてこんな……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32106.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お前にこんなのがついてるから、店の中でお嬢様の下着を脱がせたりするんだ。違うのか？　違うなら言い訳してみろ、この豚野郎が」
[p]
[voice storage="data13/ボイス/v_asa32178.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふぁっ……ち、違いません……言い訳するつもりは……あぅっ……！」
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
名波さんが不意に足を引いて、ぐっと押し出してくる。ずきんと股間に痛みが走って、僕は思わず喘ぐような声を漏らした。
[p]
[voice storage="data12/ボイス/v_nan32107.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「気持ち悪い……女みたいな声で。お嬢様にもそんな声聞かせてるのか？　鼓膜が腐ってもおかしくないな」
[p]
[voice storage="data13/ボイス/v_asa32179.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、今のは痛かったので……我慢しようと思えば出来るんですけど……あぁっ……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32108.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「足が滑っても文句は言えない。これぐらいでは痛くないと言われたら……ほら、どうした？　我慢出来るんじゃなかったのか？」
[p]
[voice storage="data13/ボイス/v_asa32180.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はぁっ……くっ、うぅ……な、名波さん……こんなことしても、何にも……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
ぐりぐり、ぐりぐり。思い切り股間を踏みつけられて、僕は痛みを耐えつつ名波さんの顔を見上げる。
[p]
[voice storage="data12/ボイス/v_nan32109.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「意味があるかどうかは私が決める。もっといい声で鳴いたら解放してやらなくもない」名波さんは本当に容赦なく僕の股間を踏んでくる。加減しているかと思ったらぎゅっと踏みしめてきたりして、時折どうしても苦鳴の声が出てしまう。
[p]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[voice storage="data13/ボイス/v_asa32181.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うぅっ……く……な、名波さん……そんなに激しくしたら……スカートが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32110.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ん……？」
[p]
[cm]
[image layer=11 page=fore storage="data12/画像/ev_after/min33c.png"]
こんな姿勢で足を動かしていたら、下着が見えてしまう。それを暗に指摘しても、名波さんは少しだけ裾を直しただけで、しっかり隠してはくれなかった。
[p]
[voice storage="data12/ボイス/v_nan32111.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「最低……ずっと見えてたのに言わないとか、人をバカにするにも程がある」
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min33b.png"]
[voice storage="data13/ボイス/v_asa32182.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ、今言いましたから、隠してもらえると……あぁっ……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
お願いしても名波さんは聞いてくれず、右と左の足を交互に使って、むぎゅむぎゅと踏みにじり始めた。痛みがずきんと走って、僕は思わず座ったままでのけぞる。
[p]
[voice storage="data12/ボイス/v_nan32112.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「おまえなんかに見られても私は気にしない。ただ、見たこと自体は罪。やっぱりこのまま踏み潰す」
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min33a.png"]
[voice storage="data13/ボイス/v_asa32183.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「や、やめっ……やめてください、それだけは……」
[p]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
これ以上女性らしくなってしまったら、僕は湊の奥さんになってしまうんじゃないか……と冗談じみたことを言えば、多分本当に潰されてしまう。
[p]
[voice storage="data12/ボイス/v_nan32113.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「やめてください？　だったらもっと態度で示すべき。お嬢様のことを私に任せる決意を固めて、今ここで」
[p]
[voice storage="data13/ボイス/v_asa32184.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それはできません……でも、潰さないでください……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32114.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「２つのものを両方共欲しがるなんて……君は少し強欲が過ぎるんじゃないのかな？」
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min33d.png"]
[fx kind="effect" motion="振動継続" shake="1" shake="1"]
[playse storage="data5/効果音/se124.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa32185.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……そ、それはちょっと……うぁぁっ……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
激しい踏みつけが、足指による指圧のような攻撃に変わる。名波さんは足の指を器用に使って、スカート越しの僕の男性の部分をつねるようにする。
[p]
[voice storage="data13/ボイス/v_asa32186.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「くぅっ……い、痛い……痛いです、名波さん……っ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[fx kind="effect" motion="def"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_nan32115.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ルナ様にもっと早く正体がバレてたら、同じことをされていたはず。それとも君のご主人様は、私と違ってお優しかったかい？」
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min33a.png"]
[voice storage="data13/ボイス/v_asa32187.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんなこと……私は……考えたことも……あぅぅっ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
考えたこともないし、ルナ様はこんなことはなさらない。僕が男と分かっても、ここまでのことは……。……そういえば、ルナ様は僕の正体を知ってもあまり動じていなかった。男だということを隠していたことを責めるより、僕と湊のことを心配してくださった。僕は幸福なことに、ルナ様に嫌われてはいない。そうでなくても、お優しいルナ様が、こんなことするわけないんだけれど……。
[p]
[voice storage="data12/ボイス/v_nan32116.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「本当は、自分から踏まれたいと思っていたとか？　だったら本当に、君は救いようのない変態だな」
[p]
[voice storage="data13/ボイス/v_asa32188.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「くぅっ……へ、変態では……ない、ですっ……くぅっ……！」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32117.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あまり声を上げると店に聞こえる。静かにしないと、こちらも手立てを考えなくてはいけない……」
[p]
[voice storage="data13/ボイス/v_asa32189.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「な、なにを……ふむっ……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
名波さんはハンカチを取り出して、僕の口を覆うようにして縛る。フィクションの中でしか見たことのない、猿轡を噛まされてしまった。
[p]
[voice storage="data12/ボイス/v_nan32118.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「君は今日のことを内緒にしなくてはいけない。なぜなら、私が君を隷属させたと知れば、湊お嬢様は私を許しはしないからだ」
[p]
[voice storage="data12/ボイス/v_nan32119.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「けれど君が沈黙すれば、私は少しだけ君のことを許してあげようと思う。悪い提案では無いと思うけれど……どうかな？」
[p]
[voice storage="data13/ボイス/v_asa32190.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふむっ……（頷き）」
[p]
[fx kind="effect" motion="ぴょこ" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32120.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「それなら私は、君が女のような声を出したとしても、もはや蔑むことはないだろう。私にもそれくらいの……」名波さんは語りながらも、柔らかい足の裏で踏み踏みと僕を責め続ける。
[p]
[fx kind="effect" motion="左右"]
彼女が普段絶対に見せない脚線美も、その足による刺激も、下着が見えていることも、僕にとっては大した問題じゃない。けれど僕は、違う理由で変化を起こしつつあった。名波さんは少しずつ違和感に気づき、そして……。
[p]
[stopbgm]
[image layer=11 page=fore storage="data12/画像/ev_after/min33c.png"]
[voice storage="data12/ボイス/v_nan32121.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「なに？　段々硬くなってきているような……」
[p]
[playbgm storage="data1/音楽/bgm23.ogg"]
[voice storage="data13/ボイス/v_asa32191.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
僕は喋れない状態なので、羞恥の余りに顔を真赤にすることしか出来ない。
[p]
[voice storage="data12/ボイス/v_nan32122.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「もしかして……これが、男の生理現象？　膨張してる……？」
[p]
[voice storage="data13/ボイス/v_asa32192.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「っ……」本当に分からない、と言った顔で名波さんが言う。彼女は知識が豊富だと思っていたけど、男性のこういう状況に際するのは初めてなんじゃ……。
[p]
[playse storage="data5/効果音/se159a.ogg" channel="1"]
ど、どうしよう……名波さんが激昂しても、逃げたらきっと怒りが収まらない。そうするとお店の円満な経営に支障が……いや、名波さん個人の気持ちも大事なんだけど……。
[p]
[voice storage="data12/ボイス/v_nan32123.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「まだ硬くなってる。まさか……」
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min33b.png"]
[stopse channel="1"]
名波さんは顔を赤らめると、スカートの裾を引いて、見えている下着を隠そうとする。けれどやっぱり、僕の角度からは見えてしまっているままだ。
[p]
[voice storage="data12/ボイス/v_nan32124.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「下劣な視線で私のスカートの中を見て、それで大きく……度し難い豚だな、君は」
[p]
[voice storage="data13/ボイス/v_asa32193.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
そうじゃないんだけど、言っていいのかな……女の子にもプライドがあるから、なかなか言いづらい。というかまともにしゃべれない。
[p]
[voice storage="data12/ボイス/v_nan32125.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あ、あぁん？　なんだその反抗的な目は。言い訳出来る状態じゃないだろう、この発情期のオス犬が」
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min33a.png"]
[voice storage="data13/ボイス/v_asa32194.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……（ふるふる）」
[p]
[fx kind="effect" motion="左右"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[image layer=11 page=fore storage="data12/画像/ev_after/min33b.png"]
[voice storage="data12/ボイス/v_nan32126.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……ん？　何か言いたげ……沈黙しろと言ったはずだけど、それでも話したい？」
[p]
[voice storage="data13/ボイス/v_asa32195.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……（こくり）」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[image layer=11 page=fore storage="data12/画像/ev_after/min33a.png"]
[voice storage="data12/ボイス/v_nan32127.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「生意気な……まあいい、一回だけ喋らせてあげる。次はお前のパンツを口の中に詰めてやるからな」
[p]
[voice storage="data13/ボイス/v_asa32196.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふぁっ……ち、違うんです名波さん。私は、あなたのことで反応してるわけじゃないんですっ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32128.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「言い訳するのか。それで？」
[p]
[voice storage="data13/ボイス/v_asa32197.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その……『君』っていうのと……『あぁん？』っていう言い方が……ルナ様みたいだなと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32129.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「つまり私のスカートの中に興味はなくて、ルナ様に偶然口調が似たから反応したということ？」
[p]
[voice storage="data13/ボイス/v_asa32198.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。名波さんの脚は綺麗だと思いますけど、私は全然、」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[stopbgm]
[voice storage="data12/ボイス/v_nan32130.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「何寝言抜かしてんだこのドグサレ下水道がァァァァッ！」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[image layer=11 page=fore storage="data12/画像/ev_after/min33d.png"]
[fx kind="ef02" file="effect/集中線2"]
[playbgm storage="data1/音楽/bgm21.ogg"]
[playse storage="data12/効果音/se817.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa32199.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ひぃっ……ご、ごめんなさいごめんなさい、でも本当に反応はしてないので、それだけは言っておかなければいけないなと思いましてっ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32131.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「私が勝手に恥ずかしがってるって言うつもりかァァ！　この腐れ◯×△が硬くなってることには変わりはねェだろうがァァァ！　あァン！？」
[p]
[voice storage="data13/ボイス/v_asa32200.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あいたっ、いたたっ……だ、駄目です、そんなに強く踏まれたら、私……」
[p]
[fx kind="effect" motion="振動継続" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[playse storage="data5/効果音/se124.ogg" channel="2"]
[voice storage="data12/ボイス/v_nan32132.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ちょっと『君』とか言っただけでそれかァァ！　どんだけ刷り込まれてんだこのクズ！　クズクズクズ！」
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min33d.png"]
[fx kind="ef02" file="none"]
[stopse channel="1"]
名波さんにしては罵倒の語彙が荒々しい……本当に怒ると、人は言葉を選ばなくなるものだな。
[p]
[voice storage="data13/ボイス/v_asa32201.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あぅぅっ……名波さん……そろそろ休憩の時間が……終わっちゃいます……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32133.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「何ウル目で上目遣いしてんだコラァ！　自分が可愛いとでも思ってんのか、女装男！　女装女装！　もうみんなバラしてやろうか、とりあえず天王寺にでも！」
[p]
[voice storage="data13/ボイス/v_asa32202.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ら、らめぇ！　駄目です名波さん、まだ私を店長でいさせてください！　あぁっ……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32134.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「もういいこのまま潰してやる！　潰したら私のストレスも無くなる！　どうだ悔しいか？　悔しいって言ったら潰してやる！」
[p]
[voice storage="data13/ボイス/v_asa32203.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんな無茶な……痛い痛い……な、名波さんっ、許して……許してくださいっ……そうだ、私反応してました、ほんとは嘘をついて……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[stopse channel="2"]
[playse storage="data5/効果音/se124.ogg" channel="1"]
[voice storage="data12/ボイス/v_nan32135.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「クズが人間様に情けをかけるなァァ！　畜生にはそんなもの要らない、潰れろ潰れろ潰れろ！」
[p]
[voice storage="data13/ボイス/v_asa32204.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「くぅ……だ、だんだん慣れて来ました……結構大丈夫なものなんですね、踏まれても……」
[p]
[fx kind="effect" motion="def"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32136.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「分かった、靴で踏んでやる！　自分で履かせて自分で踏まれるんだ、嬉しいって言え！」
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min33a.png"]
[voice storage="data13/ボイス/v_asa32205.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、嬉しいです……嬉しいですから許してください、名波さんっ……」
[p]
[fx kind="effect" motion="振動継続" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32137.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「誰がお前の喜ぶことなんてするか！　いいか、ちょっとでも私が勘違いしたと思うなよ！　お嬢様に言ったら即座にもぎ取ってやるからな！　死ね死ね死ね死ね！　死んでしまえ！」
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min33d.png"]
[voice storage="data13/ボイス/v_asa32206.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「くぅぅっ……さ、さすが名波さん……ミシンのフットペダルを踏んでるみたいですね……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32138.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「そのだらしない口を、これ以上戯言を垂れ流せないように縫いつけてやろうかァァァ！　オラオラオラァ！」
[p]
[voice storage="data13/ボイス/v_asa32207.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ、あぁ……だ、ダメです……潰れはしませんけど……名波さん、あまり激しくするとスカートが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
ルナ様を思わせる口調に反応してしまった……なんて、ルナ様にも湊にもとても教えられない。僕は名波さんの怒りが収まるまで、甘んじて踏まれ続けた。
[p]
[fx kind="effect" motion="def"]
[stopse channel="2"]
[stopse channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
[faceimg show="true"]
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[return]
[endif]
[image layer=0 page=back storage="data12/画像/bg/bg61as.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
３０分も踏まれ続けたけれど、なんとか悲しい事故は起こらずに済んだ。僕はお店に復帰したけれど、名波さんは運動のしすぎで疲れてしまい、まだ休んでいる。
[p]
[voice storage="data13/ボイス/v_min32197.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「店長、チーフと仲直りできた？　一緒に休憩だから、ちょっとは話したでしょ」
[p]
[position layer=3 page=fore left=$center top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
あれだけ名波さんは叫んでいたけれど、フロアまでは届かなかった。僕は誰も関知し得ない密室で責められていたわけだ。お店では女性の言葉遣いをしないといけない。僕はちゃんと切り替えて、『小倉店長』に戻る。
[p]
[voice storage="data13/ボイス/v_asa32208.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、仲直りできた……と思います。でも今度同じようなことがあったら、どうなっちゃうんでしょうか……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32198.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「またまたー、七愛だって言ってることは過激だけど、ほんとにひどいことしたりはしない子だしね」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[voice storage="data13/ボイス/v_asa32209.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ええと……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32199.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あっ……やっぱり私、親友のこと買いかぶりすぎてた？　見てみぬふりしすぎ？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[voice storage="data13/ボイス/v_asa32210.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いや……私も悪いことをしてしまったと思っているので、そういう時は怒ってもらった方がいいです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32200.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうなると私が無傷なのが申し訳ないっていうか……ねえ、それで何されたの？」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa32211.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……きついお叱りを受けただけだよ？　少しだけ、痛みを伴う行為もあったけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32201.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、ＳＭしてたの？　お店の更衣室で？　それは、私もゆうちょに怒っていい感じじゃない？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[voice storage="data13/ボイス/v_asa32212.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ち、違うよ？　湊が想像してるようなことはなんにも……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_y4432034.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「店長ー、もうすぐ夕方の子来ますから、私も休憩入ってもいいですかぁ？」
[p]
[voice storage="data13/ボイス/v_asa32213.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、チーフがまだ寝てますから、そっと……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32139.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「休憩はもう終わり。副店長、遅くなって申し訳ありません」
[p]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[position layer=4 page=fore left=$c_left top=0]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_01.png"]
[stopse channel="1"]
[voice storage="data13/ボイス/v_min32202.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「チーフとは一度、女同士で腹を割って話す必要があるみたいだねえ……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_01.png"]
[voice storage="data12/ボイス/v_nan32140.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「っ……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_08.png"]
[voice storage="data13/ボイス/v_asa32214.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ、私は何も……そうだ、ご主人様方にご挨拶してきますね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
この場はいったん逃げて、後で僕は黙秘したっていうことを名波さんに伝えるしかない。殺気をひしひしと感じるけれど、僕はメイドとして店内のお客さんに愛想を振りまいた。
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[image layer=0 page=back storage="data12/画像/bg/bg61cs.png"]
宝井さんと小泉さんが夜のシフトに入ってくれて、仕事がぐっと楽になる。僕は厨房に入って、今日は山鳩さんには早めに上がってもらった。そして、今日も最後のお客様を送り出す。名波さんに責められたあとは、時間が経つのが凄く早かった。
[p]
[voice storage="data12/ボイス/v_y4232038.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「それじゃ、お疲れ様です。今日は課題があるから、早く帰らないといけないんで」
[p]
[voice storage="data12/ボイス/v_y4332036.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「先輩、受験を控えてますからね。そろそろバイトも引退の時期じゃないですか？」
[p]
[voice storage="data12/ボイス/v_y4232039.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「ああ、言ってなかったっけ？　私、推薦決まってるから。そうじゃなきゃ、バイトなんて始めるわけないし」
[p]
[voice storage="data12/ボイス/v_y4332037.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「先輩は……本当に生き方が上手というか、なんというか。抜け目ないですよね」
[p]
[voice storage="data13/ボイス/v_y4432035.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「明日菜っち頭いいんや。人は見た目通りってよく言ったもんやなあ、天が二物を与えとる」
[p]
[voice storage="data12/ボイス/v_y4232040.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「天王寺こそ、見た目より性格が丸いっていうのは誇っていいと思うよ。私の地下アイドルのイメージを、がらりと変えてくれたよ」
[p]
[voice storage="data13/ボイス/v_y4432036.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「えー？　まあうちかて、陰では何言ってるか分からへんで。明日菜っちはゆるゆるやとか、ネット掲示板に書き込んでるかもしれへんよ」
[p]
[voice storage="data12/ボイス/v_y4332038.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「あー、ネットの掲示板だったら店長の話ばっかりしてましたね。さっき見たら、店長が人妻って書き込まれてましたけど」
[p]
[voice storage="data13/ボイス/v_asa32215.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ええと……それはある意味で本当ですけど、あまり言いふらさないようにお願いします」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_y4432037.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「チーフの憎しみによる行為とちゃうの？　それやったらうちは半分信じて、半分信じへん。うわさ話なんてそれくらいがええんや」
[p]
[voice storage="data12/ボイス/v_y4232041.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「それで、店長って百合なんですか？　そろそろ疑惑を解いてもらいたいんですけど」
[p]
[voice storage="data12/ボイス/v_y4332039.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「そ、そんなストレートに聞いたら答えづらいですよ。もっと、段階を踏んで…‥」
[p]
[voice storage="data12/ボイス/v_nan32141.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「心配しなくてもいい、店長は百合ではない。みんな、私を信じて」
[p]
[position layer=4 page=fore left=$center top=0]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
[voice storage="data13/ボイス/v_y4432038.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「はぅっ……な、七愛お姉さまにそう言われたら信じるしかないですね。明日菜っちもそれでええやろ？」
[p]
[voice storage="data12/ボイス/v_y4232042.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「逆に天王寺に疑惑が……ま、まあいいや。すみません店長、失礼なこと聞いちゃって」
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data12/ボイス/v_y4332040.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「あとは宝井先輩が援助交際をしている疑惑について、確かめないといけませんね」
[p]
[voice storage="data12/ボイス/v_y4232043.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「どこから出てきたその疑惑。確かにおじさんの常連さんは多いけど、それは副店長も一緒だから。単に、年上の人に受けがいいってだけだから」
[p]
[voice storage="data13/ボイス/v_y4432039.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「うちみたいに若者にモテた方が楽しいで、お金は持ってへんけどな。ほな店長、さいならー」
[p]
[voice storage="data13/ボイス/v_y4532021.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「やっとバラエティ・トーキングが終了しましたか……ふう。メイド長、シーユーです」みんなが帰っていったあと、名波さんが僕の方をじっと見る。ど、どうしよう……正直を言うと逃げてしまいたい。
[p]
[voice storage="data12/ボイス/v_nan32142.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「助けてやったからといって、私が軟化したと思うなよ。お前をいたぶっていいのは私だけだ。またストレスが溜まってきたら踏んでやる。嬉しい？」
[p]
[image layer=4 page=fore storage="data12/立ち絵/名波七愛/nan_m_0_0_04.png"]
[voice storage="data13/ボイス/v_min32203.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「七愛、どこを踏んだの？　ゆうちょが疲れてるから、背中を踏んであげたとか？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_07.png"]
[voice storage="data12/ボイス/v_nan32143.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「い、いいえ……今のは独りごとです。私は小倉店長に、もう何の私怨も抱いていません」
[p]
[position layer=4 page=fore left=$c_left top=0]
[image layer=4 page=fore storage="data12/立ち絵/名波七愛/nan_s_0_0_12.png"]
[voice storage="data13/ボイス/v_min32204.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょは痛みを伴うお仕置きをされたって言ってたけど……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_01.png"]
[voice storage="data12/ボイス/v_nan32144.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「店長は大げさなんです、私はちょっと風紀を乱すのはどうかというのをお説教しただけです。ですよね？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_07.png"]
言ったら殺す、というオーラをぶつけられるかと思ったけれど、名波さんは思いのほか弱々しかった。
[p]
[voice storage="data13/ボイス/v_asa32216.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、ちょっと手の甲をつねられたくらいで……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32205.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほー……それくらいだったんだ。じゃあ七愛、私のこともつねっていいよ。私だって責任あるしね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data12/ボイス/v_nan32145.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「そ、そんな……湊お嬢様の純白の肌に、私の手でわずかでも赤みを残すなんて……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data13/ボイス/v_min32206.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いいのいいの、私が良いって言ってるんだから。こういうこときっちりしないと、友達って言えないじゃん」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[voice storage="data12/ボイス/v_nan32146.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「と、友達……私はどちらかと言えばそれ以上の……いえ、分かりました。お嬢様のお気持ちは」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_04.png"]
名波さんは湊にそろそろと手を伸ばす。湊は手の甲を出してつねってもらおうとするけれど、名波さんは凄く緊張していてなかなか手が出せない。
[p]
[position layer=4 page=fore left=$center top=0]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_04.png"]
[voice storage="data12/ボイス/v_nan32147.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「え、えいっ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data13/ボイス/v_min32207.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おおっ……七愛、こんなくらいしかつねらなかったの？　全然痛くないよ？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_07.png"]
[position layer=4 page=fore left=$c_left top=0]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
ぷに、と手の甲をつまんだくらいだから、痛くも何ともないだろう。名波さんは顔を真赤にして嬉しそうにしてる。
[p]
[voice storage="data12/ボイス/v_nan32148.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ですから、店長は大げさなんです。湊お嬢様の方が、よっぽど我慢強くていらっしゃいます」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_07.png"]
[voice storage="data13/ボイス/v_min32208.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょの方が百倍くらい我慢強いはずなんだけど……あれぇ？」
[p]
[voice storage="data13/ボイス/v_asa32217.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あはは……僕もすっかり痛がりになっちゃったのかな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32209.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふーん……そうなんだ。まあいいか、私もお仕置きしてもらったし、これで許してもらえた？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data12/ボイス/v_nan32149.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「はい、初めからお嬢様に対しては、忠誠と愛情以外は存在していませんし」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
[voice storage="data13/ボイス/v_min32210.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあ……今度から、もし見ちゃっても大目に見てくれたりする？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_13.png"]
[stopbgm]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_01.png"]
[playse storage="data12/効果音/se505.ogg" channel="1"]
[voice storage="data12/ボイス/v_nan32150.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「っ……そ、それは……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[playbgm storage="data1/音楽/bgm21.ogg"]
[voice storage="data13/ボイス/v_asa32218.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「み、湊、それはちょっと……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
まさか湊がそんな大胆なことを言うなんて……心の準備が出来てなかった僕は、不意を打たれて胸を高鳴らせてしまう。
[p]
[voice storage="data13/ボイス/v_min32211.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私たち、ふたりきりの時間って、家でもあまり持ててないんだ。休みも少ないし……分かってはいるけど、放っておくと家庭の危機っていうか……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_16.png"]
[voice storage="data12/ボイス/v_nan32151.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お、お嬢様……か、家族といっても、まだ同棲は仮段階というか、仕方なしの措置では……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_04.png"]
[stopse channel="1"]
[voice storage="data13/ボイス/v_min32212.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ううん、この人がルナのとこ行きたい？　って聞いても私の方がいいっていうから。だったら、もう一生一緒にいるしかないかなって。ねー」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_14.png"]
[voice storage="data13/ボイス/v_asa32219.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……でも湊、それ以上ここで言うと、大事な友達の心にヒビが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32213.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そんなことないよね？　七愛は優しいもんね、最後にはゆうちょのこと許してくれるよね」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_10.png"]
[voice storage="data12/ボイス/v_nan32152.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あ……嗚呼……あ亜ァＡぁ……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_08.png"]
こ、これはいけない……名波さんががたがたと震え始めてる。彼女の中で僕を完全に許容することは、アイデンティティを維持できないほど苦痛なんだ。
[p]
[voice storage="data13/ボイス/v_min32214.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうだ、七愛がせっかくみんなとも打ち解けられてるから、そろそろお疲れ様会でもしよっか。その日はお店、早めに閉めちゃって」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[voice storage="data13/ボイス/v_asa32220.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それはいいアイデアだね。みんな頑張ってくれてるし、広橋さんもそういうことになら予算の許可をくれると思う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32215.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「せっかくだからもっと仲良くして結束を固めたいよね。宝井は春になったら卒業しちゃうし、今のうちに……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
僕は湊に手を引かれ、更衣室に向かう。最後に振り返ると、名波さんは床に膝をついて呆然としていた。
[p]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[layopt layer=3 page=fore visible=false]
[playse storage="data5/効果音/se018.ogg" channel="1"]
……帰り道は湊とふたりで話させてあげよう。僕に出来る償いは、今のところそれくらいしかなかった。
[p]
[stopse channel="1"]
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
[jump storage="scenario/アフター/YAAS04.ks" target="*MAIN"]
