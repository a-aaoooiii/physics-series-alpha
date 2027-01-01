#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題11.3・11.4・到達テスト8(3) は、1回の瞬間の力や、加え続ける一定の力への応答を求める。図11.1 の2回の力は、ばねのない物体の速さの足し算。ここは、振動子を2回たたく時間の差で、振動を止めたり2倍にしたりし、止まる理由を運動量でも説明する。

// 図1：なめらかな床の上の、ばねにつながれた物体と、右向きの力積
#let fig-k11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-3.6, 0), (3.6, 0), stroke: (paint: c.ink, thickness: 1pt))
  line((-3.6, 0), (-3.6, 1.15), stroke: (paint: c.ink, thickness: 1pt))
  for i in range(0, 5) { line((-3.6, 0.1 + 0.23 * i), (-3.75, -0.02 + 0.23 * i), stroke: (paint: c.sub, thickness: 0.4pt)) }
  let n = 12
  let (xa, xb) = (-3.6, -0.55)
  let pts = ((xa, 0.45), (xa + 0.25, 0.45))
  for i in range(0, n) { pts.push((xa + 0.25 + (xb - xa - 0.5) * (i + 0.5) / n, 0.45 + if calc.even(i) { 0.16 } else { -0.16 })) }
  pts.push((xb - 0.25, 0.45))
  pts.push((xb, 0.45))
  line(..pts, stroke: (paint: c.sub, thickness: 0.9pt))
  rect((-0.55, 0), (0.55, 0.9), fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt), radius: 1.5pt)
  content((0, 0.45), lab(fill: c.blue)[$m$])
  content((-2.1, 0.75), anchor: "south", lab(size: 8.5pt, fill: c.sub)[ばね定数 $k$])
  arr((-1.35, 1.45), (-0.2, 1.45), color: c.red, w: 1.5pt)
  content((-0.1, 1.45), anchor: "west", lab(fill: c.red)[力積 $J$（右向き）])
  line((0, 0), (0, -0.22), stroke: (paint: c.sub, thickness: 0.6pt))
  arr((0, -0.16), (1.5, -0.16), color: c.sub, w: 0.7pt, s: 0.45)
  content((1.55, -0.16), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, -0.27), anchor: "north", lab(size: 8pt, fill: c.sub)[$x = 0$])
})

#problem([11], level: "kihon", title: [2回たたいて止める], fuda: "10-8, 10-11", time: [20分], types: ([説明],))[
  なめらかな水平な床の上で、質量 $m = 0.20$~kg の物体が、ばね定数 $k = 80$~N/m のばねにつながれて、止まっています（図1。ここでの $k$ は波数ではありません）。右向きを正とし、止まっている位置を $x = 0$ とします。摩擦と空気の抵抗は無視します。

  #zu([1], fig-k11, [ばねにつながれた物体に、右向きの力積 $J$ を瞬間的に加える。])

  この物体を、右向きの力積 $J = 0.040$~N·s で、瞬間的にたたきます。たたいているあいだに物体が動く距離は、無視できるとします。角振動数を $omega_0 = sqrt(k \/ m)$ とします。$pi = 3.14$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　時刻0に1回だけたたいたときの、$t > 0$ での変位 $x(t)$ を $J$、$m$、$omega_0$ で表しなさい。振れ幅は何 cm ですか。],
    [(2)　時刻0と、時刻 $T$（$T > 0$）に、同じ力積 $J$ で2回たたきます。$t > T$ での変位を、それぞれの力積への応答の和で書き、振れ幅が次の式になることを示しなさい。
      $ (2 J) / (m omega_0) lr(|cos (omega_0 T) / 2|) $
      次の式は使ってかまいません。
      $ sin alpha + sin beta = 2 sin (alpha + beta) / 2 cos (alpha - beta) / 2 $],
    [(3)　2回目のあと、物体がぴたりと止まるような、いちばん短い $T$ を求めなさい。また、振れ幅が、1回だけたたいたときの2倍になる、いちばん短い $T$ を求めなさい。],
    [(4)　(3) の $T$ で物体が止まる理由を、2回目にたたく直前の、物体の位置と運動量を使って説明しなさい。また、2回目の力積を、大きさは同じで左向きにするとき、物体を止めるには、いちばん短くて何 s 後にたたけばよいですか。],
  )
]
