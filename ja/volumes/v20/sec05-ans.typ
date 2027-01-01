#import "/template/physics.typ": *

#ans-chapter([第5節　インダクタンス])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [アンペールの法則で同軸ケーブルの磁場を求め、電流が囲む面を通る磁束から自己インダクタンスを導くこと。数値で大きさを確かめること。])[
  #strong[(1)]　軸のまわりの対称性から、磁場は軸を中心とする円にそった向きで、大きさは軸からの距離 $s$ だけで決まります。半径 $s$ の円にアンペールの法則を使うと、$a < s < b$ では円が囲む電流は $I$ なので
  $ B times 2 pi s = mu_0 I, quad B = (mu_0 I) / (2 pi s) $
  です。$s < a$ では囲む電流が0、$s > b$ では $I - I = 0$ なので、磁場は0です。電流は内の管にそって流れ、外の管にそって戻るので、回路は、軸を含む平面の中の、2つの管にはさまれた長方形を囲みます。この長方形を通る磁束は
  $ Phi = integral_a^b (mu_0 I) / (2 pi s) ell dif s = (mu_0 I ell) / (2 pi) ln b / a $
  で、$L = Phi \/ I = (mu_0 ell \/ 2 pi) ln (b \/ a)$ です。

  #strong[(2)]　$ell = 1$~m とすると
  $ L = (4 pi times 10^(-7)) / (2 pi) ln 4 approx 2.0 times 10^(-7) times 1.39 approx 2.8 times 10^(-7) "H" $
  です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [求めやすい向きの磁束から相互インダクタンスを求め、$M_(12) = M_(21)$ を使って、求めにくい向きの起電力を求めること。])[
  #strong[(1)]　大きな導線の中心の磁場は、大きさ $mu_0 I \/ (2 b)$ で、導線の面に垂直です（第19巻第5節）。小さな導線の上ではこの値で一定とみなすと、小さな導線を通る磁束は
  $ Phi = (mu_0 I) / (2 b) times pi a^2 $
  で、$M = Phi \/ I = mu_0 pi a^2 \/ (2 b)$ です。

  #strong[(2)]　小さな導線の電流を $i$ とすると、ノイマンの式から $M_(12) = M_(21)$ なので、大きな導線に生まれる起電力は $-M thin upright(d) i \/ upright(d) t = -(mu_0 pi a^2 \/ (2 b)) upright(d) i \/ upright(d) t$ です。小さな導線の電流がつくる磁場から直接求めるには、その磁場を、大きな導線が囲む広い円板の全体にわたって積分しなければなりません。この磁場は場所によって大きさも向きも大きく変わり（小さな導線の近くでは強く、外では向きが逆になる）、積分は大変です。$M_(12) = M_(21)$ を使えば、一様とみなせる大きな導線の磁場から求めた $M$ で済みます。

  #strong[(3)]　$M = 4 pi times 10^(-7) times pi times (1.0 times 10^(-2))^2 \/ (2 times 0.20) approx 9.9 times 10^(-10)$~H です。起電力の大きさは $9.9 times 10^(-10) times 1.0 times 10^3 approx 9.9 times 10^(-7)$~V です。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [抵抗とコイルの回路の電流の式に数値を入れ、時定数の意味を確かめること。コイルの両端のポテンシャルの差が、電流の増える割合で決まることを確かめること。])[
  #strong[(1)]　時定数と、十分時間がたったあとの電流は
  $ tau = L / R = 0.50 / 10 = 0.050 "s", quad cal(E)_0 / R = 12 / 10 = 1.2 "A" $
  です。

  #strong[(2)]　時刻 $tau$ の電流は $1.2 times (1 - ee^(-1)) approx 1.2 times 0.632 approx 0.76$~A です。90% に達するのは $1 - ee^(-t \/ tau) = 0.90$、つまり $ee^(-t \/ tau) = 0.10$ のときで
  $ t = tau ln 10 approx 0.050 times 2.30 approx 0.12 "s" $
  です。

  #strong[(3)]　コイルの両端のポテンシャルの差は $L thin upright(d) I \/ upright(d) t$ です。$I = (cal(E)_0 \/ R)(1 - ee^(-t \/ tau))$ を微分すると $upright(d) I \/ upright(d) t = (cal(E)_0 \/ (R tau)) ee^(-t \/ tau) = (cal(E)_0 \/ L) ee^(-t \/ tau)$ なので
  $ L (dif I) / (dif t) = cal(E)_0 ee^(-t \/ tau) $
  です。時刻0では 12 V（電池の起電力のすべて）、時刻 $tau$ では $12 \/ ee approx 4.4$~V です。抵抗の両端の差 $R I$ と足すと、いつも 12 V になっています。
]
]
