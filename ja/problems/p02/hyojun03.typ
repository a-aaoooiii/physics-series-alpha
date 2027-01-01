#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題4.1(3) は tan x を3次まで展開する計算だけで、小角近似では tan θ ≈ θ で足りる。ここは1次の項どうしが打ち消し合い、3次の項が主役になる場面で、ひもの余りと高さの関係を求める。

// 図1：1か所で引き上げたひも（角は大きくかいてある）
#let fig-rope = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.7
  let th = 38deg
  let P(a) = (R * calc.sin(a), R * calc.cos(a))
  let top = R / calc.cos(th)
  let arcpts = range(61).map(i => P(-72deg + 144deg * i / 60))
  line((0, 0), ..arcpts, close: true, fill: c.gray-l, stroke: none)
  line(..arcpts, stroke: (paint: c.sub, thickness: 0.8pt))
  // 半径と中心
  let dt = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  line((0, 0), P(th), stroke: dt)
  line((0, 0), P(-th), stroke: dt)
  line((0, 0), (0, top), stroke: dt)
  circle((0, 0), radius: 0.045, fill: c.sub, stroke: none)
  content((0, -0.1), anchor: "north", lab(size: 8pt)[地球の中心 O])
  content((1.05, 1.0), anchor: "north-west", lab[$R$])
  // 角 θ
  line(..range(21).map(i => (0.75 * calc.sin(th * i / 20), 0.75 * calc.cos(th * i / 20))), stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.33, 0.92), anchor: "south", lab[$theta$])
  // ひも
  let off(a) = ((R + 0.035) * calc.sin(a), (R + 0.035) * calc.cos(a))
  let rp = (paint: c.orange, thickness: 1.6pt)
  line(..range(21).map(i => off(-72deg + (72deg - th) * i / 20)), (0, top + 0.03), ..range(21).map(i => off(th + (72deg - th) * i / 20)), stroke: rp)
  content((-1.62, 2.62), anchor: "south-east", lab(fill: c.orange)[ひも])
  circle((0, top + 0.03), radius: 0.055, fill: c.red, stroke: none)
  content((0, top + 0.13), anchor: "south", lab[頂点 P])
  circle(P(th), radius: 0.05, fill: c.ink, stroke: none)
  content((P(th).at(0) + 0.1, P(th).at(1) + 0.06), anchor: "south-west", lab[A（地面を離れる点）])
  // 高さ h
  line((-0.14, R + 0.02), (-0.14, top - 0.12), stroke: (paint: c.red, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((-0.2, R + 0.31), anchor: "east", lab(fill: c.red)[$h$])
})

#problem([3], level: "hyojun", title: [地球に巻いたひもを、1か所で引き上げる], fuda: "2-4, 2-8", time: [30分], types: ([見積もり],))[
  地球を、半径 $R = 6.4 times 10^6$~m の球とみなします。赤道に沿って、地面にぴったり巻いたひもがあります。これを、長さが $delta = 1$~m だけ長いひもに取りかえます。ひもはのび縮みせず、重さは無視できるとします。

  #zu([1], fig-rope, [ひもの1か所をつまんで引き上げたところ（角 $theta$ は、大きくかいてある）。ひもは点 A までは地面に沿い、A から頂点 P までは、地面に接するまっすぐな線になる。反対側も同じ形。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ひもを、どこでも地面から同じ高さに浮かせます。その高さを求めなさい。地球の半径が2倍だったら、高さは変わりますか。],
    [(2)　こんどは、ひもの1か所をつまみ、ひもがぴんと張るまで真上に引き上げます（図1）。ひもが地面を離れる点 A と頂点 P が、地球の中心 O でつくる角を $theta$（弧度法）とします。$2 R (tan theta - theta) = delta$ となることを示し、頂点の高さ $h$ を $R$ と $theta$ で表しなさい。],
    [(3)　(2) の式に小角近似 $tan theta approx theta$ を使うと、どうなりますか。そこで、3次までの展開 $tan theta approx theta + theta^3 \/ 3$（使ってよい）を使って、$h$ と $theta$ を求めなさい。また、点 A は、頂点の真下から地面に沿って何 km 離れていますか（$243^3 approx 1.43 times 10^7$ を使ってよい）。],
    [(4)　$delta$ を8倍にすると、$h$ は何倍になりますか。$delta = 1$~mm なら、$h$ は何 m ですか。(1) の高さは $delta$ に比例したのに、$h$ が $delta$ に比例しない理由を、どの次数の項が残ったかに注目して説明しなさい。],
  )
]
