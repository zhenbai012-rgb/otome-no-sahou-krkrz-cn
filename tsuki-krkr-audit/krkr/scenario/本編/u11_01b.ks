; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"秋を愛するひとは\"|\"１１月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U11_02A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg31c.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
その日の夕食は重苦しかった。別に全体の空気が重かったわけじゃない。ただ僕の心がとても重かった。かろうじて笑顔は浮かべてるけど、いま何か話題を振られても、相槌を打つ以外の対応ができる自信がない。それは多分ユーシェも同じで、微笑んではいるけど明らかに沈黙してる。
[p]
[position layer=4 page=fore left=1140 top=0]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_00.png"]
[position layer=1 page=fore left=465 top=0]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_00.png"]
[position layer=3 page=fore left=815 top=0]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
元気な声で話す湊と明るく応える瑞穂様には、こちらの都合で会話へ加わらず申し訳ない。
[p]
[voice storage="data1/ボイス/v_min3444.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いやーこっちのシジミは上品すぎて、おいしいけどあかんわ！　やっぱシジミのお味噌汁は、地元で食べたときの方が口の中で砂がジャリジャリしておいしいね！　琵琶湖のシジミは最高だ！」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"]
[voice storage="data1/ボイス/v_miz3369a.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「琵琶湖の砂はおいしいんだ？　滋賀県の食文化は面白いね」
[p]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_04.png"]
なんだかツッコミ待ちの異文化交流みたいな会話をしてるけど、残念ながら参加できる余裕がない。
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_02.png"]
[position layer=2 page=fore left=140 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_02.png"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」ルナ様は時々探るような目で僕とユーシェの顔を交互に見た。だけどその口数の少なさから察したものがあるみたいだ。ふうと深い息を何度か吐いていた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
もちろん諦めてるわけじゃないし、それに先のことを考えれば、来年にもショーはあるし、コンテストだって沢山ある。そう。これからもルナ様と勝負して、ユーシェの自信を取りもどす機会は何度もあるんだ。だけど戦って負けたならともかく、勝負の場にも立てないのは悔しいな。いや、もう気持ちが諦めかけてる。そんなのいけない、僕がいま守るべきものがあるとすればユーシェを信じる心だ。
[p]
[voice storage="data1/ボイス/v_min3445.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ＢＷＫのＳＺＭはＳＺＭの中でも特においしい超ＳＺＭ、略してＳＳＺＭなんだよ。さあ瑞穂も最高級セタシジミを食べよう！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_05.png"]
[voice storage="data1/ボイス/v_miz3370.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん、楽しみ。ところでシジミって食べるものだったの？　私、出汁を取るためだけに入ってるんだと思ってた」
[p]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
シジミ会話は絶好調。ユーシェの本心としては、食事が終わればすぐにでも部屋へ戻って、一分でも長くデザインに力を入れたいはずだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_08.png"]
もう食べ終わってるみたいなのに、よく部屋へ戻らないな……そうとう我慢してるんだろうか。ユーシェは箸置きに箸の先端を載せ、膝の上へ手を置き、やや肩を小さくして座っていた。
[p]
[voice storage="data1/ボイス/v_min3446.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はー、シジミのお味噌汁おいしかった！　あれユーシェ、お味噌汁のまない？　私、もらっちゃっていい？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data1/ボイス/v_ufj4042.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どうぞ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_00.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_14.png"]
[voice storage="data1/ボイス/v_min3447.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「五臓六腑に沁みわたるね！　味だけじゃなくてひとの優しさがね！」
[p]
食卓に残っているメニューは、いま湊が口にしているお味噌汁だけだ。一気に飲みほした湊は、大きな音を立ててテーブルへ器を置き、ごちそうさまと明るく告げた。
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"]
それに合わせて、丁寧に頭を下げる瑞穂様と、ぼそりと呟くようにごちそうさまを告げるルナ様。普段ならリビングへ移動して、食後の歓談をしつつ紅茶とデザートを楽しむのが常だった。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_02.png"]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
実際、湊はそのつもりで体を出口へ向けた。瑞穂様とルナ様はゆっくりだ。ユーシェも椅子をキィと引き立ちあがった。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
そう立ちあがった。肩を震わせて。
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_05.png"]
[playse storage="data5/効果音/se310.ogg" channel="1"]
そのことに気付いた僕は、はっとなってユーシェに注目した。座っていたときは小さく見えた肩が……いや肩だけでなく胸が堂々と張っている。その様子に気付いたのは、彼女の従者と僕だけだった。移動しようとする他の三人と従者たちの背中を見ながら、ユーシェがすうっと息を吸いこむ。
[p]
[voice storage="data1/ボイス/v_ufj4043.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「待って！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_05.png"]
[stopbgm]
そして彼女は食堂中に響く大きな声で、移動しようとしていた全員を呼びとめた。
[p]
[voice storage="data1/ボイス/v_min3448.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ん……？」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_2_07"]
[voice storage="data1/ボイス/v_lun5191.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_07.png"]
[stopse channel="1"]
呼びとめられた側は少なからず驚いたみたいだ。八つ当たりか、それとも癇癪を起こして……？　そんな風に捉えたかもしれない。だけど今日で舞台に立つことを諦めるか否かの選択に、追いつめられたユーシェが取った行動は――
[p]
[layopt layer=4 page=fore visible=false]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/ev/ufj21a.png"]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[playbgm storage="data1/音楽/bgm31.ogg"]
[playse storage="data5/効果音/se315.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj4044.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「皆さんにっ……聞きたいことがあります」
[p]
[voice storage="data1/ボイス/v_ufj4045.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どうか教えていただけませんっ……？」呼びとめたときのように叫ぶような音量ではないものの、それでも充分に大きな声でユーシェは言った。その言葉にどきりとした。教えを乞うということは……ユーシェは舞台へ立つために、勝負の条件を覆そうとしてる？
[p]
[stopse channel="1"]
昼休みに彼女自身が「言葉でのアドバイスは技術を借りることに等しい」と言っていた。そしてルナ様が呈示した勝負の条件は「三人で作りあげること。こちらの人員は割かない」というものだ。勝負の場に立つことすらできないよりも、ユーシェは純粋な勝利を捨てて、挑戦権だけでも得ようとした？その覚悟に残念な思いと静止したい気持ちがないこともない。でもユーシェ自身がそれでもいいというのなら……。僕はそう思った。自分の無念よりもユーシェの気持ちを優先してあげたい。だけど何よりも真っ更な勝利と栄光に拘ったのは、むしろユーシェの方だった。
[p]
[voice storage="data1/ボイス/v_ufj4046.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私の……皆さんが思う私の良いところ……」
[p]
[voice storage="data1/ボイス/v_ufj4047.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私の長所だと思える点があれば教えていただきたいんです」
[p]
[voice storage="data11/ボイス/v_asa4071.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「長所……？」
[p]
[voice storage="data1/ボイス/v_ufj4048.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私の中にある、隠していても内から外へ溢れでる美点を知っていれば……そんなものがあれば、どうか教えていただけませんかっ……？」
[p]
[voice storage="data1/ボイス/v_ufj4049.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その……ゆっ、友人として……」僕はてっきり、デザイン画をみんなに見てもらい、どうすれば良くなるかを聞くのかと思っていた。だけどユーシェが求めたのは、もっと根源的な……己の美点を教えてもらうことで自信と輝きが増せば、それは作品の美しさにも表れるというプリミティブな発想。だけど毎日デザイン画を書きつづけた結果、発想が行き詰まり、右も左もわからなくなったユーシェにとっては、心境にポジティブな変化をもたらすことは何よりも大きな道しるべとなりうるのかもしれない。そのために直接的なアドバイスではなく、自分自身の良さを引き伸ばそうとしたユーシェの質問は、ルール違反には当たらないと僕も思う。あくまで日常の会話で起こりうる範囲だからだ。でも、こんな真剣に自分の長所を聞くことなんて彼女はできただろうか？それこそ話の流れで「僕のいいところ教えてよ」程度なら聞けるだろうけど、相手もそれに準じた答えになる。こんな青春の問いかけみたいな真似をするには、相当の勇気がいったはずだ。プライドをかなぐり捨ててこんな教えを乞うことが、彼女にとってどれほど勇敢な行為なのかこの場にいる全員が知っている。泣きそうになりながら頭を下げる今のユーシェを僕は何よりも美しいと感じた。そしてそれは彼女たちにも伝わったのか――
[p]
[voice storage="data1/ボイス/v_min3449.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ユーシェの長所？　シジミのお味噌汁くれるところ」
[p]
[stopbgm]
――いや伝わりきってなかった。ユーシェがなけなしの分を集めてありったけの勇気でぶつけた問いに、湊は雑談程度の回答を投げかえしてきた。でもこの場で一番最初に答えてくれた湊の優しさは、ユーシェにとって何よりもありがたいことであっただろう。
[p]
[voice storage="data1/ボイス/v_min3450.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あとは自分の立場にすごくプライドを持ってるところ。そういうのって、えばるのは簡単だけど、ユーシェの場合は自信を持つための実力が裏打ちされてるから」
[p]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data1/ボイス/v_min3451.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ユーシェがとんでも綺麗なのだって、普段の努力あっての賜物だよね？　そんなのよっぽど自分に厳しくしないとできないよ。私にはできないや」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/ufj21b.png"]
[voice storage="data1/ボイス/v_miz3371.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私はユーシェの友人思いなところが大好き。ユーシェはきっと裏切るなんて、発想自体がないんだろうなと思えるほど信じられる」
[p]
[voice storage="data1/ボイス/v_miz3372.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「クワルツ賞のときも、ルナの心配を心からしているのが伝わってきた。そんな誠意のあるひとを私は誰よりも好みます」
[p]
[voice storage="data1/ボイス/v_lun5192.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そこで私の件を引き合いに出すか……こちらまで恥ずかしくなるだろう」
[p]
[voice storage="data1/ボイス/v_miz3373.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そういう照れくさいの大好き。青春って気がして」衒いなく、真心を込めて答えてくれる二人の友人に、ユーシェの顔に驚きが貼りつけられた。それとも驚いているように見えて、単に感動してるだけかもしれないそして友情に応えてくれる大きな愛情を抱えているのはこの人も同じだ。
[p]
[voice storage="data1/ボイス/v_lun5193.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これは、私も答えていいものか？　いや、何も気兼ねする必要はなかったな。いま交わしているのは、ただの雑談の延長だ」
[p]
[voice storage="data1/ボイス/v_lun5194.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私はユーシェのまっすぐさを尊敬してるよ。馬鹿みたいなほど直線的に突っこんでくるそのまっすぐさは、私を助けてくれたこともあると告げておこう」
[p]
[voice storage="data1/ボイス/v_lun5195.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私みたいにひねくれてしまったら手遅れだ。ユーシェにはその馬鹿みたいなまっすぐさを失わないで欲しい。ああ馬鹿みたいだが」
[p]
[voice storage="data1/ボイス/v_ufj4050.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うるさいです……ルナに馬鹿馬鹿言われる筋合いなんてありません、このばかっ……」憎まれ口を叩くユーシェの声はとても優しかった。
[p]
[voice storage="data1/ボイス/v_hok3060.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「私はその郷土愛を大切にして欲しいと思います。自らの祖国を愛するその心は、大地への感謝を忘れた現代の人々に必要なものだからです」
[p]
[voice storage="data1/ボイス/v_nan3050.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「一発ギャグとして優秀なおめでたい頭（笑）」
[p]
[font size="6:6"]
[font size="24:24"]
[voice storage="data1/ボイス/v_sbj3162.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ううーん、長い間一緒にいるせいで今さら答えにくいのは確かかな……だけど、僕がお嬢様の美点を一つ挙げるとすれば、美しいところだよ。外見も中身もね」自分の番を終えたサーシャさんは「さ」と僕のお尻を叩いてきた。う、確かに言わなきゃいけない流れだけど、自分の恋人を誉めるのか。知ってるひとがいるこの環境だと恥ずかしいなあ……でも。
[p]
[voice storage="data11/ボイス/v_asa4072.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「――私は、ユルシュール様の負けず嫌いなところが大好きです」
[p]
[voice storage="data11/ボイス/v_asa4073.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ライバルと競う為、一人の供のみを連れて海外で暮らせるという、強い生き方を選べるその心に私は何よりも憧れます」その強さは昔の僕にはなかったものだから。今は、色々なひとを見習って、そうではないと願うけど。全員の気持ちを聞いた僕の好きなひとは、恋人の言葉を守るためなのか精一杯の強がりをした。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/ufj21c.png"]
瞳にたっぷりの涙を浮かべているのも関わらず、笑顔を作って僕たちに感謝した。
[p]
[voice storage="data1/ボイス/v_ufj4051.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ありがとう……これなら今の自分に生みだせる最高のデザインを描けそうです」迷いが晴れた顔だった。これならできると確信を持たせてくれる表情を見せた。
[p]
[voice storage="data1/ボイス/v_lun5196.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「おいおいデザインの為に聞いたのか？　だとすれば約束が違うだろう」
[p]
[voice storage="data1/ボイス/v_ufj4052.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「違います……あなたたちがどれほど私のことを好きか、確かめたかっただけですっ」ごしりと目元を擦り、涙を拭いたユーシェはもう前しか見ていなかった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg31c.png"]
[position layer=1 page=fore left=140 top=0]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_00.png"]
[position layer=2 page=fore left=465 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[position layer=3 page=fore left=815 top=0]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_00.png"]
[voice storage="data1/ボイス/v_ufj4053.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「全くみんなしてそれほど私のことを敬愛していたなんて……これも貴族として生まれた宿命ですから仕方ありませんね！」
[p]
[voice storage="data1/ボイス/v_lun5197.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「知っていると思うが、旧爵位で言えば瑞穂の方が上だという事実を忘れるなよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[voice storage="data1/ボイス/v_ufj4054.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ああ今すぐ頭の中の輝きを出力しなくては！　体を磨いたらすぐにでもデザインを始めたいので失礼します。皆さんごきげんよう。Ｓａｌｕｔ！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_04.png"]
[layopt layer=4 page=fore visible=false]
ユーシェはぱたぱたと駆けながら部屋へ戻っていった。
[p]
[playse storage="data5/効果音/se706a.ogg" channel="1"]
後で、お風呂に入った後くらいに訪ねてみようかな。その時には素晴らしいデザインが生まれてるかもしれない。
[p]
[position layer=5 page=fore left=1090 top=0]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_06.png"]
[voice storage="data1/ボイス/v_yat3198.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「先ほどユルシュール様の大きな声が聞こえたように思ったのですが、何かありましたか？　電話に出ていたので、すぐに来られませんでした、ごめんなさい」そして八千代さんを除け者にしていたわけではないけれど、担任の先生の前で青春活劇を演じる羽目にならなくて良かった。今の会話を八千代さんに聞かれてたら、ルナ様や僕がにやにやした目で見られそう。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_08.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_07.png"]
[image layer=3 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_s_2_2_07.png"]
[stopse channel="1"]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg10c.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[position layer=4 page=fore left=640 top=0]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[layopt layer=5 page=fore visible=false]
[voice storage="data11/ボイス/v_yuu0997.ogg"]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「すごくいいよ！」
[p]
[faceimg file="朝日/ASA_F_4_0_08"]
[playbgm storage="data1/音楽/bgm03.ogg"]
日の変わる寸前、ユーシェの部屋を訪れた僕は、彼女のデザイン画を見て声をあげた。
[p]
[voice storage="data11/ボイス/v_yuu0998.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、やば……地声が出ちゃった。でも、うん、いいと思う」
[p]
[faceimg file="朝日/ASA_F_4_0_05"]
わりと緊張しつつユーシェから受けとったデザイン画を見てみれば、何の心配もいらなかったんだと思わされる出来だった。今まで積み重ねてきたものが、全て一つに合わさって良い部分だけを抽出したような……一枚だけでなく、どれも今までに見た一日の最も良かった作品と同程度のクオリティを保っていた。やっぱり色々と行き詰っていただけで、ショーに出せるものを描けるだけの実力はあったんだ。心の持ち方を変えただけで、これほど生き生きと意欲に満ちた作品ができるとは思わなかった。その中でも一際輝いていたデザインは、僕が選ぶとユーシェもこれにしたいとお互いの意見の一致するものだった。
[p]
[voice storage="data1/ボイス/v_ufj4055.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「嬉しいです……良い作品を生みだせたこの感動を……この喜びを遊星さんと分かちあいたかったんです」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_08.png"]
[voice storage="data1/ボイス/v_ufj4056.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「今日の昼休みに、声を掛けてくれてありがとうございます。あの話しあいがなければ踏ん切りがつかなかったかもしれません」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data1/ボイス/v_ufj4057.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私に厳しくしてくれてありがとう……そしてその間にも、優しさをずっと感じていました。感謝しています、私の恋人は本当に素敵なひとです」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_14.png"]
[voice storage="data11/ボイス/v_yuu0999.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「なに言ってるの。これだけ素敵なデザインを描いたユーシェはもっと素敵だよ」
[p]
[faceimg file="朝日/ASA_F_4_0_07"]
[voice storage="data1/ボイス/v_ufj4058.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もうっ。いい加減、我慢の限界です！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_09.png"]
ユーシェは飛びつくように抱きついてきた。この遠慮のない大胆さは、日本人だと中々踏みこめない感覚じゃないかと思う。
[p]
[fx kind="effect" file="effect/effect01" motion="振動" value1="30" value2="0" shake="1" shake="1"]
[image layer=4 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_0_04.png"]
[playse storage="data5/効果音/se215.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj4059.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ああ……愛しい。たまらなく愛しいです。今日のような喜びがあれば、私は何度でも良いデザインを目指せる気がします」
[p]
[voice storage="data1/ボイス/v_ufj4060.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「思えば、七月に遊星さんがデザインを見始めてくれたときからそうでした」
[p]
[image layer=4 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_0_08.png"]
[voice storage="data1/ボイス/v_ufj4061.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さんが私の良い部分を伸ばそうと懸命にアドバイスしてくれるから、楽しめて、すっきりとして、頭の中が澄んだようになり、納得できるデザインが生まれたのでした」
[p]
[voice storage="data1/ボイス/v_ufj4062.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私、誉められて伸びる子なんですね。これからは、もっとたくさん誉めてください」
[p]
[image layer=4 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_0_04.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_yuu1000.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「でもここまで毎日、辛い思いをしながらデザインをし続けたことも、最高の一枚を完成させるためのパーツになっているんだと思うよ？」
[p]
[faceimg file="朝日/ASA_F_4_0_00"]
[voice storage="data11/ボイス/v_yuu1001.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ということは、ユーシェは何日も辛い思いをした分を溜めて、最後に誉めると、我慢した分だけ良いデザインを生みだせるのかも」
[p]
[faceimg file="朝日/ASA_F_4_0_06"]
[voice storage="data1/ボイス/v_ufj4063.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そ、そんなの嫌です。意地悪を言わないでほしいです」
[p]
[image layer=4 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_0_07.png"]
[voice storage="data11/ボイス/v_yuu1002.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん。ごめん」
[p]
[faceimg file="朝日/ASA_F_4_0_00"]
だけど本音を言えば、自分の言ったことはあながち間違ってないと思っていた。負の足し算を溜めて溜めて、最後に一度マイナスを掛け算すれば、それまでのエネルギーがぼんとプラスになって……みたいな。その辺は芸術家っぽいのかもしれない。ユーシェは万が一デザインが駄目なら陶芸をやったりすれば花開くのかも。
[p]
[voice storage="data1/ボイス/v_ufj4064.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はあ……ルナたちや、クラスの心当たりがあるひとには、謝らないといけませんね」
[p]
[image layer=4 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_0_06.png"]
[voice storage="data11/ボイス/v_asa4074.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうだね。もしそれで中々許してもらえなかったとしても根気よく頑張ろう。辛い思いをしたら、慰めてあげるから」
[p]
[faceimg file="朝日/ASA_F_4_0_00"]
[voice storage="data1/ボイス/v_ufj4065.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はい。ありがとうございます。こんなに頼りになるひとと共に歩めて幸せです……」
[p]
[image layer=4 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_0_08.png"]
[voice storage="data1/ボイス/v_ufj4066.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ああ……なんだか恍惚感にも似た喜びが弾けて……」
[p]
[voice storage="data1/ボイス/v_ufj4067.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「とても体が熱いです。これはその、今日はこれから……とても情熱的な……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_5_0_18.png"]
[voice storage="data11/ボイス/v_yuu1003.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、そうだ。今日はこれから型紙引かないと、ただでさえ遅れてるんだし」
[p]
[faceimg file="朝日/ASA_F_4_0_01"]
僕が自分の使命に燃えて立ちあがると、ユーシェはぽかんとした顔をした。
[p]
[image layer=4 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_5_0_07.png"]
[voice storage="data11/ボイス/v_yuu1004.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェはありがとうって何度も言ってくれたけど、感謝してもらうのはこれからだよ。このデザインを最高に生かせる型紙を引くね」
[p]
[faceimg file="朝日/ASA_F_4_0_06"]
僕の責任は重大だ。時間は一ヵ月半しかない。その為には今日からでも挑もう。すぐにでも始めたい。
[p]
[voice storage="data11/ボイス/v_yuu1005.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「食事を終えてすぐに部屋へ向かったユーシェの気持ちがわかったよ。僕も頑張る」
[p]
[faceimg file="朝日/ASA_F_4_0_09"]
何しろ今度は、僕が型紙を引きおえるまではユーシェが作業に入れないんだ。待たせないようにするから共に頑張ろう。そう思って視線を向けた恋人は、なんだか口を尖らせていた。
[p]
[image layer=4 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_5_1_05.png"]
[voice storage="data11/ボイス/v_yuu1006.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェ？」
[p]
[faceimg file="朝日/ASA_F_4_0_01"]
[voice storage="data1/ボイス/v_ufj4068.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「恋人らしい空気も欲しかったのに……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_5_1_06.png"]
[voice storage="data11/ボイス/v_yuu1007.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「えっ？　あ……ごめん」
[p]
[faceimg file="朝日/ASA_F_4_0_16"]
[voice storage="data1/ボイス/v_ufj4069.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも私の衣装の為ですし、すぐにでも取りかかりたい気持ちはわかりますから、責められません」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_5_1_03.png"]
[voice storage="data1/ボイス/v_ufj4070.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも本当に嬉しかった後だから、今日こそ遊星さんと……全てを忘れてしまうほどの我を忘れた夢中さで求められると思ったんです」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_5_1_13.png"]
[voice storage="data1/ボイス/v_ufj4071.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さんに触れられたり……し、舌で触れてもらったり、私を弄んでもらったり……さ、最後には好きにされたいと思ったりも……したんです」
[p]
[image layer=4 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_5_1_16.png"]
[voice storage="data1/ボイス/v_ufj4072.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「こんなに身体が熱くなっているなら、恥ずかしいことをされても……私」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_5_1_12.png"]
それはつまり、以前失敗した初めてを……ってこと？なんだか目を合わせにくくなって、僕もユーシェもお互いに目を逸らした。これは彼女の勇気を汲むなら、こちらからお願いすべきことなのかな……。
[p]
[voice storage="data11/ボイス/v_yuu1008.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェ」
[p]
[faceimg file="朝日/ASA_F_4_0_09"]
[voice storage="data1/ボイス/v_ufj4073.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はい」
[p]
[image layer=4 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_5_1_11.png"]
[voice storage="data11/ボイス/v_yuu1009.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「今日はこのデザインを仕上げてくれたんだから、ユーシェの願いを何だって聞いてあげたい」
[p]
[faceimg file="朝日/ASA_F_4_0_00"]
[voice storage="data1/ボイス/v_ufj4074.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「――！！」
[p]
[image layer=4 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_5_0_17.png"]
[voice storage="data11/ボイス/v_yuu1010.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そこまで言ってくれるなら僕は……」
[p]
[faceimg file="朝日/ASA_F_4_0_03"]
君のことを愛してあげたい。柔らかく、そっと彼女の頬に触れた。
[p]
[stopbgm]
[playse storage="data5/効果音/se234a.ogg" channel="1"]
[voice storage="data1/ボイス/v_sbj3163.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お嬢様が良いデザインを描けそうと言っていたから、乾杯のために飲み物いっぱい買ってきたわよ！」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_04"]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_17.png"]
[voice storage="data1/ボイス/v_sbj3164.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ただ、三連休とは言え、羽目を外しすぎちゃ駄目よ？　私たちはこれから衣装製作をするんだから」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_05"]
僕は咄嗟に手を引っこめていた。いくらサーシャさんが味方だからと言って、さすがに目の前で愛の睦言を囁きあうのは恥ずかしいというより辛い。
[p]
[playbgm storage="data1/音楽/bgm20.ogg"]
[voice storage="data1/ボイス/v_ufj4075.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「女に、恥をっ、かかせないでっ、いただきたいですわっ！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_15.png"]
[playse storage="data5/効果音/se022.ogg" channel="1" loop="true"]
[voice storage="data1/ボイス/v_sbj3165.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「えっ、なに！？　なに？　なんなの！？　なんでお嬢様が私のレイピアを振りまわしてんのっ！？」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_08"]
うーん、ユーシェもすごい告白をしてたし、僕もその気になろうとしたし、彼女が怒るのも無理ないのかも。
[p]
[stopse channel="1"]
サーシャさんは全然悪くないけど、しばらくは好きにさせてあげよう。こんなに楽しそうなユーシェの笑顔は久しぶりだし。
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_15.png"]
その日は遅くまで話しこんでしまった。でも部屋へ戻ると同時に、僕は戦闘を開始した。よし、間に合わせるぞ！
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
[jump storage="scenario/本編/U11_02A.ks" target="*MAIN"]
