#import "/template/physics.typ": *
#import "qcirc.typ": *

#ans-chapter([第2節　量子ゲート])

#answer("s2.1", [2.1], aim: [行列の積でゲートどうしの関係を確かめ、位相のゲートを$z$#sym.wj;軸のまわりの回転として読み、ユニタリでない操作がゲートでない理由を言えること。], back: [#box[第2節]ステップ2・3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　まず$H X$を計算し、それに右から$H$をかけます。
  $ H X = 1 / sqrt(2) mat(1, 1; -1, 1), quad H X H = 1 / 2 mat(1, 1; -1, 1) mat(1, 1; 1, -1) = 1 / 2 mat(2, 0; 0, -2) = Z $
  同じように
  $ H Z = 1 / sqrt(2) mat(1, -1; 1, 1), quad H Z H = 1 / 2 mat(1, -1; 1, 1) mat(1, 1; 1, -1) = 1 / 2 mat(0, 2; 2, 0) = X $
  です。$Y$では
  $ H Y = 1 / sqrt(2) mat(ii, -ii; -ii, -ii), quad H Y H = 1 / 2 mat(0, 2 ii; -2 ii, 0) = mat(0, ii; -ii, 0) = -Y $
  です。$H$は$x$#sym.wj;軸と$z$#sym.wj;軸を入れかえ、$y$#sym.wj;軸の向きを逆にする回転だからです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　行列の積は
  $ X Z = mat(0, -1; 1, 0), quad Z X = mat(0, 1; -1, 0), quad ii X Z = mat(0, -ii; ii, 0) = Y $
  なので、$Z X = -X Z$、$Y = ii X Z$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$S$は$ket(1)$の成分に$ii$をかけるので
  $ S ket(+) = 1 / sqrt(2) (ket(0) + ii ket(1)) = ket(+ii), quad S ket(+ii) = 1 / sqrt(2) (ket(0) - ket(1)) = ket(-) $
  です。ブロッホ球では、#h(1.2pt)$+x$から$+y$へ、#h(1.2pt)$+y$から$-x$へと移り、#h(1.2pt)$+z$の側から見て反時計回りに$90 degree$ずつ回っています（$phi$が$0 -> pi slash 2 -> pi$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　行列の2~つの列がどちらも$ket(0)$の成分$(1, 0)$で、正規直交ではないので、ユニタリではありません。たとえば$ket(+)$は$sqrt(2) ket(0)$に移り、確率の和が2になります。もとが$ket(0)$か$ket(1)$かもわからず、もとに戻せません。
  ]
]

#set text(size:11.1pt)
#set par(leading:1.38em)
#answer("s2.2", [2.2], aim: [回転のゲートの式を、具体的な軸と角で行列に直し、ブロッホ球の回転の向き（右ねじ）と、パウリのゲート・アダマールゲートとの関係を確かめられること。], back: [#box[第2節]ステップ5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$R_x (pi slash 2) = cos (pi slash 4) I - ii sin (pi slash 4) X$なので
  $ R_x (pi / 2) = 1 / sqrt(2) mat(1, -ii; -ii, 1), quad R_x (pi / 2) ket(0) = 1 / sqrt(2) (ket(0) - ii ket(1)) = ket(-ii) $
  で、向きは$(0, -1, 0)$です。$x$#sym.wj;軸のまわりに右ねじの向きに$90 degree$~回すと、#h(1.2pt)$+y$は$+z$へ、#h(1.2pt)$+z$は$-y$へ移ります。

  $z$の向き$(0, 0, 1)$は$(0, -1, 0)$に移り、一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$alpha = pi$では$cos (pi slash 2) = 0$、$sin (pi slash 2) = 1$なので、回転の式に代入すると
  $ R_y (pi) = -ii Y = mat(0,-1;1,0) $
  です。全体の位相$-ii$を除いて$Y$と同じで、$Y$は$y$#sym.wj;軸のまわりの$180 degree$の回転です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(n) dot bold(sigma) = (X + Z) slash sqrt(2) = H$なので、$R_(bold(n)) (pi) = -ii bold(n) dot bold(sigma) = -ii H$です。両辺に$ii$をかけて、$H = ii R_(bold(n)) (pi)$です。$H$は、全体の位相$ii$を除いて、$bold(n)$のまわりの$180 degree$の回転です。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s2.3", [2.3], aim: [回路を順にたどって状態と確率を求め、ブロッホ球の回転の見方と一致することを確かめ、パルスの長さを回転の角から求められること。], back: [#box[第2節]ステップ6・7])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$H ket(0) = ket(+)$、$T ket(+) = (ket(0) + ee^(ii pi slash 4) ket(1)) slash sqrt(2)$で、さらに$H$をかけると
  $ 1 / 2 ((1 + ee^(ii pi slash 4)) ket(0) + (1 - ee^(ii pi slash 4)) ket(1)) $
  です。0が出る確率は
  $ abs(1 + ee^(ii pi slash 4))^2 / 4 = (2 + 2 cos (pi slash 4)) / 4 = (1 + cos (pi slash 4)) / 2 approx 0.854 $
  です。ブロッホ球では、$ket(+)$の向きが、$T$で$z$#sym.wj;軸のまわりに$45 degree$~回り、$H$で移されて
  $ (1, 0, 0) -> (cos 45 degree, sin 45 degree, 0) -> (0, -sin 45 degree, cos 45 degree) $
  となります。0が出る確率は$(1 + n_z) slash 2 = (1 + cos 45 degree) slash 2 approx 0.854$で、一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$pi$パルスは$omega_1 tau = pi$なので
  $ tau = pi / omega_1 = 1 / (2 times 5.0 times 10^6) "s" med = 1.0 times 10^(-7) "s" med = 100 "ns" $
  です。$pi slash 2$パルスはその半分の50~nsです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$R_x (pi slash 2) R_x (pi slash 2) = R_x (pi) = -ii X$なので、全体の位相を除いて$X$（NOT）のゲートです。1~回だけなら$R_x (pi slash 2) ket(0) = (ket(0) - ii ket(1)) slash sqrt(2)$で、1が出る確率は$sin^2 (pi slash 4) = 1 slash 2$です。
  ]
]
