#import "/template/physics.typ": *

#ans-chapter([第7節　オイラーの公式])

#answer("s7.1", [7.1], aim: [オイラーの公式で、$r upright(e)^(ii theta)$ の形と $x + ii y$ の形を行き来すること。べき乗は、絶対値のべきと偏角の倍で計算すること。級数に虚数を入れて、実部と虚部を分ける導き方を、自分の手でたどること。])[
  #strong[(1)]　オイラーの公式から
  $ upright(e)^(ii pi \/ 3) = cos pi / 3 + ii sin pi / 3 = 1 / 2 + sqrt(3) / 2 ii, quad upright(e)^(-ii pi \/ 2) = cos (- pi / 2) + ii sin (- pi / 2) = -ii $
  です。$cos (3 pi \/ 4) = -sqrt(2) \/ 2$、$sin (3 pi \/ 4) = sqrt(2) \/ 2$ なので
  $ 2 upright(e)^(3 ii pi \/ 4) = 2 (- sqrt(2) / 2 + sqrt(2) / 2 ii) = - sqrt(2) + sqrt(2) ii $
  です。

  #strong[(2)]　$|1 + ii| = sqrt(2)$ で、偏角は $pi \/ 4$ なので、$1 + ii = sqrt(2) upright(e)^(ii pi \/ 4)$ です。$|-sqrt(3) + ii| = sqrt(3 + 1) = 2$ で、$cos theta = -sqrt(3) \/ 2$、$sin theta = 1 \/ 2$ となる主値は $theta = 5 pi \/ 6$ なので、$-sqrt(3) + ii = 2 upright(e)^(5 ii pi \/ 6)$ です。

  $(1 + ii)^10$ は、絶対値を10乗し、偏角を10倍して
  $ (1 + ii)^10 = (sqrt(2))^10 upright(e)^(10 ii pi \/ 4) = 32 upright(e)^(5 ii pi \/ 2) = 32 upright(e)^(ii pi \/ 2) = 32 ii $
  です（$5 pi \/ 2 = 2 pi + pi \/ 2$ で、$upright(e)^(2 pi ii) = 1$ です）。

  #strong[(3)]　$(-ii theta)^k$ は、$k = 0, 1, 2, 3, 4, 5$ で $1$、$-ii theta$、$-theta^2$、$ii theta^3$、$theta^4$、$-ii theta^5$ なので
  $ sum_(k=0)^5 (-ii theta)^k / k! = (1 - theta^2 / 2! + theta^4 / 4!) - ii (theta - theta^3 / 3! + theta^5 / 5!) $
  です。実部は $cos theta$ の級数の5次まで、虚部は $sin theta$ の級数の5次までに $-1$ をかけたものです。第7節のステップ1と同じく、部分和をどこで止めてもこの形なので、級数の和は $cos theta - ii sin theta$ で、$upright(e)^(-ii theta) = cos theta - ii sin theta$ です。

  オイラーの公式で $theta$ を $-theta$ にかえた式（$cos (-theta) = cos theta$、$sin (-theta) = -sin theta$）と一致します。
]

#answer("s7.2", [7.2], aim: [三角関数を指数関数で書き、指数法則で計算してから三角関数に戻すこと。実部と虚部を比べて公式を導くこと。])[
  #strong[(1)]　2乗すると、$upright(e)^(ii theta) upright(e)^(-ii theta) = upright(e)^0 = 1$ なので
  $ cos^2 theta = (upright(e)^(2 ii theta) + 2 + upright(e)^(-2 ii theta)) / 4 = (2 cos 2 theta + 2) / 4 = (1 + cos 2 theta) / 2 $
  です（$upright(e)^(2 ii theta) + upright(e)^(-2 ii theta) = 2 cos 2 theta$ を使いました）。

  #strong[(2)]　#study-ref("read-20")[解説例「3倍角の公式」]と同じく、$c = cos theta$、$s = sin theta$ とすると
  $ cos 3 theta + ii sin 3 theta = (c + ii s)^3 = (c^3 - 3 c s^2) + ii (3 c^2 s - s^3) $
  です。虚部どうしを比べて、$c^2 = 1 - s^2$ を使うと
  $ sin 3 theta = 3 c^2 s - s^3 = 3 (1 - s^2) s - s^3 = 3 sin theta - 4 sin^3 theta $
  です。
]

