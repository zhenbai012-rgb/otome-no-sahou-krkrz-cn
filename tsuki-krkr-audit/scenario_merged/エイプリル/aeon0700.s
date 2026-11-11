@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootApril.s"
\cal,_SelectFile = "Scenario\selectApril.s"


































^checkpoint,0
^savescene,"『衣遠兄様の華麗なる一日（７時～）』","日付不定"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG32a","大蔵衣遠／小倉朝日／大蔵りそな／秘書Ａ"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end
















^include,allset


























































^bg01,file:bg/BG32a
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦

































％ap_v_aeo0058
【大蔵衣遠】
「遊星」
^chara01,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:01,show:false
















％＋ap_v_asa0042
【小倉朝日＠大蔵朝日】
「…………」
^chara02,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:1_,file5:03,show:false,id:朝日
















％ap_v_aeo0059
【大蔵衣遠】
「遊星、俺が呼んでいる。返事をしろ」
^chara01,file5:06
















％ap_v_asa0042
【小倉朝日＠大蔵朝日】
「どうぞ、本日の朝食の準備ができました。それから私は朝日です。この名前でお呼びください」
^chara02,file5:06,show:true
^music01,file:BGM00
















％ap_v_aeo0060
【大蔵衣遠】
「ちっ。まあ名前はいい、それよりも貴様の身体のことだ」
^chara01,file5:02
















％ap_v_aeo0061
【大蔵衣遠】
「脇を確認したが、肌には一片の傷もなかった。手術の後はない。その身体は一切手の加えられていない、生まれたままの状態と思っていいだろう」
^chara01,file5:01
















％ap_v_asa0043
【小倉朝日＠大蔵朝日】
「はい……恥ずかしさのあまり、死ぬかと思いました。今後はもうお許しください」
^chara02,file5:22
















％ap_v_aeo0062
【大蔵衣遠】
「現状は理解した。いまの貴様はたしかに女のようだ。だがしかし、俺は目の前にあるものすべてを、そこにあるというだけで無条件に受けいれるほど愚かではない」
^chara01,file5:03
















％ap_v_aeo0063
【大蔵衣遠】
「あさ……ちっ、やはり抵抗はあるがやむを得まい。朝日、貴様は『胡蝶の夢』の話を知っているか」
^chara01,file5:06
















％ap_v_asa0044
【小倉朝日＠大蔵朝日】
「あ……はい。たしか『夢か現かの境は、自己の認識によるものでしかない』という話だったように記憶していますが」
^chara02,file5:02
















％ap_v_aeo0064
【大蔵衣遠】
「ふむ、現状の解釈としてはそれで十分だ。そして、なるほどこの世界は『そういうもの』だと俺は認識した」
^chara01,file5:00
















％ap_v_aeo0065
【大蔵衣遠】
「つまり、貴様は俺の弟ではなく妹だという結果、それがこの世界における現実だ」
^chara01,file5:03
















％ap_v_asa0045
【小倉朝日＠大蔵朝日】
「ようやく信じていただけたのですね」
^chara02,file5:06
















％ap_v_aeo0066
【大蔵衣遠】
「ふン、どうやら忌々しいことに、これ以上否定していても事態は変わらんようだからな。理由は分からんが、なぜか俺の大脳皮質はいま『そういうもの』と誤認しているのだろうよ」
^chara01,file5:09
















％ap_v_aeo0067
【大蔵衣遠】
「ならば、いっそ怪我の光明だ。夢を現と認識することで、俺の意識ないし無意識下に新たな構造領域が開かれ、これまでにない発想が生まれるやもしれない。ゆえに、いま俺はこの現実を受けいれよう」
^chara01,file5:04
















％ap_v_asa0046
【小倉朝日＠大蔵朝日】
「それはもしかして、お兄様が今朝方うなされていたことと関係があるのでしょうか」
^chara02,file5:02
















％ap_v_aeo0068
【大蔵衣遠】
「この俺が悪夢ごときに屈服して、その忌むべき空想に呑みこまれたとでも言いたいのか？　そう思うなら思っているがいい」
^chara01,file5:09
















％ap_v_aeo0069
【大蔵衣遠】
「だが、貴様の知らぬ世界において、貴様は妹ではなく弟だった。これは事実だ。そしてやつは俺のもとを離れ、他の才能に寄生しておこぼれの夢を啜ろうと企んでいた」
^chara01,file5:03
















％ap_v_asa0047
【小倉朝日＠大蔵朝日】
「『私は男として育ち、お兄様の側にいることを自ら放棄した』という夢を見た、と考えればよいでしょうか」
^chara02,file5:01
















％ap_v_aeo0070
【大蔵衣遠】
「ああ……どちらが夢やら現やら、だがな」
^chara01,file5:02
















％ap_v_asa0048
【小倉朝日＠大蔵朝日】
「お兄様がそのように考えていらっしゃることを前提に、今後は接したいと存じます」
^chara02,file5:06
















