#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [ポテンシャルから電場と磁場を求め、ローレンツゲージの条件を確かめられること。], back: [第21巻第6・7節（ポテンシャルから場を求める式、ローレンツゲージ）。この巻では第1〜3節で使います。])[
  #strong[(1)]　$phi = 0$なので$op("grad") phi = bold(0)$です。$partial bold(A) \/ partial t = -A_0 omega cos(k z - omega t) bold(e)_x$なので
  $ bold(E) = A_0 omega cos(k z - omega t) bold(e)_x $
  です。$bold(A)$は$x$成分だけで、$z$だけによるので、回転は$y$成分$partial A_x \/ partial z$だけが残り
  $ bold(B) = A_0 k cos(k z - omega t) bold(e)_y $
  です。

  #strong[(2)]　$A_x$は$x$によらないので$op("div") bold(A) = 0$で、$phi = 0$なので$op("div") bold(A) + mu_0 epsilon_0 partial phi \/ partial t = 0$です。ローレンツゲージの条件を満たします。また、$abs(bold(B)) \/ abs(bold(E)) = k \/ omega = 1 \/ c$です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [外へ向かう球面波が波動方程式を満たすことを確かめ、遅延グリーン関数の意味を読みとれること。], back: [第16巻第6節（球座標のラプラシアン）、第27巻第7節（波動方程式のグリーン関数）。この巻では第1・2節で使います。])[
  #strong[(1)]　球対称な関数のラプラシアンは$nabla^2 u = (1 \/ r^2) partial \/ partial r (r^2 partial u \/ partial r)$です。$s'$を$s$の微分として、$r^2 partial u \/ partial r = -r s' \/ c - s$で、これを$r$で微分すると$r s'' \/ c^2$なので、$nabla^2 u = s'' \/ (c^2 r)$です。一方、$partial^2 u \/ partial t^2 = s'' \/ r$なので、$(1 \/ c^2) partial^2 u \/ partial t^2 = s'' \/ (c^2 r)$で、両辺は等しくなります。

  #strong[(2)]　$delta(t - r \/ c)$が0でないのは$r = c t$のところだけです。時刻2.0~μsには$c t = 600$~mなので、波は原点を中心とする半径600~mの薄い球面の上にあります。強さは$1 \/ r$で小さくなります。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [離れた点の距離の逆数を1次まで展開して、双極子のポテンシャルを導けること。], back: [第17巻第10節（電気双極子）。この巻では第2節で使います。])[
  $abs(bold(r) - bold(r)')^2 = r^2 - 2 bold(r) dot bold(r)' + r'^2$です。$r >> r'$では
  $ abs(bold(r) - bold(r)') approx r - hat(bold(r)) dot bold(r)', quad 1 / abs(bold(r) - bold(r)') approx 1 / r (1 + (hat(bold(r)) dot bold(r)') / r) $
  です。$bold(r)' = plus.minus (d \/ 2) bold(e)_z$では$hat(bold(r)) dot bold(r)' = plus.minus (d \/ 2) cos theta$なので
  $ phi approx q / (4 pi epsilon_0 r) ((1 + (d cos theta) / (2 r)) - (1 - (d cos theta) / (2 r))) = (q d cos theta) / (4 pi epsilon_0 r^2) = (p cos theta) / (4 pi epsilon_0 r^2) $
  です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [ポインティングベクトルの時間平均と、複素表示の時間平均の式を使えること。], back: [第21巻第4節（ポインティングベクトル）、第3巻第10節（複素表示の時間平均）、第23巻第4節（電磁波の強度）。この巻では第4・6節で使います。])[
  #strong[(1)]　$bold(e)_x times bold(e)_y = bold(e)_z$なので
  $ bold(S) = (E_0^2) / (mu_0 c) cos^2(k z - omega t) bold(e)_z, quad chevron.l bold(S) chevron.r = (E_0^2) / (2 mu_0 c) bold(e)_z = (c epsilon_0 E_0^2) / 2 bold(e)_z $
  です（$cos^2$の平均は$1 \/ 2$、$1 \/ (mu_0 c) = epsilon_0 c$）。

  #strong[(2)]　$x$と$y$は
  $ x = op("Re")[ee^(-ii omega t)] = cos omega t, quad y = op("Re")[ii (cos omega t - ii sin omega t)] = sin omega t $
  です。式から$chevron.l x y chevron.r = (1 \/ 2) op("Re")[1 times overline(ii)] = (1 \/ 2) op("Re")[-ii] = 0$です。$cos omega t sin omega t = (1 \/ 2) sin 2 omega t$の平均が0であることと合っています。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [立体角の積分と、デルタ関数の変数変換を使えること。], back: [第7巻第10節（立体角）、第10巻第8節（デルタ関数の変数変換）。この巻では第4・6・9節で使います。])[
  #strong[(1)]　$dif Omega = sin theta dif theta dif phi$で、$u = cos theta$とおくと
  $ integral cos^2 theta dif Omega = 2 pi integral_(-1)^1 u^2 dif u = (4 pi) / 3 $
  です。半頂角$60 degree$の円すいの立体角は$2 pi integral_0^(pi \/ 3) sin theta dif theta = 2 pi (1 - cos 60 degree) = pi$です。

  #strong[(2)]　$g(x) = x^2 - 4$は$x = plus.minus 2$で0になり、$abs(g'(plus.minus 2)) = 4$なので
  $ delta(x^2 - 4) = (delta(x - 2) + delta(x + 2)) / 4, quad integral_(-infinity)^infinity ee^x delta(x^2 - 4) dif x = (ee^2 + ee^(-2)) / 4 approx 1.88 $
  です。
]
]
