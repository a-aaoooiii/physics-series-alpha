#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第11節 ステップ3・確認問題11.1・11.2・到達テスト8(4) は波源が2つ。ここは波源が3つで、複素振幅の和から新しい強さの式を作り、2つの場合と重ねて描いて、鋭くなった分のエネルギーのやりくりと、弱め合う向きの違いを見る。

// 図1：縦に並ぶ3つのスピーカーと、角 θ の向きへ進む音。隣どうしの道のりの差は d sinθ
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let d = 1.0
  let th = 28deg
  let L = 3.3
  let (cx, sy) = (calc.cos(th), calc.sin(th))
  line((0, -1.35), (0, 1.4), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for i in (-1, 0, 1) {
    let y = i * d
    arr((0, y), (L * cx, y + L * sy), color: c.blue, w: 0.9pt)
    circle((0, y), radius: 0.12, fill: c.orange, stroke: none)
  }
  // 垂線：上の音源から、下の2本の道へ（進む向きに垂直な線）
  let top = (0, d)
  let s2 = 2 * d * sy
  line(top, (s2 * cx, -d + s2 * sy), stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  // 隣どうしの差 d sinθ（まん中の音源の道の上）
  let s1 = d * sy
  line((0, 0), (s1 * cx, s1 * sy), stroke: (paint: c.red, thickness: 2pt))
  content((0.76, 0.0), anchor: "west", lab(size: 8pt, fill: c.red)[$d sin theta$])
  // 正面の向きと角 θ
  line((0, d), (2.2, d), stroke: st)
  arc((0, d), start: 0deg, stop: th, radius: 1.1, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((1.2, d + 0.29), anchor: "west", lab(size: 8pt)[$theta$])
  content((2.28, d), anchor: "west", lab(size: 8pt, fill: c.sub)[正面の向き])
  for i in (0, 1) {
    line((-0.45, -d + i * d + 0.03), (-0.45, i * d - 0.03), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
    content((-0.53, -d / 2 + i * d), anchor: "east", lab(size: 8pt, fill: c.sub)[$d$])
  }
  content((L * cx + 0.1, L * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[遠くの点へ])
})

#problem([10], level: "kihon", title: [3つのスピーカーで、向きを絞る], fuda: "11-11", time: [20分], types: ([作図], [説明]))[
  同じ3つのスピーカーを、間隔 $d$ で一直線に並べ、同じ位相、同じ大きさで、波長 $lambda$ の音を出させます（図1）。並んだ線に垂直な向き（正面）から測って角 $theta$ の向きの、十分遠い点では、隣どうしのスピーカーからの道のりの差が $d sin theta$ なので、位相は
  $ phi = (2 pi d sin theta) / lambda $
  ずつずれています。スピーカー1つだけのときの、その点での音の強さを $I_0$ とします。3つの音の振幅は、遠くではどれも同じとみなします。

  #zu([1], fig-k10, [間隔 $d$ で並べた3つのスピーカー（橙の点）と、角 $theta$ の向きの遠い点へ向かう音。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　3つの音の複素振幅を足して、強さが $I = I_0 (1 + 2 cos phi)^2$ になることを示しなさい。],
    [(2)　$0 <= phi <= 2 pi$ の範囲で、$I$ のグラフを描きなさい。スピーカーが2つだけのときの強さ $4 I_0 cos^2 (phi \/ 2)$ のグラフも、同じ図に重ねて描き、いちばん強い値と、0になる $phi$ を比べなさい。],
    [(3)　3つのときの $I$ を、$phi$ について1周期 $0 <= phi <= 2 pi$ で平均しなさい。また、$d$ が $lambda$ よりずっと長いとき、強め合う向きの強さが $3 I_0$ より大きくなる分のエネルギーは、どこから来ているのかを説明しなさい。],
    [(4)　$d = lambda \/ 2$ のとき、$0 degree <= theta <= 90 degree$ の範囲で、3つのスピーカーの音が消える向きの $theta$ を求めなさい（$sin 42 degree approx 0.67$）。また、真横（$theta = 90 degree$）での強さを、2つの場合と3つの場合で比べなさい。],
  )
]
