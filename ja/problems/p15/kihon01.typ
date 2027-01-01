#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第1節の例題は原点のまわりを回る場の流線、よくある誤解は電気力線と電荷の道すじ。ここは「回る場＋一様な場」で、回る中心が床との接点に移ることを見つけ、場が時間とともに変わるので、流線と通り道がずれることを見る。

// 図1：床の上を右へ転がる車輪（半径 1.6 cm）。中心が原点 O
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.6
  line((-3.2, -R), (3.6, -R), stroke: (paint: c.ink, thickness: 1pt))
  for k in range(17) { line((-3.1 + 0.4 * k, -R), (-3.25 + 0.4 * k, -R - 0.15), stroke: (paint: c.sub, thickness: 0.4pt)) }
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1.1pt))
  line((-2.3, 0), (2.7, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -R - 0.3), (0, 2.35), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.41), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for (p, t, d, an) in (((0, 0), [O], (-0.1, -0.08), "north-east"), ((0, R), [A], (-0.1, 0.08), "south-east"), ((R, 0), [B], (0.1, 0.1), "south-west"), ((0, -R), [P], (0.12, -0.14), "north-west")) {
    circle(p, radius: 0.06, fill: c.ink, stroke: none)
    content((p.at(0) + d.at(0), p.at(1) + d.at(1)), anchor: an, lab(t))
  }
  // 半径
  line((0, 0), (R * calc.cos(140deg), R * calc.sin(140deg)), stroke: (paint: c.sub, thickness: 0.7pt))
  content((R * 0.52 * calc.cos(140deg) + 0.08, R * 0.52 * calc.sin(140deg) + 0.1), anchor: "south-west", lab(fill: c.sub)[$R$])
  // 回る向き
  arc((2.0 * calc.cos(75deg), 2.0 * calc.sin(75deg)), start: 75deg, stop: 35deg, radius: 2.0, stroke: (paint: c.blue, thickness: 1pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((2.1 * calc.cos(52deg), 2.1 * calc.sin(52deg)), anchor: "south-west", lab(fill: c.blue)[回る向き（角速度 $omega$）])
  content((3.5, -R + 0.08), anchor: "south-east", lab(size: 8pt)[床])
})

#problem([1], level: "kihon", title: [転がる車輪の、速度の場], fuda: "15-1, 7-2", time: [20分], types: ([作図], [説明]))[
  半径 $R$ の車輪が、水平な床の上を、すべらずに右へ転がっています。中心の速さは一定です。ある瞬間の中心の位置を原点 O とし、右向きに $x$ 軸、上向きに $y$ 軸をとります（図1）。この瞬間、車輪の上の点 $(x, y)$ の速度は
  $ bold(v) = (V + omega y, thin -omega x, thin 0), quad V = omega R $
  です。$V$ は中心の速さ、$omega$ は回る角速度の大きさです（この式は使ってかまいません）。車輪の各点に1本ずつ速度が決まっているので、これは車輪の上のベクトル場です。

  #zu([1], fig-k01, [床の上を右へ転がる車輪。A は上端、B は前の端、P は床との接点。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　中心 O、上端 A$(0, R)$、前の端 B$(R, 0)$、接点 P$(0, -R)$ での $bold(v)$ と、その大きさを求めなさい。O、A、B での $bold(v)$ を、長さの比を正しくして、図に矢印で描きなさい。],
    [(2)　$bold(v)$ を $omega$ でくくって書き直し、この瞬間に速度が0の点は P だけであることを示しなさい。また、流線が P を中心とする円（車輪の中に入る部分）であることと、速さが P からの距離の $omega$ 倍であることを示しなさい。],
    [(3)　車輪のふちに印をつけます。車輪が1周まわるあいだに、印は右へどれだけ進みますか。印がいちばん高いとき、床からの高さはいくらですか。この2つから、印の通り道は P を中心とする円ではないことを言いなさい。また、流線と通り道が違う理由を説明しなさい。],
  )
]
