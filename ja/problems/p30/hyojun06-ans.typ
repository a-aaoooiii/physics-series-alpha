#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：軌道 y = 1.25 (cosh(x/0.75) − 1)（青）と放物線 y = 0.625 (x/0.75)²（橙の破線）。単位 mc²/F。
// 印：(0.75, 0.68)、(1.5, 3.45)、放物線の (0.75, 0.63)、(1.5, 2.5)、(2) の瞬間 (0.99, 1.25)
#let fig-orbit = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.6
  let sy = 1.25
  xy-axes(x0: 0, x1: 1.75, y0: 0, y1: 3.7, sx: sx, sy: sy, xt: (0.5, 1, 1.5), yt: (1, 2, 3), xl: [$x$（単位 $m c^2 \/ F$）], yl: [$y$（単位 $m c^2 \/ F$）])
  fplot(q => 0.625 * q * q / 0.5625, 0, 1.75, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  fplot(q => 1.25 * (calc.cosh(q / 0.75) - 1), 0, 1.53, sx: sx, sy: sy, stroke: 1.6pt + c.blue)
  for (px, py, col) in ((0.75, 0.679, c.blue), (1.5, 3.453, c.blue), (0.75, 0.625, c.orange), (1.5, 2.5, c.orange)) {
    circle((px * sx, py * sy), radius: 0.055, fill: col, stroke: none)
  }
  circle((0.988 * sx, 1.25 * sy), radius: 0.075, fill: white, stroke: 1.1pt + c.green)
  content((1.17 * sx, 1.25 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[(2) の瞬間 $(0.99, 1.25)$])
  content((1.5 * sx - 0.14, 3.453 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[$(1.5, 3.45)$])
  content((1.5 * sx + 0.14, 2.5 * sy - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.orange)[放物線 $(1.5, 2.5)$])
  content((0.75 * sx + 0.12, 0.62 * sy - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$(0.75, 0.68)$])
})

#solution([6], level: "hyojun", title: [横へ押すと、前への速さが減る], aim: [運動量は力で決まり、速度は運動量とエネルギーから決まる、という順で、2次元の相対論の運動を最後まで解くこと。], fuda: "30-3, 30-5, 2-7", back: [第3節の $bold(u) = bold(p) c^2 \/ E$、第5節の運動方程式、第2巻第7節の双曲線関数とその逆関数])[
  #plan[
    加速度を求めようとすると、$gamma_u$ の変化が入って式がこみ入ります。そこで、まず運動量を求めます。力が一定なので、運動量の成分は、1行の積分で決まります。次に、運動量からエネルギーを、そして $bold(u) = bold(p) c^2 \/ E$ から速度を出します。最後に、速度を $t$ で積分して位置を求めます。積分は、$1 + s^2$ の平方根の形なので、$sinh$ の逆関数が使えます。
  ]
  #solve[
    #strong[(1)]　$x$ の向きには力がないので、$p_x$ は $p_0$ のまま変わりません。$y$ の向きは $dif p_y \/ upright(d) t = F$ で、はじめ0なので、$p_y = F t$ です。エネルギー運動量関係に $p^2 = p_0^2 + (F t)^2$ を入れて
    $ E = sqrt((p_0 c)^2 + (c F t)^2 + (m c^2)^2) = sqrt(E_0^2 + (c F t)^2) $
    です。これを $bold(u) = bold(p) c^2 \/ E$ に入れると、速度の成分が出ます。
    $ u_x = (p_0 c^2) / E, quad u_y = (F t c^2) / E $

    時間がたつと、力が仕事をするので、$E$ は増え続けます。$u_x$ の分子 $p_0 c^2$ は変わらず、分母だけが大きくなるので、$u_x$ は減ります。言いかえると、変わらないのは $x$ の向きの#strong[運動量] $gamma_u m u_x$ で、速度ではありません。横へ押されて $gamma_u$ が大きくなる分だけ、$u_x$ は小さくなるのです。
    #kotae[$bold(p) = (p_0, F t)$、$E = sqrt(E_0^2 + (c F t)^2)$、$u_x = p_0 c^2 \/ E$、$u_y = F t c^2 \/ E$。\ $p_x = gamma_u m u_x$ が一定で、$gamma_u$ が増えるから。]

    #strong[(2)]　$u_x = p_0 c^2 \/ E$ がはじめの $p_0 c^2 \/ E_0$ の半分になるのは、$E = 2 E_0$ のときです。このとき
    $ (c F t)^2 = E^2 - E_0^2 = 3 E_0^2 quad "より" quad c F t = sqrt(3) E_0 $
    です。速度の成分は
    $ u_x = 0.30 c, quad u_y = (c F t) / E c = sqrt(3) / 2 c approx 0.87 c $
    で、速さは $sqrt(0.09 + 0.75) thin c = sqrt(0.84) thin c approx 0.92 c$ です。
    #kotae[$bold(u) = (0.30 c, 0.87 c)$、速さは約 $0.92 c$。]

    #strong[(3)]　$x$ は、$u_x$ を0から $t$ まで積分します。$s = c F t \/ E_0$ とおくと、$E = E_0 sqrt(1 + s^2)$、$dif t = (E_0 \/ (c F)) dif s$ なので
    $ x = integral_0^t (p_0 c^2) / E dif t = (p_0 c) / F integral_0^s (dif s) / sqrt(1 + s^2) = (p_0 c) / F op("arsinh") (c F t) / E_0 $
    です（積分の中の変数にも、同じ文字を使いました）。

    $y$ は、$dif E \/ upright(d) t = c^2 F^2 t \/ E = F u_y$ に注目すると、すぐに積分できます。$u_y = (1 \/ F) dif E \/ upright(d) t$ なので
    $ y = (E - E_0) / F = 1 / F (sqrt(E_0^2 + (c F t)^2) - E_0) $
    です。これは「力 $F$ が距離 $y$ のあいだにした仕事 $F y$ が、エネルギーの増えた分」という式でもあります。

    $t$ を消します。$x$ の式から $c F t \/ E_0 = sinh (F x \/ (p_0 c))$ です。$1 + sinh^2 = cosh^2$ なので、$E = E_0 cosh (F x \/ (p_0 c))$ となり、$y$ の式に入れると、問題文の軌道になります。
    #kotae[$x = (p_0 c \/ F) op("arsinh") (c F t \/ E_0)$、$y = (sqrt(E_0^2 + (c F t)^2) - E_0) \/ F$。\ $E = E_0 cosh (F x \/ (p_0 c))$ から軌道の式になる。]

    #strong[(4)]　$theta$ が小さいとき、$cosh theta approx 1 + theta^2 \/ 2$ です。$theta = F x \/ (p_0 c)$ として
    $ y approx E_0 / F times 1 / 2 ((F x) / (p_0 c))^2 = (E_0 F x^2) / (2 p_0^2 c^2) $
    です。$p_0 = gamma_0 m u_0$、$E_0 = gamma_0 m c^2$ を入れると
    $ y approx (gamma_0 m c^2 F x^2) / (2 gamma_0^2 m^2 u_0^2 c^2) = (F x^2) / (2 gamma_0 m u_0^2) $
    です。はじめのうちは速さがほとんど変わらず、速度に垂直な力だけがはたらくので、質量を $gamma_0 m$ に置きかえた式で済むのです。
    #kotae[$cosh theta approx 1 + theta^2 \/ 2$ から、$y approx F x^2 \/ (2 gamma_0 m u_0^2)$。]

    #strong[(5)]　$u_0 = 0.60 c$ では $gamma_0 = 1.25$ なので、$p_0 c = 0.75 m c^2$、$E_0 = 1.25 m c^2$ です。長さの単位を $m c^2 \/ F$、$theta = F x \/ (p_0 c)$ とすると、軌道と放物線は次のとおりです。
    $ x = 0.75 theta, quad y = 1.25 (cosh theta - 1), quad "放物線は " y = 0.625 theta^2 $
    - $theta = 1$：$x = 0.75$、$y = 1.25 times 0.54 approx 0.68$。放物線は約 0.63 です。
    - $theta = 2$：$x = 1.5$、$y = 1.25 times 2.76 = 3.45$。放物線は 2.5 です。
    原点の近くでは重なり、そのあと、軌道は放物線より上へそれていきます（図2）。

    (2) の瞬間は $c F t \/ E_0 = sqrt(3)$ なので、$x = 0.75 times 1.32 approx 0.99$ です。前への速さが $u_0$ のままなら、$x = u_0 t = 0.60 c t$ です。同じ長さの単位で $c t = sqrt(3) times 1.25 approx 2.17$ なので、$x approx 1.30$ になります。$u_x$ が減った分だけ、前へは進んでいません。
    #zu([2], fig-orbit, [$u_0 = 0.60 c$ の物体の軌道（青）と、(4) の放物線（橙の破線）。はじめは重なるが、$x$ が大きくなると、軌道は上へそれる。白い丸は、前への速さが半分になった瞬間。])
    #kotae[軌道は $(0, 0)$、$(0.75, 0.68)$、$(1.5, 3.45)$、放物線は 0.63 と 2.5 を通る（図2）。\ (2) の瞬間の $x$ は 0.99 で、速さが変わらないとした 1.30 より小さい。]
  ]
  #verify(
    unit: [$p_0 c \/ F$ と $E_0 \/ F$ は、J を N で割ったもので m です。$c F t \/ E_0$ は、（m/s）×N×s ÷ J で、単位がありません。],
    limit: [$t -> infinity$ では、$u_x -> 0$、$u_y -> c$ です。どれだけ押しても、速さは $c$ をこえません。$p_0 = 0$ なら $x = 0$ のままで、$y$ は、止まった状態からまっすぐ加速する双曲線運動の式になります。],
    number: [(2) の瞬間のエネルギーは $2 E_0 = 2.5 m c^2$ なので、$gamma_u = 2.5$ です。速さから求めると $1 \/ sqrt(1 - 0.84) = 1 \/ 0.40 = 2.5$ で、合っています。],
  )
  #pitfall[
    #slip([$x$ の向きには力がないので、$u_x = u_0$ のままだとする], [力がないときに変わらないのは、運動量の成分 $p_x$ です。相対論では、$p_x$ と $u_x$ は比例しません。], [(2) の瞬間の速さが $sqrt(0.36 + 0.75) thin c approx 1.05 c$ となり、$c$ をこえます。])
    #slip([加速度を、いつまでも $a_x = 0$、$a_y = F \/ (gamma_0 m)$ とおく], [力が速度に垂直なのは、はじめの瞬間だけです。曲がり始めると、力は速度の向きの成分をもち、$gamma_u$ が変わります。], [(4) の放物線がどこまでも続くことになり、(5) の2つの曲線が分かれません。])
    #slip([(3) で、$integral dif t \/ E$ の $1 \/ E$ を定数とみて、積分の外に出す], [$E$ は $t$ とともに増えるので、定数ではありません。], [外に出すと $x$ が $t$ に比例し、$u_x$ が一定だったことになってしまいます。])
  ]
  #further[
    物体と一緒に $x$ の向きへ速さ $u_0$ で動く慣性系から見ると、物体ははじめ止まっています。それでも、この系でも物体は、まっすぐ $y$ の向きに進み続けるわけではありません。もとの系で $u_x$ が $u_0$ より小さくなるので、この系では、物体はだんだん後ろ（$-x$ の向き）へ下がります。運動の途中で $x$ の向きの力が現れるのです。力も、慣性系によって成分が変わる量です。
  ]
]
