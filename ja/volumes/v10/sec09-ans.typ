#import "/template/physics.typ": *

#ans-chapter([第9節　畳み込み])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [四角い山どうしの畳み込みを、重なりの長さとして求めること。畳み込みの面積が、それぞれの面積の積になることを、積分の順番を入れかえて示すこと。])[
  #strong[(1)]　本文のステップ2で、幅 $a = 2$ の場合です。$x'$ の区間 $-1 < x' < 1$ と、$x$ だけずらした区間 $x - 1 < x' < x + 1$ の重なりの長さを求めると、$|x| < 2$ で $(r * r)(x) = 2 - |x|$、$|x| >= 2$ で0です。高さ2、底辺の幅4の三角形の山です。

  #strong[(2)]　畳み込みを $x$ で積分し、先に $x$ で積分するように順番を入れかえると
  $ integral_(-infinity)^infinity (f * h)(x) dif x = integral_(-infinity)^infinity f(x') [integral_(-infinity)^infinity h(x - x') dif x] dif x' $
  です。中の積分は、$u = x - x'$ と置換すると $integral h(u) dif u$ で、$x'$ によらないので
  $ integral_(-infinity)^infinity (f * h)(x) dif x = (integral_(-infinity)^infinity f(x') dif x') (integral_(-infinity)^infinity h(u) dif u) $
  です。(1) で確かめます。$r$ の面積は2なので、右辺は4です。三角形の面積も、底辺4と高さ2から4で、一致します。
]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [階段関数を含む関数の畳み込みを、積分の区間に注意して計算すること。畳み込み定理と $x f(x)$ の性質が、同じ答えを出すことを確かめること。])[
  #strong[(1)]　$e(x') e(x - x')$ が0でないのは、$x' > 0$ かつ $x - x' > 0$、つまり $0 < x' < x$ のときだけです。$x < 0$ ではこの区間がないので、畳み込みは0です。$x > 0$ では
  $ (e * e)(x) = integral_0^x upright(e)^(-x') upright(e)^(-(x - x')) dif x' = upright(e)^(-x) integral_0^x dif x' = x upright(e)^(-x) $
  です。まとめると、$(e * e)(x) = theta(x) x upright(e)^(-x) = x e(x)$ です。

  #strong[(2)]　畳み込み定理から、$e * e$ の変換は $1 \/ (1 + ii k)^2$ です。一方、$x e(x)$ の変換は、第6節の性質から
  $ ii (dif) / (dif k) 1 / (1 + ii k) = ii times (-ii) / (1 + ii k)^2 = 1 / (1 + ii k)^2 $
  で、一致します。
]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [ぼやけの重なりで幅の2乗が足されることを示し、使うこと。すき間で平均する操作が、波数ごとに数をかける操作であることを、計算で確かめること。])[
  #strong[(1)]　畳み込み定理から、重ねたぼやけの変換は $upright(e)^(-sigma_1^2 k^2 \/ 2) upright(e)^(-sigma_2^2 k^2 \/ 2) = upright(e)^(-(sigma_1^2 + sigma_2^2) k^2 \/ 2)$ で、幅 $sqrt(sigma_1^2 + sigma_2^2)$ のガウス関数の変換なので、幅の2乗が足されて
  $ sqrt(0.30^2 + 0.40^2) "mm" = sqrt(0.25) "mm" = 0.50 "mm" $
  です。

  #strong[(2)]　すき間の中での平均は
  $ 1 / a integral_(x - a \/ 2)^(x + a \/ 2) cos k_0 x' dif x' = 1 / (a k_0) [sin k_0 (x + a / 2) - sin k_0 (x - a / 2)] = (2 sin (k_0 a \/ 2)) / (k_0 a) cos k_0 x $
  です（最後は、$sin A - sin B = 2 cos((A + B) \/ 2) sin((A - B) \/ 2)$ を使いました）。模様の形 $cos k_0 x$ はそのままで、大きさに $sin(k_0 a \/ 2) \/ (k_0 a \/ 2)$ がかかります。これは、畳み込み定理で $r$ の変換 $2 sin(k_0 a \/ 2) \/ k_0$ を $a$ で割ったものです。

  波長がすき間の幅に等しいと、$k_0 a = 2 pi$ で、$sin pi = 0$ なので、測った値はどこでも0になり、模様はまったく見えません。

  すき間の中に、明るいところと暗いところがちょうど1周期分入り、平均が0になるからです。
]
]

#block(breakable:false)[
#answer("s9.4", [9.4], aim: [積の変換が変換の畳み込みになることを、デルタ関数との畳み込みで計算すること。波数をずらす性質と同じ答えになることを確かめること。])[
  $upright(e)^(-x^2 \/ 2)$ の変換を $F(k) = sqrt(2 pi) upright(e)^(-k^2 \/ 2)$ とします（第7節の定理で $sigma = 1$）。

  #strong[(1)]　$cos k_0 x = (upright(e)^(ii k_0 x) + upright(e)^(-ii k_0 x)) \/ 2$ で、$upright(e)^(plus.minus ii k_0 x)$ をかけると変換が $plus.minus k_0$ だけずれるので、変換は
  $ 1 / 2 [F(k - k_0) + F(k + k_0)] = sqrt(2 pi) / 2 [upright(e)^(-(k - k_0)^2 \/ 2) + upright(e)^(-(k + k_0)^2 \/ 2)] $
  です。

  #strong[(2)]　積の変換は、変換の畳み込みを $2 pi$ で割ったものなので
  $ 1 / (2 pi) integral_(-infinity)^infinity F(q) pi [delta(k - q - k_0) + delta(k - q + k_0)] dif q = 1 / 2 [F(k - k_0) + F(k + k_0)] $
  です（$delta(k - q - k_0)$ は $q = k - k_0$ での値を取り出します）。(1) と一致します。
]
]
