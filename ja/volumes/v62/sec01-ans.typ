#import "/template/physics.typ": *
#import "qcirc.typ": *

#ans-chapter([第1節　量子ビット])

#set text(size:10pt)
#set par(leading:0.91em)
#answer("s1.1", [1.1], aim: [状態の係数から$theta$と$phi$を読み取り、全体の位相を除いてブロッホ球の上の点を求め、期待値の計算と一致することを確かめられること。], back: [#box[第1節]ステップ3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　（i） $alpha$は正の実数$1 slash sqrt(2)$で、$beta = -ii slash sqrt(2) = ee^(ii 3 pi slash 2) slash sqrt(2)$です。
  $ cos theta / 2 = 1 / sqrt(2), quad phi = (3 pi) / 2 $
  から$theta = pi slash 2$で、$bold(n) = (0, -1, 0)$（$ket(-ii)$）です。

  （ii） $alpha = sqrt(3) slash 2$から$theta = pi slash 3$です。$beta = -1 slash 2 = ee^(ii pi) slash 2$なので$phi = pi$で
  $ bold(n) = (sin pi / 3 cos pi, sin pi / 3 sin pi, cos pi / 3) = (-sqrt(3) / 2, 0, 1 / 2) $
  です。

  （iii） $alpha = ii slash sqrt(2)$は実数ではありません。全体に$-ii$をかけて、$alpha$を正の実数にすると
  $ -ii times 1 / sqrt(2) (ii ket(0) + ket(1)) = 1 / sqrt(2) (ket(0) - ii ket(1)) $
  で、（i）と同じ形です。$theta = pi slash 2$、$phi = 3 pi slash 2$、$bold(n) = (0, -1, 0)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　成分が$(alpha, beta)$の状態では
  $ sigma_x mat(alpha; beta) = mat(beta; alpha), quad sigma_y mat(alpha; beta) = mat(-ii beta; ii alpha), quad sigma_z mat(alpha; beta) = mat(alpha; -beta) $
  なので、左から$(alpha^*, beta^*)$をかけると
  $ chevron.l sigma_x chevron.r = alpha^* beta + beta^* alpha, quad chevron.l sigma_y chevron.r = -ii alpha^* beta + ii beta^* alpha, quad chevron.l sigma_z chevron.r = |alpha|^2 - |beta|^2 $
  です。$alpha = sqrt(3) slash 2$、$beta = -1 slash 2$を入れると
  $ chevron.l sigma_x chevron.r = 2 times sqrt(3) / 2 times (-1 / 2) = -sqrt(3) / 2, quad chevron.l sigma_y chevron.r = 0, quad chevron.l sigma_z chevron.r = 3 / 4 - 1 / 4 = 1 / 2 $
  で、（1）の$bold(n)$と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　（i）と（iii）は、全体に$ii$がかかっているだけのちがいで、ブロッホ球の上の同じ点になります。全体の位相は、状態の区別に関係しません。
  ]
]

#set text(size:11.1pt)
#set par(leading:1.38em)
#answer("s1.2", [1.2], aim: [計算基底と$ket(plus.minus)$の基底での確率を、内積とブロッホ球の式の両方から求め、球の上の角で説明できること。], back: [#box[第1節]ステップ4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　0が出る確率は
  $ cos^2 pi / 8 = (1 + cos (pi slash 4)) / 2 = (1 + 0.7071) / 2 approx 0.854 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$braket(+, psi) = (cos (pi slash 8) + sin (pi slash 8)) slash sqrt(2)$なので
  $ |braket(+, psi)|^2 = (cos^2 (pi slash 8) + 2 sin (pi slash 8) cos (pi slash 8) + sin^2 (pi slash 8)) / 2 = (1 + sin (pi slash 4)) / 2 approx 0.854 $
  です。この状態は$theta = pi slash 4$、$phi = 0$なので、$n_x = sin (pi slash 4) = 0.7071$で、$(1 + n_x) slash 2 approx 0.854$と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(n) = (sin 45 degree, 0, cos 45 degree)$は、$x z$#sym.wj;面の中で$z$#sym.wj;軸と$x$#sym.wj;軸のちょうど真ん中の向きです。$z$#sym.wj;軸とも$x$#sym.wj;軸とも$Theta = 45 degree$をなすので、どちらで測っても$+$の確率は$cos^2 (45 degree slash 2)$で等しくなります。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s1.3", [1.3], aim: [たくさんのコピーを測った割合からブロッホベクトルと状態を求め、ゆらぎを見積もれること。1回の測定の限界を説明できること。], back: [#box[第1節]ステップ3〜5])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$+$が出る割合は、$z$で$270 slash 300 = 0.9$、$x$で$240 slash 300 = 0.8$、$y$で$150 slash 300 = 0.5$です。$n = 2 P_+ - 1$なので
  $ n_z = 0.8, quad n_x = 0.6, quad n_y = 0 $
  で、#h(1.2pt)$|bold(n)| = sqrt(0.36 + 0 + 0.64) = 1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$cos theta = 0.8$から$theta approx 36.9 degree$、$n_y = 0$で$n_x > 0$なので$phi = 0$です。半分の角は、$cos^2 (theta slash 2) = (1 + cos theta) slash 2 = 0.9$、$sin^2 (theta slash 2) = 0.1$から
  $ ket(psi) = 3 / sqrt(10) ket(0) + 1 / sqrt(10) ket(1) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sqrt(0.9 times 0.1 slash 300) = sqrt(3 times 10^(-4)) approx 0.017$です。$n_z = 2 P_+ - 1$なので、$n_z$はその2~倍の$0.035$ほどずれえます。精度を10~倍にするには、測る数を100~倍にする必要があります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　1回の測定でわかるのは0か1かの1ビットだけで、測ると状態も出た方に変わるからです。$theta$と$phi$を知るには、(1)〜（3）のようにたくさんのコピーが要ります。
  ]
]
