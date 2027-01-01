#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「同心の2つの球面のあいだ」・確認問題9.1・到達テスト7 は、解ける形の境界で解そのものを求め、一意性で締めくくる。ここは手では解けない箱で、一意性と対称性だけを使い、解を求めずに中心の値を言い当てる。

// 図1：箱の6つの面のポテンシャル。x 右、y 奥、z 上
#let fig-box = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P(x, y, z) = (x + 0.45 * y, z + 0.32 * y)
  let a = 2.4
  let h = a / 2
  let f(pts, fill) = line(..pts, close: true, fill: fill, stroke: (paint: c.ink, thickness: 0.8pt))
  f((P(0, 0, 0), P(a, 0, 0), P(a, 0, a), P(0, 0, a)), c.gray-l)
  f((P(a, 0, 0), P(a, a, 0), P(a, a, a), P(a, 0, a)), c.orange-l)
  f((P(0, 0, a), P(a, 0, a), P(a, a, a), P(0, a, a)), c.red-l)
  let st = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  for (p, q) in ((P(0, 0, 0), P(0, a, 0)), (P(0, a, 0), P(a, a, 0)), (P(0, a, 0), P(0, a, a))) { line(p, q, stroke: st) }
  circle(P(h, h, h), radius: 0.07, fill: c.blue, stroke: none)
  content((P(h, h, h).at(0), P(h, h, h).at(1) - 0.12), anchor: "north", lab(fill: c.blue)[中心])
  content(P(h, h, a), lab(fill: c.red)[上 60 V])
  let q = P(a, h, h)
  line(q, (q.at(0) + 1.05, q.at(1)), stroke: (paint: c.orange, thickness: 0.6pt))
  content((q.at(0) + 1.1, q.at(1)), anchor: "west", lab(fill: c.orange)[右 90 V])
  content((h, -0.12), anchor: "north", lab[下 30 V])
  content((-0.22, 0.9), anchor: "east", lab(fill: c.sub)[左・手前・奥は 0 V])
})

#problem([8], level: "hyojun", title: [6つの面で決まる、箱の中心], fuda: "17-9", time: [35分], types: ([説明],))[
  1辺 $a$ の立方体の箱があります。箱の6つの面は、それぞれ決まった一定のポテンシャルに保たれています。面と面のへりには、ごく細いすき間があって、面どうしはふれていません（へりのすぐ近くは考えないことにします）。箱の中に電荷はないので、中のポテンシャル $phi$ は $nabla^2 phi = 0$ を満たします。

  「中に電荷がないとき、まわりの面のポテンシャルを決めると、中のポテンシャルはただ1つに決まる」こと（解の一意性）は、使ってかまいません。

  #zu([1], fig-box, [(2) の後半で考える箱。面ごとに、保たれているポテンシャルを書いた。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　6つの面に1から6の番号をつけ、面 $i$ のポテンシャルを $V_i$ とします。「面 $i$ だけが $V_i$ で、ほかの5つの面は0」のときの箱の中のポテンシャルを $phi_i$ とします。和 $phi_1 + phi_2 + dots.c + phi_6$ が、もとの箱の中のポテンシャルであることを示しなさい。],
    [(2)　1つの面だけが $V_0$ で、ほかの5つの面が0のとき、箱の中心のポテンシャルを求めなさい。それを使って、上の面が 60 V、下の面が 30 V、右の面が 90 V、残りの3面が 0 V の箱（図1）の、中心のポテンシャルを求めなさい。],
    [(3)　上の面だけが $V_0$ で、ほかの5つの面が0の箱で、中心以外の点を考えます。ほかの点のポテンシャルも、(2) と同じ値だと言えますか。また、中心から6つの面のそれぞれへ、面に垂直に同じ距離 $ell$（$ell < a \/ 2$）だけ進んだ6つの点を考えます。この6つの点のポテンシャルの和を求めなさい。],
    [(4)　こんどは、底面が1辺 $a$ の正方形で、高さが $2 a$ の箱を考えます。上の面だけを 100 V、ほかの5つの面を 0 V にして測ったところ、中心のポテンシャルは 1.9 V でした。側面の1枚だけを 100 V、ほかを 0 V にすると、中心のポテンシャルはいくらになりますか。対称性と解の一意性を、それぞれどこで使ったかがわかるように答えなさい。],
  )
]
