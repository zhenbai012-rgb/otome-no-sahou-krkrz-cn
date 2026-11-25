
*MAIN
[eval exp='global.QChapter.enter("avg2")']
[eval exp='Q._RouteFile = "Scenario\RootApril.s"']
[eval exp='Q._SelectFile = "Scenario\selectApril.s"']
[qop name="vexs" arg="AEON0000Skip"]
[if exp='Q.ResultInt[0]==0']
[jump target="*MAIN" storage="scenario/エイプリル/aeon0000.ks"]
[else]
[qop name="del" arg="AEON0000Skip"]
[endif]

*AEON0000_end

*AEON0600
[jump target="*MAIN" storage="scenario/エイプリル/aeon0600.ks"]

*AEON0600_end

*AEON0700
[jump target="*MAIN" storage="scenario/エイプリル/aeon0700.ks"]

*AEON0700_end

*AEON0800
[jump target="*MAIN" storage="scenario/エイプリル/aeon0800.ks"]

*AEON0800_end

*AEON1200
[jump target="*MAIN" storage="scenario/エイプリル/aeon1200.ks"]

*AEON1200_end

*AEON1600
[jump target="*MAIN" storage="scenario/エイプリル/aeon1600.ks"]

*AEON1600_end

*AEON2000
[jump target="*MAIN" storage="scenario/エイプリル/aeon2000.ks"]

*AEON2000_end

*AEON2100
[jump target="*MAIN" storage="scenario/エイプリル/aeon2100.ks"]

*AEON2100_end

*AEON2200
[jump target="*MAIN" storage="scenario/エイプリル/aeon2200.ks"]

*AEON2200_end
[eval exp='Q.copy(Q, "sys", "\\r")']
