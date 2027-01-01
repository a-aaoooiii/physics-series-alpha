#import "/template/physics.typ": *

#ans-chapter([第5節　3次元の運動方程式])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [放物運動の式から、地面に戻る時刻・最高点の高さ・到達距離を求めること。])[
  $v_0 sin 60 degree = 14 times 0.866 approx 12.1$~m/s なので、地面に戻るまでの時間は
  $ t = (2 v_0 sin alpha) / g = (2 times 12.1) / 9.8 approx 2.5 "s" $
  です。最高点の高さは $H = (v_0 sin alpha)^2 \/ (2 g) = 12.1^2 \/ 19.6 approx 7.5$~m です。到達距離は、$sin 120 degree = sin 60 degree$ なので
  $ R = (v_0^2 sin 2 alpha) / g = (196 times 0.866) / 9.8 approx 17 "m" $
  です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [到達距離の式 $v_0^2 sin 2 alpha \/ g$ を読み、同じ到達距離になる2つの角を求めること。])[
  $sin 2 (90 degree - alpha) = sin (180 degree - 2 alpha) = sin 2 alpha$ なので、到達距離 $v_0^2 sin 2 alpha \/ g$ は等しくなります。到達距離を 20 m にするには、$sin 2 alpha = 20 times 9.8 \/ 20^2 = 0.49$ です。$2 alpha approx 29.3 degree$ または $150.7 degree$ なので、$alpha approx 14.7 degree$ または $75.3 degree$ です（足すと $90 degree$ です）。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [運動方程式を成分ごとに書き、水平は等速、鉛直は自由落下として解いて、軌道と速度ベクトルを成分で求めること。])[
  #strong[(1)]　はたらく力は重力 $(0, 0, -m g)$ だけなので、運動方程式は成分ごとに
  $ m x'' = 0, quad m y'' = 0, quad m z'' = -m g $
  です。$t = 0$ で位置は $bold(0)$、速度は $(10, 0, 0)$~m/s です。2回積分すると $x = 10 t$、$y = 0$、$z = -4.9 t^2$ です（$x$、$z$ は m、$t$ は s で測った数です）。

  $t = x \/ 10$ を $z$ の式に入れると、軌道は $z = -0.049 x^2$ の放物線です。

  #strong[(2)]　地面は $z = -19.6$ なので、$-19.6 = -4.9 t^2$ から $t = 2.0$~s です。そのあいだに水平に $10 times 2.0 = 20$~m 進みます。軌道の式に $z = -19.6$ を入れても、$x = 20$ です。

  #strong[(3)]　速度の水平成分は 10 m/s のまま、鉛直成分は $-9.8 times 2.0 = -19.6$~m/s なので、$bold(v) = (10, 0, -19.6)$~m/s です。速さは
  $ |bold(v)| = sqrt(10^2 + 19.6^2) approx 22 "m/s" $
  です。水平から下向きになす角 $beta$ の正接は $tan beta = 19.6 \/ 10 = 1.96$ です。角度に直すと $beta approx 63 degree$ です。
]
]

#answer("s5.4", [5.4], aim: [抵抗力があるときの解を微分して確かめ、時間がたったときの振る舞いと、最高点の時刻を読むこと。抵抗が弱いときに、抵抗のない場合に戻ることを確かめること。])[
  #strong[(1)]　$v_x$ を微分すると $-(v_0 cos alpha \/ tau) upright(e)^(-t \/ tau) = -v_x \/ tau$ で、$x$ 成分の式を満たします。$v_z$ を微分すると $-((v_0 sin alpha + v_t) \/ tau) upright(e)^(-t \/ tau)$ です。いっぽう、$v_t \/ tau = g$ なので
  $ -g - v_z / tau = -g + v_t / tau - (v_0 sin alpha + v_t) / tau upright(e)^(-t \/ tau) = -(v_0 sin alpha + v_t) / tau upright(e)^(-t \/ tau) $
  で、$z$ 成分の式も満たします。$t = 0$ では $upright(e)^0 = 1$ なので、$v_x = v_0 cos alpha$ です。$v_z$ も、$-v_t$ と $v_0 sin alpha + v_t$ を足して $v_0 sin alpha$ です。

  #strong[(2)]　$upright(e)^(-t \/ tau) -> 0$ なので、$x -> v_0 cos alpha dot tau$、$v_z -> -v_t$ です。水平には $v_0 cos alpha dot tau$ より遠くへは進まず、鉛直には終端速度で落ちていきます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$v_z = 0$ とすると、$(v_0 sin alpha + v_t) upright(e)^(-t \/ tau) = v_t$ なので、$upright(e)^(t \/ tau) = 1 + v_0 sin alpha \/ v_t$ です。両辺の自然対数をとると、$t = tau ln (1 + v_0 sin alpha \/ v_t)$ です。$u = v_0 sin alpha \/ v_t$ が小さいときは $ln (1 + u) approx u$ なので、$t approx tau v_0 sin alpha \/ v_t = v_0 sin alpha \/ g$ となり（$v_t = g tau$）、抵抗のない場合の最高点の時刻に近づきます。
  ]
]
