#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の到達テスト3は、半分だけ誘電体で満たしたコンデンサーの静電場。確認問題8.1(2) は分極電流の割合だけ。ここは充電中の磁場を場所ごとに求め、芯があると磁場の分布がどう変わるかを描く。

// 図1：軸を含む平面で切った断面。上下の極板（灰、半径 a）、芯（緑、半径 a/2）、軸にそった導線と電流 I
#let fig-core = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, h) = (2.4, 0.95)
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  rect((-a / 2, 0), (a / 2, h), fill: c.green-l, stroke: (paint: c.green, thickness: 0.8pt))
  rect((-a, h), (a, h + 0.12), fill: c.sub, stroke: none)
  rect((-a, -0.12), (a, 0), fill: c.sub, stroke: none)
  line((0, h + 0.12), (0, h + 0.95), stroke: (paint: c.ink, thickness: 1pt))
  line((0, -0.12), (0, -0.75), stroke: (paint: c.ink, thickness: 1pt))
  arr((0.18, h + 0.85), (0.18, h + 0.3), color: c.orange, w: 1.1pt, s: 0.5)
  content((0.28, h + 0.6), anchor: "west", lab(fill: c.orange)[$I$])
  arr((0.18, -0.2), (0.18, -0.72), color: c.orange, w: 1.1pt, s: 0.5)
  content((0.28, -0.48), anchor: "west", lab(fill: c.orange)[$I$])
  line((0, 0), (0, h), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for x in (-2.1, -1.55, -0.85, -0.35, 0.35, 0.85, 1.55, 2.1) {
    arr((x, h - 0.08), (x, 0.08), color: c.blue, w: 0.8pt, s: 0.4)
  }
  content((-a - 0.12, h / 2), anchor: "east", lab(fill: c.blue)[$bold(E)$])
  content((-1.45, h + 0.2), anchor: "south", lab(size: 8pt)[極板])
  // 半径
  line((0, -0.95), (a, -0.95), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((a / 2 + 0.3, -1.0), anchor: "north", lab[$a$])
  line((a, -0.16), (a, -1.05), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-a / 2, -0.35), (0, -0.35), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((-a / 4, -0.4), anchor: "north", lab[$a \/ 2$])
  line((-a / 2, -0.16), (-a / 2, -0.45), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((a + 0.15, h / 2), anchor: "west", lab(size: 8pt, fill: c.green)[芯（中央、比誘電率5）])
})

#problem([9], level: "hyojun", title: [誘電体の芯を入れて充電する：磁場はどこで強まるか], fuda: "22-3, 22-4, 22-8, 21-2", time: [35分], types: ([作図], [説明]))[
  半径 $a$ の円い極板2枚を、$a$ よりずっと小さい間隔で平行に向かい合わせます。そのあいだに、同じ軸の、半径 $a \/ 2$、比誘電率 $epsilon_upright(r) = 5$ の誘電体の円柱（芯と呼びます）を入れます。芯は両方の極板に接していて、残りは真空です（図1）。軸にそった導線で、一定の電流 $I$ を流して充電します。

  芯は電気を通さず、磁化もしません。端の効果は無視し、電場は極板のあいだで極板に垂直とします。軸からの距離を $s$ とします。極板のあいだの $bold(H)$ は、軸を囲む円の向きで、大きさは $s$ だけで決まるとしてかまいません。

  #zu([1], fig-core, [軸を含む平面で切った断面。芯（緑）は、極板のあいだの中央にある。上の極板に正の電荷がたまっていく。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　芯の中と真空の部分とで、電場の大きさ $E$ が等しい理由を説明しなさい。また、$upright(d) E \/ upright(d) t$ を $I$、$a$、$epsilon_0$ で表しなさい。],
    [(2)　芯の中（$s <= a \/ 2$）と、芯の外の真空の部分（$a \/ 2 <= s <= a$）の $H$ を求めなさい。芯を入れないときの $H$ も求めなさい。],
    [(3)　芯があるときとないときの $H$ を、$I \/ (2 pi a)$ を単位にして、横軸 $s \/ a$ の1枚のグラフに描きなさい。芯の側面 $s = a \/ 2$ では、芯があるときの $H$ は、ないときの何倍ですか。],
    [(4)　芯を流れる分極電流の合計を求め、芯の端の面の分極電荷が増える割合と等しいことを確かめなさい。また、極板の縁 $s = a$ では、芯があってもなくても $H$ が同じになる理由と、芯の側面では $H$ が大きくなる理由を説明しなさい。],
  )
]
