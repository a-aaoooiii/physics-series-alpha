#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題8.3(2)・8.4 は、1/r⁴ に比例する小さな引力を加えると近点が進むことを示す。ここは、広がったちりの引力（r に比例する引力）を球殻の定理から作り、近点がもどることを示し、水星のずれの説明になるかを、向きと大きさの両方で判定する。

// 図1：太陽のまわりのちりと、惑星の軌道
#let fig-dust = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // ちり（黄金角で並べた点。円の外まで一様に広がる）
  for i in range(1, 330) {
    let q = 0.165 * calc.sqrt(i)
    let t = 137.508deg * i
    let x = q * calc.cos(t)
    let y = q * calc.sin(t)
    if calc.abs(y) < 1.75 and q > 0.25 { circle((x, y), radius: 0.018, fill: c.sub, stroke: none) }
  }
  circle((0, 0), radius: 1.35, stroke: (paint: c.blue, thickness: 1pt))
  circle((0, 0), radius: 0.15, fill: c.orange, stroke: none)
  let P = (1.35 * calc.cos(35deg), 1.35 * calc.sin(35deg))
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.8pt))
  circle(P, radius: 0.09, fill: c.blue, stroke: none)
  line((0.1, -0.14), (3.3, -0.9), stroke: (paint: c.orange, thickness: 0.4pt))
  content((3.35, -0.9), anchor: "west", lab(size: 8pt, fill: c.orange)[太陽（質量 $M$）])
  line((P.at(0) + 0.08, P.at(1) + 0.03), (3.3, 1.05), stroke: (paint: c.blue, thickness: 0.4pt))
  content((3.35, 1.05), anchor: "west", lab(size: 8pt, fill: c.blue)[惑星（質量 $m$）])
  line((2.55, 0.15), (3.3, 0.15), stroke: (paint: c.sub, thickness: 0.4pt))
  content((3.35, 0.15), anchor: "west", lab(size: 8pt, fill: c.sub)[ちり（密度 $rho$）])
  content((0.42, 0.52), anchor: "south-east", box(fill: white, inset: 1.5pt, lab[$r$]))
})

#problem([10], level: "hyojun", title: [太陽のまわりのちりは、近点を進めるか、もどすか], display: [太陽のまわりのちりは、\ 近点を進めるか、もどすか], fuda: "6-1, 6-8, 2-1", time: [35分], types: ([説明],))[
  質量 $M$ の太陽を中心とする大きな球の中に、密度 $rho$ のうすいちりが、一様に広がっているとします（図1）。球は、惑星の軌道よりずっと大きいとします。質量 $m$ の惑星が受けるのは、太陽とちりの引力だけです。ちりが惑星の動きをじゃまする抵抗は無視し、太陽は動かないとします。万有引力定数を $G$ とし、$k = G M m$ とおきます。

  #zu([1], fig-dust, [太陽のまわりに一様に広がるちりと、惑星の軌道。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　惑星が太陽の中心から距離 $r$ にあるときに受ける力を、$f(r) bold(e)_r$ と書きます（$bold(e)_r$ は太陽から遠ざかる向きの単位ベクトル）。$f(r)$ を、$k$ と $kappa = (4 \/ 3) pi G rho m$ を使って表しなさい。],
    [(2)　惑星が、半径 $r_0$ の円に近い軌道を回っています。半径 $r_0$ の球の中にあるちりの質量の、太陽の質量に対する割合を $delta$ とします。$r$ が振動する角振動数 $omega_r$ と、回る角速度 $omega_phi$ について、$omega_r^2 \/ omega_phi^2$ を $delta$ だけで表しなさい。また、$delta$ が小さいとき、近点の向きは、1周あたり、どちら向きにどれだけ動きますか。$delta$ の1次までで答えなさい。],
    [(3)　水星の近点の向きは、ほかの惑星の引力をすべて数えても説明できない分として、1周あたり約 $5.0 times 10^(-7)$~rad ずつ、回る向きに進んでいます。水星の軌道を円に近いとみなすと、このずれは、ちりで説明できますか。また、向きを問わずに大きさだけを合わせるとすると、水星の軌道の内側に、何 kg のちりが要りますか。月の質量 $7.35 times 10^22$~kg の何倍ですか。$M = 2.0 times 10^30$~kg とします。],
    [(4)　(2) の答えの向きになる理由を、「半径 $r_0$ の球の中のちりが、すべて太陽の位置に集まっている場合」と比べて、言葉で説明しなさい。],
  )
]
