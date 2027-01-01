#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.1 は、空気から水へ入る1つの境目の角と大きさだけ。ここは境目が2つで、板を抜けた電場がもとにもどる理由を2通りで説明し、比誘電率を大きくしても、板の中に接線成分が残ることを導体の板と比べる。

// 図1：広い板と、左側の電場。成分は 4:3（矢印の長さも 4:3）
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 1.35
  rect((0, -H), (0.9, H), fill: c.green.lighten(82%), stroke: none)
  for x in (0, 0.9) { line((x, -H), (x, H), stroke: (paint: c.green, thickness: 0.9pt)) }
  content((0.45, H + 0.06), anchor: "south", lab(fill: c.green)[誘電体の板])
  let (ax, ay) = (-3.1, -0.75)
  line((ax, ay), (ax + 2.0, ay), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  line((ax + 2.0, ay), (ax + 2.0, ay + 1.5), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  arr((ax, ay), (ax + 2.0, ay + 1.5), color: c.blue, w: 1.4pt)
  content((ax + 0.85, ay + 0.7), anchor: "south-east", lab(fill: c.blue)[$E_0$])
  content((ax + 1.0, ay - 0.1), anchor: "north", lab(size: 8pt)[法線成分 $(4 \/ 5) E_0$])
  content((ax + 1.95, ay + 1.6), anchor: "south-east", lab(size: 8pt)[接線成分 $(3 \/ 5) E_0$])
  content((-1.9, H + 0.06), anchor: "south", lab[真空（手前）])
  content((3.0, H + 0.06), anchor: "south", lab[真空（向こう側）])
  content((3.0, 0), anchor: "center", lab(size: 11pt, fill: c.blue)[？])
})

#problem([4], level: "kihon", title: [板を斜めに通り抜ける電場], fuda: "22-3, 22-4", time: [20分], types: ([作図], [説明]))[
  真空の中の一様な電場の中に、比誘電率 $epsilon_upright(r) = 4$ の、広くて平らな誘電体の板を置きました。板の手前（左側）の電場は、大きさが $E_0$ で、板に垂直な成分（法線成分）が $(4 \/ 5) E_0$、板にそう成分（接線成分）が $(3 \/ 5) E_0$ です（図1）。誘電体は線形で等方、板の表面に自由な電荷はなく、板の端の効果は無視します。

  #zu([1], fig-k04, [広い誘電体の板と、手前の電場。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　板の中の電場の、法線成分・接線成分・大きさを求めなさい。電場が法線となす角の正接（$tan$）は、手前と板の中で、それぞれいくらですか。],
    [(2)　板の2つの面の分極電荷の面密度を求めなさい。また、板を通り抜けて向こう側へ出た電場が、手前と同じ大きさと向きにもどることを、境界条件を使う方法と、2つの面の分極電荷がつくる電場を考える方法の2通りで説明しなさい。手前・板の中・向こう側の流線を、1つの図に描きなさい。],
    [(3)　比誘電率 $epsilon_upright(r)$ をとても大きくすると、板の中の電場は何に近づきますか。同じ電場の中に、大きさの限られた導体の板を置くと、中の電場は0になります。この違いがどこから来るかを説明しなさい。],
  )
]
