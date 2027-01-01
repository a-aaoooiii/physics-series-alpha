#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節 ステップ5・図9.3(c)・到達テスト8(4) は、軸の先がとがった道筋を描くことを言葉で説明するだけ。確認問題9.2・到達テスト8(2) は、傾きが一定の歳差。ここは、静かにはなしたこまの沈む深さと道筋を式で求め、傾き一定の歳差の速さが平均として出ることを示す。

// 図1：O で支えたこま。軸は鉛直上向きから θ
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 33deg
  let u = (calc.sin(th), calc.cos(th))
  let v = (calc.cos(th), -calc.sin(th))
  let at(a, b) = (a * u.at(0) + b * v.at(0), a * u.at(1) + b * v.at(1))
  line((0, 0), (-0.28, -0.5), (0.28, -0.5), close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  line((-0.65, -0.5), (0.5, -0.5), stroke: (paint: c.sub, thickness: 1.1pt))
  line((0, 0), (0, 2.95), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((0, 3.0), anchor: "south", lab(size: 8.5pt, fill: c.sub)[鉛直上向き])
  // 円板（横から見た形）と軸
  line(at(0, 0), at(3.0, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  line(at(1.45, -0.85), at(1.45, 0.85), at(1.75, 0.85), at(1.75, -0.85), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  line(at(1.45, 0), at(1.75, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  circle(at(1.6, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((-0.12, 0.02), anchor: "east", lab(size: 8.5pt)[O])
  // θ
  arc((0, 0), start: 90deg, stop: 90deg - th, radius: 0.85, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((0.28, 0.98), anchor: "south", lab(size: 8.5pt, fill: c.red)[$theta$])
  // d
  let dt = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line(at(0, 0.12), at(0, 1.1), stroke: dt)
  line(at(1.6, 0.92), at(1.6, 1.1), stroke: dt)
  line(at(0, 1.05), at(1.6, 1.05), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content(at(0.8, 1.13), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$d$])
  // 重力
  let g0 = at(1.6, 0)
  arr(g0, (g0.at(0), g0.at(1) - 0.95), color: c.orange, w: 1.3pt)
  content((g0.at(0) + 0.08, g0.at(1) - 0.8), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$M g$])
  // 自転の向き
  content(at(3.08, 0), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[軸の先])
})

#problem([4], level: "hatten", title: [手を放したこまは、サイクロイドを描く], fuda: "13-3, 13-4, 13-9, 12-4", time: [75分], types: ([長い計算],))[
  軸のまわりに対称なこまを、軸の上の点 O を動かないように支えて、一様な重力のもとで回します（図1）。こまの質量を $M$、O から重心までの距離を $d$、O を通る軸のまわりの慣性モーメントを、こまの軸のまわりで $I_3$、それに垂直な軸のまわりで $I_1$ とします。摩擦は無視します。

  #zu([1], fig1, [O で支えたこま。$theta$ は、鉛直上向きからこまの軸までの角。])

  向きはオイラー角 $(phi, theta, psi)$ で表します。次のことは使ってかまいません。角速度の、こまの軸の向きの成分は $omega_3 = dot(psi) + dot(phi) cos theta$ で、軸に垂直な成分の大きさの2乗は $dot(theta)^2 + dot(phi)^2 sin^2 theta$ です。

  軸のまわりに速さ $omega_3 > 0$ で回っているこまの軸を、傾き $theta_1$（$0 < theta_1 < 90 degree$）で手で止めておき、時刻0に静かにはなします。はなした瞬間は $dot(theta) = 0$、$dot(phi) = 0$、$phi = 0$ です。$p = I_3 omega_3$、重力加速度を $g$ とします。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　軸は、いったん沈んでから、またもどります。いちばん沈んだときの傾き $theta_2$ を決める式を、近似を使わずに求めなさい。$theta_1 = 60 degree$、$p^2 = 4 I_1 M g d$ のとき、$theta_2$ は何度ですか。],
    [(2)　$I_1 M g d$ が $p^2$ よりずっと小さいとき（速いこま）は、傾きの変化が小さくなります。このときの $theta (t)$ と $phi (t)$ を求め、軸の先が描く道筋がサイクロイドになることを示しなさい。小さい項を落とすときは、落としてよい理由を書きなさい。],
    [(3)　$M = 0.20$~kg、$d = 0.050$~m、$I_3 = 4.0 times 10^(-4) "kg" dot "m"^2$、$I_1 = 7.0 times 10^(-4) "kg" dot "m"^2$、$omega_3 = 250$~rad/s、$theta_1 = 30 degree$、$g = 9.8 space "m/s"^2$ とします。沈む角度、1秒あたりに上下する回数、軸が首を振る平均の角速度を求めなさい。平均の角速度を、傾きが一定の歳差運動の角速度 $M g d \/ p$ と比べなさい。また、沈んで失ったポテンシャルエネルギーはどこへ行ったかを答え、このこまが、目には倒れずに首を振るだけに見える理由を説明しなさい。],
  )
]
