#import "/template/physics.typ": *

#ans-chapter([第5節　SO(3)とSU(2)])

#answer("s5.1", [5.1], aim: [直交行列が内積を変えないことと、鏡映がSO(3)に入らないことを確かめ、SO(3)の生成子を反対称行列で書けること。], back: [#study-ref("qin1")[入口テスト1]の直交行列、#box[第4節]ステップ3の生成子])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$(R bold(u)) dot (R bold(v)) = bold(u)^upright(T) R^upright(T) R bold(v) = bold(u)^upright(T) bold(v) = bold(u) dot bold(v)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　対角に$1$、$1$、#h(1.2pt)$-1$が並ぶ行列は、$R^upright(T) R = I$を満たしますが、行列式が$-1$なのでSO(3)に入りません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　反対称な行列は、対角が0で、$X_(1 2) = -X_(2 1)$などです。$X_(3 2) = a$、$X_(1 3) = b$、$X_(2 1) = c$とおくと、残りの成分は$X_(2 3) = -a$、$X_(3 1) = -b$、$X_(1 2) = -c$で
  $ X = mat(0, -c, b; c, 0, -a; -b, a, 0) = a J_x + b J_y + c J_z $
  です（#box[第4節]の$J_x$は3~行2~列が1、$J_y$は1~行3~列が1、$J_z$は2~行1~列が1）。
  ]
]

#answer("s5.2", [5.2], aim: [SU(2)の元がユニタリで行列式が1になることを確かめ、$U sigma_a U^dagger$が空間の回転になることと、生成子の交換関係を計算できること。], back: [#study-ref("qin4")[入口テスト4]のパウリ行列])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$c = cos(alpha slash 2)$、$s = sin(alpha slash 2)$とします。$(bold(n) dot bold(sigma))^dagger = bold(n) dot bold(sigma)$なので
  $ U^dagger U = (c I + ii s bold(n) dot bold(sigma))(c I - ii s bold(n) dot bold(sigma)) = c^2 I + s^2 (bold(n) dot bold(sigma))^2 = (c^2 + s^2) I = I $
  です。行列で書くと、対角が$c - ii s n_z$、$c + ii s n_z$、右上が$-ii s (n_x - ii n_y)$、左下が$-ii s (n_x + ii n_y)$なので
  $ det U = c^2 + s^2 n_z^2 + s^2 (n_x^2 + n_y^2) = c^2 + s^2 = 1 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　右上の成分は$ee^(-ii alpha slash 2) (-ii) ee^(-ii alpha slash 2) = -ii ee^(-ii alpha)$、左下は$ii ee^(ii alpha)$です。#h(1.2pt)$-sin alpha thin sigma_x + cos alpha thin sigma_y$の右上は$-sin alpha - ii cos alpha = -ii ee^(-ii alpha)$、左下は$-sin alpha + ii cos alpha = ii ee^(ii alpha)$で、同じです。したがって
  $ U sigma_y U^dagger = -sin alpha thin sigma_x + cos alpha thin sigma_y $
  で、$y$#sym.wj;軸の向きのベクトルは$(-sin alpha, cos alpha, 0)$に移ります。これは$R_z (alpha)$の2~列めと同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　積の公式で$bold(a) = bold(e)_x$、$bold(b) = bold(e)_y$とすると$sigma_x sigma_y = ii sigma_z$、逆の順では$sigma_y sigma_x = -ii sigma_z$です。したがって$[sigma_x, sigma_y] = 2 ii sigma_z$で、両辺を4で割ると$[sigma_x slash 2, sigma_y slash 2] = ii sigma_z slash 2$です。
  ]
]

#answer("s5.3", [5.3], aim: [SU(2)の積とSO(3)の積をくらべて#box[2対1]の対応を確かめ、$2 pi$で符号が変わることと、スピンの状態の回し方を計算できること。], back: [#box[第5節]ステップ6の#box[2対1]の対応])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$alpha = pi$では$cos(pi slash 2) = 0$、$sin(pi slash 2) = 1$なので、$U_x = -ii sigma_x$、$U_y = -ii sigma_y$、$U_z = -ii sigma_z$です。
  $ U_y U_x = (-ii)^2 sigma_y sigma_x = -(-ii sigma_z) = ii sigma_z = -U_z $
  です。空間の回転では$R_y (pi) R_x (pi) = R_z (pi)$なので、SO(3)の積は合いますが、SU(2)では$-U_z$になります。

  $U_z$と$-U_z$が同じ回転を表すので、2~つの積は矛盾しません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$cos((alpha + 2 pi) slash 2) = cos(alpha slash 2 + pi) = -cos(alpha slash 2)$、$sin(alpha slash 2 + pi) = -sin(alpha slash 2)$なので、$U_(bold(n)) (alpha + 2 pi) = -U_(bold(n)) (alpha)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ee^(-ii pi sigma_x slash 2) lr(|arrow.t chevron.r) = -ii sigma_x lr(|arrow.t chevron.r) = -ii lr(|arrow.b chevron.r)$です。#h(1.2pt)$lr(|arrow.t chevron.r)$の成分は0なので、上向きが出る確率は0です。$x$#sym.wj;軸のまわりに$180 degree$~回すと、スピンの向きは$+z$から$-z$に移ります。
  ]
]
