#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：図5.1 は極板の縮みから電場の倍率を読み、第2節の例題は点電荷のポテンシャルの値。ここは場の変換の式を使わず、4元ポテンシャルを変換してから微分して場を出し、ポテンシャルの γ² 倍が電場では打ち消されるわけを問う。

// 図1：S′ で止まった平行板コンデンサー。(a) 極板が運動の向きに平行、(b) 垂直。電場（橙）は正の極板から負の極板へ
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a)
  rect((0, 0), (3.4, 0.12), fill: c.blue-l, stroke: 0.8pt + c.blue)
  rect((0, 1.7), (3.4, 1.82), fill: c.red-l, stroke: 0.8pt + c.red)
  for k in range(5) {
    content((0.3 + 0.7 * k, 2.02), lab(size: 8.5pt, fill: c.red)[$+$])
    content((0.3 + 0.7 * k, -0.2), lab(size: 8.5pt, fill: c.blue)[$-$])
  }
  for k in range(3) { arr((0.65 + 1.05 * k, 1.6), (0.65 + 1.05 * k, 0.25), color: c.orange, w: 1.1pt) }
  content((1.2, 0.95), lab(size: 8.5pt, fill: c.orange)[$bold(E)'$])
  line((-0.9, 0.12), (-0.25, 0.12), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
  line((-0.9, 0.12), (-0.9, 1.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((-0.22, 0.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$x'$])
  content((-0.9, 1.04), anchor: "south", lab(size: 8pt, fill: c.sub)[$z'$])
  arr((3.65, 0.95), (4.55, 0.95), color: c.purple, w: 1.3pt)
  content((4.1, 1.05), anchor: "south", lab(size: 8.5pt, fill: c.purple)[$bold(V)$])
  content((1.7, -0.5), anchor: "north", lab(size: 8pt)[(a) $phi' = E_0 z'$])
  // (b)
  let ox = 7.4
  rect((ox, -0.05), (ox + 0.12, 1.95), fill: c.blue-l, stroke: 0.8pt + c.blue)
  rect((ox + 1.7, -0.05), (ox + 1.82, 1.95), fill: c.red-l, stroke: 0.8pt + c.red)
  for k in range(4) {
    content((ox + 2.02, 0.2 + 0.5 * k), lab(size: 8.5pt, fill: c.red)[$+$])
    content((ox - 0.2, 0.2 + 0.5 * k), lab(size: 8.5pt, fill: c.blue)[$-$])
  }
  for k in range(3) { arr((ox + 1.6, 0.3 + 0.65 * k), (ox + 0.25, 0.3 + 0.65 * k), color: c.orange, w: 1.1pt) }
  content((ox + 0.92, 1.28), lab(size: 8.5pt, fill: c.orange)[$bold(E)'$])
  line((ox - 1.5, 0.12), (ox - 0.75, 0.12), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
  line((ox - 1.5, 0.12), (ox - 1.5, 1.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((ox - 0.72, 0.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$x'$])
  content((ox - 1.5, 1.04), anchor: "south", lab(size: 8pt, fill: c.sub)[$z'$])
  arr((ox + 2.35, 0.95), (ox + 3.25, 0.95), color: c.purple, w: 1.3pt)
  content((ox + 2.8, 1.05), anchor: "south", lab(size: 8.5pt, fill: c.purple)[$bold(V)$])
  content((ox + 0.9, -0.5), anchor: "north", lab(size: 8pt)[(b) $phi' = E_0 x'$])
})

#problem([3], level: "kihon", title: [走るコンデンサー：ポテンシャルと電場の倍率], fuda: "31-2, 31-5", time: [20分], types: ([説明],))[
  広い平行板コンデンサーが、慣性系 S′ で止まっています。S′ は、S に対して $x$ の向きに速さ $V = beta c$ で動いています。極板のあいだに一様な電場（大きさ $E_0$）があり、S′ では $bold(A)' = bold(0)$ です。極板の向きは、図1の2通りを考えます。
  #zu([1], fig-k03, [S′ で止まったコンデンサー。(a) 極板が運動の向きに平行。(b) 極板が運動の向きに垂直。])
  S での4元ポテンシャルは、S′ での成分から
  $ phi = gamma (phi' + V A'_x), quad A_x = gamma (A'_x + V / c^2 phi'), quad A_y = A'_y, quad A_z = A'_z $
  と求められます。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　(a) では $phi' = E_0 z'$ です。S でのポテンシャルを S の座標で書き、それを微分して、極板のあいだの $bold(E)$ と $bold(B)$ を求めなさい。],
    [(2)　(1) の電場と磁場を、ポテンシャルを使わずに、S で見た極板の電荷と電流から求めて比べなさい。ただし、面電荷密度 $plus.minus sigma$ の極板のあいだの電場は $sigma \/ epsilon_0$、面を流れる電流（流れに垂直な長さあたり $K$）が1枚の面の両側につくる磁場は $mu_0 K \/ 2$ です。また、$E_0 = 1.0 times 10^4$~V/m、$beta = 0.60$、$c = 3.0 times 10^8$~m/s のときの値を求めなさい。],
    [(3)　(b) では $phi' = E_0 x'$ です。S での $-partial phi \/ partial x$ を求め、$beta = 0.60$ では $E_0$ の何倍の大きさかを答えなさい。また、$bold(E)$ と $bold(B)$ を求め、電場がその倍率にならないわけを説明しなさい。],
  )
]
