#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.2(1) は、面電荷密度を輪に分けて積分し、半径 d の円の中の割合 0.293 を求める。ここは積分をせず、「q から見た立体角」で電荷を数える。円では計算できない正方形の部分を、立方体の対称性で求め、円の値は正方形をはさむ確かめに使う。

// 図1：接地した平面（z = 0）と、高さ d の電荷 q。q の真下を中心とする1辺 2d の正方形。斜めから見る（x は右手前、y は右、z は上）
#let k07-pr(p) = (p.at(1) * 1.35 - p.at(0) * 0.62, p.at(2) * 1.35 - p.at(0) * 0.42)
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P = k07-pr
  line(P((-1.5, -2.4, 0)), P((-1.5, 2.4, 0)), P((1.9, 2.4, 0)), P((1.9, -2.4, 0)), close: true, fill: luma(236), stroke: (paint: c.sub, thickness: 0.6pt))
  line(P((-1, -1, 0)), P((-1, 1, 0)), P((1, 1, 0)), P((1, -1, 0)), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt))
  line(P((0, 0, 0)), P((0, 0, 1)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  circle(P((0, 0, 0)), radius: 0.04, fill: c.sub, stroke: none)
  circle(P((0, 0, 1)), radius: 0.09, fill: c.red, stroke: none)
  content(P((0, 0, 1)), anchor: "south", padding: 0.14, lab[$q$])
  content(P((0, 0, 0.72)), anchor: "east", padding: 0.08, lab(size: 8pt)[$d$])
  content(P((1, 0, 0)), anchor: "north", padding: 0.06, lab(size: 8pt, fill: c.blue)[$2 d$])
  content(P((0.1, 1.06, 0)), anchor: "west", padding: 0.12, lab(size: 8pt, fill: c.blue)[$2 d$])
  content(P((1.55, 1.55, 0)), lab(size: 8pt)[導体の平面])
  line(P((0, -1.9, 0)), P((0, -1.9, 1.1)), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P((0, -1.9, 1.1)), anchor: "south", padding: 0.05, lab(size: 8pt, fill: c.sub)[$z$])
})

#problem([7], level: "kihon", title: [真下の正方形に集まる電荷], fuda: "18-5, 7-10", time: [15分], types: ([説明],))[
  $z <= 0$ の側をすべて占める、大地につないだ導体があります。表面は平面 $z = 0$ です。平面から距離 $d$ の点 $(0, 0, d)$ に、点電荷 $q$（$q > 0$）を置きます（図1）。$z >= 0$ の電場は、$q$ と、点 $(0, 0, -d)$ に置いた見かけの電荷 $-q$ の、2つの点電荷の電場の和です。このことは使ってかまいません。

  #zu([1], fig-k07, [平面から高さ $d$ の電荷 $q$ と、その真下を中心とする1辺 $2 d$ の正方形。])

  平面の一部分に現れる電荷を、$q$ から見たその部分の#strong[立体角] $Omega$ を使って数えます。立体角は、$q$ を中心とする半径 $R$ の球面から、その向きの範囲が切り取る面積を、$R^2$ で割ったもので、すべての向きでは $4 pi$ です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　平面のすぐ上の電場の法線成分は、$q$ だけがつくる電場の法線成分の、ちょうど2倍であることを示しなさい。また、平面の一部分に現れる電荷が $-q Omega \/ (2 pi)$ であることを示しなさい。],
    [(2)　$q$ の真下を中心とする、1辺 $2 d$ の正方形の部分に現れる電荷を求めなさい。面電荷密度の積分はしません。],
    [(3)　半頂角（軸と側面のなす角）が $theta$ の円錐の立体角は、$2 pi (1 - cos theta)$ です。$q$ の真下を中心とする円のうち、現れる電荷の半分が入る円の半径を求めなさい。また、(2) の正方形の内側に接する円と、頂点を通る外側の円の中の電荷を求め、(2) の答えがそのあいだにあることを確かめなさい。],
  )
]
