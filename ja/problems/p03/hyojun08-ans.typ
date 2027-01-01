#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：振れ幅の育ち方。a/(f0/ω0²) = Q(1 − e^(−πn/Q))。Q = 100（橙の破線）、200（青）
#let fig-grow = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.0185, 0.0185)
  let a(n, q) = q * (1 - calc.exp(-calc.pi * n / q))
  xy-axes(x1: 400, y1: 200, sx: sx, sy: sy, xt: (73, 147, 200, 300, 400), yt: (100, 200), xl: [往復の回数 $n$], yl: [$a \/ (f_0 \/ omega_0^2)$], pad: 0.3)
  // 抵抗がないときの直線 πn
  line((0, 0), (64 * sx, 64 * calc.pi * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  content((62 * sx, 203 * sy), anchor: "south-west", lab(size: 8pt, fill: c.sub)[抵抗がないとき])
  for (q, col) in ((100, c.orange), (200, c.blue)) {
    line((0, q * sy), (400 * sx, q * sy), stroke: (paint: col, thickness: 0.5pt, dash: "dotted"))
  }
  fplot(n => a(n, 100), 0, 400, sx: sx, sy: sy, n: 140, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  fplot(n => a(n, 200), 0, 400, sx: sx, sy: sy, n: 140, stroke: (paint: c.blue, thickness: 1.4pt))
  for (n, q, col) in ((73.3, 100, c.orange), (146.6, 200, c.blue)) {
    line((n * sx, 0), (n * sx, 0.9 * q * sy), stroke: (paint: col, thickness: 0.5pt, dash: "dotted"))
    circle((n * sx, 0.9 * q * sy), radius: 0.055, fill: col, stroke: none)
  }
  content((300 * sx, 92 * sy), anchor: "north", lab(fill: c.orange)[$Q = 100$])
  content((300 * sx, 190 * sy), anchor: "north", lab(fill: c.blue)[$Q = 200$])
})

#solution([8], level: "hyojun", title: [共鳴が育つまで], aim: [強制振動と減衰振動を足して初期条件に合わせ、共鳴の振れ幅が育って落ち着くまでを追うこと。Q値を「育つのにかかる回数」として読むこと。], fuda: "3-8, 3-9, 3-10", back: [第8節の減衰振動、第9節の非同次方程式の一般解と共鳴、第10節の Q値])[
  #plan[
    解は「強制振動」＋「減衰振動」です。強制振動だけでは、$t = 0$ ですでに最後の振れ幅で動いていることになります。止まった状態に合わせるために足す減衰振動は、はじめは強制振動をちょうど打ち消し、やがて消えていきます。振れ幅が育つように見えるのは、打ち消す側が減っていくからです。
  ]
  #solve[
    #strong[(1)]　強制振動は、$x = op("Re") [A upright(e)^(-ii omega t)]$ とおくと $A = f_0 \/ (omega_0^2 - omega^2 - ii gamma omega)$ です。$omega = omega_0$ では
    $ A = f_0 / (-ii gamma omega_0) = ii f_0 / (gamma omega_0) $
    です（$1 \/ (-ii) = ii$）。$op("Re") [ii upright(e)^(-ii omega_0 t)] = sin omega_0 t$ なので、強制振動は $[f_0 \/ (gamma omega_0)] sin omega_0 t$ です。

    $gamma < 2 omega_0$ なので、同次方程式の解は減衰振動です。一般解は
    $ x = f_0 / (gamma omega_0) sin omega_0 t + upright(e)^(-gamma t \/ 2) (C_1 cos omega_1 t + C_2 sin omega_1 t) $
    です。$x(0) = C_1 = 0$ なので、$cos omega_1 t$ の項は消えます。残りを微分して $t = 0$ とおくと
    $ x'(0) = f_0 / gamma + omega_1 C_2 = 0 quad "より" quad C_2 = - f_0 / (gamma omega_1) $
    です。これを入れて $f_0 \/ gamma$ でくくると、示したい式になります。
    #kotae[強制振動 $[f_0 \/ (gamma omega_0)] sin omega_0 t$ に、$C_1 = 0$、$C_2 = -f_0 \/ (gamma omega_1)$ の減衰振動を足したもの。]

    #strong[(2)]　$gamma$ が $omega_0$ よりずっと小さいと、1次の近似 $sqrt(1 - u) approx 1 - u \/ 2$ から
    $ omega_1 = omega_0 sqrt(1 - gamma^2 / (4 omega_0^2)) approx omega_0 - gamma^2 / (8 omega_0) $
    で、$omega_1$ は $omega_0$ とほとんど同じです。まず、分母の $omega_1$ を $omega_0$ に置きかえられます。

    $sin$ の中の $omega_1 t$ は、時間がたつと $omega_0 t$ から $gamma^2 t \/ (8 omega_0) = gamma t \/ (8 Q)$ だけずれていきます。けれども、$upright(e)^(-gamma t \/ 2)$ が残っているのは $gamma t$ が数くらいまでです。そのあいだのずれは $1 \/ Q$ の程度なので、$sin omega_1 t$ も $sin omega_0 t$ に置きかえられます。2つの項をまとめると、$a(t) sin omega_0 t$ になります。

    $gamma t$ が1よりずっと小さいころは、$upright(e)^(-gamma t \/ 2) approx 1 - gamma t \/ 2$ なので
    $ a(t) approx f_0 / (gamma omega_0) dot (gamma t) / 2 = f_0 / (2 omega_0) t $
    です。$gamma$ が消えて、抵抗がないときの共鳴とまったく同じ育ち方です。まだ小さく揺れているうちは、速さに比例する抵抗力も小さいからです。
    #kotae[$omega_1 approx omega_0$ から、2つの項がまとまる。\ はじめは $a(t) approx [f_0 \/ (2 omega_0)] t$ で、抵抗がないときと同じ。]

    #strong[(3)]　時間がたつと $upright(e)^(-gamma t \/ 2) -> 0$ なので、$a$ は $f_0 \/ (gamma omega_0)$ に落ち着きます。その 90% になるのは
    $ 1 - upright(e)^(-gamma t \/ 2) = 0.9 quad "より" quad upright(e)^(-gamma t \/ 2) = 1 / 10, quad t = (2 ln 10) / gamma $
    のときです。1往復の時間は $2 pi \/ omega_0$ なので、往復の回数は
    $ n = t / (2 pi \/ omega_0) = (2 ln 10) / gamma dot omega_0 / (2 pi) = (ln 10) / pi Q approx 0.73 Q $
    です。$Q = 200$ なら、$200 times 2.303 \/ 3.142 approx 147$ 回です。
    #kotae[$(ln 10 \/ pi) Q approx 0.73 Q$ 回。$Q = 200$ なら約 147 回。]

    #strong[(4)]　$n$ 往復したときの時刻は $t = 2 pi n \/ omega_0$ なので、$gamma t \/ 2 = pi n \/ Q$ です。最後の振れ幅は、$1 \/ gamma = Q \/ omega_0$ から $f_0 \/ (gamma omega_0) = Q f_0 \/ omega_0^2$ です。したがって
    $ a / (f_0 \/ omega_0^2) = Q (1 - upright(e)^(-pi n \/ Q)) $
    です。はじめは、どちらの $Q$ でも1往復ごとに $pi$ ずつ増える直線に沿って育ち、最後は $Q$ に落ち着きます。90% になるのは、$Q = 100$ なら約 73 回、$Q = 200$ なら約 147 回です（図1）。

    2本のグラフは、はじめは重なっています。押す力が同じなら、はじめに振れ幅が育つ速さは $Q$ によりません。違うのは、いつまで育ち続けるかです。$Q$ が小さい装置は、早く抵抗に追いつかれて落ち着きます。$Q$ が大きい装置は、同じ調子で長く育ち続けるので、最後の振れ幅が大きくなります。
    #kotae[図1。正しくない。はじめに育つ速さは $Q$ によらない。\ $Q$ を2倍にすると、2倍の回数だけ育ち続けて、最後の振れ幅が2倍になる。]
  ]
  #zu([1], fig-grow, [振れ幅の育ち方。$Q = 100$（橙の破線）と $Q = 200$（青）は、はじめ同じ直線（灰色の点線。抵抗がないとき）に沿って育つ。丸は、最後の振れ幅の 90% になったところ。])
  #verify(
    unit: [$f_0$ は m/s² なので、$f_0 \/ (gamma omega_0)$ は（m/s²）÷（1/s²）で m、$[f_0 \/ (2 omega_0)] t$ も（m/s²）÷（1/s）× s で m です。],
    limit: [$gamma -> 0$ とすると、(2) で見たように、どの時刻でも $a(t) -> [f_0 \/ (2 omega_0)] t$ で、抵抗がないときの共鳴に戻ります。$t -> infinity$ では、強制振動の振幅 $f_0 \/ (gamma omega_0)$ に落ち着きます。],
    number: [押すのをやめたあとの減り方と比べます。やめたあとの振れ幅は $upright(e)^(-gamma t \/ 2)$ で減るので、$1 \/ 10$ になるまでの回数は、やはり $(ln 10 \/ pi) Q$ です。$Q = 200$ なら、育つのにも消えるのにも約 147 回かかります。],
  )
  #pitfall[
    - 強制振動 $[f_0 \/ (gamma omega_0)] sin omega_0 t$ が $x(0) = 0$ を満たすので、これだけで答えとしてしまう誤りです。初期条件は2つあります。この式では $x'(0) = f_0 \/ gamma$ で、0ではありません。止まっていた物体が、押し始めた瞬間から最後の振れ幅で動くことになるので、気づけます。
    - (3) で、エネルギーの減り方 $upright(e)^(-gamma t)$ を振れ幅に使う誤りです。回数は半分の約 73 回と出ます。(2) の式に $gamma t = ln 10$ を入れると $1 - 1 \/ sqrt(10) approx 0.68$ で、振れ幅はまだ 68% です。エネルギーは振れ幅の2乗に比例するので、減り方が2倍速くなります。
  ]
  #further[
    共鳴の幅は $gamma$、振れ幅が育つ時間の目安は $2 \/ gamma$ です。幅の狭い、つまり選り好みの強い装置ほど、応えるのに時間がかかり、幅と時間の積は、$gamma$ によらずいつも2です。この関係は、第10巻第10節「時間と振動数」で、振動一般の性質として扱います。
  ]
]
