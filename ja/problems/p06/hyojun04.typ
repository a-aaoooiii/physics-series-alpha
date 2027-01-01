#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「同じ質量の2つの星」と確認問題3.3・到達テスト3は、2つの星の円運動。ここは3つの星で、質量がばらばらでも正三角形なら形を保って回れることをベクトルで示し、一直線に並べた場合と比べる。

// 図1：(a) 正三角形の3つの星、(b) 一直線の3つの星
#let fig-three = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 2.6
  let A = (0, 0)
  let B = (d, 0)
  let C = (d / 2, d * calc.sqrt(3) / 2)
  line(A, B, C, close: true, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  for (P, s) in ((A, 0.13), (B, 0.17), (C, 0.1)) { circle(P, radius: s, fill: c.blue, stroke: none) }
  content((A.at(0) - 0.2, A.at(1)), anchor: "east", lab(fill: c.blue)[$m_1$])
  content((B.at(0) + 0.25, B.at(1)), anchor: "west", lab(fill: c.blue)[$m_2$])
  content((C.at(0), C.at(1) + 0.16), anchor: "south", lab(fill: c.blue)[$m_3$])
  content((d / 2, -0.1), anchor: "north", lab[$d$])
  content((d / 4 - 0.1, d * calc.sqrt(3) / 4 + 0.05), anchor: "south-east", lab[$d$])
  content((3 * d / 4 + 0.1, d * calc.sqrt(3) / 4 + 0.05), anchor: "south-west", lab[$d$])
  content((d / 2, -0.75), anchor: "north", lab(size: 8pt)[(a) 正三角形])
  // (b)
  let ox = 5.6
  let y = 0.9
  line((ox, y), (ox + 4.0, y), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  for (x, s) in ((0, 0.13), (2.0, 0.13), (4.0, 0.18)) { circle((ox + x, y), radius: s, fill: c.orange, stroke: none) }
  for (x, t) in ((0, [星1]), (2.0, [星2]), (4.0, [星3])) { content((ox + x, y + 0.25), anchor: "south", lab(size: 8pt, fill: c.orange)[#t]) }
  let dm = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35)
  for x in (0, 2.0) {
    line((ox + x, y - 0.4), (ox + x + 2.0, y - 0.4), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
    content((ox + x + 1.0, y - 0.45), anchor: "north", lab[$d$])
  }
  content((ox + 2.0, -0.75), anchor: "north", lab(size: 8pt)[(b) 一直線])
})

#problem([4], level: "hyojun", title: [正三角形で回る3つの星], fuda: "6-1, 6-3, 5-3", time: [30分], types: ([説明],))[
  大きさの無視できる3つの星が、たがいの万有引力だけを受けて動きます。万有引力定数を $G$ とします。3つの星がどれも重心のまわりを、同じ角速度 $omega$ で円を描いて回れば、3つの星の作る形は、大きさも形も変わらずに、回るだけになります。この問題で「形を保って回れる」とは、そのような円運動が運動方程式を満たすことです。少しずれたときに、もとの形に戻るかどうかは考えません。

  #zu([1], fig-three, [(a) (1) と (2) の、1辺 $d$ の正三角形の頂点にある3つの星。(b) (3) の、間隔 $d$ で一直線に並ぶ3つの星。どちらも、紙の面の中で回るとき、この形を保てるかどうかを考える。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　質量がどれも $m$ の3つの星が、1辺 $d$ の正三角形を保って回っています。$omega^2$ を $G$、$m$、$d$ で表しなさい。],
    [(2)　次に、質量を $m_1$、$m_2$、$m_3$ とします（等しくなくてよい）。星の位置ベクトルを $bold(r)_1$、$bold(r)_2$、$bold(r)_3$、重心の位置ベクトルを $bold(R)$ とするとき、1辺 $d$ の正三角形の頂点にある星1の加速度が、$bold(r)_1 - bold(R)$ の定数倍になることを示し、その定数を求めなさい。それを使って、質量がどんな値でも、正三角形を保って回れることを説明し、$omega^2$ を求めなさい。],
    [(3)　3つの星を、間隔 $d$ で一直線に並べます。質量がどれも $m$ のとき、形を保って回るための $omega^2$ を求めなさい。また、質量が星1から順に $m$、$m$、$2 m$ のときは、形を保って回れないことを示しなさい。(2) の正三角形との違いは、どこから生まれますか。],
  )
]
