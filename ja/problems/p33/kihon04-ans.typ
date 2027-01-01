#import "/template/companion.typ": *

#solution([4], level: "kihon", title: [冷たい水は、すばやく押すと冷える], aim: [断熱の温度変化を、マクスウェルの関係式で測りやすい量に直し、その符号を「温度一定で押したときのエントロピーの変化」から説明すること。], fuda: "33-3, 33-4", back: [第3節の $H$ から出るマクスウェルの関係式と $(partial S \/ partial P)_T = -(partial V \/ partial T)_P$、第4節の応答係数])[
  #plan[断熱で可逆なので、$S$ を止めて $P$ を変えます。変数が $S$ と $P$ なので、使う関数は $H$ です。(3) は、押す操作を「温度一定で押す」と「熱の出入りをなくす」の2つに分けて考えます。(4) は、体積が変わらない条件 $dif V = 0$ を、$alpha$ と $kappa_T$ で書きます。]
  #solve[
    #strong[(1)]　$dif H = T dif S + V dif P$ の係数は $T$ と $V$ です。$H$ の2回の偏微分の順序を入れかえると
    $ ((partial T) / (partial P))_S = ((partial V) / (partial S))_P $
    です。右辺は、圧力を止めた偏微分です。圧力を止めたまま温度を $dif T$ 変えると、$V$ は $V alpha dif T$、$S$ は $C_P dif T \/ T$ だけ変わります。その比をとると
    $ ((partial V) / (partial S))_P = (V alpha dif T) / (C_P dif T \/ T) = (T V alpha) / C_P $
    で、示したい式になります。
    #kotae[$(partial T \/ partial P)_S = (partial V \/ partial S)_P = T V alpha \/ C_P$。]

    #strong[(2)]　変化が小さいので、右辺を一定とみなして、圧力の変化 $Delta P = 1.0 times 10^7$~Pa をかけます。
    $ "20 ℃：" quad Delta T &= (293 times 1.0 times 10^(-3) times 2.1 times 10^(-4)) / (4.2 times 10^3) times 1.0 times 10^7 "K" approx 0.15 "K" \
      "0 ℃：" quad Delta T &= (273 times 1.0 times 10^(-3) times (-6.8 times 10^(-5))) / (4.2 times 10^3) times 1.0 times 10^7 "K" approx -0.044 "K" $
    #kotae[20 ℃ の水は 0.15 K 温まり、0 ℃ の水は 0.044 K 冷える。]

    #strong[(3)]　まず、温度を一定に保って、ゆっくり押した場合を考えます。マクスウェルの関係式から
    $ ((partial S) / (partial P))_T = -((partial V) / (partial T))_P = -alpha V $
    です。0 ℃ では $alpha < 0$ なので、押すとエントロピーが増えます。$Delta P = 1.0 times 10^7$~Pa なら、増加は $6.8 times 10^(-5) times 1.0 times 10^(-3) times 1.0 times 10^7 = 0.68$~J/K です。つまり、温度を 273 K に保つには、$273 times 0.68 approx 1.9 times 10^2$~J の熱が、外から入らなければなりません。

    すばやく押すと、この熱が入るひまがありません。エントロピーは増えられず、温度一定で押したときより 0.68 J/K だけ小さい状態に着きます。同じ圧力でエントロピーが小さいのは、温度が低い状態です。だから冷えます。

    押された水は、仕事をされて、内部エネルギーが増えています。けれども、水の内部エネルギーは温度だけでは決まらず、体積によっても変わります。仕事をされたからといって、温度が上がるとは限りません。
    #kotae[0 ℃ では $alpha < 0$ なので、温度一定で押すとエントロピーが増えるはず。\ 熱が入らないとその分が足りず、温度の低い状態になる。]

    #strong[(4)]　体積の全微分を、$alpha$ と $kappa_T$ で書くと
    $ dif V = V alpha dif T - V kappa_T dif P $
    です。容器が変形しないので $dif V = 0$ で、$alpha dif T = kappa_T dif P$ です。体積一定での圧力の変化は、次のようになります。
    $ ((partial P) / (partial T))_V = alpha / kappa_T $
    表の値を入れます。
    $ "0 ℃：" quad &(-6.8 times 10^(-5)) / (5.1 times 10^(-10)) "Pa/K" approx -1.3 times 10^5 "Pa/K" \
      "20 ℃：" quad &(2.1 times 10^(-4)) / (4.6 times 10^(-10)) "Pa/K" approx 4.6 times 10^5 "Pa/K" $
    0 ℃ の水は、温めると縮もうとするので、容器の壁を押す力が弱くなります。
    #kotae[0 ℃ では下がり、$-1.3 times 10^5$~Pa/K。20 ℃ では上がり、$+4.6 times 10^5$~Pa/K。]
  ]
  #verify(
    unit: [$alpha$ の単位は 1/K なので、$T V alpha$ の単位は m³ です。$C_P$ の単位 J/K で割ると m³·K/J で、J $=$ Pa·m³ なので K/Pa になります。],
    limit: [約 4 ℃ では $alpha = 0$ なので、押しても温度は変わりません。理想気体では $alpha = 1 \/ T$ なので、(1) の右辺は $V \/ C_P$ で正です。熱を通さずに押すと温まり、知っていることと合います。],
    number: [(3) の熱 $1.9 times 10^2$~J を、水の熱容量 $4.2 times 10^3$~J/K で割ると 0.044 K です。(2) の答えと一致します。],
  )
  #pitfall[
    #slip([$T$ にセ氏の温度 20 や 0 を入れる], [$T dif S$ の $T$ は、熱力学的温度（K）です。], [20 ℃ で 0.010 K となり、0 ℃ では、$alpha$ がどんな値でも温度が変わらないことになってしまいます。])
    #slip([0 ℃ の水が冷えるのは、押すと体積が増えるからだとする], [押すと体積が減るのは、0 ℃ でも同じです（$kappa_T > 0$）。負なのは、温めたときの体積の変わり方 $alpha$ です。], [表の $kappa_T$ は、どちらの温度でも正です。])
  ]
  #further[圧力を上げると、$alpha$ も変わります。$ln V$ を $T$ と $P$ で1回ずつ偏微分する順序を入れかえると、$(partial alpha \/ partial P)_T = -(partial kappa_T \/ partial T)_P$ です。表では、$kappa_T$ は温度とともに小さくなるので、押すほど $alpha$ は大きくなります。体積がいちばん小さくなる温度は、高い圧力では 4 ℃ より低くなり、0 ℃ の水の冷え方も、(2) の値より少し小さくなります。]
]