#pagebreak(weak:true)
#answer("s7.3", [7.3], aim: [複素指数関数の絶対値と偏角から、点の動きを読むこと。$upright(e)^(lambda t)$ の微分が $lambda$ をかけることになるのを使い、実部の満たす式を導くこと。])[
  #strong[(1)]　$z(t) = upright(e)^(-0.5 t) upright(e)^(2 ii t)$ なので、$|z(t)| = upright(e)^(-0.5 t)$、偏角は $2 t$ です。点は、反時計回りに1秒あたり角2ずつ回りながら、原点からの距離がだんだん小さくなっていきます。原点に近づいていく、渦巻きの形です。1周（$2 t = 2 pi$、つまり $pi$ 秒）ごとに、距離は $upright(e)^(-0.5 pi) approx 0.21$ 倍になります。

  #strong[(2)]　$lambda = -0.5 + 2 ii$ とすると、$z' = lambda z$、$z'' = lambda^2 z$ です。
  $ lambda^2 = 0.25 + 2 times (-0.5)(2 ii) + (2 ii)^2 = 0.25 - 2 ii - 4 = -3.75 - 2 ii $
  なので
  $ lambda^2 + lambda + 4.25 = (-3.75 - 2 ii) + (-0.5 + 2 ii) + 4.25 = 0 $
  です。したがって $z'' + z' + 4.25 z = (lambda^2 + lambda + 4.25) z = 0$ です。複素数の値の関数の微分は、実部と虚部をそれぞれ微分したものなので、$z$ の実部 $x$ について $(op("Re") z)' = op("Re") z'$ です。

  左辺の実部をとると、係数 1、1、4.25 は実数なので
  $ x'' + x' + 4.25 x = op("Re") (z'' + z' + 4.25 z) = 0 $
  です。
]

#pagebreak(weak:true)
#answer("s7.4", [7.4], aim: [双曲線関数を指数関数の定義から扱い、三角関数と比べること。逆関数 $op("arsinh")$ で積分を求めること。複素数に広げた $cos$、$sin$ から、双曲線関数の関係を取り出すこと。])[
  #strong[(1)]　$(sinh x)' = cosh x$、$(cosh x)' = sinh x$ なので、商の微分から
  $ (tanh x)' = (cosh x dot cosh x - sinh x dot sinh x) / (cosh^2 x) = 1 / (cosh^2 x) $
  です（分子は $cosh^2 x - sinh^2 x = 1$）。分子と分母を $upright(e)^x$ で割ると
  $ tanh x = (1 - upright(e)^(-2 x)) / (1 + upright(e)^(-2 x)) $
  で、$x -> infinity$ では $upright(e)^(-2 x) -> 0$ なので、$tanh x$ は1に近づきます。

  #strong[(2)]　$op("arsinh") x$ の導関数は $1 \/ sqrt(1 + x^2)$ なので
  $ integral_0^(3 \/ 4) (dif x) / sqrt(1 + x^2) = op("arsinh") (3 / 4) = ln (3 / 4 + sqrt(1 + 9 / 16)) = ln (3 / 4 + 5 / 4) = ln 2 approx 0.693 $
  です（$op("arsinh") 0 = ln 1 = 0$）。

  #strong[(3)]　定義から
  $ cos^2 z = (upright(e)^(2 ii z) + 2 + upright(e)^(-2 ii z)) / 4, quad sin^2 z = (upright(e)^(2 ii z) - 2 + upright(e)^(-2 ii z)) / ((2 ii)^2) = - (upright(e)^(2 ii z) - 2 + upright(e)^(-2 ii z)) / 4 $
  なので、足すと $cos^2 z + sin^2 z = 4 \/ 4 = 1$ です。$z = ii x$ を入れると、$cos (ii x) = cosh x$、$sin (ii x) = ii sinh x$ なので
  $ cosh^2 x + (ii sinh x)^2 = cosh^2 x - sinh^2 x = 1 $
  が得られます。三角関数の $cos^2 z + sin^2 z = 1$ と、双曲線関数の $cosh^2 x - sinh^2 x = 1$ は、同じ式だったのです。
]
