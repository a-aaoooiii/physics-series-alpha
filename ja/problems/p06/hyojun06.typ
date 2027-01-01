#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題7.1(1) は近点と遠点の速さの比、確認問題5.3 は円軌道から少し速くしたときの折り返し点を扱う。ここは、同じだけ速くするときに、近点と遠点のどちらが得かを、エネルギーと仕事率で比べる。

// 図1：近点 9d、遠点 16d の軌道（e = 0.28）。1 目盛り d = 0.17 cm
#let fig-orbit6 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.17
  let (a, e) = (12.5, 0.28)
  let b = a * calc.sqrt(1 - e * e)
  let cc = a * e
  line((-16 * s - 0.4, 0), (9 * s + 0.4, 0), stroke: (paint: c.line, thickness: 0.6pt))
  line(..range(121).map(i => { let t = 3deg * i; ((-cc + a * calc.cos(t)) * s, b * calc.sin(t) * s) }), stroke: (paint: c.blue, thickness: 1.3pt))
  circle((0, 0), radius: 0.12, fill: c.orange, stroke: none)
  content((0, 0.18), anchor: "south", lab(size: 8pt, fill: c.orange)[天体])
  circle((9 * s, 0), radius: 0.07, fill: c.ink, stroke: none)
  circle((-16 * s, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((9 * s + 0.12, 0.05), anchor: "south-west", lab(size: 8pt)[近点])
  content((-16 * s - 0.12, 0.05), anchor: "south-east", lab(size: 8pt)[遠点])
  let dm = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35)
  line((0, -0.3), (9 * s, -0.3), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((4.5 * s, -0.35), anchor: "north", lab[$9 d$])
  line((-16 * s, -0.3), (0, -0.3), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((-8 * s, -0.35), anchor: "north", lab[$16 d$])
  for x in (9 * s, 0, -16 * s) { line((x, -0.1), (x, -0.4), stroke: (paint: c.line, thickness: 0.5pt)) }
  // 進む向き（近点では上、遠点では下）
  arr((9 * s, 0), (9 * s, 0.95), color: c.red, w: 1.2pt)
  arr((-16 * s, 0), (-16 * s, -0.95 * 9 / 16), color: c.red, w: 1.2pt)
})

#problem([6], level: "hyojun", title: [どこで加速するのが得か], fuda: "6-2, 6-6, 4-11", time: [30分], types: ([説明],))[
  重い天体のまわりを、衛星が楕円の軌道で回っています。天体の中心からの距離は、近点で $9 d$、遠点で $16 d$ です（図1）。衛星のエンジンを短い時間だけふかして、天体の引力をふりきり、どこまでも遠ざかれるようにしたいとします。

  エンジンをふかす時間はとても短く、そのあいだに衛星が進む道のりは $d$ に比べて無視できるとします。つまり、衛星の位置は変わらず、進む向きに速さだけが増えるとみなします。衛星の質量の変化は無視し、天体は動かないものとします。ほかの天体の引力は考えません。天体の中心から $9 d$ の点で、引力をふりきるのに必要な最小の速さを $v_1$ とします。

  #zu([1], fig-orbit6, [衛星の軌道。赤い矢印は、近点と遠点での進む向き。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　軌道の離心率を求めなさい。また、エンジンをふかす前の、近点での速さと遠点での速さを、$v_1$ の何倍かで表しなさい。],
    [(2)　引力をふりきるために増やさなければならない速さは、近点でふかす場合と遠点でふかす場合で、それぞれ $v_1$ の何倍ですか。],
    [(3)　(2) で求めた近点での値と同じだけの速さを、遠点で増やしました。衛星はどんな軌道に移りますか。新しい軌道の近点と遠点の距離を、$d$ を使って答えなさい。],
    [(4)　同じだけ速さを増やしても、近点と遠点では、衛星の 1 kg あたりの力学的エネルギーの増え方が違います。それぞれ $v_1^2$ の何倍増えるかを求め、違う理由を、仕事率 $F v$ の考え方で説明しなさい。また、「遠点は引力が弱いから、遠点でふかすほうが得だ」という考えの、どこが誤りかを答えなさい。],
  )
]
