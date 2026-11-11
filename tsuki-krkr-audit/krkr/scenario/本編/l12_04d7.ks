; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='Q.copy(Q, "sys", "\\n2,0,"主従契約完了の証"")']
[eval exp='Q.copy(Q, "sys", "\\n2,1,"１２月下旬"")']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/L12_05A.ks" target="*MAIN"]
[endif]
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
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore left=640 top=360]
[image layer=12 page=fore storage="data2/画像/ev/lun19d.png" opacity=$FF]
[layopt layer=13 page=fore visible=false]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" show="true" x="0" y="0" z="0" ax="0" ay="0" az="0" scalex="100" scaley="100" scalez="100" rotx="0" roty="0" rotz="0" pri="-10" addpri="0" align="left:top" time="0" move="linear" movepow="100" alpha="$FF" mulcolor="$FFFFFF" addcolor="$000000" blend="pass" texfilter="pass" speed="100" imgfilter="none" voltype="se" vol="100" dchannel="0" shake="1" shake="1"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[playbgm storage="data1/音楽/bgm42.ogg" vol="100" loop="true" time="800" pan="50" voltype="bgm"]
[stopse channel="2"]
[endif]
[eval exp="0"]
[qlie tag="savefilter" arg="1"]
自分が辛くてもたった一度きりのことだし、あんなに目を輝かせてくれていたルナ様の楽しみを優先してあげたい……！
[p]
[facehide]
[voice storage="data11/ボイス/v_asa3482.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ル……ルナ様っ！」僕は意を決して声を発した。
[p]
[voice storage="data1/ボイス/v_lun6351.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「どうした？　このまま気持ちよくしてあげるつもりだ」
[p]
[voice storage="data11/ボイス/v_asa3483.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「そ、それは嬉しいのですが、せっかくルナ様が楽しみにしていた……その」
[p]
[voice storage="data1/ボイス/v_lun6352.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん？」
[p]
[voice storage="data11/ボイス/v_asa3484.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「このまま達したら、もう体力残ってません……初体験、できません」
[p]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「…………」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19c.png"]
[cm]
ぴたりとルナ様の手の動きが止まった。僕の後ろの部分よりずるりと指を抜きだす。
[p]
[voice storage="data1/ボイス/v_lun6353.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君、嫌だったんじゃなかったのか」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19d.png"]
[voice storage="data11/ボイス/v_asa3485.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい？」
[p]
[voice storage="data1/ボイス/v_lun6354.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「嫌だったんじゃないのか。黙っていれば、このまま流すこともできたのに」
[p]
[voice storage="data11/ボイス/v_asa3486.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい……正直、怖いですし、痛いのも嫌です。他のひとなら耐えられません」
[p]
[voice storage="data11/ボイス/v_asa3487.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ですがルナ様なら……ルナ様のことは心からお慕いしているので、私を独占したいというのなら、全てを捧げても構いません」
[p]
[voice storage="data11/ボイス/v_asa3488.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「恥ずかしいですが、きっと初めての体験をする女性はこんな気持ちなのでしょう。もちろんルナ様もそうだったと思います」
[p]
[voice storage="data11/ボイス/v_asa3489.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「それなら私にも自分にできることを全部させてください……」
[p]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「…………」ルナ様は無言で僕の下半身を抱きしめた。熱い息が伝わってきた。
[p]
[voice storage="data1/ボイス/v_lun6355.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君は本当に私のことが好きだなー……」
[p]
[voice storage="data11/ボイス/v_asa3490.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい。普通なら逃げだしそうなことでも耐えられます」
[p]
[voice storage="data1/ボイス/v_lun6356.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ありがとう、嬉しい。君の告白を無駄にしないために、今から君の全てを奪う」ルナ様はごそごそと紙袋を用意し、僕に指示をして仰向けに寝っ転がらせた。
[p]
[cm]
[layopt layer=12 page=fore visible=false]
天井を見ながら思う。染みってどこにあるのかな。
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun20a.png"]
[voice storage="data1/ボイス/v_lun6357.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「では始める」ルナ様は手術でも始めるような口調だった。こんな格好をさせられて、今すぐ死にたい。好きなひとの前で、これ以上ないほどの屈辱的な体勢だ。でもルナ様のものになると自分に言い聞かせると、不思議なくらい気持ちが落ちついた。手には何かとんでもないものを持っている。あれが僕の体内へ入るんだろう。
[p]
[voice storage="data11/ボイス/v_asa3491.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ただひとつだけ疑問なのですが、それはどこで手に入れたのでしょう？」
[p]
[voice storage="data1/ボイス/v_lun6358.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「どこって……専門店で。ヅラと帽子とサングラスを装備して私が買ってきた」
[p]
[voice storage="data11/ボイス/v_asa3492.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様が！？」
[p]
[font size="36:36"]
[fx kind="effect" motion="振動" value1="50" value2="50" shake="1" shake="1"]
[playse storage="data5/効果音/se810.ogg" channel="1"]
[cm]
僕はこんな体勢なのに首を何度も横に振った。それはいけませんという意思を何度もルナ様に見せた。
[p]
[font size="24:24"]
[playse storage="data5/効果音/se221.ogg" channel="2"]
[voice storage="data11/ボイス/v_asa3493.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「いけません……桜小路ルナ様ともあろうお方が、そのような店に……」
[p]
[voice storage="data1/ボイス/v_lun6359.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君はそればっかりだな。まあ私を神聖視するのはいい。気分は悪くない。だが君との初体験にこれは必要だ」
[p]
[voice storage="data1/ボイス/v_lun6360.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「通販で買ったら八千代にバレるだろう。それと君を苦しませないための知識も必要だったんだ」
[p]
[voice storage="data11/ボイス/v_asa3494.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「それなら私に言いつけていただければ、自分で買ってきましたのに」
[p]
[stopse channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_lun6361.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「いや……それは気の毒だろう。囚人の穴掘りどころか、死刑囚に自分が一番痛い思いをすると思われる処刑道具を作れと命じるようなものじゃないか」
[p]
[voice storage="data1/ボイス/v_lun6362.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ただひとつ申し訳ないのは、これは君が女性だと思っていたときに買ったものだ」
[p]
[voice storage="data1/ボイス/v_lun6363.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「だから大きい。前用と後ろ用はきちんと別に売っているらしい。後ろはまた別の機会にと思っていたから買っていない。少々キツいかもしれないが許して欲しい」
[p]
[voice storage="data11/ボイス/v_asa3495.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい……ルナ様の為なら」
[p]
[voice storage="data1/ボイス/v_lun6364.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「それと無茶を言うが、できれば最初はかわいい声をあげて欲しい。あまりに痛々しいと、さすがに続けられなくなる」ルナ様は僕の後ろの穴へとろりとした液体を垂らした。ローションだ。
[p]
[voice storage="data11/ボイス/v_asa3496.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あ……」
[p]
[voice storage="data1/ボイス/v_lun6365.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「やはり怖いか？」
[p]
[voice storage="data11/ボイス/v_asa3497.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「恐怖は伴うものだと覚悟していました。あとはその……ルナ様の優しさをいただければ、何事にも耐えられます」
[p]
[voice storage="data1/ボイス/v_lun6366.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「愛している。この先いかなる未来があろうとも、今この胸にある気持ちだけは本物だ」ルナ様の指が僕の体内へ刺さり、優しく左右に動き、その入り口を拡げた。
[p]
[voice storage="data11/ボイス/v_asa3498.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あの、ルナ様。ショーの前日、私を部屋まで迎えに来てくれたこと。私にとって、あの光景が恋人としての一番の思い出です」
[p]
[voice storage="data1/ボイス/v_lun6367.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私は君とのファーストキスだ。涙をこらえるのに必死だったな」ルナ様は手の中のものにキスをして、たっぷりと舌を這わせ、自らの唾液を付着させた。自分の体の一部だ、という意思表示だろう。
[p]
[voice storage="data11/ボイス/v_asa3499.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「もちろんショーで優勝したときは別です。ただ二人だけの思い出となると別に、あの」
[p]
[voice storage="data1/ボイス/v_lun6368.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日」ルナ様が僕の入り口にぴたりと先端をくっつけた。
[p]
[voice storage="data1/ボイス/v_lun6369.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「もう一度言う。愛している」僕の恋人である主人はとても優しく笑った。優しく、とても怪しく淫靡な微笑みだった。
[p]
[voice storage="data11/ボイス/v_asa3500.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「わ、私もルナ様のことがっ――」
[p]
[fx kind="effect" motion="フラッシュ点滅"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun20b.png"]
[voice storage="data11/ボイス/v_asa3501.ogg"]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「――～～～ああああぁぁぁっっ！」意地でも痛みの伴う悲鳴はあげなかった。ルナ様は「かわいい声がいい」と言ったからだ。
[p]
[voice storage="data11/ボイス/v_asa3502.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ……ふあっ……ああぁ……ルナ様……」
[p]
[voice storage="data1/ボイス/v_lun6370.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「思った以上にすんなり入った。おめでとう、これで先端だ」ルナ様はそれの底辺に手のひらを当てて、ぐいと押しこんだ。事前の準備が良かったのか、あれだけ大きいと思っていたものが、僕が想像していたよりすんなり入った。
[p]
[voice storage="data1/ボイス/v_lun6371.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あと朝日かわいい。それじゃ、もう少し我慢して欲しい」ぐいぐいと押しこんでくるルナ様。痛いとは思うけど、耐えられないほどじゃない。むしろ初体験のときに血が出たルナ様に比べれば……楽なんじゃないだろうか。
[p]
[voice storage="data1/ボイス/v_lun6372.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はい、初体験完了」ルナ様の声になんとか顔をあげてみれば、あれだけ大きかったものがずっぽりと入ってしまっている。
[p]
[voice storage="data11/ボイス/v_asa3503.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「お、終わったんですね……嬉しいです。これで全て奪っていただけて、正真正銘ルナ様のものですね」
[p]
[voice storage="data1/ボイス/v_lun6373.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「いいのか、自らそんなことを認めて」
[p]
[voice storage="data11/ボイス/v_asa3504.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい。後悔することなど何もありません。ただ愛しいだけです」
[p]
[voice storage="data1/ボイス/v_lun6374.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「愛い奴……大丈夫か？　痛くはないか？」
[p]
[voice storage="data11/ボイス/v_asa3505.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい。圧迫感はありますが、痛みはそれほどでもありません。ルナ様との繋がりが嬉しいので」その言葉は喜んでもらえたのか、ルナ様は僕の体をそっと撫でた。
[p]
[voice storage="data1/ボイス/v_lun6375a.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ああ……なんだろう、この征服感にも支配感にも似た圧倒的な独占欲……これで朝日が身も心の完全に自分のものだと思うと、恍惚のあまり軽く昇天してしまいそうだ」
[p]
[voice storage="data1/ボイス/v_lun6376.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「くっ、いまこんなときに、むくむくと衣装のアイデアが出ては消えていくのが憎いっ……！　私の人生の中でも最大級の想像力の解放だ。だがここで終わらせるわけにはいかないから、アトリエには行けないっ……！」ルナ様は僕に差したままの状態で、むんずと大切なものを握った。完全に萎れていただけど、ルナ様に握られたことで幾分の硬さを取りもどす。
[p]
[voice storage="data11/ボイス/v_asa3506.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様、ルナ様のデザインは兄も宝だと言っていたので、もしこれはというものが浮かんだら、私はこのままにしてデザイン画を描きに行っても……」
[p]
[voice storage="data1/ボイス/v_lun6377.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「今の私には後世に残るデザインより君の方が大切だ」ごしごしとルナ様が僕の体を摩擦し始めた。
[p]
[voice storage="data11/ボイス/v_asa3507.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ、んんっ……そんな、ルナ様が、服飾のことより大切なもの……なんて……んっ！」
[p]
[voice storage="data1/ボイス/v_lun6378.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「今はな。愛が勝る。ところでかわいいな君」
[p]
[voice storage="data11/ボイス/v_asa3508.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ、あっ、ううっ……んっ、はあっ、あ、ああっ……」ここへ至るまでの責めで充分準備が出来ていたことと、ルナ様の手の動きが思った以上に僕を刺激して、すぐに体が昂ぶってきた。
[p]
[voice storage="data1/ボイス/v_lun6379.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私の為に、意識して声を出してくれたのか？　もうなんか君、私が何をすれば悦ぶか熟知してるな」声の出し方は、ルナ様の初体験のときの真似をしてるだなんて言えない……意識して出さないと声なんて出ないから。
[p]
[voice storage="data11/ボイス/v_asa3509.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は、はいっ……これからも、お側にいたいのでっ……んっ！」
[p]
[voice storage="data11/ボイス/v_asa3510.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ……ル、ルナ様のパートナーとして、型紙を引いていきたいので……んんっ！　見捨てられたくありませんっ……ふあっ……！」
[p]
[voice storage="data1/ボイス/v_lun6380.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私が君を捨てることはない。何があってもだ」
[p]
[voice storage="data11/ボイス/v_asa3511.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様は天才なので……ぁ……私より優れたパタンナーを見つけるかもしれません……でも、技術を磨いて、身体もお尽くしいたしますから……」
[p]
[voice storage="data11/ボイス/v_asa3512.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「どうか、末永く愛してくださいっ……あ！　あぁぁああっ！」ルナ様の手がいよいよ高速になってきた。もうこれ以上は我慢できない。
[p]
[voice storage="data11/ボイス/v_asa3513.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ル、ルナ様……はっ、ああっ、ふっ……」
[p]
[voice storage="data1/ボイス/v_lun6381.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん？　どうした？」
[p]
[voice storage="data11/ボイス/v_asa3514.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あ、あの、このままというのは構わないのですが……その、この角度だと……んっ！」
[p]
[voice storage="data1/ボイス/v_lun6382.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うん、顔にかかるな」
[p]
[voice storage="data11/ボイス/v_asa3515.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「…………」
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[cm]
最初からそのつもりだったんだと悟った僕は、ルナ様の手に身を委ねた。
[p]
[voice storage="data11/ボイス/v_asa3516.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ、あ、ああっ……ううぅ、うっ、はっ、はあっ……」うぅ……こんな状態なのに気持ちいい。心も身体も開発されて、ルナ様の物になっていくことを自覚してる。
[p]
[voice storage="data11/ボイス/v_asa3517.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ふあっ、あ、あああっ……！　うっ……やっ、あ、あああっ！」もういっそ……これからもルナ様から好きなように扱われたいと思うくらい……。
[p]
[voice storage="data11/ボイス/v_asa3518.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ああ、あああっ……ルナ様、あ、あああっ……もちませんっ……！」
[p]
[voice storage="data1/ボイス/v_lun6383.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「充分だ。君の愛をこれでもかと思うほど受けとった」
[p]
[stopse channel="1"]
[cm]
ルナ様は僕の身体にキスをした。そしてどういうつもりか刺さったものを抜いていく。
[p]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data11/ボイス/v_asa3519.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ、はあっ、あっ……ううっ、あっ、はああっ……もうっ……！」
[p]
[voice storage="data1/ボイス/v_lun6384.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日。本日最後の命令だ」
[p]
[voice storage="data11/ボイス/v_asa3520.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は、はいっ……」
[p]
[fx kind="effect" motion="フラッシュ点滅2"]
[cm]
止めの瞬間。ルナ様は僕の先端を握ると同時に、しっかり一度抜きかけたものを一番奥まで挿しこんだ。
[p]
[voice storage="data1/ボイス/v_lun6385.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「イけ」
[p]
[cm]
[fx kind="effect" motion="フラッシュ点滅2"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data11/ボイス/v_asa3521.ogg"]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ああああっ！　ああ、あっ！　ああああああああ――っ！」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun20c.png"]
[cm]
今日は既に一度出しているにも関わらず、僕は自分の顔に汚れたものが到達してしまうほどに噴きだした。一応、顔は背けたものの、せいぜい正面からの直撃が横からで済んだ程度のもので、自分で自分を汚した事実に変わりはなかった。
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun20d.png"]
[voice storage="data11/ボイス/v_asa3522.ogg"]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ……はあ、はっ……ルナ様……」
[p]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「…………」
[p]
[voice storage="data11/ボイス/v_asa3523.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様、苦しかったですが、ルナ様の為さることでしたから気持ちよく思いました……ルナ様？」
[p]
[voice storage="data1/ボイス/v_lun6386.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「いや……」
[p]
[voice storage="data11/ボイス/v_asa3524.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「大丈夫ですか？　何があったのですか？」
[p]
[voice storage="data1/ボイス/v_lun6387.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「大宇宙の真理を掴んだ」
[p]
[voice storage="data11/ボイス/v_asa3525.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は？」
[p]
[voice storage="data1/ボイス/v_lun6388.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「最後の瞬間の朝日の顔がかわいすぎて、私の脳裏に神々が纏うべき衣服の構想が垣間見えた」
[p]
[voice storage="data11/ボイス/v_asa3526.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「…………」
[p]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[cm]
僕のご主人様が壊れてしまった。
[p]
[voice storage="data1/ボイス/v_lun6389.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「しかしそれは閃光の如く、まさに刹那の輝きとして瞬いただけで消えてしまった。同じものを見るには、朝日の初体験を再び奪わなければいけないが、それはもう無理だ」
[p]
[voice storage="data1/ボイス/v_lun6390.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「こんなことは初めてだ。よほど朝日が好きなんだな私は。あの映像を脳裏に留めておけなかった自分が悔やまれる」普通、壊れるのはこんなことされた僕だと思うんだけどな。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun6391.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「まあいいか……いずれ、また違う映像が見られるかもしれないしな」
[p]
[voice storage="data1/ボイス/v_lun6392a.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「というわけで、君が最高の表情を浮かべると、私は神憑り的な発想が降りてくる。これからもよろしく頼む」
[p]
[voice storage="data11/ボイス/v_asa3527.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「いえあの……できれば今日の一度で」
[p]
[voice storage="data1/ボイス/v_lun6393.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「いや、これからもするが？　私が君のことをどれだけ好きだと思ってる」
[p]
[voice storage="data11/ボイス/v_asa3528.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「…………」本当に酷いひとだ。好きだと言われればそれだけで僕はもう逆らうことができない。思わずこくんと頷いてしまった。
[p]
[voice storage="data1/ボイス/v_lun6394.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「フゥー……もしかしたら、私にはサドっ気があるのかもしれないな」この期に及んでなにを言ってるんですかルナ様……。あなたは正真正銘のサドです……サド「っ気」ではなく、マルキ・ド・サドを佐渡ヶ島の海岸に放りすてて一人で新潟へ帰るレベルのサドです……自覚してください……。
[p]
[voice storage="data1/ボイス/v_lun6395.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「さてそれじゃあこのままの顔なのもかわいそうだし……二人でシャワーを浴びにいきたいな」
[p]
[voice storage="data11/ボイス/v_asa3529.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい……そうしたいです」
[p]
[voice storage="data1/ボイス/v_lun6396.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「でも、とりあえず疲れたし一旦寝るか。誰か来ても困るから、浴室は深夜に行こう。顔を拭くだけで我慢してくれ……さ、こっちを向け」
[p]
[voice storage="data11/ボイス/v_asa3530.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい、手ずから拭いていただけるだけで充分です。ありがとうございます、お優しいルナ様」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg07c.png"]
[layopt layer=12 page=fore visible=false]
[qlie tag="savefilter" arg="0"]
僕の顔を起こしたルナ様は、そっとキスをしてくれた。まだ顔が汚れてるのに。「君の顔を汚れてるなんて思わない」と言ってくれた。僕は幸せです。でもこの後すぐ遊星に戻れるかとても不安です……恥ずかしくて顔が見られません……。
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
[jump storage="scenario/本編/L12_05A.ks" target="*MAIN"]
