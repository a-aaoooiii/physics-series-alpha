#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [ベクトルの内積と大きさを成分で計算し、直交を判定すること。外積を成分で計算すること。ある向きの成分を内積で求めること。], back: [第4巻第2節（内積、直交、ある向きの成分）、第4巻第3節（外積）。この巻では、外積を第5節で、内積を第2節と第7〜10節で、ある向きの成分を第7節で使います])[
  #strong[(1)]　成分ごとにかけて足すと
  $ bold(a) dot bold(b) = 1 times 2 + 2 times (-2) + 2 times 1 = 2 - 4 + 2 = 0, quad |bold(a)| = sqrt(1 + 4 + 4) = 3 $
  です。内積が0なので、$bold(a)$ と $bold(b)$ は直交します。

  #strong[(2)]　外積の成分の式から
  $ bold(a) times bold(b) = (2 times 1 - 2 times (-2), quad 2 times 2 - 1 times 1, quad 1 times (-2) - 2 times 2) = (6, 3, -6) $
  です。$bold(a)$ との内積は $6 + 6 - 12 = 0$、$bold(b)$ との内積は $12 - 6 - 6 = 0$ で、どちらにも垂直です。

  #strong[(3)]　$bold(c) dot bold(a) = 3 times 1 = 3$ なので、$bold(c) dot bold(a) \/ abs(bold(a)) = 3 \/ 3 = 1$ です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [複素数の積・共役・絶対値を計算すること。$upright(e)^(ii theta)$ をかけることが回転であることを使うこと。オイラーの公式から加法定理を導くこと。], back: [第2巻第6節（複素数、共役と絶対値、回転と拡大としての積）、第2巻第7節（オイラーの公式）。この巻では第2節と第9節で使います])[
  #strong[(1)]　$ii^2 = -1$ を使って
  $ z w = (1 + ii)(2 - ii) = 2 - ii + 2 ii - ii^2 = 3 + ii, quad overline(z) = 1 - ii, quad |z|^2 = 1^2 + 1^2 = 2 $
  です。

  #strong[(2)]　$upright(e)^(ii pi \/ 2) = cos(pi \/ 2) + ii sin(pi \/ 2) = ii$ なので、$ii (1 + ii) = ii + ii^2 = -1 + ii$ です。点 $(1, 1)$ が点 $(-1, 1)$ に移り、絶対値 $sqrt(2)$ は変わらないので、原点のまわりに $90 degree$ だけ反時計回りに回したものです。

  #strong[(3)]　左辺をオイラーの公式で書いて展開すると
  $ (cos alpha + ii sin alpha)(cos beta + ii sin beta) = (cos alpha cos beta - sin alpha sin beta) + ii (sin alpha cos beta + cos alpha sin beta) $
  です。右辺は $cos(alpha + beta) + ii sin(alpha + beta)$ です。実部どうし、虚部どうしを比べて
  $ cos(alpha + beta) = cos alpha cos beta - sin alpha sin beta, quad sin(alpha + beta) = sin alpha cos beta + cos alpha sin beta $
  です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [連立1次方程式を、文字を消して解くこと。力のつり合いとトルクのつり合いから、連立方程式を立てて解くこと。], back: [高校の数学「連立1次方程式」、第7巻第1節（剛体のつり合い）。この巻では第1節と第6節で使います])[
  #strong[(1)]　2つの式を足すと $3 x = 6$ で $x = 2$、1つ目の式から $y = 5 - 2 x = 1$ です。

  #strong[(2)]　左右の支点の力を $F_1$、$F_2$ とします。上下の力のつり合いと、左端のまわりのトルクのつり合いは
  $ F_1 + F_2 = 100 + 60 = 160, quad 2.0 F_2 = 100 times 1.0 + 60 times 0.50 = 130 $
  です（板の重さは、まん中の 1.0 m の点にはたらきます）。2つ目から $F_2 = 65$~N、1つ目から $F_1 = 95$~N です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [2倍角の公式で、三角関数の2乗を積分すること。部分積分を使うこと。偏微分から極座標のヤコビアンを計算すること。], back: [第1巻第5節（定積分）、第1巻第6節（部分積分）、第2巻第3節（三角関数の微分）、第5巻第7節（ヤコビアン）。この巻では第5節と第10節で使います])[
  #strong[(1)]　$sin^2 x = (1 - cos 2 x) \/ 2$ なので
  $ integral_0^pi sin^2 x dif x = integral_0^pi (1 - cos 2 x) / 2 dif x = [x / 2 - (sin 2 x) / 4]_0^pi = pi / 2 $
  です。

  #strong[(2)]　$(upright(e)^x)' = upright(e)^x$ なので、部分積分で
  $ integral_0^1 x upright(e)^x dif x = [x upright(e)^x]_0^1 - integral_0^1 upright(e)^x dif x = upright(e) - (upright(e) - 1) = 1 $
  です。

  #strong[(3)]　偏微分は、$partial x \/ partial r = cos phi$、$partial x \/ partial phi = -r sin phi$、$partial y \/ partial r = sin phi$、$partial y \/ partial phi = r cos phi$ です。したがって
  $ J = cos phi times r cos phi - (-r sin phi) times sin phi = r (cos^2 phi + sin^2 phi) = r $
  です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [単振動の一般解を書くこと。線形同次方程式で、解の線形結合も解になることを示すこと。複素表示から実部をとって、振動を三角関数で書くこと。], back: [第3巻第5節（単振動）、第3巻第6節（線形同次方程式、重ね合わせの原理）、第3巻第7節（振動の複素表示）。この巻では第3・4・8・9節で使います])[
  #strong[(1)]　角振動数は $sqrt(9) = 3$ なので、$C_1$、$C_2$ を定数として $x(t) = C_1 cos 3 t + C_2 sin 3 t$ です。

  #strong[(2)]　$x = C_1 x_1 + C_2 x_2$ を左辺に入れ、微分が和と定数倍をそのまま通すことを使うと
  $ x'' + a x' + b x = C_1 (x''_1 + a x'_1 + b x_1) + C_2 (x''_2 + a x'_2 + b x_2) = C_1 times 0 + C_2 times 0 = 0 $
  なので、解です。

  #strong[(3)]　$upright(e)^(-ii omega t) = cos omega t - ii sin omega t$ なので
  $ x(t) = op("Re") [2 ii (cos omega t - ii sin omega t)] = op("Re") [2 ii cos omega t + 2 sin omega t] = 2 sin omega t $
  です。
]
]
