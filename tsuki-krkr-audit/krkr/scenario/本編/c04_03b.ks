; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"紐育タイムズ（続）\"|\"４月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C04_03C.ks" target="*MAIN"]
[endif]
[endif]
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
[image layer=base page=fore storage="data2/画像/bg/bg30c.png"]
[voice storage="data11/ボイス/v_asa0540.ogg"]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はー……」
[p]
[playse storage="data5/効果音/se1010.ogg" channel="1"]
[cm]
僕の一日の締め、入浴タイム。温かいお湯に浸かると、魂が癒されていく。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
[playse storage="data5/効果音/se756.ogg" channel="2"]
[cm]
こっそり自分の時だけ入浴剤増やしちゃった（自腹）し……お風呂最高。はあ。今日は肉体的な疲れはなかったけど、精神的なダメージを受けた。やっぱり集団生活をする上では、人間関係が一番難しいな。
[p]
[stopse channel="1"]
[cm]
気にしないというのが最良の手段なんだろうけど、自分のことじゃなくて、近しい人が悪く言われてるから黒い気持ちがわだかまる。僕は子どもだ。そのせいで一日もやもやしてたけど、お風呂に入ると凝り固まっていたわだかまりが、温かさの中へ溶けていく。明日には忘れられるだろう。軽くなった頭を撫でながらそう願った。
[p]
[stopse channel="2"]
[voice storage="data1/ボイス/v_min0396.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あさひー」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_0_00"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0541.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ふぁいっ！」
[p]
[font size="29:29"]
[playse storage="data5/効果音/se108.ogg" channel="2"]
[cm]
湊が脱衣所にいる。即座にウィッグ＋タオルを装着しつつ、乱れる息を整えた。
[p]
[font size="24:24"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[stopse channel="1"]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/zzz03c.png"]
以前、湊と瑞穂様がお風呂に入ってきた次の日に「自信がないから、他人に身体を見せるのが恥ずかしいんです」と僕が言ってからは一度も来なかったのに。久しぶりだ。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[voice storage="data1/ボイス/v_min0397.ogg"]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「朝日のお風呂はこの時間かなと思って、私も入りに来たんだ。どうしても二人で話したくて……駄目かな？」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/zzz03b.png"]
[stopse channel="2"]
確認の意思は見せたものの、動きながら喋ってる気配がする。きっともう服を脱いでるんだろう。入ってくる気満々だ。
[p]
[voice storage="data11/ボイス/v_asa0542.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「お話があるなら部屋で聞きますが、それでは駄目ですか？」
[p]
[voice storage="data1/ボイス/v_min0398.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ん……お茶してた時の話なんだけど、まだ自分でも言いたいことがまとまってなくて。お風呂で話せば、言葉とか選ばずに全部話せるかなー……って」
[p]
[voice storage="data1/ボイス/v_min0399.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「朝日ならあの場にいたから、説明しなくてもわかってくれるし。お願い」自身の危険と倫理的な問題を考えれば絶対に断るべきなんだけど、子犬のような湊の声は、自分の抱えていたわだかまりと相まって、猛烈な勢いで胸を締めつけてきた。しかもあの後、ずっと笑顔を浮かべて、今みたいな心細さをおくびにも出さなかった湊の胸中を思うと……ここで断って、部屋へ戻る時の気持ちを想像するだけで、こちらが切ない気持ちになる。
[p]
[voice storage="data11/ボイス/v_asa0543.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「わかりました……私で良ければ、湊様の話を聞きます」タオルをしっかりと巻きつけて返事をした。前と違って、ウィッグも準備してたし大丈夫だ。
[p]
[cm]
[playse storage="data5/効果音/se854.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0400.ogg"]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ありがとう朝日。ごめんね、わがまま言っちゃって」
[p]
[msgshow]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/zzz03e.png"]
[cm]
「湊様も厳重に隠してください」とは言いにくい。できるだけ目を伏せることで、湊への配慮とした。
[p]
[voice storage="data1/ボイス/v_min0401.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「七愛に話を聞いてもらう場合もあるんだけど、あの子は私のことになると、時々過激な方に思いつめちゃうから。今日のことは話しづらくて」
[p]
[voice storage="data1/ボイス/v_min0402.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「その点、朝日はすごく話しやすいんだあ……二人きりだし、もし気を使わずにいられるなら、敬語もいらないよ？」
[p]
[voice storage="data11/ボイス/v_asa0544.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「いえ言葉遣いは……申し訳ありません、このままでお願いします。決して湊様と友情を深めたくないというわけではないのですが」対等な気持ちで喋ると、うっかり昔の言葉遣いが出ちゃいそうで。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0403.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「いいよいいよ。身体見せるのが苦手、って言ってた朝日に無理言って一緒してもらってるんだから」
[p]
[voice storage="data11/ボイス/v_asa0545.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「湊様……普段より元気がないように見えます。やはりあの時の、龍造寺様と円城寺様の声が聞こえていたのですか？」
[p]
[voice storage="data1/ボイス/v_min0404.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……うん。やっぱり、ルナのこともそうだし……うちの家族のことを悪く言われるのはヤダなあって」小さい頃から湊はくよくよすることがなかった。彼女にしては、こんな苦み混じりの笑顔を浮かべることは珍しい。
[p]
[voice storage="data1/ボイス/v_min0405.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「別にあの子たちに謝って欲しいわけじゃないんだ。でも私、お父さんが毎日どんな思いで働いてくれてたのか見てきたし……だけど、それをよく思わない人がいるのも、どうしても耳に入っちゃって」
[p]
[voice storage="data1/ボイス/v_min0406.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「朝日も、うちの会社の悪い噂の一つや二つは聞いてるよね？」この質問には答えられない。相手が決めてかかってる以上、気休めの否定は無意味だ。
[p]
[voice storage="data11/ボイス/v_asa0546.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「それは仕方のないことだと思います。会社が大きくなるということは、別のどこかの会社の仕事を奪ってしまうことと同じですから。妬みや嫉みが増えるのは、どの世界でも同じです」
[p]
[voice storage="data1/ボイス/v_min0407.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「わかってるよ。わかってるんだけど、それを子どもの頃みたいに否定できなくて。昔はもっと単純に『お父さんは悪くない！』って思えたのに、今は相手にも言い分があるって考えると、仕方ないなと思えちゃって」
[p]
[voice storage="data1/ボイス/v_min0408.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「何があっても、どんな理由でも、家族がお父さんの味方をしてあげなくちゃいけないのにな。私って親不孝だよね」そんなことない。子どもの頃、お父さんのことを誇らしげに語っていた湊を僕は知ってる。そして、きっと今もその気持ちは変わってないはずだと思ってる。でもそれは口にできない。だから黙って首を横に振った。
[p]
[voice storage="data1/ボイス/v_min0409.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「んー、まあ弱気になってるのはそれだけじゃなくて」
[p]
[voice storage="data1/ボイス/v_min0410.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「授業は難しくて、桜屋敷のみんなとは差が開く一方だし。教室でもお屋敷の人以外に友達はできないし、その理由の一つがいま話した実家のことだし。色々へこんじゃうよ。五月病なのかな」頭を俯かせた湊は、水面の下へ唇を沈めた。まだ何か喋ってるみたいで、ぷくぷくと泡が生まれる。
[p]
[playse storage="data5/効果音/se757.ogg" channel="1"]
[cm]
そんな湊を元気付けてあげられる方法は……昔の彼女の気持ちを知ってるからこそ、掛けられる言葉はないだろうか。
[p]
[voice storage="data11/ボイス/v_asa0547.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「遊星様は……」
[p]
[voice storage="data1/ボイス/v_min0411.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「え？」
[p]
[voice storage="data11/ボイス/v_asa0548.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「遊星様は、そんな風に悩む湊様を見たら、きっと応援してくれると思いますよ」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0412.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「へっ？　ええっ？　な、なに急に、ゆうちょの名前なんて出して。朝日、普段はゆうちょのこと話したがらないのに」
[p]
[voice storage="data11/ボイス/v_asa0549.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「湊様、顔が赤いです」
[p]
[voice storage="data1/ボイス/v_min0413.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「そ、そりゃ、好きな人の名前出されたら赤くなるよ。なにもう、ずるいよ朝日。そんなん言われたら、私、絶対よろこんじゃうよ」僕の名前を出すだけで元気になってくれるなら嬉しい。慌てる湊を見て、自然と笑みがこぼれた。
[p]
[voice storage="data1/ボイス/v_min0414.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「で、でもー、今のは私を元気付けるためでしょ？　長いこと会わない間に、悩みとか愚痴とか言うようになった私を見たら、ゆうちょは応援どころかがっかりするんじゃないかな」
[p]
[voice storage="data11/ボイス/v_asa0550.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「そんなことはありません。成長すれば悩みが増えるのは当然のことです。大切なのはその出所なのではありませんか？」
[p]
[voice storage="data11/ボイス/v_asa0551.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「湊様は自分だけではなく、自分を取り巻く環境の全てが前向きになる方法を考えています」
[p]
[voice storage="data11/ボイス/v_asa0552.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「目に映るひとみんなが幸せになるにはどうすればいいか、なんて大きな悩みを聞いたら、遊星様ががっかりするということはないと思います」
[p]
[voice storage="data11/ボイス/v_asa0553.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「少なくとも私は、湊様の心の内を聞いて幸せな気持ちになりました」
[p]
[voice storage="data1/ボイス/v_min0415.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「朝日は優しいなあ」
[p]
[voice storage="data11/ボイス/v_asa0554.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「優しいのは湊様も同じです。先ほどのご実家の話ですが、子どもの頃のようにシンプルな気持ちでお父様の味方ができない、と湊様は仰られました。ですが大人になれば人間関係やしがらみが見えてくるのは当然です」
[p]
[voice storage="data11/ボイス/v_asa0555.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「面倒くさいと途中で放りだしたりせずに、相手のことを想いつづける気持ちが大切なのだと思います。誰かが自分を見てくれているということは、誰からも相手にされない恐怖を考えればとても幸せなことです」
[p]
[voice storage="data11/ボイス/v_asa0556.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「お父様のために前向きな気持ちでいようとする湊様の心の出所は、いつだって純粋な部分にあると思いますよ」
[p]
[voice storage="data1/ボイス/v_min0416.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「そう……なのかな？」
[p]
[voice storage="data11/ボイス/v_asa0557.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい。私がそう思えるだけの明るさや優しさを、湊様には普段から見せていただいています」
[p]
[voice storage="data11/ボイス/v_asa0558.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ご実家のことも、お友達のことも大切にしようとする湊様を見れば、遊星様は私と同じように喜ばれると思います」そこまではっきりと言える自信があった。だって遊星様は僕だから。自分の気持ちを間違えるはずがない
[p]
[voice storage="data1/ボイス/v_min0417.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「朝日……も、もー、なにそんな！　なんか私が大層な人間みたいだよ。やーだな、照れちゃうって！　たはは、たはははは！」
[p]
[voice storage="data1/ボイス/v_min0418.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「でもその、あれだよ？　想いつづけてあげることが大切なら、私がいま一番考えてるのはゆうちょのことだよ？　やっぱり親不孝だ、たはは」
[p]
[voice storage="data11/ボイス/v_asa0559.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「でもその場合は、湊様の一番に選ばれた遊星様をより喜ばせることになります」
[p]
[voice storage="data1/ボイス/v_min0419.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あー、そっかー……そう思ってくれるといいなあ……うん、だと嬉しい」僕のことを想ってくれているのか、湊が頬を染めながらうっとりと目を細めた。その表情は、少年風だった昔が連想できなくなるほどに乙女だ。かわいいな。本当に湊は、女性らしく、かわいく成長したと思う。
[p]
[voice storage="data1/ボイス/v_min0420.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「てかさ。あの、あれだよね。朝日はゆうちょのこと話す時、変な説得力あるよね」
[p]
[voice storage="data11/ボイス/v_asa0560.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい？」
[p]
[voice storage="data1/ボイス/v_min0421.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「なんでだろ。朝日の話を聞いてると『あー、ゆうちょはそう考えるかもなー』って思っちゃうんだよね。すごいね、よくそんなにゆうちょのことわかるね」だって本人だから……。
[p]
[voice storage="data11/ボイス/v_asa0561.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「そ、それはええと？　あの、お屋敷ではとてもよくしていただいたので。今の湊様のように、何度も声を掛けていただいたり」
[p]
[voice storage="data1/ボイス/v_min0422.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あー……てか、本当に大丈夫？　そこまでゆうちょのこと理解してるってことは、やっぱり朝日も、ゆうちょのことが好きだったりしない？　私に遠慮しなくてもいいよ？」
[p]
[voice storage="data1/ボイス/v_min0423.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「もしそうだったら、私がゆうちょを好き好き言うたびに、朝日を苦しめてることになるし……」
[p]
[voice storage="data11/ボイス/v_asa0562.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「そそ、そんなことないです！　あの、兄妹みたいな感覚なんです！　姉妹しかいない湊様にはわかりにくいかもしれませんが、兄と妹の間に恋愛感情は成立しないものなんです！」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[voice storage="data1/ボイス/v_min0424.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ふうん？」湊がずいと前に出てきた。その分後ろへ下がりたかったけど、生憎と僕のいる場所は隅だった。
[p]
[voice storage="data1/ボイス/v_min0425.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「朝日って、見れば見るほど子どもの頃のゆうちょと面影が被るなあ。うん、私の好きな人と似てる。さっきの優しく笑う時の顔なんてそっくり」う、いけない。あまり近くまでこられると、さすがに倫理的にも……いくら同性でも、肌を密着させたりはしないだろうけど……。
[p]
[voice storage="data1/ボイス/v_min0426.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「んー……」
[p]
[voice storage="data1/ボイス/v_min0427.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「たは。ゆうちょに会えない寂しさを朝日で紛らわしちゃおっかな！　ねね、一度だけぎゅってしちゃ駄目？」
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[fx kind="effect" motion="振動" value0="1000" value1="20" value2="-20" value3="30" shake="1" shake="1"]
[playse storage="data5/効果音/se753.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0563.ogg"]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「駄目です――っ！」
[p]
[cm]
[font size="36:36"]
[msgshow]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg30c.png"]
[voice storage="data1/ボイス/v_min0428.ogg"]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「わっ！」
[p]
[font size="24:24"]
[cm]
僕は身体を半回転させながら立ちあがった。湊には背中を晒しつつ、前面にしっかりとタオルで当てる。両手で胸と足の間をがっちり隠した。ううう、湊にお尻を見られてる……超恥ずかしい。だけど、強引気味にお風呂へ入ってきた湊の性格を考えると、言葉で断っても「抱きつきたい」なんて言いだしたら、いずれ飛びついてくる恐れがある。
[p]
[voice storage="data11/ボイス/v_asa0564.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あのっ！　気分を害されたらお詫びいたします。でもあの、抱きつかれるのが嫌なのではなく、だいぶ長いこと浸かっていたもので！　のぼせる前に失礼いたします！」湊に一言も喋らせる時間を与えず、脱衣所へ向けて全力で走った。湊が追いかけてくる危険性があるから、超速攻で着替えよう。
[p]
[playse storage="data5/効果音/se797.ogg" channel="1"]
[cm]
湊はネガティブから立ち直れたみたいだし、たとえ冷たく思われようと、今は自分の安全が優先事項だ。脱衣所へ飛びこんで慌ててドアを閉める。
[p]
[playse storage="data5/効果音/se854.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0429.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「おーい朝日ー！」
[p]
[font size="29:29"]
[cm]
だけどそもそも慌てる必要がなかった。湊は湯船に浸かったまま、全く動こうとしていない。ぶんぶんと手を振って普段の気持ちいい笑顔を見せてくれている。
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_min0430.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「せっかくいい気持ちでお風呂入ってるとこだったのに、邪魔してごめんねー！　大丈夫だよ、私、女の子の方の趣味はないからー！」
[p]
[voice storage="data1/ボイス/v_min0431.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ま、ちょっとドキッとはしてしまったけどな！　背中が綺麗すぎて！」脱衣所から顔だけ出して、こくこくと頷く。湊はもう少しゆっくりしていくつもりみたいだ。湯船の中から僕を見送ってくれた。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
はあ……湊を元気付けられたのは良かったけど、やっぱり一緒にお風呂はしんどい……。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg03d.png"]
今日はもう部屋へ帰ってすぐに寝よう。
[p]
[cm]
[stopbgm]
[stopse channel="1"]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=base page=fore visible=false]
[layopt layer=13 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C04_03C.ks" target="*MAIN"]
