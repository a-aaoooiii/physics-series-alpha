#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.2 は直角三角形、到達テスト2(1) は曲線の式が与えられた図形の面積。ここは角の座標だけから多角形の面積を出す式を線積分で作り、原点の選び方と、角の順番のまちがいが何を起こすかを考える。

// 図1：5つの角の土地。10 m を 0.6 cm で描く
#let fig-k03 = cetz.canvas(length: 0.6cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.8, 0), (7.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.8), (0, 7.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.3, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$ (m)])
  content((0, 7.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$ (m)])
  let P = ((0, 0), (4, 0), (6, 3), (3, 6), (-1, 4))
  line(..P, close: true, fill: c.green-l, stroke: (paint: c.green, thickness: 1.2pt))
  line((0, 0), (0, 5.4), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  for i in range(5) {
    let (p, q) = (P.at(i), P.at(calc.rem(i + 1, 5)))
    let m(u) = (p.at(0) + u * (q.at(0) - p.at(0)), p.at(1) + u * (q.at(1) - p.at(1)))
    arr(m(0.42), m(0.6), color: c.green, w: 1.2pt, s: 0.55)
  }
  for (p, t, an, dx, dy) in (
    ((0, 0), [O $(0, 0)$], "north-east", -0.1, -0.12),
    ((4, 0), [P $(40, 0)$], "north", 0, -0.18),
    ((6, 3), [Q $(60, 30)$], "west", 0.2, 0),
    ((3, 6), [R $(30, 60)$], "south", 0.4, 0.15),
    ((-1, 4), [S $(-10, 40)$], "east", -0.2, 0),
  ) {
    circle(p, radius: 0.09, fill: c.ink, stroke: none)
    content((p.at(0) + dx, p.at(1) + dy), anchor: an, lab(size: 8pt, t))
  }
})

#problem([3], level: "kihon", title: [歩いて測る、土地の面積], fuda: "16-3", time: [20分], types: ([説明],))[
  平らな土地の角を順に歩いて、位置を記録しました。角は、反時計回りに O~$(0, 0)$、P~$(40, 0)$、Q~$(60, 30)$、R~$(30, 60)$、S~$(-10, 40)$ の5つです（単位は m。図1）。土地の境界は、となり合う角を結ぶ線分です。
  #zu([1], fig-k03, [5つの角をもつ土地。矢印は、角を記録した順（反時計回り）。])
  平面の領域を反時計回りに囲む閉じた道 $C$ について、囲まれた面積 $A$ が
  $ A = 1 / 2 integral.cont_C (x dif y - y dif x) $
  であることは、使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　点 $(x_1, y_1)$ から点 $(x_2, y_2)$ へ進む線分に沿って求めた上式の値が $(x_1 y_2 - x_2 y_1) \/ 2$ であることを、線分をパラメータで表して示しなさい。この値は、どんな三角形の面積を表していますか。符号の意味も答えなさい。],
    [(2)　5つの辺それぞれについて上の式の値を求め、土地の面積を求めなさい。土地をちょうど囲む、辺が座標軸に平行な長方形から、まわりの三角形を引く方法でも求めて、確かめなさい。],
    [(3)　座標の原点を、O から別の点に選び直すと、各辺で求めた値は変わりますが、合計は変わりません。その理由を説明しなさい。],
    [(4)　4つの角が A~$(0, 0)$、B~$(40, 0)$、C~$(40, 20)$、D~$(0, 20)$ の長方形の土地で、角をまちがえて A→B→D→C→A の順に記録してしまいました。この順で (1) の値を足すと、いくつになりますか。そうなる理由を、図を描いて説明しなさい。],
  )
]
