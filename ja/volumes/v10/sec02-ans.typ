#import "/template/physics.typ": *

#ans-chapter([第2節　フーリエ級数])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [周期 $2 L$ のフーリエ係数を、定義の積分で求めること。値が飛ぶ点で、級数が左右の値の平均になることを確かめること。])[
  #strong[(1)]　$f$ は $-L < x < 0$ で0なので、積分は $0$ から $L$ までだけが残ります。
  $ a_0 = 1 / L integral_0^L 1 dif x = 1, quad a_n = 1 / L integral_0^L cos (n pi x) / L dif x = 1 / L [L / (n pi) sin (n pi x) / L]_0^L = 0 $
  $ b_n = 1 / L integral_0^L sin (n pi x) / L dif x = 1 / L [- L / (n pi) cos (n pi x) / L]_0^L = (1 - cos n pi) / (n pi) = (1 - (-1)^n) / (n pi) $
  なので、$n$ が偶数なら $b_n = 0$、奇数なら $b_n = 2 \/ (n pi)$ です。フーリエ級数は
  $ 1 / 2 + 2 / pi (sin (pi x) / L + 1 / 3 sin (3 pi x) / L + 1 / 5 sin (5 pi x) / L + dots.c) $
  です。$f - 1 \/ 2$ は、高さ $plus.minus 1 \/ 2$ の四角い波（奇関数）で、第1節の四角い波の係数 $4 \/ (n pi)$ の半分になっています。

  #strong[(2)]　$x = 0$ では、$sin$ の項がすべて0なので、級数の値は $1 \/ 2$ です。$x = 0$ は値が飛ぶ点で、左から近づくと0、右から近づくと1なので、その平均 $1 \/ 2$ に等しく、定理と合っています。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [偶関数なので $cos$ だけの級数になることを見抜き、部分積分で係数を求めること。連続な点で級数の値を使い、級数の和を求めること。])[
  #strong[(1)]　$|x|$ は偶関数なので、$b_n = 0$ です。係数 $a_n$ は、$0$ から $pi$ までの積分の2倍で、$0 < x < pi$ では $|x| = x$ です。まず
  $ a_0 = 2 / pi integral_0^pi x dif x = 2 / pi times pi^2 / 2 = pi $
  です。$n >= 1$ では、部分積分で
  $ integral_0^pi x cos n x dif x = [(x sin n x) / n]_0^pi - 1 / n integral_0^pi sin n x dif x = 0 - 1 / n [- (cos n x) / n]_0^pi = (cos n pi - 1) / n^2 $
  なので、$a_n = 2 ((-1)^n - 1) \/ (pi n^2)$ です。$n$ が偶数なら0、奇数なら $-4 \/ (pi n^2)$ です。フーリエ級数は
  $ |x| = pi / 2 - 4 / pi (cos x + (cos 3 x) / 3^2 + (cos 5 x) / 5^2 + dots.c) $
  です。くり返した三角形の波は、どこでも連続で、区分的になめらかなので、この式はすべての $x$（$-pi <= x <= pi$ では $|x|$）で成り立ちます。

  #strong[(2)]　$x = 0$ とおくと、$|0| = 0$、$cos 0 = 1$ なので
  $ 0 = pi / 2 - 4 / pi (1 + 1 / 3^2 + 1 / 5^2 + dots.c), quad "よって" quad 1 + 1 / 3^2 + 1 / 5^2 + dots.c = pi / 2 times pi / 4 = pi^2 / 8 $
  です。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [部分積分を2回使ってフーリエ係数を求めること。級数を使ってよい点（連続な点）を確かめてから、級数の和を求めること。])[
  #strong[(1)]　$x^2$ は偶関数なので $b_n = 0$ です。$a_0 = (2 \/ pi) integral_0^pi x^2 dif x = (2 \/ pi)(pi^3 \/ 3) = 2 pi^2 \/ 3$ で、定数の項は $a_0 \/ 2 = pi^2 \/ 3$ です。$n >= 1$ では、部分積分を1回すると
  $ integral_0^pi x^2 cos n x dif x = [(x^2 sin n x) / n]_0^pi - 2 / n integral_0^pi x sin n x dif x = - 2 / n integral_0^pi x sin n x dif x $
  です。残った積分は、本文のステップ3で求めた $(-1)^(n + 1) pi \/ n$ なので
  $ integral_0^pi x^2 cos n x dif x = - 2 / n times (-1)^(n + 1) pi / n = (-1)^n (2 pi) / n^2 $
  で、$a_n = (2 \/ pi)(-1)^n 2 pi \/ n^2 = 4 (-1)^n \/ n^2$ です。したがって
  $ x^2 = pi^2 / 3 + 4 sum_(n = 1)^infinity (-1)^n (cos n x) / n^2 $
  です。くり返した関数は、$x = plus.minus pi$ でも左右の値がどちらも $pi^2$ で連続なので、この式は端の点も含めて $-pi <= x <= pi$ で成り立ちます。

  #strong[(2)]　$x = pi$ は (1) で見たとおり連続な点なので、級数の値は $f(pi) = pi^2$ に等しくなります。$cos n pi = (-1)^n$ なので、$(-1)^n cos n pi = (-1)^(2 n) = 1$ で
  $ pi^2 = pi^2 / 3 + 4 sum_(n = 1)^infinity 1 / n^2, quad "よって" quad sum_(n = 1)^infinity 1 / n^2 = 1 / 4 (pi^2 - pi^2 / 3) = pi^2 / 6 $
  です。
]
]

#block(breakable:false)[
#answer("s2.4", [2.4], aim: [$sin$ の級数の係数を、部分積分を2回使って求めること。形の対称性から、どの部品が含まれないかを説明できること。])[
  $k = n pi \/ L$ とおき、$u = x (L - x)$ とします。$u' = L - 2 x$、$u'' = -2$ で、$u(0) = u(L) = 0$ です。部分積分を1回すると
  $ integral_0^L u sin k x dif x = [- (u cos k x) / k]_0^L + 1 / k integral_0^L u' cos k x dif x = 1 / k integral_0^L u' cos k x dif x $
  です。もう1回部分積分すると、$sin k L = sin n pi = 0$ なので
  $ 1 / k integral_0^L u' cos k x dif x = 1 / k ([(u' sin k x) / k]_0^L - 1 / k integral_0^L u'' sin k x dif x) = 2 / k^2 integral_0^L sin k x dif x $
  です。最後の積分は $[-(cos k x) \/ k]_0^L = (1 - cos n pi) \/ k$ なので
  $ b_n = 2 / L times 2 / k^3 (1 - (-1)^n) = (4 L^2) / (n^3 pi^3) (1 - (-1)^n) $
  です。$n$ が偶数なら $b_n = 0$、奇数なら $b_n = 8 L^2 \/ (n^3 pi^3)$ です。

  対称性：$f(L - x) = (L - x) x = f(x)$ なので、$f$ は $x = L \/ 2$ について左右対称です。偶数の $n$ の $sin(n pi x \/ L)$ は、$x$ を $L - x$ に変えると符号が変わる（$x = L \/ 2$ について点対称）ので、積の左半分と右半分が打ち消し合い、$b_n = 0$ です。

  係数は $1 \/ n^3$ のように小さくなり、本文の#study-ref("read-3")[解説例「中央をつまんだ弦」]の $1 \/ n^2$ より速く0に近づきます。

  形がなめらかなほど細かい部品が少ないことは、第4節で確かめます。
]
]
