#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節のステップ3と確認問題5.2 は、連続の弦の G をつなぎの条件（傾きの飛び）から求める。ここは玉が3つの糸のつり合いを連立方程式で解き、逆行列の成分が連続の弦の G の値とぴったり一致することを見る。第9巻 基本11 はばねの列だけで、弦の G とは比べていない。

// 図1：玉を3つつけた糸。玉のずれは大きく描く（u = (0.55, 0.95, 0.75) cm）
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.9
  let u = (0, 0.55, 0.95, 0.7, 0)
  line((0, 0), (4 * a, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for x in (0, 4 * a) {
    rect((x - 0.09, -0.35), (x + 0.09, 0.35), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
  }
  line(..range(5).map(i => (i * a, u.at(i))), stroke: (paint: c.ink, thickness: 1.1pt))
  for i in range(1, 4) {
    let (x, y) = (i * a, u.at(i))
    arr((x, y), (x, y + 0.85), color: c.orange, w: 1.3pt)
    content((x + 0.12, y + 0.72), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$F_#i$])
    line((x, 0), (x, y), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
    circle((x, y), radius: 0.12, fill: c.blue, stroke: none)
    content((x + 0.1, y / 2 - 0.08), anchor: "west", lab(size: 8pt, fill: c.blue)[$u_#i$])
    content((x, -0.1), anchor: "north", lab(size: 8pt)[玉 #i])
  }
  for i in range(4) {
    let (x0, x1) = (i * a, (i + 1) * a)
    line((x0 + 0.05, -0.72), (x1 - 0.05, -0.72), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
    content(((x0 + x1) / 2, -0.8), anchor: "north", lab(size: 8pt, fill: c.sub)[$a$])
  }
})

#problem([5], level: "kihon", title: [グリーン関数は、逆行列だった], fuda: "27-5, 8-6", time: [15分], types: ([説明],))[
  長さ $4 a$ の糸を張力 $T$ でまっすぐに張り、両端を止めます。左端から $a$、$2 a$、$3 a$ のところに、小さな玉1、2、3をつけます（図1）。玉 $j$ に上向きの力 $F_j$（下向きなら負）を加えると、玉は、もとの位置から上へ $u_1$、$u_2$、$u_3$ だけずれてつり合います。糸と玉の重さは無視します。ずれは $a$ に比べて小さく、糸の張力はどこでも $T$ のままとします。

  #zu([1], fig-k05, [玉を3つつけた糸（ずれは大きく描いた）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　3つの玉の、上下の向きの力のつり合いから、次の式を導きなさい。
      $ T / a mat(2, -1, 0; -1, 2, -1; 0, -1, 2) vec(u_1, u_2, u_3) = vec(F_1, F_2, F_3) $],
    [(2)　玉1だけ、玉2だけ、玉3だけを力1で押すときの、3つの玉のずれを、それぞれ求めなさい。その結果を使って、(1) の左辺の行列（$T \/ a$ もふくむ）の逆行列を書きなさい。],
    [(3)　玉のない、長さ $L$、張力 $T$ の弦の、点 $x'$ だけを上向きの力1で押したとき、点 $x$ のずれは
      $ G(x, x') = cases(x (L - x') \/ (T L) & (x <= x'), x' (L - x) \/ (T L) quad & (x >= x')) $
      です（使ってかまいません）。$L = 4 a$ として、$x$ と $x'$ に $a$、$2 a$、$3 a$ を入れた値が、(2) の逆行列の成分と一致することを確かめなさい。玉が3つしかないのに、近似でなくぴったり合うのはなぜですか。また、逆行列が対称であることは、力とずれについて何を表していますか。],
  )
]
