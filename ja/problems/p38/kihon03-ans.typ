#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：P/P₀ = (1 + 2cos δ)²（緑）と 4cos²δ（橙の破線）。うすい橙の帯は、閉じると明るくなる範囲 104.5° < δ < 255.5°
#let fig-k03a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.022
  let sy = 0.35
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((104.48 * sx, 0), (255.52 * sx, 4.6 * sy), fill: c.orange-l, stroke: none)
  line((0, 0), (378 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 9.9 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((380 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$delta$])
  content((0, 10 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[確率密度（$P_0$ の何倍か）])
  for v in (0, 90, 120, 180, 270, 360) {
    line((v * sx, 0), (v * sx, -0.07), stroke: st)
    content((v * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#v degree$])
  }
  for v in (1, 4, 9) {
    line((0, v * sy), (-0.07, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
    line((0, v * sy), (360 * sx, v * sy), stroke: (paint: c.line, thickness: 0.4pt, dash: "dotted"))
  }
  curve(d => (d * sx, calc.pow(1 + 2 * calc.cos(d * 1deg), 2) * sy), 0, 360, n: 180, stroke: 1.4pt + c.green)
  curve(d => (d * sx, 4 * calc.pow(calc.cos(d * 1deg), 2) * sy), 0, 360, n: 180, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  content((38 * sx, 7.6 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[3つとも開ける])
  content((180 * sx, 4.75 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[真ん中を閉じる])
})

// 図2：δ = 180° と 120° での矢印の足し算。上の段は3つとも開けたとき、下の段は真ん中を閉じたとき。1つの矢印の長さは c（1.15 cm）
#let fig-k03b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 1.15
  let a(p, q, col, w: 1.2pt) = arr(p, q, color: col, w: w, s: 0.55)
  // δ = 180°
  content((1.0, 1.75), lab(size: 8.5pt)[$delta = 180 degree$])
  a((0, 1.2), (u, 1.2), c.blue)
  a((u, 1.0), (0, 1.0), c.blue)
  a((0, 0.8), (u, 0.8), c.blue)
  a((0, 0.45), (u, 0.45), c.green, w: 2pt)
  content((u + 0.15, 1.2), anchor: "west", lab(size: 8pt, fill: c.blue)[$psi_1$])
  content((-0.15, 1.0), anchor: "east", lab(size: 8pt, fill: c.blue)[$psi_2$])
  content((u + 0.15, 0.8), anchor: "west", lab(size: 8pt, fill: c.blue)[$psi_3$])
  content((u + 0.15, 0.42), anchor: "west", lab(size: 8pt, fill: c.green)[和（長さ $c$）])
  a((0, -0.65), (u, -0.65), c.blue)
  a((u, -0.65), (2 * u, -0.65), c.blue)
  a((0, -1.0), (2 * u, -1.0), c.orange, w: 2pt)
  content((u / 2, -0.58), anchor: "south", lab(size: 8pt, fill: c.blue)[$psi_1$])
  content((1.5 * u, -0.58), anchor: "south", lab(size: 8pt, fill: c.blue)[$psi_3$])
  content((2 * u + 0.12, -1.0), anchor: "west", lab(size: 8pt, fill: c.orange)[和（長さ $2 c$）])
  // δ = 120°
  let ox = 6.6
  content((ox + 0.6, 1.75), lab(size: 8.5pt)[$delta = 120 degree$])
  let q1 = (ox + u, 0.35)
  let q2 = (ox + u / 2, 0.35 + u * 0.866)
  a((ox, 0.35), q1, c.blue)
  a(q1, q2, c.blue)
  a(q2, (ox, 0.35), c.blue)
  content((ox + u / 2, 0.27), anchor: "north", lab(size: 8pt, fill: c.blue)[$psi_1$])
  content((ox + 0.95, 0.95), anchor: "west", lab(size: 8pt, fill: c.blue)[$psi_2$])
  content((ox + 0.2, 0.95), anchor: "east", lab(size: 8pt, fill: c.blue)[$psi_3$])
  content((ox + u + 0.75, 0.6), anchor: "west", lab(size: 8pt, fill: c.green)[和は0])
  let r0 = (ox, -0.3)
  let r1 = (ox + u, -0.3)
  let r2 = (ox + u / 2, -0.3 - u * 0.866)
  a(r0, r1, c.blue)
  a(r1, r2, c.blue)
  a(r0, r2, c.orange, w: 2pt)
  content((ox + u + 0.1, -0.3), anchor: "west", lab(size: 8pt, fill: c.blue)[$psi_1$])
  content((ox + 0.95, -0.85), anchor: "west", lab(size: 8pt, fill: c.blue)[$psi_3$])
  content((ox + u + 0.75, -0.85), anchor: "west", lab(size: 8pt, fill: c.orange)[和（長さ $c$）])
  content((-1.0, 0.8), anchor: "east", lab(size: 8pt)[3つとも開ける])
  content((-1.0, -0.8), anchor: "east", lab(size: 8pt)[真ん中を閉じる])
  line((-3.4, -0.02), (10.2, -0.02), stroke: 0.4pt + c.line)
})

#solution([3], level: "kihon", title: [スリットを1つ閉じると、明るくなる場所], aim: [足し算になるのは確率ではなく振幅であることを、確率の足し算ではけっして起こらない「閉じると明るくなる」場面で確かめること。], fuda: "38-2", back: [第2節の、2つのスリットの $abs(psi_1 + psi_2)^2$])[
  #plan[開いているスリットからの波（複素数）を先に足し、そのあとで絶対値の2乗をとります。真ん中の波の位相 $ee^(ii delta)$ を外へくくり出すと、両どなりの波が $ee^(-ii delta)$ と $ee^(ii delta)$ になり、和が $cos$ で書けます。]
  #solve[
    #strong[(1)]　3つの波の和から、$ee^(ii delta)$ をくくり出します。オイラーの公式から $ee^(-ii delta) + ee^(ii delta) = 2 cos delta$ なので
    $ psi_1 + psi_2 + psi_3 = c ee^(ii delta) (ee^(-ii delta) + 1 + ee^(ii delta)) = c ee^(ii delta) (1 + 2 cos delta) $
    です。$abs(ee^(ii delta)) = 1$ なので、絶対値の2乗は $c^2 (1 + 2 cos delta)^2 = P_0 (1 + 2 cos delta)^2$ です。

    $cos delta$ は、4つの場所で順に $1$、$0$、$-1 \/ 2$、$-1$ です。$1 + 2 cos delta$ は $3$、$1$、$0$、$-1$ なので、2乗して 9、1、0、1 倍です。
    #kotae[$abs(psi_1 + psi_2 + psi_3)^2 = P_0 (1 + 2 cos delta)^2$。$P_0$ の、順に 9、1、0、1 倍。]

    #strong[(2)]　真ん中を閉じると、残るのは $psi_1$ と $psi_3$ です。同じように $ee^(ii delta)$ をくくり出すと
    $ psi_1 + psi_3 = c ee^(ii delta) (ee^(-ii delta) + ee^(ii delta)) = 2 c ee^(ii delta) cos delta $
    なので、確率密度は $4 P_0 cos^2 delta$ です。4つの場所では、順に 4、0、1、4 倍です。

    #zu([1], fig-k03a, [3つとも開けたとき（緑の実線）と、真ん中を閉じたとき（橙の破線）の確率密度。うすい橙の範囲では、閉じたほうが明るい。])
    #kotae[$4 P_0 cos^2 delta$。順に 4、0、1、4 倍。グラフは図1。]

    #strong[(3)]　確率が足し算になるなら、3つ開けると、どこでも $3 P_0$ です。真ん中を閉じると、どこでも $2 P_0$ に減ります。閉じたのに増える場所は、1つもないはずです。

    ところが、足し算になるのは振幅のほうです。$delta = 180 degree$ では、$psi_2 = -c$ で、両どなりの $psi_1 = psi_3 = c$ と逆の向きです。3つを足すと、$psi_2$ が1つ分を打ち消して、和の長さは $c$ です（図2の左上）。真ん中を閉じると、打ち消す相手がいなくなり、$psi_1$ と $psi_3$ が同じ向きにそろって、長さは $2 c$ になります（左下）。確率密度は長さの2乗なので、$P_0$ から $4 P_0$ へ、4倍に増えます。

    #zu([2], fig-k03b, [矢印の足し算。左は $delta = 180 degree$、右は $delta = 120 degree$。どちらも、真ん中を閉じたほうが、和の矢印が長い。右上は3つの矢印が三角形に閉じて、和が0になる。])
    #kotae[確率の足し算なら $3 P_0$ から $2 P_0$ へ減るはず。実際は、逆向きだった $psi_2$ の打ち消しがなくなり、和の長さが $c$ から $2 c$ になるので、$P_0$ から $4 P_0$ に増える。]

    #strong[(4)]　閉じたあとのほうが大きい条件は $4 cos^2 delta > (1 + 2 cos delta)^2$ です。右辺を展開すると $1 + 4 cos delta + 4 cos^2 delta$ なので、両辺から $4 cos^2 delta$ を引いて
    $ 0 > 1 + 4 cos delta, quad "つまり" quad cos delta < -1 / 4 $
    です。これは $delta$ がおよそ $104 degree$ から $256 degree$ の範囲で、$120 degree$ と $180 degree$ を含みます。

    $delta$ が1周するあいだ、$cos delta$ の平均は0、$cos^2 delta$ の平均は $1 \/ 2$ です。閉じる前の平均は $P_0 (1 + 0 + 4 times 1 \/ 2) = 3 P_0$、閉じたあとは $P_0 times 4 times 1 \/ 2 = 2 P_0$ です。平均すると、開いたスリットの数に比例しています。スリットを閉じると、スクリーンに届く電子の総数は減ります。干渉が変えるのは、その電子がどこに多く来るかという、分け方です。
    #kotae[$cos delta < -1 \/ 4$ の場所。平均は、閉じる前が $3 P_0$、閉じたあとが $2 P_0$ で、開いたスリットの数に比例し、合っている。]
  ]
  #verify(
    limit: [$delta = 0$ では、どの波も同じ向きです。開いたスリットが $N$ 個なら、和の長さは $N c$、確率密度は $N^2 P_0$ で、答えの $9 P_0$ と $4 P_0$ に合います。],
    number: [$delta = 120 degree$ では、長さの等しい3つの矢印が $120 degree$ ずつ向きを変え、正三角形に閉じます。和は0です。1つを取りのぞくと、残りの和は、それと逆向きで同じ長さなので、$P_0$ になります。],
  )
  #pitfall[
    #slip([真ん中を閉じたときの確率密度を $4 P_0 cos^2 (delta \/ 2)$ とする], [$delta$ は、となりどうしの位相の差です。残った2つは、間隔が2倍なので、位相の差も2倍の $2 delta$ です。], [$delta = 180 degree$ で0になってしまいます。$psi_1 = psi_3 = c$ と並べて書いてみると、2つが強め合うことがわかります。])
    #slip([明るくなる場所があるので、閉じると、届く電子が増えるとする], [増える場所の分より、減る場所の分のほうが大きいからです。], [$delta = 0$ の場所では $9 P_0$ から $4 P_0$ に減ります。1周の平均は $3 P_0$ から $2 P_0$ に減っています。])
  ]
  #further[真ん中ではなく端のスリットを閉じると、残る2つの位相の差は $delta$ で、確率密度は $4 P_0 cos^2 (delta \/ 2)$ です。今度は $delta = 180 degree$ で、$P_0$ から0に減ります。どれを閉じるかで、明るくなる場所が変わります。平均は、やはり $2 P_0$ です。]
]
