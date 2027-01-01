#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [置換積分と部分積分を使い、無限大までの積分を計算できること。], back: [第1巻第6節（置換積分、部分積分）、第1巻第10節（無限大までの積分）。この巻では第2節から、確率密度関数の積分と期待値の計算に使います。])[
  #strong[(1)]　$u = x^2$とおくと$dif u = 2 x dif x$で、$x = 0$のとき$u = 0$、$x = 1$のとき$u = 1$です。
  $ integral_0^1 x ee^(-x^2) dif x = 1 / 2 integral_0^1 ee^(-u) dif u = 1 / 2 (1 - ee^(-1)) approx 0.316 $
  です。

  #strong[(2)]　$x$を微分し、$ee^(-x)$を積分すると
  $ integral_0^infinity x ee^(-x) dif x = [-x ee^(-x)]_0^infinity + integral_0^infinity ee^(-x) dif x = 0 + 1 = 1 $
  です。$x ee^(-x)$は、$x -> infinity$で0に近づきます。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [指数関数と対数関数のテイラー展開を使い、$(1 + x slash n)^n$の極限を求められること。], back: [第2巻第2節（指数関数、ネイピア数）、第2巻第4・5節（テイラー展開、テイラー級数）。この巻では第5節でポアソン分布を導くときと、第6節でスターリングの公式を使うときに使います。])[
  #strong[(1)]　$ee^x approx 1 + x + x^2 slash 2 + x^3 slash 6$です。$x = 0.1$では
  $ ee^(0.1) approx 1 + 0.1 + 0.005 + 0.000167 approx 1.10517 $
  です。次の項$x^4 slash 24 approx 4 times 10^(-6)$は、小数第5位を変えません。

  #strong[(2)]　$ln(1 + x) approx x - x^2 slash 2$です。$x = 2 slash n$を入れると
  $ n ln(1 + 2 / n) approx n (2 / n - 2 / n^2) = 2 - 2 / n $
  で、$n$が大きいと2に近づきます。$(1 + 2 slash n)^n = ee^(n ln(1 + 2 slash n))$なので、$ee^2 approx 7.39$に近づきます。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [偏微分と全微分で、2つの変数が少し変わったときの関数の変化を見積もれること。], back: [第4巻第6・7節（偏微分、全微分）。この巻では第9節で、誤差の伝播の式を導くのに使います。])[
  #strong[(1)]　$partial f slash partial x = y^2$、$partial f slash partial y = 2 x y$です。

  #strong[(2)]　$(2.00, 3.00)$では$y^2 = 9.00$、$2 x y = 12.0$なので、全微分で
  $ dif f = y^2 dif x + 2 x y dif y = 9.00 times 0.01 + 12.0 times 0.02 = 0.33 $
  です。正確には$2.01 times 3.02^2 - 2.00 times 3.00^2 = 18.332 - 18 = 0.332$で、差の0.002は、$dif x$や$dif y$の2次の項の分です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [ガウス積分を変数で微分してほかの積分を作ることと、フーリエ変換を計算できること。], back: [第10巻第6節（積分記号下の微分）、第10巻第7節（ガウス積分）、第10巻第5節（フーリエ変換）。この巻では第6節でガウス分布の分散を、第7節で特性関数を求めるのに使います。])[
  #strong[(1)]　左辺を$a$で微分すると、積分の中の$ee^(-a x^2)$が$-x^2 ee^(-a x^2)$になります。右辺は$sqrt(pi) a^(-1 slash 2)$の微分なので
  $ -integral_(-infinity)^infinity x^2 ee^(-a x^2) dif x = -1 / 2 sqrt(pi) a^(-3 slash 2), quad integral_(-infinity)^infinity x^2 ee^(-a x^2) dif x = 1 / (2 a) sqrt(pi / a) $
  です。

  #strong[(2)]　$x < 0$と$x > 0$に分けると
  $ tilde(f)(k) = integral_(-infinity)^0 ee^((1 - ii k) x) dif x + integral_0^infinity ee^(-(1 + ii k) x) dif x = 1 / (1 - ii k) + 1 / (1 + ii k) = 2 / (1 + k^2) $
  です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [2行2列の逆行列で連立方程式を解けることと、熱核が拡散方程式を満たすことを、微分して確かめられること。], back: [第8巻第6節（逆行列）、第15巻第9節（拡散方程式）、第26巻第3節（熱核）。この巻では第10節で最小2乗法の式を解くときと、第8節でランダムウォークから拡散方程式を導くときに使います。])[
  #strong[(1)]　係数の行列とその逆行列は
  $ A = mat(3, 1; 1, 1), quad A^(-1) = 1 / 2 mat(1, -1; -1, 3) $
  です（行列式は$3 - 1 = 2$）。したがって
  $ mat(x; y) = 1 / 2 mat(1, -1; -1, 3) mat(5; 3) = mat(1; 2) $
  です。$3 + 2 = 5$、$1 + 2 = 3$で、確かに満たします。

  #strong[(2)]　$ln G = -(1 slash 2) ln(4 pi D t) - x^2 slash (4 D t)$を微分すると
  $ (partial G) / (partial t) = G (-1 / (2 t) + x^2 / (4 D t^2)), quad (partial G) / (partial x) = -x / (2 D t) G $
  です。もう1~回$x$で微分すると
  $ (partial^2 G) / (partial x^2) = -1 / (2 D t) G + (x / (2 D t))^2 G = G (x^2 / (4 D^2 t^2) - 1 / (2 D t)) $
  で、$D$を掛けると$partial G slash partial t$と同じになります。
]
]
