; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"蜂蜜☆百合女仆\"|\"11月下旬\""]
[eval exp='global.SceneName = "蜂蜜☆百合女仆"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/y12_01a.ks" target="*MAIN"]
[endif]
[endif]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[stopse buf="3"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg21c.png"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[playse buf=0 storage="data1/ボイス/v_min6875.ogg"]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我已经领悟真谛了——」
[p page="【柳之濑凑】「我已经领悟真谛"]
[playbgm storage="data1/音楽/bgm53.ogg"]
[cm]
不知怎么，凑似乎上位了。
[p page="不知怎么，凑似乎上位了。"]
[playse buf=0 storage="data1/ボイス/v_min6876.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「H就应该开开心心的才是！」
[p page="【柳之濑凑】「H就应该开开心"]
[playse buf=0 storage="data11/ボイス/v_asa4556.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这种想法本身我不反对，为什么现在突然说这事呢？」
[p page="【小仓朝日】「这种想法本身我"]
[faceimg file="朝日/ASA_F_5_0_04"]
[playse buf=0 storage="data1/ボイス/v_min6877.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「因为我想调戏小游，疼爱朝日！」
[p page="【柳之濑凑】「因为我想调戏小"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[cm]
嘛，在我穿着这身行头的时候，我就预想到这样的展开了。
[p page="嘛，在我穿着这身行头的时候，"]
[playse buf=0 storage="data1/ボイス/v_min6878.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「所以今天就开始玩角色扮演吧！我！还对秋叶原这块土地的规矩一概不知，是第一次到女仆咖啡店来的性格恶劣的大哥混混！」
[p page="【柳之濑凑】「所以今天就开始"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[playse buf=0 storage="data11/ボイス/v_asa4557.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「情绪高涨啊……」
[p page="【小仓朝日】「情绪高涨啊……"]
[faceimg file="朝日/ASA_F_5_0_05"]
[playse buf=0 storage="data1/ボイス/v_min6879.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「朝日！本店人气第一女仆！好开始！」
[p page="【柳之濑凑】「朝日！本店人气"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[playse buf=0 storage="data11/ボイス/v_asa4558.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「别说没法阻止，连说些意见的空隙都不给啊」
[p page="【小仓朝日】「别说没法阻止，"]
[faceimg file="朝日/ASA_F_5_0_04"]
[playse buf=0 storage="data1/ボイス/v_min6880.ogg"]
[cm]
[font size=20 color=0xffffff]【混混】[resetfont][r]「喂喂大姐，你是叫女仆来着吧。女仆的话，那就是啥子要求都听从的呗」
[p page="【混混】「喂喂大姐，你是叫女"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[playse buf=0 storage="data1/ボイス/v_min6881.ogg"]
[cm]
[font size=20 color=0xffffff]【混混】[resetfont][r]「给我脱」
[p page="【混混】「给我脱」"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[playse buf=0 storage="data11/ボイス/v_asa4559.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「店长，要不要叫警察来——」
[p page="【小仓朝日】「店长，要不要叫"]
[faceimg file="朝日/ASA_F_5_0_04"]
[playse buf=0 storage="data1/ボイス/v_min6882.ogg"]
[cm]
[font size=20 color=0xffffff]【不混了】[resetfont][r]「这么一来角色扮演就结束了喂！」
[p page="【不混了】「这么一来角色扮演"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"]
[cm]
混混大哥慌慌张张地拉住我，这混混大哥太不争气了。
[p page="混混大哥慌慌张张地拉住我，这"]
[playse buf=0 storage="data1/ボイス/v_min6883.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「小游？这种就是两个人都进角色才有意思啊？要两个人配合才做得成啊？你对于共同生活这件事——」
[p page="【柳之濑凑】「小游？这种就是"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_02.png"]
[cm]
不知为何我被说教了。
[p page="不知为何我被说教了。"]
[playse buf=0 storage="data1/ボイス/v_min6884.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那就改一下设定吧。我是特喜欢下流词汇的饭店的工口店长。朝日是本店人气第一的女仆。这样行吗？」
[p page="【柳之濑凑】「那就改一下设定"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[playse buf=0 storage="data11/ボイス/v_asa4560.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「人气第一是必要条件吗？」
[p page="【小仓朝日】「人气第一是必要"]
[faceimg file="朝日/ASA_F_5_0_04"]
[playse buf=0 storage="data1/ボイス/v_min6885.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「因为这样才够萌啊。好了开始！啊嗯哼嗯哼。小仓君，能过来一下吗」
[p page="【柳之濑凑】「因为这样才够萌"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[playse buf=0 storage="data11/ボイス/v_asa4561.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，店长有何吩咐」
[p page="【小仓朝日】「啊，店长有何吩"]
[faceimg file="朝日/ASA_F_5_0_00"]
[cm]
看上去凑还很乐在其中，我试着配合她看看。
[p page="看上去凑还很乐在其中，我试着"]
[playse buf=0 storage="data1/ボイス/v_min6886.ogg"]
[cm]
[font size=20 color=0xffffff]【店长】[resetfont][r]「你成为本店的人气NO.1，而且自己也很清楚这一点」
[p page="【店长】「你成为本店的人气N"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[playse buf=0 storage="data1/ボイス/v_min6887.ogg"]
[cm]
[font size=20 color=0xffffff]【店长】[resetfont][r]「既然有了人气，那也需要与之相当的觉悟才是。你一直被人追赶，估计就你的立场而言也有许多不安吧。所以我想打烊后给你准备特别的课程」
[p page="【店长】「既然有了人气，那也"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_01.png"]
[playse buf=0 storage="data11/ボイス/v_asa4562.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「明白」
[p page="【小仓朝日】「明白」"]
[faceimg file="朝日/ASA_F_5_0_00"]
[playse buf=0 storage="data1/ボイス/v_min6888.ogg"]
[cm]
[font size=20 color=0xffffff]【店长】[resetfont][r]「学习内容是对待一些比较麻烦的客人的方法。一流的女仆需要一流的接客法。不管什么样的难题，都要从容不迫冷静对待」
[p page="【店长】「学习内容是对待一些"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[playse buf=0 storage="data1/ボイス/v_min6889.ogg"]
[cm]
[font size=20 color=0xffffff]【店长】[resetfont][r]「总而言之，我接下来要扮演一个小混混了」
[p page="【店长】「总而言之，我接下来"]
[playse buf=0 storage="data11/ボイス/v_asa4563.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「又是混混！」
[p page="【小仓朝日】「又是混混！」"]
[faceimg file="朝日/ASA_F_5_0_10"]
[playse buf=0 storage="data1/ボイス/v_min6890.ogg"]
[cm]
[font size=20 color=0xffffff]【混混】[resetfont][r]「给我脱」
[p page="【混混】「给我脱」"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[playse buf=0 storage="data11/ボイス/v_asa4564.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「而且说的话和刚才一个样！」
[p page="【小仓朝日】「而且说的话和刚"]
[faceimg file="朝日/ASA_F_5_0_10"]
[playse buf=0 storage="data1/ボイス/v_min6891.ogg"]
[cm]
[font size=20 color=0xffffff]【混混】[resetfont][r]「我为这个店想了个新的菜单，大姐能不能给我做个看呢」看来今天无论如何都逃不掉这样的展开了……我放弃抵抗，遵从她的意思。
[p page="【混混】「我为这个店想了个新"]
[playse buf=0 storage="data1/ボイス/v_min6892.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那，把裙子掀起来」
[p page="【柳之濑凑】「那，把裙子掀起"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[playse buf=0 storage="data11/ボイス/v_asa4565.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶，现在开始就来真的……？而且连否决权都没有吗？」
[p page="【小仓朝日】「诶，现在开始就"]
[faceimg file="朝日/ASA_F_5_0_05"]
[playse buf=0 storage="data1/ボイス/v_min6893.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘛嘛，就听我的吧。我会让你舒服的，来坐下」总之，先在凑的劝说下坐在了椅子上。
[p page="【柳之濑凑】「嘛嘛，就听我的"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min19a.png"]
[stopbgm]
[qlie tag="savefilter" arg="1"]
[playse buf=0 storage="data1/ボイス/v_min6894.ogg"]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「好了，那么，我装扮一下」
[p page="【柳之濑凑】「好了，那么，我"]
[playbgm storage="data1/音楽/bgm42.ogg"]
[playse storage="data5/効果音/se137.ogg" buf="1"]
[playse buf=0 storage="data11/ボイス/v_asa4566.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「你在干啥！？」凑不知道从哪里拿出一个装有新鲜奶油的挤奶油袋，开始对我身体的一部分装扮起来。
[p page="【小仓朝日】「你在干啥！？」"]
[stopse buf="1"]
[cm]
而且不仅是新鲜奶油，连巧克力笔，巧克力喷罐都准备齐全了，完全是一心玩到底的样子。
[p page="而且不仅是新鲜奶油，连巧克力"]
[playse buf=0 storage="data1/ボイス/v_min6895.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「其实今天，我认识的一个大妈似乎因为买的材料太多了，所以分给我了一点」
[p page="【柳之濑凑】「其实今天，我认"]
[playse buf=0 storage="data11/ボイス/v_asa4567.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不要啊……浪费食物可不好啊？」
[p page="【小仓朝日】「不要啊……浪费"]
[playse buf=0 storage="data1/ボイス/v_min6896.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不会浪费，我会全部都舔干净的」
[p page="【柳之濑凑】「不会浪费，我会"]
[playse buf=0 storage="data11/ボイス/v_asa4568.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」是这个问题吗，这……
[p page="【小仓朝日】「…………」是这"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min19b.png"]
[playse buf=0 storage="data1/ボイス/v_min6897.ogg"]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「好，我开动了，我舔」
[p page="【柳之濑凑】「好，我开动了，"]
[msgshow]
[playse buf=0 storage="data11/ボイス/v_asa4569.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔」嗯……虽然行为本身我不能太赞同，但被舔着真的很舒服……
[p page="【小仓朝日】「唔」嗯……虽然"]
[playse buf=0 storage="data1/ボイス/v_min6898.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呀，这主意还不错啊？我之前就一直觉得这玩意不怎么好舔来着！」
[p page="【柳之濑凑】「呀，这主意还不"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min19a.png"]
[playse buf=0 storage="data1/ボイス/v_min6899.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这么做的话大脑就会很兴奋吧。我再涂一次」
[p page="【柳之濑凑】「这么做的话大脑"]
[playse buf=0 storage="data11/ボイス/v_asa4570.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔，这真不道德。还是不要了吧……」
[p page="【小仓朝日】「唔，这真不道德"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min19b.png"]
[playse buf=0 storage="data1/ボイス/v_min6900.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯……舔」
[p page="【柳之濑凑】「嗯……舔」"]
[playse buf=0 storage="data11/ボイス/v_asa4571.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯」好舒服……
[p page="【小仓朝日】「嗯」好舒服……"]
[playse buf=0 storage="data1/ボイス/v_min6901.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唉喽……噼加，唉喽……嗯，啾唔……唉喽，嗯，唉喽」
[p page="【柳之濑凑】「唉喽……噼加，"]
[playse buf=0 storage="data1/ボイス/v_min6902.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哇哈，好甜……唉喽，唉喽，呸咯……唉喽，啾唔……唉喽」
[p page="【柳之濑凑】「哇哈，好甜……"]
[playse buf=0 storage="data1/ボイス/v_min6903.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯哼哼……最初否定这种玩法的朝日酱，露出很舒服的表情了啊？是不是？」
[p page="【柳之濑凑】「嗯哼哼……最初"]
[playse buf=0 storage="data11/ボイス/v_asa4572.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「又是新角色？这次是啥？」
[p page="【小仓朝日】「又是新角色？这"]
[playse buf=0 storage="data1/ボイス/v_min6904.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「如果舒服就老老实实说出来，这样我会让你更舒服的哦？来吧，呸喽呸喽」
[p page="【柳之濑凑】「如果舒服就老老"]
[playse buf=0 storage="data11/ボイス/v_asa4573.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔……凑是不是熟练了？」
[p page="【小仓朝日】「唔……凑是不是"]
[playse buf=0 storage="data1/ボイス/v_min6905.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「因为我做了好多次了啊。小游感到舒服的地方也都知道了。嗯，唉喽……唉喽唉喽，噜喽喽……唉喽」
[p page="【柳之濑凑】「因为我做了好多"]
[playse buf=0 storage="data1/ボイス/v_min6906.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唉喽嗯，唉喽……唉喽，噜喽喽……唉喽，唉喽，嗯，唉喽……鲜奶油，好像不够用了」
[p page="【柳之濑凑】「唉喽嗯，唉喽…"]
[playse buf=0 storage="data11/ボイス/v_asa4574.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……那现在已经是普通玩法了？」太好了……虽然很舒服，但一直都玩些不正常的可能会上瘾的……嘛生奶油这种容易变质的食物也不是一直都能备着的。
[p page="【小仓朝日】「啊……那现在已"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min19c.png"]
[playse buf=0 storage="data1/ボイス/v_min6907.ogg"]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「好，接下来是蜂蜜嘉年华了！噼哈——！」
[p page="【柳之濑凑】「好，接下来是蜂"]
[msgshow]
[playse storage="data5/効果音/se137.ogg" buf="1"]
[playse buf=0 storage="data11/ボイス/v_asa4575.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「喂喂！？」这次我身体的一部分被糖色盖住了。
[p page="【小仓朝日】「喂喂！？」这次"]
[stopse buf="1"]
[playse buf=0 storage="data11/ボイス/v_asa4576.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，不要啊，蜂蜜嘉年华这种就算了吧……」
[p page="【小仓朝日】「不，不要啊，蜂"]
[playse buf=0 storage="data1/ボイス/v_min6908.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「Honey——Sunrise·Festival的开场！」
[p page="【柳之濑凑】「Honey——"]
[playse buf=0 storage="data11/ボイス/v_asa4577.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不要说英语了……」
[p page="【小仓朝日】「不要说英语了…"]
[playse buf=0 storage="data1/ボイス/v_min6909.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「小游的性欲到底在哪里？到底做什么才好呢？应该是蜂蜜吧？一般都是这个吧？应该会高兴的吧？」
[p page="【柳之濑凑】「小游的性欲到底"]
[playse buf=0 storage="data11/ボイス/v_asa4578.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「一般的就行了」
[p page="【小仓朝日】「一般的就行了」"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min19d.png"]
[playse buf=0 storage="data1/ボイス/v_min6910.ogg"]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唉喽嗯」
[p page="【柳之濑凑】「唉喽嗯」"]
[cm]
[playse buf=0 storage="data11/ボイス/v_asa4579.ogg"]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哇啊……」像顺滑液一样的液体包裹着的舌头，这感觉很滑腻。
[p page="【小仓朝日】「哇啊……」像顺"]
[playse buf=0 storage="data1/ボイス/v_min6911.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唉喽……唉喽哦，啾啵……啊哈哈，好甜啊。唉喽哦……嗯唔，唉喽……」
[p page="【柳之濑凑】「唉喽……唉喽哦"]
[playse buf=0 storage="data1/ボイス/v_min6912.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呸喽，唉喽……嗯啾唔……唉喽，唉喽，唉喽……啾啵」
[p page="【柳之濑凑】「呸喽，唉喽……"]
[playse buf=0 storage="data11/ボイス/v_asa4580.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……唔，唔……虽然，很舒服……」
[p page="【小仓朝日】「哈……唔，唔…"]
[playse buf=0 storage="data1/ボイス/v_min6913.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「而且因为是蜂蜜，所以还有让皮肤柔滑的效果」
[p page="【柳之濑凑】「而且因为是蜂蜜"]
[playse buf=0 storage="data11/ボイス/v_asa4581.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这种地方皮肤柔滑有什么意义……停下来啊」
[p page="【小仓朝日】「这种地方皮肤柔"]
[playse buf=0 storage="data1/ボイス/v_min6914.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊哈哈。抱歉，你用这么可爱的表情说停手，就像以前的小游一样」
[p page="【柳之濑凑】「啊哈哈。抱歉，"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min19c.png"]
[playse buf=0 storage="data1/ボイス/v_min6915.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「所以起的是反效果啊。简直想让人更加疼爱你啊」又把蜂蜜浇上去了……这家伙完全没有停手的打算。
[p page="【柳之濑凑】「所以起的是反效"]
[playse buf=0 storage="data11/ボイス/v_asa4582.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不过是不是做出反应的我也有责任啊。嗯。我明白了我承认。这很舒服」
[p page="【小仓朝日】「不过是不是做出"]
[playse buf=0 storage="data1/ボイス/v_min6916.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「太好了小游承认了！那我可得让你好好爽爽，期待一下吧」
[p page="【柳之濑凑】「太好了小游承认"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min19d.png"]
[playse buf=0 storage="data1/ボイス/v_min6917.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嘞喽……嗯，嘞喽……」
[p page="【柳之濑凑】「嘞喽……嗯，嘞"]
[playse buf=0 storage="data11/ボイス/v_asa4583.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯……好舒服」
[p page="【小仓朝日】「嗯……好舒服」"]
[playse buf=0 storage="data1/ボイス/v_min6918.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈，哈啊……嘞喽……嗯啾，嘞喽……嘞喽」
[p page="【柳之濑凑】「哈，哈啊……嘞"]
[playse buf=0 storage="data1/ボイス/v_min6919.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾，啾，咯喽……咯喽，咯喽……嗯唔，咯喽……哈，哈……嗯啾」
[p page="【柳之濑凑】「啾，啾，咯喽…"]
[playse buf=0 storage="data1/ボイス/v_min6920.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唉喽，嗯，唉喽，嗯嗯……美味……好甜……嘿嘿」
[p page="【柳之濑凑】「唉喽，嗯，唉喽"]
[playse buf=0 storage="data11/ボイス/v_asa4584.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「凑一直都在努力让我开心的」
[p page="【小仓朝日】「凑一直都在努力"]
[playse buf=0 storage="data1/ボイス/v_min6921.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「是吗？我一直都是这样的哦」
[p page="【柳之濑凑】「是吗？我一直都"]
[playse buf=0 storage="data1/ボイス/v_min6922.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「其实也没有想太多，既然已经住在一起了就开心地过每一天吧……」
[p page="【柳之濑凑】「其实也没有想太"]
[playse buf=0 storage="data11/ボイス/v_asa4585.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，每天」
[p page="【小仓朝日】「嗯，每天」"]
[playse buf=0 storage="data1/ボイス/v_min6923.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「每天……从此一直都在一起。每天都要过得开心点」
[p page="【柳之濑凑】「每天……从此一"]
[playse buf=0 storage="data1/ボイス/v_min6924.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「谢谢你小游。谢谢你和我在一起。真的」到刚才为止一直笑嘻嘻的凑突然停下来了。
[p page="【柳之濑凑】「谢谢你小游。谢"]
[playse buf=0 storage="data1/ボイス/v_min6925.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊……为啥说这些有些忧郁的话题呢……也不算是了。只是说每天都快乐的生活而已啊」
[p page="【柳之濑凑】「啊……为啥说这"]
[playse buf=0 storage="data11/ボイス/v_asa4586.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「说起来我也曾梦想着每天快乐地生活的」
[p page="【小仓朝日】「说起来我也曾梦"]
[playse buf=0 storage="data1/ボイス/v_min6926.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶？」
[p page="【柳之濑凑】「诶？」"]
[playse buf=0 storage="data11/ボイス/v_asa4587.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「本来遗书都写好了。能和凑在一起真的太好了。真的，每天都很快乐」
[p page="【小仓朝日】「本来遗书都写好"]
[playse buf=0 storage="data1/ボイス/v_min6927.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「喂，身上吐了这么多蜂蜜在说些什么啊」
[p page="【柳之濑凑】「喂，身上吐了这"]
[playse buf=0 storage="data1/ボイス/v_min6928.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「什么啊，你是计划缓和气氛让我中途停下来吧。切，差点就中你的计了。就这么讨厌蜂蜜吗？」
[p page="【柳之濑凑】「什么啊，你是计"]
[playse buf=0 storage="data11/ボイス/v_asa4588.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯，是不怎么喜欢。只是被凑弄上去的时候一点都不讨厌，不过鲜奶油和蜂蜜还是算了吧」
[p page="【小仓朝日】「嗯，是不怎么喜"]
[playse buf=0 storage="data1/ボイス/v_min6929.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「还亏我特地准备了以为小游会喜欢的东西」
[p page="【柳之濑凑】「还亏我特地准备"]
[playse buf=0 storage="data11/ボイス/v_asa4589.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我倒是想问问你怎么会觉得我喜欢这些东西的……」
[p page="【小仓朝日】「我倒是想问问你"]
[playse buf=0 storage="data1/ボイス/v_min6930.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我生气了。接下来我要认真欺负你你就看着吧！」凑把蜂蜜瓶子丢走，然后一点一点地钻到我两脚间。明显就是想做到最后。既然如此，我也，嗯，就让凑帮我做吧。我的恋人如此可爱。
[p page="【柳之濑凑】「我生气了。接下"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min20a.png"]
这次凑像是要把剩下的蜂蜜舔完一样，一口含了进去。
[p page="这次凑像是要把剩下的蜂蜜舔完"]
[msgshow]
[cm]
舌头缠绕舔舐。虽然刚才是开玩笑的，但凑真的很熟练。
[p page="舌头缠绕舔舐。虽然刚才是开玩"]
[playse buf=0 storage="data1/ボイス/v_min6931.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唉喽……啾」
[p page="【柳之濑凑】「唉喽……啾」"]
[playse buf=0 storage="data1/ボイス/v_min6932.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯——唉喽唉喽唉喽……唉喽……啾，啾啪」
[p page="【柳之濑凑】「嗯——唉喽唉喽"]
[playse buf=0 storage="data1/ボイス/v_min6933.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯唔……啾啪，啾噗，啾噗……嗯啾……呼哈」
[p page="【柳之濑凑】「嗯唔……啾啪，"]
[playse buf=0 storage="data1/ボイス/v_min6934.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哈啊……嗯果然舔甜的东西的时候舌头的缠绕得更紧了吧？我觉得这是个好主意的」
[p page="【柳之濑凑】「哈啊……嗯果然"]
[playse buf=0 storage="data11/ボイス/v_asa4590.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「你最开始绝对不是这么想的吧？只是带着玩玩的心态的吧？」
[p page="【小仓朝日】「你最开始绝对不"]
[playse buf=0 storage="data1/ボイス/v_min6935.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哼，小游你怎么了嘛。摆出一副朝日的样子」
[p page="【柳之濑凑】「哼，小游你怎么"]
[playse buf=0 storage="data11/ボイス/v_asa4591.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我明明就是朝日啊」
[p page="【小仓朝日】「我明明就是朝日"]
[playse buf=0 storage="data1/ボイス/v_min6936.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「在我还不知道这个人身份的时候，觉得这个人太可爱了，将来一定能找到优秀的对象的，现在想起来，真是羞愧得要死了」
[p page="【柳之濑凑】「在我还不知道这"]
[playse buf=0 storage="data11/ボイス/v_asa4592.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我倒是没想到自己会被人这么想，有这回事？」
[p page="【小仓朝日】「我倒是没想到自"]
[playse buf=0 storage="data1/ボイス/v_min6937.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「你看你来这里都这么受男生欢迎？被男生告白了多少次？被女孩子告白了多少次？」
[p page="【柳之濑凑】「你看你来这里都"]
[playse buf=0 storage="data11/ボイス/v_asa4593.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真的不能比啊……」用客观的数字比较就一目了然。
[p page="【小仓朝日】「真的不能比啊…"]
[playse buf=0 storage="data1/ボイス/v_min6938.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「能独占这么有人气的女孩子，我真是幸福。来小游，叫两声」
[p page="【柳之濑凑】「能独占这么有人"]
[playse buf=0 storage="data11/ボイス/v_asa4594.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「绝对不要」
[p page="【小仓朝日】「绝对不要」"]
[playse buf=0 storage="data1/ボイス/v_min6939.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「那我就让你叫。阿姆……啾噗，啾……」
[p page="【柳之濑凑】「那我就让你叫。"]
[playse buf=0 storage="data11/ボイス/v_asa4595.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔……嗯，哈啊……」总觉得被诱导到了奇怪的地方。声音……应该是不太发的吧？虽然凑经常叫得很响，但我不知道别人是不是这样，也不知道出声本身是不是正常。
[p page="【小仓朝日】「唔……嗯，哈啊"]
[playse buf=0 storage="data1/ボイス/v_min6940.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾呼，啾，啾噜噜……啾啪，嗯啾，啾……啾噜，啾啪」
[p page="【柳之濑凑】「啾呼，啾，啾噜"]
[playse buf=0 storage="data1/ボイス/v_min6941.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啪，啵啾，嗯啾噜噜……啾噗，啾噜，嗯啾噜……啾噗嗯！」
[p page="【柳之濑凑】「啾啪，啵啾，嗯"]
[playse buf=0 storage="data11/ボイス/v_asa4596.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「唔……」好舒服……从刚才开始一直在被舔，已然兴奋起来了。
[p page="【小仓朝日】「唔……」好舒服"]
[playse buf=0 storage="data1/ボイス/v_min6942.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哇啊……朝日露出这么寂寞的表情，真的像是和女孩子做一样。原来蕾丝和百合是这样的感觉的啊」即使在说着话，凑也在用手上下摩擦着我身体的那里。
[p page="【柳之濑凑】「哇啊……朝日露"]
[playse buf=0 storage="data1/ボイス/v_min6943.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「朝日这个表情，应该有很多人想看上一眼的吧」
[p page="【柳之濑凑】「朝日这个表情，"]
[playse buf=0 storage="data11/ボイス/v_asa4597.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不要说了……真的会伤心的」
[p page="【小仓朝日】「不要说了……真"]
[playse buf=0 storage="data1/ボイス/v_min6944.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊啊，抱歉抱歉。我的倾向也有些奇怪了。那么，继续帮你做」再一次把我身体的那里含到嘴里，把我追逼到了高潮的临界点。
[p page="【柳之濑凑】「啊啊，抱歉抱歉"]
[playse buf=0 storage="data11/ボイス/v_asa4598.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈啊……」
[p page="【小仓朝日】「哈，哈啊……」"]
[playse buf=0 storage="data1/ボイス/v_min6945.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯啾！啾噜！啾啵，嗯啾……咯喽喽喽……咯喽喽喽，咯喽，啾噜！」
[p page="【柳之濑凑】「嗯啾！啾噜！啾"]
[playse buf=0 storage="data1/ボイス/v_min6946.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啵，啾啵，嗯啾！嗯啾呜呜……啾啪，啾啵，嗯啾！」
[p page="【柳之濑凑】「啾啵，啾啵，嗯"]
[playse buf=0 storage="data1/ボイス/v_min6947.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啪，啾噜……啾噗！啾，啾噜，啾啪，啾啵……嗯啾唔！」
[p page="【柳之濑凑】「啾啪，啾噜……"]
[playse buf=0 storage="data11/ボイス/v_asa4599.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，要，要射了……！」
[p page="【小仓朝日】「啊，要，要射了"]
[playse buf=0 storage="data1/ボイス/v_min6948.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啵！啾啵！啾啵嗯！啾啵，啾啵！啾啵嗯！」
[p page="【柳之濑凑】「啾啵！啾啵！啾"]
[cm]
[layopt layer=13 page=fore visible=false]
[cm]
[layopt layer=13 page=fore visible=false]
[playse buf=0 storage="data11/ボイス/v_asa4600.ogg"]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呀——哈啊啊……唔！」
[p page="【小仓朝日】「呀——哈啊啊…"]
[cm]
[layopt layer=13 page=fore visible=false]
[cm]
[layopt layer=13 page=fore visible=false]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min20b.png"]
[playse buf=0 storage="data11/ボイス/v_asa4601.ogg"]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呼啊啊啊……啊啊啊啊啊……！」
[p page="【小仓朝日】「呼啊啊啊……啊"]
[playse buf=0 storage="data1/ボイス/v_min6949.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯姆！？嗯唔！嗯唔，嗯唔唔……嗯，咕嘟……呼哈……呼……」
[p page="【柳之濑凑】「嗯姆！？嗯唔！"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[playse buf=0 storage="data1/ボイス/v_min6950.ogg"]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼呼……哈哈哈哈……太棒了……一下子就让朝日发出叫声了」
[p page="【柳之濑凑】「呼呼……哈哈哈"]
[cm]
[msgshow]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg21c.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_04"]
凑就这样看着露出一脸享受的表情的我。因为太过丢脸，我真心是不愿意承认。没错，我刚没出过声。
[p page="凑就这样看着露出一脸享受的表"]
[playse buf=0 storage="data11/ボイス/v_asa4602.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不是哦。刚才，刚才只是面前有只蚊子飞过来有些惊讶了而已」
[p page="【小仓朝日】「不是哦。刚才，"]
[faceimg file="朝日/ASA_F_5_0_20"]
[playse buf=0 storage="data1/ボイス/v_min6951.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「诶，不是吧？」
[p page="【柳之濑凑】「诶，不是吧？」"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_07"]
[playse buf=0 storage="data11/ボイス/v_asa4603.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真的。所以完全不是被凑弄出来的」
[p page="【小仓朝日】「真的。所以完全"]
[faceimg file="朝日/ASA_F_5_0_01"]
[cm]
我装傻否认着。承认这点的话，感觉就像是自己的心被侵犯一样。
[p page="我装傻否认着。承认这点的话，"]
[playse buf=0 storage="data1/ボイス/v_min6952.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「话说，冬天根本不可能有蚊子啊？」
[p page="【柳之濑凑】「话说，冬天根本"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_05"]
[playse buf=0 storage="data11/ボイス/v_asa4604.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「有啊。一年就见一回。超高速飞的」
[p page="【小仓朝日】「有啊。一年就见"]
[faceimg file="朝日/ASA_F_5_0_09"]
[playse buf=0 storage="data1/ボイス/v_min6953.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「哇啊，朝日居然说得这么一本正经……明明在公馆里绝对不会这么样子的」
[p page="【柳之濑凑】「哇啊，朝日居然"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_09"]
[playse buf=0 storage="data11/ボイス/v_asa4605.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哼——」
[p page="【小仓朝日】「哼——」"]
[faceimg file="朝日/ASA_F_5_0_03"]
[cm]
但那也只是投下了新的战斗的火种而已。
[p page="但那也只是投下了新的战斗的火"]
[playse buf=0 storage="data1/ボイス/v_min6954.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「明白了……那就再来一回」
[p page="【柳之濑凑】「明白了……那就"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_01"]
[playse buf=0 storage="data11/ボイス/v_asa4606.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……」
[p page="【小仓朝日】「诶……」"]
[faceimg file="朝日/ASA_F_5_0_16"]
[playse buf=0 storage="data1/ボイス/v_min6955.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「再来一回。如果这次朝日你不发声的话就算你赢」
[p page="【柳之濑凑】「再来一回。如果"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_05"]
[playse buf=0 storage="data11/ボイス/v_asa4607.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真是……」
[p page="【小仓朝日】「真是……」"]
[faceimg file="朝日/ASA_F_5_0_35"]
[cm]
还来吗。明明刚射完，还很敏感呢。
[p page="还来吗。明明刚射完，还很敏感"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min20c.png"]
[playse buf=0 storage="data1/ボイス/v_min6956.ogg"]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啵！啾啵！啾噜，嗯啾！啾噜，啾噜噜！」
[p page="【柳之濑凑】「啾啵！啾啵！啾"]
[msgshow]
[playse buf=0 storage="data11/ボイス/v_asa4608.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「咿！我、我说了不行……不要，凑，等等……唔！哇，啊！」
[p page="【小仓朝日】「咿！我、我说了"]
[playse buf=0 storage="data1/ボイス/v_min6957.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼……啾噗！啾噗，啾喽！嗯啾，啾，哈……嗯啾喽！啾啪！」
[p page="【柳之濑凑】「呼……啾噗！啾"]
[playse buf=0 storage="data11/ボイス/v_asa4609.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「抱，抱歉，还是不行……哈，不……！嗯要……嗯嗯」
[p page="【小仓朝日】「抱，抱歉，还是"]
[playse buf=0 storage="data1/ボイス/v_min6958.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯呼……啾啵啾啵啾啵！嗯啾，啾，啾啪！」
[p page="【柳之濑凑】「嗯呼……啾啵啾"]
[playse buf=0 storage="data11/ボイス/v_asa4610.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，不，抱歉，抱歉……哈，哈啊，嗯……啊」
[p page="【小仓朝日】「哈，不，抱歉，"]
[playse buf=0 storage="data1/ボイス/v_min6959.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾噗！啾噗！啾噜……唉喽唉喽……嗯啾，啾」
[p page="【柳之濑凑】「啾噗！啾噗！啾"]
[playse buf=0 storage="data1/ボイス/v_min6960.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啵，啾噜，嗯啾……啾啪，啾啵，嗯啾」
[p page="【柳之濑凑】「啾啵，啾噜，嗯"]
[playse buf=0 storage="data11/ボイス/v_asa4611.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不行……声音停不下……所以，等等……」
[p page="【小仓朝日】「不行……声音停"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min20d.png"]
[playse buf=0 storage="data1/ボイス/v_min6961.ogg"]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「唔……呼啊，咦，投降了？朝日，居然投降了耶」
[p page="【柳之濑凑】「唔……呼啊，咦"]
[msgshow]
[playse buf=0 storage="data11/ボイス/v_asa4612.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但这，我输的条件很明显，凑输的要素却是没有的吧……不行，这根本赢不了……」身体使不上劲，我慢慢放弃抵抗的时候，凑眼睛突然闪闪发光。诶……不是吧，明明我都投降了……？
[p page="【小仓朝日】「但这，我输的条"]
[playse buf=0 storage="data1/ボイス/v_min6962.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「朝日真可爱啊……这可是，即使女的也会迷上你啊。我本来还以为自己是性取向正常的，有些怪啊，啊哈哈……」
[p page="【柳之濑凑】「朝日真可爱啊…"]
[playse buf=0 storage="data11/ボイス/v_asa4613.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呃，嗯……既然迷上我了就放过我行吗？」
[p page="【小仓朝日】「呃，嗯……既然"]
[playse buf=0 storage="data1/ボイス/v_min6963.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「但是刚才一直都在说谎，必须得惩罚一下」
[p page="【柳之濑凑】「但是刚才一直都"]
[playse buf=0 storage="data1/ボイス/v_min6964.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「所以现在我要把手指伸进去」
[p page="【柳之濑凑】「所以现在我要把"]
[playse buf=0 storage="data11/ボイス/v_asa4614.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「住手！」但是凑的行动非常快。不是那种拖拖拉拉让人欲罢不能的样子，而是秒杀的那种神速，把自己的唾液涂到了我的后面。
[p page="【小仓朝日】「住手！」但是凑"]
[playse buf=0 storage="data1/ボイス/v_min6965.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「没关系没关系，放心前面也会给你弄的」
[p page="【柳之濑凑】「没关系没关系，"]
[playse buf=0 storage="data11/ボイス/v_asa4615.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶，等等，舔上去很紧的，所以明明让你住手的……嗯！」一滑。凑的手指侵入了我的体内。
[p page="【小仓朝日】「诶，等等，舔上"]
[playse buf=0 storage="data1/ボイス/v_min6966.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呜哇……小游的里面，好暖和……」
[p page="【柳之濑凑】「呜哇……小游的"]
[playse buf=0 storage="data11/ボイス/v_asa4616.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜呜，呜……从来没有想过会被凑做这种事情……」
[p page="【小仓朝日】「呜呜，呜……从"]
[playse buf=0 storage="data1/ボイス/v_min6967.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呀，抱歉，看到朝日的脸不由得就觉醒了来着。但是没关系，我只给朝日做这种事情而已」
[p page="【柳之濑凑】「呀，抱歉，看到"]
[playse buf=0 storage="data11/ボイス/v_asa4617.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我是男的」
[p page="【小仓朝日】「我是男的」"]
[playse buf=0 storage="data1/ボイス/v_min6968.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这样啊，男孩子吗。那半途而废，朝日应该也很不爽，我帮你做到最后吧」已经够了……但我觉得自己只能说「没关系没关系」，所以还是放弃了抵抗。
[p page="【柳之濑凑】「这样啊，男孩子"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min20c.png"]
[playse buf=0 storage="data1/ボイス/v_min6969.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啵！嗯啾，啾啪！啾呜呜，嗯啾……啾啵，嗯啾噜！」
[p page="【柳之濑凑】「啾啵！嗯啾，啾"]
[playse buf=0 storage="data1/ボイス/v_min6970.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯啾！啾呜呜……嗯？啾啪，啾……嗯呼呼，虽然有些累但是还是很带感啊」
[p page="【柳之濑凑】「嗯啾！啾呜呜…"]
[playse buf=0 storage="data1/ボイス/v_min6971.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾噜，啾啪，啾唔，嗯啾……啾，嗯啾，啾叭，啾叭！」
[p page="【柳之濑凑】「啾噜，啾啪，啾"]
[playse buf=0 storage="data11/ボイス/v_asa4618.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈啊……啊，呼啊……又，又要……」慢慢渗上来的射精感。手已经使不上劲，我只能不断发出娇喘声。
[p page="【小仓朝日】「哈，哈啊……啊"]
[playse buf=0 storage="data1/ボイス/v_min6972.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾噗！啾啵！啾噜！啾噜噜……嗯啾！」
[p page="【柳之濑凑】「啾噗！啾啵！啾"]
[playse buf=0 storage="data11/ボイス/v_asa4619.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，不，不行了……哈，哈啊，嗯，咕……！」
[p page="【小仓朝日】「哈，不，不行了"]
[playse buf=0 storage="data1/ボイス/v_min6973.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啪！啾啵！啾啪，啾啪，啾噜噜」
[p page="【柳之濑凑】「啾啪！啾啵！啾"]
[playse buf=0 storage="data1/ボイス/v_min6974.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啾啵！啾噗噗！啾噜噜！啾唔唔！」
[p page="【柳之濑凑】「啾啵！啾噗噗！"]
[cm]
[layopt layer=13 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min20d.png"]
[playse buf=0 storage="data11/ボイス/v_asa4620.ogg"]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「射、射了……啊，呼啊啊啊啊啊！」冲击的瞬间，我懊悔自己（第二次）让凑看到了自己本世纪罕见的享受的表情。
[p page="【小仓朝日】「射、射了……啊"]
[cm]
[layopt layer=13 page=fore visible=false]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min20e.png"]
[layopt layer=13 page=fore visible=false]
[playse buf=0 storage="data11/ボイス/v_asa4621.ogg"]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呀，嗯！嗯，呀啊……！啊，啊啊啊啊啊！」
[p page="【小仓朝日】「呀，嗯！嗯，呀"]
[playse buf=0 storage="data1/ボイス/v_min6975.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「咕嘟……啾噜噜……咕嘟！咕嘟，咕嘟……咕嘟嗯……啾……」凑吸吮已经第二次超过临界点的我的部分，直到把最后一滴抽了出来。
[p page="【柳之濑凑】「咕嘟……啾噜噜"]
[playse buf=0 storage="data1/ボイス/v_min6976.ogg"]
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「呼啊……朝日，这次量怎么这么少？」
[p page="【柳之濑凑】「呼啊……朝日，"]
[playse buf=0 storage="data11/ボイス/v_asa4622.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这当然了……已经不行了……」
[p page="【小仓朝日】「这当然了……已"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
不如说一时半会不行了……即使明天凑要求再来，只能对不起了……
[p page="不如说一时半会不行了……即使"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg21c.png"]
[qlie tag="savefilter" arg="0"]
[playse buf=0 storage="data1/ボイス/v_min6977.ogg"]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「朝日，能做我的女朋友吗？」
[p page="【柳之濑凑】「朝日，能做我的"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_14"]
[playse buf=0 storage="data11/ボイス/v_asa4623.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「凑大人一直都是我的朋友……」
[p page="【小仓朝日】「凑大人一直都是"]
[faceimg file="朝日/ASA_F_5_0_06"]
[cm]
被凑做了人生第三次的告白，但这次我只能敬谢不敏了。
[p page="被凑做了人生第三次的告白，但"]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[cm]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/y12_01a.ks" target="*MAIN"]
