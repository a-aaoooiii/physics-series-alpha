#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.1(3) は、立方体の1面の流束を対称性で6等分して求める。ここは対称性で決まらない円板の流束を、同じ縁をもつ球面の帽子に取りかえて求め、円板の上の面積分でも確かめる。

// 図1：電球 O の真下の円板（断面）と、同じ縁をもつ球面の帽子。d = 2.4 cm、a = 1.8 cm、R = 3.0 cm（3:4:5）
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (d, a, R) = (2.4, 1.8, 3.0)
  let t0 = calc.atan2(d, a)
  // 帽子と円板のあいだ
  line(..range(41).map(i => { let t = -t0 + 2 * t0 * i / 40; (R * calc.sin(t), -R * calc.cos(t)) }), close: true, fill: c.green-l, stroke: none)
  curve(t => (R * calc.sin(t * 1rad), -R * calc.cos(t * 1rad)), -t0.rad(), t0.rad(), n: 60, stroke: (paint: c.green, thickness: 1.5pt))
  line((-a, -d), (a, -d), stroke: (paint: c.blue, thickness: 1.9pt))
  line((0, 0), (a, -d), stroke: (paint: c.sub, thickness: 0.7pt))
  line((0, 0), (-a, -d), stroke: (paint: c.sub, thickness: 0.7pt))
  line((0, 0), (0, -R - 0.65), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.08, -R - 0.55), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  for k in range(12) {
    let q = 30deg * k + 15deg
    if calc.abs(calc.sin(q) + 1) > 0.05 { arr((0.16 * calc.cos(q), 0.16 * calc.sin(q)), (0.62 * calc.cos(q), 0.62 * calc.sin(q)), color: c.orange, w: 0.8pt, s: 0.4) }
  }
  circle((0, 0), radius: 0.1, fill: c.orange, stroke: none)
  content((0.75, 0.15), anchor: "west", lab(fill: c.orange)[電球（原点 O）])
  arc((0, -1.0), start: -90deg, stop: -90deg + t0, radius: 1.0, stroke: (paint: c.ink, thickness: 0.7pt))
  content((0.36, -1.12), anchor: "north", lab[$theta_0$])
  content((a / 2 + 0.2, -d + 0.07), anchor: "south", lab(fill: c.blue)[$a$])
  content((a * 0.62 + 0.12, -d * 0.62 + 0.05), anchor: "south-west", lab(fill: c.sub)[$R$])
  line((-2.3, -0.02), (-2.3, -d + 0.02), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  line((-2.45, 0), (-0.7, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  line((-2.45, -d), (-a - 0.05, -d), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  content((-2.4, -d / 2), anchor: "east", lab(fill: c.sub)[$d$])
  content((a + 0.12, -d), anchor: "west", lab(fill: c.blue)[円板])
  content((1.35, -R + 0.12), anchor: "north-west", lab(fill: c.green)[球面の帽子])
})

#problem([7], level: "kihon", title: [円板に届く光], fuda: "15-5, 15-7", time: [20分], types: ([説明],))[
  小さな電球が、どの向きにも同じ強さで光を出しています。電球を原点 O とし、真下の向きを $z$ 軸の正の向きとします。電球の真下、距離 $d$ のところに、半径 $a$ の円板を水平に置きます。円板の中心は $z$ 軸の上にあります（図1）。光は空気に吸われず、まわりからの反射もないとします。

  電球が1秒間に出す光のエネルギーの合計を $P$ とすると、光の流れは、$r$ を電球からの距離として
  $ bold(A) = P / (4 pi) hat(bold(r)) / r^2 $
  という場で表せます。円板を下向きに通る $bold(A)$ の流束を $P$ で割ったものが、円板に届く光の割合です。

  円板を取りのけると、円板に届くはずだった光は、そのまま先へ進みます。それを受けとめる面として、O を中心とし、円板と同じ縁をもつ半径 $R$ の球面のうち、円板の下にふくらんだ部分（「球面の帽子」と呼びます）を考えます。$z$ 軸と、O から縁へ向かう線のなす角を $theta_0$ とします。

  #zu([1], fig-k07, [電球の真下の円板（青）と、同じ縁をもつ球面の帽子（緑）を、横から見た図。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　円板を通る光と、球面の帽子を通る光は、同じ量です。その理由を、円板と帽子にはさまれた領域での $op("div") bold(A)$ を使って説明しなさい。],
    [(2)　球面の帽子の面積を面積分で求め、円板に届く光の割合が次の式になることを示しなさい。
      $ 1 / 2 (1 - d / sqrt(a^2 + d^2)) $],
    [(3)　円板の上の点を、円板の中心からの距離 $s$ と方位角で表し、円板の上で直接面積分をして、(2) と同じ割合になることを確かめなさい。],
    [(4)　$a = 30$~cm、$d = 40$~cm のときの割合を求めなさい。また、$d$ を0に近づけたときの割合の極限を求め、その意味を説明しなさい。],
  )
]