％ap_v_asa0049
【小倉朝日＠大蔵朝日】
「それでは、私の知る衣遠兄様を御説明いたします。衣遠兄様はその才能を活かして企業を起こし、両親のいない私たち三兄妹の年長者として、一家の生活を支えてくださっています」
^chara02,file5:00
















^message,show:false
^bg02,file:bg/BG33a,imgfilter:mono
^bg03,file:bg/BG_wh
^chara02,show:false
















％ap_v_aeo0071
【大蔵衣遠】
「ハッ、あの両親がいないだと？　それは随分と都合の良い世界だ」
^bg03,file:none
^chara01,file5:05
















^message,show:false
^bg02,file:none
^bg03,file:bg/BG_wh
















％ap_v_aeo0072
【大蔵衣遠】
「だがそれならば、貴様たちを粗略に扱う必要もなくなるな。この明晰夢は理にかなっている」
^bg03,file:none
^chara01,file5:03
^chara02,show:true
















％ap_v_asa0050
【小倉朝日＠大蔵朝日】
「明晰夢……とは、たしか、夢の中で『これは夢だ』と自覚している夢……のことでしたか」
^chara02,file5:02
















％ap_v_aeo0073
【大蔵衣遠】
「うむ。しかし明晰夢については、心理学を学んだ折に少なからずかじったつもりだが──」
^chara01,file5:01
















％ap_v_aeo0074
【大蔵衣遠】
「──意識がある状態とは言っても、それは所詮夢だ。あまりに思考を働かせれば大脳が覚醒してしまう、すなわち夢から覚めてしまうはず。今回のようなケースは珍しい……」
^chara01,file5:02
















％ap_v_aeo0075
【大蔵衣遠】
「……いや、それはいい。話の途中だったな。貴様の知る大蔵衣遠の説明を続けろ」
^chara01,file5:00
















^message,show:false
^bg02,file:bg/BG12a,y:540,scalex:200,scaley:200
^chara02,show:false
^bg03,file:bg/BG_wh
















％ap_v_asa0051
【小倉朝日＠大蔵朝日】
「はい。衣遠兄様は企業の経営を行う傍ら、以前より熱望されていた服飾専修機関『フィリア学院』を創設し、同院の学院長として内外から多くの尊敬を集めています」
^camera,ax:0,ay:0,zoomx:50,zoomy:50,time:10000,move:outquart,texfilter:linear
^chara02,file5:00
^bg03,file:none
















％ap_v_asa0052
【小倉朝日＠大蔵朝日】
「私もそんなお兄様に憧れ、その下で勉強をしたいと我儘を言って受験を許可していただき、昨年合格して、現在はあなたの生徒として学院へ通っています」
^chara02,file5:06
















^camera,ax:0,ay:0,az:0,zoomx:100,zoomy:100,rotz:0,time:0
^message,show:false
^bg02,file:none,imgfilter:none
^bg03,file:bg/BG_wh
















％ap_v_aeo0076
【大蔵衣遠】
「理解した。大体は俺の知っている世界と変わらない。大きく異なるのはふたつ。不肖の子に対する大蔵家の束縛がないこと、そして貴様の性別ぐらいだ」
^bg03,file:none
^chara01,file5:03
^chara02,show:true
















％ap_v_asa0052a
【大蔵朝日】
「…………」
^chara02,file5:02
















％ap_v_aeo0077
【大蔵衣遠】
「なんだ？」
^chara01,file5:01
















％ap_v_asa0053
【小倉朝日＠大蔵朝日】
「いえ……お兄様に男だと思われている自分は、どのような気持ちになるのだろうと想像しておりました」
^chara02,file5:05
















％ap_v_asa0054
【小倉朝日＠大蔵朝日】
「私の知る衣遠兄様は、厳しさの裏に優しさを隠した、器の大きなお方です。弟であれ妹であれ、きっと変わらぬ愛情を注いでくださることでしょう」
^chara02,file5:06
















％ap_v_asa0055
【小倉朝日＠大蔵朝日】
「ですが、やはり私は今のままが好ましいと思います。兄妹である以上、結果は変わらないのだとしても、いまより自分の気持ちを届けられない姿になるのでは耐えられません」
^chara02,file5:00
















％ap_v_aeo0078
【大蔵衣遠】
「ふん？　家族の愛情が欲しいということか。確かに、俺の知る貴様もそれを欲していた」
^chara01,file5:04
















％ap_v_asa0056
【小倉朝日＠大蔵朝日】
「いえ……」
^chara02,file5:03
















％ap_v_asa0057
【小倉朝日＠大蔵朝日】
「お兄様の知る世界と今の私の認識が、もしも本当に異なるのであれば、何故いっそのこと肉親ではない関係にならなかったのかと……」
















％ap_v_aeo0079
【大蔵衣遠】
「クク、やはりそういうことではないか。本心では俺を家族などと呼んで敬愛したくないのであろう」
^chara01,file5:05
















