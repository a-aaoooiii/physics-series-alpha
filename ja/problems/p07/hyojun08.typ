#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「剛体球の微分断面積」・確認問題10.2・10.4、到達テスト7・8 は、的の形か力を知って微分断面積を求める。ここは逆に、衝突径数と散乱角の関係から、かたい面の形を微分方程式で決め、クーロン力と同じ散らばり方をする面があること、散らばり方だけでは力が決まらないことを言う。b = p cot(θ/2) から微分断面積を出す計算は本編のステップ6・到達テスト8(2) と同じなので問わず、(3) は面を切り落とした的の散乱角の範囲と断面積を問う。

// 図1：軸のまわりに回した面 ρ(z)。ρ² = 2pz（p = 0.8）で描く。b = 1.15 の粒子
#let fig-surface = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let p = 0.8
  let b = 1.15
  let zb = b * b / (2 * p)
  let half = calc.atan(p / b)
  let zm = 2.1
  // 的
  let pts = range(61).map(i => { let y = -1.833 + 3.666 * i / 60; (y * y / (2 * p), y) })
  line(..pts, close: true, fill: c.gray-l, stroke: none)
  line(..pts, stroke: (paint: c.ink, thickness: 1.2pt))
  content((1.62, -0.5), lab(size: 8pt)[かたい面])
  // 軸
  line((-3.2, 0), (3.2, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, -1.6), (0, 2.2), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.25), anchor: "south", lab(size: 8pt, fill: c.sub)[$rho$（軸からの距離）])
  // 粒子
  arr((-3.0, b), (-1.3, b), color: c.blue, w: 1.2pt)
  line((-1.4, b), (zb, b), stroke: (paint: c.blue, thickness: 1.2pt))
  arr((zb, b), (zb + 2.0 * calc.cos(2 * half), b + 2.0 * calc.sin(2 * half)), color: c.blue, w: 1.2pt)
  line((zb, b), (zb + 1.7, b), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  arc((zb, b), start: 0deg, stop: 2 * half, radius: 0.6, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt))
  content((zb + 0.84 * calc.cos(1.62 * half), b + 0.84 * calc.sin(1.62 * half)), lab(size: 8.5pt, fill: c.red)[$theta$])
  line((-2.3, 0), (-2.3, b), stroke: (paint: c.orange, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content((-2.4, b / 2), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$b$])
})

#problem([8], level: "hyojun", title: [クーロン力と同じ散らばり方をする、かたい的], fuda: "7-9, 7-10, 3-2", time: [35分], types: ([説明],))[
  固定された、なめらかでかたい面に、小さな粒子の一様なビームを当てます（図1）。ビームの進む向きに $z$ 軸をとり、軸からの距離を $rho$ とします。面は $z$ 軸のまわりに対称で、先端が原点にあり、ビームに向かってふくらんでいます。$z$ が大きいほど $rho$ も大きくなります。粒子は面に1回だけ当たり、速さを変えずにはね返ります。衝突径数が $b$ の粒子は、面の $rho = b$ のところに当たります。重力は考えません。

  #zu([1], fig-surface, [$z$ 軸のまわりに対称な、かたい面の断面。衝突径数 $b$ の粒子が、散乱角 $theta$ ではね返る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　断面の曲線の、粒子が当たる点での傾きと、散乱角 $theta$ のあいだに、$dif rho \/ upright(d) z = tan(theta \/ 2)$ が成り立つことを、図を描いて示しなさい。],
    [(2)　衝突径数と散乱角の関係が $b = a cos(theta \/ 2)$（$a$ は正の定数）になる面の形を、(1) から微分方程式を立てて求めなさい。それはどんな面ですか。],
    [(3)　衝突径数と散乱角の関係が $b = p cot(theta \/ 2)$（$p$ は正の定数）になる面の形を求めなさい。また、この面を $rho = sqrt(3) p$ のところで切り落とした的では、はね返った粒子の散乱角はどの範囲になり、散乱断面積はいくらになりますか。],
    [(4)　止まった中心から反発するクーロン力 $kappa \/ r^2$ を受ける粒子（運動エネルギー $E$）では、$b = (kappa \/ (2 E)) cot(theta \/ 2)$ で、微分断面積は $(kappa \/ (4 E))^2 \/ sin^4 (theta \/ 2)$ です。覆いの中に、このクーロン力の中心か、$p = kappa \/ (2 E)$ とした (3) の面（切り落とさず、限りなく広がっているとします）のどちらかが入っています。エネルギー $E$ の粒子の散らばり方だけでは、どちらかを決められない理由を説明しなさい。また、同じ粒子のビームで見分けるための実験を1つ考え、それぞれの場合に何が起こるかを述べなさい。],
  )
]
