#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題8.2 は表面の電荷の合計と双極子モーメント、8.3 は半球にはたらく力を、表面の積分で求める。ここは表面の積分を「遠くで、どんな太さの束だったか」に読みかえる。赤道の面の流束で流線の通り道を決め、図8.1 のような流線を自分で正しく描く。

// 図1：球（断面）と、左の遠くから来る流線。s∞ は遠くでの軸からの距離。赤道の面は z = 0
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.05
  line((-4.6, 0), (4.4, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, 0), (0, 2.75), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((0.1, 2.72), anchor: "west", lab(size: 8pt)[赤道の面（$z = 0$）])
  circle((0, 0), radius: R, fill: luma(228), stroke: (paint: c.ink, thickness: 0.8pt))
  line((0, 0), (R * calc.cos(35deg), R * calc.sin(35deg)), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.52, 0.18), anchor: "north-west", lab(size: 8pt)[$R$])
  for y in (0.55, 1.15, 1.75, 2.35) { arr((-4.4, y), (-3.55, y), color: c.orange, w: 1pt, s: 0.45) }
  content((-4.5, 2.62), anchor: "west", lab(fill: c.orange)[$bold(E)_0$])
  line((-3.2, 0.04), (-3.2, 1.75), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  line((-3.55, 1.75), (-3.0, 1.75), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dotted"))
  content((-3.1, 0.9), anchor: "west", lab(size: 8pt)[$s_infinity$])
  line((-1.4, 0.04), (-1.4, 1.95), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  line((-1.55, 1.95), (0, 1.95), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dotted"))
  content((-1.5, 1.1), anchor: "east", lab(size: 8pt)[$S$])
  circle((0, 1.95), radius: 0.05, fill: c.orange, stroke: none)
  content((0.1, 1.95), anchor: "west", lab(size: 8pt)[流線が通る点])
})

#problem([10], level: "kihon", title: [導体球に吸いこまれる流線の束], fuda: "18-8", time: [20分], types: ([作図],))[
  $z$ の向きの一様な電場 $E_0 bold(e)_z$（$E_0 > 0$）の中に、半径 $R$、全電荷0の導体球を、中心を原点に合わせて置きます。中心からの距離を $r$、$z$ 軸からの角を $theta$ とすると、球の外の電場の成分は
  $ E_r = E_0 (1 + (2 R^3) / r^3) cos theta, quad E_theta = -E_0 (1 - R^3 / r^3) sin theta $
  です。このことは使ってかまいません。赤道の面 $z = 0$（$theta = 90 degree$）では、電場は $z$ の向きで、$z$ 軸からの距離を $s$ とすると $E_z = E_0 (1 - R^3 \/ s^3)$ です。

  電場の流線は、$z < 0$ の遠くから、$z$ 軸に平行にやってきます。遠くで $z$ 軸からの距離が $s_infinity$ だった流線に注目します（図1）。

  #zu([1], fig-k10, [一様な電場の中の導体球（$z$ 軸を含む断面）。左の遠くで軸から $s_infinity$ の距離にあった流線が、球に入るか、赤道の面を通りぬける。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$z < 0$ の側の半球の表面に入る、電場の流束の大きさを求めなさい。これは、球がないときに半径 $R$ の円板（$z$ 軸に垂直）を通る流束の何倍ですか。],
    [(2)　球に入る流線の束は、遠くでは、$z$ 軸を中心とする半径いくらの束でしたか。また、$s_infinity$ がその半径より小さい流線が、球の表面に着く点の、$z$ 軸からの距離を求めなさい。],
    [(3)　球に入らない流線が、赤道の面を、$z$ 軸からの距離 $S$（$S >= R$）の点で通るとします。$s_infinity^2 = S^2 + 2 R^3 \/ S$ であることを示し、$S = R$ のとき (2) の束の半径と合うことを確かめなさい。また、$s_infinity = 0$、$(sqrt(3) \/ 2) R$、$sqrt(3) R$、$sqrt(5) R$ の4本の流線を、図1のような断面の上半分に、$z < 0$ から $z > 0$ まで描きなさい（球の表面で終わる流線は、$z > 0$ の側の表面から出ていく続きの流線も描きます）。],
  )
]
