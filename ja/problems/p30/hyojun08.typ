#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節 ステップ4の「式を読む」は、タイミングがずれることを言葉で述べるだけで、確認問題5.3は電子の半径と角振動数を求めるだけ。ここは、ずれが1周ごとにたまって加速の限界になるまでを、位相とエネルギーの微分方程式で解く。
// 図1：上から見た装置。左右の半円の領域（磁場は紙面に垂直）と、あいだのすき間。陽子は半周ごとにすき間を通る
#let fig-cyc = cetz.canvas(length: 0.88cm, {
  import cetz.draw: *
  let g = 0.16
  let R = 1.75
  // 半円の領域
  line(..range(0, 61).map(i => { let a = (90 + 180 * i / 60) * 1deg; (-g + R * calc.cos(a), R * calc.sin(a)) }), close: true, fill: c.blue-l, stroke: 0.7pt + c.blue)
  line(..range(0, 61).map(i => { let a = (-90 + 180 * i / 60) * 1deg; (g + R * calc.cos(a), R * calc.sin(a)) }), close: true, fill: c.blue-l, stroke: 0.7pt + c.blue)
  // 軌道：半径が半周ごとに大きくなる半円（すき間は直線）
  let rs = (0.35, 0.62, 0.82, 0.99, 1.14, 1.28)
  let y = 0.35
  for (i, r) in rs.enumerate() {
    if calc.rem(i, 2) == 0 {
      // 右側：上から下へ（時計回り）
      let cy = y - r
      line(..range(0, 41).map(k => { let a = (90 - 180 * k / 40) * 1deg; (g + r * calc.cos(a), cy + r * calc.sin(a)) }), stroke: 1.1pt + c.red)
      y = y - 2 * r
      line((g, y), (-g, y), stroke: 1.1pt + c.red)
    } else {
      // 左側：下から上へ（時計回り）
      let cy = y + r
      line(..range(0, 41).map(k => { let a = (270 - 180 * k / 40) * 1deg; (-g + r * calc.cos(a), cy + r * calc.sin(a)) }), stroke: 1.1pt + c.red)
      y = y + 2 * r
      if i < rs.len() - 1 { line((-g, y), (g, y), stroke: 1.1pt + c.red) } else { arr((-g, y), (0.75, y), color: c.red, w: 1.1pt) }
    }
  }
  circle((g, 0.35), radius: 0.06, fill: c.red, stroke: none)
  // ラベル
  content((-g - R - 0.15, 0.9), anchor: "east", lab(size: 8pt, fill: c.blue)[磁場 $B$ の領域])
  line((0, -R - 0.12), (0, -R - 0.42), stroke: 0.5pt + c.sub)
  content((0, -R - 0.52), anchor: "north", lab(size: 8pt, fill: c.sub)[すき間（電圧 $V cos omega_0 t$）])
  content((g + R + 0.15, 0.9), anchor: "west", lab(size: 8pt, fill: c.red)[陽子の道すじ])
})

#problem([8], level: "hyojun", title: [同じ拍子で加速し続けると、いつ限界がくるか], fuda: "30-3, 30-5, 19-2", time: [40分], types: ([見積もり], [説明]))[
  一様な磁場 $B$ の中を、質量 $m$、電荷 $e$ の陽子が、磁場に垂直な面の中で回ります。陽子は、半周ごとにせまいすき間を通り、そこにかけた電圧で押されて速くなります（図1）。電圧は、遅い陽子の回る角振動数 $omega_0 = e B \/ m$ に固定して振動させます。振れ幅は $V$ で、陽子が $omega_0$ でぴったり回れば、どちら向きにすき間を通るときも、電圧はいつも陽子を押す向きにピークになります。

  陽子がすき間を通る瞬間が、電圧のピークから遅れている位相を $phi$ とすると、すき間を1回通るごとに、運動エネルギー $K$ は $e V cos phi$ だけ増えます。1周では2回通ります。エネルギー $gamma_u m c^2$ の陽子が回る角振動数は $e B \/ (gamma_u m)$ です。

  #zu([1], fig-cyc, [装置を上から見た図。すき間を通るたびに速くなり、半円の半径が大きくなる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　陽子の運動エネルギーが $K$ のとき、1周するあいだに、位相の遅れ $phi$ は $2 pi K \/ (m c^2)$ だけ増えることを示しなさい。],
    [(2)　1周のあいだの $K$ と $phi$ の変化が小さいとして、$K$ を $phi$ の関数とみます。次の式を示しなさい。
      $ K (dif K) / (dif phi) = (e V m c^2) / pi cos phi $
      また、$phi = 0$、$K approx 0$ で出発した陽子の、運動エネルギーの最大値 $K_"最大"$ を求めなさい。],
    [(3)　はじめに、陽子をピークより $90 degree$ 近くまで早く通らせておくと（$phi approx -90 degree$）、最大値は (2) の何倍になりますか。],
    [(4)　$V = 100$~kV、$m c^2 = 938$~MeV として、(2) と (3) の最大値を求めなさい。(2) の最大値のとき、角振動数は何%下がり、遅れは1周で何度ですか。],
    [(5)　1周の遅れがこれだけ小さいのに、なぜ加速が止まるのですか。(2) の陽子が最大値に達するまでに回る周の数を求めて説明しなさい。$integral_0^(pi \/ 2) dif phi \/ sqrt(sin phi) = 2.62$ を使ってかまいません。],
    [(6)　最大値を2倍にするには、電圧を何倍にすればよいですか。電圧を上げずに限界をこえるには、装置をどう変えればよいですか。また、同じ $100$~kV で電子（$0.511$~MeV$\/c^2$）を回すとき、(2) の式をそのまま使ってよいですか。],
  )
]
