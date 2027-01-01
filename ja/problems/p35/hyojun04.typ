#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第1節の数え上げは、要素どうしに条件がない（二項係数）。ここは、となりどうしの条件がからみ合う並び方を、独立とみなして見積もり、熱の測定から求めたエントロピーとのずれと突き合わせ、独立とみなした誤差まで調べる。

// 図1：酸素（大きい丸）を平面の格子に描きなおし、結びつきの上に水素（小さい丸）を1つずつ置いた。どの酸素にも、近い側の水素がちょうど2つ
// 行は下から右・左・右、列は左から下・上・上・下の向き（向きの始まりの酸素が水素を持つ）。左下の四角の4本だけ、向きを逆にした
#let fig-ice = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let sy = 1.35
  let nx = 4
  let ny = 3
  let rowdir = (1, -1, 1)
  let coldir = (-1, 1, 1, -1)
  let near = 0.3
  let bond(a, b, own) = {
    // a から b への結びつき。own が true なら水素は a に近い側
    let P(t) = (a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t)
    line(a, b, stroke: (paint: c.line, thickness: 1.0pt))
    let (h0, h1) = if own { (P(0), P(near)) } else { (P(1), P(1 - near)) }
    line(h0, h1, stroke: (paint: c.blue, thickness: 2.0pt))
    circle(h1, radius: 0.09, fill: c.orange, stroke: 0.5pt + c.orange)
  }
  for j in range(ny) {
    for i in range(nx - 1) {
      let own = rowdir.at(j) == 1
      if i == 0 and j <= 1 { own = not own }
      bond((i * sx, j * sy), ((i + 1) * sx, j * sy), own)
    }
  }
  for i in range(nx) {
    for j in range(ny - 1) {
      let own = coldir.at(i) == 1
      if j == 0 and i <= 1 { own = not own }
      bond((i * sx, j * sy), (i * sx, (j + 1) * sy), own)
    }
  }
  // 端から外へ出る結びつき（途中まで）
  let stub(a, dx, dy, own) = {
    let b = (a.at(0) + dx * 0.5, a.at(1) + dy * 0.5)
    line(a, b, stroke: (paint: c.line, thickness: 1.0pt, dash: if own { "solid" } else { "dotted" }))
    if own {
      let h = (a.at(0) + dx * near, a.at(1) + dy * near)
      line(a, h, stroke: (paint: c.blue, thickness: 2.0pt))
      circle(h, radius: 0.09, fill: c.orange, stroke: 0.5pt + c.orange)
    }
  }
  for j in range(ny) {
    stub((0, j * sy), -sx, 0, rowdir.at(j) == -1)
    stub(((nx - 1) * sx, j * sy), sx, 0, rowdir.at(j) == 1)
  }
  for i in range(nx) {
    stub((i * sx, 0), 0, -sy, coldir.at(i) == -1)
    stub((i * sx, (ny - 1) * sy), 0, sy, coldir.at(i) == 1)
  }
  for i in range(nx) { for j in range(ny) { circle((i * sx, j * sy), radius: 0.17, fill: c.blue-l, stroke: 1.0pt + c.blue) } }
  // 凡例
  let lx = (nx - 1) * sx + 1.35
  circle((lx, 2.3), radius: 0.17, fill: c.blue-l, stroke: 1.0pt + c.blue)
  content((lx + 0.32, 2.3), anchor: "west", lab(size: 8.5pt)[酸素])
  circle((lx, 1.75), radius: 0.09, fill: c.orange, stroke: 0.5pt + c.orange)
  content((lx + 0.32, 1.75), anchor: "west", lab(size: 8.5pt)[水素])
  line((lx - 0.2, 1.2), (lx + 0.2, 1.2), stroke: (paint: c.blue, thickness: 2.0pt))
  content((lx + 0.32, 1.2), anchor: "west", lab(size: 8.5pt)[近い側])
})

#problem([4], level: "hyojun", title: [氷の中の水素の並び方], fuda: "35-1, 35-4, 33-4", time: [30分], types: ([見積もり], [説明]))[
  氷の中では、どの酸素も、となりの4つの酸素と1本ずつの「結びつき」でつながっています。どの結びつきの上にも水素が1つありますが、真ん中ではなく、両端の酸素のどちらかに近い側にいます。水の分子（$upright(H)_2 upright(O)$）の形が保たれるので、#strong[どの酸素にも、近い側にいる水素がちょうど2つ]という決まりがあります（図1）。水の分子が $N$ 個の氷を考え、結晶の表面の結びつきは少ないので無視します。$R = 8.314$~J/(mol·K)、$ln (3 \/ 2) = 0.405$、$ln 2 = 0.693$ とします。

  #zu([1], fig-ice, [氷の中のつながりを、平面に描きなおした図。どの酸素からも4本の結びつきが出ていて、どの酸素にも、近い側の水素がちょうど2つある（端の点線は、水素が外の酸素に近い側にある結びつき）。4つの酸素の四角い輪は、平面に描いたためにできたもので、本物の氷にはない。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　結びつきは何本ありますか。決まりを考えないと、水素の置き方は全部で何通りですか。また、1つの酸素のまわりの4つの水素の置き方は何通りで、そのうち決まりに合うのは何通りですか。],
    [(2)　「決まりに合うかどうかは、酸素ごとに独立」とみなして、決まりに合う置き方の数 $W$ を見積もり、1 mol あたりのエントロピーを求めなさい。また、先に分子の向き（どの2本の結びつきで、水素を近い側に持つか）を決める数え方でも、同じ見積もりになることを示しなさい。],
    [(3)　氷の熱容量を温度0の近くから測り、融けるときと蒸発するときに吸う熱の分も足して、水蒸気のエントロピーを積み上げます。その値が、水蒸気の分子の動き方を数えて求めた値より 3.4 J/(mol·K) 小さかったとします。このずれを (2) で説明しなさい。このことは、熱力学第三法則（平衡にある系のエントロピーは、温度を0に近づけると0に近づく）と食いちがいますか。低温の氷では、水素の並びかえは、とてつもなく遅いとします。],
    [(4)　酸素が2つだけで、4本の結びつきが全部この2つをつないでいるとします。決まりに合う置き方の正しい数を求め、(2) の考えでの見積もりとくらべなさい。独立とみなせなくなるのはなぜですか。本物の氷では、図1とちがって、結びつきをたどってもとの酸素にもどる輪は、いちばん短いものでも6つの酸素を通ります。氷では見積もりの誤差が小さいと考えられる理由を、このことから説明しなさい。],
  )
]
