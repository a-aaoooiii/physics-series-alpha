#import "/template/physics.typ": *

#ans-chapter([第7節　反粒子])

#answer("s7.1", [7.1], aim: [海から電子を1~つ取りのぞいた穴の量を数え、穴が正の電荷の粒子として動くことと、海の考えの限界を確かめられること。], back: [#box[第2節]の負のエネルギーの枝、#box[第1節]ステップ3の群速度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　真空との差は、取りのぞいた分の符号を逆にしたものなので、エネルギーは$+E_p$、運動量は$-bold(p)$、電荷は$+e$、スピンの$z$#sym.wj;成分は$-s$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$E = -sqrt(p^2 + m^2)$から$nabla_(bold(p)) E = -bold(p) slash sqrt(p^2 + m^2) = -bold(p) slash E_p$で、$bold(p)$と逆向きです。運動量$bold(p)' = -bold(p)$、エネルギー$E_p$の正の粒子の速度は$bold(p)' slash E_p = -bold(p) slash E_p$で、同じです。穴は、欠けた状態といっしょに動きます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$dif bold(p)' slash upright(d) t = -upright(d) bold(p) slash upright(d) t = -(-e bold(cal(E))) = e bold(cal(E))$です。電荷$+e$の粒子が電場から受ける力$e bold(cal(E))$と同じ割合で運動量が変わるので、穴は正の電荷の粒子として加速されます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　スピン0の粒子は排他原理にしたがわず、1~つの状態にいくつでも入れます。負のエネルギーの状態を埋めても、正のエネルギーの粒子はそこへ落ちられます。したがって、海を考えてもエネルギーに下限を設けられません。
  ]
]

#answer("s7.2", [7.2], aim: [4#sym.wj;元運動量の保存と不変質量を使って、対消滅で光子が2~つ以上要ることと、対生成のしきいのエネルギーを求められること。], back: [#box[第30巻]#sym.wj;#box[第4・6節]の不変質量と光子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　電子のエネルギーを$E$、運動量を$bold(p)$とすると、はじめの不変質量の2#sym.wj;乗は$(E + m)^2 - p^2 = 2 m (E + m)$で、$E >= m$なので$4 m^2$以上です。光子1~つの不変質量は0なので、不変質量が変わらないことと合いません。したがって、光子1~つだけが出ることはありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　光子のエネルギーを$E_gamma$とすると、はじめの全エネルギーは$E_gamma + M$、全運動量の大きさは$E_gamma$なので、不変質量の2#sym.wj;乗は
  $ (E_gamma + M)^2 - E_gamma^2 = M^2 + 2 E_gamma M $
  です。反応のあとの原子核と電子と陽電子の不変質量は、すべてが止まって見える系で最小の$M + 2 m$になるので、$M^2 + 2 E_gamma M >= (M + 2 m)^2$です。これを解いて
  $ E_gamma >= ((M + 2 m)^2 - M^2) / (2 M) = 2 m + (2 m^2) / M = 2 m (1 + m / M) $
  です。鉛では$m slash M = 0.511 slash (1.93 times 10^5) approx 2.6 times 10^(-6)$なので、$2 m$との差は
  $ 1.022 "MeV" times 2.6 times 10^(-6) approx 2.7 times 10^(-6) "MeV" $
  で、約2.7~eV大きいだけです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　全エネルギーは$2 times (1.00 + 0.511) "MeV" = 3.022$~MeV、全運動量は0です。2~つの光子の運動量は逆向きで大きさが等しいので、エネルギーも等しく、1~つ$1.511$~MeVです。
  ]
]

#answer("s7.3", [7.3], aim: [ディラック表示で行列$C$を具体的に作り、反交換の関係から$C$の性質と荷電共役の定理を確かめ、負のエネルギーの解に当てられること。], back: [#box[第3節]ステップ4・5のディラック表示とガンマ行列])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ブロックで書くと
  $ beta = mat(I, 0; 0, -I), quad alpha_2 = mat(0, sigma_2; sigma_2, 0) $
  なので
  $ gamma^2 = beta alpha_2 = mat(0, sigma_2; -sigma_2, 0), quad ii sigma_2 = mat(0, 1; -1, 0) $
  です。$C = ii gamma^2$のブロックは右上が$ii sigma_2$、左下が$-ii sigma_2$で、成分を並べるとステップ5の行列になります。

  $(ii sigma_2)^2 = -sigma_2^2 = -I$なので、$C^2$はブロックの対角に$-(ii sigma_2)^2 = I$が並び、$C^2 = I$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$alpha_1$は実数なので$alpha_1^* = alpha_1$です。$beta alpha_1 = -alpha_1 beta$、$alpha_2 alpha_1 = -alpha_1 alpha_2$を使うと
  $ C alpha_1 = ii beta alpha_2 alpha_1 = -ii beta alpha_1 alpha_2 = ii alpha_1 beta alpha_2 = alpha_1 C $
  です。$alpha_3$も同じです。また、$C beta = ii beta alpha_2 beta = -ii beta beta alpha_2 = -ii alpha_2$、$beta C = ii beta beta alpha_2 = ii alpha_2$なので、$C beta = -beta C$です。電荷$q$の方程式の両辺の複素共役をとって$-1$をかけると、ステップ4の式になります。

  左から$C$をかけ、$C alpha_k^* = alpha_k C$（$k = 1, 2, 3$）と$C (-beta) = beta C$で$C$を右へ移すと、$bold(alpha)^*$が$bold(alpha)$に、#h(1.2pt)$-beta m$が$+beta m$に戻り、$q$を$-q$に置きかえた方程式になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$psi^* = (0, 0, 1, 0)^upright(T) ee^(-ii m t)$で、$C$をかけると$C$の3#sym.wj;列めが残るので
  $ psi_"c" = (0, -1, 0, 0)^upright(T) ee^(-ii m t) $
  です。$ee^(-ii m t)$なのでエネルギーは$+m$、上の2~成分の2~つめだけが0でないので$Sigma_z$の固有値は$-1$で、スピンは下向きです。
  ]
]
