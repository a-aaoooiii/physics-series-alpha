#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題2.1（ヨーヨー）は糸が鉛直、2.3 と到達テスト2(1) は糸のない坂。ここは、水平な床の上の糸巻きを斜めに引き、引く角で転がる向きが変わる境を、糸の力の作用線と接点の図で見抜く。

// 図1：糸巻き。外の半径 R = 1.3、軸の半径 r = 0.65、引く角 θ = 25°
#let fig-spool = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (R, r, th) = (1.3, 0.65, 25deg)
  line((-2.0, 0), (4.0, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  for i in range(0, 24) { line((-1.85 + 0.25 * i, 0), (-2.0 + 0.25 * i, -0.15), stroke: (paint: c.sub, thickness: 0.4pt)) }
  circle((0, R), radius: R, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.9pt))
  circle((0, R), radius: r, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  circle((0, R), radius: 0.05, fill: c.ink, stroke: none)
  content((0.08, R + 0.06), anchor: "south-west", lab(size: 8pt)[G])
  // 半径
  line((0, R), (R * calc.cos(150deg), R + R * calc.sin(150deg)), stroke: (paint: c.sub, thickness: 0.5pt))
  content((R * 0.78 * calc.cos(150deg), R + R * 0.78 * calc.sin(150deg) + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$R$])
  line((0, R), (r * calc.cos(210deg), R + r * calc.sin(210deg)), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.24, R - 0.2), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$r$])
  // 糸：軸の下側の点から、角 θ で
  let q = (r * calc.sin(th), R - r * calc.cos(th))
  let e = (q.at(0) + 2.3 * calc.cos(th), q.at(1) + 2.3 * calc.sin(th))
  line(q, e, stroke: (paint: c.orange, thickness: 0.9pt))
  arr(e, (e.at(0) + 0.9 * calc.cos(th), e.at(1) + 0.9 * calc.sin(th)), color: c.red, w: 1.2pt)
  content((e.at(0) + 0.9 * calc.cos(th) + 0.07, e.at(1) + 0.9 * calc.sin(th)), anchor: "west", lab(fill: c.red)[$F$])
  content((q.at(0) + 1.45, q.at(1) + 0.86), anchor: "south", lab(size: 8pt, fill: c.orange)[糸])
  // 角 θ
  let h = (q.at(0) + 1.45 * calc.cos(th), q.at(1) + 1.45 * calc.sin(th))
  line(h, (h.at(0) + 1.3, h.at(1)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  arc(h, start: 0deg, stop: th, radius: 0.75, anchor: "origin", stroke: (paint: c.ink, thickness: 0.5pt))
  content((h.at(0) + 0.98 * calc.cos(12deg), h.at(1) + 0.98 * calc.sin(12deg)), lab(size: 8.5pt)[$theta$])
  content((0, -0.22), anchor: "north", lab(size: 8pt)[接点 P])
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
})

#problem([2], level: "hyojun", title: [糸巻きは、引く向きしだいで前にも後ろにも転がる], display: [糸巻きは、引く向きしだいで\ 前にも後ろにも転がる], fuda: "7-2", time: [35分], types: ([作図], [説明]))[
  水平な床の上に、糸巻きが止まっています（図1）。床に触れる外側の円板の半径は $R$、糸を巻く軸の半径は $r$（$r < R$）、質量は $M$、重心の軸のまわりの慣性モーメントは $I_upright(G)$ です。軽い糸は、軸の#strong[下側]から出ています。糸を、水平から角 $theta$（$0 <= theta < 90 degree$）だけ上向きに、大きさ $F$ の力で右へ引きます。糸は十分に長く、引いているあいだ $theta$ と $F$ は変わらないとします。糸巻きは軸の向きを変えず、床から浮き上がりません。

  #zu([1], fig-spool, [糸巻きを横から見た図。糸は軸の下側から出ていて、水平から角 $theta$ だけ上向きに、力 $F$ で引く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　糸巻きが床の上をすべらないとき、右向きを正として、重心の加速度 $A$ を $F$、$theta$、$M$、$I_upright(G)$、$R$、$r$ で表しなさい。],
    [(2)　糸巻きが右へ転がるか左へ転がるかは、ある角 $theta_0$ を境に変わります。$cos theta_0$ を求めなさい。また、$theta$ が $theta_0$ より小さいとき、等しいとき、大きいときの、糸の力の作用線（力の向きに引いた直線）を図に描き、「作用線が接点 P のどちら側を通るか」で、転がる向きを言い当てられることを説明しなさい。],
    [(3)　$r = R \/ 2$ とします。$theta_0$ は何度ですか。また、糸を水平に引いてすべらずに転がるとき、糸を引く手の速さは、糸巻きの重心の速さの何倍ですか。糸は軸に巻き取られていきますか、ほどけていきますか。],
    [(4)　$r = R \/ 2$ で、$theta = theta_0$ に保ったまま、$F$ を0からゆっくり大きくしていくと、糸巻きは、はじめは止まったままです。床との静止摩擦係数を 0.40 とすると、$F$ が $M g$ の何倍をこえたところで、接点がすべり始めますか。$sqrt(3) approx 1.73$ とします。また、すべり始めると、糸巻きは時計回りと反時計回りのどちらに回り始めますか。],
  )
]
