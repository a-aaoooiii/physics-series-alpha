#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [積の微分と合成関数の微分を、指数関数・対数関数・三角関数・双曲線関数に使えること。], back: [第1巻第3節（積の微分、合成関数の微分）、第2巻第2節（指数関数と自然対数の導関数）、第2巻第3節（三角関数の微分）、第2巻第7節（双曲線関数）。この巻では第1節から毎節使います])[
  #strong[(1)]　積の微分と、$(upright(e)^(-2 t))' = -2 upright(e)^(-2 t)$、$(sin 3 t)' = 3 cos 3 t$ から
  $ (upright(e)^(-2 t) sin 3 t)' = -2 upright(e)^(-2 t) sin 3 t + 3 upright(e)^(-2 t) cos 3 t = upright(e)^(-2 t) (3 cos 3 t - 2 sin 3 t) $
  です。

  #strong[(2)]　$u = 1 + t^2$ とすると、$(ln u)' = u' \/ u = 2 t \/ (1 + t^2)$ です。

  #strong[(3)]　1回微分すると $-omega sin (omega t - phi)$、もう1回微分すると $-omega^2 cos (omega t - phi)$ です。2回微分すると、もとの関数の $-omega^2$ 倍になります。

  #strong[(4)]　合成関数の微分から $(sinh 3 t)' = 3 cosh 3 t$ です（$sinh x = (upright(e)^x - upright(e)^(-x)) \/ 2$ を微分すると $cosh x$ になります）。
]

#answer("in2", [2], kind: [入口テスト], aim: [原始関数を使って定積分を計算すること。置換積分と部分積分を使えること。], back: [第1巻第5節（微積分の基本定理）、第1巻第6節（置換積分、部分積分）、第2巻第2節（$1 \/ x$ の積分と自然対数）。この巻では第2節と第4節で使います])[
  #strong[(1)]　$(-upright(e)^(-k t) \/ k)' = upright(e)^(-k t)$ なので
  $ integral_0^T upright(e)^(-k t) dif t = [-upright(e)^(-k t) / k]_0^T = (1 - upright(e)^(-k T)) / k $
  です。

  #strong[(2)]　$u = 1 + 2 x$ とすると $dif u = 2 dif x$ で、$x$ が0から1まで変わるとき $u$ は1から3まで変わります。
  $ integral_0^1 (dif x) / (1 + 2 x) = 1 / 2 integral_1^3 (dif u) / u = 1 / 2 ln 3 approx 0.549 $
  です。

  #strong[(3)]　$F' = upright(e)^t$、$G = t$ とすると、$F = upright(e)^t$、$G' = 1$ です。部分積分で
  $ integral_0^1 t upright(e)^t dif t = [t upright(e)^t]_0^1 - integral_0^1 upright(e)^t dif t = upright(e) - (upright(e) - 1) = 1 $
  です。
]

#answer("in3", [3], kind: [入口テスト], aim: [複素数を極形式とオイラーの公式で表せること。2次方程式の複素数の解を求められること。2つの振動を1つの $cos$ にまとめられること。], back: [第2巻第6節（極形式）、第2巻第7節（オイラーの公式、2つの振動を1つの $cos$ にまとめる）、高校の数学（2次方程式の解の公式、三角関数の加法定理と合成）。この巻では第5〜10節で使います])[
  #strong[(1)]　絶対値は $sqrt(1^2 + (sqrt(3))^2) = 2$ です。$cos theta = 1 \/ 2$、$sin theta = -sqrt(3) \/ 2$ となる角は $theta = -pi \/ 3$ なので、$1 - sqrt(3) ii = 2 upright(e)^(-ii pi \/ 3)$ です。

  #strong[(2)]　オイラーの公式 $upright(e)^(ii theta) = cos theta + ii sin theta$ から
  $ upright(e)^(ii pi \/ 2) = cos pi / 2 + ii sin pi / 2 = ii, quad upright(e)^(-ii pi) = cos pi - ii sin pi = -1 $
  です。

  #strong[(3)]　解の公式から
  $ lambda = -1 plus.minus sqrt(1 - 10) = -1 plus.minus sqrt(-9) = -1 plus.minus 3 ii $
  です。

  #strong[(4)]　加法定理から
  $ a cos (t - phi) = a cos phi cos t + a sin phi sin t $
  なので、$a cos phi = 1$、$a sin phi = sqrt(3)$ です。2乗して足すと $a^2 = 4$ で $a = 2$、$cos phi = 1 \/ 2$、$sin phi = sqrt(3) \/ 2$ から $phi = pi \/ 3$ です。したがって $cos t + sqrt(3) sin t = 2 cos (t - pi \/ 3)$ です（$a$ と $phi$ は、複素数 $1 + sqrt(3) ii = 2 upright(e)^(ii pi \/ 3)$ の絶対値と偏角です）。
]

#answer("in4", [4], kind: [入口テスト], aim: [テイラー展開・1次の近似・小角近似を使えること。], back: [第2巻第1節（1次の近似）、第2巻第4節（テイラー展開）、第2巻第8節（小角近似）。この巻では第1・5・6・8・11節で使います])[
  #strong[(1)]　$upright(e)^x$ の導関数はどれも $upright(e)^x$ で、$x = 0$ では1なので、$upright(e)^x approx 1 + x + x^2 \/ 2$ です。$cos x$ は、$x = 0$ で値が1、1回目の導関数 $-sin x$ が0、2回目の導関数 $-cos x$ が $-1$ なので、$cos x approx 1 - x^2 \/ 2$ です。

  #strong[(2)]　1次の近似 $(1 + x)^(-1 \/ 2) approx 1 - x \/ 2$ で $x = 0.04$ とすると、$1 \/ sqrt(1.04) approx 1 - 0.02 = 0.98$ です（本当の値は $0.98058 dots$）。

  #strong[(3)]　$sin theta = theta - theta^3 \/ 6 + dots.c$ なので、相対的なずれは $(theta^3 \/ 6) \/ theta = theta^2 \/ 6$ の程度です。これが 0.01 以下になるのは $theta^2 <= 0.06$ のときなので、$theta$ を約 0.24 rad（約 $14 degree$）以下にすればよいことになります。
]

#pagebreak(weak:true)
#answer("in5", [5], kind: [入口テスト], aim: [運動方程式を立て、ポテンシャルエネルギーと力の関係、力学的エネルギー保存を使えること。], back: [第1巻第7節（運動方程式）、第1巻第10節（ポテンシャルエネルギー、力学的エネルギー保存）。この巻では第1〜3・5・11節で使います])[
  #strong[(1)]　ばねの力は $-k x$ なので、$m x'' = -k x$ です。

  #strong[(2)]　$-upright(d) U \/ upright(d) x = -(k \/ 2) times 2 x = -k x$ で、(1) の力と一致します。

  #strong[(3)]　$x = A$ では速さが0なので、力学的エネルギーは $k A^2 \/ 2$ です。$x = 0$ ではポテンシャルエネルギーが0なので、$(1 \/ 2) m v^2 = (1 \/ 2) k A^2$ から $v = A sqrt(k \/ m)$ です。
]
