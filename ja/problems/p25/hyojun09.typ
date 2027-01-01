#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の第13節の例・確認問題13.2・13.3は、写して場（流れの速さ、電場の強さ）を求める。ここは、写しても変わらない量（ポテンシャルの差の比）から、膜の抵抗を求める。

// 図1：(a) 2つの電極と2つの絶縁の縁に囲まれた膜、(b) 90° の曲がり角の膜
#let fig-film = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a)
  let P = (t) => {
    let r = 1.35 + 0.16 * calc.cos(2 * t) + 0.12 * calc.sin(3 * t)
    (r * calc.cos(t) * 1.15, r * calc.sin(t) * 0.92)
  }
  line(..range(121).map(i => P(2 * calc.pi * i / 120)), close: true, fill: c.gray-l, stroke: none)
  let t1 = (2.65, 3.75)
  let t2 = (-0.55, 0.6)
  curve(P, t1.at(0), t1.at(1), n: 40, stroke: (paint: c.red, thickness: 3pt))
  curve(P, t2.at(0), t2.at(1), n: 40, stroke: (paint: c.red, thickness: 3pt))
  curve(P, t2.at(1), t1.at(0), n: 60, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  curve(P, t1.at(1), 2 * calc.pi + t2.at(0), n: 60, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  arr((-0.95, 0.3), (0.95, 0.35), color: c.orange, w: 0.9pt)
  arr((-0.95, -0.25), (0.95, -0.25), color: c.orange, w: 0.9pt)
  content((-1.95, 0.0), anchor: "east", lab(size: 8pt, fill: c.red)[電極])
  content((1.95, 0.0), anchor: "west", lab(size: 8pt, fill: c.red)[電極])
  content((0, 1.4), anchor: "south", lab(size: 8pt, fill: c.blue)[絶縁の縁])
  content((0, -1.35), anchor: "north", lab(size: 8pt, fill: c.blue)[絶縁の縁])
  content((0, 0.05), anchor: "center", lab(size: 8pt, fill: c.orange)[電流])
  content((0, -1.85), anchor: "north", lab(size: 8.5pt)[(a) 一般の形])
  // (b)
  group({
    translate((4.9, -1.25))
    let (a, b) = (1.3, 2.6)
    let pts = range(31).map(i => (b * calc.cos(90deg * i / 30), b * calc.sin(90deg * i / 30))) + range(31).map(i => (a * calc.cos(90deg - 90deg * i / 30), a * calc.sin(90deg - 90deg * i / 30)))
    line(..pts, close: true, fill: c.gray-l, stroke: none)
    line((0, 0), (a, 0), stroke: (paint: c.line, thickness: 0.6pt))
    line((0, 0), (0, a), stroke: (paint: c.line, thickness: 0.6pt))
    arc((0, 0), start: 0deg, stop: 90deg, radius: a, anchor: "origin", stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
    arc((0, 0), start: 0deg, stop: 90deg, radius: b, anchor: "origin", stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
    line((a, 0), (b, 0), stroke: (paint: c.red, thickness: 3pt))
    line((0, a), (0, b), stroke: (paint: c.red, thickness: 3pt))
    arc((0, 0), start: 15deg, stop: 75deg, radius: 1.62, anchor: "origin", stroke: (paint: c.orange, thickness: 0.9pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
    arc((0, 0), start: 15deg, stop: 75deg, radius: 2.25, anchor: "origin", stroke: (paint: c.orange, thickness: 0.9pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
    line((0, 0), (a * calc.cos(35deg), a * calc.sin(35deg)), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
    content((0.5, 0.52), anchor: "south", lab(size: 8.5pt)[$a$])
    content((a, -0.12), anchor: "north", lab(size: 8.5pt)[$a$])
    content((b, -0.12), anchor: "north", lab(size: 8.5pt)[$b$])
    content((-0.05, -0.05), anchor: "north-east", lab(size: 8.5pt)[$0$])
    content((b + 0.12, 0.25), anchor: "west", lab(size: 8pt, fill: c.red)[電極])
    content((-0.12, 1.95), anchor: "east", lab(size: 8pt, fill: c.red)[電極])
    content((1.3, -0.6), anchor: "north", lab(size: 8.5pt)[(b) $90 degree$ の曲がり角])
  })
})

#problem([9], level: "hyojun", title: [薄い膜の抵抗を、正方形の数で数える], fuda: "25-4, 25-5, 25-13", time: [35分], types: ([見積もり], [説明]))[
  厚さ $d$、電気伝導度 $sigma$ が一様な、薄い平らな膜があります。膜の表と裏は絶縁されていて、電流は膜にそって流れます。電流密度は $bold(J) = sigma bold(E)$ です。流れは時間によらず、膜の中の電場には湧き出しも渦もないので、膜を複素平面の一部とみて
  $ E_x - ii E_y = -(dif Phi) / (dif z), quad Phi = V + ii W $
  と書けます。$V$ は静電ポテンシャルで、$W$ が一定の線は電気力線、つまり電流の道すじです。図1(a) のように、膜の縁は、2つの電極（それぞれの上で $V$ が一定）と、2つの絶縁の縁（電流が横切らない）でできているとします。

  #zu([1], fig-film, [膜を真上から見た図。赤い太線が電極、青い破線が絶縁の縁、橙の矢印が電流。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　正方形の膜の、向かい合う2辺の全体に電極をつけます。抵抗 $R_1$ が、正方形の大きさによらず $1 \/ (sigma d)$ であることを示しなさい。また、図1(a) のような一般の形の膜で、2つの電極の $V$ の差を $Delta V$、2つの絶縁の縁の $W$ の差を $Delta W$ とするとき、抵抗が
      $ R = R_1 abs(Delta V) / abs(Delta W) $
      であることを示しなさい。],
    [(2)　等角写像で膜の形を変え、電極を電極に、絶縁の縁を絶縁の縁に写しても（膜の厚さと電気伝導度は同じ）、抵抗が変わらない理由を説明しなさい。],
    [(3)　半径 $a$ と $b$ の円弧にはさまれた $90 degree$ の曲がり角の膜で、両端のまっすぐな辺に電極をつけます（図1(b)）。$w = op("Log") z$ で膜を写して、抵抗を $R_1$、$a$、$b$ で表しなさい。$b = 2 a$ のとき、まん中の円弧の長さを幅で割った見積もりと比べ、違いの理由を説明しなさい（$ln 2 approx 0.693$）。],
    [(4)　同じ膜で、電極を内側の弧と外側の弧につけかえると、抵抗はいくらですか。(3) の抵抗との積が $R_1^2$ になることを確かめ、図1(a) の一般の形でも同じことが言える理由を説明しなさい。また、半径 $a$ と $b$ の円にはさまれた1周分の輪の、内側の円から外側の円までの抵抗を求めなさい。],
  )
]
