#import "/template/physics.typ": *

#ans-chapter([第1節　格子から弦へ])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [2階差分を、展開して直接計算すること。誤差の項が、4回微分から決まることを確かめること。])[
  #strong[(1)]　$(x + a)^3 = x^3 + 3 x^2 a + 3 x a^2 + a^3$、$(x - a)^3 = x^3 - 3 x^2 a + 3 x a^2 - a^3$ なので
  $ ((x + a)^3 - 2 x^3 + (x - a)^3) / a^2 = (6 x a^2) / a^2 = 6 x $
  です。$partial^2 (x^3) \/ partial x^2 = 6 x$ と、ちょうど一致します。$x^3$ は4回微分すると0なので、誤差の項がないからです。

  #strong[(2)]　展開すると
  $ (x plus.minus a)^4 = x^4 plus.minus 4 x^3 a + 6 x^2 a^2 plus.minus 4 x a^3 + a^4 $
  なので、足して $2 x^4$ を引くと $12 x^2 a^2 + 2 a^4$ で
  $ ((x + a)^4 - 2 x^4 + (x - a)^4) / a^2 = 12 x^2 + 2 a^2 $
  です。$partial^2 (x^4) \/ partial x^2 = 12 x^2$ なので、ずれは $2 a^2$ です。一方、$partial^4 (x^4) \/ partial x^4 = 24$ で、誤差の項は $(a^2 \/ 12) times 24 = 2 a^2$ と、ちょうど一致します（6回微分は0なので、その先の項はありません）。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [線密度・$Omega$・波の速さを数値で求めること。波長が長いときだけ、おもりの列が波動方程式と同じ角振動数をもつことを、数で確かめること。])[
  #strong[(1)]　線密度は $rho = m \/ a = 0.015 \/ 0.030 = 0.50$~kg/m です。$k \/ m = 150 \/ 0.015 = 10000$ なので $Omega = sqrt(k \/ m) = 100$~rad/s で、波の速さは $v = a Omega = 0.030 times 100 = 3.0$~m/s です。$sqrt(k a \/ rho) = sqrt(4.5 \/ 0.50) = 3.0$~m/s と一致します。

  #strong[(2)]　$lambda = 0.60$~m では $theta = 2 pi a \/ lambda = 0.10 pi$ で
  $ omega = 2 Omega sin theta / 2 = 200 sin(0.05 pi) approx 200 times 0.1564 approx 31.3 "rad/s" $
  です。波動方程式では $2 pi v \/ lambda = 2 pi times 3.0 \/ 0.60 = 10 pi approx 31.4$~rad/s で、違いは 0.4% ほどです。

  $lambda = 0.060$~m は $2 a$ で、$theta = pi$ です。おもりの列では $omega = 2 Omega = 200$~rad/s（いちばん大きい角振動数）ですが、波動方程式では $2 pi times 3.0 \/ 0.060 = 100 pi approx 314$~rad/s で、1.5倍以上ずれます。波長が間隔の2倍しかないと、連続極限は使えません。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [2変数の関数の偏微分を計算し、波動方程式を満たす条件を求めること。])[
  #strong[(1)]　$t$ を止めて $x$ で2回微分すると $partial^2 u \/ partial x^2 = -(2 pi \/ lambda)^2 u$、$x$ を止めて $t$ で2回微分すると $partial^2 u \/ partial t^2 = -omega^2 u$ です。波動方程式に入れると
  $ -omega^2 u = -v^2 ((2 pi) / lambda)^2 u $
  です。これがすべての $x$、$t$ で成り立つには（$u$ はいつも0ではないので）、$omega^2 = (2 pi v \/ lambda)^2$ で、$omega > 0$ なら $omega = 2 pi v \/ lambda$ です。

  #strong[(2)]　$partial u \/ partial x = 2 (x - v t)$、$partial^2 u \/ partial x^2 = 2$ です。$partial u \/ partial t = 2 (x - v t)(-v)$、$partial^2 u \/ partial t^2 = 2 v^2$ です。$2 v^2 = v^2 times 2$ なので、満たします。
]
]

#block(breakable:false)[
#answer("s1.4", [1.4], aim: [直列につないだばねの硬さを、力のつり合いから求めること。連続極限で $k a$ を一定にする理由を説明すること。])[
  #strong[(1)]　つなぎ目は質量がないので、そこにはたらく2つのばねの力は、つり合っていなければなりません（質量0の点に力の合計が残ると、加速度が限りなく大きくなります）。なので、2本のばねには同じ大きさの力 $F$ がはたらき、伸びはどちらも $F \/ k$ です。全体の伸びは $d = 2 F \/ k$ なので、$F = (k \/ 2) d$ で、全体のばね定数は $k \/ 2$ です。

  #strong[(2)]　長さ $ell$ の部分には、$ell \/ a$ 本のばねが直列に並んでいるので、そのばね定数は $k \/ (ell \/ a) = k a \/ ell$ です。同じ物体を、間隔 $a$ を変えて表すなら、長さ $ell$ の部分の硬さ $k a \/ ell$ は $a$ によりません。したがって、$k a$ を一定にして $a$ を小さくします。
]
]
