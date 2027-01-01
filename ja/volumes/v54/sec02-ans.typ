#import "/template/physics.typ": *

#ans-chapter([第2節　強磁性])

#answer("s2.1", [2.1], aim: [磁気のエネルギーが小さいことを確かめ、キュリー温度から交換の大きさを求め、磁化率の測定からキュリー-ワイスの法則の定数を読みとれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$U$は$r^3$に反比例するので、0.25~nmの$1.1 times 10^(-24)$~Jの$(0.25 slash 0.50)^3 = 1 slash 8$~倍で、$1.4 times 10^(-25)$~J（$8.6 times 10^(-7)$~eV）です。温度にすると約0.01~Kです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$k_"B" T_"C" = 8.617 times 10^(-5) times 627$~eV $approx 0.054$~eV、$S (S + 1) = 3 slash 4$なので
  $ J = (3 k_"B" T_"C") / (2 z S (S + 1)) = (3 times 0.054 "eV") / (2 times 12 times 3 slash 4) approx 9.0 times 10^(-3) "eV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$1 slash chi_"m" = (T - T_"C") slash C$の傾きは$1 slash C = (7500 - 2500) slash (600 - 300)$~K#super[−1] $= 50 slash 3$~K#super[−1]なので、$C = 0.060$~Kです。300~Kで$(300 "K" - T_"C") slash C = 2500$から$T_"C" = 300 "K" - 150 "K" med = 150$~Kです。正なので、150~Kより下で強磁性になります（平均場近似の範囲で）。
  ]
]

#answer("s2.2", [2.2], aim: [平均場近似の自己無撞着方程式を、キュリー温度の近くと低温で近似して解き、自発磁化の温度による変化を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x = m T_"C" slash T$とおくと、$m = x - x^3 slash 3$から
  $ m = m T_"C" / T - 1 / 3 (m T_"C" / T)^3 $
  です。正の自発磁化を求めるので、両辺を$m$で割れます。$t=T slash T_"C"$とおくと、$1=1 slash t-m^2 slash (3t^3)$です。
  $ m^2 = 3 t^2 (1-t) approx 3 (1-t) $
  転移点のすぐ下では、$1-t$は小さくても残し、係数の$t^2$を1で近似します。正の平方根を取ると$m approx sqrt(3 (1 - T slash T_"C"))$です。磁場がなければ逆向きの解もあります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$m = 1$から始めると、$tanh 2 = 0.964$、$tanh 1.928 = 0.959$、$tanh 1.918 = 0.958$、$tanh 1.916 = 0.958$で、$m approx 0.96$です。

  $m=0$から始めると何度繰り返しても0です。正の解を探すには、最初の値を0からずらす必要があります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$y$が大きいとき
  $ tanh y = (1 - ee^(-2 y)) / (1 + ee^(-2 y)) approx 1 - 2 ee^(-2 y) $
  です。$y = m T_"C" slash T approx T_"C" slash T$とおくと、$1 - m approx 2 ee^(-2 T_"C" slash T)$です。
  ]
]

#answer("s2.3", [2.3], aim: [2~つの副格子に分けた平均場近似で、反強磁性の高温の磁化率とネール温度を導き、強磁性との符号のちがいを説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　Aのスピン$i$のまわりの$z$~個はすべてBなので、交換の部分は$-(2 J z slash ℏ^2) chevron.l hat(bold(S))_B chevron.r dot hat(bold(S))_i$です。Bの格子点は体積あたり$n slash 2$~個なので$chevron.l hat(bold(S))_B chevron.r = -ℏ bold(M)_B slash ((n slash 2) g mu_"B")$、$hat(bold(S))_i = -ℏ hat(bold(mu))_i slash (g mu_"B")$を入れると
  $ -(2 J z) / ℏ^2 chevron.l hat(bold(S))_B chevron.r dot hat(bold(S))_i = -hat(bold(mu))_i dot (4 z J) / (n g^2 mu_"B"^2) bold(M)_B $
  です。$J = -abs(J)$なので、交換の磁場は$-(4 z abs(J) slash (n g^2 mu_"B"^2)) bold(M)_B$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$lambda' = 4 z abs(J) slash (mu_0 n g^2 mu_"B"^2)$とおくと、それぞれの副格子は
  $ mu_0 M_A = C / (2 T) (B - lambda' mu_0 M_B), quad mu_0 M_B = C / (2 T) (B - lambda' mu_0 M_A) $
  です。足すと$mu_0 M = (C slash (2 T))(2 B - lambda' mu_0 M)$なので、$mu_0 M (1 + C lambda' slash (2 T)) = C B slash T$、つまり
  $ chi_"m" = C / (T + T_"N"), quad T_"N" = (C lambda') / 2 = (2 z abs(J) S (S + 1)) / (3 k_"B") $
  です。$1 slash chi_"m"$の直線は、負の温度$-T_"N"$に外挿されます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$B = 0$で2~つの式を引くと
  $ mu_0 (M_A - M_B) = (C lambda') / (2 T) mu_0 (M_A - M_B) $
  です。$M_A - M_B != 0$の解は$T = C lambda' slash 2 = T_"N"$で現れ、それより低温で、副格子の磁化が逆向きにそろいます。
  ]
]
