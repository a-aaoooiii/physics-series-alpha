#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題9.1・到達テスト7(2) は、1つの長さの列で角振動数を並べる。ここは長さの違う3つの列の点を同じ分散関係の上で比べ、点が重なる理由を、動かないおもりが壁の代わりをすることから説明する。
// 図1：書きこみ用の分散関係。縦の細い線は θ = π/8 きざみ
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.12 // π/8 の幅
  let sy = 1.6
  for i in range(1, 9) { line((i * sx, 0), (i * sx, 2 * sy), stroke: (paint: c.line, thickness: 0.4pt)) }
  for v in (0.5, 1, 1.5, 2) { line((0, v * sy), (8 * sx, v * sy), stroke: (paint: c.line, thickness: 0.4pt)) }
  arr((-0.15, 0), (8 * sx + 0.45, 0), color: c.sub, w: 0.5pt, s: 0.45)
  arr((0, -0.15), (0, 2 * sy + 0.4), color: c.sub, w: 0.5pt, s: 0.45)
  content((8 * sx + 0.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((0, 2 * sy + 0.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$omega \/ sqrt(k \/ m)$])
  for (i, tt) in ((2, $pi \/ 4$), (4, $pi \/ 2$), (6, $3 pi \/ 4$), (8, $pi$)) {
    content((i * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tt))
  }
  for (v, tt) in ((1, $1$), (2, $2$)) { content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tt)) }
  curve(t => (t * sx, 2 * calc.sin(t * calc.pi / 16) * sy), 0, 8, n: 90, stroke: (paint: c.blue, thickness: 1.2pt))
})

#problem([10], level: "kihon", title: [動かないおもりは、壁と同じ], fuda: "9-9", time: [20分], types: ([作図], [説明]))[
  両側の壁のあいだで、質量 $m$ の $N$ 個のおもりを、ばね定数 $k$ の $N + 1$ 本の同じばねで一直線につなぎます。左から $n$ 番目のおもりのつり合いの位置からのずれを $x_n$ とします。$N$ 個の基準振動（$j = 1, 2, dots, N$）の形と角振動数は、次のとおりです（使ってかまいません）。
  $ x_n = sin n theta_j, quad omega_j = 2 sqrt(k / m) sin theta_j / 2, quad theta_j = (j pi) / (N + 1) $
  図1の曲線は、$omega = 2 sqrt(k \/ m) sin(theta \/ 2)$ のグラフです（小問の下）。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$N = 1$、$N = 3$、$N = 7$ の列について、$theta_j$ をすべて求め、図1の曲線の上に、列ごとに印を変えて点を打ちなさい。3つの列の点のあいだには、どんな関係がありますか。],
    [(2)　$N = 7$ の列の $j = 2, 4, 6$ の基準振動では、4番目（真ん中）のおもりが動かないことを示しなさい。また、このとき左の3つのおもりのずれは、$N = 3$ の列の $j = 1, 2, 3$ の基準振動と、形も角振動数も同じであることを示しなさい。4番目のおもりが、固定しなくても止まっていられるわけを、力から説明しなさい。],
    [(3)　$N = 7$ の列の $j = 4$ の基準振動で、動かないおもりをすべて答えなさい。また、その角振動数を、動いているおもりの1つに注目し、そのおもりの運動方程式だけから求めなさい。],
  )

  #zu([1], fig-k10, [隣どうしの位相のずれ $theta$ と、角振動数 $omega$ の関係。縦の細い線は $pi \/ 8$ ごとに引いてある。])
]
