#import "/template/physics.typ": *

#ans-chapter([第3節　ストークスの定理])

#answer("s3.1", [3.1], aim: [回転を計算し、ストークスの定理の両辺（縁の線積分と、半球の上の面積分）を別々に求めて、一致することを確かめること。縁の向きから法線の向きを決め、平らでない面でも同じ値になることを確かめること。])[
  #strong[(1)]　$E_x = z$、$E_y = x$、$E_z = y$ なので
  $ op("rot") bold(E) = ((partial y) / (partial y) - (partial x) / (partial z), thin (partial z) / (partial z) - (partial y) / (partial x), thin (partial x) / (partial x) - (partial z) / (partial y)) = (1, 1, 1) $
  です。

  #strong[(2)]　$bold(r)(t) = (R cos t, R sin t, 0)$ では、$bold(E) = (0, R cos t, R sin t)$、$bold(r)' = (-R sin t, R cos t, 0)$ なので、$bold(E) dot bold(r)' = R^2 cos^2 t$ です。
  $ integral_0^(2 pi) R^2 cos^2 t dif t = R^2 times pi = pi R^2 $
  です（$cos^2 t$ の1周の平均は $1 \/ 2$）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　縁は上から見て反時計回りなので、右手の関係から、半球の法線は外向きの $hat(bold(n)) = bold(r) \/ R$ です。半球の上では
  $ (op("rot") bold(E)) dot hat(bold(n)) = (1, 1, 1) dot (x, y, z) \/ R = (x + y + z) / R $
  です。球座標で $x = R sin theta cos phi$、$y = R sin theta sin phi$、$z = R cos theta$、面要素は $R^2 sin theta dif theta dif phi$ です。$x$ と $y$ の項は、$phi$ について $0$ から $2 pi$ まで積分すると、$integral_0^(2 pi) cos phi dif phi = integral_0^(2 pi) sin phi dif phi = 0$ で消えます。残る $z$ の項は、本文の#study-ref("read-5")[解説例「同じ縁をもつ半球で確かめる」]と同じ積分で
  $ integral_0^(2 pi) integral_0^(pi \/ 2) cos theta thin R^2 sin theta dif theta dif phi = R^2 times 2 pi times 1 / 2 = pi R^2 $
  です。(2) と一致します。平らな円板なら、法線は $bold(e)_z$ で $(op("rot") bold(E)) dot bold(e)_z = 1$ なので、面積 $pi R^2$ をかけるだけで同じ値が出ます。
  ]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [グリーンの定理から出た面積の式を、折れ線の縁に使うこと。どの辺で線積分が0になるかを、式から読むこと。])[
  #strong[(1)]　内側を左に見る向きに、$(0, 0) -> (a, 0) -> (0, b) -> (0, 0)$ とたどります。
  - $(0, 0)$ から $(a, 0)$ へ：$y = 0$ で $dif y = 0$ なので、$x dif y - y dif x = 0$ です。
  - $(a, 0)$ から $(0, b)$ へ：$x = a (1 - s)$、$y = b s$（$0 <= s <= 1$）とすると、$dif x = -a dif s$、$dif y = b dif s$ なので、$x dif y - y dif x = a b (1 - s) dif s + a b s dif s = a b dif s$ です。線積分は $integral_0^1 a b dif s = a b$ です。
  - $(0, b)$ から $(0, 0)$ へ：$x = 0$ で $dif x = 0$ なので、0です。

  したがって $A = (1 \/ 2) times a b = a b \/ 2$ で、直角三角形の面積と一致します。

  #strong[(2)]　$x$ 軸と $y$ 軸の上の2辺で線積分が0です。$x$ 軸の上では $y = 0$ かつ $dif y = 0$、$y$ 軸の上では $x = 0$ かつ $dif x = 0$ なので、$x dif y - y dif x$ がどちらも0になります。原点を通る直線の上では、いつもこうなります。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [ストークスの定理で循環を面積分として求め、線積分の直接の計算で確かめること。])[
  #strong[(1)]　第2節から $op("rot") bold(E) = (0, 0, -a)$ です。円板の法線は $bold(e)_z$ なので、$(op("rot") bold(E)) dot bold(e)_z = -a$ は一定で
  $ integral.cont_C bold(E) dot dif bold(r) = -a times pi R^2 = -pi a R^2 $
  です。

  #strong[(2)]　円を $bold(r)(t) = (R cos t, R sin t, 0)$ と表すと、その上で $bold(E) = (a R sin t, 0, 0)$ なので
  $ bold(E) dot bold(r)' = a R sin t times (-R sin t) = -a R^2 sin^2 t $
  です。
  $ integral_0^(2 pi) (-a R^2 sin^2 t) dif t = -a R^2 times pi = -pi a R^2 $
  で、(1) と一致します。
]
]
