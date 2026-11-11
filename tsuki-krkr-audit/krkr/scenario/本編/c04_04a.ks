; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"そしてまた桜屋敷の一日が始まる\"|\"４月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C04_04B0.ks" target="*MAIN"]
[endif]
[cm]
[endif]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[image layer=0 page=back storage="data2/画像/bg/bg31a.png"]
[position layer=1 page=fore left=$right top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
[position layer=2 page=fore left=$left top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
[playbgm storage="data1/音楽/bgm10.ogg"]
[voice storage="data1/ボイス/v_lun0404.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェ、納豆食べないか。とてもおいしい日本の伝統料理だ」
[p]
[voice storage="data1/ボイス/v_ufj0272.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、今まで私は幾度と無くルナに騙されてきましたわ。『ぬた』や『ゴーヤ』、そして『らっきょう』……どれも伝統料理だと聞かされ、一口目で噴きだしそうになりました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_05.png"]
[voice storage="data1/ボイス/v_miz0145.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「どの料理も、海外の人が食べるには癖がある食べ物ばかりですね。予備知識なしでは驚いてしまうかもしれません」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj0273.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、本当に。ただ、どの料理も見た目はまともでしたわ。それが何ですの今日のその……ナットゥ？　という料理は！　その豆は腐っていますわよ！　目で見て異常だとわかりますわ！　あと臭い！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
[voice storage="data1/ボイス/v_lun0405.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ところが日本の家庭の半数以上にはこれがある。まあ、実は私も苦手なんだが、ユーシェには食べさせて反応を見てみたかった。いや残念」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj0274.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「くっ、いつも私のことをからかって……そう、一番の恨みは、蟲を食べさせられたことですわ。日本では普通に食べると言うから摘まんでみれば、私以外は誰も食べなかったですわよ。あのイナゴという蟲！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_05.png"]
[voice storage="data1/ボイス/v_ufj0275.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ああ気色悪い。あのような昆虫を食べさせられるとは屈辱ですわ！　それも、その辺の草むらにいる蟲と聞きましたわよ。この誇り高き私がなんというものを口に……あの恨みは今でも忘れていませんわ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
[voice storage="data1/ボイス/v_lun0406.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「イナゴを馬鹿にするとは長野県の皆さんに謝れ。日本人は普通に食べる機会が多々あるんだ。な、瑞穂？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_miz0146.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ごめんなさい。好き嫌いのないように育てられてきましたが、虫だけは無理です」
[p]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_1_06.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj0276.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「ほら見なさい！　同じ日本人の瑞穂でも無理だと言っていますわよ、ルナの方がおかしいのですわ！」
[p]
[voice storage="data1/ボイス/v_lun0407.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか……昨日の夕飯は、おかずにイナゴの佃煮を混ぜていたんだが、好評だから喜んでもらえたと思っていた。あんなにおいしいと言ってくれていたのに……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_03.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_07.png"]
[voice storage="data1/ボイス/v_ufj0277.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「昨日の小鉢に入っていたアレは蟲だったんですの！？」
[p]
[playse storage="data5/効果音/se814.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0147.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ、目眩が……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_08.png"]
[playse storage="data5/効果音/se826.ogg" channel="2"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_05.png"]
[voice storage="data1/ボイス/v_ufj0278.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「どうりで何度も味を聞いてくると思えば。気付かなかった自分が恨めしいですわ！　ええまあ、味を聞かれればおいしかったのですけど、それはともかくとして許せませんか？」
[p]
[stopse channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_lun0408.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「日本語がおかしい。だいたいユーシェは文句を言っているくせに、食べているときはおいしいおいしいと言って、お菓子のようにパリパリ口に入れていたじゃないか。口から足がはみ出ていた」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_09.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj0279.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「うるさいですわ！　ああもう、ルナに言ってもかわされるだけで意味がありません。昨日の料理長を呼んできなさい、料理長を！」
[p]
[playse storage="data5/効果音/se314.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0599.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません……ルナ様にやれと言われては、私に逆らえる術はありませんので……」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
[voice storage="data1/ボイス/v_miz0148.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「え、朝日の料理だったの？　うん、それなら許してあげる」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_04.png"]
[playse storage="data5/効果音/se153.ogg" channel="2"]
[voice storage="data1/ボイス/v_ufj0280.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いいえ、私は許しませんわ。逆らえなくても、私たちにこっそりと知らせれば良いのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_05.png"]
[voice storage="data11/ボイス/v_asa0600.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お二人に料理のネタバレをすることも禁じられていました」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_ufj0281.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「随分と忠実な犬ですわね。まったくこの主従は憎たらしい……湊！　さっきから黙っていますけど、あなたからも何か言ってやって欲しいですわ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_09.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_min0469.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「…………」
[p]
[position layer=4 page=fore left=$center top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_01.png"]
[playbgm storage="data1/音楽/bgm22.ogg"]
うわ、機嫌悪そう……。
[p]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj0282.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「み、湊？　どうしましたの？　私、なにか悪いことでもしましたの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_03.png"]
[voice storage="data1/ボイス/v_min0470.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「別に」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_02.png"]
[voice storage="data1/ボイス/v_ufj0283.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ご、ごめんなさい。ナットゥですの？　もしかしてナットゥが好物だったんですの？　馬鹿にされて怒っているんですの？　あの、食べてみるから許していただきたいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_08.png"]
[voice storage="data1/ボイス/v_ufj0284.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、おいしいですわ。皆さん、この腐った豆おいしいですわよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_04.png"]
ユルシュール様は納豆が気に入ったらしい。ルナ様に食べ方を教わって、醤油をたっぷりかけていた。
[p]
[layopt layer=1 page=fore visible=false]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun0409.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……しかし、これほど機嫌の悪そうな湊を見るのは私も初めてだ。ヘコんでいたり、疲れている時はあっても、機嫌が悪い日はなかったからな」
[p]
[voice storage="data1/ボイス/v_miz0149.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「本当に……もし原因が私たちにあれば言ってくださいね？　話をしなければ何事もわからないままですから」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_03.png"]
[voice storage="data1/ボイス/v_min0471.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、や、ごめん。みんなのせいで機嫌悪いとか、そんなことは全然ないんだ」
[p]
[layopt layer=3 page=fore visible=false]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
うん、そうだろうね。ルナ様や瑞穂様のせいじゃないからね。
[p]
[voice storage="data1/ボイス/v_min0472.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ただちょっと思うところがあって。ごめんね、今だけはそっとしておいてもらってもいい？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_03.png"]
[voice storage="data1/ボイス/v_lun0410.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はっきりとそう言ってくれるなら、余計な詮索はしない。だが私たちで力になれることなら、いつでも相談してくれよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun0411.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんなら話相手に朝日を貸そうか？　湊とは仲が良かったはずだろう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0601.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。私で良ければ」
[p]
[layopt layer=2 page=fore visible=false]
[faceimg file="朝日/ASA_F_5_0_08"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_05.png"]
[voice storage="data1/ボイス/v_min0472a.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……っ」
[p]
[fx kind="effect" motion="フラッシュ"]
[playse storage="data5/効果音/se125.ogg" channel="1"]
ひっ！
[p]
[cm]
[playse storage="data5/効果音/se134.ogg" channel="2"]
に、睨まれた……目をちょっと合わせただけで睨まれた。
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_02.png"]
だけど……それも仕方ない。僕は一ヵ月間も湊を騙していたんだから。
[p]
[stopse channel="1"]
[stopse channel="2"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=4 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/ev/min04d.png"]
昨日、湊に正体がバレた後――
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg02d.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_0_07.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data1/ボイス/v_min0473.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「…………」
[p]
[cm]
[voice storage="data1/ボイス/v_min0474.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょ……朝日が、ゆうちょ？」
[p]
[voice storage="data1/ボイス/v_min0475.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほんとに？　ずっと会いたかったゆうちょに、もう会ってた？　だけど私まだ……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_2_07.png"]
[voice storage="data11/ボイス/v_asa0602.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いやその……この、これには深い訳……いや、深くないけど、ちゃんとした理由があって……ごめん」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_12"]
[voice storage="data1/ボイス/v_min0476.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「…………」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_2_01.png"]
[voice storage="data11/ボイス/v_asa0603.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊？」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_01"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_0_07.png"]
[voice storage="data1/ボイス/v_min0477.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はっ！」
[p]
湊が突然その身を固くして、目を見開いた。明かりはないけど、大きな二つの瞳に僕が映っている。
[p]
[voice storage="data1/ボイス/v_min0478.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ……は、離れてっ！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_0_05.png"]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[voice storage="data11/ボイス/v_asa0604.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わっ」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_15"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_0_05.png"]
湊の手が僕の体をぐいと押す。擦り傷は確認できるものの、彼女は落下した際のダメージが回復したみたいだ。それに比べて、僕の下半身はまだ動かなかった。手で押された拍子にずきりとした痛みが走る。それが体の痛みだったのか、湊に拒否された心の痛みなのかはわからない。
[p]
[fx kind="effect" motion="フラッシュ"]
[voice storage="data11/ボイス/v_asa0605.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「つっ！」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[faceimg file="大蔵遊星/ASA_F_5_1_13"]
[voice storage="data1/ボイス/v_min0479.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あっ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_0_07.png"]
[voice storage="data11/ボイス/v_asa0606.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、つぅ……」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_12"]
湊から、拒否された……肩を押され、体を遠ざけられた。それも当然だ。昔の顔馴染みの「男の子」が女の格好をしているんだから。気持ち悪い。気味が悪い。そんな言葉が頭に浮かぶ。
[p]
[voice storage="data11/ボイス/v_asa0607.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うぅ……」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_13"]
[voice storage="data1/ボイス/v_min0480.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ご、ごめんね、痛かった？　私のこと助けてくれたんだもんね。まだ痛いんだ、ごめん……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_2_06.png"]
[voice storage="data1/ボイス/v_yat0118.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「湊お嬢様！」
[p]
[faceimg file="山吹八千代/YAT_F_0_0_05"]
[stopbgm]
[voice storage="data1/ボイス/v_min0481.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えっ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_2_07.png"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[voice storage="data11/ボイス/v_asa0608.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わあっ！」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_15"]
慌ててウィッグの位置を直した。とはいえピンで止めている訳じゃないから、手で押さえているだけの緊急措置だ。
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[voice storage="data1/ボイス/v_yat0119.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「湊お嬢様の大きな声が聞こえたので駆けつけました。何かございまし――えっ？　小倉さん？」
[p]
[position layer=5 page=fore left=$c_right top=0]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_06.png"]
並んで座る僕と湊を見た八千代さんは、最初こそ普段通りの顔で驚いたけど、すぐにその目は細く眇められ――
[p]
[position layer=4 page=fore left=$c_left top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_2_07.png"]
[voice storage="data1/ボイス/v_yat0120.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……どうしてこの時間、この場所に湊お嬢様と二人でいるんですか。まさか、今の悲鳴と関係あるわけではありませんよね？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
八千代さんが警戒の目で僕を睨みつけた。この状況を見れば当然だけど。そして湊がいま起きたことをありのままに話せば、八千代さんの警戒は正しかったことになる。この家に居られなくなるどころか、僕は警察に突きだされるだろう。湊に縋るしかなかった。もし気持ち悪いと思われていたら終わりだ。
[p]
[voice storage="data11/ボイス/v_asa0609.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_min0482.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「て、手紙を書いていたら、窓を開けた拍子に風で飛ばされて、この木の上に引っかかりました！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_07.png"]
湊が頭上を指差した。八千代さんは示された方向に従って首を向ける。
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_07.png"]
[voice storage="data1/ボイス/v_min0483.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私が自分で木を登って取りに行こうとしました！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_05.png"]
ぶふっ！と八千代さんが息を噴いた。よほど動揺したらしい。表情が固まってる。
[p]
[playse storage="data5/効果音/se138.ogg" channel="1"]
[voice storage="data1/ボイス/v_yat0121.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「自分で木を登って……湊お嬢様、何故そのようなことを……」
[p]
[layopt layer=5 page=fore visible=false]
[voice storage="data1/ボイス/v_min0484.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そのあと目的の高さまで登ったところで、朝日が気付いて助けに来てくれました！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_00.png"]
え……「助け」に？
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0485.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「結果として手紙は無事に回収できたんですけど、下りる途中で手を滑らせてしまいました。そのときに驚いて、悲鳴をあげちゃったんです」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
えっ、落ちた時に大声？
[p]
[stopse channel="1"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[stopbgm]
それは事実じゃない。湊が声をあげたのは、僕の正体を知ったときだ。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/min04d.png"]
でもここで嘘を付くってことは……。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_min0486.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「落下した私を朝日は受けとめてくれたんです。でもそのせいで下敷きになって、怪我をして――」
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[voice storage="data1/ボイス/v_yat0122.ogg"]
[font color="#99ccff"]山吹八千代[/font][r]「よくわかりました。ここまでにしてください、頭が痛くなりそうです。小倉さん、よく気付いてくれましたね。あなたが居なければ、大変な事故になるところでした」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_07.png"]
[voice storage="data11/ボイス/v_asa0610.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
湊が助けてくれた。全てを打ち明けられれば、僕はこの屋敷からいなくなっていたのに。まだ嫌われてはいないみたいだ。
[p]
[voice storage="data1/ボイス/v_yat0123.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「湊お嬢様、今後そのような事態が起こったときは、私どもをお呼びください。万が一、お嬢様の身に何かあれば、私どもは悔やんでも悔やみきれません」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_07.png"]
[voice storage="data1/ボイス/v_min0487.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はい、ごめんなさい。反省してます。ただあの、今日はまだ心臓がドキドキしてて、明日また謝らせてもらえないでしょうか。傷の手当もしたくて」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_03.png"]
[voice storage="data1/ボイス/v_yat0124.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「あ、そうですね。では私の部屋へ来てください。救急箱があります」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_07.png"]
[voice storage="data1/ボイス/v_min0488.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日がいいです」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_01.png"]
[voice storage="data1/ボイス/v_yat0125.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「は？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_07.png"]
[voice storage="data1/ボイス/v_min0489.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日に手当てをしてもらいたいです。まだきちんとお礼も言ってないです」
[p]
[voice storage="data11/ボイス/v_asa0611.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私……ですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_yat0126.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ですが、小倉さんにも手当てが必要かと思われますので……」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_07.png"]
[voice storage="data11/ボイス/v_asa0612.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ！　だ、大丈夫です！　私はぴんぴんしてます！　最初からダメージなんてありません！」
[p]
[faceimg file="朝日/ASA_F_5_0_15"]
[cm]
[fx kind="effect" motion="頷き２"]
問題なく動く上半身を使って、精一杯のアピールをした。八千代さんは困った顔をしていたけど、相手がお客様である以上、強硬に出られては勝ち目がないと判断したみたいだ。
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_07.png"]
[voice storage="data1/ボイス/v_yat0127.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……小倉さん、任せられますか？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_07.png"]
[voice storage="data11/ボイス/v_asa0613.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。応急処置には心得があります」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_yat0128.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「わかりました。ただし一つだけ、どうあっても従っていただかなくてはならないことがあります。明日は必ず病院で検査を受けてください。ご了承いただけますか？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_07.png"]
[voice storage="data1/ボイス/v_min0490.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はい。山吹先生から直々に許可をもらったし、明日の午前中は病院へ行きます。授業の内容は、個人指導で優しく教えてください」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_00.png"]
[voice storage="data1/ボイス/v_yat0129.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「いえ、今回の件のお説教と並行で補習を行います」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_07.png"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_09.png"]
[voice storage="data1/ボイス/v_min0491.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あわわわわわ」
[p]
湊は脅える振りをしていたけど、八千代さんが冗談を口にしてくれて安心したみたいだ。最後は二人とも微笑みあっていた。
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_04.png"]
[voice storage="data1/ボイス/v_yat0130.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「それでは自室へ戻ります。小倉さん、後のことは頼みましたよ。私は１時まで起きているようにしますから、何かあれば連絡をしてください」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_07.png"]
[layopt layer=5 page=fore visible=false]
一難は去った……八千代さんに大きな迷惑を掛けてしまったけど、性別を隠しとおすことはできた。湊の優しさには感謝するしかない。体が回復したら、部屋でお礼を……。
[p]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_01.png"]
[position layer=4 page=fore left=640 top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_01.png"]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_01.png"]
[voice storage="data1/ボイス/v_min0492.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「で、朝日。ううん、ゆうちょって言った方がいい？　これから私の部屋で色々話そっか。聞きたいことが山程あるし」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
[voice storage="data11/ボイス/v_asa0614.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
案外、優しくはないのかもしれなかった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg09c.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_02.png"]
[stopbgm]
[voice storage="data1/ボイス/v_min0493.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「で」
[p]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_01.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
湊の肩を借りつつ、なんとか今回の件の始まりの場所である湊の部屋へ。今になっても下半身の回復度は８０％といったところだった。
[p]
[voice storage="data1/ボイス/v_min0494.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあそこへ座っ……あ、お尻打ったから柔らかい場所の方がいいよね。ベッドに座っていいよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_02.png"]
[voice storage="data1/ボイス/v_min0495.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「さてそれじゃ、これから聞きたいこといっぱいあるから。言っておくけど、私いまちょっと怒ってるかもだよ……あ、お尻痛いならクッション使っていいよ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
優しいのか優しくないのか、湊は厳しくなりきれない子だった。子どものころは、僕が転んで血を出しても「舐めとけば治るよ！」の一言で公園中引きずり回されたのに。
[p]
[voice storage="data1/ボイス/v_min0496a.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあ、まず話の前にもう一度確認。ウィッグ取って」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_01.png"]
[voice storage="data11/ボイス/v_asa0615.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data11/ボイス/v_yuu0234.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「…………」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_03"]
[voice storage="data1/ボイス/v_min0497.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やっぱり着けて。顔がゆうちょなのにメイド服着てるのはやだ」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_06.png"]
[voice storage="data11/ボイス/v_asa0616.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「顔自体は変わらないはずだよ？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_min0498.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうかもだけど、ウィッグがずれた時のインパクトが強くて、私の中で『髪長い＝朝日』『髪短い＝ゆうちょ』って強制的に切りわけられてる。今は『朝日』と話してる感じがする。ゆうちょとは別人」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_05.png"]
[voice storage="data11/ボイス/v_asa0617.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕は遊星だってば」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_min0499.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「まだ開き直んないで。こっちは気持ちの整理ができてないんだから」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
そんなこと言われても、僕は大蔵遊星だしどうしよう。
[p]
[voice storage="data1/ボイス/v_min0500.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はいじゃあ質問タイム開始ピロリロリン。まずなんでそんな格好してるの？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_01.png"]
[voice storage="data11/ボイス/v_asa0618.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ずっと憧れてたスタンレーが学校を建てたって話を聞いて、どんな苦労をしてでも入りたいと思ったんだ」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data11/ボイス/v_asa0619.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だけどフィリア女学院は女子校だから、正規の入学ができなくて。だからルナ様の付き人になって入学しようと思ったんだ」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_min0501.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあルナは知ってるんだ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_02.png"]
[voice storage="data11/ボイス/v_asa0620.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「知らない。いま知ってるのは、りそなだけ」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_min0502.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふうん。え、もしかして女の子の格好してる理由ってそれだけ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_01.png"]
[voice storage="data11/ボイス/v_asa0621.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、それだけ」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_min0503.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「すごいな。りそなも知ってるなら止めようよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_03.png"]
[voice storage="data11/ボイス/v_asa0622.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「むしろ言いだしっぺが、りそな。最初に服を貸してくれたのも、りそな」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_min0504.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「りそなの感想は？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_01.png"]
[voice storage="data11/ボイス/v_asa0623.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「気味が悪いほど違和感がないって」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_min0505.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「確かに。ていうかなんで誰も気付かないの？　学校に通ってるんだよ？　みんな気付いてて何も言わないだけなの？」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_01.png"]
[voice storage="data11/ボイス/v_asa0624.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕も不思議だけど、湊も気付かなかったんだよね？」
[p]
[faceimg file="朝日/ASA_F_5_0_02"]
[voice storage="data1/ボイス/v_min0506.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうだった。どうして私気付かないかなー……久しぶりではあるんだけど、それでもゆうちょの顔と声を忘れるなんて自分が信じらんない」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_03.png"]
[voice storage="data1/ボイス/v_min0507.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「一日二日ならともかく、言い訳ができないほど一緒にいたってのに！　一ヵ月だよ？　どれだけ長い時間ひとつ屋根の下で暮らしてるって……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
湊が何かに気付いたみたいだ。目を見開いたままの表情で固まってる。
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_07.png"]
[stopbgm]
もちろん嫌な予感はびりびり伝わってきた。だけど逃げられないのもよくわかっていた。
[p]
[voice storage="data1/ボイス/v_min0508.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……見たんか」
[p]
[playbgm storage="data1/音楽/bgm22.ogg"]
[voice storage="data11/ボイス/v_asa0625.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_min0509.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「今日……一緒に入ったよね。見たのか」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=4 page=fore visible=false]
なんの話をしているのかと思ったけど、どうやら二人で入浴したことについて話しているんだと気が付いた。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/zzz03e.png"]
返事ができない。笑顔だけは保ちつつ、曖昧に目を逸らした。冷や汗が止まらない。
[p]
[voice storage="data1/ボイス/v_min0510.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ていうか一回じゃなかったような？　瑞穂も一緒に入ったよね？　え、見た？」
[p]
[image layer=11 page=fore storage="data2/画像/ev/zzz03d.png"]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
黙って頷いた。言い訳できないと思ったからだ。
[p]
[fx kind="effect" motion="頷き"]
[voice storage="data1/ボイス/v_min0511.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「見たんか」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
[voice storage="data11/ボイス/v_asa0626.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
[voice storage="data1/ボイス/v_min0512.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「見たんかあ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_05.png"]
[voice storage="data11/ボイス/v_asa0627.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめんなさい」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_0_15.png"]
[voice storage="data1/ボイス/v_min0513.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「見たんかあああああああ！」
[p]
[font size="36:36"]
[fx kind="effect" motion="振動継続" shake="1" shake="1"]
[voice storage="data11/ボイス/v_asa0628.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本当にごめん！　目線はできるだけ逸らして、顔だけ見るようにして！　体は見てない！」
[p]
[font size="24:24"]
[faceimg file="朝日/ASA_F_5_0_10"]
[voice storage="data11/ボイス/v_asa0629.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だから一度目のあとは断るようにしたんだ。今日も声を掛けられたときは断ろうと思ったけど、湊がすごく落ちこんでたから『絶対に体は見ない』って自分に言いきかせて、もちろん守ったつもりで……」
[p]
[fx kind="effect" motion="def"]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_min0514.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「…………」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_0_07.png"]
[stopbgm]
大声で吠えそうになっていた湊が大人しくなった。僕の言ったことを信じて……くれてるのかな。引っぱたかれても文句言えないのに。
[p]
[voice storage="data1/ボイス/v_min0515.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……そっか。ほんとだ、朝日は嘘ついてない。私は一度断られたのに、それでも話を聞いてほしいって強引にお願いしたんだった。もし見る気があるなら、最初の時点で断らないね」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_06.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[voice storage="data1/ボイス/v_min0516.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日……ゆうちょは、誠実だ。それも落ちこんでる私の話を聞いてくれた、優しさも兼ねそなえてる」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_01.png"]
湊は僕を引っぱたくどころか、一つ一つの出来事をきちんと真剣に吟味してくれた。
[p]
[voice storage="data11/ボイス/v_asa0630.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「信じてくれてありがとう」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_min0517.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ぅ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_11.png"]
[voice storage="data11/ボイス/v_asa0631.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん？　なに？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_min0518.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんか今の……お礼を言う時に優しく笑う表情が、昔のゆうちょのまんまだった」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_13.png"]
[voice storage="data11/ボイス/v_asa0632.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうかな？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_min0519.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうだよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_14.png"]
思わずくすりと息が漏れた。だって嬉しい。
[p]
[voice storage="data11/ボイス/v_asa0633.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「昔の僕を覚えててくれてありがとう。自分がどんな表情で湊と話してたかなんて、言われなくちゃわからないことだから」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_min0520.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だって昔からゆうちょの笑った顔はすごく優しくて……うん、いつもそうだった。遊んだときも。子どものころに助けてくれたときも。さっきお風呂でも、私の悩みを聞いて優しく笑ってくれたし……ん？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_00.png"]
[voice storage="data1/ボイス/v_min0521.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あれ？　あの時お風呂場で、私、なんの話した？　朝日のことをゆうちょだとは思ってなかったし、けっこう自分の気持ちを赤裸々に語ってた気がするよ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_07.png"]
[voice storage="data11/ボイス/v_asa0634.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
再び冷や汗が噴きだしてきた。その代わりに血の気が引いた。好きとか想ってるとか……だって湊がどんどん話すから。
[p]
[voice storage="data1/ボイス/v_min0522.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ていうかこの一ヵ月で、私とんでもないこと話してない？　だって朝日でしょ？　一番話しやすい相手だと思ってたんだよ？　授業のこととか生活のこととか家族のこととか将来の夢とか――」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_09.png"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_07.png"]
そこまで捲したてたのちに、湊は数秒考えた。やがて「やっぱりそうだ」と言わんばかりに首を深く縦に動かす。
[p]
[voice storage="data1/ボイス/v_min0523.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょが大好きとか私言ってる」一度引いたはずの血の気の全てが顔に押しよせた。さながら嵐の前の静けさのような。着火後の導火線が短くなっていくのを見つめているような。
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_17.png"]
そしてＢＯＭ！
[p]
[fx kind="effect" motion="フラッシュ" mulcolor="$cc0000"]
[playse storage="data5/効果音/se141.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0524.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「聞いたんか？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_16.png"]
目の前の湊はたぶん真っ赤だ。でも見えてないからわからない。僕は顔を伏せて、必死に湊の目を見ないようにしていたから。一緒にお風呂へ入ったと気付いた時よりも、湊の声には凄みがあった。人間は肌を見られるよりも、心の中を覗かれる方が恥ずかしいと思うようにできているみたいだ。
[p]
[voice storage="data1/ボイス/v_min0525.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「聞いたんか」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_18.png"]
さっきは素直に認めた僕も、今度は無駄な抵抗をしてしまった。俯いた顔を横に振る。
[p]
[fx kind="effect" motion="横衝撃" mulcolor="$FFFFFF" shake="1" shake="1"]
[voice storage="data1/ボイス/v_min0526.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「聞いたんかあ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_15.png"]
[voice storage="data11/ボイス/v_asa0635.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……っ」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_0_15.png"]
[voice storage="data1/ボイス/v_min0527.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「聞いたんかあああああ！」
[p]
[voice storage="data11/ボイス/v_asa0636.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……～～～～っ！」
[p]
[fx kind="effect" motion="振動継続" value1="20" value2="0" value3="30" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_15"]
僕は何度も首を左右に振った。今まで恋愛相談に乗って、しかも散々それに答えてきたんだから、聞いてないわけがない。それでも僕は否定した。湊のために。
[p]
[fx kind="effect" motion="def"]
[cm]
[playse storage="data5/効果音/se135.ogg" channel="2"]
でもそれは無駄だった。湊は顔を両手で覆い、腰を９０度曲げて仰けぞった。
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_0_15.png"]
[fx kind="effect" motion="振動継続" shake="1" shake="1"]
[playse storage="data5/効果音/se019.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0528.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「もがあああァ――っ！」
[p]
[font size="36:36"]
[layopt layer=4 page=fore visible=false]
[font size="24:24"]
[playse storage="data5/効果音/se019.ogg" channel="1"]
夜中だから大人しめではあるものの、床へ倒れた湊は、ごろぐるごろりと転げまわった。足は常にバタバタさせてた。何度か頭をベッドにぶつけた。
[p]
[playse storage="data5/効果音/se026.ogg" channel="2" loop="2"]
[voice storage="data1/ボイス/v_min0529.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あああああ恥ずかしひいいいいい！」
[p]
[font size="29:29"]
[fx kind="effect" motion="def"]
[faceimg file="柳ヶ瀬湊/MIN_F_5_2_15"]
とうとう海老のように体を丸めたと思ったら、すぐにブリッジするの？と聞きたくなるほど仰けぞった。しばらく海老とブリッジが続いて、まるで丘に打ちあげられた魚のようにのたうち回った。
[p]
[font size="24:24"]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se068.ogg" channel="1" loop="2"]
止めてあげたいけど、今の僕が何か言葉をかけたとしても逆効果になると思う。自然治癒するのを待つしかない。
[p]
[voice storage="data1/ボイス/v_min0530.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「恥ずかしい……恥ずかしいよぉ……ああもぉやだ、無理……こんなの恥ずかしくて死ぬ……死んじゃう。ゆうちょの顔が見られない」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_2_19"]
[stopse channel="2"]
[stopse channel="1"]
疲れたのか、とうとう動くことすらやめてぐったりしてる。ぐすんぐすんと鼻をすする音が何度も聞こえた。
[p]
[voice storage="data1/ボイス/v_min0531.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「…………」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_2_16"]
最後には、湊がとうとう、ぴくりともしなくなった。どうすればいいのかな……。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0532.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ゆうちょ」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_2_16"]
[voice storage="data11/ボイス/v_asa0637.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん？　なに？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_min0533.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんかゆって。いま私から、なに話していいかわかんない」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_2_19"]
[voice storage="data11/ボイス/v_asa0638.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うーん、そうだなあ。とりあえず黙っててごめん」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0534.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「謝らなくてもいいよ。私も怒ってるわけじゃなくて、驚いてるだけだから。できればゆうちょから話してほしかったけど」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_2_13"]
[voice storage="data11/ボイス/v_asa0639.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、そうだね。自分から打ち明けなくてごめん」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_min0535.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほんとだよ。頭の中まっ白になっちゃって何も思いつかない。せめて事前準備させてよ」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_0_15"]
[voice storage="data1/ボイス/v_min0536.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「色んなショックがいっぺんに襲ってきて、もうわけわかんない。再会した一番最初の言葉を数年間考えてたのも無駄になったし、ゆうちょに気付かなかった自分にもショックだし」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_1_15"]
[voice storage="data1/ボイス/v_min0537.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それと何より、自分でも女の子らしくなろうと努力してたのに、そんな私よりゆうちょがかわいくなってたことがショックだあ……」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_0_16"]
[voice storage="data11/ボイス/v_asa0640.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことないよ。元気だった子どもの頃しか知らないから、本人だって気付いた時はすごく驚いた。努力したって言うなら、今の湊は充分にかわいいよ」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_min0538.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「っ！」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_2_17"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_16.png"]
横になっていた湊の体が大きく震えた。と思ったら、痙攣し始めてる。
[p]
[voice storage="data1/ボイス/v_min0539.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……もぅ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_2_18.png"]
やがてゆっくり起きあがった湊は、膝をじりじりと進めながらおもむろに近付いてきた。
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_2_18.png"]
ていうか距離が近い……？
[p]
[voice storage="data1/ボイス/v_min0540.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いま……自分がなんて言ったかわかってる？　私はその言葉をゆうちょの口から聞くために、ずっと努力してきたんだって言ったはずだよ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_2_16.png"]
[voice storage="data11/ボイス/v_asa0641.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「『その言葉』って……あ、ああ！」
[p]
[faceimg file="朝日/ASA_F_5_0_15"]
そうだ。言われてた。湊は僕に「かわいい」と認めてもらいたいって、ずっと言ってた。その為に女の子らしく努めてきたことも聞いた。
[p]
[voice storage="data1/ボイス/v_min0541.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「考えようよ。そんなこと言われたら、私がどんな気持ちになるか。いまどんな気持ちになってるかだよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_0_15.png"]
[voice storage="data11/ボイス/v_asa0642.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うーん……でも今のは意識してない分、本音を言えたと思うんだ」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_min0542.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わかってるよ。だから嬉しい。本当に嬉しい。ずっと待ってた言葉に会えた。やっと一歩目を前に踏みだせる気がする」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_2_15.png"]
それは、僕を振りむかせるために前へ進むってことなのかな。すごく嬉しいし、戸惑ってもいる。でもごめん、これはきっと恋愛の気持ちじゃなくて心愛の情だ。
[p]
[voice storage="data1/ボイス/v_min0543.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でも」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_2_03.png"]
[voice storage="data11/ボイス/v_asa0643.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_min0544.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「一歩目を踏みだしただけに、いま自分がショックと舞いあがってる気持ちがごっちゃになってる。全てを話しちゃったことについて頭がパンクしそうで、落ちつく時間が欲しい」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_2_06.png"]
[voice storage="data1/ボイス/v_min0545.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「とりあえず、ゆうちょが女の子の振りをすることについては今後も黙ってる」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_2_01.png"]
[voice storage="data11/ボイス/v_asa0644.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本当！？　ありがとう湊！」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
湊の優しさに縋って、今の生活を続けたいと願ってた。黙っていてくれるなら、本当に助かる。
[p]
[voice storage="data1/ボイス/v_min0546.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だけどさっき言った通り、一ヵ月で色んなこと話しすぎて、どうやってゆうちょと接していいかわかんない」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_2_16.png"]
[voice storage="data11/ボイス/v_asa0645.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　ご、ごめん……って、謝れば済むことなのかな」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
[voice storage="data1/ボイス/v_min0547.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「済まない。今だってゆうちょの顔が見られないんだよ？　もーほんと、自分の気持ちの在り処だって、いまどこにあるのかわかんないよ。私の気持ちは、全部本人に種明かししちゃってるんだから」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_2_15.png"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_0_15.png"]
[voice storage="data1/ボイス/v_min0548.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どうしてこんなことになっちゃったんだよもぉ！　もぉ！　もぉ！」
[p]
本当にごめんね湊。デリカシーに欠けるとは思ったけど、為す術がなかったんだ。
[p]
[voice storage="data1/ボイス/v_min0549.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「てわけで今から一晩かけて気持ちを落ちつけることにした。やるせなさを抱えた今の感情だと、空を飛んだり屋根を跳ねたり、木に登ったりしそうなんだよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_1_05.png"]
[voice storage="data11/ボイス/v_asa0646.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「木登りだけはもうやめて」
[p]
[faceimg file="朝日/ASA_F_5_0_10"]
[voice storage="data1/ボイス/v_min0550.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「しないけど」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_1_03.png"]
[voice storage="data11/ボイス/v_asa0647.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「したよね」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_min0551.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「もうしないけど、とにかく頭の中が沸騰して落ちつかないの！　見ててわかるよね？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_0_05.png"]
確かに僕も男だとバレた時の動揺を未だに引きずってる。
[p]
[voice storage="data1/ボイス/v_min0552.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「とにかく今の私は『なんで私の気持ち打ち明けさせてから正体明かすんだばかものー』と『恥ずかしくて顔見られないよこのやろー』という気持ちでいっぱいなわけだ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_2_15.png"]
[voice storage="data1/ボイス/v_min0553.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょと再会できて嬉しいけど、接し方はまだ考えさせて。だって今後も、ひとつ屋根の下で生活することになるんだよ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_2_06.png"]
[voice storage="data1/ボイス/v_min0554.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どうしてもゆうちょの顔が見られない場合は、バレる危険性を考えて、私が別の家に住んだ方がいいのかもしれないし」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_2_03.png"]
湊は本当に優しい。本来は迷惑を掛けたこちらが出ていくべきだけど、今の僕の立場ではそれができない。湊は正式な生徒だけど、僕はルナ様の付き人だから、この屋敷を出ることは退学を意味する。どんなに今が楽しくても、湊の気持ちを考えれば僕たちが別々の家に住むのは自然な流れだ。それを自分から言いだしてくれるこの幼なじみはとても優しい。
[p]
[voice storage="data1/ボイス/v_min0555.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そんなわけで、今も普通に話してるだけでドキドキして、私の心拍数と血圧がやばいんだ。そろそろゆうちょには部屋へ戻ってもらおうと思う」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_0_06.png"]
[voice storage="data11/ボイス/v_asa0648.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうした方が良さそうだね」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_0_06.png"]
[voice storage="data1/ボイス/v_min0556.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、でも！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_0_07.png"]
部屋を出ようと立ちあがったら、湊が思いだしたように僕のスカートの裾を摘んできた。
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[voice storage="data1/ボイス/v_min0557.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私は、ゆうちょと再会できて本当に嬉しいんだよ。それだけは誤解しないで」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_1_15.png"]
あ。今まで慌てたり冷や冷やしたりで忘れかけてたけど、そういえば今の湊はとても女の子らしいんだった。こうして裾を小さく摘まんで、頬を赤らめてる彼女を見ていると、純粋にかわいいなと思う。
[p]
[voice storage="data11/ボイス/v_asa0649.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。僕も再会できて嬉しい。だから湊の気持ちもわかってるつもりだよ」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_min0558.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ありがとう、ゆうちょ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_1_14.png"]
もしかしたら、気持ちを共有できた今の瞬間が、大蔵遊星としての僕と、大きくなった柳ヶ瀬湊の再会なのかもしれない。僕たちは微笑みあい、お互いの成長を喜びあって――
[p]
[voice storage="data1/ボイス/v_min0559.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ。でもね、黙ってたことは怒ってなくても、裸見られたりしたことは気にしてるから。それは忘れないでね」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_1_08.png"]
[voice storage="data11/ボイス/v_asa0650.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめんなさい」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
お互いに成長したことは、そんな側面も孕んでいた。
[p]
[voice storage="data1/ボイス/v_min0560.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それと明日から、私の洗濯物は七愛に洗ってもらうことにするね。今まで下着を見られてたと思うだけで超恥ずかしい」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_1_13.png"]
[voice storage="data11/ボイス/v_asa0651.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。超ごめんなさい」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
僕は全てにおいて無罪放免というわけじゃないみたいだ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=4 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[stopbgm]
そんなわけで、今朝の段階では僕とどう接していいか決まらず、湊はむっつりしていた。んだと思う。
[p]
[playbgm storage="data1/音楽/bgm00.ogg"]
僕だって湊との昔のことを思いだしたり、彼女の気持ちに応えなくちゃいけなかったりで、複雑な気持ちが渦巻いてる。楽しみだったり不安だったりごちゃまぜだ。とは言っても同じ屋敷に住んでいれば何度も顔を合わせるわけで、これから学校もあるのにこちらが不安そうな顔をしてるわけにもいかず、僕はなんとか普段通りに接することができたつもりだ。湊の方針に関わらず、自分のすべきことは「普通でいること」。そう決めていた。だから今日も一日頑張るぞっと。桜小路家のメイドから、フィリア女学院の生徒へ。制服を片手に、鏡の前で自分の意思を再度固めた。でもこれだけ気合いを入れても、女性ものの下着をつけている自分の姿は、情けないかもしれない……というよりも、この姿に抵抗がなくなったら駄目だ。
[p]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0561.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆぅ……朝日、ちょっといい？　登校前に悪いんだけど、少しだけ話す時間が欲しいんだ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_04.png"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[voice storage="data1/ボイス/v_min0562.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「きゃああああああ！」
[p]
[font size="36:36"]
[playbgm storage="data1/音楽/bgm21.ogg"]
[voice storage="data11/ボイス/v_asa0652.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ぎゃああああああ！」
[p]
[cm]
[font size="24:24"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_09.png"]
[playse storage="data5/効果音/se112.ogg" channel="2"]
[position layer=4 page=fore left=540 top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_09.png"]
[position layer=4 page=fore left=1600 top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_09.png" opacity=$00]
一度開いたドアがもの凄い勢いで閉じられた。さすが元・女ガキ大将、今もドアを閉じるだけで、軽く部屋を揺らす程度の力はあるみたいだ。
[p]
[fx kind="effect" motion="サイン振動" shake="1" shake="1"]
[playse storage="data5/効果音/se235a.ogg" channel="1"]
不幸中の幸いだったのは、正面からじゃなかったこと……大して変わらないと言われればそれまでだけど、湊に女ものの下着姿を正面から見られるのは嫌だった。
[p]
[layopt layer=4 page=fore visible=false]
[stopbgm]
[playse storage="data5/効果音/se207.ogg" channel="2"]
[voice storage="data1/ボイス/v_min0563.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だっ、だだだ、誰が開けるかわからないんだから、鍵はきちんと閉めなよ」
[p]
[position layer=4 page=fore left=640 top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_09.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
[voice storage="data11/ボイス/v_asa0653.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごごっ、ごめん。いつも必ずノックがあるから、つい油断してた」
[p]
[faceimg file="朝日/ASA_F_0_0_10"]
[voice storage="data1/ボイス/v_min0564.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、そっか。部屋を訪ねるときに、ノックしないでドアを開けるのは私くらいだ。こういう時に育ちの差が出るね、やっぱり」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[stopse channel="2"]
[stopse channel="1"]
軽い自虐を交えつつ、湊の声は笑っていた。どうやら怒ってはないみたいだ。
[p]
[voice storage="data1/ボイス/v_min0565.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「時間もないから手早く話すね。さっきの朝食の時はごめん！　まだどうするか考えてる途中だったから」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_00.png"]
[voice storage="data1/ボイス/v_min0566.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でも私がいくら悩んでも日々の生活は待ってくれないし。ただでさえ勉強が遅れてるのに、これ以上もやもやしてたら、いつか授業に追いつけなくなっちゃうよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data1/ボイス/v_min0567.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「てなわけでこれからどうするか決めてきた！」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0654.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[faceimg file="朝日/ASA_F_0_0_16"]
随分と決断を急いだものだ。もちろん、真面目に考えてのことだろうけど。
[p]
[voice storage="data1/ボイス/v_min0568.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「本題を話す前に一つ聞いておくけど、女の子の振りをしてたことは、ゆうちょの責任だよね？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0655.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。全て僕の責任だよ」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_min0569.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあ私と共同生活を送るために、ゆうちょからも譲歩してもらっていい？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_01.png"]
[voice storage="data11/ボイス/v_asa0656.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……うん」
[p]
[faceimg file="朝日/ASA_F_0_0_03"]
湊はこの屋敷を出るという選択肢を消した。今までルナ様や他のみんなと仲良くやってきた一ヵ月を思いだすと、そうであって欲しいと思う。
[p]
[voice storage="data11/ボイス/v_asa0657.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もちろん。自分がここに居させてもらえるなら、僕にできることは何だってするつもりだよ」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
「無理して湊と付きあう」なんて、誰かを傷付けるような内容じゃなければ。
[p]
[voice storage="data1/ボイス/v_min0570.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃ、じゃあ……こうしよう！　今まで私と朝日がしてきた会話をゆうちょは何も知らない！」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0658.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_0_0_16"]
[voice storage="data1/ボイス/v_min0571.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「昨日も言ったけど、ゆうちょと朝日は別人！　で、私の知ってる朝日は友達思いな子で、勝手に私の恋心を他人に話したりしない。もちろん本人に……ゆうちょにバラしたりする子じゃない」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
昨日からずっとその言葉を避けてたけど、僕の正体を知ってから、湊が初めて僕のことを好きだと言った。
[p]
[voice storage="data1/ボイス/v_min0572.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だからゆうちょとして私に接する時は、今まで朝日と話した会話の内容を全て知らないことにして。私もゆうちょは自分の気持ちを知らないものとして接するから」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min0573.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私、ゆうちょが今すぐ自分のことを好きになってくれるなんて思ってない。再会したら、自分から声掛けて、遊びに誘って、いっぱい努力しようと思ってた」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_01.png"]
[voice storage="data1/ボイス/v_min0574.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だからその時間もないままフラれちゃうのはヤだよ。まだ何もしてない。もっとゆうちょから好きになってもらえるために頑張れる時間が欲しい」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_05.png"]
[voice storage="data11/ボイス/v_asa0659.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……その、とても覚悟のいることだと思うけど」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
湊が、僕のことを本当に好きでいてくれてることはわかってるつもりだ。つまり湊は、自分の恋の気持ちが知られているとわかった上で、気持ちを抑えながら僕と接しなくちゃいけない。恋愛の経験はなくても、それがどれだけ湊を悩ませるかは容易に想像できる。
[p]
[voice storage="data1/ボイス/v_min0575.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「平気。頑張りたい」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_0_0_10"]
それでも湊の声は気丈だった。
[p]
[voice storage="data1/ボイス/v_min0576.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私、一晩たっても、やっぱりゆうちょのことが好きなんだ。だからまだ諦めたくない。きちんと今の自分を見てもらえる時間が欲しい」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_0_0_15"]
ドア越しでも湊の体温が伝わってくるほど熱烈な告白だった。だけど僕はまだ、この学校に入って自分の居場所すら見つけてない。せっかく実力の確かな人たちに囲まれて、自分が確実に成長できる勉強の場を失いたくない。だから、全てをなかったこと……いや、なかったことにはできない。知らなかったことにしていいのなら、湊の覚悟に甘えたい。
[p]
[voice storage="data1/ボイス/v_min0577.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どうかな。ゆうちょがいいって言ってくれるなら、暴走したりしないようにするよ。だからお願い」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_03.png"]
[voice storage="data11/ボイス/v_asa0660.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いいも悪いもないよ。本当なら気持ち悪いと思われて、全てを表沙汰にされても何も言えないのに、そこまで一緒に過ごすための方法を考えてくれるなんて。ありがとう、湊」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_min0578.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、そっか。こっちこそありがとう。あ、もう隠し事ないよね？　あるならいま全部話してよ？　ここまできて隠し事されたら、次は私だって怒っちゃうかもしれないよ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_04.png"]
[voice storage="data11/ボイス/v_asa0661.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もう何もないよ。気付いたことがあれば全部話す」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data1/ボイス/v_min0579.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん……わかった」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_00.png"]
こん、と僕たちを隔てるドアが鳴った。僕も同じ程度の力でノックを返した。
[p]
[voice storage="data1/ボイス/v_min0580.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それと、女の子の振りをするのに、これからは私も協力するから。できることがあれば何でも言ってね」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0662.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。もうなんてお礼を言えばいいのかわからないけど。すごく頼もしい」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
性別がバレてピンチになるどころか、力強い味方が出来た。見つかったのが湊で本当に良かった。
[p]
[voice storage="data1/ボイス/v_min0581.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ただ、協力するとは言っても、できれば下着姿は見たくなかったなあ……てか、下着まで女物なんだね……」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa0663.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめんなさい……」
[p]
[faceimg file="朝日/ASA_F_0_0_12"]
[voice storage="data1/ボイス/v_min0582.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「後ろから見たら不覚にもドキッとしちゃったぜ……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_09.png"]
[voice storage="data11/ボイス/v_asa0664.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本当にごめんなさい……」
[p]
[faceimg file="朝日/ASA_F_0_0_13"]
それを見て気持ちが萎えなかった湊はすごいと思う。僕には無理だ。
[p]
[voice storage="data1/ボイス/v_min0583.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、じゃあ思ったより長話になっちゃったし、そろそろ行くね。私、一時間目は病院いかなくちゃいけないし……」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0665.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん？」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_min0584.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えと、そだ。全部知らなかったことにするの、一分だけ延ばしてもらってもいい？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0666.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「一分？　うん、いいけど？」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
たったそれだけを延ばしてどうなるんだろう。でも拒否する理由なんてない。
[p]
[voice storage="data1/ボイス/v_min0585.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ありがと。せっかく全部知らなかったことにできるなら、いまの気持ちを言っておきたい」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_00.png"]
ドア越しにも、すうっと息を吸いこむ音が聞こえた。
[p]
[stopbgm]
湊は大切なことを口にするみたいだ。ここまで真剣に付きあってくれた彼女の気持ちに応えるには、一文字たりとも聞きのがしてはいけない。意識を耳に集中して湊の声を待つ。
[p]
[voice storage="data1/ボイス/v_min0586.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「大蔵遊星君、好きです」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_01.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data1/ボイス/v_min0587.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あなたが初恋の人でした。自分の気持ちに気付いてから、ずっと、ずっと一筋に好きでした」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_04.png"]
[voice storage="data1/ボイス/v_min0588.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あなたにかわいいと思われたくて、今まで女の子らしくなれる努力をしてきました。いつだって遊星君にとって、一番かわいい女の子でいたいです」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_14.png"]
[voice storage="data1/ボイス/v_min0589.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「この日が来るのを夢見ていました。あなたのことが好きです」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_10.png"]
たった一分で思い出から消えることになる、ドア越しの湊の告白だった。いま言いたいことをどこまでもまっすぐにぶつけられた。その告白に僕はいま応えることができない。自分の胸を物理的に締めつけることで申し訳ない気持ちを抑えた。
[p]
[voice storage="data1/ボイス/v_min0590.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ぷはっ！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_17.png"]
そして一分は過ぎ、次に聞こえてきたのは大きな吐息だった。
[p]
[voice storage="data1/ボイス/v_min0591.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ききっ、緊張したあ……たは、たはははっ……膝がくがく言ってる。たはは、これ笑っちゃうね。てか絶対敬語でなんて言わないと思ってたのに、やっちゃったよ。参ったね、たはははははは」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_13.png"]
[voice storage="data1/ボイス/v_min0592.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ま、まだ付きあってくださいとは言ってないよ。それは本番まで待つから。うん」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_11.png"]
返事ができない。何も言えない。こんなときに情けない。せめて一言は伝えなくちゃ。
[p]
[voice storage="data1/ボイス/v_min0593.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「さ、さーて！　朝日相手に告白の練習しちったい！　でもこれ全部知らなかったことにしてね！　なんて、どんだけ勝手なこと言ってんだって話だけど。たは、たははは！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_14.png"]
[voice storage="data11/ボイス/v_asa0667.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えと」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_min0594.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あの、いいです！　あっしこれから病院行きますんで！　そんじゃお時間いただいてありがとやした！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_15.png"]
[voice storage="data11/ボイス/v_asa0668.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊、待って！　僕からも最後に一言だけ」
[p]
[faceimg file="朝日/ASA_F_0_0_10"]
[voice storage="data1/ボイス/v_min0595.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「な、なに？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_15.png"]
[playse storage="data5/効果音/se315.ogg" channel="1"]
ごつんとドアの鳴る音がした。耳を密着させようとして、勢いがつきすぎてしまったみたいだ。
[p]
[voice storage="data11/ボイス/v_asa0669.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕もずっと言ってなかったことがあって。湊と生地屋で再会したあの日の第一印象」
[p]
[faceimg file="朝日/ASA_F_0_0_03"]
[voice storage="data1/ボイス/v_min0596.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「う、うん？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_11.png"]
[voice storage="data11/ボイス/v_asa0670.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「すごく女の子らしくて、かわいい子だなと思った！」
[p]
[faceimg file="朝日/ASA_F_0_0_10"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0597.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふあっ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_17.png"]
[voice storage="data11/ボイス/v_asa0671.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの日、思ったことだから。嘘じゃない。きちんと伝えたくて」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
もう一度ごつっとドアの鳴る音がした。音の位置と強さからして、額を打ちつけたみたいだ。
[p]
[playse storage="data5/効果音/se315.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0598.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うっ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_11.png"]
[voice storage="data1/ボイス/v_min0599.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うれしい……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_16.png"]
ドアがカタカタと震えてる。湊の体の震えが伝わってくるようだった。
[p]
[stopse channel="1"]
だけどいつまでもこうしてはいられない。僕たちには毎日の生活があるんだ。
[p]
[voice storage="data1/ボイス/v_min0600.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃっ、じゃあ……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_13.png"]
[voice storage="data1/ボイス/v_min0601.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、あァアぁありがトした。それじゃわたシ、こんどコそいてキマス」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_13.png"]
[voice storage="data11/ボイス/v_asa0672.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。また学校で」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data1/ボイス/v_min0602.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あい」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_19.png"]
ユルシュール様より下手な日本語を最後に、湊の気配はドアの前から離れていった。
[p]
[voice storage="data1/ボイス/v_min0603.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うおっしゃあああああああぃやったあああああああああ！」
[p]
[font size="12:12"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_15.png"]
それからしばらくして、だいぶ離れた位置から湊の雄叫びが聞こえてきた。でもごめんね、その叫び方は女の子らしくないと思うんだ。
[p]
[font size="24:24"]
[cm]
[stopbgm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C04_04B0.ks" target="*MAIN"]
