#import "/template/physics.typ": *

#ans-chapter([第2節　流束])

#answer("s2.1", [2.1], aim: [流束が「場の、面に垂直な成分 $times$ 面積」であること。法線の向きを変えると流束が変わり、法線を逆にすると符号だけが反転すること。面が場と平行なら0になること。])[
  面積は $S = 3 times 3 = 9$ です。どの場合も $Phi = (bold(A) dot hat(bold(n))) S$ を計算します。

  #strong[(1)]　$bold(A) dot bold(e)_x = 2$ なので、$Phi = 2 times 9 = 18$ です。

  #strong[(2)]　$bold(A) dot bold(e)_z = 1$ なので、$Phi = 1 times 9 = 9$ です。

  #strong[(3)]　内積は
  $ bold(A) dot hat(bold(n)) = (2 times 1 + 0 times 0 + 1 times 1) / sqrt(2) = 3 / sqrt(2) $
  なので、$Phi = (3 \/ sqrt(2)) times 9 = 27 \/ sqrt(2) approx 19.1$ です。

  #strong[(4)]　$bold(A) dot hat(bold(n)) = 0$、つまり $hat(bold(n))$ が $bold(A)$ に垂直なら流束は0です。たとえば $hat(bold(n)) = (0, 1, 0)$ や $hat(bold(n)) = (1, 0, -2) \/ sqrt(5)$（内積 $(2 - 2) \/ sqrt(5) = 0$）です。法線が $bold(A)$ に垂直ということは、面そのものは $bold(A)$ と平行です。場は面をかすめるだけで、通り抜けません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(5)]　$bold(A) dot (-bold(e)_x) = -2$ なので、$Phi = -2 times 9 = -18$ です。(1) の 18 と大きさは同じで、符号だけが反対です。法線を $hat(bold(n))$ から $-hat(bold(n))$ に変えると、内積の式は
  $ (bold(A) dot (-hat(bold(n)))) S = -(bold(A) dot hat(bold(n))) S $
  となり、(1) の流束にマイナスをつけたものになるからです。法線を逆にすると面の「表」と「裏」が入れかわり、同じ場が「表から裏へ」通り抜けることになるので、負として数えられます。
  ]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [閉じた面では外向きの法線をとり、6枚の流束を足して正味を数える手順。外向きが $-bold(e)_z$ の下の面では、場が中へ入ってくるので流束が負になること。一様な部分は打ち消し合い、場が増える向きに出ていく量が多くなること。])[
  $bold(A) = (0, 0, A_0 + b z)$ は $z$ 成分しかありません。側面の4枚（法線が $plus.minus bold(e)_x$、$plus.minus bold(e)_y$）では $bold(A) dot hat(bold(n)) = 0$ なので、調べるのは法線が $plus.minus bold(e)_z$ の2枚（上の面と下の面）だけです。
  - 上の面（$z = a$、$hat(bold(n)) = bold(e)_z$）：$bold(A) dot hat(bold(n)) = A_z$ は、面の上で $A_0 + b a$ と一定です。流束は $(A_0 + b a) a^2 = A_0 a^2 + b a^3$ です。
  - 下の面（$z = 0$、$hat(bold(n)) = -bold(e)_z$）：$bold(A) dot hat(bold(n)) = -A_z = -A_0$ で、面の上で一定です。流束は $-A_0 a^2$ です。場は上向きで、この面では外から中へ入ってくるので、負になります。
  - 側面の4枚：$bold(A)$ が面に平行なので、流束は0です。

  正味の流束は、6枚の和です。
  $ (A_0 a^2 + b a^3) + (-A_0 a^2) = b a^3 $
  体積 $a^3$ で割ると $b$ で、立方体の大きさによらない値になっています。一様な部分 $A_0$ は、下の面から入った分が、そのまま上の面から出ていくので、打ち消し合います。

  正味の流束を決めるのは、$z$ とともに変わる部分 $b z$ だけです。
]
]

#pagebreak(weak:true)
#answer("s2.3", [2.3], aim: [$x$ 成分しかない場が $y$ 方向に変わっても、$x$ に垂直な2枚の面の流束は打ち消し合うこと。この2面を通る正味の流束は、$A_x$ の $x$ 方向の変化だけで決まること。])[
  #strong[(1)]　面の上では $bold(A) dot bold(e)_x = A_x = c y$ です。$y z$ 平面の上の重積分にすると、次のようになります。
  $ Phi = integral_0^a integral_0^a c y dif y dif z = c dot (a^2)/2 dot a = (c a^3)/2 $

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$bold(A)$ は $x$ 成分しかないので、残り4枚の面（法線が $plus.minus bold(e)_y$、$plus.minus bold(e)_z$）では $bold(A) dot hat(bold(n)) = 0$ です。流束が0でないのは、$x = 0$ と $x = a$ の2枚だけです。
  - $x = a$ の面（$hat(bold(n)) = bold(e)_x$）：$A_x = c y$ は $x$ によらないので、(1) と同じ計算で $c a^3 \/ 2$ です。
  - $x = 0$ の面（$hat(bold(n)) = -bold(e)_x$）：法線が逆向きなので、(1) の符号を変えた $-c a^3 \/ 2$ です。

  正味の流束は $c a^3 \/ 2 - c a^3 \/ 2 = 0$ です。場は $y$ が大きいほど強くなりますが、$x$ 方向には変わらないので、$x = 0$ の面から入った分が、そのまま $x = a$ の面から出ていきます。

  この場のように $x$ 成分しかない場では、残り4枚の流束はいつも0なので、正味の流束は $x = a$ と $x = 0$ の2枚の和です。

  $x = a$ の面の流束から、$x = 0$ の面で入ってくる分を引いて、次のようになります。
  $ & integral_0^a integral_0^a A_x (a, y, z) dif y dif z - integral_0^a integral_0^a A_x (0, y, z) dif y dif z \
    & = integral_0^a integral_0^a [A_x (a, y, z) - A_x (0, y, z)] dif y dif z $
  正味の流束を決めるのは、かっこの中の差です。これは $(y, z)$ を固定したときに、$A_x$ が $x$ 方向にどれだけ変わるかを表します。

  $A_x$ の $y$ 方向や $z$ 方向の変化はこの差には現れません。この場では $A_x = c y$ が $x$ によらないので、差はどこでも0です。
  ]
]
