#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題6.2 は、一定の歳差で回るこまの角速度の成分を計算する。ここは「自分の軸のまわりに回らない」（ω3 = 0）を条件にして、軸が元の向きにもどっても物体の向きがもどらないことを求め、第7巻のフーコーの振り子を力を使わずに導き直す。

// 空間の点 (x, y, z) を、斜めから見た平面の点に写す（x 軸は手前の左下へ。本編 第6節の図と同じ向き）
#let P3(v, s: 1.0) = (s * (v.at(1) - 0.5 * v.at(0)), s * (v.at(2) - 0.3 * v.at(0)))

// 図1：(a) 棒の先が、球面の上を z → x → y → z とたどる道。(b) 傾き θ0 を保って1周する軸
#let fig-paths = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 1.9
  let Q(v) = P3(v, s: S)
  let axes = {
    for (a, nm) in (((1.35, 0, 0), [$x$]), ((0, 1.3, 0), [$y$]), ((0, 0, 1.3), [$z$])) {
      line(Q((0, 0, 0)), Q(a), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
      content(Q(a.map(t => t * 1.1)), lab(size: 8pt, fill: c.sub, nm))
    }
  }
  // (a)
  axes
  let arc3(f, col) = {
    let pts = range(0, 25).map(i => Q(f(90deg * i / 24)))
    line(..pts, stroke: (paint: col, thickness: 1.2pt))
    line(Q(f(48deg)), Q(f(52deg)), stroke: (paint: col, thickness: 1.2pt), mark: (end: "stealth", fill: col, scale: 0.6))
  }
  arc3(q => (calc.sin(q), 0, calc.cos(q)), c.blue)
  arc3(q => (calc.cos(q), calc.sin(q), 0), c.blue)
  arc3(q => (0, calc.cos(q), calc.sin(q)), c.blue)
  arr(Q((0, 0, 0)), Q((0, 0, 0.98)), color: c.orange, w: 1.6pt)
  circle(Q((0, 0, 0)), radius: 0.05, fill: c.ink, stroke: none)
  content((Q((0, 0, 0)).at(0) + 0.1, Q((0, 0, 0)).at(1) - 0.06), anchor: "north-west", lab(size: 8pt)[O])
  content(Q((0.7, 0, 0.9)), anchor: "east", lab(size: 8pt, fill: c.blue)[①])
  content(Q((0.95, 0.75, 0)), anchor: "north", lab(size: 8pt, fill: c.blue)[②])
  content(Q((0, 0.8, 0.85)), anchor: "west", lab(size: 8pt, fill: c.blue)[③])
  content((0.6, -1.35), anchor: "north", lab(size: 8.5pt)[(a) (1) の棒の先がたどる道])
  // (b)
  group({
    translate((6.6, 0))
    let th = 50deg
    let R(q) = (calc.sin(th) * calc.sin(q), -calc.sin(th) * calc.cos(q), calc.cos(th))
    line(Q((0, 0, 0)), Q((0, 0, 1.3)), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content(Q((0, 0, 1.42)), lab(size: 8pt, fill: c.sub)[$z$])
    line(..range(0, 73).map(i => Q(R(5deg * i))), stroke: (paint: c.blue, thickness: 1.1pt))
    line(Q(R(0deg)), Q(R(4deg)), stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
    let q0 = 155deg
    arr(Q((0, 0, 0)), Q(R(q0)), color: c.orange, w: 1.6pt)
    let pe = Q(R(q0))
    content((pe.at(0) + 0.12, pe.at(1) - 0.16), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$bold(e)_3$])
    line(Q((0, 0, 0)), Q(R(q0 + 180deg)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    // θ0 の弧（z 軸から e3 へ）
    line(..range(0, 13).map(i => { let t = th * i / 12; let n = R(q0); Q((0.42 * calc.sin(t) * calc.sin(q0), -0.42 * calc.sin(t) * calc.cos(q0), 0.42 * calc.cos(t))) }), stroke: (paint: c.ink, thickness: 0.7pt))
    let t2 = th * 0.55
    content(Q((0.62 * calc.sin(t2) * calc.sin(q0), -0.62 * calc.sin(t2) * calc.cos(q0), 0.62 * calc.cos(t2))), anchor: "south-west", padding: 0.01, lab(size: 8pt)[$theta_0$])
    circle(Q((0, 0, 0)), radius: 0.05, fill: c.ink, stroke: none)
    content((0.1, -0.06), anchor: "north-west", lab(size: 8pt)[O])
    content((0, -1.35), anchor: "north", lab(size: 8.5pt)[(b) 傾きを保って1周する軸])
  })
})

#problem([5], level: "hyojun", title: [ひねらずに1周しても、向きは元にもどらない], fuda: "13-6, 7-8", time: [35分], types: ([作図], [説明]))[
  点 O を止めて動く剛体があり、物体に固定した3本の軸を $bold(e)_1$、$bold(e)_2$、$bold(e)_3$ とします。たとえば、面に絵のかいてある細長い棒の、長い向きを $bold(e)_3$ とします。この問題では、角速度の $bold(e)_3$ の向きの成分 $omega_3$ がいつも0であるように動かすことを、「#strong[ひねらずに]動かす」と言います。オイラー角 $(phi, theta, psi)$ では、向きは $R = R_z (phi) R_x (theta) R_z (psi)$、$omega_3 = dot(phi) cos theta + dot(psi)$ です。

  #zu([1], fig-paths, [(a) 棒の先は、球面の上を $z$ 軸、$x$ 軸、$y$ 軸、$z$ 軸の順にたどる。(b) $bold(e)_3$ が $z$ 軸からの傾き $theta_0$ を保って、$z$ 軸のまわりを1周する。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　はじめ、$bold(e)_1$、$bold(e)_2$、$bold(e)_3$ は空間の軸 $x$、$y$、$z$ とそろっています。空間に固定した軸のまわりの $90 degree$ の回転を、① $y$ 軸、② $z$ 軸、③ $x$ 軸の順に行います（図1(a)）。どの回転も、ひねらない動きであることを確かめなさい。また、それぞれの回転のあとの3本の軸の向きを図に描き、最後の向きが、はじめの向きとどう違うかを答えなさい。],
    [(2)　$theta$ を $theta_0$（$0 < theta_0 < pi$）に保ち、$phi$ を0から $2 pi$ まで増やして、$bold(e)_3$ を $z$ 軸のまわりに1周させます（図1(b)）。ひねらずに動かすとき、1周のあとの物体は、はじめの向きから、どの軸のまわりに、どれだけ回った向きになっていますか。],
    [(3)　1点 O から見た向きの範囲が、O を中心とする半径 $r$ の球面から切り取る面積を $S$ とすると、その範囲の立体角は $S \/ r^2$ です。(2) の回った角が、$bold(e)_3$ の囲む円錐の立体角に等しいことを示しなさい。$theta_0 = 60 degree$ のとき、回った角は何度ですか。(1) の結果も、立体角と比べなさい。],
    [(4)　地球の自転の角速度を $Omega$ とします。北緯 $lambda$ の地点の鉛直上向きを $bold(e)_3$ にとると、$bold(e)_3$ は、地球の自転軸（$z$ 軸）からの傾き $theta_0 = 90 degree - lambda$ を保って、$dot(phi) = Omega$ で回ります。この地点につるした長い振り子の振動面は、鉛直な軸のまわりにひねる力を受けないので、慣性系から見て、ひねらずに運ばれるとします。地面から見た振動面の動きを答えなさい。],
  )
]
