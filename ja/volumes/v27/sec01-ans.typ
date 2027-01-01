#import "/template/physics.typ": *

#ans-chapter([第1節　球面調和関数])

#answer("s1.1", [1.1], aim: [ルジャンドル多項式を微分して陪関数を作る手順と、それが陪方程式を満たすことを、具体的な $l$、$m$ で手を動かして確かめること。])[
  #strong[(1)]　$P_3 = (5 x^3 - 3 x) \/ 2$ を順に微分すると、$P'_3 = (15 x^2 - 3) \/ 2$、$P''_3 = 15 x$、$P'''_3 = 15$ です。定義の $(1 - x^2)^(m \/ 2)$ をかけて
  $ P_3^1 = 3 / 2 (5 x^2 - 1) sqrt(1 - x^2), quad P_3^2 = 15 x (1 - x^2), quad P_3^3 = 15 (1 - x^2)^(3 \/ 2) $
  です。$x = cos theta$ で書くと、$(3 \/ 2)(5 cos^2 theta - 1) sin theta$、$15 cos theta sin^2 theta$、$15 sin^3 theta$ です。$-1 < x < 1$ の零点は、順に2個（$x^2 = 1 \/ 5$）、1個（$x = 0$）、0個で、$l - m$ 個と合っています。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　$s = 1 - x^2$ と書き、$Theta = 3 x s^(1 \/ 2)$ とします。$dif s^(1 \/ 2) \/ upright(d) x = -x s^(-1 \/ 2)$ なので
  $ Theta' = 3 s^(1 \/ 2) - 3 x^2 s^(-1 \/ 2) = 3 (1 - 2 x^2) s^(-1 \/ 2) $
  です（$s - x^2 = 1 - 2 x^2$）。もう1回微分すると、$dif s^(-1 \/ 2) \/ upright(d) x = x s^(-3 \/ 2)$ なので
  $ Theta'' = 3 (-4 x s^(-1 \/ 2) + (1 - 2 x^2) x s^(-3 \/ 2)) = 3 x (-4 s + 1 - 2 x^2) s^(-3 \/ 2) = 3 x (2 x^2 - 3) s^(-3 \/ 2) $
  です。陪方程式の3つの項を、どれも $s^(-1 \/ 2)$ をくくり出した形で書きます。
  $ (1 - x^2) Theta'' = (6 x^3 - 9 x) s^(-1 \/ 2), quad -2 x Theta' = (12 x^3 - 6 x) s^(-1 \/ 2) $
  $ (6 - 1 / s) Theta = 18 x s^(1 \/ 2) - 3 x s^(-1 \/ 2) = (18 x (1 - x^2) - 3 x) s^(-1 \/ 2) = (15 x - 18 x^3) s^(-1 \/ 2) $
  足すと、$x^3$ の係数は $6 + 12 - 18 = 0$、$x$ の係数は $-9 - 6 + 15 = 0$ で、確かに0です。
  ]
]

#pagebreak(weak:true)
#answer("s1.2", [1.2], aim: [球面の上の積分 $dif Omega = sin theta dif theta dif phi$ の使い方と、実数の関数を $Y_(l m)$ の和に書きかえ、その和から球の中と外のポテンシャルを作る手順を確かめること。])[
  #strong[(1)]　$abs(Y_(1 1))^2 = (3 \/ (8 pi)) sin^2 theta$ です。$integral_0^pi sin^3 theta dif theta = integral_(-1)^1 (1 - x^2) dif x = 4 \/ 3$ なので
  $ integral abs(Y_(1 1))^2 dif Omega = 3 / (8 pi) times 2 pi times 4 / 3 = 1 $
  です。$overline(Y_(1 0)) Y_(1 1)$ は $ee^(ii phi)$ に比例し、$integral_0^(2 pi) ee^(ii phi) dif phi = 0$ なので、積分は0です。

  #strong[(2)]　問題の式から $Y_(1 1) + Y_(1, -1) = sqrt(3 \/ (8 pi)) sin theta dot (-ee^(ii phi) + ee^(-ii phi)) = -2 ii sqrt(3 \/ (8 pi)) sin theta sin phi$ なので
  $ sin theta sin phi = ii sqrt((2 pi) / 3) (Y_(1 1) + Y_(1, -1)) $
  です（$1 \/ (-2 ii) = ii \/ 2$、$(1 \/ 2) sqrt(8 pi \/ 3) = sqrt(2 pi \/ 3)$）。次に、$cos^2 theta = 1 \/ 3 + (1 \/ 3)(3 cos^2 theta - 1)$ と分けます。$1 = sqrt(4 pi) Y_(0 0)$、$3 cos^2 theta - 1 = sqrt(16 pi \/ 5) Y_(2 0)$ なので
  $ cos^2 theta = (2 sqrt(pi)) / 3 Y_(0 0) + 4 / 3 sqrt(pi / 5) Y_(2 0) $
  です。$cos^2 theta$ は $phi$ によらないので、$m = 0$ の項だけが現れます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　(2) から、球面の上の値は $V_0 (1 \/ 3 + (3 cos^2 theta - 1) \/ 3)$ で、$l = 0$ と $l = 2$ の項だけです。本文の#study-ref("read-1")[解説例「球面のポテンシャルが $V_0 x^2 \/ R^2$ のとき」]と同じく、$l$ の項に、中では $(r \/ R)^l$、外では $(R \/ r)^(l + 1)$ をかけて
  $ u_"中" = V_0 (1 / 3 + r^2 / (3 R^2) (3 cos^2 theta - 1)), quad u_"外" = V_0 (R / (3 r) + R^3 / (3 r^3) (3 cos^2 theta - 1)) $
  です。$r = R$ では、どちらも $V_0 cos^2 theta$ に戻ります。中心の値 $V_0 \/ 3$ は、$cos^2 theta$ の球面の上の平均 $1 \/ 3$ に $V_0$ をかけたもので、平均値の性質と合っています。
  ]
]

