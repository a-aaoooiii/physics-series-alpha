#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [部分積分と置換積分を、区間に気をつけて使うこと。無限大までの積分を、極限として計算すること。], back: [第1巻第6節（置換積分、部分積分）、第1巻第10節（無限大までの積分）。この巻のほとんどの節で使います])[
  #strong[(1)]　$cos x$ を $sin x$ の導関数と見て部分積分すると
  $ integral_0^pi x cos x dif x = [x sin x]_0^pi - integral_0^pi sin x dif x = 0 - [-cos x]_0^pi = -(1 + 1) = -2 $
  です。

  #strong[(2)]　上端を $X$ とし、$u = x^2$ と置換すると、$x dif x$ は $dif u \/ 2$ に、区間は $0 <= u <= X^2$ に変わるので
  $ integral_0^X x upright(e)^(-x^2) dif x = 1 / 2 integral_0^(X^2) upright(e)^(-u) dif u = 1 / 2 (1 - upright(e)^(-X^2)) $
  です。$X -> infinity$ で $upright(e)^(-X^2) -> 0$ なので、積分は $1 \/ 2$ です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [積を和に直す式と、$cos^2$ を2倍角の $cos$ で書く式を使い、三角関数の積の積分を求めること。], back: [高校の数学（加法定理、積を和に直す式、2倍角の公式）、第1巻第5節（定積分）。この巻では第1節で使います])[
  #strong[(1)]　$sin A sin B = (1 \/ 2)[cos(A - B) - cos(A + B)]$ で $A = 3 x$、$B = x$ とおくと
  $ sin 3 x sin x = 1 / 2 (cos 2 x - cos 4 x) $
  です。

  #strong[(2)]　$cos^2 x = (1 + cos 2 x) \/ 2$ で、$cos 2 x$ の積分は $[sin 2 x \/ 2]_0^(pi \/ 2) = 0$ なので
  $ integral_0^(pi \/ 2) cos^2 x dif x = 1 / 2 times pi / 2 = pi / 4 $
  です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [オイラーの公式で、複素数の指数関数と三角関数を行き来すること。等比級数の和の式を、複素数の公比にも使うこと。], back: [第2巻第6節（複素数）、第2巻第7節（オイラーの公式）、第2巻第5節（等比級数）。この巻では第3節から使います])[
  #strong[(1)]　$upright(e)^(ii pi \/ 3) = cos(pi \/ 3) + ii sin(pi \/ 3) = 1 \/ 2 + (sqrt(3) \/ 2) ii$ です。

  #strong[(2)]　$upright(e)^(ii theta) = cos theta + ii sin theta$、$upright(e)^(-ii theta) = cos theta - ii sin theta$ を引くと、$2 ii sin theta$ なので、$2 ii$ で割って $sin theta$ です。

  #strong[(3)]　直接は $1 + ii + (-1) + (-ii) = 0$ です。等比級数の和の式（公比 $ii != 1$）では
  $ (1 - ii^4) / (1 - ii) = (1 - 1) / (1 - ii) = 0 $
  で、一致します。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [関数の内積で直交を確かめ、係数を内積で取り出すこと。大きさの2乗で割ることを忘れないこと。], back: [第8巻第10節（関数の内積、直交関数、係数を内積で取り出す）。この巻では第1〜4節で使います])[
  #strong[(1)]　積を和に直すと
  $ integral_0^pi sin x sin 2 x dif x = 1 / 2 integral_0^pi (cos x - cos 3 x) dif x = 1 / 2 [sin x - (sin 3 x) / 3]_0^pi = 0 $
  で、直交します。大きさの2乗は、$sin^2 2 x = (1 - cos 4 x) \/ 2$ から $integral_0^pi sin^2 2 x dif x = pi \/ 2$ です。

  #strong[(2)]　$sin x$ と $sin 2 x$ は直交するので、$chevron.l sin 2 x, f chevron.r = 2 times pi \/ 2 = pi$ です。大きさの2乗 $pi \/ 2$ で割ると、係数は $pi \/ (pi \/ 2) = 2$ で、もとの係数に戻ります。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [減衰振動の振れ幅の減り方を読むこと。複素表示で強制振動を求めること。], back: [第3巻第7節（複素表示）、第3巻第8節（減衰振動）、第3巻第9節（強制振動）。この巻では第10・11節で使います])[
  #strong[(1)]　$gamma = 0.2$、$omega_0^2 = 4$ で、$gamma < 2 omega_0$ なので減衰振動です。振れ幅は $upright(e)^(-gamma t \/ 2) = upright(e)^(-0.1 t)$ のように小さくなります。振動の角振動数は $omega_1 = sqrt(4 - 0.01) approx 2.0$~rad/s です。

  #strong[(2)]　$x = "Re"[A upright(e)^(-ii t)]$ とおいて入れると、右辺は $cos t = "Re"[upright(e)^(-ii t)]$ なので、$(-1 + 4) A = 1$ から $A = 1 \/ 3$ です。強制振動は $x = (1 \/ 3) cos t$ です。この式には抵抗の項がないので、自由な振動 $C_1 cos 2 t + C_2 sin 2 t$ は消えずに、強制振動に重なって残ります（わずかな抵抗があれば自由な振動が消えて、強制振動だけが残ります）。
]
]

#block(breakable:false)[
#answer("in6", [6], kind: [入口テスト], aim: [極座標の面積の小片 $r dif r dif theta$ を使って、円板の上の重積分を計算すること。], back: [第5巻第6節（重積分、極座標）。この巻では第7節で、ガウス積分を求めるのに使います])[
  $x^2 + y^2 = r^2$、$dif A = r dif r dif theta$ なので
  $ integral.double thin (x^2 + y^2) dif A = integral_0^(2 pi) integral_0^1 r^2 r dif r dif theta = 2 pi times 1 / 4 = pi / 2 $
  です。
]
]
