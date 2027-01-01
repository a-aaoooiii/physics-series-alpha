#import "/template/physics.typ": *

#ans-chapter([第8節　拘束と未定乗数])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [未定乗数法の3本の式を連立させて解き、停留点の中から最大と最小を選ぶこと。])[
  $h = x^2 + y^2 - 1$ とすると、$nabla f = (1, 1)$、$nabla h = (2 x, 2 y)$ なので
  $ 1 = 2 lambda x, quad 1 = 2 lambda y, quad x^2 + y^2 = 1 $
  です。はじめの2本から、$x$ と $y$ はどちらも $1 \/ (2 lambda)$ に等しいので、$x = y$ です。3本目に入れると $2 x^2 = 1$、つまり $x = y = plus.minus 1 \/ sqrt(2)$ です。

  $f$ の値は、$(1 \/ sqrt(2), 1 \/ sqrt(2))$ で最大 $sqrt(2)$、$(-1 \/ sqrt(2), -1 \/ sqrt(2))$ で最小 $-sqrt(2)$ です（$lambda = plus.minus 1 \/ sqrt(2)$）。

  $f$ の等高線は、傾き $-1$ の直線 $x + y = C$ です。$C = plus.minus sqrt(2)$ の直線は、原点からの距離が $sqrt(2) \/ sqrt(2) = 1$ で、半径1の円にちょうど接します。接点が、求めた2点です。
]
]

#pagebreak(weak:true)
#answer("s8.2", [8.2], aim: [未定乗数を使って、運動と拘束力を同時に求めること。拘束力は $lambda$ そのものではなく $lambda nabla h$ で、針金に垂直であることを確かめること。])[
  #strong[(1)]　$L' = (1 \/ 2) m (dot(x)^2 + dot(y)^2) - m g y + lambda (y - x tan alpha)$ です。$partial h \/ partial x = -tan alpha$、$partial h \/ partial y = 1$ なので
  $ m dot.double(x) = -lambda tan alpha, quad m dot.double(y) = -m g + lambda $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　拘束の条件 $y = x tan alpha$ を2回微分すると、$dot.double(y) = dot.double(x) tan alpha$ です。(1) の2本を入れると
  $ (-m g + lambda) / m = (-lambda tan alpha) / m tan alpha, quad "つまり" quad lambda (1 + tan^2 alpha) = m g $
  です。$1 + tan^2 alpha = 1 \/ cos^2 alpha$ なので、$lambda = m g cos^2 alpha$ です。拘束力は $lambda nabla h = lambda (-tan alpha, 1)$ で、針金の向き $(cos alpha, sin alpha)$ との内積は $lambda (-sin alpha + sin alpha) = 0$、つまり針金に垂直です。大きさは
  $ lambda sqrt(tan^2 alpha + 1) = lambda / (cos alpha) = m g cos alpha $
  です。$lambda$ そのもの（$m g cos^2 alpha$）は垂直抗力の大きさとは違い、$lambda nabla h$ が拘束力です。加速度は、$dot.double(x) = -g cos^2 alpha tan alpha = -g sin alpha cos alpha$、$dot.double(y) = dot.double(x) tan alpha = -g sin^2 alpha$ なので、大きさは $g sin alpha sqrt(cos^2 alpha + sin^2 alpha) = g sin alpha$ で、針金に沿って下向きです。
  ]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [懸垂線の長さとたるみを、双曲線関数の値で計算すること。放物線の近似と比べること。])[
  #strong[(1)]　$a \/ c = 2$ なので、鎖の長さは $2 c sinh 2 = 1.0 times 3.627$~m $approx 3.63$~m です。たるみは $c (cosh 2 - 1) = 0.50 times 2.762$~m $approx 1.38$~m です。

  #strong[(2)]　$c cosh (x \/ c) approx c + x^2 \/ (2 c)$ なので、たるみはおよそ $a^2 \/ (2 c) = 1.0 \/ 1.0$~m $= 1.0$~m です。(1) より約28%小さく（本文の#study-ref("read-12")[解説例「鎖のたるみ」]の $a \/ c = 1$ では約8%）、たるみが両端の間隔の3分の2ほどもある、このくらい大きなたるみでは、放物線の近似のずれが目に見えてきます。
]
]

#block(breakable:false)[
#answer("s8.4", [8.4], aim: [積分の形の条件を1つの定数の乗数で扱い、第一積分で形を求めること。鎖とは別の問題でも、ステップ4・5と同じ手順が使えることを確かめること。])[
  #strong[(1)]　ひもの長さ $ell[y] = integral_(-a)^a sqrt(1 + y'^2) dif x$ を使うと、$A - lambda (ell - ell_upright(c))$ の被積分関数は、定数の項（$lambda ell_upright(c)$）を除いて
  $ f = y - lambda sqrt(1 + y'^2) $
  です。長さの条件は、関数 $y$ 全体についての1本の式（場所ごとの式ではない）なので、乗数は1つの定数で足ります。

  #strong[(2)]　$f$ は $x$ を含まないので、第一積分を使います。$partial f \/ partial y' = -lambda y' \/ sqrt(1 + y'^2)$ なので
  $ y' (partial f) / (partial y') - f = (-lambda y'^2) / sqrt(1 + y'^2) - y + lambda sqrt(1 + y'^2) = lambda / sqrt(1 + y'^2) - y $
  です（$lambda$ の2つの項は、分母を $sqrt(1 + y'^2)$ にそろえると $lambda (1 + y'^2 - y'^2) \/ sqrt(1 + y'^2)$ です）。これが一定なので、その値を $-C$ と書くと $y - C = lambda \/ sqrt(1 + y'^2)$ です。

  円 $x^2 + (y - C)^2 = lambda^2$ を $x$ で微分すると $x + (y - C) y' = 0$ なので、$y' = -x \/ (y - C)$ です。
  $ 1 + y'^2 = ((y - C)^2 + x^2) / (y - C)^2 = lambda^2 / (y - C)^2 $
  なので、上半分（$y - C > 0$、$lambda > 0$）では $sqrt(1 + y'^2) = lambda \/ (y - C)$、つまり $y - C = lambda \/ sqrt(1 + y'^2)$ を満たします。長さの決まったひもで囲む面積を停留させる形は円の一部で、乗数 $lambda$ はその半径です。
]
]
