#import "/template/physics.typ": *

#ans-chapter([第8節　半導体])

#answer("s8.1", [8.1], aim: [帯の端の状態密度とボルツマン因子から有効状態密度を導き、熱的ド・ブロイ波長と結びつけ、真性半導体の化学ポテンシャルの位置を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$E - E_c = k_"B" T x$とおくと
  $ sqrt(E - E_c) dif E = (k_"B" T)^(3 slash 2) sqrt(x) dif x, quad ee^(-(E - mu) slash (k_"B" T)) = ee^(-(E_c - mu) slash (k_"B" T)) ee^(-x) $
  なので
  $ n = 1 / (2 pi^2) ((2 m_e^*) / ℏ^2)^(3 slash 2) (k_"B" T)^(3 slash 2) sqrt(pi) / 2 ee^(-(E_c - mu) slash (k_"B" T)) $
  です。係数は
  $ 1 / (2 pi^2) sqrt(pi) / 2 ((2 m_e^* k_"B" T) / ℏ^2)^(3 slash 2) = 2 ((m_e^* k_"B" T) / (2 pi ℏ^2))^(3 slash 2) $
  で、$N_c$になります（両辺を$(m_e^* k_"B" T slash ℏ^2)^(3 slash 2)$で割ると、左は$2^(3 slash 2) sqrt(pi) slash (4 pi^2) = 1 slash (sqrt(2) pi^(3 slash 2))$、右は$2 slash (2 pi)^(3 slash 2) = 1 slash (sqrt(2) pi^(3 slash 2))$）。$p = N_v ee^(-(mu - E_v) slash (k_"B" T))$とかけると、指数の$mu$が打ち消し合って$n p = N_c N_v ee^(-(E_c - E_v) slash (k_"B" T))$になり、$mu$によりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$lambda^3 = h^3 slash (2 pi m_e^* k_"B" T)^(3 slash 2) = (2 pi ℏ)^3 slash (2 pi m_e^* k_"B" T)^(3 slash 2) = (2 pi ℏ^2 slash (m_e^* k_"B" T))^(3 slash 2)$なので、$2 slash lambda^3 = N_c$です。$m_e^* = m_e$、300~Kでは
  $ N_c = 2 ((9.109 times 10^(-31) times 1.381 times 10^(-23) times 300) / (2 pi times (1.055 times 10^(-34))^2))^(3 slash 2) space "m"^(-3) med approx 2.5 times 10^25 space "m"^(-3) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$N_c ee^(-(E_c - mu) slash (k_"B" T)) = N_v ee^(-(mu - E_v) slash (k_"B" T))$の対数をとると、$2 mu = E_c + E_v + k_"B" T ln(N_v slash N_c)$です。$N_v slash N_c = (m_h slash m_e^*)^(3 slash 2)$なので、$mu = (E_c + E_v) slash 2 + (3 slash 4) k_"B" T ln(m_h slash m_e^*)$です。
  ]
]

#answer("s8.2", [8.2], aim: [真性キャリア密度をすき間と有効質量から見積もり、その温度変化の大きさと、不純物の準位を水素原子の模型で求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　電子と正孔の有効質量が異なるので、2つの有効状態密度を別々に求めます。質量を自由電子の質量の何倍かで表し、その値の$3 slash 2$~乗を、質量$m_e$での状態密度に掛けます。300~Kでの有効状態密度は
  $ N_c = 2.51 times 10^25 times 0.55^(3 slash 2) space "m"^(-3) med approx 1.0 times 10^25 space "m"^(-3), \ N_v = 2.51 times 10^25 times 0.37^(3 slash 2) space "m"^(-3) med approx 5.6 times 10^24 space "m"^(-3) $
  です。$E_g slash (2 k_"B" T) = 0.66 slash 0.0518 approx 12.74$で、$ee^(-12.74) approx 2.9 times 10^(-6)$なので
  $ n_i approx sqrt(1.0 times 10^25 times 5.6 times 10^24) times 2.9 times 10^(-6) space "m"^(-3) med approx 2.2 times 10^19 space "m"^(-3) $
  で、ケイ素の約2400~倍です。

  ゲルマニウムではケイ素よりもすき間が小さいため、同じ温度でも多くの電子が伝導帯に上がります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$n_i prop T^(3 slash 2) ee^(-E_g slash (2 k_"B" T))$です。$E_g slash (2 k_"B") = 1.12 slash (2 times 8.62 times 10^(-5)) "K" med approx 6500$~Kなので
  $ (n_i (400)) / (n_i (300)) = (400 / 300)^(3 slash 2) ee^(6500 (1 slash 300 - 1 slash 400)) approx 1.54 times ee^(5.42) approx 3.5 times 10^2 $
  で、約350~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$E_d = 13.6 "eV" med times 0.12 slash 16.0^2 approx 0.0064$~eV、$a^* = 0.0529 "nm" med times 16.0 slash 0.12 approx 7.1$~nmです。ケイ素より結びつきは弱く、軌道は大きく広がります。
  ]
]

#answer("s8.3", [8.3], aim: [不純物半導体で、電荷の和が0の式と数の積の定理から電子と正孔の数と化学ポテンシャルを求め、伝導度が大きく変わることを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ドナーはすべてイオンなので、電子は$n approx N_d = 1.0 times 10^22 space "m"^(-3)$、正孔は
  $ p = n_i^2 / N_d = (9 times 10^15)^2 / (1.0 times 10^22) space "m"^(-3) med approx 8 times 10^9 space "m"^(-3) $
  です。化学ポテンシャルは
  $ E_c - mu = k_"B" T ln N_c / N_d = 0.0259 "eV" med times ln 2800 approx 0.21 "eV" $
  で、伝導帯の下端の0.21~eV下です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　負の電荷（電子とイオンになったアクセプター）と正の電荷（正孔とイオンになったドナー）が等しいので、$n + N_a = p + N_d$です。$p$は小さいので
  $ n approx N_d - N_a = 6.0 times 10^21 space "m"^(-3) $
  です。ドナーの電子の一部が、アクセプターの空いた状態を埋めます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ドルーデ模型の式に入れると
  $ sigma = (1.0 times 10^22 times (1.602 times 10^(-19))^2 times 2.0 times 10^(-13)) / (0.26 times 9.109 times 10^(-31)) "S/m" med approx 2.2 times 10^2 "S/m" $
  です。真性半導体の電子では$n_i slash N_d approx 9 times 10^(-7)$~倍の$2 times 10^(-4)$~#box[S/m]なので、ドナーで伝導度が100万倍ほどになります。
  ]
]
