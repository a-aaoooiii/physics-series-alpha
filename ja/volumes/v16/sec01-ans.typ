#import "/template/physics.typ": *

#ans-chapter([第1節　循環])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [円のパラメータ表示で循環を計算すること。勾配の形に書ける場では、どんな閉じた道でも循環が0になることを、連鎖律から説明すること。])[
  #strong[(1)]　円を $bold(r)(t) = (R cos t, R sin t, 0)$ と表すと
  $ bold(r)'(t) = (-R sin t, R cos t, 0), quad bold(E)(bold(r)(t)) = (R cos t, R sin t, 0) $
  です。内積は $bold(E) dot bold(r)' = -R^2 cos t sin t + R^2 sin t cos t = 0$ なので、$Gamma = 0$ です。場は円のどこでも半径の向きを向き、円と直交しています。

  #strong[(2)]　$phi = -\(x^2 + y^2\) \/ 2$ とすると、$-nabla phi = (x, y, 0) = bold(E)$ です。閉じた道 $bold(r)(t)$（$a <= t <= b$）の上では、連鎖律から $bold(E) dot bold(r)' = -upright(d) phi(bold(r)(t)) \/ upright(d) t$ なので
  $ Gamma = -(phi(bold(r)(b)) - phi(bold(r)(a))) = 0 $
  です。始まりと終わりが同じ点なので、どんな閉じた道でも0になります。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [正方形の4つの辺ごとに線積分を計算して、循環を求めること。面積あたりの循環が、道の形や位置によらないことを確かめること。])[
  #strong[(1)]　反時計回りに、右の辺から順にたどります。どの辺の上でも、進む向きの場の成分は一定なので、各辺の線積分は「その成分 $times$ 進む距離 $L$」です。
  #align(center, table(
    columns: 4,
    align: center,
    inset: (x: 8pt, y: 5pt),
    [辺], [進む向き], [進む向きの場の成分], [線積分],
    [右（$x = L \/ 2$）], [$y$ の正の向き], [$E_y = x = L \/ 2$], [$L^2 \/ 2$],
    [上（$y = L \/ 2$）], [$x$ の負の向き], [$-E_x = y = L \/ 2$], [$L^2 \/ 2$],
    [左（$x = -L \/ 2$）], [$y$ の負の向き], [$-E_y = -x = L \/ 2$], [$L^2 \/ 2$],
    [下（$y = -L \/ 2$）], [$x$ の正の向き], [$E_x = -y = L \/ 2$], [$L^2 \/ 2$],
  ))
  したがって $Gamma = 2 L^2$ で、面積あたり2です。円の $Gamma \/ \(pi R^2\) = 2 a$（$a = 1$）と同じです。

  #strong[(2)]　下の辺（$y = y_0$、$x$ は $x_0$ から $x_0 + L$ へ）は $a y_0 L$、上の辺（$y = y_0 + L$、$x$ は $x_0 + L$ から $x_0$ へ）は $-a (y_0 + L) L$ です。右と左の辺は $E_y = 0$ なので0です。したがって
  $ Gamma = a y_0 L - a (y_0 + L) L = -a L^2 $
  で、$x_0$ にも $y_0$ にもよりません。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [大きさが距離に反比例する回る場で、円の循環が半径によらないことを計算し、その理由を場の大きさと円周から説明すること。面積あたりの循環が、原点に近づくと限りなく大きくなることを読むこと。])[
  #strong[(1)]　円の上では $x^2 + y^2 = R^2$ なので
  $ bold(E) = 1 / R^2 (-R sin t, R cos t, 0), quad bold(r)' = (-R sin t, R cos t, 0) $
  です。内積は $\(R^2 sin^2 t + R^2 cos^2 t\) \/ R^2 = 1$ なので
  $ Gamma = integral_0^(2 pi) 1 dif t = 2 pi $
  です。

  #strong[(2)]　場は円のどこでも円の向きにそっていて、大きさは $1 \/ R$ です。循環は「場の大きさ $times$ 円周」$= (1 \/ R) times 2 pi R = 2 pi$ で、場の大きさが $1 \/ R$ で小さくなる分を、円周が $R$ に比例して長くなる分が、ちょうど打ち消します。

  #strong[(3)]　$Gamma \/ \(pi R^2\) = 2 \/ R^2$ なので、$R -> 0$ で限りなく大きくなります。この場の「渦」は、原点（$z$ 軸）に集まっています。
]
]
