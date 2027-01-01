#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題6.2(1)(2) は、近点と遠点の距離がわかっているところから a と e を求める。ここは、近点の向きも知らないところから、3つの向きでの距離だけで軌道を決め、4つ目の向きの距離を予想する。

// 図1：太陽と、3回の観測の位置（1 au = 1.3 cm）
#let fig-obs = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.3
  line((-2.6 * s - 0.7, 0), (1.4 * s + 0.9, 0), stroke: (paint: c.line, thickness: 0.6pt), mark: (end: "stealth", fill: c.line, scale: 0.4))
  line((0, -0.4), (0, 1.3 * s + 0.5), stroke: (paint: c.line, thickness: 0.6pt))
  circle((0, 0), radius: 0.12, fill: c.orange, stroke: none)
  content((0.1, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.orange)[太陽])
  for (P, tx, an, dx, dy) in (
    ((1.4 * s, 0), [$theta = 0 degree$、1.40 au], "north", 0.15, -0.14),
    ((0, 1.3 * s), [$theta = 90 degree$、1.30 au], "west", 0.15, 0.05),
    ((-2.6 * s, 0), [$theta = 180 degree$、2.60 au], "north", 0.2, -0.14),
  ) {
    line((0, 0), P, stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
    circle(P, radius: 0.08, fill: c.blue, stroke: none)
    content((P.at(0) + dx, P.at(1) + dy), anchor: an, lab(size: 8pt, fill: c.blue)[#tx])
  }
  arc((0, 0), start: 0deg, stop: 50deg, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.35))
  content((0.62, 0.32), anchor: "west", lab[$theta$])
})

#problem([7], level: "hyojun", title: [3回の観測で、軌道は決まる], fuda: "6-6, 6-7", time: [30分], types: ([作図],))[
  太陽のまわりを回る小さな天体を、3回観測しました。天体の軌道の面の中に、決まった向きを1つ選び、太陽から見た天体の向きを、そこから測った角 $theta$ で表します。$theta$ は、天体が回る向きに増えるとします。3回の観測での、太陽からの距離 $r$ は次のとおりでした（図1。$1 "au"$ は地球の軌道の長半径にほぼ等しい長さです）。
  #align(center, table(columns: 4, align: center, inset: (x: 10pt, y: 5pt), stroke: 0.5pt + c.sub,
    [$theta$], [$0 degree$], [$90 degree$], [$180 degree$],
    [$r$（au）], [1.40], [1.30], [2.60],
  ))
  天体が受ける力は太陽の引力だけで、太陽は動かないとします。軌道の近点がどの向きにあるかは、まだわかりません。

  #zu([1], fig-obs, [太陽と、3回の観測での天体の位置。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　近点の向きを $theta_0$ とすると、近点の向きから測った角 $phi$ は $theta - theta_0$ です。軌道の方程式 $r = p \/ (1 + e cos phi)$ から、定数 $A$、$B$、$C$ を使って
      $ 1 / r = A + B cos theta + C sin theta $
      と書けることを示し、$A$、$B$、$C$ を $p$、$e$、$theta_0$ で表しなさい。],
    [(2)　3回の観測から、$p$ と $e$ を求めなさい。また、近点の向きを、$cos theta_0$ と $sin theta_0$ の値で答えなさい。],
    [(3)　軌道の長半径、近点と遠点までの距離、公転の周期を求め、軌道を描きなさい。図には、近点と遠点の向きと、3回の観測の位置を入れること。],
    [(4)　$theta = 270 degree$ での太陽からの距離を予想しなさい。4回目の観測で、この予想が確かめられたとします。それは、何が正しいことの証拠になりますか。また、2回の観測だけでは軌道が決まらない理由を答えなさい。],
  )
]