#pagebreak(weak:true)
#answer("s1.3", [1.3], aim: [点電荷の和の多重極モーメントを、$overline(Y_(l m))$ の値を足して求め、どの $m$ が残るかが電荷の並び方の対称性で決まることを確かめること。])[
  4つの電荷は、どれも $r' = d$、$theta' = pi \/ 2$ にあり、方位角は $q$ が $0$ と $pi$、$-q$ が $pi \/ 2$ と $3 pi \/ 2$ です。

  #strong[(1)]　$q_(0 0) = (1 \/ sqrt(4 pi)) (q + q - q - q) = 0$ です。$theta' = pi \/ 2$ では $cos theta' = 0$ なので $q_(1 0) = 0$ です。$q_(1 1) = -sqrt(3 \/ (8 pi)) d sum q_i ee^(-ii phi_i)$ で、和は $q (1 + (-1)) - q ((-ii) + ii) = 0$ です。$q_(1, -1)$ も、$ee^(ii phi_i)$ の和が同じく0なので0です。

  #strong[(2)]　$theta' = pi \/ 2$ では、$Y_(2 0)$ は $3 cos^2 theta' - 1 = -1$ に比例するので、$q_(2 0)$ は $sum q_i = 0$ に比例して0です。$Y_(2, plus.minus 1) prop sin theta' cos theta' = 0$ なので $q_(2, plus.minus 1) = 0$ です。$m = 2$ では、$ee^(-2 ii phi_i)$ が $phi_i = 0, pi$ で1、$phi_i = pi \/ 2, 3 pi \/ 2$ で $-1$ なので、$sum q_i ee^(-2 ii phi_i) = q + q - q (-1) - q (-1) = 4 q$ です。
  $ q_(2, plus.minus 2) = 4 q d^2 sqrt(15 / (32 pi)) $
  です。$m = -2$ では $ee^(2 ii phi_i)$ の和で、値は同じです。

  #colbreak()
  #strong[確認問題 1.3　解答の続き]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　問題の展開で $l = 2$ の項は
  $ 1 / (5 epsilon_0 r^3) (q_(2 2) Y_(2 2) + q_(2, -2) Y_(2, -2)) = 1 / (5 epsilon_0 r^3) times 4 q d^2 times 15 / (32 pi) times 2 sin^2 theta cos 2 phi $
  です。$ee^(2 ii phi) + ee^(-2 ii phi) = 2 cos 2 phi$ を使いました。数の係数は $(4 times 15 times 2) \/ (5 times 32 pi) = 3 \/ (4 pi)$ なので、まとめると
  $ (3 q d^2) / (4 pi epsilon_0 r^3) sin^2 theta cos 2 phi $
  です。直交座標では、$r^2 sin^2 theta cos 2 phi = x^2 - y^2$ なので、次の形です。
  $ (3 q d^2 (x^2 - y^2)) / (4 pi epsilon_0 r^5) $
  確かめとして、$x$ 軸の上の遠い点 $X$ を考えます。4つの電荷のポテンシャルの和は
  $ q / (4 pi epsilon_0) (1 / (X - d) + 1 / (X + d) - 2 / sqrt(X^2 + d^2)) $
  です。$d \/ X$ で展開すると
  $ 1 / (X minus.plus d) = 1 / X (1 plus.minus d / X + d^2 / X^2 + dots), quad 1 / sqrt(X^2 + d^2) = 1 / X (1 - d^2 / (2 X^2) + dots) $
  なので、かっこの中で最初に残る項は $2 d^2 \/ X^3 + d^2 \/ X^3 = 3 d^2 \/ X^3$ です。上の式で $y = 0$、$r = X$ とした値と合っています。
  ]
]
