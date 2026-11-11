@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"世界の全てが彼女に贈る","１２月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG20b","ユルシュール"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset



































































^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦





^music01,file:BGM54,vol:20





　一際大きな歓声が上がった。
^se02,file:SE204,vol:50











　僕たちの前の番だった。ルナ様の衣装が万雷の拍手で迎えられ、大勢の喝采を浴びて感動を起こしている。





　僕とユーシェは、舞台の袖で手を握りながらその声と音を聞いていた。





　その途中でふと気付いた。後ろのグループに会話が聞こえるとまずいかな、と思って話せなかったけど、今なら僕たちの声は届かないんじゃないか。





　――ねえ、ユーシェ。
^se02,$fadeout_long











％v_ufj4244
【ユルシュール】
「なんです？」





　やっぱりルナ様たちはすごいね。





％v_ufj4245
【ユルシュール】
「ええ。とはいえ、この結果はわかってはいたことですけど。あの子は私のライバルですから」





　勝てるかな？





％v_ufj4246
【ユルシュール】
「どうでしょう？　勝てるかどうかはわかりません」





％v_ufj4247
【ユルシュール】
「というよりも……実はもう、勝ち負けなんてどうでもよくなってきました」





　へえ？





％v_ufj4248
【ユルシュール】
「あの子も負けず嫌いですから、どのような結果でも、お互い意地を張って、精神論から水掛け論に発展するだけかもしれません」





　そうかもね。





％v_ufj4249
【ユルシュール】
「笑わないでください。でも、これだけは自信を持って言えます」





　なんだろう。聞いていい？






^se02,file:SE204,vol:50





　僕が尋ねた瞬間、またしても大きな拍手が巻きおこった。





　瑞穂様が退場していくところだ。今日一番の衣装の活躍に、観客は最後まで感動を惜しみなく捧げた。





　その音が止むまでユーシェは言葉を待っていた。僕に届かないと思ったからだろう。






^se02,$fadeout_long





　やがて瑞穂様が舞台から居なくなるのがはっきりと見えた。





　出番だ。お互いに手を強く握りあう。そしてすぐ一瞬で離した。





％v_ufj4250
【ユルシュール】
「遊星さん、行ってきます」





　ユーシェが一歩目を踏みだした。コツン、と靴の音が鳴る。
^bg01,file:bg/BG20b





％v_ufj4251
【ユルシュール】
「今から私――」
^sentence,fade:rule:1000:wipe_08:$00
^bg02,file:bg/BG_wh





　拍手の音が消えた今。一歩目を踏みだした位置からでも、ユーシェの声は僕の耳に届いた。





％v_ufj4252
【ユルシュール】
「――誰よりも輝いてきます」





^sentence,fade:rule:900:wipe_08:$00
^message,show:false
^bg02,file:none
^bg01,scalex:800,scaley:800,rotz:-90,time:3000,move:outquart
^bg03,file:bg/BG_wh,alpha:0





^sentence,wait:click:2000
^bg03,time:1200,alpha:$FF,blend:add






^sentence,fade:cut,wait:click:100
^bg02,file:ev/UFJ09A,show:false,x:1600,y:-360,scalex:300,scaley:300
^music01,vol:100





^sentence,wait:click:600
^bg02,show:true,x:640,y:360,scalex:200,scaley:200,time:500,move:inoutquart
^bg03,file:ev/UFJ09A,show:false,x:-1280,y:1440,scalex:400,scaley:400,blend:normal





^sentence,wait:click:600
^bg03,show:true,x:700,y:720,scalex:200,scaley:200,time:500,move:inoutquart
^bg02,x:-1280,y:-360,scalex:400,scaley:400,time:0
^bg01,file:ev/UFJ09A,x:640,y:360,scalex:100,scaley:100,rotx:0,roty:0,rotz:0,time:0
^bg04,file:bg/BG_wh,alpha:00





^sentence,wait:click:2000
^bg03,file:none
^bg02,x:640,y:360,scalex:200,scaley:200,time:500,move:inoutquart
^bg04,time:1500,alpha:$FF,blend:add





^bg02,file:bg/BG_wh
^bg04,file:none





^sentence,fade:rule:1000:wipe_08:$00
^bg02,file:none












　一瞬の空白があった。





　新しい感動に誰もが目を凝らした。視覚情報が脳へ辿りつき、理解するのに時間が掛かってるんだ。





　おいおいこれはどういうことだい？　一つ前の衣装が一番だと思ってたのに、今度の衣装も素晴らしいじゃないか！






^se01,file:拍手・手拍子_1,vol:200





　パン、と最初の手が鳴った。
^se01,file:none






^se01,file:拍手・少人数～軽い_1,vol:200





　続いて、パン、パンと鳴りはじめた。やがて音が強い風のようにうねりを作る。







^se01,file:SE204





　やがてそれは一つの流れとなり、大きな嵐となって、会場中を怒涛の拍手と歓声で吹きあらした。






^sentence,wait:click:500
^bg01,x:0,y:0,scalex:200,scaley:200,time:500,move:inoutquart





^bg01,x:640,y:360,scalex:100,scaley:100,time:500,move:outquart





　その音を待っていたわけじゃないだろうけど、ゆっくりと間を置いてからユーシェは歩きはじめた。





　ただ、一歩目が遅れたせいか、歩調が速い。風を切るように進んでいく。





　それが彼女にはよく似合っていた。堂々と歩み、怖いものを知らず、一直線に進んでいく。





　自信に溢れたその足取りは、彼女が普段見せる誇り高き貴族の姿そのものだ。僕にしか見せない甘えた恋人の面影は一切ない。
^bg01,file:bg/BG20b





