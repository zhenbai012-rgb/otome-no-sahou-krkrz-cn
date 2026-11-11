; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"添い寝大好き瑞穂様の急襲\"|\"６月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp='Q.copy(Q, "sys", "\\lk,0")']
[qlie tag="syssub" name="Avg_Create"]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[eval exp="1"]
[jump target="*SecneBack"]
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
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[cm]
[playbgm storage="data1/音楽/bgm00.ogg"]
今日も癒しのお風呂タイムとその掃除を終えて、一日の締め。今日はルナ様にとって良い一日になっただろうか。色々と残念なこともあったけど、彼女が将来大きく羽ばたくための必要な一日であったことを願う。ウィッグを外し、ボディに被せて梳かしながらそんなことを思う。今日も一日ご苦労様。
[p]
[voice storage="data11/ボイス/v_asa1167.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_01"]
というかあの、毎日少しずつカットしてるんですよと言い訳してるけど、髪が伸びない僕って周りから見てどうなんだろう。そのせいで前髪は本当に毎日切ることになったし。はあ。髪の毛が重くないと楽だなあ。そしてよく見たら地の後ろ髪はけっこう伸びてきた。あと何ヵ月すれば、ウィッグと同じ長さになるんだろう。伸ばしはじめて四ヵ月弱。まだ全然足りない。ボブくらいになればごまかせるかな。うん、あと半年経ったらばっさり切ったことにして、そのときまでに伸びていた髪型にしよう。あまり伸びると後ろがもっさりしてそうだし。というわけで、あと半年間のお付きあいですがよろしくお願いします。両手ぱんぱん！湊の一回を除いて、ずっと自分の正体を隠しつづけてくれている相棒に恭しく手を合わせた。また明日よろしく。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg07d.png"]
[playse storage="data5/効果音/se1014.ogg" channel="1"]
ありがとう。おやすみなさーい。
[p]
[stopbgm]
[playse storage="data5/効果音/se207.ogg" channel="2"]
[playse storage="data5/効果音/se228.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz3027.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日？　夜中にごめんなさい。ちょっと開けてもらってもいい？」
[p]
[layopt layer=1 page=fore visible=false]
おはようございまーす。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[playse storage="data5/効果音/se207.ogg" channel="2"]
[playse storage="data5/効果音/se1014.ogg" channel="1"]
あわわわ瑞穂様だ。無視なんてできないし、すぐにウィッグを着けないと。
[p]
[playbgm storage="data1/音楽/bgm04.ogg"]
[voice storage="data11/ボイス/v_asa1168.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いまドアを開けますので、少々お待ちください」
[p]
[layopt layer=7 page=fore visible=false]
仕方ないからウィッグは簡単に止めた。落ちたりはしないだろうけど、少し心許ないかも。ブラも……当然着けないと駄目かな。うう、ドア一枚隔てただけの距離で瑞穂様が立ってるのに、寝間着を脱いでブラをもそもそと着けなくちゃいけないなんて。とても恥ずかしい。
[p]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[stopse channel="2"]
[voice storage="data11/ボイス/v_asa1169.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お待たせいたしました……寝間着で申し訳ありません」
[p]
[position layer=13 page=fore left=1600 top=0]
[image layer=13 page=fore storage="data2/画像/cutin/cut014.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[layopt layer=13 page=fore visible=false]
あれ瑞穂様、枕持ってる？
[p]
[layopt layer=13 page=fore visible=false]
[voice storage="data1/ボイス/v_miz3028.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん、格好なんて気にしない。こんな時間に訪ねてきた私が悪いんだからいいの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1170.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうされました？　なにかご用でしょうか」
[p]
[layopt layer=13 page=fore visible=false]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3029.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん。朝日とお話がしたくて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data11/ボイス/v_asa1171.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい。私で良ければ。どうぞお入りください」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
と言っても僕の部屋は使用人用だから、二人も入れば少し窮屈だ。
[p]
[voice storage="data11/ボイス/v_asa1172.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「何かご相談でも？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3030.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「相談というほどのものではないけど、ここ最近は、ルナの衣装製作で朝日が忙しかったでしょう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data11/ボイス/v_asa1173.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……はい。製作には時間がなかったもので……期限がなくなった今は、ゆっくり製作を続けておりますが」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3031.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう……朝日は衣装にばかり構っていて、私のことなんて忘れていそうだったから。寂しくて遊びに来ちゃった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data11/ボイス/v_asa1174.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ、瑞穂様のことを忘れたりはいたしません。食事の時にいつも顔を合わせていたではありませんか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3032.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だけど朝日は食事の時ですら、いつも衣装のことを考えていたでしょう？　話しかけても上の空で、朝日が全然構ってくれなくて寂しかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
これじゃまるで恋人……友達ってこういうものだっけ？はっ！　よく考えたらこの屋敷へ来るまで、僕は友達なんていなかった！　ということは僕より外での社会経験が長い瑞穂様の意見の方が正しい？
[p]
[playse storage="data5/効果音/se132.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz3033.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私たち親友だよね？　じゃあ今日は一晩一緒に寝ていい？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
うん、瑞穂様は正しくなかった。「親友だから」の後に説明があればともかく「親友だから一緒に寝てもいい」という論法はおかしい。はっきり言って一緒に寝るのはとても良くない。ウィッグの外れる危険性が高いし、他にもブラがずれたりとか、メイド服より薄着だから、びったりに密着されると男の体とバレそうだったり。というわけでごめんなさいしよう。だけどもっともらしい理由っていうと……。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1175.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私の部屋のベッドは皆様のものと比べて作りが簡素で、瑞穂様の睡眠を妨げる恐れがあります。眠りが浅いと明日の授業にも響きます。しばらくはお付き合いいたしますので、本日はそこまでにいたしましょう？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3034.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でも一度、朝日と朝まで話してみたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data11/ボイス/v_asa1176.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いけません。私がルナ様や北斗さんに叱られます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3035.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「一度くらい我儘を聞いてくれてもいいのに。もう。じゃあ私は、勝手に朝日のベッドで寝るから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data11/ボイス/v_asa1177.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ。いけません瑞穂様、今日は言うことを聞いていただきます。めっ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3036.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私が今日だけは自分の立場を使って言うことを聞いてと言ったら？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data11/ボイス/v_asa1178.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う。そ、それは困ります。でもお願いします。北斗さんにも迷惑が掛かります」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3037.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふ『言うことを聞いてもらう』から『お願いします』になった。それなら北斗が許してくれるならいい？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data11/ボイス/v_asa1179.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、もしかして……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3038.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うんそう。北斗には許可をもらってる。朝日に迷惑が掛からなければいいって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
わあ、満足そうな微笑み。それって、北斗さんは僕が断るのを見越して許可を出してるんじゃ。だけど迷惑が掛からなければ、なんて言い方をされたら、立場的にとても断りにくい。でもこっちも人生に関わることだから一緒に寝るのだけは避けなくちゃいけない。
[p]
[voice storage="data11/ボイス/v_asa1180.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ええと」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3039.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data11/ボイス/v_asa1181.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わかりました。一緒に寝ましょう」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3040.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ほんとう！？　ありがとう、朝日」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data11/ボイス/v_asa1182.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも『眠る』のはナシです。一緒にベッドの中で『寝る』だけです。少しお話したら、今日は部屋へお戻りください。ルナ様の手前もありますので、これでお許しください」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3041.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うーん、ちょっと残念……でも、うん。朝日が我儘聞いてくれたから、それで充分。お話ができれば」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
結局、一緒にベッドへ入ることになった。うっかり寝てしまわないように気を付けないと。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg07d.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[playse storage="data5/効果音/se1014.ogg" channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[voice storage="data1/ボイス/v_miz3042.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日は優しい」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/ev/miz04a.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[stopse channel="1"]
二人並んで狭いベッドに寝転がると、瑞穂様は嬉しそうに微笑んだ。
[p]
[voice storage="data1/ボイス/v_miz3043.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私が我儘を言っても、嫌がってる感じが全然しない。強引な頼み方をしたのに、楽しそうにしてくれてる」
[p]
[voice storage="data11/ボイス/v_asa1183.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂様とお話することは好きです。あまり遅くまで話して、瑞穂様の生活サイクルが乱れないか気になっているだけなんです」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/miz04b.png"]
[voice storage="data1/ボイス/v_miz3044.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ずるいです。そういう朝日だって、衣装を作ってる時は毎日遅くまで起きて無茶してたよ？」
[p]
[cm]
[voice storage="data11/ボイス/v_asa1184.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ぅ、それを言われると返す言葉がないです」
[p]
[voice storage="data1/ボイス/v_miz3045.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私が心配して声を掛けても『大丈夫です』としか言わなかった……朝日こそ自分だけは平気だなんて思っちゃ駄目でしょう？」
[p]
[voice storage="data11/ボイス/v_asa1185.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うう。正直、自分だけは大丈夫だと思ってました。申し訳ありません」
[p]
[voice storage="data1/ボイス/v_miz3046.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それと全然かまってもらえなくて寂しかった」
[p]
[voice storage="data11/ボイス/v_asa1186.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それは謝って許してもらえるものかわかりませんけど、ごめんなさい。もしまた機会があったらその時は瑞穂さまとの会話を心掛けます」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/miz04c.png"]
確かに大げさだったけど、言いだしっぺの瑞穂様にくすりと笑われた。
[p]
[cm]
しかも額をこつんとぶつけられた。あの、近いです。ウィッグがバレないか怖いです。
[p]
[voice storage="data1/ボイス/v_miz3047.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふ、ごめんなさい意地悪言って。朝日は困ってても真面目に応えてくれるから、楽しくて」
[p]
[voice storage="data1/ボイス/v_miz3048.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それと……時間になったら、ちゃんと部屋に戻って寝るから」瑞穂様の足がもぞりと動いて僕の足に重なった。慌てて体をうつぶせ気味にする。あまり密着すると、正体がバレる危険性があってよくない。
[p]
[voice storage="data1/ボイス/v_miz3049.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でもよかった。朝日が私と話すのを好きだと言ってくれて。いつもよくしてくれてありがとう」
[p]
[image layer=0 page=back storage="data2/画像/ev/miz04a.png"]
[voice storage="data11/ボイス/v_asa1187.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、よくしていただいてるのは私の方です。出会った当初から親しくしていただいて、気さくに話しかけたり、手助けをしてもらったり……」そうだ、ちょうどいい機会だから聞いてみよう。
[p]
[voice storage="data11/ボイス/v_asa1188.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もう教室に東京のご友人もできている頃合いだと思いますが、それでも私と特別仲良くしていただける理由はなんですか？」
[p]
[voice storage="data1/ボイス/v_miz3050.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「理由？　友情に理由なんてないと思うけど」
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data11/ボイス/v_asa1189.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂様が東京で一番最初に話した相手だからでしょうか？」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/miz01a.png"]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_miz3051.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん……タイミング、は仲良くなる条件の一つだと思う。でもそれだけじゃなくて、どうしてか、朝日と話していると他のお友達よりも胸が熱くなる時があって」
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[voice storage="data11/ボイス/v_asa1190.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？」
[p]
[voice storage="data1/ボイス/v_miz3052.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「別におかしな意味ではないのだけど……なんて言ってるのに、少し胸がドキドキしてる。ごめんね、今のところ本気で女の子と付きあうつもりはないから」
[p]
[voice storage="data1/ボイス/v_miz3053.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でも朝日は女の子に人気があったりしない？　女性のみの歌劇団とも違う、不思議と惹きつけられる何かがあって……目？　だったり、声？　だったり……」わ、うわわ。以前に「瑞穂様が無意識の内に僕が男だと気付いてたりしてあはは」程度のことを思ったことがあったけど、まさか本当にその可能性濃厚？
[p]
[playse storage="data5/効果音/se134a.ogg" channel="1" loop="true"]
苦手なんだし、実家の方でもほとんど男性と会話をしなかったはず。それなのに異性だと認識してない異性と会話することで、少しだけ意識されてる、とか？
[p]
[stopse channel="1"]
僕は僕で、最近はずっとこの格好だから、特に男女の関係なんて考えたことなかった。でも矢印を向けられてると思うと、湊のこともあるし、あまり楽観的でいてはいけないかもしれない。困ったなあ。せめて瑞穂様の男性嫌いの理由でも分かれば、そういった部分が自分にあるなら極力抑えたり……ができるかもしれないのに。
[p]
[voice storage="data1/ボイス/v_miz3054.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日？　もしかしてそっちのケがある子だと思って引いてる？」
[p]
[voice storage="data11/ボイス/v_asa1191.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？　そんなことありません。たとえそっちのケがあっても、今まで通り瑞穂様と仲良くできます。もし本気とのことでしたら、きちんと真剣に向きあってから答えを出します」
[p]
[voice storage="data1/ボイス/v_miz3055.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「やっぱり朝日は大げさ。でも嬉しい。よかった、朝日にまで嫌われなくて」「まで」？　瑞穂様は「まで」って言った？
[p]
[voice storage="data1/ボイス/v_miz3056.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日に嫌われたら、本気で落ちこんじゃうかもしれない」
[p]
[voice storage="data11/ボイス/v_asa1192.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えと、この三ヵ月で皆様のことは大好きになりました。たとえ後ろから海の中へ突き落とされても、嫌いになんてなれません」
[p]
[voice storage="data1/ボイス/v_miz3057.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ありがとう。私も朝日のことは嫌いにならない。何をされても、まず自分に理由を求めると思う」掛け布団の中で、きゅっと袖を握る感触がした。空調が効いてるとはいえ、けっこう暑いのにより密着した。
[p]
[voice storage="data1/ボイス/v_miz3058.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「これからも良い友人でいてね」
[p]
[voice storage="data11/ボイス/v_asa1193.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい私こそ。今は立場が違いますが、卒業してもし一人立ちできるようになれば、瑞穂様とも対等にお話できると思います」
[p]
[voice storage="data1/ボイス/v_miz3059.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「わ、嬉しい！　よかった、朝日が敬語をやめてくれる日がいつか来るんだ。その日を楽しみにしてる」問題は卒業した後も僕と仲良くしてくれるかであって。電話でならごまかし続けられるかなあ……。
[p]
[voice storage="data1/ボイス/v_miz3060.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「きっとこれからも、三年間、色々と朝日には話を聞いてもらうと思うけど……」
[p]
[voice storage="data11/ボイス/v_asa1194.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、構いません。でもルナ様や、他のお嬢様方も頼りになると思います」
[p]
[voice storage="data1/ボイス/v_miz3061.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ルナや湊、ユーシェも話しやすいけど、相談や悩みを打ち明ける時は朝日に聞いてもらうのが一番好き……」そこまで言いかけて、瑞穂様は申し訳なさそうに僕を見た。
[p]
[voice storage="data1/ボイス/v_miz3062.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ごめんなさい。私もしかして、普段は朝日と対等でいたいと言ってるけど、今の立場に甘えてるのかもしれない。朝日は私に対して嫌がったり、否定しないことを知ってるから」
[p]
[voice storage="data11/ボイス/v_asa1195.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふふ」
[p]
[voice storage="data1/ボイス/v_miz3063.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「え？　なに？」
[p]
[voice storage="data11/ボイス/v_asa1196.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふふふ」
[p]
[voice storage="data1/ボイス/v_miz3064.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「な、なに？　どうして笑うの？」僕の反応が意外だったみたいだ。もっとしっかりと否定して欲しかったのかな。だけど瑞穂様の言う「今の立場」を否定しようとしても、あと三年間はこのままだし、だったら笑ってあげた方がいいと思うんだ。
[p]
[voice storage="data11/ボイス/v_asa1197.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂様が私に甘えてると仰っていたので」
[p]
[voice storage="data1/ボイス/v_miz3065.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん、言ったけど」
[p]
[voice storage="data11/ボイス/v_asa1198.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「甘えていただけるんですか？　そういえば、いつもはにこにこしてみんなを窘めたり、まとめたりもすることがある瑞穂様が、今は子どもみたいだなと思って」
[p]
[voice storage="data1/ボイス/v_miz3066.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ぅ」
[p]
[voice storage="data11/ボイス/v_asa1199.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そういえば、二人きりのとき以外は、誰かに甘えている瑞穂様なんて見たことありません。だから甘えていただけるなら、誰も知らない瑞穂様を見て楽しむことにします。もっと甘えてください」
[p]
[image layer=0 page=back storage="data2/画像/ev/miz04c.png"]
[voice storage="data1/ボイス/v_miz3067.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日のいじわる」
[p]
[fx kind="effect" motion="頷き"]
[playse storage="data5/効果音/se216.ogg" channel="1"]
僕の背中に両手がしがみつき、そのか弱い力でめいっぱい抱きよせられた。自然、瑞穂様の額に僕の膨らみが当たる。あの、駄目です、それはまずいです。そこはパッドです。あまり密着されるとバレる危険性があります。とてもどうしよう。
[p]
[voice storage="data1/ボイス/v_miz3068.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう、朝日の前だと子どもになれるのかも。他のみんなには、こんなことできないし……本当に、朝日と話せなくて寂しかった。私、こうして甘えたかったのかも」瑞穂様の額がぐりぐりと僕のパッドを揺らす。偽胸だと気付かれそうで怖いよ。
[p]
[stopse channel="1"]
なんとか、なんとかしてこの状況を打破しないと。もうちょっとシリアス目の話に持っていけば、甘える空気じゃなくなるかも……。
[p]
[voice storage="data1/ボイス/v_miz3069.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私、朝日にならなんでも話せそう。思ってることの全部を聞いてほしい」はっ！　ちょうどいいタイミングで話題の転換点が！　せっかく瑞穂様がなんでも話せると言ってくれるなら、思いついたこともあるし尋ねてみよう。
[p]
[playse storage="data5/効果音/se132.ogg" channel="1"]
僕と瑞穂様の、卒業後の関係にも繋がることだ。
[p]
[voice storage="data11/ボイス/v_asa1200.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なんでもと言っていただけるのなら、以前から気になっていたことがあります。瑞穂様はどうして男性が苦手なのですか？」
[p]
[voice storage="data1/ボイス/v_miz3070.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「え？　男性？」
[p]
[stopse channel="1"]
あっ、大成功した。瑞穂様の甘えたそうな空気が霧散して、表情こそ穏やかだけど、不快なものを頭に浮かべたみたいで眉に小さな陰が見える。
[p]
[voice storage="data1/ボイス/v_miz3071.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「男性が苦手な理由……はっきりした切っ掛けがあったわけではないけど、幼い頃に何度も嘘をつかれたことかもしれない……」
[p]
[voice storage="data11/ボイス/v_asa1201.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「嘘……ですか？　子どもの他愛ない冗談のような？」瑞穂様はふるふると首を横に振った。あまり楽しそうな表情ではなかった。
[p]
[voice storage="data1/ボイス/v_miz3072.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「幼稚園へ通っていた頃、よく私にちょっかいをかけてくる男の子がいて。スカートの裾を引っ張られたり、私の嫌いな蜘蛛や百足を近付けてきたり……私、それがとても嫌で」へえ。瑞穂様が通ってた幼稚園っていうと、受験もあってレベルが高いはずなのに。それでも嫌がらせなんてする男の子はいるんだ。でもそれって、瑞穂様のことが好きだったんじゃ？
[p]
[voice storage="data1/ボイス/v_miz3073.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「その男の子が、卒園式の日に私をお嫁さんにすると言ってきて。意味がわからなかった。どうして散々嫌がらせをされてきた人のもとへ、私が嫁がなければならないのかと。だからはっきり大嫌いです、って伝えて」うゎあ。自業自得だけど幼い恋心撃沈。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz3074.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「嫌がらせされて喜ぶ人なんているわけないでしょう？　どうして男の子はあんなことするのか、そのとき初めて疑問に思って。私、そういう嘘にもならない、ちぐはぐな行動や言動が大嫌い」
[p]
[image layer=0 page=back storage="data2/画像/ev/miz04b.png"]
ごめんなさい。女の子のふりをしている僕は、とてもちぐはぐな男です。
[p]
[voice storage="data1/ボイス/v_miz3075.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そのあと学校でも、大して面識もないのに家まで来られたり、ほとんど話したことがないのに電話を掛けてこられたり。自分の都合に私を巻きこんで、そんなことも知らずに好きだという人たちが何人もいて」
[p]
[voice storage="data1/ボイス/v_miz3076.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「きもののデザインを勉強していた時に、恋愛感情は持ちませんと言ってくれた人もいたけど、私がコンテストで文部科学大臣賞を取った日に告白されたの。感動して気持ちが抑えられないからって」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz3077.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「けど、彼はそれで良くても、私は嬉しかった気持ちに水を差されたようで。だから、今まで一緒に勉強して楽しかったです、でもお付き合いだけは絶対にできませんっ、て告白の途中ではっきりと言った」っょぃ。瑞穂様っょぃ。聞いてるだけで、僕は断られた人たちの気持ちを考えてしまって胸が痛いです。
[p]
[voice storage="data1/ボイス/v_miz3078.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そんな経験を何度もしているうちに、男の人は嘘つきだと決めてかかるようになって。それと……初対面で胸を見る人も駄目……そんな人ばかりで嫌になっちゃった」
[p]
[voice storage="data11/ボイス/v_asa1202.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「よくわかりました。話しにくいことを聞いてしまって、申し訳ありませんでした」瑞穂様は芯が決まっていてブレないみたいだ。寂しいけど、卒業後は電話でやり取りするのがいいのかな。何しろ今の話だけでも、男の人を容赦なくばっさばっさと切りすててる。きっと僕が男だと知ったら、取り付く島もなくなるだろう。
[p]
[voice storage="data1/ボイス/v_miz3079.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ、だけど私も朝日に電話したり、部屋へ押しかけたり……同じことしてる？」
[p]
[voice storage="data11/ボイス/v_asa1203.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いえ、全く違います。瑞穂様は嫌がっているのに訪ねてこられたようですが、私は瑞穂様が遊びに来てくれると嬉しいから別物です」
[p]
[voice storage="data1/ボイス/v_miz3080.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ありがとう、大好き。やっぱり私、朝日が側にいれば一生独り身で過ごすのもいいかもしれない」
[p]
[image layer=0 page=back storage="data2/画像/ev/miz04a.png"]
再びぎゅっと抱きつかれた。取り付く島どころか、今の瑞穂様は純粋なまでに甘えてくれている。
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
うーん、こんなに慕ってくれる人から、１８０度態度を変えて嫌われた場面を想像すると、それだけで心にこたえるなあ……。
[p]
[voice storage="data1/ボイス/v_miz3081.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私、朝日だったら、どんなことでも受けいれられそう」いつか性別を打ち明けられたとしても、仲良くしてもらえるかもしれない。なんて甘いことを考えたりもしたけど、瑞穂様に限ってはその可能性が無さそうだ。
[p]
[voice storage="data1/ボイス/v_miz3082.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日？」
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1204.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？　は、はい。申し訳ありません、瑞穂様の前で物思いに耽ってしまいました」
[p]
[voice storage="data1/ボイス/v_miz3083.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん、気にしないで。それよりも、朝日に聞いてみたいことがあるんだけど、いい？」
[p]
[voice storage="data11/ボイス/v_asa1205.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。私で答えられることであれば、なんなりとご質問ください」
[p]
[voice storage="data1/ボイス/v_miz3084.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん。じゃあ聞くけど、朝日はとてもかわいくて才能もあるのに、その実力を自分のために使おうと思ったことはないの？」
[p]
[voice storage="data11/ボイス/v_asa1206.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「自分のためにですか。はい、夢を掴むために、服飾の勉強をさせていただいています」
[p]
[voice storage="data1/ボイス/v_miz3085.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん、そうじゃなくて、えっと……たとえば芸能界？　なんて」
[p]
[image layer=0 page=back storage="data2/画像/ev/miz04c.png"]
[voice storage="data11/ボイス/v_asa1207.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は」芸能界？　あまり縁がないからピンとこなくて、間の抜けた返事をしてしまった。
[p]
[voice storage="data11/ボイス/v_asa1208.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは、日本舞踊などの芸事を指してのことでしょうか？　それならば多少の心得があります」
[p]
[voice storage="data1/ボイス/v_miz3086.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それも一つの武器になるとは思うけど、そうじゃなくてもっと身近な……アイドル？　なんて」
[p]
[voice storage="data11/ボイス/v_asa1209.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あいどる。あまりに自分からかけ離れていて、具体的な想像ができません。あのように華やかな世界は、私に似つかわしくないと思ってしまいます」
[p]
[image layer=0 page=back storage="data2/画像/ev/miz04b.png"]
[voice storage="data1/ボイス/v_miz3087.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そんなことないと思う！」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se208.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1210.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。そんなことありません」肩をわっしと掴んで揺らされた。胸じゃなくて良かった。まるで厚みがないってバレるところだ。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz3088.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日は芸能界でも充分に通じるだけの外見をしているし、芸事も習っているなら、それを売りにできるかもしれない。きっと人気が出ると思う」
[p]
[voice storage="data11/ボイス/v_asa1211.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それはさすがに買いかぶりではないでしょうか」
[p]
[voice storage="data1/ボイス/v_miz3089.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん、本気でそう思ってる。本当は、初対面の時からそう思ってたし……」
[p]
[image layer=0 page=back storage="data2/画像/ev/miz04a.png"]
初対面の時から？それはもしかして、瑞穂様が僕にとても良くしてくれている理由に絡んでるのかな？　ずっと過剰なくらい慕ってくれてるとは思っていたけど。
[p]
[voice storage="data1/ボイス/v_miz3090.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日は全然興味ない？　女の子なら、一度はブラウン管の中に憧れり、したことない？」むしろ犯罪者としてブラウン管の中に映るのが怖いです。
[p]

*SecneBack
[msgshow]
[link target="*Qsel1_0"]アイドルに興味があります[endlink]
[link target="*Qsel1_1"]アイドルに興味はないです[endlink]
[p]
*Qseldone_1
[cm]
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
[jump storage="scenario/本編/C06_02A1.ks" target="*MAIN"]

*Qsel1_0
[call storage="scenario/select.ks" target="*C06_02A0_sel1_0"]
[jump target="*Qseldone_1"]

*Qsel1_1
[call storage="scenario/select.ks" target="*C06_02A0_sel1_1"]
[jump target="*Qseldone_1"]