％ap_v_asa0058
【小倉朝日＠大蔵朝日】
「違います。お兄様はそこにばかり考えを巡らせ、べ、別の観点からの想像を怠っておいでです」
^chara02,file5:04
















％ap_v_aeo0080
【大蔵衣遠】
「別の観点？」
^chara01,file5:08
















％ap_v_asa0059
【小倉朝日＠大蔵朝日】
「少し悲しく思います。この話はもうやめても良いでしょうか」
^chara02,file5:12
















％ap_v_aeo0081
【大蔵衣遠】
「いや駄目だ。貴様の言わんとしていることを最後まで説明しろ」
^chara01,file5:09
















％ap_v_asa0060
【小倉朝日＠大蔵朝日】
「今さらになって恥ずかしく思うようになりました。どうか朝食の話題などに変えさせてください」
^chara02,file5:23
















％ap_v_aeo0082
【大蔵衣遠】
「駄目だ。俺が納得をしていない内に話を終わらせるな」
^chara01,file5:01
















％ap_v_asa0061
【小倉朝日＠大蔵朝日】
「ど、どうかお許しください。お兄様も、相手への気持ちを全て晒せと言われては困ると思います」
^chara02,file5:22
















％ap_v_aeo0083
【大蔵衣遠】
「ふん……たしかに、今の貴様に対する俺の感情は、複雑をきわめる。言語化するには多少厄介だ。わかった、これ以上の追及はするまいよ」
^chara01,file5:03
















％ap_v_asa0062
【小倉朝日＠大蔵朝日】
「ありがとうございます、お優しい衣遠兄様。おかわりはいかがでしょうか」
^chara02,file5:06
















％ap_v_aeo0084
【大蔵衣遠】
「盛ってよこせ。俺の知っている貴様も、料理はそこそこできる奴だった」
^chara01,file5:00
















％ap_v_asa0063
【小倉朝日＠大蔵朝日】
「それは誉めていただけたのでしょうか。では、たんと召しあがってください」
^chara02,file5:07
















％ap_v_aeo0085
【大蔵衣遠】
「だからと言ってそこまで盛るな。朝は八分目で充分だ」
^chara01,file5:01
















％ap_v_asa0064
【小倉朝日＠大蔵朝日】
「あ……申し訳ありません。嬉しさのあまり、つい、よそいすぎてしまいました。お兄様から何気なく認めていただけるとは思っていなかったもので。ふふ」
^chara02,file5:23

































％ap_v_aeo0086
【大蔵衣遠】
「ちっ、そんな笑い方をするな。まるで女だ」
^chara01,file5:09
















％ap_v_asa0065
【小倉朝日＠大蔵朝日】
「はい、お兄様の妹です」
^chara02,file5:06
















％ap_v_aeo0087
【大蔵衣遠】
「ふん、世話役としては便利だ。今の段階では俺の妹として認めよう」
^chara01,file5:03

































％ap_v_res0005
【大蔵りそな】
「ほほほ、妹として光栄です」
^sentence,fade:overlap:100
^chara03,file0:大蔵りそな/,file1:RES_,file2:S_,file3:0_,file4:0_,file5:04,x:$c_left

















^sentence,fade:cut
^chara02,file5:02
















％ap_v_aeo0088
【大蔵衣遠】
「黙れ、[rb,家鴨,アヒル]の子」
^chara01,file5:01
^chara02,x:$c_right,time:300
















％ap_v_res0006
【大蔵りそな】
「何でしょう、この扱いの差。いたのかよ的なツッコミすらもらえないなんて」
^chara03,file5:05
















％ap_v_asa0066
【小倉朝日＠大蔵朝日】
「お兄様、おかずは足りていますか。[rb,昨晩,ゆうべ]のおかずがまだ残っています」
^chara02,file5:06
















^sentence,fade:cut
^chara03,file5:00
















％ap_v_res0007
【大蔵りそな】
「妹、もらいます。肉じゃがください。お肉多め」
^chara03,motion:頷く,x:480,time:200,speed:200
















％ap_v_aeo0089
【大蔵衣遠】
「黙れ、愚かなる家鴨の子。貴様が口にしていい肉じゃがの具は、玉葱のみだ」
^chara01,file5:02
















％ap_v_res0008
【大蔵りそな】
「なるほど。下の妹は、剥いても剥いても中身がないという意味ですね。なんですかこの妹格差」
^camera,ax:-74,ay:24,zoomx:120,zoomy:120,time:500,move:outquart,texfilter:linear
^sentence,wait:click:9687
^chara02,file5:02
^chara03,file5:09

















^message,show:false





















































^sentence,fade:cut
^ef02,$reset_ef,file:motion/シャッター縦,show:false,pri:950,rep0:bg/EC01

















^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^ef02,show:true

















^include,シャッターエンド2

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
