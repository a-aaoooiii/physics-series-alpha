#import "/template/physics.typ": *

#ans-chapter([第5節　フーリエ変換])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [偶関数のフーリエ変換を $cos$ の積分で求めること。$k -> 0$ の極限が面積 $tilde(f)(0) = integral f dif x$ になることを確かめること。係数から和が積分に変わるしくみを説明すること。])[
  $f$ は偶関数なので、$tilde(f)(k) = 2 integral_0^a (1 - x \/ a) cos k x dif x$ です。2つの積分を求めます。
  $ integral_0^a cos k x dif x = (sin k a) / k $
  $ integral_0^a x cos k x dif x = [(x sin k x) / k]_0^a - 1 / k integral_0^a sin k x dif x = (a sin k a) / k + (cos k a - 1) / k^2 $
  したがって
  $ tilde(f)(k) = 2 [(sin k a) / k - 1 / a ((a sin k a) / k + (cos k a - 1) / k^2)] = (2 (1 - cos k a)) / (a k^2) $
  です。$1 - cos k a = 2 sin^2 (k a \/ 2)$ なので、$tilde(f)(k) = 4 sin^2 (k a \/ 2) \/ (a k^2)$ です。

  $k -> 0$ では $sin(k a \/ 2) approx k a \/ 2$ なので、$tilde(f)(k) -> 4 (k a \/ 2)^2 \/ (a k^2) = a$ です。三角形の山の面積は $(1 \/ 2) times 2 a times 1 = a$ で、一致します。

  周期 $2 L$ でくり返すと、山の外で $f = 0$ なので、係数は $c_n = tilde(f)(k_n) \/ (2 L) = tilde(f)(k_n) Delta k \/ 2 pi$ です（$Delta k = pi \/ L$）。$2 L c_n$ の点は同じ曲線 $tilde(f)(k)$ の上に間隔 $Delta k$ で並び、級数は幅 $Delta k$ の長方形の和です。

  $L -> infinity$ で $Delta k -> 0$ となり、和は逆変換の積分になります。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [片側だけの指数関数のフーリエ変換を求め、実数の関数の性質（共役が $-k$ の値になる）を確かめること。])[
  #strong[(1)]　$x < 0$ では $f = 0$ なので
  $ tilde(f)(k) = integral_0^infinity upright(e)^(-(a + ii k) x) dif x = 1 / (a + ii k) = (a - ii k) / (a^2 + k^2) $
  です（$a > 0$ なので、上端の値は0です）。実部は $a \/ (a^2 + k^2)$、虚部は $-k \/ (a^2 + k^2)$ です。

  #strong[(2)]　共役は $1 \/ (a - ii k)$ で、これは $tilde(f)$ の式の $k$ を $-k$ に変えた $1 \/ (a + ii (-k))$ に等しいので、$overline(tilde(f)(k)) = tilde(f)(-k)$ です。$f$ は実数の関数なので、本文のステップ3のとおりです。大きさの2乗は
  $ |tilde(f)(k)|^2 = tilde(f)(k) overline(tilde(f)(k)) = 1 / ((a + ii k)(a - ii k)) = 1 / (a^2 + k^2) $
  です。実部も虚部も0でないので、$tilde(f)$ は実数でも純虚数でもありません。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [逆変換の式で、波数の分布から $x$ の関数を求めること。波数の範囲 $K$ と、$x$ での広がりの関係を読むこと。])[
  $x != 0$ では
  $ f(x) = integral_(-K)^K upright(e)^(ii k x) (dif k) / (2 pi) = 1 / (2 pi) [upright(e)^(ii k x) / (ii x)]_(-K)^K = 1 / (2 pi) (upright(e)^(ii K x) - upright(e)^(-ii K x)) / (ii x) = (sin K x) / (pi x) $
  です。$x = 0$ では、被積分関数が $upright(e)^0 = 1$ なので、積分は $2 K \/ (2 pi)$ で、$f(0) = K \/ pi$ です。上の式で $x -> 0$ とした極限も、$sin K x approx K x$ から $K \/ pi$ で、一致します。

  初めて0になるのは $K x = pi$、つまり $x = pi \/ K$ です。含まれる波数の範囲 $K$ が広いほど、$f$ は $x = 0$ のまわりの狭い範囲に集まります。

  なお、この $f$ は遠くで $1 \/ abs(x)$ ほどでしか小さくならず、$integral |f| dif x$ は有限ではありません。定理の条件は変換が決まるための十分な条件で、満たさなくても変換が決まる関数もあります。
]
]

#block(breakable:false)[
#answer("s5.4", [5.4], aim: [奇関数のフーリエ変換が、純虚数で $k$ の奇関数になることを、計算で確かめること。])[
  $x > 0$ と $x < 0$ に分けると
  $ tilde(f)(k) = integral_0^infinity upright(e)^(-(a + ii k) x) dif x - integral_(-infinity)^0 upright(e)^((a - ii k) x) dif x = 1 / (a + ii k) - 1 / (a - ii k) $
  です。通分すると
  $ tilde(f)(k) = ((a - ii k) - (a + ii k)) / (a^2 + k^2) = - (2 ii k) / (a^2 + k^2) $
  で、純虚数です。$k$ を $-k$ に変えると符号が変わるので、$k$ の奇関数です。本文のステップ3の式 $tilde(f)(k) = -2 ii integral_0^infinity upright(e)^(-a x) sin k x dif x$ と比べると、$integral_0^infinity upright(e)^(-a x) sin k x dif x = k \/ (a^2 + k^2)$ もわかります。
]
]
