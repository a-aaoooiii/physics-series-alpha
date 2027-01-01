#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.1 は正方形の頂点が座標軸の上にあり、対角の成分だけが残る。ここは頂点が軸から 45° の向きにあり、対角でない成分だけが残る。軸を回して 7.1 の形と結び、さらに4重極まで0になる立体の並びを、対称性で見抜く。

// 図1：(a) 正方形（xy 平面、上から見る）、(b) 立方体の頂点に交互の符号、(c) 正四面体の頂点と中心。(b)(c) は斜めから見る
#let k09-ch(p, s, r: 0.13) = {
  import cetz.draw: *
  let col = if s > 0 { c.red } else { c.blue }
  circle(p, radius: r, fill: if s > 0 { c.red-l } else { c.blue-l }, stroke: (paint: col, thickness: 0.9pt))
  line((p.at(0) - 0.55 * r, p.at(1)), (p.at(0) + 0.55 * r, p.at(1)), stroke: (paint: col, thickness: 0.9pt))
  if s > 0 { line((p.at(0), p.at(1) - 0.55 * r), (p.at(0), p.at(1) + 0.55 * r), stroke: (paint: col, thickness: 0.9pt)) }
}
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ax = (paint: c.sub, thickness: 0.5pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.4)
  let edge = (paint: c.line, thickness: 0.8pt)
  let back = (paint: c.line, thickness: 0.7pt, dash: "dashed")
  // (a)
  let a = 0.85
  line((-1.5, 0), (1.55, 0), stroke: ax, mark: mk)
  line((0, -1.5), (0, 1.55), stroke: ax, mark: mk)
  content((1.6, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.6), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  rect((-a, -a), (a, a), stroke: edge)
  for (sx, sy) in ((1, 1), (-1, -1), (1, -1), (-1, 1)) { k09-ch((sx * a, sy * a), sx * sy) }
  content((a + 0.18, a), anchor: "west", lab(size: 8pt)[$(d, d, 0)$])
  content((0, -2.05), lab[(a) 正方形])
  // 斜めから見る：x は右、y は奥（右上）、z は上
  let P(o, p) = (o.at(0) + 0.82 * p.at(0) + 0.36 * p.at(1), o.at(1) + 0.82 * p.at(2) + 0.26 * p.at(1))
  let cube(o) = {
    for (u, v, st) in (
      ((-1, -1, -1), (1, -1, -1), edge), ((1, -1, -1), (1, -1, 1), edge), ((1, -1, 1), (-1, -1, 1), edge), ((-1, -1, 1), (-1, -1, -1), edge),
      ((1, -1, -1), (1, 1, -1), edge), ((1, 1, -1), (1, 1, 1), edge), ((1, 1, 1), (1, -1, 1), edge), ((1, 1, 1), (-1, 1, 1), edge), ((-1, 1, 1), (-1, -1, 1), edge),
      ((-1, 1, -1), (-1, -1, -1), back), ((-1, 1, -1), (1, 1, -1), back), ((-1, 1, -1), (-1, 1, 1), back),
    ) { line(P(o, u), P(o, v), stroke: st) }
  }
  let axes(o) = {
    line(P(o, (0, 0, 0)), P(o, (1.75, 0, 0)), stroke: ax, mark: mk)
    line(P(o, (0, 0, 0)), P(o, (0, 3.6, 0)), stroke: ax, mark: mk)
    line(P(o, (0, 0, 0)), P(o, (0, 0, 1.85)), stroke: ax, mark: mk)
    content(P(o, (1.75, 0, 0)), anchor: "west", padding: 0.05, lab(size: 8pt, fill: c.sub)[$x$])
    content(P(o, (0, 3.6, 0)), anchor: "west", padding: 0.05, lab(size: 8pt, fill: c.sub)[$y$])
    content(P(o, (0, 0, 1.85)), anchor: "south", padding: 0.04, lab(size: 8pt, fill: c.sub)[$z$])
  }
  // (b)
  let o = (4.9, 0)
  cube(o)
  axes(o)
  for i in (1, -1) { for j in (1, -1) { for k in (1, -1) { k09-ch(P(o, (i, j, k)), i * j * k) } } }
  content((4.9, -2.05), lab[(b) 立方体])
  // (c)
  let o = (9.7, 0)
  cube(o)
  axes(o)
  let v = ((1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1))
  for i in range(4) { for j in range(i) { line(P(o, v.at(i)), P(o, v.at(j)), stroke: (paint: c.orange, thickness: 0.7pt)) } }
  for p in v { k09-ch(P(o, p), 1) }
  k09-ch(P(o, (0, 0, 0)), -1, r: 0.2)
  content(P(o, (0.32, 0, -0.42)), anchor: "center", lab(size: 8pt, fill: c.blue)[$-4 q$])
  content((9.7, -2.05), lab[(c) 正四面体と中心])
})

