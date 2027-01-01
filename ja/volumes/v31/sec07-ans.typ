#import "/template/physics.typ": *

#ans-chapter([第7節　荷電粒子のラグランジアン])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [相対論的な荷電粒子のエネルギー関数を求め、磁場が仕事をしないことをラグランジアンから読みとれること。], back: [第13巻第3節のエネルギー関数])[
  #strong[(1)]　$sqrt(1 - v^2 \/ c^2) = 1 \/ gamma$なので、一般化運動量は$partial L \/ partial bold(v) = gamma m bold(v) + q bold(A)$です。
  $ h = bold(v) dot (gamma m bold(v) + q bold(A)) - L = gamma m v^2 + q bold(v) dot bold(A) + (m c^2) / gamma + q phi - q bold(v) dot bold(A) = gamma m v^2 + (m c^2) / gamma + q phi $
  です。$1 \/ gamma^2 = 1 - v^2 \/ c^2$から$m c^2 \/ gamma = gamma m (c^2 - v^2)$なので、$gamma m v^2 + gamma m (c^2 - v^2) = gamma m c^2$で、$h = gamma m c^2 + q phi$です。

  #strong[(2)]　$phi = 0$で$bold(A)$が時刻によらなければ、$L$は時刻をじかに含まないので、$h = gamma m c^2$は一定です。$gamma$が一定なので、速さも一定です。$bold(A)$の項は$h$から消えるので、磁場がどうなっていても、速さは変わりません。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [同じ磁場の別のゲージでラグランジアンを書き、そのゲージで一定になる量を見つけられること。], back: [第12巻第6・7節の極座標と循環座標])[
  #strong[(1)]　$bold(A)' - bold(A) = (-B y \/ 2, -B x \/ 2, 0)$なので、$partial chi \/ partial x = -B y \/ 2$、$partial chi \/ partial y = -B x \/ 2$、$partial chi \/ partial z = 0$です。$chi = -B x y \/ 2$がこれを満たします（定数を足してもかまいません）。

  #strong[(2)]　$bold(v) dot bold(A)' = (B \/ 2)(x dot(y) - y dot(x))$です。$x = r cos theta$、$y = r sin theta$から
  $ dot(x) = dot(r) cos theta - r dot(theta) sin theta, quad dot(y) = dot(r) sin theta + r dot(theta) cos theta $
  なので
  $ x dot(y) - y dot(x) = r cos theta (dot(r) sin theta + r dot(theta) cos theta) - r sin theta (dot(r) cos theta - r dot(theta) sin theta) = r^2 dot(theta) $
  です。$v^2 = dot(r)^2 + r^2 dot(theta)^2$と合わせて、$L' = m (dot(r)^2 + r^2 dot(theta)^2) \/ 2 + q B r^2 dot(theta) \/ 2$です。$L'$は$theta$を含まないので、$theta$は循環座標で
  $ p_theta = (partial L') / (partial dot(theta)) = m r^2 dot(theta) + (q B r^2) / 2 $
  が一定です。ここで一定なのは、力学的な角運動量$m r^2 dot(theta)$に磁場の項を加えた量です。たとえば半径が$r_1$から$r_2$まで変わると、力学的な角運動量の変化は
  $ Delta L_z=-frac(q B,2)(r_2^2-r_1^2) $
  です。磁場を0にすると、力学的な角運動量そのものが保存されます。
]
]

#pagebreak(weak:true)
#answer("s7.3", [7.3], aim: [相対論的なラグランジアンと循環座標から、磁場の中の円運動の角振動数を導けることと、作用が慣性系によらない理由を説明できること。])[
  #strong[(1)]　$L = -m c^2 sqrt(1 - v^2 \/ c^2) + q B x dot(y)$です。$y$を含まないので、$p_y = gamma m dot(y) + q B x$が一定です。$x$のラグランジュ方程式は
  $ upright(d) / (upright(d) t) (gamma m dot(x)) = (partial L) / (partial x) = q B dot(y) $
  です。確認問題7.1から$gamma$は一定なので、$omega = q B \/ (gamma m)$とおくと、$dot.double(x) = omega dot(y)$です。$p_y$が一定なことを時間で微分すると、$gamma m dot.double(y) + q B dot(x) = 0$、つまり$dot.double(y) = -omega dot(x)$です。1つ目をもう1回微分して2つ目を入れると
  $ (upright(d)^2 dot(x)) / (upright(d) t^2) = omega dot.double(y) = -omega^2 dot(x) $
  で、$dot(x)$は角振動数$omega$の単振動です。$dot(x) = v cos(omega t + delta)$と書くと、$dot(y) = dot.double(x) \/ omega = -v sin(omega t + delta)$で、速さは$v$のまま一定です。積分すると、定数$x_0$、$y_0$を使って
  $ x - x_0 = v / omega sin(omega t + delta), quad y - y_0 = v / omega cos(omega t + delta) $
  なので、半径$v \/ omega$の円を、角振動数$omega = q B \/ (gamma m)$で回ります。

  #strong[(2)]　電子は負電荷なので、同じ初速度の正電荷と逆向きに回ります。角振動数の大きさには電荷の絶対値を使います。
  $ omega = (1.6 times 10^(-19) times 0.10) / (2.0 times 9.1 times 10^(-31)) "rad/s" approx 8.8 times 10^9 "rad/s" $
  です。遅い電子（$gamma approx 1$）の半分です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　1つ目の項の$dif tau$は、粒子と一緒に動く時計が測る固有時なので、どの慣性系で計算しても同じです（第29巻第4節）。2つ目の項の$A_mu dif x^mu$は、4元ポテンシャル$A^mu$と道すじの小さな変化$dif x^mu$という2つの4元ベクトルの内積なので、ローレンツ変換で変わりません（第30巻第1節）。道すじの各部分で2つの項が変わらないので、それを足した作用も、どの慣性系でも同じ値です。
  ]
]
