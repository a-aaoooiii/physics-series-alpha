#import "/template/physics.typ": *

#ans-chapter([第8節　エントロピー])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [温度が変わりながら熱が入るときのエントロピーの変化を、$dif S = upright(d)' Q slash T$の積分で求め、不可逆な過程でも同じ値になることを確かめること。])[
  #strong[(1)]　温度が$dif T$上がるときに入る熱は$upright(d)' Q = m c dif T$（$m c = 4.2 times 10^3$~J/K）なので、$dif S = m c dif T slash T$です。積分して
  $ Delta S = m c integral_(293)^(353) (dif T) / T = m c ln (353 / 293) = 4.2 times 10^3 times 0.186 "J/K" approx 7.8 times 10^2 "J/K" $
  です。

  #strong[(2)]　入った熱は$Q = 4.2 times 10^3 times 60$~J $= 2.52 times 10^5$~Jです。$Q slash (293 "K") approx 8.6 times 10^2$~J/K、$Q slash (353 "K") approx 7.1 times 10^2$~J/Kで、$Delta S$はその間にあります。温度が上がるにつれて、同じ熱でもエントロピーの増え方は小さくなるからです。

  #strong[(3)]　始めと終わりが(1)と同じなので、$Delta S$も$7.8 times 10^2$~J/Kです（$S$は状態量）。熱源の温度で割った$Q slash (353 "K") approx 7.1 times 10^2$~J/Kとは違います。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [エントロピーが道によらないことを別の道で確かめ、可逆な断熱過程の関係を$Delta S = 0$から導くこと。], back: [第4節ステップ3・4のマイヤーの関係式と断熱過程])[
  #strong[(1)]　まず体積を$V_1$に保って温度を変えます。$dif V=0$なので、エントロピーの変化は
  $ Delta S_1=integral_(T_1)^(T_2) frac(C_V,T) dif T=C_V ln frac(T_2,T_1) $
  です。次に温度を$T_2$に保って体積を変えます。今度は$dif T=0$なので
  $ Delta S_2=integral_(V_1)^(V_2) frac(n R,V) dif V=n R ln frac(V_2,V_1) $
  です。2つの変化を足すと
  $ Delta S = C_V ln (T_2 / T_1) + n R ln (V_2 / V_1) $
  で、ステップ4と一致します。$S$が状態量なので、どの可逆な道で計算しても同じになります。

  #strong[(2)]　$Delta S = 0$とおくと
  $ ln (T_2 / T_1) = -(n R) / C_V ln (V_2 / V_1) = -(gamma - 1) ln (V_2 / V_1) $
  です（第4節のマイヤーの関係式から$n R slash C_V = gamma - 1$）。したがって$T_2 V_2^(gamma - 1) = T_1 V_1^(gamma - 1)$で、$T V^(gamma - 1)$は一定です。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [クラウジウスの不等式を熱機関にあてはめ、第二法則に反する主張を見分けること。不等式が破れると、ステップ2の組み合わせでトムソンの原理が破れることを、数でたどること。])[
  #strong[(1)]　系に入る熱を正とすると、$Q_1 = 1000$~J（500~K）、$Q_2 = -(1000 - 300)$~J $= -700$~J（300~K）です。
  $ sum_i Q_i / T_i = 1000 / 500 "J/K" - 700 / 300 "J/K" approx -0.33 "J/K" $
  で、0以下なので、クラウジウスの不等式を満たします。

  #strong[(2)]　$Q_2 = -500$~Jなので、$1000 slash 500 - 500 slash 300 approx 0.33$~J/Kで、正になります。クラウジウスの不等式に反します。ステップ2の組み合わせで$T_0 = 300$~Kとすると、全体が$T_0$の熱源から受け取る熱は
  $ Q_0 = T_0 sum_i Q_i / T_i = 300 "K" times (1000 / 500 - 500 / 300) "J/K" = 100 "J" $
  で、これと同じだけの仕事を外にします。$"C"_1$は、$T_0$の熱源から600~Jを受け取り、外から400~Jの仕事をされて、500~Kの熱源に1000~Jを補います。

  300~Kの熱源が系から受け取った500~Jは、そのまま$T_0$の熱源へ移ります。1つの熱源の熱100~Jがすべて仕事になるので、トムソンの原理に反し、このような熱機関は作れません。

  仕事は、可逆な熱機関の$1000 times (1 - 300 slash 500)$~J $= 400$~Jまでです。
]
]
