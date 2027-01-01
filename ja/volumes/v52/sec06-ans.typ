#import "/template/physics.typ": *

#ans-chapter([第6節　フォノン])

#answer("s6.1", [6.1], aim: [基準座標が正準交換関係を満たすことと、運動エネルギーが波数ごとの和に分かれることを確かめ、生成消滅演算子の交換関係を導けること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　定義から
  $ [hat(Q)_k, hat(P)_(k')] = 1 / N sum_(n, m) ee^(-ii k n a) ee^(ii k' m a) [hat(u)_n, hat(p)_m] = (ii ℏ) / N sum_n ee^(-ii (k - k') n a) $
  です。$k = k'$ならすべての項が1で、和は$N$です。$k != k'$なら直交性で0です。したがって$ii ℏ delta_(k k')$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$hat(p)_n = (1 slash sqrt(N)) sum_k hat(P)_k ee^(-ii k n a)$を2~つかけて$n$で足すと
  $ sum_n hat(p)_n^2 = sum_(k, k') hat(P)_k hat(P)_(k') (1 / N sum_n ee^(-ii (k + k') n a)) = sum_k hat(P)_k hat(P)_(-k) = sum_k hat(P)_k hat(P)_k^dagger $
  です（$n$の和は$k' = -k$のときだけ$N$で、ほかは0）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(a)_(k')^dagger = (hat(Q)_(k')^dagger slash ell_(k') - ii ell_(k') hat(P)_(k') slash ℏ) slash sqrt(2)$、$hat(Q)_(k')^dagger = hat(Q)_(-k')$、$hat(P)_k^dagger = hat(P)_(-k)$を使うと
  $ [hat(a)_k, hat(a)_(k')^dagger] = 1 / 2 ((-ii ell_(k')) / (ell_k ℏ) [hat(Q)_k, hat(P)_(k')] + (ii ell_k) / (ℏ ell_(k')) [hat(P)_(-k), hat(Q)_(-k')]) $
  です。次の2~つを入れると、かっこの中は$(ell_(k') slash ell_k + ell_k slash ell_(k')) delta_(k k') = 2 delta_(k k')$で、$[hat(a)_k, hat(a)_(k')^dagger] = delta_(k k')$です。
  $ [hat(Q)_k, hat(P)_(k')] = ii ℏ delta_(k k'), quad [hat(P)_(-k), hat(Q)_(-k')] = -ii ℏ delta_(k k') $
  同じように
  $ [hat(a)_k, hat(a)_(k')] = 1 / 2 ((ii ell_(k')) / (ell_k ℏ) [hat(Q)_k, hat(P)_(-k')] + (ii ell_k) / (ℏ ell_(k')) [hat(P)_(-k), hat(Q)_(k')]) = 1 / 2 (-ell_(k') / ell_k + ell_k / ell_(k')) delta_(k, -k') $
  で、$k' = -k$では$omega_(-k) = omega_k$から$ell_(-k) = ell_k$なので、0です。
  ]
]

#answer("s6.2", [6.2], aim: [プランク分布でフォノンの平均の数を計算し、高温と低温の極限で平均のエネルギーがどうなるかを説明できること。], back: [#box[第2巻]#sym.wj;#box[第4節]の指数関数の展開])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　温度が同じなら、振動数が低いほどフォノンを1つ作るのに必要なエネルギーは小さくなります。$x=ℏ omega slash (k_"B" T)$を使って平均個数を比べます。

  31~meVのモードでは$x=31 slash 25.9 approx 1.20$なので
  $ chevron.l n chevron.r=frac(1,ee^(1.20)-1) approx 0.43 $
  です。4.1~meVのモードでは$x=4.1 slash 25.9 approx 0.158$なので
  $ chevron.l n chevron.r=frac(1,ee^(0.158)-1) approx 5.8 $
  です。振動数が低いほうのモードには、平均で約13倍のフォノンがあります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$x = ℏ omega slash (k_"B" T) << 1$では$ee^x - 1 approx x + x^2 slash 2$なので
  $ chevron.l n chevron.r approx 1 / (x (1 + x slash 2)) approx 1 / x - 1 / 2 $
  です。平均のエネルギーは$ℏ omega (1 slash x - 1 slash 2 + 1 slash 2) = ℏ omega slash x = k_"B" T$に近づきます。これは等分配則（#box[第36巻]#sym.wj;#box[第5節]）の値です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$T -> 0$では$x -> oo$で$chevron.l n chevron.r -> 0$なので、平均のエネルギーは零点エネルギー$ℏ omega slash 2$に近づきます。$ℏ omega = 31$~meVでは15.5~meVです。
  ]
]

#answer("s6.3", [6.3], aim: [散乱のエネルギーと運動量の関係から、中性子の波長の変化と、作られたフォノンの波数と$ℏ G$の分のずれを求め、$ℏ k$が本当の運動量でないことを示せること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　エネルギーは$82 - 31 = 51$~meVです。$E prop 1 slash lambda^2$なので
  $ lambda_"f" = 0.10 "nm" med times sqrt(82 / 51) approx 0.13 "nm" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$Delta k + q = G$から$q = G - Delta k = G - 1.2 pi slash a$です。ゾーン$-pi slash a < q <= pi slash a$に入るのは$G = 2 pi slash a$のときで、$q = 0.8 pi slash a$です。中性子が失った運動量は$-ℏ Delta k = -1.2 pi ℏ slash a$なので、$ℏ q$との差は
  $ ℏ q - (ℏ k_"i" - ℏ k_"f") = 0.8 pi ℏ slash a + 1.2 pi ℏ slash a = 2 pi ℏ slash a = ℏ G $
  で、運動量の保存は$ℏ G$の分だけゆるみます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(P)_0 = (1 slash sqrt(N)) sum_n hat(p)_n ee^0$なので、#h(1.2pt)$sum_n hat(p)_n = sqrt(N) hat(P)_0$です。$hat(a)_k^dagger$は$hat(Q)_(-k)$と$hat(P)_k$でできていて、$[hat(P)_0, hat(Q)_(-k)] = -ii ℏ delta_(0, -k) = 0$（$k != 0$）、$[hat(P)_0, hat(P)_k] = 0$なので、$[hat(P)_0, hat(a)_k^dagger] = 0$です。フォノンを作っても、結晶全体の運動量は変わりません。
  ]
]
