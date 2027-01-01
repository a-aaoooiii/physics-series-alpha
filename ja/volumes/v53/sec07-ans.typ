#import "/template/physics.typ": *

#ans-chapter([第7節　有効質量と正孔])

#answer("s7.1", [7.1], aim: [帯の2#sym.wj;階微分から有効質量を求め、有効質量の考えが使える範囲と、すき間の近くで有効質量が小さくなることを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$v = (1 slash ℏ) upright(d) E slash upright(d) k$を時間で微分し、$ℏ upright(d) k slash upright(d) t = F$を使うと
  $ (upright(d) v) / (upright(d) t) = 1 / ℏ (upright(d)^2 E) / (upright(d) k^2) (upright(d) k) / (upright(d) t) = 1 / ℏ^2 (upright(d)^2 E) / (upright(d) k^2) F = F / m^* $
  です。この帯では$upright(d)^2 E slash upright(d) k^2 = (W a^2 slash 2) cos k a$なので
  $ 1 / m^* = (W a^2) / (2 ℏ^2) cos k a $
  です。$k = plus.minus pi slash (2 a)$では$cos k a = 0$で、$m^*$は無限大です。そこは帯の傾きがいちばん大きい途中の点で、帯は放物線ではなく、ほぼ直線です。

  有効質量は、帯を放物線で近似できる極小や極大の近くでだけ意味をもちます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$m^* = 2 ℏ^2 slash (W a^2)$に入れると
  $ m^* = (2 times (1.055 times 10^(-34))^2) / (1.0 times 1.602 times 10^(-19) times (0.40 times 10^(-9))^2) "kg" med approx 8.7 times 10^(-31) "kg" med approx 0.95 m_e $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$2 E_1 slash abs(V_G) = 10$なので
  $ "上の帯" quad m^* / m = 1 / (1 + 10) approx 0.091, quad "下の帯" quad m^* / m = 1 / (1 - 10) approx -0.11 $
  です。どちらも、近似の$plus.minus abs(V_G) slash (2 E_1) = plus.minus 0.10$に近い値です。
  ]
]

#answer("s7.2", [7.2], aim: [空いた状態のある帯の結晶運動量を求め、正孔の加速度とエネルギーの向きを、電子の有効質量から決められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ちょうど埋まった帯では、$k$と$-k$の状態がどちらも埋まっているので$sum ℏ k = 0$です。そこから$ℏ k_e$の電子を取り去ると、和は$0 - ℏ k_e = -ℏ k_e$です。

  正孔の波数を$k_h$と書くと
  $ ℏ k_h=-ℏ k_e, quad k_h=-k_e $
  です。ゾーンの両端は同じ状態を表すので、必要なら逆格子ベクトルを足してゾーンの中に戻します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　正孔の質量は$m_h = 0.85 m_e$、電荷は$+e$なので、加速度の大きさは
  $ (e E) / m_h = (1.602 times 10^(-19) times 1.0 times 10^3) / (0.85 times 9.109 times 10^(-31)) space "m/s"^2 med approx 2.1 times 10^14 space "m/s"^2 $
  で、向きは電場と同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　電子を取り出して置く先のエネルギーを$E_r$とします。2つの場合で同じ行き先を選べば、必要なエネルギーの差から$E_r$が消えます。
  $ (E_r-E(k_e))-(E_r-E_v)=E_v-E(k_e) $
  上の端（$k = 0$）の電子のエネルギーは$E_v$、波数$k_e$の電子のエネルギーは$E_v - ℏ^2 k_e^2 slash (2 m_h)$です。電子を取り去るのに要るエネルギーは、電子のエネルギーが低いほど大きいので、その差は$E_v - E(k_e) = ℏ^2 k_e^2 slash (2 m_h)$です。空いた状態が上の端から下にあるほど、それを作るのに多くのエネルギーが要るので、正孔のエネルギーは電子の目盛りで下向きに増え、$ℏ^2 k_h^2 slash (2 m_h)$と正の質量の粒子の形になります。
  ]
]

#answer("s7.3", [7.3], aim: [状態密度と電子比熱が有効質量に比例することを示し、測定から有効質量を求め、向きによって質量がちがう帯の状態密度の質量を計算できること。], back: [#box[第45巻]#sym.wj;#box[第3節]の波数空間の体積と状態の数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　放物線の帯では$epsilon_"F" = ℏ^2 (3 pi^2 n)^(2 slash 3) slash (2 m^*)$で、$n$を決めると$epsilon_"F" prop 1 slash m^*$です。$g(epsilon_"F") = 3 N slash (2 epsilon_"F")$なので、$g(epsilon_"F") prop m^*$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$gamma prop m^*$なので、$m^* slash m_e = 1.38 slash 1.09 approx 1.27$、つまり約$1.3 m_e$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$k_x = sqrt(m_l slash m_e) q_x$、$k_y = sqrt(m_t slash m_e) q_y$、$k_z = sqrt(m_t slash m_e) q_z$とおくと、$E = ℏ^2 q^2 slash (2 m_e)$と球の形になり、波数の空間の体積は$sqrt(m_l m_t^2) slash m_e^(3 slash 2)$~倍になります。エネルギー$E$以下の状態の数は、質量$m_e$の球の$(m_l m_t^2)^(1 slash 2) slash m_e^(3 slash 2)$~倍で、質量$m_d = (m_l m_t^2)^(1 slash 3)$の放物線の帯と同じです。数値は
  $ m_d = (0.98 times 0.19^2)^(1 slash 3) m_e approx 0.328 m_e $
  です。谷が6~つあると状態の数は6~倍で、$6 m_d^(3 slash 2) = (6^(2 slash 3) m_d)^(3 slash 2)$なので、状態密度で測った有効質量は$6^(2 slash 3) times 0.328 m_e approx 1.08 m_e$です。#box[第8節]の#study-ref("read-9")[解説例「室温のケイ素」]では、この値を使います。
  ]
]
