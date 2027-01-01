#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [ガリレイ変換で速度と加速度を変換し、運動方程式の形が変わらないことを説明できること。], back: [第7巻第5節（ガリレイ変換、ニュートン力学の相対性原理）。この巻では第1・#box[7節]で使います。])[
  #strong[(1)]　$t' = t$なので、$x' = x - V t$を$t$で微分して、$u' = u - V$です。

  #strong[(2)]　もう1回微分すると、$V$は一定なので$a' = a$です。Sで$m a = F$が成り立ち、力$F$がどちらの系でも同じなら、S′でも$m a' = F$が成り立ちます。運動方程式は、S′でも同じ形です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [変数を取りかえたときの偏微分を連鎖律で書き直し、正弦波が波動方程式を満たす条件を求められること。], back: [第4巻第7節（多変数の連鎖律）、第23巻第1節（電磁波の波動方程式）。この巻では第1・3節で使います。])[
  #strong[(1)]　$partial x' \/ partial x = 1$、$partial t' \/ partial x = 0$、$partial x' \/ partial t = -V$、$partial t' \/ partial t = 1$なので
  $ (partial f) / (partial x) = (partial f) / (partial x'), quad (partial f) / (partial t) = -V (partial f) / (partial x') + (partial f) / (partial t') $
  です。

  #strong[(2)]　$partial^2 f \/ partial x^2 = -k^2 sin(k x - omega t)$、$partial^2 f \/ partial t^2 = -omega^2 sin(k x - omega t)$です。波動方程式に入れると$-k^2 = -omega^2 \/ c^2$なので、$omega = c k$です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [行列でベクトルをうつし、2行2列の行列の行列式と逆行列を求められること。], back: [第8巻第2・5・6節（線形変換、行列式、逆行列）。この巻では第3・6節で使います。])[
  #strong[(1)]　1行目は$(5 \/ 4) times 4 + (-3 \/ 4) times 0 = 5$、2行目は$(-3 \/ 4) times 4 + (5 \/ 4) times 0 = -3$なので、$(4, 0)^upright(T)$は$(5, -3)^upright(T)$にうつります。同じように
  $ A mat(5; 3) = mat(25 \/ 4 - 9 \/ 4; -15 \/ 4 + 15 \/ 4) = mat(4; 0) $
  です。

  #strong[(2)]　行列式は$(5 \/ 4)^2 - (3 \/ 4)^2 = 16 \/ 16 = 1$です。逆行列は
  $ A^(-1) = 1 / 1 mat(5 \/ 4, 3 \/ 4; 3 \/ 4, 5 \/ 4) = mat(5 \/ 4, 3 \/ 4; 3 \/ 4, 5 \/ 4) $
  で、$A$の$-3 \/ 4$を$3 \/ 4$にかえたものです。行列式が1なので、$A$でうつしても、図形の面積は変わりません。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [2次形式を対称行列で書き、固有値で正定値かどうかを判定し、$-x^2 + y^2 = plus.minus 1$の形をかけること。], back: [第9巻第5節（2次形式、正定値）。この巻では第5・6節で使います。])[
  #strong[(1)]　まざった項$x y$がないので、対角行列で
  $ A = mat(-1, 0; 0, 1), quad Q = mat(x, y) mat(-1, 0; 0, 1) mat(x; y) = -x^2 + y^2 $
  です。

  #strong[(2)]　正定値ではありません。対角行列の固有値は対角に並ぶ$-1$と$1$で、一方が負だからです。

  #strong[(3)]　$Q = 1$は$y^2 - x^2 = 1$で、点$(0, plus.minus 1)$を通り、上下に開く双曲線です。$Q = -1$は$x^2 - y^2 = 1$で、点$(plus.minus 1, 0)$を通り、左右に開く双曲線です。どちらも、直線$y = plus.minus x$に限りなく近づきます。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [干渉の縞のずれ、物質の中の光の速さ、1次の近似を、数で使えること。], back: [第24巻第4節（光の干渉）、第23巻第5節（屈折率）、第2巻第1節（1次の近似）。この巻では第1・4・7節で使います。])[
  #strong[(1)]　道のりの差が波長1つ分変わるごとに、縞が1本ずれます。ずれる本数は
  $ (3.0 times 10^(-6) "m") / (6.0 times 10^(-7) "m") = 5 $
  で、5本です。

  #strong[(2)]　$c \/ n = 3.0 times 10^8 \/ 1.5$~m/s $= 2.0 times 10^8$~m/sです。真空の中の$2 \/ 3$の速さです。

  #strong[(3)]　$1 \/ sqrt(1 - epsilon) = (1 - epsilon)^(-1 \/ 2) approx 1 + epsilon \/ 2$です。$epsilon = 0.010$では$1.005$です。電卓で求めた$1.00504$との差は約$4 times 10^(-5)$で、$epsilon^2$の程度です。
]
]
