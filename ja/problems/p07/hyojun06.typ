#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「回る円板の上をすべる物体」・確認問題7.4 は中心からすべらせ、例題「落とした物体は東へずれる」・確認問題8.3 は地上で落とす。ここは輪の内側の床へ落とし、慣性系での正確な幾何の答えと、コリオリ力から出す近似の答えを比べ、地上とずれの向きが逆になる理由を問う。

// 図1：回る輪。h は大きく描いてある（h/R = 0.2）
#let fig-station = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.1
  let P = (0, -0.8 * R)
  circle((0, 0), radius: R + 0.14, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.6pt))
  circle((0, 0), radius: R, fill: white, stroke: (paint: c.ink, thickness: 1.1pt))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0.1, 0.05), anchor: "south-west", lab(size: 8pt)[回転の軸 O])
  // 半径
  line((0, 0), (R * calc.cos(200deg), R * calc.sin(200deg)), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-1.0, -0.28), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$R$])
  // 物体と真下の床
  circle(P, radius: 0.09, fill: c.orange, stroke: none)
  content((0.16, P.at(1) + 0.04), anchor: "west", lab(size: 8pt, fill: c.orange)[物体])
  line((0, P.at(1) - 0.1), (0, -R), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-0.28, P.at(1)), (-0.28, -R + 0.02), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content((-0.36, P.at(1) - 0.2), anchor: "east", lab(size: 8.5pt)[$h$])
  content((0, -R - 0.22), anchor: "north", lab(size: 8pt)[真下の床の点])
  // 回る向き
  arc((0, 0), start: -35deg, stop: 25deg, radius: R + 0.42, anchor: "origin", stroke: (paint: c.blue, thickness: 1pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((R + 0.52, -0.1), anchor: "west", lab(size: 8.5pt, fill: c.blue)[角速度 $omega$])
})

#problem([6], level: "hyojun", title: [回る宇宙ステーションの中で、物を落とす], fuda: "7-5, 7-7, 7-8, 2-4", time: [40分], types: ([見積もり],))[
  重力がはたらかない宇宙空間に、半径 $R = 100$~m の輪の形をした宇宙ステーションがあります（図1）。輪は、中心を通り輪の面に垂直な軸 O のまわりに、一定の角速度 $omega$ で回っています。人は、輪の内側の縁を床にして立ちます。$omega$ は、床の上での遠心力による加速度の大きさが $g = 9.8 space "m/s"^2$ になるように選んであります。

  床から高さ $h = 2.0$~m のところで（軸からの距離は $R - h$）、物体を、ステーションに対して静かにはなします。空気の影響は無視します。

  #zu([1], fig-station, [回る宇宙ステーション。人にとっての「下」は、軸から遠ざかる向き。高さ $h$ は、実際の割合よりずっと大きく描いてある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$omega$ を求めなさい（$sqrt(0.098) approx 0.313$）。また、慣性系から見ると、物体は、はなされたあとどのような運動をしますか。$cos beta = (R - h) \/ R$ となる角 $beta$ を使って、床に届くまでの時間を $beta$ と $omega$ で表し、値を求めなさい。$beta approx 0.200335$、$tan beta approx 0.203059$ です。],
    [(2)　はじめに物体の真下にあった床の点から見て、物体は、床に沿ってどちら向きに、どれだけ離れた点に届きますか。$R$ と $beta$ で表し、値を求めなさい。],
    [(3)　$h$ が $R$ に比べてとても小さいとき、(2) のずれを、$beta$ のテイラー展開を使って近似しなさい。答えは、$omega$、$g$ と、$t_0 = sqrt(2 h \/ g)$ で表すこと。その値を (2) の値と比べなさい。],
    [(4)　(3) の近似式を、こんどは、ステーションといっしょに回る座標系で、コリオリ力から導きなさい。また、地球の上で物体を落とすと、自転の向き（東）へずれます。ステーションの中では、ずれの向きが逆になる理由を説明しなさい。],
  )
]
