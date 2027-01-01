#import "/template/physics.typ": *

#ans-chapter([第4節　正弦波])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [正弦波の式から、振幅・波長・振動数・位相速度・向きを読み取ること。正弦波が波動方程式を満たすのは $omega = v k$ のときで、位相速度が $v$ に等しいことを確かめること。])[
  #strong[(1)]　振幅は $a = 0.020$~m です。波数は $k = 3.0$~rad/m なので、波長は $lambda = 2 pi \/ 3.0 approx 2.1$~m です。角振動数は $omega = 60$~rad/s なので、振動数は $f = 60 \/ (2 pi) approx 9.5$~Hz です。位相速度は $omega \/ k = 60 \/ 3.0 = 20$~m/s で、位相が $k x - omega t$ の形なので、右（$x$ の正の向き）へ進みます。

  #strong[(2)]　$t$ で2回偏微分すると $-60^2 u$、$x$ で2回偏微分すると $-3.0^2 u$ なので
  $ (partial^2 u) / (partial t^2) - v^2 (partial^2 u) / (partial x^2) = (3.0^2 v^2 - 60^2) u $
  です。これがいつも0になるのは $3.0^2 v^2 = 60^2$、つまり $v = 60 \/ 3.0 = 20$~m/s のときで、(1) の位相速度と同じです。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [同じ波数と角振動数の正弦波の和を、複素振幅の和として計算すること。])[
  3つの波は、複素振幅 $a$、$a upright(e)^(2 pi ii \/ 3)$、$a upright(e)^(4 pi ii \/ 3)$ をもつ、同じ $k$、$omega$ の正弦波です。和の複素振幅は、$r = upright(e)^(2 pi ii \/ 3)$ として、等比級数の和から
  $ a (1 + r + r^2) = a (1 - r^3) / (1 - r) = 0 $
  です（$r^3 = upright(e)^(2 pi ii) = 1$、$r != 1$）。複素振幅が0なので、和はいつでもどこでも0です。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [左へ進む正弦波も、時間の因子を $upright(e)^(-ii omega t)$ にそろえた複素表示で書き、逆向きに進む2つの正弦波の和が、その場で振動する形になることを確かめること。動かない点を求めること。])[
  #strong[(1)]　ステップ3のとおり、左へ進む波は $a cos(k x + omega t) = op("Re")[a upright(e)^(ii (-k x - omega t))]$ です。2つの複素表示を足すと
  $ op("Re")[a (upright(e)^(ii k x) + upright(e)^(-ii k x)) upright(e)^(-ii omega t)] = op("Re")[2 a cos k x dot upright(e)^(-ii omega t)] = 2 a cos k x cos omega t $
  です（$upright(e)^(ii k x) + upright(e)^(-ii k x) = 2 cos k x$ は実数なので、実部をとると $cos omega t$ だけが残ります）。

  #strong[(2)]　すべての $t$ で和が0になるのは、$cos k x = 0$ の点、つまり $k x = pi \/ 2 + m pi$（$m$ は整数）の点です。$x = (2 m + 1) pi \/ (2 k) = (2 m + 1) lambda \/ 4$ で、波長の4分の1の奇数倍の場所です。
]
]

#block(breakable:false)[
#answer("s4.4", [4.4], aim: [弦の張力と線密度から正弦波の量を求め、点の速さと傾きが小さいことを、数で確かめること。])[
  #strong[(1)]　波の速さ、波長、波数は
  $ v = sqrt(40 / (1.0 times 10^(-3))) "m/s" = 200 "m/s", quad lambda = v / f = 200 / 100 "m" = 2.0 "m", \
  k = (2 pi) / lambda = pi "rad/m" approx 3.1 "rad/m" $
  です。

  #strong[(2)]　$omega = 2 pi times 100 approx 628$~rad/s なので、傾きの大きさの最大は
  $ a k = 2.0 times 10^(-3) times 3.14 approx 6.3 times 10^(-3) $
  点の速さの最大は $a omega approx 2.0 times 10^(-3) times 628 approx 1.3$~m/s です。傾きは 0.01 より小さく、点の速さは波の速さ 200~m/s よりずっと小さいので、近似は十分に成り立ちます。
]
]
