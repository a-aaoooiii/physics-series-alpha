#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「平行板コンデンサー」・確認問題2.3・到達テスト2 は、向かい合う2つの面か、2つのコンデンサーのつなぎ方を扱う。ここは、まん中の板が両面に電荷をもつ。並列の足し算を、面の数を数えて作り、必要な枚数まで決める。

// 図1：n = 4（板5枚）。板の面に垂直な向きに x 軸をとる。奇数番の板は上の導線（赤）、偶数番の板は下の導線（青）につながる
#let k03-stack(gap: 1.5, h: 1.05, wires: true, nums: true) = {
  import cetz.draw: *
  for i in range(5) {
    let x = i * gap
    let col = if calc.even(i) { c.red } else { c.blue }
    line((x, -h), (x, h), stroke: (paint: col, thickness: 2.2pt))
    if wires {
      if calc.even(i) { line((x, h), (x, h + 0.4), stroke: (paint: c.red, thickness: 0.8pt)) }
      else { line((x, -h), (x, -h - 0.4), stroke: (paint: c.blue, thickness: 0.8pt)) }
    }
    if nums {
      content((x + 0.08, if calc.even(i) { -h } else { h }), anchor: if calc.even(i) { "north" } else { "south" }, padding: 0.06, lab(size: 8pt, fill: col, str(i + 1)))
    }
  }
}
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (gap, h) = (1.5, 1.05)
  k03-stack(gap: gap, h: h)
  line((-0.9, h + 0.4), (4 * gap, h + 0.4), stroke: (paint: c.red, thickness: 0.8pt))
  line((-0.9, -h - 0.4), (3 * gap, -h - 0.4), stroke: (paint: c.blue, thickness: 0.8pt))
  content((-0.98, h + 0.4), anchor: "east", lab(size: 8pt, fill: c.red)[$+Q$、ポテンシャル $V$])
  content((-0.98, -h - 0.4), anchor: "east", lab(size: 8pt, fill: c.blue)[$-Q$、ポテンシャル 0])
  // 間隔
  line((0.06, -0.55), (gap - 0.06, -0.55), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((gap / 2, -0.5), anchor: "south", lab(size: 8pt)[$d$])
  // x 軸
  line((-0.3, -h - 0.95), (4 * gap + 0.8, -h - 0.95), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4 * gap + 0.86, -h - 0.95), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for i in range(5) {
    line((i * gap, -h - 1.01), (i * gap, -h - 0.89), stroke: (paint: c.sub, thickness: 0.5pt))
    content((i * gap, -h - 1.07), anchor: "north", lab(size: 8pt, fill: c.sub, ([0], [$d$], [$2 d$], [$3 d$], [$4 d$]).at(i)))
  }
})

#problem([3], level: "kihon", title: [板を何枚も重ねたコンデンサー], fuda: "18-2", time: [15分], types: ([作図],))[
  面積 $A$ の薄い導体の板を $n + 1$ 枚、間隔 $d$ で平行に重ねます。板には、端から順に $1, 2, dots, n + 1$ の番号をつけ、奇数番の板どうし、偶数番の板どうしを、それぞれ導線でつなぎます。奇数番の組に電荷 $+Q$、偶数番の組に $-Q$ を与えると、奇数番の組のポテンシャルは $V$、偶数番の組のポテンシャルは0になりました。図1は $n = 4$ のときです。

  板の大きさは $d$ よりずっと大きく、板の厚さ、端の効果、導線の電荷は考えません。

  #zu([1], fig-k03, [$n = 4$（板が5枚）のとき。板を横から見た図で、板の面に垂直な向きに $x$ 軸をとる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$n = 4$ とします。4つのすき間の電場の向きを矢印で描き、その下に、$0 <= x <= 4 d$ でのポテンシャル $phi(x)$ のグラフを描きなさい。],
    [(2)　$n = 4$ のとき、5枚の板の電荷を、1枚ずつ、$Q$ を使って答えなさい。また、一般の $n$ について、このコンデンサーの静電容量 $C = Q \/ V$ が $n epsilon_0 A \/ d$ であることを示しなさい。],
    [(3)　$A = 0.010$~m²、$d = 0.50$~mm の板で、1.0 nF（$1.0 times 10^(-9)$~F）をこえる静電容量をつくるには、板は少なくとも何枚要りますか。$epsilon_0 = 8.85 times 10^(-12)$~F/m とします。],
  )
]
