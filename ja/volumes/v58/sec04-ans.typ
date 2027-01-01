#import "/template/physics.typ": *

#ans-chapter([第4節　星の中のエネルギー輸送])

#answer("s4.1", [4.1], aim: [電子による散乱の不透明度を組成から求め、ランダムな散乱の距離の式を確かめ、不透明度から平均自由行程と拡散にかかる時間を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　ヘリウムの原子核1~つ（質量$4 m_p$）に電子が2~つあるので、電子の数の密度は$n_e = 2 rho slash (4 m_p) = rho slash (2 m_p)$です。よって
  $ kappa = (n_e sigma_"T") / rho = sigma_"T" / (2 m_p) approx 0.020 "m²/kg" $
  で、水素の半分です。同じ質量にふくまれる電子の数が半分だからです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$abs(bold(s)_1 + bold(s)_2)^2 = 2 ell^2 + 2 ell^2 cos theta$です。2~つの向きがばらばらなら、$cos theta$は$-1$から1までを同じ重みでとり、平均は0なので、2#sym.wj;乗の平均は$2 ell^2 = N ell^2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　平均自由行程は#box[$ell = 1 slash (kappa rho) = 1 slash (1 times 1.41 times 10^3)$~m] #box[$approx 7.1 times 10^(-4)$~m]（約0.7~mm）です。よって
  $ t approx R^2 / (ell c) = (6.957 times 10^8)^2 / (7.1 times 10^(-4) times 2.998 times 10^8) "s" med approx 2.3 times 10^12 "s" med approx 7 times 10^4 med "年" $
  です。電子による散乱だけの値（約1.8~cm）より平均自由行程がずっと短く、数万年になります。
  ]
]

#answer("s4.2", [4.2], aim: [拡散の流れから放射輸送の温度の勾配を導き、放射の定数を確かめ、光度と質量の関係を導き、使えること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$F = -(4 a_"rad" c T^3 slash (3 kappa rho)) dif T slash upright(d) r$を$L(r) = 4 pi r^2 F$に入れると
  $ L(r) = -(16 pi a_"rad" c r^2 T^3) / (3 kappa rho) (dif T) / (dif r) $
  です。$dif T slash upright(d) r$について解くと、$dif T slash upright(d) r = -3 kappa rho L(r) slash (16 pi a_"rad" c r^2 T^3)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$u slash (sigma T^4) = (pi^2 k_"B"^4 slash (15 ℏ^3 c^3)) slash (pi^2 k_"B"^4 slash (60 ℏ^3 c^2)) = 4 slash c$なので、$a_"rad" = 4 sigma slash c$です。計算すると
  $ a_"rad" = (4 times 5.670 times 10^(-8)) / (2.998 times 10^8) "J/(m³·K⁴)" approx 7.57 times 10^(-16) "J/(m³·K⁴)" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ステップ5の見積もりに、$kappa prop rho T^(-7 slash 2)$と、同じ置きかえの$overline(T) prop M slash R$、$overline(rho) prop M slash R^3$を入れると
  $ L prop (R overline(T)^4) / (kappa overline(rho)) prop (R overline(T)^(15 slash 2)) / overline(rho)^2 prop (R (M slash R)^(15 slash 2)) / (M slash R^3)^2 = M^(11 slash 2) R^(-1 slash 2) $
  です。不透明度が一定のときの$L prop M^3$（質量が10~倍なら光度は1000~倍）より、質量による変わり方がさらに急になります。
  ]
]

#answer("s4.3", [4.3], aim: [断熱変化の温度と圧力の関係と、放射で運ぶときの勾配を導き、対流が起こりやすい場所を説明できること。], back: [#box[第2節]ステップ2の静水圧平衡の式])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$P V = N k_"B" T$から$V = N k_"B" T slash P$です。$T V^(gamma - 1)$に入れると$T^gamma P^(1 - gamma) times$（定数）が一定なので、$T prop P^((gamma - 1) slash gamma)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　静水圧平衡は$dif P slash upright(d) r = -G M(r) rho slash r^2$です。放射輸送の勾配をこれで割り、$P slash T$をかけると
  $ (dif ln T) / (dif ln P) = P / T (dif T slash upright(d) r) / (dif P slash upright(d) r) = P / T (3 kappa rho L(r) slash (16 pi a_"rad" c r^2 T^3)) / (G M(r) rho slash r^2) = (3 kappa L(r) P) / (16 pi a_"rad" c G M(r) T^4) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　（2）の値は$kappa$と$L(r) slash M(r)$に比例します。不透明度の大きな層では$kappa$が大きく、中心の近くで$L(r)$が急に増える星では、小さな$M(r)$に対して$L(r)$が大きいので、どちらも（2）の値が断熱変化の$2 slash 5$をこえやすく、対流が起こります。
  ]
]
