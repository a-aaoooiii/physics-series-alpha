#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「真上に打ち上げた物体の高さ」と確認問題2.1・2.2 は、1つの天体から打ち上げる。ここは天体が2つあり、ポテンシャルエネルギーの峠をこえる条件と、行きと帰りの速さの違いを、1枚のエネルギー図から読む。

// 図1：地球と月を結ぶ直線（距離と大きさの縮尺は変えてある）
#let fig-em = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let D = 8.4
  line((0, 0), (D, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: 0.62, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  circle((D, 0), radius: 0.22, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.9pt))
  content((0, 0.72), anchor: "south", lab(fill: c.blue)[地球（質量 $M$、半径 $R$）])
  content((D, 0.32), anchor: "south", lab(fill: c.sub)[月（質量 $M \/ 81$、半径 $0.27 R$）])
  circle((0, 0), radius: 0.04, fill: c.ink, stroke: none)
  circle((D, 0), radius: 0.035, fill: c.ink, stroke: none)
  // 物体と、2つの引力
  circle((4.6, 0), radius: 0.075, fill: c.orange, stroke: none)
  content((4.6, 0.14), anchor: "south", lab(fill: c.orange)[物体（質量 $m$）])
  arr((4.5, 0), (3.6, 0), color: c.red, w: 1.1pt)
  arr((4.7, 0), (5.2, 0), color: c.red, w: 1.1pt)
  // 寸法
  let dm = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35)
  line((0, -0.85), (4.6, -0.85), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((2.3, -0.9), anchor: "north", lab[$x$])
  line((0, -1.4), (D, -1.4), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((D / 2, -1.45), anchor: "north", lab[$60 R$])
  for (a, b) in ((0, -1.5), (D, -1.5)) { line((a, -0.08), (a, b), stroke: (paint: c.line, thickness: 0.5pt)) }
  line((4.6, -0.12), (4.6, -0.95), stroke: (paint: c.line, thickness: 0.5pt))
})

#problem([2], level: "hyojun", title: [地球と月のあいだの峠], fuda: "6-2", time: [35分], types: ([作図], [見積もり]))[
  地球（質量 $M$、半径 $R$）と月（質量 $M \/ 81$、半径 $0.27 R$）が、中心どうしの距離 $60 R$ で止まっているとします（図1）。2つの中心を結ぶ直線の上だけを動く質量 $m$ の物体を考え、地球の中心からの距離を $x$ とします。物体が受けるのは2つの天体の引力だけとし、空気の抵抗、天体の自転、ほかの天体は考えません。

  本当の月は地球のまわりを回っているので、ここで求める速さは、実際の宇宙船の速さそのものではありません。2つの引力があるときのエネルギーの見方をつかむための、簡単な模型です。地球だけがあるときの地球の脱出速度を $v_"esc" = sqrt(2 G M \/ R) = 11.2$~km/s とします（$G$ は万有引力定数）。

  #zu([1], fig-em, [地球と月と、そのあいだの物体。赤い矢印は、物体が受ける2つの引力の向き。わかりやすくするため、天体の大きさと距離の割合は変えてある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　物体のポテンシャルエネルギー $U(x)$ を、それぞれの天体から限りなく遠いところを0の基準にして書きなさい。また、$U(x)$ が2つの天体のあいだで最も大きくなる位置を求め、$U(x)$ のグラフの形を描きなさい。],
    [(2)　地球の表面から打ち上げた物体が月に届くには、打ち上げの速さ $v_0$ がいくらより大きければよいですか。$v_"esc"$ より約何%小さいかを、1次の近似 $sqrt(1 - h) approx 1 - h \/ 2$ を使って見積もり、km/s でも答えなさい。],
    [(3)　(2) の最小の速さをごくわずかにこえた速さで打ち上げた物体が、月の表面に着くときの速さは、約何 km/s ですか。月だけがあるとしたときの、月の表面からの脱出速度とも比べなさい。],
    [(4)　月の表面から物体を打ち上げて、地球へ帰します。必要な速さはいくらですか。行きと帰りで必要な速さが大きく違う理由を、(1) のグラフを使って説明しなさい。],
  )
]
