#import "/template/physics.typ": *

#ans-chapter([第9節　固有値の数値計算])

#answer("s9.1", [9.1], aim: [べき乗法を手で進め、レイリー商の誤差が$(lambda_2 slash lambda_1)^2$の割合で小さくなることを確かめ、要る回数を見積もれること。], back: [#box[第9節]ステップ2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$A (1, 0) = (3, 1)$、$A (3, 1) = (10, 6)$、$A (10, 6) = (36, 28)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$bold(x)_1 = (3, 1)$、$bold(x)_2 = (10, 6)$、$bold(x)_3 = (36, 28)$のレイリー商は
  $ ((3, 1) dot (10, 6)) / 10 = 3.6, quad ((10, 6) dot (36, 28)) / 136 approx 3.8824, quad ((36, 28) dot (136, 120)) / 2080 approx 3.9692 $
  です。誤差は0.4、0.118、0.031で、比は0.29、0.26と、$(2 slash 4)^2 = 0.25$に近づいています。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(x)_0 = (bold(v)_1 + bold(v)_2) slash sqrt(2)$なので、$A^k bold(x)_0 = (4^k bold(v)_1 + 2^k bold(v)_2) slash sqrt(2)$で、レイリー商は
  $ (4 dot 16^k + 2 dot 4^k) / (16^k + 4^k) = 4 - (2 times 4^(-k)) / (1 + 4^(-k)) $
  です。$k$~回目の誤差は$2 slash (4^k + 1)$です。$k = 1, 2, 3$を代入すると上の値になります。誤差が$10^(-6)$以下になる条件は$4^k >= 2 times 10^6 - 1$です。$4^10 = 1048576$、$4^11 = 4194304$なので、11~回必要です。
  ]
]

#answer("s9.2", [9.2], aim: [2#sym.wj;行2#sym.wj;列の回転の角を求めて対角化し、回転で対角でない成分の2#sym.wj;乗の和がへることを、成分の2#sym.wj;乗の総和が変わらないことから示せること。], back: [#box[第9節]ステップ4])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$a = 2$、$b = 1$、$d = 0$なので
  $ tan 2 theta = (2 times 1) / (2 - 0) = 1 $
  です。$2 theta = pi slash 4$で、$theta = pi slash 8 = 22.5 degree$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$R^upright(T) A R$の対角成分は
  $ a cos^2 theta + 2 b sin theta cos theta + d sin^2 theta & = 2 times 0.853553 + 0.707107 approx 2.414214 \
    a sin^2 theta - 2 b sin theta cos theta + d cos^2 theta & = 2 times 0.146447 - 0.707107 approx -0.414214 $
  です。固有方程式は
  $ (2 - lambda)(0 - lambda) - 1 = lambda^2 - 2 lambda - 1 = 0 $
  で、その根$1 plus.minus sqrt(2)$と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　回転したあとの行列を$A' = R^upright(T) A R$とすると
  $ "tr"(A'^upright(T) A') = "tr"(R^upright(T) A^upright(T) A R) = "tr"(A^upright(T) A R R^upright(T)) = "tr"(A^upright(T) A) $
  で、成分の2#sym.wj;乗の総和は変わりません。1・2#sym.wj;行目と1・2#sym.wj;列目の2#sym.wj;行2#sym.wj;列の部分も、それだけで同じように回転されるので、その部分の2#sym.wj;乗の和も変わらず
  $ a'^2_(1 1) + a'^2_(2 2) + 2 a'^2_(1 2) = a_(1 1)^2 + a_(2 2)^2 + 2 a_(1 2)^2 $
  です。$a'_(1 2) = 0$なので、対角の2#sym.wj;乗の和は$2 a_(1 2)^2$ふえます。$a_(3 3)$は変わらないので、総和から対角を引いた、対角でない成分の2#sym.wj;乗の和は$2 a_(1 2)^2$へります。
  ]
]

#answer("s9.3", [9.3], aim: [格子の弦の小さな行列で固有ベクトルを確かめ、連続の弦とのずれが格子の間隔の2#sym.wj;乗に比例することと、ずらしでねらう固有値と逆反復の速さを見積もり、目的に合う方法を選べること。], back: [#box[第9節]ステップ3・5・6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　3~つのベクトルに$K$をかけると
  $ K (1, sqrt(2), 1) & = (2 - sqrt(2), 2 sqrt(2) - 2, 2 - sqrt(2)) = (2 - sqrt(2))(1, sqrt(2), 1) \
    K (1, 0, -1) & = (2, 0, -2) = 2 (1, 0, -1) \
    K (1, -sqrt(2), 1) & = (2 + sqrt(2), -2 sqrt(2) - 2, 2 + sqrt(2)) = (2 + sqrt(2))(1, -sqrt(2), 1) $
  です。固有値は$2 - sqrt(2) approx 0.586$、$2$、$2 + sqrt(2) approx 3.414$で、$4 sin^2 (j pi slash 8)$と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　比は$sin x slash x$（$x = pi slash (2(N + 1))$）です。$N = 3$では$x = pi slash 8$で$0.9745$、ずれは$-2.55%$です。$N = 9$では$x = pi slash 20$で$0.9959$、ずれは$-0.41%$です。比は約6.2で、間隔の比$10 slash 4 = 2.5$の2#sym.wj;乗6.25とほぼ合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sigma = 0$では、$K^(-1)$の固有値$1 slash 0.586$、$1 slash 2$、$1 slash 3.414$のうちいちばん大きいのは$1 slash 0.586$なので、いちばん低い固有値$2 - sqrt(2) approx 0.586$とその固有ベクトルに近づきます。2#sym.wj;番めとの比は$(1 slash 2) slash (1 slash 0.586) = 0.586 slash 2 approx 0.29$なので、固有ベクトルのずれは1~回ごとに約0.29~倍になります（レイリー商の誤差はその2#sym.wj;乗の約0.086~倍）。$sigma = 1.5$では、いちばん近い固有値は2（距離0.5）、次は0.586（距離0.914）なので、2に近づき、ずれは1~回ごとに$0.5 slash 0.914 approx 0.55$~倍です。真ん中の固有値も、ずらしでねらえます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$sigma = 0$の逆反復を選びます。1000#sym.wj;次の固有方程式は丸め誤差に極端に弱く、べき乗法はいちばん高い角振動数にしか近づきません。$sigma = 0$の逆反復なら、比が$sin^2 (pi slash 2002) slash sin^2 (2 pi slash 2002) approx 1 slash 4$なので、ずれは1~回ごとに約4#sym.wj;分の1になります。
  ]
]
