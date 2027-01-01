#import "/template/physics.typ": *
#import "qcirc.typ": *

#ans-chapter([第10節　デコヒーレンス])

#answer("s10.1", [10.1], aim: [環境が1~個の量子ビットのときに縮約密度行列を計算し、環境の状態の内積でデコヒーレンスの大きさが決まることと、密度行列の純粋さとの関係を確かめられること。], back: [#box[第10節]ステップ1])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$X ket(+) = ket(+)$なので、CNOTのあとも全体は$(alpha ket(0) + beta ket(1)) ket(+)$で、積の状態のままです。$ket(E_0) = ket(E_1) = ket(+)$で$braket(E_1, E_0) = 1$なので、定理から
  $ rho_"A" = mat(|alpha|^2, alpha beta^*; alpha^* beta, |beta|^2) $
  で、はじめの状態の密度行列と同じです。Bの状態は、Aが0でも1でも同じ$ket(+)$なので、BはAの0・1について何も覚えていません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$ket(E_0) = cos chi ket(0) + sin chi ket(1)$で、$ket(E_1)$はこれに$X$をかけた$sin chi ket(0) + cos chi ket(1)$です。
  $ braket(E_1, E_0) = sin chi cos chi + cos chi sin chi = sin 2 chi $
  $chi = 0$ではステップ1の0、$chi = pi slash 4$では（1）の1です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$rho_"A"$は、対角が$1 slash 2$、非対角が$gamma slash 2$です。
  $ op("tr") rho_"A"^2 = 1 / 4 + gamma^2 / 4 + gamma^2 / 4 + 1 / 4 = (1 + gamma^2) / 2 $
  ブロッホベクトルは
  $ r_x - ii r_y = 2 rho_(0 1) = gamma, quad r_z = rho_(0 0) - rho_(1 1) = 0 $
  から$bold(r) = (gamma, 0, 0)$で、長さは$gamma$です。$op("tr") rho^2 = (1 + |bold(r)|^2) slash 2$とも合います。
  ]
]

#answer("s10.2", [10.2], aim: [弱いもつれやでたらめな位相が重なったときの倍率を、対数の近似と独立なずれの平均で見積もれること。], back: [#box[第10節]ステップ3・4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ee^(-N epsilon^2 slash 2) = ee^(-1)$から、$N = 2 slash epsilon^2 = 2 slash 10^(-4) = 2 times 10^4$~個です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　比は
  $ (cos^N epsilon) / ee^(-N epsilon^2 slash 2) = ee^(N (ln cos epsilon + epsilon^2 slash 2)) approx ee^(-N epsilon^4 slash 12) $
  です。$N epsilon^4 slash 12 = 100 times 10^(-4) slash 12 approx 8.3 times 10^(-4)$なので、比は約$1 - 8.3 times 10^(-4) approx 0.9992$で、ほとんど同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　1~回の平均は
  $ 1 / 4 ee^(-ii delta) + 1 / 2 + 1 / 4 ee^(ii delta) = (1 + cos delta) / 2 approx 1 - delta^2 / 4 $
  です。$N$~回独立に重なると
  $ (1 - delta^2 / 4)^N approx ee^(-N delta^2 slash 4) $
  です。1~回の$phi^2$の平均は$delta^2 slash 4 + delta^2 slash 4 = delta^2 slash 2$なので、$N$~回の和では$chevron.l phi^2 chevron.r = N delta^2 slash 2$で、$ee^(-chevron.l phi^2 chevron.r slash 2) = ee^(-N delta^2 slash 4)$と一致します。
  ]
]

#answer("s10.3", [10.3], aim: [エネルギーを失う変化の縮約密度行列から、確率とブロッホベクトルの時間変化を求め、$T_2 <= 2 T_1$の理由を説明し、ゲートの回数の目安を見積もれること。], back: [#box[第10節]ステップ6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$alpha = 0$、$beta = 1$なので、$ket(1)$の確率は$1 - p = ee^(-t slash T_1)$です。十分に時間がたつと$p -> 1$で、$rho_"A" = ketbra(0, 0)$になり、$op("tr") rho_"A"^2 = 1$です。エネルギーを環境に渡しきって、純粋な状態$ket(0)$に落ち着きます（はじめの状態の情報は残りません）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$alpha = beta = 1 slash sqrt(2)$なので、$rho_(0 0) = (1 + p) slash 2$、$rho_(1 1) = (1 - p) slash 2$、$rho_(0 1) = sqrt(1 - p) slash 2$です。
  $ r_x = 2 rho_(0 1) = ee^(-t slash (2 T_1)), quad r_z = rho_(0 0) - rho_(1 1) = p = 1 - ee^(-t slash T_1) $
  はじめ$(1, 0, 0)$にあった点が、北極$(0, 0, 1)$に向かいます（図10.1 (b)の赤）。非対角成分$rho_(0 1) = r_x slash 2$は$ee^(-t slash (2 T_1))$で減るので、この変化だけなら$T_2 = 2 T_1$です。

  でたらめな位相のように位相だけを乱す原因が独立にはたらくと、非対角成分にはさらに1より小さい倍率がかかり、もっと速く減ります。したがって$T_2 <= 2 T_1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ee^(-t slash (2 T_1)) = ee^(-1)$から$t = 2 T_1 = 200 thin "μs"$です。$200 thin "μs"slash (50 thin "ns") = 4000$~回です。
  ]
]
