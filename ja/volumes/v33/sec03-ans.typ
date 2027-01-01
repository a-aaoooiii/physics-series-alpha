#import "/template/physics.typ": *

#ans-chapter([第3節　マクスウェルの関係式])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [関数の全微分の2つの係数を、相手の変数で偏微分して、マクスウェルの関係式を自分で導けること。])[
  #strong[(1)]　$dif G$の係数から$(partial G slash partial T)_P = -S$、$(partial G slash partial P)_T = V$です。1つ目を$P$で、2つ目を$T$で偏微分すると、どちらも$G$の2回の偏微分で、偏微分の順序交換から等しいので
  $ -((partial S) / (partial P))_T = ((partial V) / (partial T))_P $
  です。

  #strong[(2)]　$dif H$の係数から$(partial H slash partial S)_P = T$、$(partial H slash partial P)_S = V$です。1つ目を$P$で、2つ目を$S$で偏微分して等しいとおくと、$(partial T slash partial P)_S = (partial V slash partial S)_P$です。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [基本関係式とマクスウェルの関係式から、エンタルピーとエントロピーの圧力による変化を状態方程式で書き、出ていく熱を計算できること。])[
  #strong[(1)]　$H$と$S$を$T$と$P$の関数と見て、温度一定で圧力を$dif P$変えると、$dif H = T dif S + V dif P$から
  $ ((partial H) / (partial P))_T = T ((partial S) / (partial P))_T + V = V - T ((partial V) / (partial T))_P $
  です（確認問題3.1 (1)を使いました）。

  #strong[(2)]　理想気体では$V = n R T slash P$なので、$T (partial V slash partial T)_P = n R T slash P = V$で、右辺は0です。

  #strong[(3)]　温度一定では、確認問題3.1 (1)から$dif S = -(partial V slash partial T)_P dif P = -(n R slash P) dif P$です。始めと終わりの圧力を$P_1$、$P_2$として積分すると
  $ Delta S = -n R ln (P_2 / P_1) = -1.0 times 8.314 times ln 2 "J/K" approx -5.8 "J/K" $
  です。可逆なので、入る熱は$T Delta S approx 300 times (-5.76)$~J $approx -1.7 times 10^3$~Jで、$1.7 times 10^3$~Jの熱が出ていきます。温度一定で理想気体の$U$は変わらないので、これは押し縮めるときにされる仕事$n R T ln 2$と同じ大きさです。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [エネルギーの式を、理想気体でない状態方程式に使い、真空への膨張で温度が変わることを確かめること。], back: [第32巻第3・4節の第一法則と自由膨張])[
  #strong[(1)]　$(partial P slash partial T)_V = n R slash V$なので
  $ ((partial U) / (partial V))_T = T (n R) / V - ((n R T) / V - (a n^2) / V^2) = (a n^2) / V^2 $
  です。温度が同じでも、体積を広げると内部エネルギーが増えます。

  #strong[(2)]　$dif U = C_V dif T + (a n^2 slash V^2) dif V$です。$-a n^2 slash V$を$V$で微分すると$a n^2 slash V^2$なので、$U = C_V T - a n^2 slash V + med "定数"$はこの全微分を満たします。

  #strong[(3)]　真空への膨張では$Q = 0$、$W = 0$で、$U$は変わりません。(2)から
  $ C_V T_2 - (a n^2) / V_2 = C_V T_1 - (a n^2) / V_1, quad T_2 - T_1 = -(a n^2) / C_V (1 / V_1 - 1 / V_2) $
  で、$V_2 > V_1$なので$T_2 < T_1$です。気体は冷えます。$U$は変わらないのに、体積で決まる部分$-a n^2 slash V$は、体積が増えると大きくなる（0に近づく）ので、温度で決まる部分$C_V T$がその分だけ減るからです。

  高校で学んだ分子の見方では、引き合う力にさからって分子どうしが離れる分だけ、分子の運動がおそくなる、と言えます。

  $a = 0$の理想気体では$T_2 = T_1$で、第32巻のジュールの法則と合います。
]
]
