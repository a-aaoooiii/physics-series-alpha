#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第39巻 第2節ステップ5と確認問題2.3 は、両側の高さが同じ四角い壁の T = 1。ここは両側の高さが違うときに、はね返りが消える条件をすべて求め、四角い壁の条件と反射防止膜の条件を1組の式から出す。

// 図1：0 → V1 → V2 の2段の段（青）と、V2 へ1度に上がる段（灰色の破線）
#let fig-two = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (d, h1, h2) = (1.7, 0.8, 1.45)
  line((-2.6, 0), (5.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, 0), (0, h2), (d, h2), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((d, 0), (d, h1), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-2.5, 0), (0, 0), (0, h1), (d, h1), (d, h2), (4.7, h2), stroke: (paint: c.blue, thickness: 1.4pt))
  line((-2.5, 2.35), (4.7, 2.35), stroke: (paint: c.orange, thickness: 0.8pt, dash: "densely-dashed"))
  content((4.76, 2.35), anchor: "west", lab(size: 8pt, fill: c.orange)[$E$])
  content((0, -0.12), anchor: "north", lab(size: 8pt)[$0$])
  content((d, -0.12), anchor: "north", lab(size: 8pt)[$d$])
  content((d / 2, h1 + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[$V_1$])
  content((4.76, h2), anchor: "west", lab(size: 8pt, fill: c.blue)[$V_2$])
  content((-1.3, 1.95), anchor: "center", lab(size: 8pt)[波数 $k_1$])
  content((d / 2, 1.95), anchor: "center", lab(size: 8pt)[$k_2$])
  content((3.3, 1.95), anchor: "center", lab(size: 8pt)[$k_3$])
})

#problem([3], level: "hyojun", title: [段を2つに分けると、はね返りが消える], fuda: "39-1, 39-2", time: [30分], types: ([説明],))[
  ポテンシャル $V$ が、$x < 0$ で0、$0 < x < d$ で $V_1$、$x > d$ で $V_2$ です（図1）。左から、$V_1$ と $V_2$ のどちらよりも大きいエネルギー $E$ の粒子が来ます。3つの場所の波数を、左から順に
  $ k_1 = sqrt(2 m E) / ℏ, quad k_2 = sqrt(2 m (E - V_1)) / ℏ, quad k_3 = sqrt(2 m (E - V_2)) / ℏ $
  とします。波は、まんなかの層の両端ではね返るので、うまく選べば、2つのはね返りを打ち消せそうです。
  #zu([1], fig-two, [高さ $V_1$ の層をはさんで、$V_2$ まで2段で上がる（青）。灰色の破線は、層がなく、1度に $V_2$ まで上がる段。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　左へはね返る波がまったくない定常状態があるとします。$x = 0$ と $x = d$ でのつなぎの条件を書き、そのような状態があるための、$k_1$、$k_2$、$k_3$、$d$ の条件をすべて求めなさい（どこにも段がない $k_1 = k_2 = k_3$ の場合は除きます）。],
    [(2)　(1) の条件は2通りに分かれます。それぞれについて、層の厚さ $d$ が、層の中での波長の何倍かを答えなさい。また、ガラスの表面に薄い膜をつけて、垂直に当たる光の反射を消すとき、膜の屈折率 $n$ は、空気の屈折率1とガラスの屈折率 $n_"g"$ から、どう決めればよいですか。光の波数は屈折率に比例し、境目での光のはね返り方は、粒子と同じ形の式に従うとします。],
    [(3)　$E = 9.0$~eV の電子が、$V_2 = 5.0$~eV のところへ来ます。まんなかの層がないとき（1度に $V_2$ まで上がる段のとき）の反射率を求めなさい。次に、反射を0にする $V_1$ と、いちばん小さい $d$ を求めなさい（$ℏ^2 \/ (2 m) = 0.0381 space "eV·nm"^2$）。],
    [(4)　$V_1$ を (3) の値のままにして、$d$ を (3) の2倍にすると、反射率はいくらになりますか。その理由を、層の両端での $phi$ と $phi'$ の関係から説明しなさい。],
  )
]
