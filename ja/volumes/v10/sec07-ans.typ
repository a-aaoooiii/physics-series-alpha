#import "/template/physics.typ": *

#ans-chapter([第7節　ガウス関数と幅])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [ガウス積分の式 $integral upright(e)^(-a x^2) dif x = sqrt(pi \/ a)$ を、平行移動・$x^2$ の重み・平方完成と組み合わせて使うこと。])[
  #strong[(1)]　$u = x - b$ と置換すると、区間は $-infinity$ から $infinity$ のままなので、$a = 1 \/ c$ のガウス積分になり
  $ integral_(-infinity)^infinity upright(e)^(-(x - b)^2 \/ c) dif x = integral_(-infinity)^infinity upright(e)^(-u^2 \/ c) dif u = sqrt(pi c) $
  です。山をずらしても、面積は変わりません。

  #strong[(2)]　本文のステップ3の式で $a = 1 \/ 2$ とおくと
  $ integral_(-infinity)^infinity x^2 upright(e)^(-x^2 \/ 2) dif x = 1 / (2 a) sqrt(pi / a) = 1 times sqrt(2 pi) = sqrt(2 pi) $
  です。

  #strong[(3)]　指数を $(x - 1)^2$ で書くと、$-x^2 + 2 x = -(x - 1)^2 + 1$ なので
  $ integral_(-infinity)^infinity upright(e)^(-x^2 + 2 x) dif x = upright(e) integral_(-infinity)^infinity upright(e)^(-(x - 1)^2) dif x = upright(e) sqrt(pi) $
  です（最後は、(1) で $b = 1$、$c = 1$ としたものです）。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [ガウス関数の変換の式を使うこと。区切られた波の長さと、波数のぼやけの大きさを、数で見積もること。])[
  #strong[(1)]　定理で $sigma = 1$ とおくと、$upright(e)^(-x^2 \/ 2)$ の変換は
  $ sqrt(2 pi) upright(e)^(-k^2 \/ 2) $
  です。$x$ を $k$ に書きかえた同じ形 $upright(e)^(-k^2 \/ 2)$ に、定数 $sqrt(2 pi)$ がかかったものです。

  #strong[(2)]　波長が $lambda_0 = 0.50$~μm なので、$k_0 = 2 pi \/ lambda_0 approx 12.6 space "μm"^(-1)$ です。ふくらみの幅が $sigma = 2.0$~μm なので、$Delta k = 1 \/ sigma = 0.50 space "μm"^(-1)$ で
  $ (Delta k) / k_0 = 0.50 / 12.6 approx 0.040 $
  です。#study-ref("read-12")[解説例「ガウス関数の形で区切られた波」]の式 $lambda_0 \/ (2 pi sigma) = 0.50 \/ (2 pi times 2.0) approx 0.040$ とも一致します。ふくらみの幅が波長の4倍ほどでは、波数は4%ほどぼやけます。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [$Gamma(s + 1) = s Gamma(s)$ と $Gamma(1 \/ 2) = sqrt(pi)$ から値を求めること。置換して、積分をガンマ関数の形に直すこと。])[
  #strong[(1)]　$Gamma(5) = 4! = 24$ です。

  #strong[(2)]　$Gamma(7 \/ 2) = (5 \/ 2) Gamma(5 \/ 2) = (5 \/ 2)(3 \/ 4) sqrt(pi) = 15 sqrt(pi) \/ 8$ です。

  #strong[(3)]　$sqrt(x) = x^(3 \/ 2 - 1)$ なので、$integral_0^infinity sqrt(x) upright(e)^(-x) dif x = Gamma(3 \/ 2) = sqrt(pi) \/ 2$ です。

  #strong[(4)]　$t = x^2$ と置換すると、$x^4 = t^2$ で、$dif x$ は $dif t \/ (2 sqrt(t))$ に変わるので
  $ integral_0^infinity x^4 upright(e)^(-x^2) dif x = 1 / 2 integral_0^infinity t^(3 \/ 2) upright(e)^(-t) dif t = 1 / 2 Gamma(5 / 2) = 1 / 2 times (3 sqrt(pi)) / 4 = (3 sqrt(pi)) / 8 $
  です。
]
]

#block(breakable:false)[
#answer("s7.4", [7.4], aim: [3次元のガウス積分を、直交座標の積と球座標の2つの方法で求め、一致することを確かめること。])[
  #strong[(1)]　$upright(e)^(-(x^2 + y^2 + z^2)) = upright(e)^(-x^2) upright(e)^(-y^2) upright(e)^(-z^2)$ なので、3つのガウス積分の積になり
  $ integral.triple upright(e)^(-(x^2 + y^2 + z^2)) dif V = (sqrt(pi))^3 = pi^(3 \/ 2) $
  です。

  #strong[(2)]　被積分関数は $upright(e)^(-r^2)$ で $r$ だけで決まるので、球殻の体積 $4 pi r^2 dif r$ をかけて $r$ で積分すると
  $ integral_0^infinity upright(e)^(-r^2) 4 pi r^2 dif r = 4 pi integral_0^infinity r^2 upright(e)^(-r^2) dif r = 4 pi times sqrt(pi) / 4 = pi^(3 \/ 2) $
  です（$integral_0^infinity r^2 upright(e)^(-r^2) dif r = sqrt(pi) \/ 4$ は、#study-ref("read-13")[解説例「ガンマ関数で積分を求める」]の積分です）。2つの方法の結果は一致します。
]
]
