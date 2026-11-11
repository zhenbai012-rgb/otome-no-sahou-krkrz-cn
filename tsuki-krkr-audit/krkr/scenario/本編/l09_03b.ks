; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"ひとは寂しさに耐えるときは膝を抱えます\"|\"９月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L10_01A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg13b.png"]
ルナ様が超人的だと思うところは、人前でも緊張しないところだと思う。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
僕はけっこう駄目な方。手元を見られながらだと意識する。料理でも機械の組み立てでも気にならないけど、それが縫製だったり絵を描いたり、服飾に関することだと途端に緊張する。たぶん、自信がないからだ。以前に兄の目の前でミシンを走らせたことがある。そのときの僕の指先を凝視する目を思いだすと、未だに手が震える。でも大丈夫、あと少し、もう少しで、縫いおわる。
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun3853.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何をそんなに緊張しているんだ。明日がショーというわけでもないんだから、失敗したってやり直せばいいだけだろう」
[p]
[voice storage="data1/ボイス/v_ufj3320.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「誰もがあなたのように図太い神経を持っているわけではありませんのよ。ルナはもっとひとに見られるということを意識した方が良いですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_03.png"]
[voice storage="data1/ボイス/v_lun3854.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は他人の視線に敏感な方だろう。ひとから見られることには昔から慣れてるんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_ufj3321.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だったら朝日の気持ちを理解してあげたらどうですの？　ルナに見られていると思うと、それだけで普段よりも緊張すると思いますわ。席を外す程度の気遣いをしてあげたらどうですの？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"]
[voice storage="data1/ボイス/v_lun3855.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「嫌だ。私は完成する瞬間を見たいんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_lun3856.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「要は外界からの情報を遮断して、自分の世界だけに没頭できるかどうかだろう。他人の目など気にするな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_ufj3322.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですから、それはできるひとの理論であって、朝日に強要するのは間違いですわ。予想はしていましたけど、あなた、ひとにものを教えるのが致命的に下手ですわね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_03.png"]
[voice storage="data1/ボイス/v_lun3857.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんなことはない、私はひとに指示するのが得意だと自負している。朝日、君はどう思う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[voice storage="data11/ボイス/v_asa2942.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「完成しました」
[p]
[layopt layer=7 page=fore visible=false]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_05.png"]
[voice storage="data1/ボイス/v_lun3858.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「あーっ！　ユーシェと話していたせいで、朝日が縫いおわる瞬間を見逃したじゃないか。どうしてくれるんだ」
[p]
どうしてくれるというか、後でお礼を言います。ルナ様の目を引きつけてくれて、ありがとうございますユルシュール様。
[p]
[voice storage="data1/ボイス/v_lun3859.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、もう一度縫え」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data11/ボイス/v_asa2943.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、あの、試着の段階で修正箇所が出てくると思いますので、まだ手を加える必要はあるかと」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3254.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「てか早く着てるとこ見たい！　瑞穂、着て着て、早く着て！　ていうか着ないとここで剥いてやっちゃうぜゲヘヘ」
[p]
[position layer=3 page=fore left=140 top=0]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[position layer=4 page=fore left=1140 top=0]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_0_00.png"]
[voice storage="data1/ボイス/v_miz3256.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「湊が着替えを手伝ってくれるの？　一人じゃ無理だと思ってたから助かる。ありがとう」
[p]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_0_04.png"]
[voice storage="data1/ボイス/v_min3255.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どういたしまして」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
性的なネタは真面目な回答に弱い。湊は頬を赤らめながら、瑞穂様と試着室へ入った。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_02.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj3323.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それにしても、朝日は頑張りましたわね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data11/ボイス/v_asa2944.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　ありがとうございます」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_ufj3324.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナも今回は素直にお礼を言った方がよろしいですわよ。何か褒美を与えても良いくらいですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_02.png"]
[voice storage="data1/ボイス/v_lun3860.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　まあ、それは。朝日、なにか欲しいものはあるか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data11/ボイス/v_asa2945.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様のデザイン画を」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3861.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君はいつもそれだな。まあ悪い気はしないが、たまにはもっと欲張って欲しいものだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data11/ボイス/v_asa2946.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「では二枚ください」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3862.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そういう欲張り方じゃあない。まあいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
ふん、と軽く鼻を鳴らしつつ、ルナ様はそっぽを向いた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
[voice storage="data1/ボイス/v_lun3863.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「二人きりのときに聞く」
[p]
[voice storage="data11/ボイス/v_asa2947.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？　あ、はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3864.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それならもう少し詳しいことも聞けるだろう。教えてくれないと吐くまでたっぷり可愛がる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_09.png"]
[voice storage="data11/ボイス/v_asa2948.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3865.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それが嫌なら、今のうちに欲しいものを考えておけ。既製品でだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2949.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
ルナ様が、人前で甘いことを言ってくれてる……ユルシュール様が、僕たちの間に恋愛感情があるなんて、微塵も考えてないから言えるんだろうけど。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
でもサーシャさんが（必要以上に）にこにこしながらこっちを見てるので……あのひとは僕が男だって知ってるから、その笑顔の意味するところがなおさら怖い。名波さんは僕とルナ様の恋愛を大歓迎してるし。
[p]
[voice storage="data1/ボイス/v_min3256.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おーい、着替え済んだよ！」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_1_0_04"]
やがて試着室の方からお呼びがかかった。湊の嬉しそうな顔は、そのことで衣装の出来をバラしてしまっているようなものだった。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
ルナ様は静かに、ユルシュール様は大きな足取りで堂々と進んでいく。僕は手首に針山を付けて、二人のあとを追いかけた。
[p]
[cm]
[stopbgm]
[image layer=11 page=fore storage="data2/画像/ev/miz21a.png"]
[layopt layer=7 page=fore visible=false]
[playse storage="data5/効果音/se602.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa2950.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂様、お綺麗です。とてもよく似合っています」
[p]
[playbgm storage="data1/音楽/bgm13.ogg"]
[voice storage="data1/ボイス/v_miz3257.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう？　あまり洋装のドレスって着る機会がないから楽しい」
[p]
[voice storage="data1/ボイス/v_min3257.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いいなあ、私も瑞穂見てたら着てみたくなったかもだ。でもこれ不思議だね！　試着のときよりもーっと綺麗に見えるね！」
[p]
[voice storage="data11/ボイス/v_asa2951.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。完成したと思うと輝きが違って見えますね」
[p]
[stopse channel="1"]
にこりと笑う瑞穂様の優雅さは、この衣装を着るのに相応しいひとだと思われせてくれた。気品にはどうしても育ちの差が伴う。
[p]
[voice storage="data1/ボイス/v_miz3259.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日は感動してる？」
[p]
[voice storage="data11/ボイス/v_asa2952.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ちょっとウル目になってるかもしれません」
[p]
[voice storage="data1/ボイス/v_miz3260.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「この二ヵ月、ずっと製作に集中していたから当然だと思う。もう一人、同じくらい感動してるひとがいるみたいだけど」
[p]
[voice storage="data1/ボイス/v_lun3866.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……ん？」全員の視線を浴びて、後方にいたルナ様は眉を釣りあげた。
[p]
[voice storage="data1/ボイス/v_lun3867.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もちろん自分の衣装が完成したんだ。嬉しいに決まっている」
[p]
[voice storage="data1/ボイス/v_ufj3325.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、ルナも目が潤むほど感動しましたの？」
[p]
[voice storage="data1/ボイス/v_lun3868.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自分じゃわからない。まあ、こうしてモデルに着られてる完成品を見るのは初めてなんだ。それなりの青臭い感動に襲われてるのは認める」
[p]
[voice storage="data1/ボイス/v_miz3261.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「おめでとう」
[p]
[cm]
[layopt layer=1 page=fore visible=false]
ルナ様への祝辞を告げて、瑞穂様は試着室へ戻っていった。調整する箇所は思っていたより少なかった。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[faceimg show="true"]
[playse storage="data5/効果音/se602.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa2953.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「喜んでいただけたので安心できました」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_lun3874.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん、気分がいい。それと朝日、改めてありがとう。君は本当によくやってくれた」
[p]
[position layer=1 page=fore left=640 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
腕で腰をぎゅ、と抱かれた。本当に、素直に愛情を示してくれるようになってくれて嬉しい。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun3875.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そしておめでとう。ここにいる全員が朝日のことを認めている。君の才能は確かなものだ、誇りに思っていい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2954.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ありがとうございます」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
返事はできるだけ簡潔に答えた。これはルナ様の衣装で、いま祝福されるべきなのは僕の主人だと思ったからだ。
[p]
[stopse channel="1"]
だけど内心では、太陽を直接見るほどにルナ様の言葉が眩しかった。自らの意思で決めた道。そこで花開いた自らの才能。自らが認めた、共に歩いていきたい人の存在。この喜びを忘れないようにしよう。ルナ様が祝福された陰に自分を感じることができる。僕の喜びは彼女の夢をこの世界で具現化すること。だから表には出なくてもいい。夢を描くのは彼女だけでいい。それが僕の[ruby text="ルール"]規則[/ruby]ではなく[ruby text="マナー"]作法[/ruby]。それと恋愛の面でも陰から喜ばなくちゃいけない。今はまだ堂々とルナ様を抱きしめたりはできない。でもせっかく彼女から密着してくれているんだから……。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
さりげなく手だけは重ねておいた。僕はルナ様の手に触れることが大好きになっていた。
[p]
[voice storage="data11/ボイス/v_asa2955.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、私からも改めて申し上げます。衣装の完成、おめでとうございます」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3876.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ありがとう。君に祝ってもらえると、嬉しさもひとしおだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[layopt layer=1 page=fore visible=false]
その言葉を聞いて満足したのか、瑞穂様は試着室へ着替えに戻った。他のみんなからもほっとした空気を感じる。
[p]
[layopt layer=3 page=fore visible=false]
ただその中で、湊だけは浮かない表情をしているのが目に入った。湊には、やっぱり話さなくちゃいけないな。できれば、今日の夜にでも。
[p]
[layopt layer=3 page=fore visible=false]
自分でも喜びに水を差したくはないけど、ルナ様の心へ尽くしたように、これは今まで協力してくれた彼女に対する誠意だ。とはいえやっぱりちょっと気が滅入るかなあ。元気を分けてもらえないかと思って見たルナ様の方を見たら、彼女もいつの間にか難しい表情を浮かべていた。なんだろう？　ルナ様もなにか考え事をしている？
[p]
[voice storage="data1/ボイス/v_lun3877.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかし衣装が完成したいま、やはり一点だけが心残りだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2956.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　心残りですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3878.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「瑞穂の胸が大きすぎるな。主張しすぎて邪魔だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2957.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、それはモデルを選んだ時点でわかっていたことです。どうしようもありません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[cm]
[position layer=11 page=fore left=0 top=0]
[image layer=11 page=fore storage="data2/画像/bg/bg12b.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
その後、衣装は「念のため」屋敷へ持ってかえった。考えたくはないけど、同級生の嫌がらせがないとは言いきれないからだ。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
みんな思っていたのかもしれないけど、誰も言いだせない中、ルナ様自身が「私は妬みと嫉みには慣れている」と言って、僕に持ちかえることを命じた。彼女らしい、当然の配慮とも言える。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg30c.png"]
屋敷へ戻ってからは、ルナ様が上機嫌のまま夕食を終えた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg31c.png"]
ルナ様の口元から微笑みの色が消えることは一度もなかった。普段が淡々としてるだけに、その嬉しさの度合いが窺える。ただ、それでぬるくなったかといえばそんなことは全くなく「今日は機嫌がいいから水は差さないでおくが、明日になったら反省会をする」と、相変わらず厳しかった。ルナ様の言い分としては「なぜ八人もいて制作に二ヵ月もかかったか」ということだった。ごもっともだけど、湊と瑞穂様は初心者同然、名波さん、サーシャさん、北斗さんは主人のサポートで、自分は直接縫製をせず、主人にやり方を教えたり手本を見せたりだったから戦力としては……だった。ルナ様は熱心に手伝ってくれたけど、彼女は自分で常日頃から言っているように、縫製の腕はそのデザインの才能と比べてあまりに平凡だ。ユルシュール様も同じタイプ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
そして僕は、まとめ的な位置を任されていたにも関わらず、実は自分の衣装の製作をちまちまと進めていた。ルナ様には秘密で作っている彼女へのプレゼント。クリスマスを目標に制作を進めてる。毎日三、四時間しか寝ていないのも、実はこれが原因の一つだった。こっちの衣装の製作に毎日二時間は割いていたからだ。いつか倒れたときは心配してくれたのに、無理をして申し訳ありません、ルナ様。だけどこれからも、こっちの衣装製作も続けることをお許しください、ルナ様。ルナ様を驚かせたいから、アトリエで作るわけにはいかない。しばらく夜の時間は、自分の部屋へこもりきりになりそう……。いま話したらどのくらい驚いてくれるかな。やはり人間の性とでも言うのか、せっかく贈り物をするなら喜んでほしい。彼女の笑顔が見たい。ルナ様への恋心はもう自覚してる。たとえ同性だからと彼女に受けいれられなくても、二人きりになりたいと願うのは自然だと思う。これが恋かあ……高揚感が少し痛くて、でも気持ちいい。ルナ様の声が聞きたい。理由もなく触れられたい。その場面を想像するだけで幸せになるなんて、今まで生きてきた中でも、どれだけ不思議なことだろう。
[p]
[stopbgm]
[playse storage="data5/効果音/se649a.ogg" channel="1" loop="true"]
わっ。恋に惚けて動きを止めていたら、布団の上に置いていたケータイが鳴った。拾いあげてその発信者に胸を詰まらせる。ルナ様だ。
[p]
[voice storage="data11/ボイス/v_asa2958.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。朝日です」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3879.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「出るのが遅い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[voice storage="data11/ボイス/v_asa2959.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんな、時間にしてものの数秒もかかってません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3880.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、そうか……朝日の声が聞きたかったから気が急いた。すまない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2960.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、そういうことでしたら、私もルナ様のお声を聞きたいと、ちょうど思っていたところでした」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa2961.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「同じ時間に同じ願いを思いうかべるとは、なんて幸せなことなんでしょう。ありがとうございます、ルナ様」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3881.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は。あまりに素直すぎるのも考えものだな。なんだか恥ずかしくなってきた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2962.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私を相手に……恥ずかしくなった、のですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3882.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん……失言だ。すかさず忘れろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2963.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。たとえ日本語がおかしくても、ルナ様のお言葉とあれば忘れます。ですが、幸せな気持ちだけは抱えたままでも良いでしょうか」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3883.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は。よくそんな言葉がすらすらと出てくるな。どんどん恥ずかしさが増してきた」
[p]
[voice storage="data11/ボイス/v_asa2964.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私を相手に恥ずかしさが増したのですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3884.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もういい、認める。私は人にストレートな好意を向けるのが苦手だ。どうせ私はひねくれ者なんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun3885.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから今だって、すぐにでも電話を切りたいほどむず痒いのに、君が喜んでくれている様を聞いていると、この辛いほどのむず痒さから逃げられなくなるんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun3886.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「おかしい、矛盾してる。本当に暴れたくなるほど辛い。だけど君との繋がりをここで切りたくない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2965.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、今度は私の方が恥ずかしくなってきました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3887.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それだ。朝日、それがいい。君が恥ずかしがっていると、私の心はとても安定する。私は主人だ。与える側だ。もっと私みたいに辛く、むず痒くなってくれ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2966.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。もうすでに心が張り裂けそうなほど、心臓が高鳴っています。あまりの鼓動の速さに、呼吸が苦しくなるほどです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3888.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうして私のことを考えていてほしい。大変に気分がいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
ああ。僕はルナ様から、もう充分な愛情をいただいているんじゃないだろうか。だけど彼女の理性や性的嗜好はノーマルすぎて、これだけ愛しい言葉を送ってくれていても、最後の一線だけは越えようとしないことをわかっている。どの程度までなら許されるんだろう。僕の主人は前衛的な考えをしている割に、こと恋愛に関しては「正常」から脱するのをひどく嫌うひとだ。仕掛けるなら、既に性別を偽るという異常を犯した僕からだ。もっとルナ様からの熱烈な想いが欲しい。あまりの愛しさに、彼女の常識を裏切ってみることにした。
[p]
[voice storage="data11/ボイス/v_asa2967.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3889.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2968.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、いま呼吸が苦しいと言いました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3890.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、言われたな。どうしてだろうな？　これも忠誠心の賜物か」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
この期に及んで、ルナ様はまだ正常であるためのお遊びをしようとする。そんなズルさは、彼女から健気だと言われた僕ですら、恋情を求める亡者に変える。
[p]
[voice storage="data11/ボイス/v_asa2969.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「忠誠心ではありません。もっとベクトルの異なる想いです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3891.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2970.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お慕いしております、ルナ様」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3892.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……っ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
ちょっぴり一線を踏みだしてみた。どうとでも解釈できる曖昧な単語で。しばらく言葉がない。ここまで僕を支配して、それでもまだ正常を貫こうとするルナ様のズルさに、あえて乱れた呼吸を聞かせることで対抗した。
[p]
[voice storage="data1/ボイス/v_lun3893.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun3894.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふっ、不純な関係は求めない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2971.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。よく存じております」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
ルナ様が、まだ普通ではない想いを認められないのはわかってるつもりだ。だけど、受けいれられないとしても、自分を拒否されることのない自信もあった。ルナ様はどんなに苦しくても、僕を離したりはしない。
[p]
[voice storage="data1/ボイス/v_lun3895.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……君は意地悪だな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2972.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうでしょうか。ルナ様がそう感じたとすれば、主人に対して大変な失礼をいたしました。謝罪いたします」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3896.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言い返さないのか？　先に意地の悪いことを言ったのはルナ様だ、とか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2973.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「自分の立場は心得ています。どうしようと、天地が逆さまになっても、私とルナ様の関係を考えれば、万に一つもこちらの勝ち目はありません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa2974.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様から従えと言われれば、どんなに切ない想いをさせられようと、私には屈服する以外の選択肢が用意されていません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3897.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君、卑屈さが上がってないか？　いつからそこまで真面目になった。先月まではもう少し柔軟性があったように思うんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2975.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは仕方ありません。先月とは気持ちが違いますから」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3898.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
ルナ様は一言分だけ呻いて喋るのをやめた。だけど、僕も会話を繋ぐ言葉が思いうかばない。またしてもしばらく沈黙が続いた。もちろん居心地の悪さはなかったけど、気持ちのやり場の見つからなさがとても歯がゆい。やがて小さな呼吸音と共に、ルナ様の声が聞こえてきた。
[p]
[voice storage="data1/ボイス/v_lun3899.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。今すぐ受話器に口を付けろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2976.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3900.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いいから付けろ。いいか、私がいいと言うまで離すなよ。絶対にやってると信じるぞ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2977.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん、んひ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
「はい」と答えたつもりだけど、意味を為さない単語になった。受話器に唇を付けているからまともに喋れない。また少しの沈黙が生まれた。でも今度はその時間が短く、すぐに溜め息のようなルナ様の息遣いが聞こえてきた。
[p]
[voice storage="data1/ボイス/v_lun3901.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もう口を離していい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2978.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。離しました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3902.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちゃんとくっつけていたか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2979.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ルナ様に誓って」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3903.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。私もいま受話器に唇をくっつけた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2980.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
え？　それはつまり、意味するところは電波を通した間接キス……。
[p]
[voice storage="data11/ボイス/v_asa2981.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの。ありがとうございます」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3904.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん。だが勘違いするな。あくまで主従の契りに基づく誓いのキスだ。世間的に見ても全く問題がない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
問題ない、かなあ？　そんな話は聞いたことがないけど、ここで真実を告げても即座に通話が終わって僕が損をするだけだ。野暮なツッコミはやめよう。その代わりと言ってはなんだけど。
[p]
[voice storage="data11/ボイス/v_asa2982.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「では、お互いのセカンドキスと認めてよろしいでしょうか」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3905.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……っ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
なにかばさりと音が聞こえた。あまりの恥ずかしさに布団の中へ飛びこんだのかもしれない。
[p]
[voice storage="data1/ボイス/v_lun3906.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は。よくそんな乙女ちっくなことが平然と言えるな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2983.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「平然ではありません。これでも勇気を振りしぼりました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3907.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「というか、どうするんだこれ。明日の朝はお互いに、普通の温度で顔を合わせられるんだろうな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2984.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。私は一晩寝れば問題なく接することができると思います。寝られなければ自信はありませんが」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3908.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。私はこれから一度、シャワーを浴びてくる。頭を冷やさなければ、寝付けそうもない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
あ、いいな。僕もシャワー浴びたい。顔を洗うだけでもいい。ルナ様がいなくなった頃合いを見計らって浴室へ行こう。万が一、直接いま会ったらとても危ない。ルナ様が踏みだせないとわかっているのに、僕が混乱して抱きしめかねない。だから時間はしっかりと空けよう。
[p]
[voice storage="data1/ボイス/v_lun3909.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……本当はこの電話、君を呼びだそうと思ってたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2985.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3910.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「衣装が完成してから、二人で話してなかっただろう。きちんとお礼を言おうと思ったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun3911.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「でもいま会うのはよくない。たとえ君が会いたいと言っても、私がよくない。というわけで、とてもお礼を言いたいがまた明日にする」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2986.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。その感謝のお気持ちはしっかりと心に受けとめました。ありがとうございます、お優しいルナ様」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa2987.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そして、せっかく会いたいと仰っていただけた気持ちを無駄にしてしまい、申し訳ありません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3912.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が謝る必要はないだろう。私も調子に乗ってしまったんだ。どうも最近は自分の節度に自信が持てなくなってきた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2988.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことはありません。ルナ様は至って健全です」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3913.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は酷いな。ひとを散々悩ませておいて、そういうことを言う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2989.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません。私も最近は多くを求めすぎて、自制の心に自信が持てなくなってきました」くすりと柔らかい息が聞こえた。丁度いい頃合いだ。
[p]
[voice storage="data1/ボイス/v_lun3914.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「また熱が高くなると困る。そろそろ浴室へ向かう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
ルナ様もここまでにしようと思ったみたいだ。また明日、彼女と過ごす素敵な一日を送れる。
[p]
[voice storage="data11/ボイス/v_asa2990.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それではこれで失礼いたします。掛け替えのない時間を与えていただき、ありがとうございます。おやすみなさいませ、ルナ様」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3916.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君もできるだけ早く寝るように。もし明日の朝に君が寝坊したら、私は自分の責任だと捉えてしまうだろうからな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun3917.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「おやすみ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
まだ言葉の端に熱量を残したまま、僕たちは通話を終わらせた。ふう……途中で一度、窒息死するんじゃないかってほど呼吸が乱れたけど、最後は温かい気持ちになれてよかった。これなら明日も兄妹のような気持ちで見守ることができます。愛しいルナ様。ただ、愛しさが溢れすぎたせいで、体力も相当使ってしまった。製作の続きは明日にしよう。
[p]
[stopbgm]
しばらくはルナ様のシャワーが終わるのを待って……そのあとに二階へ向かって……。そう。今日はこれから、果たさなきゃいけない大切な義務がある。部屋の外に出ることが決まってたから、ウィッグだってこうして着けている。でも気持ちを落ちつけたいし、まずはシャワーかな……あれ？
[p]
[playse storage="data5/効果音/se228.ogg" channel="1"]
誰か来た。随分といえば、会話の終わったちょうどすぎるタイミングで……。
[p]
[voice storage="data11/ボイス/v_asa2991.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。どなたですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3259.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日？　ごめん、私、私」
[p]
[layopt layer=3 page=fore visible=false]
[playbgm storage="data1/音楽/bgm11.ogg"]
[voice storage="data11/ボイス/v_asa2992.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊様でしたか。いま鍵を開けます」
[p]
[position layer=3 page=fore left=640 top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se245.ogg" channel="1"]
[voice storage="data1/ボイス/v_min3260.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たははは、こんな時間にごめんよう。お邪魔していい？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa2993.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ。はい、もちろんです。衣装製作を終えたばかりで散らかっていますがどうぞ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se246.ogg" channel="1"]
[voice storage="data1/ボイス/v_min3261.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「てかいま誰もいないし、ドア閉じなくても普通に喋れたんじゃ？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa2994.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「一応、念には念を入れて。バレたら終わりだし」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3262.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それもそっか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
湊は僕の部屋へ入ると、ちらちらと机の上や出しっぱなしの裁縫道具に視線をやった。
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[stopse channel="1"]
もう一つの衣装はまだ仮の生地だし、ぱっと見ても何がなんだかわからないだろうし、大丈夫かな。湊ならバレても黙っててくれそうだし。というよりも、今でも大きな秘密を内緒にしてもらってる。それと、僕も彼女の内緒の話を知っている。正確には大蔵遊星に対して内緒にしたいことを小倉朝日が知っている体だけど。だけど今回は知らない振りができない。いくら約束だからと言っても、彼女の気持ちを知っている以上、僕に好きなひとができたら、今まで誠実に付きあってくれた義理は果たすべきだ。そう。僕も今日中に湊の部屋を訪ねようと思っていた。彼女からやってきてくれたのは良い機会だ。
[p]
[voice storage="data11/ボイス/v_asa2995.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕も話したいことがあるから、湊の話が済んだら聞いてもらってもいい？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3263.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どんとこいや。あ、ごめんなさい。ちょっと優しめでお願いします」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
湊は正座し始めたと思ったら、両手を膝の先で合わせて深々とお辞儀した。丁寧だなと感心した。
[p]
[cm]
[layopt layer=3 page=fore visible=false]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[voice storage="data1/ボイス/v_min3264.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「優しめっていうか、むしろばっさりいくのが優しさなんだけど」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa2996.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん？」
[p]
[voice storage="data1/ボイス/v_min3265.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いやもしかしたら、ゆうちょと私の話の内容、同じじゃないかなって」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
土下座の状態から、少しだけ額が浮いた。その目はまだ床を見たままだ。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min3266.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょさ、ルナのこと好き？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa2997.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3267.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「恋愛として」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa2998.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
自分でも思った以上にばっさりだった。それが優しさだと本人が言ったにしても、たった数度のやり取りで、湊の長年の思いを断ちきった。できれば早く顔を上げて欲しい。僕が湊を切る側なのに、彼女が頭を下げているこの体勢はあんまりだ。もしかして湊からすれば、この土下座みたいな格好もおふざけのパフォーマンスで、おどけていないと耐えきれないのかもしれない。だけど僕はそこに乗っかっておどけていい側じゃない。終始真摯に湊と向きあうべきだ。
[p]
[voice storage="data11/ボイス/v_asa2999.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様のことが好きになった。彼女の希望もあってまだ男だってことは話してないけど、ショーが終わったら打ちあける約束をしてる」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa3000.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様も、僕のことを想ってくれてると思う。もし性別のことで拒否されれば僕には謝る方法すらないけど、今の二人の関係なら大丈夫だっていう自信がある」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3268.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「まだコクってはない？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3001.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。ルナ様は女性同士の恋愛にまだ抵抗があって、それを受けいれるよりも、僕が自分の秘密を明かす方が先になるんじゃないかと思ってる」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa3002.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも、今の時点でも、信頼以上の愛情を持って接してくれてるのを痛いほど感じてる」
[p]
[voice storage="data1/ボイス/v_min3269.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そかぁ……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
顔は伏せてるけど、湊の苦笑いが目に浮かぶような声だった。ありがたいことに湊は僕に未練を持ってくれてる。きっと、付きあうまでは、と思ってくれてる。そしてその後は、もしかしたら別れるかもしれないから、と言ってくれるかもしれない。だけどここまで協力してくれた湊にだからこそ、自分の想いの強さを突きつけておきたい。
[p]
[voice storage="data11/ボイス/v_asa3003.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊。僕の話は自分の気持ちを伝えることだけじゃなくて、お願いがあるんだ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3270.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お願い？　え、なんだろ。けっこうきっついことかな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3004.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうかもしれない。湊の前で、というより人前では節度を守るようにするから、僕がここへ残ることを許してほしい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
がばりと湊が顔を上げた。その目がまん丸に見開いてる。
[p]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[voice storage="data1/ボイス/v_min3271.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それって……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
ようやく正面の位置で目を合わせることができた。
[p]
[voice storage="data11/ボイス/v_asa3005.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ただでさえ学校側を騙してる僕がこんなことを言うのは図々しいと思う」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa3006.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でもようやく、この世界で自分のできることを見つけたんだ。ルナ様との恋愛もあるけど、ここへ来た元々の目標にようやく手が届いたばかりなんだ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa3007.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「できる限りの配慮はするつもりだから、この屋敷へ残るのを許してほしい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3272.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それって、私がゆうちょのこと追いだそうとするってこと？」
[p]
[voice storage="data11/ボイス/v_asa3008.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊が追いだすんじゃない。でも僕は君に頭を下げて頼むべきだと思う」
[p]
[voice storage="data1/ボイス/v_min3273.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ないよ、ないない！　そんなことない！　私がゆうちょを追いだすなんてありえないよ。そんな、自分じゃない子と付きあうからって出ていけなんてこと言わない」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data1/ボイス/v_min3274.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だってここを出たら、ゆうちょは行き先ないんだよね？　いくらなんでも、私がフラれたからってそんなことさせないよ。私だって、出ていくまでの根性はないしさ。そんな、誤解されるのは、たはは困るなあ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data1/ボイス/v_min3275.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「思う存分いちゃつきなって！　せっかく幸せになったばっかりでしょ？　そりゃくっつきたい盛りだ！　そういうの我慢するのは健康にもよくないな、うん」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3009.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3276.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「てかあの、ゆうちょがいてくれないとほんの少しの可能性もなくなっちゃうしね！　まだその付きあうって決まったわけじゃないし、その先だってあるわけだしね？」
[p]
[voice storage="data11/ボイス/v_asa3010.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊。ありがとう、ルナ様と一緒にいさせてくれて」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3277.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「う、うん」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3011.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「これから先、どんなことがあってもあのひとの側にいたいと思う」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3278.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん、そうしなよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3012.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もし三年の間は想いが叶わなくても、彼女のデザインのために尽くしたいと思う」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3279.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3013.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「絶対に、離れたくない」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3280.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
この時点で、痛々しくて見ていられないほどだった。
[p]
[stopbgm]
もう鼻の頭が真っ赤になってる。さっきから返事が短いのは、そう答えたいんじゃない。長く喋ると我慢できずに涙がこぼれてしまうんだ。だけど「もう帰って」とは言えない。僕の責任は、彼女が諦めて部屋を出るまで、この子に向かってルナ様への愛を誓いつづけなくちゃいけないことだ。
[p]
[voice storage="data11/ボイス/v_asa3014.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめん、湊。僕は、ルナ様のことが好きになったよ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playbgm storage="data1/音楽/bgm32.ogg"]
[voice storage="data1/ボイス/v_min3281.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん゛」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
彼女が耐えられたのはそこまでだった。
[p]
[voice storage="data1/ボイス/v_min3282.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んぐっ、んっ、くっ……んぐうっ」
[p]
[voice storage="data1/ボイス/v_min3283.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あれ？　なんで泣いてんだ私。たは、こうなる予定じゃなかったんだけど。なんだこれ止まんない」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data1/ボイス/v_min3284.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やだなあもう、なんか、我慢してるんだけど。たはは、やだな引かれるな酷いな。ふぐっ……や、ほんとこんなつもりじゃなくてね？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data1/ボイス/v_min3285.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「潔く引いとけば私にチャンスあるかもでね？　いまも言ったけど、この先なにが起こるかわかんないんだし。ここでポイント下げてどうするんだっていう」
[p]
[voice storage="data11/ボイス/v_asa3015.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊、駄目なんだ。ごめん」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3286.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わかってるよ！　あっ、ちが……違くてね、ひうっ……自分に腹立つんだよ。ここでいい女見せてポイント稼ごうっていう狡さも嫌だし、泣かないつもりだったのに、言うこと聞かない涙腺にも、もうっ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data1/ボイス/v_min3287.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「しかも相手に考えてること全部バラして、もー馬鹿だよねっていう！　違うよ、もっとカッコよくフラれるつもりでさっ……爽やかにたははって笑って、親指立てて『がんばれよ！』みたいなの」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data1/ボイス/v_min3288.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「つかさ、あれだよ。『あなたに好きなひとがいてもいいから、私は好きでいてもいいですか？』みたいなの。あれ言おうと思ってたんだ。超お決まりだよね？　あはは無理無理、あんなの誰が言えんのこんな場面で」
[p]
[voice storage="data1/ボイス/v_min3289.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぐッ、ひっく……！　ごめええん、ゆうちょ……わたし、全然ダメだあ……！　やっぱゆうちょが好きだよお」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data1/ボイス/v_min3290.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんかあの、もっと真面目に服飾の勉強すればよかったんだな！　たは、たはははっ……ぶびっ、んひぐっ……ぷはは、声までなんかだらしなくなってきた」
[p]
[voice storage="data1/ボイス/v_min3291.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だってゆうちょのために女の子らしくしてきたんだもんねえ、元々はがさつで、笑い方だってゲタゲタ声あげちゃう品のない笑い方直そうとして、それでようやくこれだもんねえ……たは、たはははっ……！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data1/ボイス/v_min3292.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でも大丈夫だからあっ……言ってること矛盾してるけど、私、ほんとに全然大丈夫だからっ！　意地はってでも二人の邪魔とかしないから……私こそ、ここにいさせてね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3016.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、ありがとう。ふたり分のお礼を言うよ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3293.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「もうっ、ひっどいなあゆうちょはさ。生まれ変わったら付きあうねみたいな無駄な希望持たせようよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3017.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。ごめん」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3294.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「…………」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data1/ボイス/v_min3295.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほんと……ごめんねえ。この顔、他の子に見られるわけにはいかないから。鼻水止まったら部屋へ戻るから、それまでここにいさせて」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3018.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、タオル。ティッシュもあるよ？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3296.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あーもう！　ほんっとゆうちょは希望持たせてくんないなあ！　こんな顔してるときに拭くもの渡されたら、みっともなくて、二度と告白なんてできないよ！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
でも、ごめん。僕はルナ様のことが好きだから。だけど最後の言葉は呑みこんだ。ここまで来れば、湊はもう充分にわかってくれてる。
[p]
[voice storage="data11/ボイス/v_asa3019.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも、一緒に暮らす上で、僕にできることは言ってね？　湊には今でも性別を黙ってくれてるだけでお世話になってるんだから」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa3020.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「無理に意地を張られても、いつかお互いが辛いことになりそうで」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3297.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わかった。じゃあ私に気を使わないで。もうほんとあれだよ。実のとこ、しつこいし情けないけど、実はゆうちょが女の子という存在を好きになっただけでも、こっちは進歩なんだから」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3021.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3298.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いいよもう、むしろ無理してでもいちゃいちゃしてよ。ふだん我慢してたら裏でめっちゃ濃いラブ会話するでしょ。さっきの電話みたいに」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3022.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……あれ、やっぱり聞いてたんだ？」通話が終わってから、訪ねてくるタイミングが良すぎた。もしかしてと思っていたけど、今日は本当に湊を深く傷付けた日だ。だからと言って、自分の態度を軟化させちゃいけない。
[p]
[voice storage="data11/ボイス/v_asa3023.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「電話の内容は自覚してたから、窓際に寄って、声は小さくしてたつもりだったんだけど……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3299.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ううん、ちゃんと嬉しそうな声が聞こえてきた。瑞穂とか突然遊びに来そうだし、気を付けた方がいいと思う」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3024.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うんわかった。出来るだけ気を付ける」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3300.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あのときにドアの前で体育座りをしていた私の気持ちが、ゆうちょになんて一生わからないんだ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data1/ボイス/v_min3301.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ま、でもその声を廊下で聞いてたら思った。これなら私、目の前でやられても普通に接することができそうだなって」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3025.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとう」
[p]
[voice storage="data1/ボイス/v_min3302.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いま、物分りがよくていい女だと思った？　抱けよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3026.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様が好きだから」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3303.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やっぱ悔しいいいいい！　ルナならいいかと一瞬だけ思ったけど、やっぱり羨ましいいいい！」
[p]
[layopt layer=3 page=fore visible=false]
[playse storage="data5/効果音/se019.ogg" channel="1"]
[voice storage="data1/ボイス/v_min3304.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私、明日から銀髪に染めようかな。髪の両脇にリボン付けて」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
[voice storage="data11/ボイス/v_asa3027.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめんね」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3305.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うー、わざわざツッコミどこ用意したのにスルーかあ……くそぅ。一から出直しだあ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_18.png"]
最後まで態度を一貫したことが功を奏したのか、最後には湊も深刻な態度を出さずに会話してくれた。これからもこの幼なじみが、一番辛い思いをしなくて済むように接したい。
[p]
[stopse channel="1"]
それと、湊はああ言ってくれたけど、やっぱり屋敷の中では節度を守らないと。
[p]
[layopt layer=3 page=fore visible=false]
そもそも僕とルナ様は、表面上は女同士だから両想いになっても過剰な進展なんてことはそうそうないはず。なんだけどな。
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
[jump storage="scenario/本編/L10_01A.ks" target="*MAIN"]
