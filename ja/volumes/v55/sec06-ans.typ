#import "/template/physics.typ": *

#ans-chapter([第6節　2~準位原子と光])

#answer("s6.1", [6.1], aim: [回転波近似で落とす項とその条件を言い、回る座標系への書きかえを自分で行い、確率の和が保たれることと、回る座標系でのエネルギーの値を確かめられること。], back: [#box[第9巻第1節]の固有方程式])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　落とすのは、約$2 omega_0$で振動する$ee^(plus.minus ii (omega_0 + omega) t)$の項です。$Omega$と$abs(delta)$が$omega_0$よりずっと小さければ、$c_e$、$c_g$がほとんど変わらないうちに平均が0になり、よく成り立ちます。次に、$c_e = tilde(c)_e ee^(-ii delta t slash 2)$、$c_g = tilde(c)_g ee^(ii delta t slash 2)$をステップ3の1~つめの式に入れると
  $ ii dif / (upright(d) t) (tilde(c)_e ee^(-ii delta t slash 2)) = (ii dot(tilde(c))_e + delta / 2 tilde(c)_e) ee^(-ii delta t slash 2) = Omega / 2 tilde(c)_g ee^(-ii delta t slash 2) $
  です（左辺は積の微分で、右辺は指数の部分をまとめました）。両辺を$ee^(-ii delta t slash 2)$で割ると$ii dot(tilde(c))_e = -(delta slash 2) tilde(c)_e + (Omega slash 2) tilde(c)_g$です。2~つめの式も同じようにして、$ii dot(tilde(c))_g = (Omega slash 2) tilde(c)_e + (delta slash 2) tilde(c)_g$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dif abs(tilde(c)_e)^2 slash upright(d) t = dot(tilde(c))_e^* tilde(c)_e + tilde(c)_e^* dot(tilde(c))_e$に、$dot(tilde(c))_e = ii (delta slash 2) tilde(c)_e - ii (Omega slash 2) tilde(c)_g$とその共役を入れると、$delta$の項は打ち消し合い
  $ (dif abs(tilde(c)_e)^2) / (upright(d) t) = ii Omega / 2 (tilde(c)_g^* tilde(c)_e - tilde(c)_e^* tilde(c)_g) $
  です。同じ計算で$dif abs(tilde(c)_g)^2 slash upright(d) t = ii (Omega slash 2)(tilde(c)_e^* tilde(c)_g - tilde(c)_g^* tilde(c)_e)$で、2~つの和は0です。行列がエルミートだからです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　固有値を$lambda$とすると$(-delta slash 2 - lambda)(delta slash 2 - lambda) - Omega^2 slash 4 = 0$、つまり$lambda^2 = (delta^2 + Omega^2) slash 4$で、$lambda = plus.minus sqrt(Omega^2 + delta^2) slash 2$です（$ℏ$をかけるとエネルギー）。2~つの差$sqrt(Omega^2 + delta^2)$が、ラビ振動の角振動数です。
  ]
]

#set text(size:11.3pt)
#set par(leading:1.26em)
#answer("s6.2", [6.2], aim: [光の強度とラビ角振動数の関係を使い、パルスの長さ、共鳴の幅、自然放出に負けずに行き来が見える条件を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Omega prop E_0 prop sqrt(I)$なので、強度を100~倍にすると$Omega$は10~倍、$pi$パルスの長さ$pi slash Omega$は$1 slash 10$~倍（約1.4~ns）です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　照射時間を変えると正弦の2乗は0から1まで変わります。したがって、励起確率の最大値は$Omega^2 slash (Omega^2 + delta^2)$なので、$1 slash 2$になるのは$abs(delta) = Omega$のときで、#h(1.2pt)$abs(delta) slash (2 pi) approx 35$~MHzです。そのとき$sqrt(Omega^2 + delta^2) = sqrt(2) Omega$なので、最初に最大になる時間は$sqrt(2) Omega t slash 2 = pi slash 2$から
  $ t = pi / (sqrt(2) Omega) approx (14 "ns") / sqrt(2) approx 10 "ns" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　必要な$Omega$は$10 slash (16 times 10^(-9) "s") = 6.25 times 10^8$~s#super[−1]です。#study-ref("read-9")[解説例「レーザー光のラビ角振動数」]の$Omega$は、有効数字を3桁にすると$2.21 times 10^8$~s#super[−1]なので、その$6.25 slash 2.21 approx 2.83$~倍です。強度を求めるときはこの比を2乗します。$Omega prop sqrt(I)$なので、強度は$2.83^2 approx 8.0$~倍の、約8~W/cm#super[2]です。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s6.3", [6.3], aim: [共鳴の係数を求めてパルスの効果を確かめ、ラビ振動の短い時間の振る舞いが1#sym.wj;次の摂動と一致することと、離調が大きいときの準位のずれ（光によるシュタルク効果）を導けること。], back: [#box[第2巻第4節]の平方根のテイラー展開と確認問題6.1の固有値])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$delta = 0$では$Omega' = Omega$、$bold(m) dot bold(sigma) = sigma_x$なので、ステップ5の式を$(tilde(c)_e, tilde(c)_g) = (0, 1)$にかけると、$tilde(c)_e = -ii sin (Omega t slash 2)$、$tilde(c)_g = cos (Omega t slash 2)$です。#h(1.2pt)$abs(c) = abs(tilde(c))$なので、#h(1.2pt)$abs(c_e)^2 = sin^2 (Omega t slash 2)$#h(1.2pt)、#h(1.2pt)$abs(c_g)^2 = cos^2 (Omega t slash 2)$です。$Omega t = pi slash 2$では、どちらも$sin^2 (pi slash 4) = cos^2 (pi slash 4) = 1 slash 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sin x approx x$から$P_e approx (Omega t slash 2)^2 = Omega^2 t^2 slash 4$です。一方、#h(1.2pt)$abs(W_(e g)) = abs(E_0 bold(epsilon) dot bold(d)_(e g)) slash 2 = ℏ Omega slash 2$なので、#h(1.2pt)$abs(W_(e g))^2 t^2 slash ℏ^2 = Omega^2 t^2 slash 4$で、2つの結果が一致します。共鳴では#box[第44巻]の$sin^2 (Delta t slash 2) slash (Delta slash 2)^2$は$Delta = omega_0 - omega = -delta$を0に近づけると$t^2$になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　固有値は$plus.minus sqrt(Omega^2 + delta^2) slash 2$（単位$ℏ$）です。#h(1.2pt)$abs(delta) >> Omega$では、ほとんど下の準位にある固有状態は、対角成分$delta slash 2$に近いほうで
  $ (op("sgn") delta) / 2 sqrt(delta^2 + Omega^2) approx (op("sgn") delta) / 2 abs(delta) (1 + Omega^2 / (2 delta^2)) = delta / 2 + Omega^2 / (4 delta) $
  です（$op("sgn") delta$は$delta$の符号）。光がないときの$ℏ delta slash 2$からのずれは$ℏ Omega^2 slash (4 delta)$です。$delta < 0$ではずれは負で、下の準位は下へずれます。
  ]
]
