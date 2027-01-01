#import "/template/physics.typ": *

#ans-chapter([第6節　縮退圧と白色矮星])

#answer("s6.1", [6.1], aim: [エネルギーの体積依存から縮退圧を出す方法を、相対論的な極限と体積弾性率に使い、相対論的な補正が必要になる密度を見積もれること。], back: [#study-ref("qin5")[入口テスト5]の圧力、#box[第4節]ステップ2のフェルミ球])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ステップ2から
  $ E_0 = 3 / 4 N ℏ c k_"F", quad k_"F" = ((3 pi^2 N) / V)^(1 slash 3) prop V^(-1 slash 3) $
  なので、$E_0 prop V^(-1 slash 3)$です。#h(1.2pt)$partial E_0 slash partial V = -(1 slash 3) E_0 slash V$なので
  $ P = -(partial E_0) / (partial V) = 1 / 3 E_0 / V $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$N$が一定なら$P prop n^(5 slash 3) prop V^(-5 slash 3)$なので、#h(1.2pt)$partial P slash partial V = -(5 slash 3) P slash V$で、$K = (5 slash 3) P$です。ナトリウムでは
  $ P = 2 / 5 times 2.65 times 10^28 times 3.24 times 1.60 times 10^(-19) "Pa" approx 5.5 times 10^9 "Pa", quad K approx 9.2 times 10^9 "Pa" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ℏ k_"F" = m_e c$から$k_"F" = m_e c slash ℏ approx 2.59 times 10^12 space "m"^(-1)$で
  $ n = k_"F"^3 / (3 pi^2) approx 5.9 times 10^35 space "m"^(-3), quad rho = 2 m_u n approx 1.9 times 10^9 space "kg/m"^3 $
  です。白色矮星の平均の密度（#study-ref("read-7")[解説例「太陽の質量の白色矮星」]で$1.2 times 10^9$~#box[kg/m³]）と同じくらいです。
  ]
]

#answer("s6.2", [6.2], aim: [白色矮星の半径の質量による変化と、密度・フェルミ温度の大きさを数で確かめ、温度0の扱いが成り立つことを確かめられること。], back: [#study-ref("read-7")[解説例「太陽の質量の白色矮星」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$R_0 prop M^(-1 slash 3)$なので、$R_0 = 7.3 times 10^6 "m" times 0.6^(-1 slash 3) approx 8.7 times 10^6$~mです。質量が小さい星のほうが半径は長くなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ここからは太陽と同じ質量の星に戻ります。質量を固定すると密度は半径の3~乗に反比例するので、(1)で求めた軽い星の半径を使わないようにします。体積は$(4 slash 3) pi (7.3 times 10^6 "m")^3 approx 1.6 times 10^21$~m³なので
  $ rho = (1.99 times 10^30 "kg") / (1.6 times 10^21 space "m"^3) approx 1.2 times 10^9 space "kg/m"^3 $
  で、水（$1.0 times 10^3$~#box[kg/m³]）の約120万倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sqrt(1 + 0.86^2) approx 1.319$なので、フェルミエネルギーは$0.319 times 0.511 "MeV" approx 0.16$~MeVです。フェルミ温度は$k_"B"=8.62 times 10^(-5)$~#box[eV/K]を使っても求まります。ジュールに直して計算する場合は、$1 "eV"=1.60 times 10^(-19)$~J、$k_"B"=1.38 times 10^(-23)$~#box[J/K]として
  $ T_"F" = (0.163 times 10^6 times 1.60 times 10^(-19) "J") / (1.38 times 10^(-23) "J/K") approx 1.9 times 10^9 "K" $
  で、内部の温度$10^7$~Kほどよりずっと高く、電子は縮退しています。
  ]
]

#answer("s6.3", [6.3], aim: [エネルギーの係数をくらべて上限の質量を導き、電子1~つあたりの質量をかえたときの変わり方と、非相対論の見積もりが使えなくなる質量を読めること。], back: [#box[第6節]ステップ3〜5の重力と電子のエネルギー])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$N_e = M slash (2 m_u)$を入れて$C = B$とおくと
  $ 3 / 4 ((9 pi) / 4)^(1 slash 3) ℏ c (M / (2 m_u))^(4 slash 3) = 3 / 5 G M^2 $
  です。$M^(2 slash 3) = (5 slash 4)(9 pi slash 4)^(1 slash 3) (ℏ c slash G) slash (2 m_u)^(4 slash 3)$を$3 slash 2$乗すると、ステップ5の式です。数を入れると、$(5 slash 4)(9 pi slash 4)^(1 slash 3) approx 2.40$、$ℏ c slash G approx 4.74 times 10^(-16)$~kg²なので
  $ M_"Ch" approx (2.40^(3 slash 2) times (4.74 times 10^(-16))^(3 slash 2)) / (3.32 times 10^(-27))^2 "kg" approx 3.5 times 10^30 "kg" approx 1.75 M_dot.o $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$M_"Ch"$は電子1~つあたりの質量の2~乗に反比例するので、$2 m_u$が$m_u$になると4~倍の約$7.0 M_dot.o$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$N_e prop M$、$R_0 prop M^(-1 slash 3)$なので、電子の数密度$n_e = N_e slash ((4 slash 3) pi R_0^3)$は$M^2$に比例します。$p_"F" = ℏ (3 pi^2 n_e)^(1 slash 3)$なので、$x$は$M^(2 slash 3)$に比例します。$x = 0.86 (M slash M_dot.o)^(2 slash 3) = 1$から
  $ M = 0.86^(-3 slash 2) M_dot.o approx 1.25 M_dot.o $
  です。これより重い星では電子が相対論的で、ステップ4の非相対論の見積もりは使えません。
  ]
]
