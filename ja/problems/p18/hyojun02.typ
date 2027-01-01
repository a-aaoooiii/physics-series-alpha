#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節の接地した導体球の像と確認問題5.3 は、電荷が球の外にある場合。第1節の例題「中性の導体球殻の中に置いた電荷」は、外の電場だけを問う。ここは電荷が空洞の中にある場合の像を作り、壁の電荷のかたよりと、中心のつり合いの安定性を求めて、アーンショーの定理がそのままは使えないことを見分ける。

// 図1：導体の中の球形の空洞と、中心からずれた点電荷（c = 0.40R の縮尺）
#let fig-cavity = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.25
  let cc = 0.5
  rect((-2.3, -1.95), (2.3, 1.5), fill: luma(225), stroke: none)
  circle((0, 0), radius: R, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  line((0, 0), (R * calc.cos(125deg), R * calc.sin(125deg)), stroke: (paint: c.sub, thickness: 0.6pt))
  content((-0.42, 0.42), anchor: "east", lab[$R$])
  line((0, 0), (cc, 0), stroke: (paint: c.sub, thickness: 0.6pt))
  circle((0, 0), radius: 0.035, fill: c.ink, stroke: none)
  content((-0.08, -0.05), anchor: "north-east", lab[O])
  content((cc / 2, 0.06), anchor: "south", lab[$c$])
  circle((cc, 0), radius: 0.09, fill: c.red, stroke: none)
  content((cc + 0.05, -0.13), anchor: "north", lab(fill: c.red)[$q$])
  content((0, -1.6), anchor: "center", lab(size: 8pt)[接地した導体])
  // 接地の記号
  line((2.3, -1.0), (2.8, -1.0), (2.8, -1.25), stroke: (paint: c.ink, thickness: 0.7pt))
  for (k, w) in ((0, 0.2), (1, 0.13), (2, 0.06)) {
    line((2.8 - w, -1.25 - 0.08 * k), (2.8 + w, -1.25 - 0.08 * k), stroke: (paint: c.ink, thickness: 0.7pt))
  }
})

#problem([2], level: "hyojun", title: [空洞の中の電荷は、中心にとどまれない], fuda: "18-1, 18-5, 18-6, 3-11", time: [35分], types: ([説明],))[
  接地した導体の中に、半径 $R$ の球形の空洞があります。空洞の中心 O から距離 $c$（$0 < c < R$）の点に、点電荷 $q$ を置きます（図1）。空洞の中に、ほかの電荷はありません。

  次のことは使ってかまいません：中心から距離 $a$（$a > R$）の点に電荷 $q$ があり、中心から $q$ へ向かう向きに距離 $R^2 \/ a$ の点に電荷 $-q R \/ a$ があるとき、半径 $R$ の球面の上では、2つの電荷のポテンシャルの和が0になる。

  #zu([1], fig-cavity, [接地した導体の中の球形の空洞（白）と、中心 O からずれた点電荷 $q$。図は $c = 0.40 R$ の縮尺。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　空洞の中のポテンシャルは、$q$ と、見かけの電荷（像）1つのポテンシャルの和で表せます。像の位置と大きさを求め、それが空洞の中のただ1つの解である理由を説明しなさい。],
    [(2)　空洞の壁の面電荷密度を、$q$ にいちばん近い点と、いちばん遠い点で求めなさい。$c = 0.40 R$ のとき、近い点の値は遠い点の値の何倍ですか。],
    [(3)　$q$ にはたらく力の大きさと向きを求めなさい。$c$ が $R$ よりずっと小さいとき、力が $c$ にどのように比例するかを調べ、空洞の中心が安定なつり合いの位置かどうかを答えなさい。],
    [(4)　導体が接地されておらず、導体の電荷や外の電荷がわからないときでも、$q$ にはたらく力は (3) と同じです。その理由を説明しなさい。また、「アーンショーの定理から、中心は安定ではない」とだけ書いた答案には、どこに足りないところがありますか。],
  )
]
