#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題6.2 は α + β + γ = 0 と安定なつり合いの両立を問い、第6節の例題は2つの電荷のまん中のポテンシャルを求める。ここは、ありえない等ポテンシャル線の図のまちがいを見つける。線の交わる角がラプラス方程式だけで決まり、平面の場では 90°、軸対称な場では 54.7° の円錐になることを見る。

// 図1：まちがったスケッチ3枚。(a) 閉じた面の入れ子の断面。(b) 60° で交わる2本の線。(c) z 軸と 45° の円錐の断面
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.blue, thickness: 1.1pt)
  // (a)
  for (k, v) in ((1.0, 10), (0.66, 20), (0.32, 30)) {
    hobby((0.05, 1.2 * k), (1.3 * k, 0.55 * k), (1.15 * k, -0.75 * k), (-0.2 * k, -1.15 * k), (-1.35 * k, -0.5 * k), (-1.1 * k, 0.75 * k), close: true, stroke: st)
  }
  for (y, v) in ((-1.15, [10 V]), (-0.76, [20 V]), (0.0, [30 V])) {
    content((0, y), box(fill: white, inset: 1.2pt, lab(size: 8pt, fill: c.blue, v)))
  }
  content((0, -1.75), lab[(a)])
  // (b)
  let o = (4.6, 0)
  for a in (30deg, -30deg) {
    line((o.at(0) - 1.35 * calc.cos(a), -1.35 * calc.sin(a)), (o.at(0) + 1.35 * calc.cos(a), 1.35 * calc.sin(a)), stroke: st)
  }
  circle(o, radius: 0.06, fill: c.ink, stroke: none)
  content((o.at(0), 0.1), anchor: "south", lab(size: 8pt)[O])
  arc(o, start: -30deg, stop: 30deg, radius: 0.5, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt))
  content((o.at(0) + 0.58, 0), anchor: "west", lab(size: 8pt)[$60 degree$])
  content((o.at(0) + 1.2, 0.86), anchor: "south", lab(size: 8pt, fill: c.blue)[$phi_0$])
  content((o.at(0) + 1.2, -0.86), anchor: "north", lab(size: 8pt, fill: c.blue)[$phi_0$])
  content((o.at(0), -1.75), lab[(b)])
  // (c)
  let q = (9.2, 0)
  line((q.at(0), -1.35), (q.at(0), 1.4), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((q.at(0), 1.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  for a in (45deg, -45deg) {
    line((q.at(0) - 1.4 * calc.cos(a), -1.4 * calc.sin(a)), (q.at(0) + 1.4 * calc.cos(a), 1.4 * calc.sin(a)), stroke: st)
  }
  circle((q.at(0), 0.99), radius: (0.99, 0.2), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  circle((q.at(0), -0.99), radius: (0.99, 0.2), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  circle(q, radius: 0.06, fill: c.ink, stroke: none)
  content((q.at(0) - 0.14, 0), anchor: "east", lab(size: 8pt)[O])
  arc(q, start: 45deg, stop: 90deg, radius: 0.45, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt))
  content((q.at(0) + 0.2, 0.58), anchor: "west", box(fill: white, inset: 0.8pt, lab(size: 8pt)[$45 degree$]))
  content((q.at(0) + 1.08, 0.9), anchor: "west", lab(size: 8pt, fill: c.blue)[$phi_0$])
  content((q.at(0), -1.75), lab[(c)])
})

#problem([8], level: "kihon", title: [等ポテンシャル線の図を疑う], fuda: "18-6", time: [20分], types: ([作図], [説明]))[
  電荷のない領域のポテンシャルを、ある人が3枚のスケッチに描きました（図1）。どれも、実際の静電場ではありえません。

  #pad(left: 1em, grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.9em,
    [(a)], [10 V、20 V、30 V の等ポテンシャル面が、閉じた面になって入れ子に並び、内側ほど高くなっている（図は断面）。いちばん外の面の中のどこにも、電荷はない。],
    [(b)], [$z$ 座標によらない場。図は $z$ 軸に垂直な断面で、電場が0の点 O を、ポテンシャル $phi_0$ の線が2本通り、$60 degree$ で交わっている。],
    [(c)], [$z$ 軸のまわりに対称な場。電場が0の点 O を通る $phi = phi_0$ の面が、$z$ 軸と $45 degree$ をなす円錐になっている（図は $z$ 軸を含む断面）。],
  ))

  #zu([1], fig-k08, [電荷のない領域のポテンシャルの、まちがったスケッチ3枚。])

  O を原点にとります。O では電場が0なので、1次の項はありません。O のすぐ近くのポテンシャルは、軸の向きをうまく選ぶと、$x$、$y$、$z$ の2次までで
  $ "(b)" quad phi approx phi_0 + alpha x^2 + beta y^2, quad quad "(c)" quad phi approx phi_0 + alpha (x^2 + y^2) + gamma z^2 $
  と書けます。どちらも $alpha > 0$ とし、O を通る線や面の向きは、この2次の式で決まるとします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　(a) がありえない理由を説明しなさい。],
    [(2)　(b) の2本の線は、正しくは何度で交わりますか。理由をつけて答えなさい。また、O のまわりの正しい等ポテンシャル線と、向きをつけた電場の流線を描きなさい。],
    [(3)　(c) の円錐が $z$ 軸となす角は、正しくは何度ですか（$tan 54.7 degree approx sqrt(2)$ を使ってよい）。また、$z$ 軸の上に電荷 $q$、$-2 q$、$q$ を等しい間隔で並べたとき、遠くのポテンシャルは $(3 cos^2 theta - 1) \/ r^3$ に比例します（$r$ は距離、$theta$ は $z$ 軸からの角）。このポテンシャルが0になる向きが、いま求めた円錐と同じになる理由を、式で示しなさい。],
  )
]
