#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題9.2・到達テスト8(2) は、傾き60°で2つの歳差の速さを求めて近似と比べ、確認問題9.3 は鉛直に立ったこまの安定を調べる。ここは軸が水平の特別な傾きで、2次方程式が1次になり近似がちょうど正しくなる理由と、そのまわりの章動の角振動数を求める。

// 図1：柱の上の点 O で軸の端を支えた、軸が水平のこま（横から見た図）
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 柱
  line((-1.3, -2.0), (3.6, -2.0), stroke: (paint: c.ink, thickness: 0.9pt))
  line((-0.35, -2.0), (0, -0.05), (0.35, -2.0), close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  // 鉛直な軸
  line((0, 0), (0, 1.75), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  // こまの軸と円板
  line((0, 0), (2.6, 0), stroke: (paint: c.ink, thickness: 1.6pt))
  rect((1.68, -1.0), (1.92, 1.0), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt), radius: 1pt)
  arr((2.6, 0), (3.5, 0), color: c.blue, w: 1.2pt)
  content((3.58, 0), anchor: "west", lab(fill: c.blue)[$bold(e)_3$])
  line(..range(0, 25).map(i => { let t = 60deg - 250deg * i / 24; (2.35 + 0.12 * calc.cos(t), 0.33 * calc.sin(t)) }), stroke: (paint: c.blue, thickness: 0.8pt), mark: (end: "stealth", fill: c.blue, scale: 0.35))
  content((2.42, 0.36), anchor: "south", lab(size: 8pt, fill: c.blue)[$omega_3$])
  // O と重心
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((-0.12, 0.02), anchor: "east", lab(size: 8pt)[O])
  circle((1.8, 0), radius: 0.06, fill: c.ink, stroke: none)
  arr((1.8, 0), (1.8, -1.55), color: c.red, w: 1pt)
  content((1.9, -1.4), anchor: "west", lab(fill: c.red)[$M g$])
  // d
  arr((0.05, -0.32), (1.62, -0.32), color: c.sub, w: 0.5pt, s: 0.35)
  arr((1.62, -0.32), (0.05, -0.32), color: c.sub, w: 0.5pt, s: 0.35)
  content((0.85, -0.38), anchor: "north", lab(fill: c.sub)[$d$])
  // θ
  arc((0, 0), start: 90deg, stop: 0deg, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.42, 0.42), anchor: "south-west", lab(size: 8pt)[$theta$])
  // 歳差
  line(..range(0, 25).map(i => { let t = 200deg + 250deg * i / 24; (0.42 * calc.cos(t), 1.3 + 0.11 * calc.sin(t)) }), stroke: (paint: c.green, thickness: 0.9pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
  content((0.52, 1.32), anchor: "west", lab(fill: c.green)[$dot(phi)$])
})

#problem([10], level: "kihon", title: [軸が水平のこま：近似がちょうど正しい傾き], fuda: "13-9", time: [20分], types: ([説明],))[
  軸のまわりに対称なこま（質量 $M$）の軸の端を、柱の上の点 O で支え、軸を水平にして回します（図1）。O は止まっていて、こまは O のまわりに自由に向きを変えられます。O から重心までの距離を $d$、軸のまわりの慣性モーメントを $I_3$、O を通り軸に垂直な軸のまわりの慣性モーメントを $I_1$ とします。摩擦と空気の抵抗は無視します。

  #zu([1], fig-k10, [柱の上の点 O で支えた、軸が水平のこま。軸 $bold(e)_3$（青）は、鉛直上向き（$z$）から角 $theta = 90 degree$ 傾いている。])

  軸の傾きを $theta$（鉛直上向きから測る）、鉛直な軸のまわりの角を $phi$、こまの角速度の軸の向きの成分を $omega_3 > 0$ とします。運動のあいだ、$omega_3$ と、次の2つの一般化運動量は一定です。
  $ p_psi = I_3 omega_3, quad p_phi = I_1 dot(phi) sin^2 theta + I_3 omega_3 cos theta $
  次の2つの式は、使ってかまいません。$theta$ の運動方程式は
  $ I_1 dot.double(theta) = I_1 dot(phi)^2 sin theta cos theta - I_3 omega_3 dot(phi) sin theta + M g d sin theta $
  です。また、$dot(phi)$ を $p_phi$ と $p_psi$ で書き直すと、$theta$ の運動は、次の有効ポテンシャル $U_"eff" (theta)$ の中の1次元の運動と同じになります。$(1 \/ 2) I_1 dot(theta)^2 + U_"eff" (theta)$ が一定です。
  $ U_"eff" (theta) = (p_phi - p_psi cos theta)^2 / (2 I_1 sin^2 theta) + M g d cos theta $
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$theta = 90 degree$ のまま回り続けるときの $dot(phi)$ を求めなさい。速く回るこまについての近似の式 $dot(phi) approx M g d \/ (I_3 omega_3)$ と比べなさい。また、$90 degree$ より小さい傾き $theta_0$ を保って回る運動では、こまが十分速ければ、$dot(phi)$ の値が2つあります。$theta_0$ を $90 degree$ に近づけると、速いほうの値はどうなりますか。],
    [(2)　$theta = 90 degree + u$ とおき、$U_"eff"$ を $u$ の2次まで近似して、(1) の運動が安定であること（傾きが少しずれても $90 degree$ のまわりで揺れるだけであること）を示しなさい。小さな揺れ（章動）の角振動数を、$p_phi$、$p_psi$、$I_1$ で表しなさい。],
    [(3)　$M = 1.0$~kg、$d = 0.10$~m、$I_3 = 4.9 times 10^(-3) "kg" dot "m"^2$、$I_1 = 1.25 times 10^(-2) "kg" dot "m"^2$、$omega_3 = 100$~rad/s、$g = 9.8 space "m/s"^2$ のとき、(1) の $dot(phi)$ と、章動の角振動数を求めなさい。軸が鉛直な軸のまわりを1周するあいだに、章動は何回ほど起こりますか。],
  )
]
