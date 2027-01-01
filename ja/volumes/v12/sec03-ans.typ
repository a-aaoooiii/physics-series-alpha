#import "/template/physics.typ": *

#ans-chapter([第3節　オイラー-ラグランジュ方程式])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [$f$ を $y$ と $y'$ で偏微分してオイラー-ラグランジュ方程式を書き、両端の条件で定数を決めること。])[
  $f = p^2 \/ 2 - x y$ なので
  $ (partial f) / (partial y') = y', quad (partial f) / (partial y) = -x $
  です。オイラー-ラグランジュ方程式は $upright(d) \/ upright(d) x (y') - (-x) = 0$、つまり $y'' = -x$ です。1~回積分すると $y' = -x^2 \/ 2 + C_1$、もう1回積分すると
  $ y = -x^3 / 6 + C_1 x + C_2 $
  です。$y(0) = 0$ から $C_2 = 0$、$y(1) = -1 \/ 6 + C_1 = 0$ から $C_1 = 1 \/ 6$ です。したがって
  $ y = (x - x^3) / 6 $
  です。確かめると、$y'' = -x$ で、$y(0) = 0$、$y(1) = 0$ を満たします。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [$f$ が $y$ を含まないとき、$partial f \/ partial y'$ が一定になることを使って、方程式を1回積分すること。])[
  $f = x p^2$ なので、$partial f \/ partial y' = 2 x y'$、$partial f \/ partial y = 0$ です。オイラー-ラグランジュ方程式は
  $ upright(d) / (upright(d) x) (2 x y') = 0 $
  なので、$x y' = C$（定数）です。$y' = C \/ x$ を積分すると、$y = C ln x + D$ です（$1 <= x <= 2$ では $x > 0$）。$y(1) = D = 0$、$y(2) = C ln 2 = 1$ から $C = 1 \/ ln 2$ なので
  $ y = (ln x) / (ln 2) $
  です。
]
]

#answer("s3.3", [3.3], aim: [関数が2つある汎関数で、片方だけをずらした変分を部分積分で書き直し、関数ごとにオイラー-ラグランジュ方程式を導くこと。空間でも、長さを停留させる曲線が線分になることを確かめること。])[
  #strong[(1)]　$f = sqrt(1 + y'^2 + z'^2)$ は $y$ も $z$ も含まないので、$partial f \/ partial y = partial f \/ partial z = 0$ です。$z$ を止めて $y$ だけを $y + epsilon eta$ にずらすと、$partial f \/ partial y' = y' \/ sqrt(1 + y'^2 + z'^2)$ なので、$epsilon$ の1次の変わり方は
  $ delta J = epsilon integral_0^1 y' / sqrt(1 + y'^2 + z'^2) eta' dif x = -epsilon integral_0^1 (upright(d) / (upright(d) x) y' / sqrt(1 + y'^2 + z'^2)) eta dif x $
  です。2つ目の等号は部分積分で、両端で $eta = 0$ なので、かっこ $[space]_0^1$ の項は0です。どんな $eta$ でも $delta J = 0$ なので、かっこの中が0です。$z$ も同じで、2本の方程式は
  $ upright(d) / (upright(d) x) y' / sqrt(1 + y'^2 + z'^2) = 0, quad upright(d) / (upright(d) x) z' / sqrt(1 + y'^2 + z'^2) = 0 $
  なので、$y' \/ sqrt(1 + y'^2 + z'^2) = C_1$、$z' \/ sqrt(1 + y'^2 + z'^2) = C_2$（定数）です。$W = 1 + y'^2 + z'^2$ と書いて、2つの式を2乗して足すと
  $ y'^2 + z'^2 = (C_1^2 + C_2^2) W, quad "つまり" quad W - 1 = (C_1^2 + C_2^2) W $
  です。$W (1 - C_1^2 - C_2^2) = 1$ なので、$W$ は定数です。したがって、$y' = C_1 sqrt(W)$、$z' = C_2 sqrt(W)$ も定数です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　傾きが一定なので、$y = c_1 x + d_1$、$z = c_2 x + d_2$ と書けます。$(0, 0, 0)$ を通るので $d_1 = d_2 = 0$、$(1, 2, 2)$ を通るので $c_1 = c_2 = 2$ で、$y = 2 x$、$z = 2 x$（線分）です。長さは
  $ J = integral_0^1 sqrt(1 + 4 + 4) dif x = 3 $
  で、2点の距離 $sqrt(1^2 + 2^2 + 2^2) = 3$ と同じです。
  ]
]
