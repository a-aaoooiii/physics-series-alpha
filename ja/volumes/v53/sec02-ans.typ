#import "/template/physics.typ": *

#ans-chapter([第2節　ブロッホの定理])

#answer("s2.1", [2.1], aim: [並進の演算子がハミルトニアンと交換することを確かめ、周期的な境界条件から並進の固有値を数えて、ブロッホの定理の2~つの形が同じことを確かめ、ちがう波数のブロッホ関数が直交することを示せること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　どんな$psi$についても、$V(x + a) = V(x)$を使うと
  $ hat(T)_a (hat(H) psi)(x) &= -ℏ^2 / (2 m) psi''(x + a) + V(x + a) psi(x + a) \
  &= -ℏ^2 / (2 m) psi''(x + a) + V(x) psi(x + a) = hat(H) (hat(T)_a psi)(x) $
  なので、$hat(T)_a hat(H) = hat(H) hat(T)_a$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$c(a)^6 = 1$から$c(a) = ee^(2 pi ii j slash 6)$（$j = 0, 1, dots, 5$）で、$k = 2 pi j slash (6 a)$です。$j = 4$、$5$は$2 pi slash a$を引いてゾーンに入れると、$k = 0$、#h(1.2pt)$plus.minus pi slash (3 a)$、#h(1.2pt)$plus.minus 2 pi slash (3 a)$、$pi slash a$の6~つです。また、$u(x + a) = ee^(-ii k (x + a)) psi(x + a) = ee^(-ii k (x + a)) ee^(ii k a) psi(x) = u(x)$で、$u$は周期$a$をもちます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(T)_(bold(R))$は、周期的な結晶全体での積分の場所をずらすだけなので、内積を変えません。したがって
  $ chevron.l psi_(bold(k)) | psi_(bold(k')) chevron.r &= chevron.l hat(T)_(bold(R)) psi_(bold(k)) | hat(T)_(bold(R)) psi_(bold(k')) chevron.r \
  &= ee^(ii (bold(k') - bold(k)) dot bold(R)) chevron.l psi_(bold(k)) | psi_(bold(k')) chevron.r $
  です。$bold(k') - bold(k)$が逆格子ベクトルでなければ、$ee^(ii (bold(k') - bold(k)) dot bold(R)) != 1$となる格子点$bold(R)$があるので、内積は0です。
  ]
]

#answer("s2.2", [2.2], aim: [空の格子の帯のエネルギーを数え、周期的なポテンシャルのフーリエ係数が平面波を結ぶようすと、3~次元の縮退を求められること。], back: [#box[第2巻]#sym.wj;#box[第7節]のオイラーの公式と#box[第10巻]#sym.wj;#box[第3節]の複素フーリエ級数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$E = (k + G)^2 slash (pi slash a)^2 times E_1$です。$k = 0$では$G = 0$で0、$G = plus.minus 2 pi slash a$で$4 E_1$が2~つなので、$0$、$4 E_1$、$4 E_1$です。$k = pi slash a$では$(1 + 2 n)^2 E_1$で、$n = 0$と$-1$で$E_1$、$n = 1$と$-2$で$9 E_1$なので、$E_1$、$E_1$、$9 E_1$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$2 V_1 cos(2 pi x slash a) = V_1 ee^(2 pi ii x slash a) + V_1 ee^(-2 pi ii x slash a)$なので、0でないのは$V_(plus.minus 2 pi slash a) = V_1$だけです。ステップ5の和は
  $ sum_(G') V_(G - G') c_(G') = V_1 (c_(G - 2 pi slash a) + c_(G + 2 pi slash a)) $
  で、$c_G$はとなりの$c_(G plus.minus 2 pi slash a)$と、係数$V_1$で結ばれます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(k) = 0$では、エネルギーは$E = ℏ^2 abs(bold(G))^2 slash (2 m)$です。0でないいちばん短い逆格子ベクトルは、$(2 pi slash a)(plus.minus 1, 0, 0)$とその並べかえの6~つです。したがって
  $ E = ℏ^2 / (2 m) ((2 pi) / a)^2 = 4 E_1 $
  が、6重に縮退しています。

  3つの軸の選び方が3通り、各軸に正負の2通りがあります。ここではスピンを数えていません。
  ]
]

#answer("s2.3", [2.3], aim: [複素共役をとって、エネルギーが波数の符号によらないことを示し、#box[第39巻]の式とブロッホの定理を結びつけ、周期関数の方程式を導けること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$V$が実数なら、$hat(H)$も実数の演算子です。$hat(H) psi_(bold(k)) = E psi_(bold(k))$の両辺の複素共役をとると、$hat(H) psi_(bold(k))^* = E psi_(bold(k))^*$です。また
  $ psi_(bold(k))^* (bold(r) + bold(R)) = ee^(-ii bold(k) dot bold(R)) psi_(bold(k))^* (bold(r)) $
  なので、$psi_(bold(k))^*$は波数$-bold(k)$のブロッホ関数です。$bold(k)$のエネルギーの組と$-bold(k)$のエネルギーの組は同じなので、低い順に番号をつけると$E_n (-bold(k)) = E_n (bold(k))$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$cos K a = cos q a$から$q a = plus.minus K a + 2 pi n$（$n$は整数）、つまり$q = plus.minus (K + 2 pi n slash a)$です。$E = ℏ^2 q^2 slash (2 m) = ℏ^2 (K + G)^2 slash (2 m)$（$G = 2 pi n slash a$）で、空の格子の帯です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$nabla (ee^(ii bold(k) dot bold(r)) u) = ee^(ii bold(k) dot bold(r)) (nabla + ii bold(k)) u$なので、#h(1.2pt)$nabla^2 (ee^(ii bold(k) dot bold(r)) u) = ee^(ii bold(k) dot bold(r)) (nabla + ii bold(k))^2 u$です。シュレディンガー方程式に入れて$ee^(ii bold(k) dot bold(r))$で割ると、ステップ4の式になります。
  ]
]
