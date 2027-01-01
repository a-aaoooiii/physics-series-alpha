#import "/template/physics.typ": *

#ans-chapter([第5節　回折])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [最初に暗くなる向き $a sin theta = lambda$ と、スクリーンの上の距離を結びつけて、スリットの幅を求めること。])[
  最初に暗くなる2点は、中心から両側に $19 \/ 2 = 9.5$~mm のところです。角は小さいので $sin theta approx tan theta = 9.5 times 10^(-3) \/ 1.5 approx 6.33 times 10^(-3)$ です。$a sin theta = lambda$ から
  $ a = lambda / (sin theta) = (633 times 10^(-9)) / (6.33 times 10^(-3)) = 1.0 times 10^(-4) "m" $
  で、$0.10$~mm です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [遠くで見る近似（フラウンホーファー回折）が使える距離を、落とした項の位相から見積もること。])[
  #strong[(1)]　落とした項の位相は $k x^2 cos^2 theta \/ (2 R)$ です。すき間の中では $abs(x) <= a \/ 2$、$cos^2 theta <= 1$ なので
  $ (k x^2 cos^2 theta) / (2 R) <= k / (2 R) (a / 2)^2 = (2 pi) / lambda a^2 / (8 R) = (pi a^2) / (4 lambda R) $
  です。

  #strong[(2)]　幅 $0.10$~mm では $a^2 \/ lambda = (1.0 times 10^(-4))^2 \/ (6.33 times 10^(-7)) approx 0.016$~m です。スクリーンを、これより十分遠い 1 m ほど離せば、位相は $pi times 0.016 \/ 4 approx 0.013$~rad 以下で、フラウンホーファー回折とみてかまいません。幅 $5.0$~mm では $a^2 \/ lambda approx 39$~m で、たとえば400~m離せば、上限は約0.078~radです。そのような広いすき間では、すぐ後ろにレンズを置き、焦点の面に映すと、遠くで見たのと同じ模様が得られます（レンズは同じ向きの光を1点に集めます）。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [2つのスリットの縞と、1つのスリットの形の積から、欠ける明るい線と、まん中の帯の中の線の数を数えること。])[
  #strong[(1)]　明るい線の向きは $d sin theta = m lambda$、つまり $a sin theta = (a \/ d) m lambda = (m \/ 3) lambda$ です。1つのスリットの形は $a sin theta$ が $lambda$ の0でない整数倍のとき0なので、$m \/ 3$ が0でない整数のとき、つまり $m = plus.minus 3, plus.minus 6, plus.minus 9, dots$ のうち $abs(m) lambda <= d$ を満たす線が欠けます。

  #strong[(2)]　$abs(a sin theta) < lambda$ は $abs(m) \/ 3 < 1$、つまり $abs(m) < 3$ なので、$m = -2, -1, 0, 1, 2$ の5本です（$m = plus.minus 3$ は帯の端で、欠けます）。
]
]
