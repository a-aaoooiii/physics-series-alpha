#import "/template/physics.typ": *

#ans-chapter([第1節　カノニカル分布])

#answer("s1.1", [1.1], aim: [ボルツマン因子から確率と平均を計算し、温度の高い極限と低い極限での確率の分かれ方をつかむこと。熱浴の状態数の対数を展開して、ボルツマン因子を自分で導くこと。], back: [第2巻第4節のテイラー展開])[
  #strong[(1)]　$k_"B" T = epsilon$なので、ボルツマン因子は$1$、$ee^(-1) approx 0.368$、$ee^(-2) approx 0.135$で、和は$1.503$です。確率は
  $ P_0 approx 1 / 1.503 approx 0.665, quad P_1 approx 0.368 / 1.503 approx 0.245, quad P_2 approx 0.135 / 1.503 approx 0.090 $
  です。エネルギーの平均は
  $ chevron.l E chevron.r = 0 times P_0 + epsilon P_1 + 2 epsilon P_2 approx (0.245 + 0.180) epsilon approx 0.425 epsilon $
  です。

  #strong[(2)]　温度を限りなく高くすると、どのボルツマン因子も1に近づくので、確率はどれも$1 slash 3$になります。温度を0に近づけると、$ee^(-epsilon slash (k_"B" T))$と$ee^(-2 epsilon slash (k_"B" T))$は0に近づくので、エネルギー0の状態の確率が1、ほかは0になります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　系がエネルギー$epsilon$の状態にいるとき、熱浴のエネルギーは$E_"全" - epsilon$です。確率の比は熱浴の状態数の比なので
  $ P_1 / P_0 = (W_"浴" (E_"全" - epsilon)) / (W_"浴" (E_"全")) = (1 - epsilon / E_"全")^M, quad ln (P_1 / P_0) = M ln (1 - epsilon / E_"全") approx -(M epsilon) / E_"全" $
  です。したがって$P_1 slash P_0 approx ee^(-M epsilon slash E_"全")$で、$k_"B" T = E_"全" slash M$とおけば$ee^(-epsilon slash (k_"B" T))$になります。熱浴の温度を$1 slash T = partial S_"浴" slash partial E = k_"B" M slash E_"全"$から求めても、同じ$k_"B" T = E_"全" slash M$です。

  捨てた2次の項$M (epsilon slash E_"全")^2 slash 2 = (epsilon slash (k_"B" T))^2 slash (2 M)$は、$M$が大きければ0に近づきます。
  ]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [大気の高さによる密度の式を使い、分子の質量の違いで組成がどれだけ変わるかを見積もること。])[
  #strong[(1)]　酸素の分子の質量は$5.315 times 10^(-26)$~kgなので
  $ z_0 = (1.381 times 10^(-23) times 250) / (5.315 times 10^(-26) times 9.8) "m" approx 6.6 times 10^3 "m" $
  です。

  #strong[(2)]　高さ$z$での比は、地上での比に、酸素と窒素のボルツマン因子の比をかけたものです。質量の差は$4 times 1.661 times 10^(-27)$~kgなので
  $ exp(-((m_"酸素" - m_"窒素") g z) / (k_"B" T)) = exp(-(6.64 times 10^(-27) times 9.8 times 10^4) / (1.381 times 10^(-23) times 250)) = ee^(-0.189) approx 0.83 $
  で、約0.83~倍です。重い酸素のほうが、高いところでは少し減ります。実際の大気では、100~kmほどより下では風でよく混ざるので、組成はほとんど変わりません。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [エネルギーの値の確率には状態数がかかり、いちばん起こりやすいエネルギーが最低のエネルギーとは限らないことを確かめること。], back: [入口テスト4(2)の二項係数])[
  #strong[(1)]　エネルギーが$n epsilon$の微視状態は$binom(3, n)$~個あり、それぞれのボルツマン因子は$ee^(-n)$です。
  $ 1, quad 3 ee^(-1) approx 1.104, quad 3 ee^(-2) approx 0.406, quad ee^(-3) approx 0.050 $
  の和は$2.559$なので、確率は順に$0.391$、$0.431$、$0.159$、$0.019$です。いちばん起こりやすいのは$epsilon$で、エネルギー0ではありません。

  #strong[(2)]　要素の状態を、それぞれ下か上かで決めると、微視状態のボルツマン因子は、要素ごとの因子（下なら1、上なら$ee^(-1)$）の積です。8~個の和は、3~つの要素のそれぞれで「1か$ee^(-1)$」を選んでかけたものを、すべての選び方について足したものなので、$(1 + ee^(-1))(1 + ee^(-1))(1 + ee^(-1))$を展開したものと同じです。$(1 + ee^(-1))^3 approx 1.368^3 approx 2.559$で、(1)の和と一致します。
]
]
