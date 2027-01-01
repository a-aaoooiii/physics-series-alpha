#import "/template/physics.typ": *

#ans-chapter([第9節　慣性モーメント])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [慣性モーメントを積分で直接求めること。平行軸の定理で同じ値になることを確かめること。平行軸の定理は、重心を通る軸から測るときに使えることを確かめること。])[
  #strong[(1)]　線密度は $M \/ L$ で、軸からの距離は $x$ なので
  $ I = integral_0^L M / L x^2 dif x = M / L times L^3 / 3 = 1 / 3 M L^2 $
  です。

  #strong[(2)]　重心は棒のまん中で、まん中を通る軸のまわりでは $I_upright(G) = (1 \/ 12) M L^2$ です（#study-ref("read-26")[解説例「一様な細い棒」]）。端の軸はそこから $d = L \/ 2$ 離れているので
  $ I = 1 / 12 M L^2 + M (L / 2)^2 = (1 / 12 + 3 / 12) M L^2 = 1 / 3 M L^2 $
  で、(1) と一致します。

  #strong[(3)]　ステップ2では、原点を重心にとったので $integral.triple rho x dif V = M X = 0$、$integral.triple rho y dif V = 0$ となり、2つ目と3つ目の項が消えました。重心を通らない軸から測ると、この2つの項は消えません。棒の端から $L \/ 4$ の点は、まん中から $L \/ 4$ の点なので、まん中を通る軸から $d = L \/ 4$ として
  $ I = 1 / 12 M L^2 + M (L / 4)^2 = (4 / 48 + 3 / 48) M L^2 = 7 / 48 M L^2 $
  です。端の軸の値 $(1 \/ 3) M L^2$ に $M (L \/ 4)^2$ を足すと $(19 \/ 48) M L^2$ になりますが、端の軸は重心を通らないので、これは誤りです。
]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [球面の面積要素を使って、殻の慣性モーメントを求めること。質量の分布によって慣性モーメントがどう変わるかを比べること。])[
  面密度は $sigma = M \/ (4 pi R^2)$ です。球面の点の、軸（$z$ 軸）からの距離は $s = R sin theta$ なので
  $ I = integral_0^(2 pi) (integral_0^pi sigma R^2 sin^2 theta times R^2 sin theta dif theta) dif phi = sigma R^4 times 4 / 3 times 2 pi $
  です（$theta$ の積分は、#study-ref("read-28")[解説例「一様な球」]と同じ $integral_0^pi sin^3 theta dif theta = 4 \/ 3$）。$sigma$ を入れると
  $ I = (8 pi) / 3 times M / (4 pi R^2) times R^4 = 2 / 3 M R^2 $
  です。中身の詰まった球の $(2 \/ 5) M R^2$ より大きくなります。殻では、質量がすべて中心から $R$ の距離にあり、平均して軸から遠いからです。
]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [回転の運動エネルギーを計算すること。同じ速さでまっすぐ進む場合と比べ、慣性モーメントの意味を確かめること。])[
  #strong[(1)]　$I = (1 \/ 2) times 2.0 times 0.10^2 = 0.010$~kg·m² なので
  $ K = 1 / 2 times 0.010 times 50^2 = 12.5 "J" $
  で、約 13 J です。

  #strong[(2)]　縁の点の速さは $0.10 times 50 = 5.0$~m/s で、運動エネルギーは $(1 \/ 2) times 2.0 times 5.0^2 = 25$~J です。(1) の2倍です。回る円板では、縁より内側の部分は縁より遅く動くので、運動エネルギーが小さくなります。
]
]

#block(breakable:false)[
#answer("s9.4", [9.4], aim: [長方形の上の重積分で慣性モーメントを計算すること。])[
  板の中心を原点にし、横を $x$ の向き（$-b \/ 2 <= x <= b \/ 2$）、縦を $y$ の向き（$-a \/ 2 <= y <= a \/ 2$）にとります。面密度は $sigma = M \/ (a b)$ で、軸からの距離の2乗は $x^2 + y^2$ です。
  $ integral.double x^2 dif A = a times [x^3 / 3]_(-b \/ 2)^(b \/ 2) = (a b^3) / 12, quad integral.double y^2 dif A = (b a^3) / 12 $
  です（$x^2$ の積分では、$y$ についての積分が長さ $a$ を出します）。したがって
  $ I = sigma ((a b^3) / 12 + (a^3 b) / 12) = M / (a b) times (a b (a^2 + b^2)) / 12 = M (a^2 + b^2) / 12 $
  です。
]
]
