#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題11.3と入口テスト4は、力 −kr を初めから与えて運動やエネルギーを調べる。ここは、ばねの長さを2変数の1次の近似で展開し、ばねの並べ方から −(3/2)kr を導く。並べ方が悪いと、ずらした向きへまっすぐ戻らないことも示す。

// ばねの折れ線（P から Q へ）
#let spring(P, Q, n: 9, a: 0.11, color: c.blue, lead: 0.28) = {
  let (dx, dy) = (Q.at(0) - P.at(0), Q.at(1) - P.at(1))
  let L = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / L, dy / L)
  let at(s, h) = (P.at(0) + ux * s - uy * h, P.at(1) + uy * s + ux * h)
  let pts = (at(0, 0), at(lead, 0))
  let w = (L - 2 * lead) / n
  for i in range(n) { pts.push(at(lead + w * (i + 0.5), if calc.rem(i, 2) == 0 { a } else { -a })) }
  pts.push(at(L - lead, 0))
  pts.push(at(L, 0))
  cetz.draw.line(..pts, stroke: (paint: color, thickness: 0.8pt))
}

// 図1：真上から見た3本のばね（0°、120°、240°）
#let fig-three = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 2.15
  let pt(r, a) = (r * calc.cos(a), r * calc.sin(a))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.0, 0), (l + 0.95, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.1), (0, 2.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((l + 1.0, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.3), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for a in (0deg, 120deg, 240deg) {
    let Q = pt(l, a)
    spring((0, 0), Q)
    // 壁（ばねに垂直な短い線と斜線）
    let (tx, ty) = (-calc.sin(a), calc.cos(a))
    line((Q.at(0) - 0.32 * tx, Q.at(1) - 0.32 * ty), (Q.at(0) + 0.32 * tx, Q.at(1) + 0.32 * ty), stroke: (paint: c.sub, thickness: 1.3pt))
    for k in (-0.24, -0.08, 0.08, 0.24) {
      let B = (Q.at(0) + k * tx, Q.at(1) + k * ty)
      line(B, (B.at(0) + 0.14 * calc.cos(a) - 0.08 * tx, B.at(1) + 0.14 * calc.sin(a) - 0.08 * ty), stroke: (paint: c.sub, thickness: 0.5pt))
    }
  }
  arc((0, 0), start: 0deg, stop: 120deg, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content(pt(0.62, 62deg), anchor: "south-west", lab(size: 8pt)[$120 degree$])
  content((1.15, -0.2), anchor: "north", lab(fill: c.blue)[$k$、長さ $ell$])
  circle((0, 0), radius: 0.15, fill: c.orange, stroke: none)
  content((-0.42, -0.24), anchor: "east", lab(fill: c.orange)[物体 $m$])
})

#problem([8], level: "hyojun", title: [3本のばねで支えた物体のゆれ], fuda: "4-2, 4-6, 4-7, 4-10", time: [45分], types: ([長い計算],))[
  なめらかで水平な面の上に、質量 $m$ の小さな物体があり、面の上だけを動きます。原点から、単位ベクトル $hat(bold(n))$ の向きに距離 $ell$ だけ離れた壁の点と物体を、ばね定数 $k$、自然の長さ $ell$ の軽いばねでつなぎます。物体が原点にあるとき、ばねはちょうど自然の長さです。ばねは、両端で自由に向きを変えられ、伸びても縮んでもまっすぐなままとします。物体の位置を $bold(r) = (x, y)$ とし、ずれの大きさ $abs(bold(r))$ は $ell$ よりずっと小さいとします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　物体がばね1本から受ける力 $bold(F)$ が、$x$、$y$ の1次まで $bold(F) approx -k (hat(bold(n)) dot bold(r)) hat(bold(n))$ と書けることを、多変数の1次の近似を使って示しなさい。],
    [(2)　$hat(bold(n)) = (cos phi, sin phi)$ として、(1) の力の $partial F_x \/ partial y$ と $partial F_y \/ partial x$ を求めなさい。また、「物体を $x$ の向きに 1 mm ずらしたときの、力の $y$ 成分」と「$y$ の向きに 1 mm ずらしたときの、力の $x$ 成分」が、このようなばねを何本つないでも等しい理由を説明しなさい。],
    [(3)　同じばね3本を、$phi = 0 degree$、$120 degree$、$240 degree$ の向きにつなぎます（図1）。合力を $x$、$y$ の1次まで求め、ポテンシャルエネルギー $U$ を求めなさい。物体を原点から少しずらして静かに放すと、どのように動きますか。$k = 40$~N/m、$m = 0.60$~kg のときの、角振動数と周期も求めなさい（$pi = 3.14$）。],
    [(4)　ばねを $phi = 0 degree$ と $60 degree$ の2本だけにして、物体を $x$ の向きに小さな距離 $delta$ だけずらし、静かに放します。物体が動き出す向きは、原点へ向かう向きから何度それていますか（$tan 19 degree = 0.344$）。3本のときと違って原点へまっすぐ向かわない理由を、力の矢印の図で説明しなさい。],
  )

  #zu([1], fig-three, [真上から見た、(3) のばねの並べ方。物体が原点にあるとき、どのばねも自然の長さ $ell$。])
]
