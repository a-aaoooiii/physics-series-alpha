#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「原子1個ぶんのすき間」・確認問題2.2(2) は、壁の高さと厚さを与えて透過率を計算する。ここは厚さを変えた電流の測定から、グラフの傾きで壁の高さを逆に求め、見分けられる高さの差と、電流が先端の原子1個に集まるわけまで進む。

// 図1：針の先と表面。原子は半径 0.3 cm の円。針のいちばん先の原子 A と、0.20 nm 奥の原子 B。すき間 a は、表面の原子の上の端から A の下の端まで。
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.32
  let top = 0.0
  // 表面の原子
  for i in range(-4, 5) { circle((i * 0.66, top - R), radius: R, fill: c.gray-l, stroke: 0.8pt + c.sub) }
  for i in range(-4, 4) { circle((i * 0.66 + 0.33, top - R - 0.56), radius: R, fill: c.gray-l, stroke: 0.8pt + c.sub) }
  content((3.2, -0.6), anchor: "west", lab(size: 8pt)[金属の表面])
  // 針の先
  let g = 1.15
  let d = 0.52
  for (x, y) in ((-1.0, g + 2 * d + 0.03), (-0.33, g + 2 * d), (0.33, g + 2 * d), (1.0, g + 2 * d + 0.03), (-0.66, g + d), (0.66, g + d)) {
    circle((x, y + R), radius: R, fill: c.blue-l, stroke: 0.8pt + c.blue)
  }
  circle((0, g + R), radius: R, fill: c.orange-l, stroke: 1.0pt + c.orange)
  content((0, g + R), lab(size: 8pt)[A])
  content((0.66, g + d + R), lab(size: 8pt)[B])
  content((1.5, g + 2 * d + 0.4), anchor: "west", lab(size: 8pt)[針の先])
  // すき間 a
  line((0, g), (-2.0, g), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arr((-1.8, 0.55), (-1.8, g), color: c.ink, w: 0.7pt, s: 0.4)
  arr((-1.8, 0.55), (-1.8, 0.0), color: c.ink, w: 0.7pt, s: 0.4)
  content((-1.9, 0.57), anchor: "east", lab(size: 8pt)[すき間 $a$])
  // A と B の差
  line((0.66, g + d), (2.2, g + d), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, g), (2.2, g), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((2.05, g), (2.05, g + d), stroke: 0.7pt + c.ink)
  content((2.15, g + d / 2), anchor: "west", lab(size: 8pt)[0.20 nm])
})

#problem([2], level: "kihon", title: [すき間を変えて、壁の高さを測る], fuda: "39-2", time: [15分], types: ([見積もり], [作図]))[
  金属の表面のすぐ近くに、金属の針を近づけます（図1）。針と表面のあいだに小さな電圧をかけると、すき間が真空なのに、トンネル効果でわずかな電流が流れます。すき間の幅 $a$ を 0.50 nm、0.60 nm、0.70 nm と変えて測ると、電流 $I$ は順に 10 nA、1.0 nA、0.10 nA になったとします。
  #zu([1], fig-k02, [針の先と金属の表面。原子 B は、いちばん先の原子 A より 0.20 nm だけ表面から遠い。])

  すき間を、電子にとっての高さ $V_0$、厚さ $a$ の四角い壁とみなします（電圧は小さいので、壁の傾きは無視します）。電子のエネルギーを $E$（$< V_0$）とすると、厚い壁の透過率は
  $ T approx (16 E (V_0 - E)) / V_0^2 ee^(-2 kappa a), quad kappa = sqrt(2 m (V_0 - E)) / ℏ $
  で、電流は $T$ に比例するとします。$ℏ^2 \/ (2 m) = 0.0381 space "eV·nm"^2$（$m$ は電子の質量）、$ln 10 = 2.30$、$ln 1.1 = 0.095$ を使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　電流を nA で測った数の自然対数 $ln I$ を、$a$ に対してグラフに描きなさい。グラフが直線になる理由を答え、傾きから $kappa$ と $V_0 - E$ を求めなさい。],
    [(2)　電流の 10% のちがいを見分けられるとします。表面の高さのちがいを、どれだけ小さいものまで見分けられますか。],
    [(3)　原子 B を通る電流は、原子 A を通る電流のおよそ何倍ですか（ちがうのは壁の厚さだけとします）。先の丸い針でも、表面の原子を1個ずつ見分けられるのはなぜですか。],
  )
]
