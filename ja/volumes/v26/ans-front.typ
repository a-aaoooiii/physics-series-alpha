#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [$sin$ だけのフーリエ級数の係数を積分で求めること。値が飛ぶ点で、級数が左右の値の平均になることを言えること。], back: [第10巻第2節（フーリエ級数とその収束）。この巻では第2・4・5節で使います。])[
  #strong[(1)]　区間を $-pi < x < 0$ へ奇関数として延ばした関数のフーリエ級数なので
  $ b_n = 2 / pi integral_0^pi sin n x dif x = 2 / pi [-(cos n x) / n]_0^pi = 2 / (n pi) (1 - cos n pi) $
  です。$cos n pi = (-1)^n$ なので、$n$ が奇数なら $b_n = 4 \/ (n pi)$、偶数なら0です。

  #strong[(2)]　$x = 0$ では、どの項も $sin 0 = 0$ なので、級数の値は0です。奇関数として延ばした関数は、$x = 0$ で $-1$ から1へ飛ぶので、値が飛ぶ点では左右の平均 $(-1 + 1) \/ 2 = 0$ になる、という収束の定理と合います。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [積の形を入れて、偏微分方程式を2つの常微分方程式に分けること。両端の条件から、波数と角振動数が決まることを確かめること。], back: [第11巻第6節（変数分離法、モード展開）。この巻では第2・4〜6節で使います。])[
  #strong[(1)]　$u = X q$ を入れると $X q'' = v^2 X'' q$ です（$q''$ は $t$ で、$X''$ は $x$ での2回微分）。$v^2 X q$ で割ると
  $ (q'') / (v^2 q) = (X'') / X $
  で、左辺は $t$ だけ、右辺は $x$ だけの関数なので、どちらも同じ定数です。これを $-k^2$ とおいて、$X'' = -k^2 X$、$q'' = -v^2 k^2 q$ です。

  #strong[(2)]　$X = A cos k x + B sin k x$ で、$X(0) = 0$ から $A = 0$、$X(L) = 0$ から $sin k L = 0$ なので、$k = n pi \/ L$（$n = 1, 2, dots$）、$X = B sin(n pi x \/ L)$ です。$B != 0$ は任意です。分離定数が0なら直線、正の値 $mu^2$ なら左端で0になる形は $sinh(mu x)$ の定数倍です。どちらも右端でも0にすると恒等的に0です。$q$ は角振動数 $omega_n = v k = n pi v \/ L$ の単振動です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [ガウス積分とガウス関数のフーリエ変換を使えること。微分のフーリエ変換が $ii k$ のかけ算になることを使えること。], back: [第10巻第6・7節（フーリエ変換の性質、ガウス積分とガウス関数のフーリエ変換）。この巻では第3節で使います。])[
  #strong[(1)]　ガウス積分 $integral ee^(-a x^2) dif x = sqrt(pi \/ a)$ で $a = 1 \/ 2$ として、$sqrt(2 pi)$ です。

  #strong[(2)]　ガウス関数の変換の式
  $ ee^(-a x^2) quad "の変換は" quad sqrt(pi / a) ee^(-k^2 \/ (4 a)) $
  で、$a = 1 \/ (2 sigma^2)$ とおきます。このとき、係数は $sqrt(pi \/ a) = sigma sqrt(2 pi)$、指数は $k^2 \/ (4 a) = sigma^2 k^2 \/ 2$ なので、答えは $sigma sqrt(2 pi) ee^(-sigma^2 k^2 \/ 2)$ です。

  #strong[(3)]　$f'$ の変換は $ii k tilde(f)(k)$ で、これをもう1回使うと、$f''$ の変換は $(ii k)^2 tilde(f) = -k^2 tilde(f)(k)$ です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [球座標のラプラシアンを使って、$r$ だけによる解と、角による解を確かめること。], back: [第16巻第6節（曲線座標のラプラシアン）、第17巻第9節（球対称なラプラス方程式）。この巻では第6・9節で使います。])[
  #strong[(1)]　$u = u(r)$ なら、角の項は0で、$(1 \/ r^2)(r^2 u')' = 0$ です。$r^2 u'$ は定数で、それを $-B$ とおくと $u' = -B \/ r^2$、積分して $u = A + B \/ r$（$A$、$B$ は定数）です。

  #strong[(2)]　$u = r cos theta$ では $partial u \/ partial r = cos theta$ なので、$r$ の項は
  $ 1 / r^2 (partial) / (partial r) (r^2 cos theta) = (2 cos theta) / r $
  です。$theta$ の項は、$partial u \/ partial theta = -r sin theta$ から
  $ 1 / (r^2 sin theta) (partial) / (partial theta) (-r sin^2 theta) = 1 / (r^2 sin theta) (-2 r sin theta cos theta) = -(2 cos theta) / r $
  です。$phi$ の項は0なので、和は0です。$r cos theta=z$ なので、直交座標でも各変数で2回微分すれば0です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [比の判定で収束半径を求めること。実数の範囲では見えない特異点が、収束半径を決めることを説明できること。関数の内積を計算できること。], back: [第2巻第5節（収束半径）、第25巻第5・8節（収束円、正則関数のテイラー展開）、第8巻第10節（関数の内積）。この巻では第7・8節で使います。])[
  #strong[(1)]　$a_n = n + 1$ で、$abs(a_n \/ a_(n + 1)) = (n + 1) \/ (n + 2) -> 1$ なので、収束半径は1です。

  #strong[(2)]　$1 \/ (1 + x^2) = 1 - x^2 + x^4 - dots$（等比級数）で、$abs(x^2) < 1$ で収束するので、収束半径は1です。実数の $x$ では、$x = plus.minus 1$ で関数に何も起きません。けれども、複素数の $z$ では、$1 \/ (1 + z^2)$ は $z = plus.minus ii$ で限りなく大きくなる特異点をもちます。テイラー展開の収束半径は、中心から最も近い特異点までの距離で決まり、それが1です。

  #strong[(3)]　内積は
  $ chevron.l x^2 + c, 1 chevron.r = integral_(-1)^1 (x^2 + c) dif x = 2 / 3 + 2 c $
  で、これが0になるのは $c = -1 \/ 3$ のときです。$x^2 - 1 \/ 3$ は、この巻の第7節で出てくる $P_2$ の定数倍です。
]
]
