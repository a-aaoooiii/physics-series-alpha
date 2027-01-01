#import "/template/physics.typ": *

#ans-chapter([第1節　自由電子模型と電気伝導])

#answer("s1.1", [1.1], aim: [ドルーデ模型の運動方程式を解いて流れの速度への近づき方を求め、密度から伝導電子の数密度とフェルミエネルギー・フェルミ速度を、電気伝導度から緩和時間と平均自由行程を見積もれること。], back: [#box[第3巻]#sym.wj;#box[第3節]ステップ1の終端速度に近づく解])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u = v + e E tau slash m$とおくと、運動方程式は$dif u slash upright(d) t = -u slash tau$になり、$u = u(0) ee^(-t slash tau)$です。$v(0) = 0$から$u(0) = e E tau slash m$なので
  $ v(t) = -(e E tau) / m (1 - ee^(-t slash tau)) = v_"d" (1 - ee^(-t slash tau)) $
  です。時間$tau$ほどで、流れの速度$v_"d"$に落ち着きます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　原子の数密度は、密度をモル質量で割ってアボガドロ定数をかけたもので、伝導電子はその3~倍です。
  $ n = 3 times (2.70 times 10^3 space "kg/m"^3) / (0.0270 "kg/mol") times 6.022 times 10^23 space "mol"^(-1) med approx 1.81 times 10^29 space "m"^(-3) $
  これから
  $ k_"F" = (3 pi^2 n)^(1 slash 3) approx 17.5 space "nm"^(-1), quad epsilon_"F" = (ℏ^2 k_"F"^2) / (2 m) approx 11.7 "eV", quad v_"F" = (ℏ k_"F") / m approx 2.0 times 10^6 "m/s" $
  です。緩和時間は次のとおりで、銅の3分の1ほどです。
  $ tau = (m sigma) / (n e^2) = (9.11 times 10^(-31) times 3.77 times 10^7) / (1.81 times 10^29 times (1.602 times 10^(-19))^2) "s" med approx 7.4 times 10^(-15) "s" $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$n$と$m$は変わらないので、$tau$は$sigma$に比例して100~倍の$2.5 times 10^(-12)$~sです。フェルミ速度は温度でほとんど変わらないので、平均自由行程も100~倍の約4~μmです。
  ]
]

#answer("s1.2", [1.2], aim: [交流の電場に対する電気伝導度を導き、電流を分極の変化とみて比誘電率と結びつけ、ローレンツ模型で$omega_0 = 0$とした形であることを確かめ、緩和時間$tau$から$omega tau = 1$となる振動数を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　電場と速度の時間変化を$ee^(-ii omega t)$で表します。時間で1回微分すると$-ii omega$が掛かります。運動方程式の両辺から共通の時間因子を除き、
  $-ii omega m tilde(bold(v)) = -e tilde(bold(E)) - m tilde(bold(v)) slash tau$を$tilde(bold(v))$について解くと
  $ tilde(bold(v)) = -(e tau slash m) / (1 - ii omega tau) tilde(bold(E)), quad tilde(bold(J)) = -n e tilde(bold(v)) = (n e^2 tau slash m) / (1 - ii omega tau) tilde(bold(E)) $
  で、$sigma(omega) = sigma_0 slash (1 - ii omega tau)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$bold(J) = partial bold(P) slash partial t$の複素振幅は$tilde(bold(J)) = -ii omega tilde(bold(P))$なので、$tilde(bold(P)) = ii tilde(bold(J)) slash omega = ii sigma tilde(bold(E)) slash omega$です。したがって
  $ tilde(bold(D)) = epsilon_0 tilde(bold(E)) + tilde(bold(P)) = epsilon_0 (1 + (ii sigma) / (epsilon_0 omega)) tilde(bold(E)) $
  で、$epsilon_"r" = 1 + ii sigma slash (epsilon_0 omega)$です。(1)の$sigma(omega)$を入れ、$sigma_0 slash epsilon_0 = omega_"p"^2 tau$を使うと
  $ epsilon_"r" = 1 + (ii omega_"p"^2 tau) / (omega (1 - ii omega tau)) = 1 - omega_"p"^2 / (omega^2 + ii omega slash tau) $
  で、ローレンツ模型の式で$omega_0 = 0$、$gamma = 1 slash tau$としたものです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$omega = 1 slash tau = 4.0 times 10^13 space "s"^(-1)$で、振動数は$f = omega slash (2 pi)$で約$6.4 times 10^12$~Hz、波長は$c slash f$で約47~μm（遠赤外線）です。目に見える光では$omega tau >> 1$です。
  ]
]

#answer("s1.3", [1.3], aim: [ドルーデ模型で金属が透明になる波長を見積もり、誘電率が負のとき反射率が1になることを示し、ヴィーデマン-フランツの比で$n$、$tau$、$m$が消える理由を説明し、値を確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　次のとおりで、波長は$2 pi c slash omega_"p" approx 280$~nmです。
  $ omega_"p" = sqrt((1.40 times 10^28 times (1.602 times 10^(-19))^2) / (8.854 times 10^(-12) times 9.11 times 10^(-31))) space "s"^(-1) med approx 6.7 times 10^15 space "s"^(-1) $
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$epsilon_"r" = -eta^2 < 0$なので、$tilde(n) = sqrt(epsilon_"r") = ii eta$（$eta > 0$）です。分子と分母は$ii eta - 1$と$ii eta + 1$で、どちらも絶対値の2#sym.wj;乗が$eta^2 + 1$なので、反射率は1です。内部の電場は表面から離れると急速に減衰します。吸収を無視したこの近似では、光のエネルギーはすべて反射されます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ステップ6の
  $ kappa = (pi^2 n k_"B"^2 T tau) / (3 m), quad sigma = (n e^2 tau) / m $
  は、どちらも$n tau slash m$に比例するので、比では$n$、$tau$、$m$が消えます。

  値は$(pi^2 slash 3) times (1.381 times 10^(-23) slash (1.602 times 10^(-19)))^2 approx 2.44 times 10^(-8)$~W·Ω/K²です。アルミニウムでは$237 slash (3.77 times 10^7 times 300) approx 2.1 times 10^(-8)$~W·Ω/K²で、15%ほど小さいだけです。
  ]
]
