#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「円の上を回る点」「円を回る点の影」は、中心の動かない円を回る点の速度と加速度。ここは中心が進みながら回る点で、2つの動きの和の速さ・道のり・道に触れる瞬間の形を、複素数と展開で調べる。

// 図1：はじめの車輪（破線）と、角 φ だけ回った車輪
#let fig-wheel = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.25
  let ph = 2.2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.6, 0), (4.9, 0), stroke: (paint: c.sub, thickness: 0.7pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.96, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実軸（道）])
  line((0, -0.2), (0, 2.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 3.0), anchor: "south", lab(size: 8pt, fill: c.sub)[虚軸])
  circle((0, R), radius: R, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  circle((0, 0), radius: 0.055, fill: c.sub, stroke: none)
  content((-0.08, -0.08), anchor: "north-east", lab(size: 8pt)[O])
  let cx = R * ph
  circle((cx, R), radius: R, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((cx, R), radius: 0.045, fill: c.blue, stroke: none)
  let p = (R * (ph - calc.sin(ph)), R * (1 - calc.cos(ph)))
  line((cx, R), (cx, 0), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
  line((cx, R), p, stroke: (paint: c.blue, thickness: 0.9pt))
  content((cx + 0.08, R / 2), anchor: "west", lab(fill: c.blue)[$R$])
  // 回った角 φ（下向きから時計回り）
  line(..range(25).map(i => (cx - 0.42 * calc.sin(ph * i / 24), R - 0.42 * calc.cos(ph * i / 24))), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.35))
  content((cx - 0.48, R - 0.2), anchor: "east", lab[$phi$])
  circle(p, radius: 0.065, fill: c.orange, stroke: none)
  content((p.at(0) - 0.08, p.at(1) + 0.08), anchor: "south-east", lab(fill: c.orange)[$z(t)$])
  arr((cx + 0.1, R + 0.0), (cx + 1.0, R), color: c.red, w: 1.0pt)
  content((cx + 1.3, R + 0.12), anchor: "south-west", lab(fill: c.red)[速さ $V$])
  line((0, -0.3), (cx, -0.3), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((cx / 2 + 0.2, -0.36), anchor: "north", lab[中心が進んだ距離 $R phi$])
})

#problem([5], level: "hyojun", title: [転がる車輪の、ふちの点がたどる道], fuda: "2-3, 2-4, 2-7, 1-5", time: [35分], types: ([作図],))[
  平らでまっすぐな道の上を、半径 $R$ の車輪が、すべらずに右へ転がります。車輪の中心は、一定の速さ $V$ で進みます。道を実軸、真上を虚軸の正の向きとする複素平面をとり、$t = 0$ に原点で道に触れていた、ふちの点の位置を $z(t)$ とします。$t = 0$ から車輪が回った角を $phi$（弧度法）とします（図1）。「すべらない」とは、中心が進んだ距離が、回った弧の長さ $R phi$ に等しいことです。

  #zu([1], fig-wheel, [はじめの車輪（破線）と、角 $phi$ だけ回った車輪（実線）。右へ進む車輪は、時計回りに回る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$z = R (phi + ii - ii ee^(-ii phi))$ となることを示しなさい。],
    [(2)　$dif z \/ upright(d) t$ を求め、$0 < phi < 2 pi$ で、その大きさが $2 V sin (phi \/ 2)$、偏角が $pi \/ 2 - phi \/ 2$ であることを示しなさい。この点の速さが0になるのと、いちばん大きくなるのは、点が車輪のどこにあるときですか。],
    [(3)　車輪が1回転するあいだに、この点がたどる道のりを求めなさい。それは、中心が進む距離の何倍ですか。],
    [(4)　$phi$ が0に近いとき、$z$ の実部と虚部を、それぞれ0でない最初の項まで展開しなさい。$R = 0.30$~m のとき、$phi = -0.1$（触れる少し前）と $phi = 0.1$（触れた少しあと）での $z$ の実部と虚部は何 mm ですか。また、道に触れる瞬間（$phi = 0$）の $dif^2 z \/ upright(d) t^2$ を求めなさい。これらをもとに、2回転するあいだにこの点がたどる道を描きなさい。],
  )
]
