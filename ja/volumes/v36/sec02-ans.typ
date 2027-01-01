#import "/template/physics.typ": *

#ans-chapter([第2節　分配関数])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [分配関数を書き、$ln Z$の微分で平均のエネルギーを求めること。温度の両極限での自由エネルギーの振るまいをつかむこと。], back: [第1節の確認問題1.1])[
  #strong[(1)]　$Z = 1 + x + x^2$です。$x = ee^(-beta epsilon)$を$beta$で微分すると$-epsilon x$なので
  $ chevron.l E chevron.r = -(partial ln Z) / (partial beta) = -1 / Z (dif Z) / (dif x) (partial x) / (partial beta) = (epsilon x (1 + 2 x)) / (1 + x + x^2) = (epsilon (x + 2 x^2)) / (1 + x + x^2) $
  です。$k_"B" T = epsilon$では$x = ee^(-1) approx 0.368$で
  $ chevron.l E chevron.r approx ((0.368 + 2 times 0.135) epsilon) / 1.503 approx 0.425 epsilon $
  となり、確認問題1.1と一致します。

  #strong[(2)]　温度が0に近づくと$x -> 0$で$Z -> 1$なので、$F = -k_"B" T ln Z -> 0$です（いちばん低い状態のエネルギー0）。温度が限りなく高くなると$x -> 1$で$Z -> 3$なので、$F approx -k_"B" T ln 3$で、温度に比例して負に大きくなります。
]
]

#pagebreak(weak:true)
#answer("s2.2", [2.2], aim: [無限に続く等間隔の準位の分配関数を等比級数で求め、高温では平均のエネルギーが$k_"B" T$に近づき、低温では熱容量が0に近づくことを確かめること。], back: [第2巻第5節の等比級数（入口テスト5）])[
  #strong[(1)]　$x = ee^(-beta epsilon)$（$0 < x < 1$）とすると、$z = 1 + x + x^2 + dots$は公比$x$の等比級数で、$z = 1 slash (1 - x) = 1 slash (1 - ee^(-beta epsilon))$です。

  #strong[(2)]　$ln z = -ln (1 - ee^(-beta epsilon))$なので
  $ chevron.l E chevron.r = -(partial ln z) / (partial beta) = (epsilon ee^(-beta epsilon)) / (1 - ee^(-beta epsilon)) = epsilon / (ee^(beta epsilon) - 1) $
  です。$k_"B" T >> epsilon$では$beta epsilon$が小さく、$ee^(beta epsilon) - 1 approx beta epsilon$なので、$chevron.l E chevron.r approx 1 slash beta = k_"B" T$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x=beta epsilon$とおき直します。(2)の平均を$x$で微分すると
  $ frac(dif chevron.l E chevron.r,dif x)=-frac(epsilon ee^x,(ee^x-1)^2) $
  です。これに$dif x slash upright(d) T=-epsilon slash (k_"B" T^2)$を掛けると
  $ C = (dif chevron.l E chevron.r) / (dif T) = k_"B" ((beta epsilon)^2 ee^(beta epsilon)) / (ee^(beta epsilon) - 1)^2 $
  です。$k_"B" T >> epsilon$では、分子も分母も$(beta epsilon)^2$の程度で、$C -> k_"B"$です。$k_"B" T << epsilon$では$C approx k_"B" (beta epsilon)^2 ee^(-beta epsilon)$で、0に急に近づきます。

  温度が低いと、いちばん下の状態から$epsilon$だけ上がる確率がとても小さく、エネルギーを受け取れなくなるからです（第6節）。
  ]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [自由エネルギーからエントロピーと圧力を導き、エントロピーが確率の対数の平均で書けることを示すこと。])[
  #strong[(1)]　$F = -k_"B" T ln Z$を$T$で微分すると
  $ S = -(partial F) / (partial T) = k_"B" ln Z + k_"B" T (partial ln Z) / (partial T) $
  です。$(partial ln Z slash partial T) = (partial ln Z slash partial beta)(dif beta slash upright(d) T) = (-chevron.l E chevron.r)(-1 slash (k_"B" T^2))$なので、第2項は$chevron.l E chevron.r slash T$で
  $ S = k_"B" ln Z + (chevron.l E chevron.r) / T = k_"B" (ln Z + beta chevron.l E chevron.r) $
  です。$T S = k_"B" T ln Z + chevron.l E chevron.r$なので、$U = F + T S = chevron.l E chevron.r$となり、本文のステップ1のとおり$-partial ln Z slash partial beta$に等しくなります。

  #strong[(2)]　$ln P_i = -beta E_i - ln Z$なので、$sum_i P_i = 1$を使うと
  $ -sum_i P_i ln P_i = beta sum_i P_i E_i + ln Z sum_i P_i = beta chevron.l E chevron.r + ln Z $
  です。$k_"B"$をかけると(1)の$S$になります。

  #strong[(3)]　$ln Z = N ln V + (V med "によらない項")$なので、$P = k_"B" T (partial ln Z slash partial V)_(T, N) = N k_"B" T slash V$です。理想気体の状態方程式で、気体の分配関数がこの形になることは第3節で確かめます。
]
]

#block(breakable:false)[
#answer("s2.4", [2.4], aim: [分配関数が積になることを使い、2~準位系のエントロピーの両極限を求めること。])[
  要素は区別でき、互いに影響しないので、$Z = (1 + ee^(-beta epsilon))^N$です。確認問題2.3(1)の$S = k_"B" (ln Z + beta chevron.l E chevron.r)$に、$chevron.l E chevron.r = N epsilon slash (ee^(beta epsilon) + 1)$を入れると
  $ S = N k_"B" (ln (1 + ee^(-beta epsilon)) + (beta epsilon) / (ee^(beta epsilon) + 1)) $
  です。高温では$beta epsilon -> 0$で、$S -> N k_"B" ln 2$です（どの要素も上下どちらにもいられます）。低温では$beta epsilon -> infinity$で、かっこの中の2~つの項がどちらも0に近づくので、$S -> 0$です（全部が下にいる1~通りです）。
]
]
