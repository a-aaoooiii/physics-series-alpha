#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [回転行列の積、直交行列の行列式、ユニタリ行列の確かめができること。], back: [#box[第8巻]#sym.wj;#box[第2節]（回転行列、行列の積）、#box[第8巻]#sym.wj;#box[第5節]（行列式）、#box[第8巻]#sym.wj;#box[第8・9節]（直交行列、ユニタリ行列、エルミート共役）。この巻では#box[第1・2・4・5・8節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　積を計算すると
  $ R(alpha) R(beta) = mat(cos alpha cos beta - sin alpha sin beta, -cos alpha sin beta - sin alpha cos beta; sin alpha cos beta + cos alpha sin beta, -sin alpha sin beta + cos alpha cos beta) $
  です。加法定理から、各成分は$cos(alpha + beta)$、#h(1.2pt)$-sin(alpha + beta)$、$sin(alpha + beta)$、$cos(alpha + beta)$なので、$R(alpha + beta)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$det(R^upright(T) R) = det(R^upright(T)) det R = (det R)^2$で、これが$det I = 1$に等しいので、$det R = plus.minus 1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$U^dagger$は、1~行めが$(1, -ii) slash sqrt(2)$、2~行めが$(-ii, 1) slash sqrt(2)$です。積の成分は
  $ (U^dagger U)_(1 1) = (1 + (-ii) ii) / 2 = 1, quad (U^dagger U)_(1 2) = (ii - ii) / 2 = 0 $
  です。同じように、$(U^dagger U)_(2 1) = 0$、$(U^dagger U)_(2 2) = 1$なので、$U^dagger U = I$です。行列式は
  $ det U = (1 times 1 - ii times ii) / 2 = 1 $
  です。
  ]
]

#answer("in2", [2], kind: [入口テスト], aim: [固有値と固有ベクトル、トレースの性質、行列の指数関数を計算できること。], back: [#box[第9巻]#sym.wj;#box[第1節]（固有値、固有ベクトル）、#box[第9巻]#sym.wj;#box[第2節]（トレース）、#box[第9巻]#sym.wj;#box[第6節]（行列の指数関数）。この巻では#box[第2〜5・8節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　固有ベクトルの成分を$x,y$とすると
  $ y=lambda x, quad x=lambda y $
  です。$x=0$なら$y=0$となるので、$x != 0$です。代入して$x=lambda^2 x$より、$lambda = plus.minus 1$です。$lambda = 1$の固有ベクトルは$(1, 1) slash sqrt(2)$、$lambda = -1$の固有ベクトルは$(1, -1) slash sqrt(2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　成分で書くと
  $ op("tr")(A B) = sum_i sum_k A_(i k) B_(k i) = sum_k sum_i B_(k i) A_(i k) = op("tr")(B A) $
  です。これを$S^(-1) A$と$S$に使うと、$op("tr")((S^(-1) A) S) = op("tr")(S (S^(-1) A)) = op("tr") A$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$G^2 = -I$から、$G^3 = -G$、$G^4 = I$と、4~つごとにくり返します。指数関数の級数を偶数の項と奇数の項に分けると
  $ ee^(theta G) = (1 - theta^2 / 2! + theta^4 / 4! - dots.c) I + (theta - theta^3 / 3! + dots.c) G = cos theta thin I + sin theta thin G $
  です。
  ]
]

#answer("in3", [3], kind: [入口テスト], aim: [$hat(L)_z$の固有関数、$l = 1$の固有値と昇降演算子、回転演算子のはたらきを確かめられること。], back: [#box[第41巻]#sym.wj;#box[第2〜4節]（角運動量演算子、角運動量の固有値、昇降演算子、軌道角運動量の固有関数）、#box[第41巻]#sym.wj;#box[第10節]（回転演算子）。この巻では#box[第4〜7節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$-ii ℏ thin partial slash partial phi$を$ee^(ii m phi)$にはたらかせると$-ii ℏ (ii m) ee^(ii m phi) = m ℏ thin ee^(ii m phi)$なので、固有関数で、固有値は$m ℏ$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$hat(L)^2$の固有値は$l (l + 1) ℏ^2 = 2 ℏ^2$、$hat(L)_z$の固有値は$m ℏ$（$m = -1, 0, 1$）です。昇降演算子の式から
  $ hat(L)_+ |1, 0 chevron.r = ℏ sqrt((1 - 0)(1 + 0 + 1)) thin |1, 1 chevron.r = sqrt(2) ℏ thin |1, 1 chevron.r $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ee^(ii m phi)$は$hat(L)_z$の固有値$m ℏ$の固有関数なので、$ee^(-ii alpha hat(L)_z slash ℏ) ee^(ii m phi) = ee^(-ii m alpha) ee^(ii m phi) = ee^(ii m (phi - alpha))$です。関数$f(phi) = ee^(ii m phi)$が$f(phi - alpha)$になり、形が$phi$の向きに$alpha$だけずれています。

  引数の符号は、回転前の角を$phi_0$として確かめられます。
  $ f((phi_0+alpha)-alpha)=f(phi_0) $
  回転前に$phi_0$でとった値が、回転後には$phi_0+alpha$に移っています。
  ]
]

#answer("in4", [4], kind: [入口テスト], aim: [パウリ行列の積、1~重項の状態、角運動量の合成でできる状態の数を確かめられること。], back: [#box[第42巻]#sym.wj;#box[第2節]（パウリ行列）、#box[第42巻]#sym.wj;#box[第5節]（角運動量の合成、3~重項と1~重項）。この巻では#box[第5〜8節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　積を計算すると
  $ sigma_x sigma_y = mat(0, 1; 1, 0) mat(0, -ii; ii, 0) = mat(ii, 0; 0, -ii) = ii sigma_z $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1~重項は$(lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$です。$hat(S)_z = hat(S)_(z 1) + hat(S)_(z 2)$は、#h(1.2pt)$lr(|arrow.t arrow.b chevron.r)$にも$lr(|arrow.b arrow.t chevron.r)$にも$(ℏ slash 2 - ℏ slash 2) = 0$をかけるので、固有値は0です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$j$は$abs(1 - 1 slash 2) = 1 slash 2$から$1 + 1 slash 2 = 3 slash 2$までなので、$j = 1 slash 2$（2~つの状態）と$j = 3 slash 2$（4~つの状態）です。合計は$2 + 4 = 6 = 3 times 2$です。
  ]
]

#answer("in5", [5], kind: [入口テスト], aim: [空間の反転での偶奇、同種のフェルミ粒子の排他、電気双極子遷移の選択則を使えること。], back: [#box[第39巻]#sym.wj;#box[第4節]（パリティ）、#box[第41巻]#sym.wj;#box[第4節]（$Y_(l m)$のパリティ）、#box[第44巻]#sym.wj;#box[第4・5節]（同種粒子、パウリの排他原理）、#box[第44巻]#sym.wj;#box[第3節]（選択則）。この巻では#box[第1・7・8節]で使います。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　反転で$z slash r$は$(-z) slash r = -z slash r$になるので、$Y_(1 0)$は$-1$~倍です（$(-1)^l$で$l = 1$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　2~つが同じ1~粒子の状態$phi$にいる状態は$phi(x_1) phi(x_2)$の形で、入れかえても変わりません。入れかえで符号が変わる条件と合わせると、$psi = -psi$なので$psi = 0$です。そのような状態はありません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　3dは$l = 2$です。選択則$Delta l = plus.minus 1$から行き先は$l = 1$か$3$で、$n <= 2$にあるのは2p（$l = 1$）だけです。1sと2s（$l = 0$）には移れません。
  ]
]
