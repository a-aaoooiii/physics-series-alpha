#import "/template/physics.typ": *

#ans-chapter([第4節　エネルギーのゆらぎ])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [$ln Z$の2階微分でエネルギーの分散を求め、それが$k_"B" T^2 C_V$と一致することを、2~準位系で確かめること。])[
  #strong[(1)]　$ln Z = N ln (1 + ee^(-beta epsilon))$なので
  $ (partial ln Z) / (partial beta) = -(N epsilon) / (ee^(beta epsilon) + 1), quad (partial^2 ln Z) / (partial beta^2) = (N epsilon^2 ee^(beta epsilon)) / (ee^(beta epsilon) + 1)^2 $
  です。熱容量は$chevron.l E chevron.r = N epsilon slash (ee^(beta epsilon) + 1)$を$T$で微分して$C_V = N k_"B" (beta epsilon)^2 ee^(beta epsilon) slash (ee^(beta epsilon) + 1)^2$なので、$k_"B" T^2 C_V = N epsilon^2 ee^(beta epsilon) slash (ee^(beta epsilon) + 1)^2$で、分散と一致します。上にいる確率$x = 1 slash (ee^(beta epsilon) + 1)$を使うと、どちらも$N epsilon^2 x (1 - x)$です。

  #strong[(2)]　$beta epsilon = 1$なので
  $ chevron.l E chevron.r = (100 epsilon) / (ee + 1) approx 26.9 epsilon, quad sigma_E = sqrt((100 ee) / (ee + 1)^2) epsilon approx sqrt(19.7) epsilon approx 4.43 epsilon $
  です。相対的なゆらぎは約0.16で、要素が100~個では、まだかなりゆらぎます。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [分散を確率から直接計算した値と、熱容量から計算した値が一致することを、数で確かめること。], back: [第1節の確認問題1.1、第2節の確認問題2.1])[
  #strong[(1)]　確率は$P_0 approx 0.665$、$P_1 approx 0.2447$、$P_2 approx 0.0900$です（確認問題1.1）。
  $ chevron.l E^2 chevron.r = (1^2 times 0.2447 + 2^2 times 0.0900) epsilon^2 approx 0.605 epsilon^2 $
  です。平均は$chevron.l E chevron.r=(P_1+2P_2)epsilon approx 0.4248 epsilon$です。丸める前の確率で差をとると
  $ frac(sigma_E^2,epsilon^2)=P_1+4 P_2-(P_1+2 P_2)^2 approx 0.60485-0.18045 approx 0.424 $
  です。2乗の平均と平均の2乗は、ともにエネルギーの2乗の単位を持ちます。

  #strong[(2)]　$chevron.l E chevron.r = epsilon f(x)$と書くと
  $ f(x) = (x + 2 x^2) / (1 + x + x^2), quad f'(x) = (1 + 4 x + x^2) / (1 + x + x^2)^2 $
  です。$x = ee^(-epsilon slash (k_"B" T))$の$T$による微分は$x epsilon slash (k_"B" T^2)$なので
  $ k_"B" T^2 C_V = k_"B" T^2 times epsilon f'(x) (x epsilon) / (k_"B" T^2) = (epsilon^2 x (1 + 4 x + x^2)) / (1 + x + x^2)^2 $
  です。$x = ee^(-1) approx 0.3679$では、分子は$0.3679 times 2.607 approx 0.959$、分母は$1.5032^2 approx 2.260$で、$0.424 epsilon^2$になり、(1)と一致します。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [エネルギーが$N$に比例する系で、相対的なゆらぎが$1 slash sqrt(N)$に比例することを使い、小さな体積のゆらぎを見積もれること。ゆらぎと応答の関係から、熱容量の符号と、大きな系で2~つの数え方が一致する理由を説明できること。])[
  #strong[(1)]　$C_V = a N k_"B"$なので、$sigma_E = sqrt(k_"B" T^2 a N k_"B") = k_"B" T sqrt(a N)$で
  $ sigma_E / (chevron.l E chevron.r) = (k_"B" T sqrt(a N)) / (a N k_"B" T) = 1 / sqrt(a N) $
  です。

  #strong[(2)]　体積は$(1.0 times 10^(-7))^3 space "m"^3 = 1.0 times 10^(-21) space "m"^3$なので
  $ N = (1.0 times 10^5 times 1.0 times 10^(-21)) / (1.381 times 10^(-23) times 300) approx 2.4 times 10^4 $
  です。相対的なゆらぎは$1 slash sqrt(2.5 times 2.4 times 10^4) approx 4.1 times 10^(-3)$です。

  #strong[(3)]　熱容量は、エネルギーの分散で$C_V = sigma_E^2 slash (k_"B" T^2)$と書けます。分散は、平均からのずれの2乗の平均なので0以上で、$C_V$も負になれません。また、大きな系では、相対的なゆらぎが$1 slash sqrt(N)$に比例してとても小さく、エネルギーはほとんど平均の値$U$に決まっています。そのため、エネルギーを$U$に固定した第35巻の数え方と同じ結果になります（違いは$ln N$の程度です）。
]
]