#problem([9], level: "kihon", title: [形を見て、最初に残る項を当てる], fuda: "18-7, 9-3", time: [20分], types: ([説明],))[
  点 $bold(r)_a$ に電荷 $q_a$（$a = 1, 2, dots$）があるとき、遠くのポテンシャルは、速く弱まる項の和で書けます。最初の3つは、次の量で決まります。
  - 全電荷 $Q = sum_a q_a$（$1 \/ r$ の項）、双極子モーメント $bold(p) = sum_a q_a bold(r)_a$（$1 \/ r^2$ の項）
  - 4重極モーメント $Q_(j k) = sum_a q_a (3 x_(a j) x_(a k) - r_a^2 delta_(j k))$（$1 \/ r^3$ の項）

  $x_(a j)$ は $bold(r)_a$ の $j$ 成分、$r_a$ は $bold(r)_a$ の大きさ、$delta_(j k)$ は $j = k$ のとき1、ほかは0です。電荷 $q$（$q > 0$）と長さ $d$ を使って、次の3つの並びを考えます（図1）。
  #pad(left: 1em, grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.9em,
    [(a)], [$x y$ 平面の正方形の頂点：$(d, d, 0)$ と $(-d, -d, 0)$ に $q$、$(-d, d, 0)$ と $(d, -d, 0)$ に $-q$。],
    [(b)], [立方体の8つの頂点 $(plus.minus d, plus.minus d, plus.minus d)$：3つの座標の積が正の頂点に $q$、負の頂点に $-q$（辺でとなり合う頂点は、いつも逆の符号）。],
    [(c)], [正四面体の頂点 $(d, d, d)$、$(d, -d, -d)$、$(-d, d, -d)$、$(-d, -d, d)$ に $q$、中心の原点に $-4 q$。],
  ))

  #zu([1], fig-k09, [3つの電荷の並び。赤の $+$ が $q$、青の $-$ が $-q$（(c) の中心は $-4 q$）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　(a)(b)(c) のそれぞれで、$Q$、$bold(p)$、$Q_(j k)$ を求め、最初に残るのはどの項かを答えなさい。3つとも0なら、「4重極の項より速く弱まる」と答えなさい。計算の前に、並びの対称性から見当をつけなさい。],
    [(2)　(a) について、$x$ 軸と $y$ 軸を、$z$ 軸のまわりに $45 degree$ 回した新しい軸をとります。新しい軸の向きの単位ベクトルは、$1 \/ sqrt(2) times (1, 1, 0)$、$1 \/ sqrt(2) times (-1, 1, 0)$、$(0, 0, 1)$ です。新しい軸で見た4重極モーメントを、行列の計算 $P^upright(T) A P$（$A$ は (1) の $Q_(j k)$ を並べた行列、$P$ は新しい単位ベクトルを列に並べた直交行列）と、新しい軸で見た電荷の位置からの直接の計算の、2通りで求めなさい。],
    [(3)　(a) では、(1) の $Q_(x x)$、$Q_(y y)$、$Q_(z z)$ がどれも0なのに、4重極の項は残ります。「対角の成分が0」と「4重極が0」が違う理由を、軸の選び方と固有値の言葉で説明しなさい。],
  )
]
