#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], back: [第2巻第6節（複素数と複素平面、極形式）])[
  #strong[(1)]　展開して $upright(i)^2 = -1$ を使います。
  $ (1 + 2 upright(i))(3 - upright(i)) = 3 - upright(i) + 6 upright(i) - 2 upright(i)^2 = 5 + 5 upright(i) $
  商は、分母の共役 $1 + upright(i)$ を分子と分母にかけて
  $ (1 + upright(i))/(1 - upright(i)) = ((1 + upright(i))^2)/((1 - upright(i))(1 + upright(i))) = (2 upright(i))/2 = upright(i) $
  です。

  #strong[(2)]　絶対値は $sqrt(1 + 3) = 2$ です。$cos theta = -1 \/ 2$、$sin theta = sqrt(3) \/ 2$ なので、$theta = 2 pi \/ 3$ です。
  $ -1 + sqrt(3) upright(i) = 2 (cos (2 pi)/3 + upright(i) sin (2 pi)/3) $
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], back: [第2巻第7節（オイラーの公式）])[
  左辺をオイラーの公式で書いて展開すると
  $ (cos alpha + upright(i) sin alpha)(cos beta + upright(i) sin beta) = (cos alpha cos beta - sin alpha sin beta) + upright(i) (sin alpha cos beta + cos alpha sin beta) $
  です。右辺は $upright(e)^(upright(i) (alpha + beta)) = cos(alpha + beta) + upright(i) sin(alpha + beta)$ です。実部どうし、虚部どうしを比べて
  $ cos(alpha + beta) = cos alpha cos beta - sin alpha sin beta, quad sin(alpha + beta) = sin alpha cos beta + cos alpha sin beta $
  です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], back: [第4巻第6節（偏微分）、第4巻第7節（全微分と連鎖律）])[
  #strong[(1)]　ほかの変数を止めて微分します。
  $ (partial f)/(partial x) = 3 x^2 y, quad (partial f)/(partial y) = x^3 - 2 y $

  #strong[(2)]　点 $(1, 1)$ では $f = 0$、$partial f \/ partial x = 3$、$partial f \/ partial y = -1$ です。$Delta x = 0.1$、$Delta y = -0.1$ なので
  $ f(1.1, 0.9) approx 0 + 3 times 0.1 + (-1) times (-0.1) = 0.4 $
  です（本当の値は $1.331 times 0.9 - 0.81 = 0.3879$ で、よく合っています）。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], back: [第4巻第9節（線積分とパラメータ表示）、第16巻第3節（グリーンの定理）])[
  #strong[(1)]　$x = cos t$、$y = sin t$、$dif x = -sin t dif t$、$dif y = cos t dif t$ なので
  $ integral_0^(2 pi) (sin^2 t + cos^2 t) dif t = integral_0^(2 pi) dif t = 2 pi $
  です。

  #strong[(2)]　$P = -y$、$Q = x$ なので、$partial Q \/ partial x - partial P \/ partial y = 1 - (-1) = 2$ です。単位円の面積は $pi$ なので、積分は $2 times pi = 2 pi$ で、(1) と一致します。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], back: [第2巻第5節（級数と収束）、第3巻第9節（強制振動と共鳴）])[
  #strong[(1)]　$x \/ 3$ を公比とする等比級数なので、$|x \/ 3| < 1$、つまり $|x| < 3$ で収束します。収束半径は3で、和は $1 \/ (1 - x \/ 3) = 3 \/ (3 - x)$ です。

  #strong[(2)]　$x = A upright(e)^(-upright(i) omega t)$ を入れると、微分は $-upright(i) omega$ をかけることになるので
  $ (-omega^2 - upright(i) gamma omega + omega_0^2) A = F_0/m, quad A = (F_0 \/ m)/(omega_0^2 - omega^2 - upright(i) gamma omega) $
  です。
]
]
