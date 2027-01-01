#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [微積分の基本定理で定積分を計算すること。置換積分を使えること。], back: [第1巻第5節（定積分、微積分の基本定理）、第1巻第6節（置換積分）、第2巻第3節（三角関数の微分）。この巻では第1節と、第6〜9節の重積分で使います])[
  #strong[(1)]　原始関数は $x^4 + 1 \/ x$ なので
  $ integral_1^2 (4 x^3 - 1 / x^2) dif x = [x^4 + 1 / x]_1^2 = (16 + 1 / 2) - (1 + 1) = 29 / 2 $
  です。

  #strong[(2)]　$u = 1 - x^2$ とおくと $dif u = -2 x dif x$ で、$x$ が0から1まで変わるとき $u$ は1から0まで変わります。
  $ integral_0^1 x (1 - x^2)^3 dif x = integral_1^0 u^3 (-1 / 2) dif u = 1 / 2 integral_0^1 u^3 dif u = 1 / 8 $
  です。

  #strong[(3)]　$(-cos theta)' = sin theta$ なので、$[-cos theta]_0^pi = 1 - (-1) = 2$ です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [ベクトルの大きさ・内積・外積を成分で計算し、外積の向きと大きさの意味を使えること。スカラー三重積で平行六面体の体積を求めること。], back: [第4巻第1節（ベクトルの成分と大きさ）、第4巻第2節（内積）、第4巻第3節（外積、スカラー三重積）。この巻では第4節の角運動量・トルクと、第7節のヤコビアンで使います])[
  #strong[(1)]　$|bold(A)| = sqrt(1 + 4 + 4) = 3$、$bold(A) dot bold(B) = 2 + 0 + 2 = 4$ です。

  #strong[(2)]　成分の公式から
  $ bold(A) times bold(B) = (2 times 1 - 2 times 0, quad 2 times 2 - 1 times 1, quad 1 times 0 - 2 times 2) = (2, 3, -4) $
  です。$bold(A) dot (2, 3, -4) = 2 + 6 - 8 = 0$、$bold(B) dot (2, 3, -4) = 4 + 0 - 4 = 0$ で、どちらとも直交します。

  #strong[(3)]　平行四辺形の面積は外積の大きさで、$sqrt(4 + 9 + 16) = sqrt(29) approx 5.4$ です。

  #strong[(4)]　成分の公式から
  $ bold(B) times bold(C) = (0 times 3 - 1 times 1, quad 1 times 0 - 2 times 3, quad 2 times 1 - 0 times 0) = (-1, -6, 2) $
  なので、$bold(A) dot (bold(B) times bold(C)) = -1 - 12 + 4 = -9$ です。平行六面体の体積は、この値の絶対値で 9 です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [位置ベクトルを微分して、速度・加速度を求めること。等速円運動の加速度の向きと大きさを確かめること。], back: [第4巻第4節（速度ベクトル、加速度ベクトル、等速円運動）。この巻では第4・5節の角運動量と、第9節の回転で使います])[
  #strong[(1)]　成分ごとに微分して
  $ bold(v) = (-6 sin 2 t, 6 cos 2 t, 0) $
  です。速さは
  $ sqrt(36 (sin^2 2 t + cos^2 2 t)) = 6 "m/s" $
  です。また
  $ bold(r) dot bold(v) = -18 cos 2 t sin 2 t + 18 sin 2 t cos 2 t = 0 $
  で、直交します。

  #strong[(2)]　もう1回微分して $bold(a) = (-12 cos 2 t, -12 sin 2 t, 0) = -4 bold(r)$ で、中心を向きます。大きさは 12 m/s² で、$v^2 \/ R = 36 \/ 3 = 12$ と等しくなります。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [運動方程式から速度を求めること。仕事と運動エネルギーの関係、力学的エネルギー保存則を使えること。], back: [第1巻第7・8節（運動方程式、一定の力のもとでの運動）、第1巻第9節（仕事と運動エネルギーの関係）、第1巻第10節（力学的エネルギー保存則）。この巻では第1・2節と第10節で使います])[
  #strong[(1)]　加速度は $6.0 \/ 2.0 = 3.0$~m/s² で、3.0 s 後の速さは $3.0 times 3.0 = 9.0$~m/s です。

  #strong[(2)]　動いた距離は $(1 \/ 2) times 3.0 times 3.0^2 = 13.5$~m で、仕事は $6.0 times 13.5 = 81$~J です。運動エネルギーは $(1 \/ 2) times 2.0 times 9.0^2 = 81$~J で、等しくなります。

  #strong[(3)]　$m g h = (1 \/ 2) m v^2$ から
  $ v = sqrt(2 times 9.8 times 5.0) = sqrt(98) approx 9.9 "m/s" $
  です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [偏微分を計算すること。弧度法で弧の長さと扇形の面積を求めること。複素数を極形式で表すこと。], back: [第4巻第6節（偏微分）、第2巻第3節（弧度法）、高校の数学「扇形の面積」、第2巻第6節（極形式）。この巻では第6・7節の極座標とヤコビアンで使います])[
  #strong[(1)]　$partial f \/ partial x = 2 x y + 3 y^2$、$partial f \/ partial y = x^2 + 6 x y$ で、点 $(1, 1)$ では 5 と 7 です。

  #strong[(2)]　弧の長さは $3.0 times pi \/ 3 = pi approx 3.1$~m です。扇形の面積は
  $ 1 / 2 times 3.0^2 times pi / 3 = (3 pi) / 2 approx 4.7 space "m"^2 $
  です。

  #strong[(3)]　絶対値は $sqrt(1^2 + 1^2) = sqrt(2)$、偏角は $pi \/ 4$ なので、極形式は
  $ 1 + ii = sqrt(2) (cos pi / 4 + ii sin pi / 4) $
  です。
]
]
