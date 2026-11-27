# R022 杩涘睍锛堝甫鏃堕棿涓庣敓浜?diff锛?
浠诲姟锛歚docs/t3-collab/R022-task-dsh-2026-11-28.md`锛涜韩浠戒笌瀹屾暣缁撹瑙?`R022-report-2026-11-28.md`銆?
## 2026-11-27 22:05鈥?2:25 +08 鈥?G0 涓庤鍏?
- 閲嶈鏍?瀹¤ AGENTS銆丼TATE銆乧ollab state銆丷021 review/report/evidence銆丷018 artifacts銆丷022 浠诲姟涓庢巿鏉冿紱纭鍞竴 writer銆佹埅姝?02:30銆丟PU 榛樿 false銆?- repo HEAD `4b2d042`锛堜换鍔″熀绾匡級锛沶ative HEAD `7d91ba56`锛岀敤鎴?dirty 鍘熸牱淇濈暀锛涙湰杞彧鏀?`common/visual/tsuki_title_gpu_gl.h`銆?- 鍏抽敭鍙戠幇锛歊021 鐨?6 pose `capture-ops.txt` 鍏ㄤ负 LAYER銆? PETAL锛沗t0_0.bmp` 鏄?1280脳720 鍏ㄩ粦涓?alpha=255锛岃瘉鏄?dump/ BMP 瀵煎嚭涓㈢湡瀹?alpha锛涗笉鑳戒綔涓哄叚 pose 绛変环鏁版嵁銆?
## 22:25鈥?2:40 鈥?鐪熷疄寮曟搸閫?op oracle

- 鐢ㄥ師鐗?`tvpwin32.exe`锛坄9228F501鈥锛岄潤闊筹級杩愯 TJS 澶瑰叿锛岀敓鎴?7 涓湡瀹炴簮鍥?娣峰悎 oracle锛?00脳160锛夛紝婧愬浘鐢ㄧ湡瀹?P_Sakura 瀛愮汗鐞?`petalsrc0.bmp`锛?9脳66锛夈€?- 鍚屼竴娆¤繍琛屾妸寮曟搸鍔犺浇鍚庣殑婧愬眰鍐嶅瓨 BMP锛屼笌鍘熸枃浠堕€愬瓧鑺傜浉鍚岋紙鎺掗櫎婧愯鏀瑰啓锛夈€?- 鍛戒护 `py -3.14 -X utf8 .local/r022-oracle/run_oracle.py`锛宔xit 0锛沷racle 鍦?`tsuki-krkr-audit/r019-work/run/r022-op-oracle/r022/`銆?
## 22:40鈥?3:00 鈥?鐢熶骇 shader 淇涓庣湡瀹?GL 瀵规瘮

- 鐢熶骇 diff锛坄tsuki_title_gpu_gl.h`锛宐efore `0BCCCAE2鈥 鈫?after `C119C4C4鈥锛夛細
  1) `fetchU` 鏀?`texelFetch`锛堝師褰掍竴鍖?`texture()` 瀵归潪 1脳1 婧愬叏鍙栭敊 texel锛夛紱
  2) alpha=255/0 鍒嗘敮涓庣洰鏍?alpha 淇濈暀锛?  3) add/mul/screen 鐢?opacity/鍘熷 src锛堜笉涔樻簮 alpha锛夛紝琛?screen `~s`锛?  4) present 杈撳嚭 `(b,g,r,1.0)`銆?- 鐪熷疄妗岄潰 GL锛圙TX 1650 Ti / OpenGL 4.6锛夋墽琛屽悓涓€鐢熶骇澶达細7 鐢ㄤ緥銆?4 draws銆? GL errors銆?- 瀵规瘮缁撴灉锛歝1 copy銆乧3 alpha128銆乧5 add銆乧6 mul銆乧7 screen **瀹屾暣 RGBA 0 宸紓**锛沜2 alpha255 娈嬪樊 365/5214锛埪?锛屽叏涓烘簮 alpha=255 鐨?CPU 鍚戦噺灏?C 鏍囬噺璺緞宸級锛沜4 鏃嬭浆浠垮皠 2547/32000锛堟渶澶?223锛岃竟缂橀噰鏍凤級銆?- 娈嬪樊瀹氫綅鏁版嵁锛歚.local/r022-oracle/compare.txt`銆乣diff2b.py`銆乣diff4*.py`锛泃x/ty 卤1 鐨?25 缁勬壂鎻忎笌 +0.5 婧愬亸绉昏瘯楠屽潎鏈敼鍠?c4锛堝凡鍥為€€锛夈€?
## 23:00鈥?3:10 鈥?Android 澧為噺缂栬瘧

- `ninja -C .../4l2q2265/arm64-v8a krkrz` exit 0锛沗libkrkrz.so` 98,275,176 B / `83F97693鈥锛堝疄楠屽簱锛岄潪 v35锛屼笉瑁呭寘锛夈€?- 鏈?clean銆佹湭鍏ㄩ噺銆佹湭鎹㈠叏灞€ flags锛涘叾浠?native 鏂囦欢鏈敼銆?
## 23:10鈥?3:30 鈥?缁撹涓庨樆濉?
- G2锛堝叚 pose 鐪熷疄鏈夊簭 op/PETAL锛変笌 G3锛堝畬鏁村洖閫€锛?*not_run**锛氭湰鏈轰富鏈哄紩鎿庢槸 2017 鍘熺増浜岃繘鍒讹紙鏃犳湰椤圭洰 native 绗﹀彿銆佹棤 Windows 鏋勫缓鏍?宸ュ叿閾撅級锛屼笖鏃?Android 璁惧/妯℃嫙鍣紱R021 璇枡涓嶅悎瑙勩€傝瑙?`R022-blocker-2026-11-28.md`銆?- 鍙戣〃 `R022-report-2026-11-28.md` / `R022-artifacts.json` / 鏈枃浠讹紱涓嶅彂 APK锛涘仠姝氦 GPT 澶嶆牳銆