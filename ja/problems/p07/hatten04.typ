#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第10節 ステップ1〜3は、最も近い点から角を測り、1つの衝突径数の軌道から散乱角を出す。例題「金の原子核による α 粒子の散乱」と確認問題10.3 は、正面衝突の距離と散乱角の割合（例題で求めた κ/E の値は、(3) の問題文で与える）。ここは来る向きから角を測って軌道を解き直し、衝突径数をすべて動かして、どの軌道も入れない領域の形と太さを求める。

// 図1：O から見て、粒子の来る向き（左）から測った角 ψ、距離 r、衝突径数 b。軌道は b = 1.2、κ/E = 1 の式から描く
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sc = 1.0
  let b = 1.2
  let u(t) = calc.sin(t) / b - 0.5 / (b * b) * (1 - calc.cos(t))
  let P(t) = (-calc.cos(t) / u(t) * sc, calc.sin(t) / u(t) * sc)
  let st = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  line((-4.6, 0), (3.0, 0), stroke: st)
  line((-4.6, b * sc), (1.2, b * sc), stroke: st)
  curve(P, 14.9deg, 114deg, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  let t1 = 62deg
  line((0, 0), P(t1), stroke: (paint: c.ink, thickness: 0.8pt))
  circle(P(t1), radius: 0.07, fill: c.blue, stroke: none)
  content((P(t1).at(0) / 2 + 0.12, P(t1).at(1) / 2 + 0.05), anchor: "west", lab(size: 8.5pt)[$r$])
  arc((0, 0), start: 180deg, stop: 180deg - t1, radius: 0.6, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((-0.66, 0.36), anchor: "east", lab(size: 8.5pt)[$psi$])
  circle((0, 0), radius: 0.09, fill: c.red, stroke: none)
  content((0.1, -0.12), anchor: "north-west", lab(size: 8.5pt, fill: c.red)[O（原子核）])
  line((-3.9, 0.03), (-3.9, b * sc - 0.03), stroke: (paint: c.orange, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content((-4.0, b / 2), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$b$])
  arr((-3.4, 1.55), (-2.6, 1.55), color: c.blue, w: 1.1pt)
  content((-3.0, 1.63), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$v_0$])
})

#problem([4], level: "hatten", title: [α 粒子が、けっして入れない領域], fuda: "7-9, 7-10, 6-6", time: [75分], types: ([長い計算], [作図]))[
  止まった原子核 O に向かって、質量 $m$、運動エネルギー $E$（遠くでの速さ $v_0$）の α 粒子の広いビームが、一方向からやってきます。粒子は O から、反発するクーロン力 $kappa \/ r^2$（$kappa > 0$、$r$ は O からの距離）だけを受けるとし、電子の影響と、粒子どうしの力は無視します。

  1つの粒子の衝突径数を $b > 0$ とし、O から見た粒子の向きを、粒子が来る向きから測った角 $psi$ で表します（図1）。粒子は、$psi = 0$ の向きの遠くから近づき、$psi$ を増やしながら O のまわりを進みます。角運動量の大きさを $L$ とすると、$u = 1 \/ r$ は、$psi$ の関数として、次の2つの式を満たします。これらは使ってよいものとします。
  $ (dif^2 u) / (dif psi^2) + u = -(m kappa) / L^2, quad (dif r) / (dif t) = -L / m (dif u) / (dif psi) $

  #zu([1], fig1, [原子核 O に近づく α 粒子の軌道（青）。$psi$ は、粒子が来る向き（左）から測った角。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　衝突径数が $b$ の粒子の軌道が、次の式で表されることを示しなさい。
      $ 1 / r = (sin psi) / b - kappa / (2 E b^2) (1 - cos psi) $],
    [(2)　角 $psi$（$0 < psi < pi$）を1つ決めて、$b$ をいろいろに変えます。このとき、$r$ がそれより小さくなれない限界の距離を、$psi$ の関数として求めなさい。ビームのどの粒子も入れない領域の境は、どんな形の面ですか。その断面を、いくつかの軌道とともに描きなさい。また、O を通りビームの向きに平行な直線を「軸」と呼びます。境の外側にあって、軸の上にない点には、衝突径数の異なる軌道がいくつ通りますか。],
    [(3)　金の原子核に $E = 8.0 times 10^(-13)$~J の α 粒子を当てると、$kappa \/ E = 4.56 times 10^(-14)$~m です。O から境までの距離を、真横（$psi = pi \/ 2$）で求めなさい。また、O の後ろ、$1.0 times 10^(-10)$~m（原子の半径くらい）離れたところで、粒子が来ない「影」の半径を求めなさい。影が、正面（$psi = 0$）で近づける距離よりずっと太くなる理由を説明しなさい。],
  )
]
