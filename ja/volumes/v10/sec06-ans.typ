#import "/template/physics.typ": *

#ans-chapter([第6節　フーリエ変換の性質])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [のばす・縮める、平行移動、$upright(e)^(ii k_0 x)$ をかける性質を使い、積分をくり返さずに変換を求めること。平行移動では、変換の大きさが変わらないことを確かめること。])[
  #strong[(1)]　$f(x) = upright(e)^(-|x|)$ とすると、$upright(e)^(-a |x|) = f(a x)$ です。$c = a > 0$ の性質から
  $ 1 / a tilde(f)(k / a) = 1 / a times 2 / (1 + k^2 \/ a^2) = (2 a) / (a^2 + k^2) $
  で、第5節で積分して求めた結果と一致します。

  #strong[(2)]　$upright(e)^(-|x - 3|) = f(x - 3)$ なので、平行移動の性質から、変換は
  $ upright(e)^(-3 ii k) times 2 / (1 + k^2) $
  です。$|upright(e)^(-3 ii k)| = 1$ なので、大きさは $2 \/ (1 + k^2)$ で、$upright(e)^(-|x|)$ の変換と同じです。

  #strong[(3)]　$cos 2 x = (upright(e)^(2 ii x) + upright(e)^(-2 ii x)) \/ 2$ なので、$upright(e)^(ii k_0 x)$ をかける性質を $k_0 = plus.minus 2$ で使うと、変換は $1 \/ (1 + (k - 2)^2) + 1 \/ (1 + (k + 2)^2)$ です。$upright(e)^(-|x|)$ の変換を、$k = plus.minus 2$ に半分ずつずらした形です。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [角のある連続な関数でも、微分の変換が $ii k tilde(f)$ になることを、定義の積分で確かめること。])[
  $f$ の傾きは、$-a < x < 0$ で $1 \/ a$、$0 < x < a$ で $-1 \/ a$、$|x| > a$ で0です。定義の積分を2つに分けます。
  $ integral_(-a)^0 upright(e)^(-ii k x) dif x = [upright(e)^(-ii k x) / (-ii k)]_(-a)^0 = (upright(e)^(ii k a) - 1) / (ii k), quad integral_0^a upright(e)^(-ii k x) dif x = (1 - upright(e)^(-ii k a)) / (ii k) $
  なので、$f'$ の変換は
  $ 1 / a [(upright(e)^(ii k a) - 1) / (ii k) - (1 - upright(e)^(-ii k a)) / (ii k)] = (upright(e)^(ii k a) + upright(e)^(-ii k a) - 2) / (ii k a) = (2 cos k a - 2) / (ii k a) = (2 ii (1 - cos k a)) / (k a) $
  です（最後は、分母と分子に $ii$ をかけて $1 \/ ii = -ii$ を使いました）。一方
  $ ii k tilde(f)(k) = ii k times (2 (1 - cos k a)) / (a k^2) = (2 ii (1 - cos k a)) / (a k) $
  で、一致します。$f$ は $x = 0, plus.minus a$ に角がありますが、連続なので、本文のステップ4のとおり、微分の性質が成り立ちます。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [積分記号下の微分で求めた結果を、部分積分で確かめること。$n!\/ lambda^(n + 1)$ の式を使って積分を計算すること。])[
  $upright(e)^(-lambda x)$ を $-upright(e)^(-lambda x) \/ lambda$ の導関数と見て部分積分すると
  $ integral_0^infinity x upright(e)^(-lambda x) dif x = [- (x upright(e)^(-lambda x)) / lambda]_0^infinity + 1 / lambda integral_0^infinity upright(e)^(-lambda x) dif x = 0 + 1 / lambda times 1 / lambda = 1 / lambda^2 $
  です（$x -> infinity$ で $x upright(e)^(-lambda x) -> 0$ です）。#study-ref("read-11")[解説例「積分記号下の微分で、積分を作る」]の結果と一致します。

  $integral_0^infinity x^n upright(e)^(-lambda x) dif x = n! \/ lambda^(n + 1)$ で $n = 3$、$lambda = 2$ とおくと
  $ integral_0^infinity x^3 upright(e)^(-2 x) dif x = (3!) / 2^4 = 6 / 16 = 3 / 8 $
  です。
]
]

#block(breakable:false)[
#answer("s6.4", [6.4], aim: [$x f(x)$ の性質が使える条件を確かめ、変換を $k$ での微分で求めること。関数の偶奇から、変換の性質を見抜くこと。])[
  $integral |x| upright(e)^(-a |x|) dif x = 2 \/ a^2$ は有限なので、性質が使えます。$upright(e)^(-a |x|)$ の変換 $2 a \/ (a^2 + k^2)$ を $k$ で微分すると、$-4 a k \/ (a^2 + k^2)^2$ なので
  $ ii (dif) / (dif k) (2 a) / (a^2 + k^2) = - (4 ii a k) / (a^2 + k^2)^2 $
  です。$x$ は奇関数、$upright(e)^(-a |x|)$ は偶関数なので、積 $x upright(e)^(-a |x|)$ は奇関数です。第5節ステップ3から、奇関数の変換は純虚数で $k$ の奇関数で、結果もそうなっています。
]
]
