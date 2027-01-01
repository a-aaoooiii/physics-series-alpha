#import "/template/physics.typ": *

#ans-chapter([第2節　状態方程式])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [理想気体の状態方程式で物質量を求め、体積一定で温度を変えたときの圧力を求められること。])[
  #strong[(1)]　$27$~°Cは$300$~Kなので
  $ n = (P V) / (R T) = (1.0 times 10^6 times 1.0 times 10^(-2)) / (8.314 times 300) "mol" approx 4.0 "mol" $
  です。質量は$4.0 times 0.0040$~kg $= 0.016$~kg（16~g）です。

  #strong[(2)]　体積と物質量が一定なので、$P slash T$が一定です。$-23$~°Cは$250$~Kなので
  $ P = 1.0 times 10^6 times 250 / 300 "Pa" approx 8.3 times 10^5 "Pa" $
  です。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [一定に保つ変数を確かめて偏微分を計算し、3つの偏微分の積の関係を確かめること。], back: [第4巻第6・7節の偏微分と全微分])[
  #strong[(1)]　$P = n R T slash V$、$V = n R T slash P$、$T = P V slash (n R)$なので
  $ ((partial P) / (partial V))_T = -(n R T) / V^2, quad ((partial V) / (partial T))_P = (n R) / P, quad ((partial T) / (partial P))_V = V / (n R) $
  です。

  #strong[(2)]　積は
  $ -(n R T) / V^2 times (n R) / P times V / (n R) = -(n R T) / (P V) = -1 $
  です（$P V = n R T$）。

  この関係は、どの状態方程式でも成り立ちます。止める変数が同じなら、逆に解いた関数の微分は逆数なので、$(partial P slash partial V)_T = 1 slash (partial V slash partial P)_T$、$(partial T slash partial P)_V = 1 slash (partial P slash partial T)_V$です。これとステップ5の式から、3つの積は
  $ ((partial V slash partial T)_P) / ((partial V slash partial P)_T (partial P slash partial T)_V) = ((partial V slash partial T)_P) / (-(partial V slash partial T)_P) = -1 $
  です。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [体積を一定に保ったときの圧力の変わり方を、ほかの2つの偏微分から求められること。])[
  #strong[(1)]　1~Kあたり、1~Paあたりの体積の変化なので
  $ ((partial V) / (partial T))_P = 2.1 times 10^(-4) space "K"^(-1) times V, quad ((partial V) / (partial P))_T = -4.6 times 10^(-10) space "Pa"^(-1) times V $
  です。体積が減るほうは、負の符号がつきます。

  #strong[(2)]　ステップ5の式を$(partial P slash partial T)_V$について解くと
  $ ((partial P) / (partial T))_V = frac(2.1 times 10^(-4),4.6 times 10^(-10)) "Pa/K" approx 4.6 times 10^5 "Pa/K" $
  です。1~K上げるだけで、圧力は大気圧（約$1.0 times 10^5$~Pa）の約4.6倍も上がります。水を詰めたかたい容器を温めると、割れることがあるのはこのためです。
]
]

#block(breakable:false)[
#answer("s2.4", [2.4], aim: [密度の低い気体の$P V$で決めた温度の目盛りを使い、それが気体の種類によらない理由を言えること。])[
  #strong[(1)]　体積が一定なので、$P V$の比は圧力の比です。ステップ3の式から
  $ T = 273.16 "K" times (1.183 times 10^4) / (1.000 times 10^4) approx 323.15 "K" $
  で、セルシウス温度は$t = T - 273.15 approx 50.0$~°Cです。

  #strong[(2)]　変わりません。気体をうすくしていった極限で、$P V$で決めた目盛りは、どの種類の気体でも同じになるからです（ステップ2の2つ目の事実）。
]
]
