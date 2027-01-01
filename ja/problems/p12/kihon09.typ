#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「有効ポテンシャルで見る」と確認問題9.2 は、回る輪の上のビーズのつり合いと振動。ここは回る星の海の表面で、U_eff が等しい面の形から、赤道のふくらみを1次の近似で見積もり、残るずれの原因を考える。

// 図1：回る星の断面（ふくらみを大げさに描く）。点線は同じ中心の球
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.9
  let b = 1.45
  let st = (paint: c.sub, thickness: 0.5pt)
  circle((0, 0), radius: (a, b), fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((0, 0), radius: b, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  line((0, -b - 0.45), (0, b + 0.75), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  arc((0, b + 0.5), start: 200deg, stop: 520deg, radius: (0.35, 0.12), anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((0.45, b + 0.55), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$Omega$])
  let t = 38deg
  let p = (a * calc.cos(t), b * calc.sin(t))
  line((0, 0), p, stroke: (paint: c.ink, thickness: 0.8pt))
  line((0, p.at(1)), p, stroke: (paint: c.orange, thickness: 0.9pt))
  circle(p, radius: 0.07, fill: c.orange, stroke: none)
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((p.at(0) * 0.5 + 0.05, p.at(1) * 0.5 - 0.05), anchor: "north-west", lab(size: 8.5pt)[$r$])
  content((p.at(0) * 0.5, p.at(1) + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$s$])
  content((p.at(0) + 0.12, p.at(1) + 0.08), anchor: "west", lab(size: 8pt, fill: c.orange)[海水の小さな部分（質量 $m$）])
  circle((0, b), radius: 0.06, fill: c.blue, stroke: none)
  circle((a, 0), radius: 0.06, fill: c.blue, stroke: none)
  content((-0.12, b + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.blue)[極])
  content((a + 0.12, 0), anchor: "west", lab(size: 8pt, fill: c.blue)[赤道])
  content((-0.08, -0.05), anchor: "north-east", lab(size: 8pt, fill: c.sub)[中心])
})

#problem([9], level: "kihon", title: [回る星は、赤道でどれだけふくらむか], fuda: "12-9, 6-2", time: [20分], types: ([見積もり], [説明]))[
  質量 $M$ の星が、軸のまわりに一定の角速度 $Omega$ で回っています。星の表面は海におおわれ、海水は、星といっしょに回る座標系から見て止まっています（図1）。星の重力は、中心に全部の質量が集まったときと同じだとみなします（海水の重力も無視します）。海水の質量 $m$ の小さな部分について、中心からの距離を $r$、回転の軸からの距離を $s$ とします。回る座標系の座標を $(X, Y, Z)$（$Z$ 軸が回転の軸）とすると、ラグランジアンは次の式です。
  $ L = 1 / 2 m (dot(X)^2 + dot(Y)^2 + dot(Z)^2) + m Omega (X dot(Y) - Y dot(X)) + 1 / 2 m Omega^2 (X^2 + Y^2) + (G M m) / r $

  #zu([1], fig-k09, [回る星の断面。ふくらみは大げさに描いてある。点線は、極での半径と同じ半径の球。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　止まっている海水（$dot(X) = dot(Y) = dot(Z) = 0$）にはたらく重力と慣性力の合力が、次の $U_"eff"$ を使って $-nabla U_"eff"$ と書けることを示しなさい。また、止まっている海の表面では、どこでも $U_"eff"$ が等しい理由を説明しなさい。
      $ U_"eff" = -(G M m) / r - 1 / 2 m Omega^2 s^2 $],
    [(2)　極での半径を $R$、赤道での半径を $R + H$ とします。$H$ が $R$ よりずっと小さいとして、$H approx Omega^2 R^2 \/ (2 g)$ となることを示しなさい。$g = G M \/ R^2$ です。],
    [(3)　地球では $Omega = 7.3 times 10^(-5)$~rad/s、$R = 6.4 times 10^6$~m、$g = 9.8 space "m/s"^2$ です。$H$ を見積もりなさい。地球の赤道での半径を 6378 km、極での半径を 6357 km とすると、見積もりとどれだけ違いますか。違いの原因として考えられることを、この問題で使った仮定の中から挙げ、それを直すと $H$ が大きくなるか小さくなるかを答えなさい。],
  )
]
