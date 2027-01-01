#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題2.2・到達テスト2は真上に打ち上げた高さ、確認問題6.2(3)・6.3 は楕円の性質とエネルギーの式を示すところまで。ここは、その2つを使って、地表の2点を結ぶ軌道のうち速さが最小のものを焦点の位置で決め、向きと高さまで出し、平らな地面と円軌道の2つの極限を調べる。

// 図1：地球の断面。P から Q へ、中心角 2β だけ離れた点へ飛ぶ（β = 35° の、速さが最小の軌道で描く）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.9
  let be = 35deg
  let e = calc.cos(be) / (1 + calc.sin(be))
  let at(r, q) = (r * calc.sin(q), r * calc.cos(q)) // q は真上から右回りの角
  let rr(q) = R * calc.sin(be) / (1 - e * calc.cos(q))
  // 地球は上の半分だけを描く
  arc((0, 0), start: 0deg, stop: 180deg, radius: R, anchor: "origin", stroke: (paint: c.ink, thickness: 0.8pt), fill: c.gray-l)
  line((-R, 0), (R, 0), stroke: (paint: c.gray-l, thickness: 1.2pt))
  let P = at(R, -be)
  let Q = at(R, be)
  line((0, 0), P, stroke: (paint: c.sub, thickness: 0.6pt))
  line((0, 0), Q, stroke: (paint: c.sub, thickness: 0.6pt))
  content((-0.95, 1.1), anchor: "east", lab(size: 8pt, fill: c.sub)[$R$])
  arc((0, 0), start: 90deg - be, stop: 90deg + be, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0, 0.64), anchor: "south", lab(size: 8.5pt)[$2 beta$])
  // 飛ぶ道筋
  curve(q => at(rr(q * 1deg), q * 1deg), -35, 35, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  // P での水平線と速度
  let hz = (calc.cos(be), calc.sin(be)) // P での水平（Q の側）
  let up = (-calc.sin(be), calc.cos(be))
  let al = 45deg - be / 2
  let d = (calc.cos(al) * hz.at(0) + calc.sin(al) * up.at(0), calc.cos(al) * hz.at(1) + calc.sin(al) * up.at(1))
  line((P.at(0) - 0.55 * hz.at(0), P.at(1) - 0.55 * hz.at(1)), (P.at(0) + 1.25 * hz.at(0), P.at(1) + 1.25 * hz.at(1)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr(P, (P.at(0) + 1.15 * d.at(0), P.at(1) + 1.15 * d.at(1)))
  content((P.at(0) + 1.2 * d.at(0) - 0.05, P.at(1) + 1.2 * d.at(1)), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$v_0$])
  arc(P, start: be, stop: be + al, radius: 0.6, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((P.at(0) + 0.8 * calc.cos(be + al * 0.36), P.at(1) + 0.8 * calc.sin(be + al * 0.36)), anchor: "center", lab(size: 8.5pt)[$alpha$])
  // 最高点の高さ
  line(at(R, 0deg), at(rr(0deg), 0deg), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((0.08, (R + rr(0deg)) / 2), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$H$])
  circle(P, radius: 0.06, fill: c.red, stroke: none)
  circle(Q, radius: 0.06, fill: c.red, stroke: none)
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((P.at(0) - 0.12, P.at(1) + 0.02), anchor: "south-east", lab(size: 8.5pt)[P])
  content((Q.at(0) + 0.12, Q.at(1) + 0.02), anchor: "south-west", lab(size: 8.5pt)[Q])
  content((0, -0.1), anchor: "north", lab(size: 8.5pt)[O])
})

#problem([1], level: "hatten", title: [いちばん小さな速さで、遠くの街へ], fuda: "6-2, 6-5, 6-6, 2-1", time: [70分], types: ([長い計算],))[
  地球を、自転していない、半径 $R$、質量 $M$ の一様な球とみなします。地表の地点 P から荷物を打ち出して、地表の街 Q に落とします。地球の中心を O とし、OP と OQ のなす角を $2 beta$ とします（$0 < beta <= 90 degree$。図1）。

  打ち出したあとの荷物は、地球の引力だけを受けて飛びます。空気の抵抗とほかの天体の引力は無視し、途中でエンジンは使いません。荷物は地球よりずっと軽く、地球は動かないとします。長半径 $a$ の楕円の軌道について、次の2つは使ってかまいません。

  - 楕円の上のどの点でも、2つの焦点からの距離の和は $2 a$ です。
  - 質量 $m$ の物体の全エネルギーは $-G M m \/ (2 a)$ です。

  #zu([1], fig1, [地球の断面。P から打ち出した荷物が、中心角 $2 beta$ だけ離れた Q に落ちる。$alpha$ は、水平から上向きに測った打ち出しの角。$H$ は、最高点の地表からの高さ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　Q に届く軌道のうち、打ち出しの速さが最小のものを考えます。その軌道の長半径が $a = R (1 + sin beta) \/ 2$ であることを示しなさい。また、その最小の速さ $v_0$ は、脱出速度 $v_"esc" = sqrt(2 G M \/ R)$ の何倍ですか。$beta$ で表しなさい。],
    [(2)　(1) の軌道について、打ち出しの角 $alpha$ を $beta$ で、最高点の高さ $H$ を $R$ と $beta$ で表しなさい。また、$beta = 30 degree$ のときの $v_0$、$alpha$、$H$ を数値で求めなさい（$v_"esc" = 11.2$~km/s、$R = 6.37 times 10^6$~m、$sqrt(3) approx 1.73$）。],
    [(3)　重力が一様で平らな地面の上では、距離 $D$ だけ離れた点に最小の速さで届かせると、$v_0^2 = g D$、$alpha = 45 degree$、$H = D \/ 4$ となります。$beta$ が小さいとき、(1)(2) の答えがこの結果に近づくことを確かめなさい（$g = G M \/ R^2$）。また、$beta = 90 degree$ のときの軌道はどんな形ですか。街が遠くなるにつれて、$alpha$ と $H$ がどう変わるかを説明し、$H$ がいちばん大きくなる $beta$ を求めなさい。],
  )
]
