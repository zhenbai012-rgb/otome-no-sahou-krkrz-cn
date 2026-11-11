; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"星の王子さま\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/L12_04D2.ks" target="*MAIN"]
[endif]
[eval exp="1"]
[endif]

*REPLAY1
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[eval exp="1"]
[endif]
[if exp="Q.AVG_SceneOnSkip==1"]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=640 top=360]
[image layer=base page=fore storage="data2/画像/bg/bg07c.png" opacity=$FF]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore left=640 top=360]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png" opacity=$FF]
[fx kind="effect" file="effect/effect01" motion="def" show="true" x="0" y="0" z="0" ax="0" ay="0" az="0" scalex="100" scaley="100" scalez="100" rotx="0" roty="0" rotz="0" pri="-10" addpri="0" align="left:top" time="0" move="linear" movepow="100" alpha="$FF" mulcolor="$FFFFFF" addcolor="$000000" blend="pass" texfilter="pass" speed="100" imgfilter="none" voltype="se" vol="100" dchannel="0"]
[playbgm storage="data1/音楽/bgm01.ogg" vol="100" loop="true" time="800" pan="50" voltype="bgm"]
[endif]
[eval exp="0"]
うん、ルナに主導を渡したら酷いことになるのはわかってるし……。
[p]
[facehide]
[voice storage="data14/ボイス/v_yuu0756.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「やっぱり男として彼氏らしくいたいと思うよ」
[p]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore left=640 top=360]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png" opacity=$FF]
[voice storage="data1/ボイス/v_lun6082.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うん。君が望むならそれで構わない」
[p]
[voice storage="data14/ボイス/v_yuu0757.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「なんだかまだ少し慣れない気持ちはあるけど」でも実はルナとの触れあいもあるかなと思ってたから、一人の間にケータイからネットを見て、色々調べたりもしてみた。昨日（正確には今日）よりは上手くできるはず。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=13 page=fore visible=false]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg07c.png"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_2_0_00.png"]
[faceimg show="true"]
んしょ、とルナを膝の上から下ろす。
[p]
[voice storage="data1/ボイス/v_lun6083.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん？」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_2_0_07.png"]
[voice storage="data14/ボイス/v_yuu0758.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「いや、対等な立場だからどっちがリードっていうわけじゃないんだけど、少しこっちからしたいことを言ってみようかなと思って」
[p]
[layopt layer=7 page=fore visible=false]
[cm]
ルナの細い肩をきゅっと抱く。その目がちらりと僕の手を見ていた。
[p]
[voice storage="data1/ボイス/v_lun6084.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「なるほど、君のしたいことか。それも興味あるな」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_2_0_10.png"]
[cm]
正面からこうして見ていると、ルナの顔はとても整っているのがよくわかる。このひとは美人だ。少し肌や髪の色に反応して、きちんとまっすぐに顔を見るひとが少なかったのかもしれない。だけどこうして正面にいればわかる。自分には勿体ないほどの綺麗なひとだった。
[p]
[voice storage="data14/ボイス/v_yuu0759.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「キス、したいと思ってた」
[p]
[voice storage="data1/ボイス/v_lun6085.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「キスか。悪くない。私も君としたいと思っていた」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_2_0_12.png"]
[voice storage="data1/ボイス/v_lun6086.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「こうして肩を抱かれ、君の手に扱われながらキスをするとは思わなかったが。少し緊張をする」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_2_0_10.png"]
[voice storage="data14/ボイス/v_yuu0760.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ルナ、目を閉じて」
[p]
[voice storage="data1/ボイス/v_lun6087.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん。まあいいだろう」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_2_0_12.png"]
[cm]
ルナはあくまで対等な立場を意識している様子で、一度僕の言葉を吟味してから目を閉じた。
[p]
[voice storage="data1/ボイス/v_lun6088.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_2_0_11.png"]
[voice storage="data14/ボイス/v_yuu0761.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「んっ……」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun6089.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んむ」素直にキスを受けいれてくれてる。最優秀賞を取ったときの流れから考えて、わりといい雰囲気だ。
[p]
[voice storage="data14/ボイス/v_yuu0762.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ん……」首筋にキスをした。ぴくんとルナの身体が震える。
[p]
[voice storage="data1/ボイス/v_lun6090.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んっ……」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_2_0_16.png"]
[voice storage="data1/ボイス/v_lun6091.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん、ん、ん？　意外と手が早いな。いや君だからいいんだが、積極的だな」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_2_0_13.png"]
[voice storage="data14/ボイス/v_yuu0763.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「朝日のときにルナからされたようにしてみようと思って」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun6092.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「それは困る」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_2_0_08.png"]
[cm]
びしりと拒否された。
[p]
[voice storage="data14/ボイス/v_yuu0764.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「なんで？」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun6093.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「だって私と朝日は主従関係だったんだ。今の君と私の関係とは違う」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_0_08.png"]
[voice storage="data14/ボイス/v_yuu0765.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「そのまま同じことをするわけじゃないよ。ルナの積極性を真似しようと言ってるだけで」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun6094.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「当たり前だ。同じことなんてされてたまるか」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_2_08.png"]
[voice storage="data1/ボイス/v_lun6095.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私が朝日をどれだけ弄りたおしたと思ってるんだ。スカートをぎりぎりまでめくれなんて言われたら、たとえ将来の夫だろうと私は八千代にチクる」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_2_00.png"]
[voice storage="data14/ボイス/v_yuu0766.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お願いやめて。他人を巻きこむのはずるいよ。というか自分が言ったことだよ？」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun6096.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私が言ったのは朝日に対してだからいいんだ。朝日は私の言うことを何でも聞いてくれるからな」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_0_04.png"]
[voice storage="data14/ボイス/v_yuu0767.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ルナは朝日ばっかり好きだなあ。遊星も好きになってよ」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[cm]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png"]
[layopt layer=1 page=fore visible=false]
[facehide]
よいしょと持ちあげ、再びルナを膝の上へ載せた。
[p]
[voice storage="data1/ボイス/v_lun6097.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君、けっこう力あるな……」
[p]
[voice storage="data14/ボイス/v_yuu0768.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「男の子だからね」
[p]
[voice storage="data1/ボイス/v_lun6098.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そんな力で押し倒されたら、非力な私じゃ抵抗できないな」
[p]
[voice storage="data14/ボイス/v_yuu0769.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「強引なことはしないよ。ルナに嫌われたくないから」柔らかく肩を抱く。ルナは自分で言った通り、無駄だと思っているのか抵抗はしなかった。続けて耳たぶにキスをした。背後から咥えこみ、ちろりと舌を這わせる。
[p]
[voice storage="data1/ボイス/v_lun6099.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん……」ぺろぺろと耳たぶを舐めていくと、ルナの身体が少し震えているのに気が付いた。
[p]
[voice storage="data1/ボイス/v_lun6100.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「くっ……く、くぅ……！」くすぐったそう……。でも今はルナを抱きたいと思ってしまっているから、愛撫を続けようと耳の中へ舌を差しこんだ。
[p]
[voice storage="data1/ボイス/v_lun6101.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ほおおぉぉおおおぉおぉお……」
[p]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11b.png"]
[cm]
ルナはなんとも言えない微妙な声をあげた。
[p]
[voice storage="data1/ボイス/v_lun6102.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「なんだそれは……尋常じゃないくすぐったさだ……よしわかった、やめよう」
[p]
[voice storage="data14/ボイス/v_yuu0770.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「今日は最後までしちゃ駄目？」
[p]
[voice storage="data1/ボイス/v_lun6103.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君、ストレートだな。恥ずかしくなってきた」
[p]
[voice storage="data14/ボイス/v_yuu0771.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「恥ずかしいかな。ルナが来てくれた時から思ってたんだけど」
[p]
[voice storage="data1/ボイス/v_lun6104.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ほう。そのつもりでいたと」
[p]
[voice storage="data14/ボイス/v_yuu0772.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「うん。ショーのこととか一ヵ月どうやって過ごしてたかとか、話したいこと、語りたいことが多すぎて実は困ってたんだ」
[p]
[voice storage="data14/ボイス/v_yuu0773.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「全部話すには時間がないし、これからゆっくり話していきたいと思ってたところで」
[p]
[voice storage="data14/ボイス/v_yuu0774.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「だけど気持ちだけは抑えきれないから、ここでぶつけたい。ルナが許してくれるなら肌と肌で触れあいたい」
[p]
[voice storage="data1/ボイス/v_lun6105.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「それは君、ずるいだろう。今日の出来事や離れてた間のことなんて出されたら、私に拒否ができるはずもない」
[p]
[voice storage="data14/ボイス/v_yuu0775.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「じゃあどうしても我慢できないことがあれば言ってね」ぺろりと耳たぶを舌でなぞった。
[p]
[playbgm storage="data1/音楽/bgm42.ogg" time="2000"]
[voice storage="data1/ボイス/v_lun6106.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「無理ぃ……」まさかの二秒で降参だった。
[p]
[voice storage="data14/ボイス/v_yuu0776.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「じゃあここなら？」首筋に舌を這わせる。あまり刺激しすぎないようにそっと。
[p]
[voice storage="data1/ボイス/v_lun6107.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「くすぐったぃ……」どうしても駄目みたいだった。
[p]
[voice storage="data14/ボイス/v_yuu0777.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「じゃあ服の上からなら」
[p]
[voice storage="data1/ボイス/v_lun6108.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うん」ルナは敏感みたいだ。朝日のときもけっこう触れたことはあったと思うけど、そこまで反応してないのは気持ちに拠るところが大きいのかな。服の上から胸をゆっくりと揉んでみる。
[p]
[cm]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11d.png"]
[voice storage="data1/ボイス/v_lun6109.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「……ん」
[p]
[voice storage="data14/ボイス/v_yuu0778.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「気持ちよかったら言ってくれると嬉しい。僕も経験がなくて、どうすればいいのか実はよくわかってないから」
[p]
[voice storage="data1/ボイス/v_lun6110.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「もうちょっと続けてみないとなんとも言えないな」
[p]
[voice storage="data14/ボイス/v_yuu0779.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「うん」言われた通りにしばらくルナの胸を柔らかく揉んでみる。
[p]
[voice storage="data1/ボイス/v_lun6111.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んー……」
[p]
[voice storage="data14/ボイス/v_yuu0780.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「どう？」
[p]
[voice storage="data1/ボイス/v_lun6112.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んー……」
[p]
[voice storage="data14/ボイス/v_yuu0781.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「やっぱり露出してる肌に触れちゃ駄目？」
[p]
[voice storage="data1/ボイス/v_lun6113.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「さっきみたいなのはごめん被る。耐えられるはずがない」くすぐったいのは駄目みたいだ。
[p]
[voice storage="data14/ボイス/v_yuu0782.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「じゃあ足なら？」
[p]
[voice storage="data1/ボイス/v_lun6114.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「足……まあいいだろう」この体勢だと足も触れにくいし……ちょっと体勢を変えてみよう。よっこいしょ。
[p]
[cm]
[cm]
[layopt layer=13 page=fore visible=false]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun15a.png"]
そしていざ触れてみると、ルナの足は折れそうなくらい細いということを実感した。
[p]
[qlie tag="savefilter" arg="1"]
[voice storage="data1/ボイス/v_lun6115.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「しかしだからといって、何故こんな恥ずかしい体勢になった……」
[p]
[voice storage="data14/ボイス/v_yuu0783.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「大丈夫、後ろからなら見えないよ」
[p]
[voice storage="data1/ボイス/v_lun6116.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「普通に上からまさぐるんじゃ駄目だったのか」
[p]
[voice storage="data14/ボイス/v_yuu0784.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「すぐに逃げられそうで」よく私のことをわかってるじゃないかと言わんばかりの鼻息が聞こえた。ルナのこういう弱点ですら得意げに対応するところはかわいいな。
[p]
[voice storage="data14/ボイス/v_yuu0785.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「どうしても駄目なら言ってもらいたいけど、少しでいいから我慢してね」
[p]
[voice storage="data1/ボイス/v_lun6117.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「後がないから少し厳しくなったな」指先をルナの内腿へ当てた。あまりくすぐったがらないといいけど……。
[p]
[voice storage="data1/ボイス/v_lun6118.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「終了……」ルナはまるで我慢ができない子だった。
[p]
[voice storage="data14/ボイス/v_yuu0786.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「もう少しだけ頑張ってみて欲しいな」
[p]
[voice storage="data1/ボイス/v_lun6119.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「本当にもう少しだけな」一瞬でも触ったら、即座に終了宣告されそうな気配だ……。仕方ないので直に触れることは諦め、靴下の上から指でなぞってみた。
[p]
[voice storage="data1/ボイス/v_lun6120.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はッ……」ぶるりと身体が震えた。たった少し、しかも布の上から触ってそれだと、直の肌なんて無理だった。我慢できない子だなんて言ってごめんね。
[p]
[voice storage="data1/ボイス/v_lun6121.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はっ、ふッ……はっ、ううっ……」
[p]
[voice storage="data1/ボイス/v_lun6122.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はあっ……あ、はぁ……っ、んっ、ううぅ……はっ……」
[p]
[voice storage="data1/ボイス/v_lun6123.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ぅ……ど、どうだっ？　今回はわりと我慢できてる方じゃないか？　少しくすぐったいが、私もこれなら大丈夫だ」
[p]
[voice storage="data14/ボイス/v_yuu0787.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「よかった！　さすがはルナ、意思が強いよ」
[p]
[voice storage="data1/ボイス/v_lun6124.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「まあな」ルナは勘が鋭いから、おだてるのも簡単じゃなかった。ガーターの上からさらにさらさらと指でなぞる。
[p]
[voice storage="data1/ボイス/v_lun6125.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はっ……は、あっ……ううぅ……んッ！　うう……くすぐったすぎる……！」
[p]
[voice storage="data1/ボイス/v_lun6126.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はあっ、あっ……やっ、ああっ……うあっ……あ、ああっ……んっ！　はッ……あっ」
[p]
[voice storage="data1/ボイス/v_lun6127.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うああっ……んっ！　ふっ、はあっ……あぅ……き、君にこんな扱われ方をする日が来るなんてな……」
[p]
[voice storage="data14/ボイス/v_yuu0788.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「僕を朝日とカウントしなければ、まだ出会って二日目だけど」
[p]
[voice storage="data1/ボイス/v_lun6128.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うるさい夫。愛の深さに日数なんて関係あるか。もっと丁重に扱え」
[p]
[voice storage="data14/ボイス/v_yuu0789.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「これでも丁寧にしてるつもりなんだ」
[p]
[voice storage="data1/ボイス/v_lun6129.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「もう足はいい……くすぐったくて疲れた」と言われても、露出してるところは全て駄目だしされたし、他に感じてくれそうな場所もない。考えた末、それなら最初からここに触れてみようという結論に達した。
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun15b.png"]
[voice storage="data1/ボイス/v_lun6130.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「えっ……」ルナの大切な場所に下着の上から触れてみる。意外なことに、指の先にネトネトした粘液が絡みついてきた。ルナが気持ちいいと思ってくれてたのかな？
[p]
[voice storage="data1/ボイス/v_lun6131.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ひうっ……！　そ、そこは一番駄目だろう……！」
[p]
[voice storage="data14/ボイス/v_yuu0790.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「でもここは最後には触れる場所だから、今の内に慣れておくのも手かも」
[p]
[voice storage="data1/ボイス/v_lun6132.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「くっ、確かにどのみち触れることには変わりないか……わかった、我慢する」指で力を加えながら、時間を掛けてその周辺をこねた。
[p]
[voice storage="data1/ボイス/v_lun6133.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うっ、ひっ、ひうっ……なっ、くっ……このくらいでっ……んんッ！」
[p]
[voice storage="data1/ボイス/v_lun6134.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はあっ……や、やっぱり駄目かもしれない……ひうううっ！」ルナの意思が弱い……普段はあれほど意思が強いのに。だけど身体のことだから、我慢できないものはできないか……あれ？ふと指に感じた違和感。今まで自分だけが力を加えていると思ってたけど……ちょっと指に力を加えるのをやめてみよう。
[p]
[voice storage="data1/ボイス/v_lun6135.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はっ……はっ、ううっ……こんな、ことはっ……んっ！」
[p]
[voice storage="data1/ボイス/v_lun6136.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んんッ……！　んっ、はっ……は、ううっ……んッ！」ルナが自分から身体を押しつけてくれていた。駄目だと言いつつも、気持ちよくなろうとする努力はしてくれてたみたいだ。それならもう少し続けてみよう……。
[p]
[voice storage="data1/ボイス/v_lun6137.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んっ、はっ、ああっ……くっ、こんな声っ……はっ、ああっ」
[p]
[voice storage="data1/ボイス/v_lun6138.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ふあっ、あっ……あ、ああっ……んっ、くううっ……はっ、はあっ」ルナの動きに合わせて、深追いしない、押しつけてきたら軽く力を加えてあげる、を保ってたら嫌がったりはしなくなってきた。だんだんそれが自然になってきた。ルナへの愛撫が上手くできている。
[p]
[voice storage="data1/ボイス/v_lun6139.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はっ、ああぅ、あっ……ふっ、はッ……んんんっ……はッ、ああっ、くっ……」
[p]
[voice storage="data1/ボイス/v_lun6140.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ううくっ……！　んッ！　ああぅ、うっ……くっ、夫から好きなように扱われるこの悔しさ……くっ！」悔しいんだ。というか夫って。嬉しいから先へ進んでみた。自分の指をルナの中へ侵入させる。
[p]
[voice storage="data1/ボイス/v_lun6141.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ふあああああああっ……！」びくん！と跳ねるほど反応した。あのルナが……というか。
[p]
[voice storage="data14/ボイス/v_yuu0791.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「昨日血が出てたのと関係してるんじゃ……まさか痛むんじゃないよね！？」だとしたら今日は行為自体が中断だ。あまりに大きな反応を見て、不安になった僕はそう尋ねた。だけどルナは不満気な声で……。
[p]
[voice storage="data1/ボイス/v_lun6142.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「くっ……！　そ、そんな心配のされ方をしたら、事実を答えなくてはいけないじゃないか……！」
[p]
[voice storage="data1/ボイス/v_lun6143.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君のしたことに対して、快感を得た私が我慢できずに声を漏らした！　なにか問題でも！？」怒られた。
[p]
[voice storage="data1/ボイス/v_lun6144.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君は行為の途中で喋りすぎだな。もう少し無口な対応を求める」ぷんすかされた。ごめんなさいとしか言い様がない。じゃあ続けるねとも言えない僕は、黙ったまま指を動かした。
[p]
[voice storage="data1/ボイス/v_lun6145.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あああぁふううううっ……！　い、いきなり再開するなら、それくらいは教えてほしいんだがっ！？」なんという手のひら返し。ここまできたら一度徹底的に怒られて、ルナの求めるものを知ることにした。
[p]
[voice storage="data14/ボイス/v_yuu0792.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「気持ちいい？」
[p]
[voice storage="data1/ボイス/v_lun6146.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そんな恥ずかしいことを言うひとがっ……ああああっ、あっ！　やっ、ひうっ！　やあっ！　感想なんて聞くなっ」
[p]
[voice storage="data14/ボイス/v_yuu0793.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「次は人差し指を鉤型にして、内壁を掻くようにして暴れさせるよ。あと中指も入れるね？」
[p]
[voice storage="data1/ボイス/v_lun6147.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「か、解説はよせ、どんな羞恥プレイっ……ああ、あああっ……ふあっ、あはッ……やっ、うああっ！　黙ってしてもらいたいっ……！」
[p]
[voice storage="data14/ボイス/v_yuu0794.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「…………」
[p]
[voice storage="data1/ボイス/v_lun6148.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あああっ、あ、ひあっ……あ、ひゃあうっ！　指、駄目っ、馬鹿、ああっ、あああっ……へ、返事くらいほしいっ……！」ルナって……もしかして……。
[p]
[voice storage="data1/ボイス/v_lun6149.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はあっ、もうっ、指は嫌だ……かと言って、舌はもっと嫌だ……」
[p]
[voice storage="data14/ボイス/v_yuu0795.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「それじゃ何もできないよ……？」
[p]
[voice storage="data1/ボイス/v_lun6150.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「最後まで……すればいいだろう……？　今なら……」最後まで……。もちろん始めたからには、最終的にするつもりではあったけど、改めてルナから言われれてごくりと唾を飲んだ。今のルナにしても大丈夫かなという不安と、昨日は女装してたから、初めて男として……という緊張もある。
[p]
[voice storage="data1/ボイス/v_lun6151.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「とにかく指はもう嫌だ……」ルナはぐったりしてる。僕はやや出しにくい状態に苦戦しつつも自分の体の一部を取りだし、ルナの入り口へ宛てがった。
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun15c.png"]
[voice storage="data1/ボイス/v_lun6152.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あっ……ああああああっ！」それは昨日の苦戦が嘘に思えるほど、ずるりと一気に彼女の中へ呑みこまれた。
[p]
[voice storage="data14/ボイス/v_yuu0796.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「きつかったら言ってね……ふっ？」
[p]
[voice storage="data1/ボイス/v_lun6153.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んっ！　ああっ、くっ……ふっ、はあっ、んんんんっ……んっ！」
[p]
[voice storage="data1/ボイス/v_lun6154.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はあっ、あっ、ある意味きついがっ……これをしないと、君が満足しないだろう？」
[p]
[voice storage="data14/ボイス/v_yuu0797.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「うんじゃあ、最後まで……」ルナは僕の上で動きにくい体勢だ。腰を両手で掴み、下から彼女を突きあげた。
[p]
[voice storage="data1/ボイス/v_lun6155.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はっ、やっ、ああっ、やっ……！　やあっ、はッ、なっ、ああっ、ううっ……」
[p]
[voice storage="data1/ボイス/v_lun6156.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「なんで私がこんな声をっ……ううっ、必死に腰を振る君を冷静な目で見下ろしてやるつもりだったのに……！」そんなこと考えてたんだ。どうりでやたら余裕ぶりたがるとは思ってた。
[p]
[voice storage="data14/ボイス/v_yuu0798.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「昨日はここまでじゃなかったけど……」
[p]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「…………」
[p]
[voice storage="data1/ボイス/v_lun6157.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「昨日は、半分くらい痛みが混じってたんだ……だから今日とはぜんぜん感覚がちがう」あ、それで……でもそれを理解してるってことは認めたってことで……。
[p]
[voice storage="data14/ボイス/v_yuu0799.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「それは、ルナが感じやすい体質ってこと――」
[p]
[voice storage="data1/ボイス/v_lun6158.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んんーっ！　んっんんーっ！　んんんんっんー！」口を必死に閉じて声を出さないようにしてる。
[p]
[voice storage="data14/ボイス/v_yuu0800.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「できれば素直に気持ちよくなってくれると嬉しい。僕も気持ちいいし」
[p]
[voice storage="data1/ボイス/v_lun6159.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うそだ……まだ全然余裕あるじゃないか……あああっ、ふうっ、はあっ……！」
[p]
[voice storage="data14/ボイス/v_yuu0801.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「もしかしたら気持ちよくなるには時間かかるのかも。昨日もそうだったし」自分がその快感に辿りつくため、腰の動きを速めてみる。そのせいでルナが前のめりに倒れてきた。
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun15d.png"]
[voice storage="data1/ボイス/v_lun6160.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あっ！　やっ、なんだ、こんなのっ……はっ、聞いてないっ……」
[p]
[voice storage="data1/ボイス/v_lun6161.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はあっ、あっ、ああっ……！　んっ、ふあっ、あっ……んんっ……んっ、あああ！」僕の敬愛した、愛しいひとが足を広げて乱れてる。複雑な心境だった。彼女を汚したくなかった自分もいるし、こんなに感じてくれて嬉しいという気持ちもある。頭の中に舞台へ立ったルナの姿が浮かんできた……あの、この世の何よりも美しいと思ったひとを今こうして自分が愛してる……この背徳感に似た感情が、僕の快感を押しあげ始めた。この時間がとても愛しい……。
[p]
[voice storage="data1/ボイス/v_lun6162.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ふっ、あっ、はっ……！　ああっ、やっ、んっ……あ、ああああっ！」
[p]
[voice storage="data1/ボイス/v_lun6163.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「もっ、ああっ、くっ……ああっ、ふああっ……ううっ、んっ！　んっ、はあっ……」
[p]
[voice storage="data1/ボイス/v_lun6164.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うううっ、私の、夫は……なかなか意地悪だなっ……ううっ、朝日に会いたい……！」
[p]
[voice storage="data14/ボイス/v_yuu0802.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「うん、わかった……ふっ、次は、ルナの希望通りにするっ……朝日になって会うよ」
[p]
[voice storage="data1/ボイス/v_lun6165.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「本当か！？」
[p]
[playse storage="data5/効果音/se153.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu0803.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「嬉しそうだね……もっと遊星も好きになってってば」
[p]
[voice storage="data1/ボイス/v_lun6166.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「だから愛してると言ってる……でも恋人とは……んっ！　はっ、あああっ、あっ……朝日とは色んな大切な時間を共有したから……」これも複雑な気持ちだけど、やっぱり嬉しい。ルナがそう望むなら二人分愛してほしい。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun6167.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ああっ、ぁ、ああっ……もうっ……きつっ……はっ、あああっ」快感に耐えられず前のめりになり始めたルナは、とうとう僕の体から降りて椅子に掴まった。
[p]
[cm]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun16a.png"]
[voice storage="data1/ボイス/v_lun6168.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はああっ、あっ、ううっ……な、なんだこの体勢っ……こんなの、やだっ……」自分の格好を瞬時に理解したルナは、そのポーズの恥ずかしさに耐えきれず首を横に振った。
[p]
[voice storage="data14/ボイス/v_yuu0804.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ごめん、ルナっ……僕はこのままがいいっ……」
[p]
[voice storage="data1/ボイス/v_lun6169.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「えっ……？」
[p]
[voice storage="data14/ボイス/v_yuu0805.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「気持ちよくて……このままだと昨日の……最後のあの……」
[p]
[voice storage="data1/ボイス/v_lun6170.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君が気持ちよくなったときの……出そうなのか？」見えないと思うけど頷いた。だけどきちんと伝わっていたみたいで、ルナは腕にぎゅっと力を込めて、もうこの体勢を嫌がらなくなった。
[p]
[voice storage="data14/ボイス/v_yuu0806.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ルナ……？」
[p]
[voice storage="data1/ボイス/v_lun6171.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あ、朝日ばかりを想っていると不安にさせただろう……？」
[p]
[voice storage="data1/ボイス/v_lun6172.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そうじゃない……んんっ、はっ、んんくっ……！　ちゃんと君のことも愛している……その証明として……ああっ、はッ、ああっ……」
[p]
[voice storage="data1/ボイス/v_lun6173.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「この耐え難い格好も受けいれるっ……君なら許すっ……だから私のことも許して欲しいっ……あああっ」
[p]
[voice storage="data1/ボイス/v_lun6174.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「将来、私の隣へ並ぶのは君だ……どこへ出るにも、どこへ行くにも君と二人がいい……だけど朝日は……私が疲れたり、デザインのアイデアが欲しいときに……」
[p]
[voice storage="data1/ボイス/v_lun6175.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「どうしても必要なんだっ……だから君たち二人を愛してやまない……はあっ、あっ、ああっ……浮気者の私を許してほしいっ……」
[p]
[voice storage="data1/ボイス/v_lun6176.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「今日はこの体を捧げるから……許して、愛してほしい……」
[p]
[voice storage="data14/ボイス/v_yuu0807.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「そんな……」同一人物なのに……だけど、ルナにとっては別人……とも言い切れない、思考や記憶は共有してる特別な存在……。ルナからの深く、大きな愛情を感じて、動きが止まらなくなった。彼女の腰を抱えて懸命に体を振る。気持ちいい。どうしてもこの体で達したい。
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun16b.png"]
[voice storage="data1/ボイス/v_lun6177.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あああっ、あっ、ふあああっ……ああっ、あっ……ああっ……！」
[p]
[voice storage="data1/ボイス/v_lun6178.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あんっ！　ううっ、こんな、乱れた声っ……ああっ！　あっ、あああっ……自分じゃ、出さないと思ってた……！」
[p]
[voice storage="data1/ボイス/v_lun6179.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「でも今は……抑えられないっ……ああっ、あっ……もうっ……あああっ、このまま……最後までっ」
[p]
[voice storage="data14/ボイス/v_yuu0808.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ルナっ……僕も、愛してるからっ……すごく、深く愛してるっ……」
[p]
[voice storage="data1/ボイス/v_lun6180.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ああっ、んっ、くっ……！　ああっ、はっ、あああっ……あっ、やっ、くううっ……んんっ！」
[p]
[voice storage="data1/ボイス/v_lun6181.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うあっ、ああっ、はっ、あああっ……やっ、くっ……あんっ！　ああっ、ふあっ、ああああっ、あっ！」
[p]
[voice storage="data1/ボイス/v_lun6182.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「もおっ……どう、なってる……こんなの……ああっ！　あっ、もう、わたしはっ……君がっ、好きだっ……！」その言葉が止めとなった。迸る想いが自分の先端に集中する。
[p]
[voice storage="data14/ボイス/v_yuu0809.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ごめんっ……これは、もうっ……このまま、出そうっ……！」
[p]
[voice storage="data1/ボイス/v_lun6183.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「構わないっ……どうしてもらってもいいっ……君の、好きにっ……！」ルナは細く美しく、その小さな体躯は儚げだった。その美しさに何度も何度も自分の体を叩きつける。もう限界はすぐそこだった。
[p]
[voice storage="data1/ボイス/v_lun6184.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ああっ、あっ！　ああっ、やっ！　くうっ……あああっ！　あっ！　ああっ、あああんっ！」
[p]
[voice storage="data1/ボイス/v_lun6185.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「やあっ、はっ、乱れっ……ああっ！　あっ、はッ、ふああっ……ああっ！　あ、ああっ！」
[p]
[voice storage="data1/ボイス/v_lun6186.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ああああっ、あっ、うあっ、あああっ、あっ、あああっ！　あっ、ふあっ、あ、ああああっ……！」
[p]
[voice storage="data14/ボイス/v_yuu0810.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「出るっ……！」
[p]
[fx kind="effect" motion="フラッシュ点滅2"]
[cm]
ルナの下半身をしっかと掴んだ。噴きだす瞬間、一気にその体から自分を引きぬく。
[p]
[cm]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data1/ボイス/v_lun6187.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あっ、あああっ！　あっ！　あああっ、あっ、ああああっ！」
[p]
[cm]
[fx kind="effect" motion="フラッシュ点滅2"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data1/ボイス/v_lun6188.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あああああっ！　ああっ、あああああああああ――っ！」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun16c.png"]
[cm]
体の奥から迸る溜まった愛情の全てをルナの体に飛びちらせた。
[p]
[voice storage="data14/ボイス/v_yuu0811.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「はっ……はっ、はあっ……」
[p]
[voice storage="data1/ボイス/v_lun6189.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ああっ……あ、はあっ……ああ、あっ……」ルナはぐったりと椅子に体を預け、僕は彼女の腰を支えに体を保っていた。自分の体力を全て搾りだしたような疲労感が……。
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun16d.png"]
[voice storage="data1/ボイス/v_lun6190.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ああ……あー……気持ちよかった……」ルナは珍しく自らの快楽を認めていた。
[p]
[voice storage="data14/ボイス/v_yuu0812.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「そんなによかった……？　僕もすごく良かったけど……もう動けないくらい」
[p]
[voice storage="data1/ボイス/v_lun6191.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ああ良かった……自分でも驚いた……もう全力を使いはたした」
[p]
[voice storage="data14/ボイス/v_yuu0813.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「良かった……それだけ愛してくれてるってことだから……」嬉しかった。ルナと深い愛情を重ねられた気がして。こんなに幸せな疲労感……あんまり知らないな……。
[p]
[voice storage="data1/ボイス/v_lun6192.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ああよくわかった……愛情は、大げさなくらいのことを口にした方が盛りあがるな……」
[p]
[voice storage="data14/ボイス/v_yuu0814.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「そうだね、愛情は言ってもらった方が……大げさな……」大げさ？そんな気持ちで固まっていたら、勘付いたのか、ルナがこちらをちらりと振りかえった。
[p]
[voice storage="data1/ボイス/v_lun6193.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「いや、二人同時に愛してるとか、浮気して済まないとか、許してほしいとか……本気で言うとでも思ったか？」
[p]
[voice storage="data1/ボイス/v_lun6194.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「愛してるのは確かだが、あまり話を大げさにするつもりはない。普通に好きだ。それだけだ」
[p]
[voice storage="data14/ボイス/v_yuu0815.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「…………」
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg07c.png"]
[layopt layer=12 page=fore visible=false]
[faceimg show="true"]
酷い……。僕は自分の体を支えきれず床に倒れた。柔らかい絨毯敷きのお嬢様方の部屋と違い、僕の部屋の床は固かった。
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se018.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun6195.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「大丈夫か……？　おーい」
[p]
[faceimg file="ルナ/LUN_F_2_0_07"]
[voice storage="data14/ボイス/v_yuu0816.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「けっこう感動したのに……深くて大きい愛情だって」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_14"]
[voice storage="data1/ボイス/v_lun6196.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「悪かった。まあ……大げさに言っただけだ。ちゃんと十分の一くらいは言った通りのことを思ってる」
[p]
[faceimg file="ルナ/LUN_F_2_0_04"]
[cm]
十分の一か……うん、そのくらいでも僕のことを色々考えてくれてるならいいかな。
[p]
[voice storage="data1/ボイス/v_lun6197.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「それと次は朝日だと約束したのは忘れてないからな。楽しみにしてる」
[p]
[faceimg file="ルナ/LUN_F_2_0_00"]
[stopse channel="1"]
[cm]
もう僕も朝日も愛してもらおう。同じくらいの愛情で。
[p]
[qlie tag="savefilter" arg="0"]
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
[layopt layer=base page=fore visible=false]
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
[jump storage="scenario/本編/L12_04D2.ks" target="*MAIN"]
