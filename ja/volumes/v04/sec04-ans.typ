#import "/template/physics.typ": *

#ans-chapter([第4節　位置・速度・加速度のベクトル])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [位置ベクトルを成分ごとに微分して、速度と加速度を求めること。速さを速度の大きさとして求め、成分の式から軌道の形を読み、速度が軌道の接線の向きを向くことを確かめること。])[
  #strong[(1)]　成分ごとに微分して、$bold(v) = (2, 2 t, 0)$~m/s、$bold(a) = (0, 2, 0)$~m/s² です。

  #strong[(2)]　$t = 1$ では $bold(v) = (2, 2, 0)$ なので、速さは $sqrt(4 + 4) = 2 sqrt(2) approx 2.8$~m/s です。

  #strong[(3)]　$z = 3$ はいつも同じなので、点は平面 $z = 3$ の上を動きます。$x = 2 t$ から $t = x \/ 2$ で、これを $y$ に入れると $y = (x \/ 2)^2 - 1 = x^2 \/ 4 - 1$ です。接線の傾きは $dif y \/ upright(d) x = x \/ 2$ です。$t = 1$~s のとき、点は $(2, 0, 3)$ にあるので、$x = 2$ を代入すると傾きは $1$ です。(2) の速度 $(2, 2, 0)$ は、$x$ が2進むあいだに $y$ が2進む向きで、傾きは $2 \/ 2 = 1$ なので、接線の向きを向いています。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [回転数から角速度と速さを求め、等速円運動の加速度 $R omega^2$ を計算すること。ある瞬間の速度と加速度の向きを、ベクトルの成分で表すこと。])[
  #strong[(1)]　1回転は $2 pi$~rad なので
  $ omega = 2 pi times 2.0 = 4 pi approx 12.6 "rad/s" $
  です。速さは $v = R omega = 0.50 times 4 pi = 2 pi approx 6.3$~m/s です。

  #strong[(2)]　加速度の大きさは
  $ |bold(a)| = R omega^2 = 0.50 times (4 pi)^2 = 8 pi^2 approx 79 space "m/s"^2 $
  です。$v^2 \/ R = (2 pi)^2 \/ 0.50$ で計算しても同じです。

  #strong[(3)]　$bold(r) = (0.50, 0, 0)$ は角が0の瞬間です。反時計回りなので、速度は $y$ の正の向きで $bold(v) = (0, 6.3, 0)$~m/s、加速度は中心向きで $bold(a) = -omega^2 bold(r) = (-79, 0, 0)$~m/s² です。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [3次元の運動の速度と加速度を求め、速さが一定なら速度と加速度の内積が 0 で、どちらも零ベクトルでなければ直交することを、内積の計算と、内積の微分の両方で確かめること。])[
  #strong[(1)]　$bold(v) = (-R omega sin omega t, quad R omega cos omega t, quad c)$ です。速さは
  $ |bold(v)| = sqrt(R^2 omega^2 (sin^2 omega t + cos^2 omega t) + c^2) = sqrt(R^2 omega^2 + c^2) $
  で、時刻によらず一定です。

  #strong[(2)]　$bold(a) = (-R omega^2 cos omega t, quad -R omega^2 sin omega t, quad 0)$ です。内積は
  $ bold(v) dot bold(a) = R^2 omega^3 sin omega t cos omega t - R^2 omega^3 cos omega t sin omega t + 0 = 0 $
  です。$R,omega>0$ なので速度も加速度も零ベクトルではなく、直交しています。加速度は $z$ 成分が0で、$x y$ 平面に映すと円の中心を向くので、らせんの軸（$z$ 軸）に向かって、軸に垂直な向きを向いています。

  また、(1) から速さは一定なので、$bold(v) dot bold(v) = |bold(v)|^2$ も一定です。両辺を時刻で微分すると $2 bold(v) dot bold(a) = 0$ なので、内積を計算しなくても、直交することがわかります（本文の「ベクトルの関数の微分」の段落）。
]
]

#block(breakable:false)[
#answer("s4.4", [4.4], aim: [合成関数の微分と積の微分で、速さが変わる円運動の加速度を求め、中心向きの部分と接線の向きの部分に分けること。])[
  合成関数の微分から、$(cos theta)' = -sin theta dot theta' = -omega sin theta$、$(sin theta)' = omega cos theta$ なので
  $ bold(v) = R omega (-sin theta, cos theta, 0) $
  です。これを積の微分で微分すると、$omega$ を微分した項と、$(-sin theta, cos theta, 0)$ を微分した項 $omega (-cos theta, -sin theta, 0)$ が出るので
  $ bold(a) = -R omega^2 (cos theta, sin theta, 0) + R (dif omega) / (dif t) (-sin theta, cos theta, 0) $
  です。1つ目の項 $-R omega^2 (cos theta, sin theta, 0)$ は、位置ベクトルと逆向きで、中心を向いています。2つ目の項は $(-sin theta, cos theta, 0)$ に比例するので、円の接線の向きで、速度と平行です。

  $omega$ と $upright(d) omega \/ upright(d) t$ が同じ符号（速くなるとき）なら速度と同じ向き、逆の符号（遅くなるとき）なら速度と逆向きで、その大きさ $R |upright(d) omega \/ upright(d) t|$ は、速さが変わる割合です。

  $omega$ が一定なら、等速円運動の $-omega^2 bold(r)$ に戻ります。
]
]