　会場に歓声がまだ続いていた。僕の想像と違い、瑞穂様の時にも劣ってない。





　それは単純に衣装の出来なのかもしれないけど、堂々とした歩みに加え、その奇跡的なスタイル！　小さな顔！　そして誰もがその輝きに見とれる美しきブロンド！





　そのインパクトは前後の不利を覆してしまったのかもしれない。ユーシェの美しさに、老若男女全てを問わず、魅了されてしまっていた。





　このままなら最優秀賞を取れるかもしれない……いや、まだ！





　視界の先に見知った姿が小さく映った。舞台の先端、誰よりも衣装が見える場所に兄が座っている。
^bg02,file:bg/BG17g,y:540,scalex:100,scaley:100





　彼は手を叩いても、声を発してもいなかった。冷静な目でユーシェを見つめている。





　あの兄がユーシェに票を入れることはない。その不利を覆すには、やはりもう一押しが必要だ。





　その為に誰かが僕の仕掛けに気付いてくれることを願った。今のままでは、ただの飾りとしてしか見做されない。





　会場中にそのことを知らせてくれる、感動屋で大きな声の、博識なひとが必要だ。それも一人じゃいけない。何ヵ所かで気付いてくれなければ……。




^sentence,fade:rule:300:wipe_02:$00
^message,show:false
^bg02,file:none
^bg01,file:bg/BG_wh





　だけど一人に与えられた時間は、元からそれほど長くない。ユーシェはもう、舞台の先端に達していた。
^sentence,fade:rule:300:wipe_02:$00
^bg01,file:bg/BG20b,y:360





　もう？　と僕が焦りを覚えてしまうほどだった。歩みが速かったせいか、先端へ到着するのも早かったんだ。





　そこで間が生まれた。ユーシェはよほど正確に把握しているのか、余った時間をポージングに使う。先端でツイと足を見せ、そこから――
^bg01,file:ev/UFJ09A




％v_asa4135
【小倉朝日】
「あ」






^sentence,fade:overlap:1000
^message,show:false
^bg01,file:ev/UFJ09B
^se01,file:足音・ハイヒール02_1,vol:200





　――カツーン。





　と、左足の踵を舞台の先端へ打ちこんだ。





　本当にギリギリだ。あと一歩進めば舞台から落ちている……というよりも、踵以外の靴部分は空中にせり出している。





　ユーシェはきのう僕に告げた言葉通り、他のモデルの誰よりも前へ最後の一歩を踏みだした。
^se01,file:none





　その時、ユーシェが踏みこんだ衝撃のせいか、衣装から外れた飾りつけが舞台の下へ落ちた。





　そこは兄の席の間近だった。舞台のよく見える席で、その首が微かに動く。





　兄は一度床へ視線を向け、その後驚いたような速さで首を舞台上へ向けた。そこにはユーシェが立っている。





　僕のいる舞台袖から顔なんて見えるはずもない。だけど不思議と、ここから兄の口の動きが見えた気がした。





「Ｅｄｅｌｗｅｉｓｓ？」





　それが隣に伝染したのか、舞台前列で頭がちょこちょこと動いた。「エーデルワイス？」





　最前列の言葉が伝染していく。その花の名前を知ったひとたちはパンフレットへ目を向ける。





　学院の用意したパンフレットには、モデルの名前と作品のテーマが書いてあった。ユーシェの衣装のテーマは「美しき我が祖国」。





　衣装に飾られた「ゲンチアナ」。さらに高貴なるブロンド。そして「エーデルワイス」。それらが結びついたとき、全員がピンときたに違いない。





「ああ、彼女はスイス人なんだ」と。





　そして彼らの中で漠然と美しかったその衣装が、意味を理解した美しさに変わった瞬間――
^bg02,file:bg/BG17g,show:false,x:1280,scalex:200,scaley:200






^sentence,fade:rule:500:wipe_01:$00,wait:click:1000
^bg02,file:bg/BG17g,show:true,x:0,time:1000,move:inoutquart
^se01,file:SE204





　再びの大きな拍手が巻きおこった。
^bg02,x:640,scalex:100,scaley:100,time:500





　以前に、北斗さんから言われたことがあった。「故郷をテーマにするなら、我々日本人にもわかりやすくすることです」。





　知名度で言えばこの花は圧倒的だ。かの国の国花。美しき山々に咲く高貴なる白のイメージ。





　純潔を体中に飾ったユーシェは、ようやくひらりとその身を翻す。遅れた時間は、帰りも速い歩調で取りかえすのだろう。
^se01,$fadeout_long





　だけどその最後に、ユーシェは酷いことをした。





　いや、観客に対してはサービスだ。ユーシェが酷いことをしたのは僕に対してだ。






^sentence,fade:rule:500:wipe_09:$00
^bg01,file:ev/UFJ09C
^bg02,file:none





　あの、僕にしか見せなかった素敵な微笑みをウインクと共に会場の全員に与えてしまった。






^se01,file:SE204





　恋人の僕が保証する。あの衣装を着たユーシェに、この大喝采の中であの笑顔を見せられたら、どんな男でも虜にされる。






　悔しい。だから抱きしめよう。ここへ戻ってきたら、思いきり抱きしめて彼女を独り占めしよう。






^sentence,fade:rule:500:wipe_08:$00
^bg02,file:bg/BG17g





　天使のような僕の恋人は、会場中にその小悪魔的な魅力を振りまいて、最後まで堂々とした歩みでこの熱狂を終わらせた。











^message,show:false
^music01,file:none
^se01,$fadeout_long






^sentence,fade:cut
^bg04,$base_bg,file:motion/シャッター縦,show:false,pri:900,blend:normal,rep0:bg/EC01






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,シャッターエンド2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
