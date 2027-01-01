#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第3節の例題「太鼓の膜の振動数」は円い膜、確認問題2.3 は線密度が変わる弦。ここは線密度が一様で、張力が高さで変わる鎖。円くないものにベッセル関数が現れ、変数を取りかえると、重み1が膜の重み r に変わることまでたどる。

// 図1：つり下げた鎖と、高さ x・横のずれ u（ずれは大きく描いた）
#let fig-chain = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 3.0
  // n = 1 の形 J_0(2.405 √(x/L)) の級数
  let j0(s) = { let t = 1.0; let a = 0.0; for k in range(20) { a += t; t = -t * s * s / (4 * (k + 1) * (k + 1)) }; a }
  let f(q) = 0.85 * j0(2.405 * calc.sqrt(q))
  // 天井
  line((-0.9, H), (0.9, H), stroke: 1pt + c.ink)
  for i in range(9) { line((-0.8 + i * 0.2, H), (-0.66 + i * 0.2, H + 0.14), stroke: 0.5pt + c.sub) }
  // つり下がって止まっている位置
  line((0, 0), (0, H), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  curve(q => (f(q), q * H), 0, 1, n: 60, stroke: 1.6pt + c.blue)
  // 高さ x
  line((-0.55, 0), (-0.55, 1.25), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line((-0.7, 0), (0.9, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((-0.65, 0.65), anchor: "east", lab[高さ $x$])
  line((-0.7, 1.25), (0, 1.25), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  arr((0, 1.25), (f(1.25 / H) - 0.02, 1.25), color: c.orange, w: 0.9pt, s: 0.4)
  content((f(1.25 / H) + 0.12, 1.25), anchor: "west", lab(fill: c.orange)[$u(x, t)$])
  content((0.95, 2.35), anchor: "west", lab(fill: c.blue)[鎖（長さ $L$、線密度 $rho$）])
  content((-0.65, 0.0), anchor: "east", lab(size: 8pt, fill: c.sub)[$x = 0$])
  content((-1.0, H), anchor: "east", lab(size: 8pt, fill: c.sub)[$x = L$])
})

#problem([3], level: "hyojun", title: [つり下げた鎖のゆれ], fuda: "27-2, 27-3, 11-2", time: [40分], types: ([作図],))[
  長さ $L$、線密度 $rho$（一様）のやわらかい鎖の上の端を天井に止めて、つるします。下の端は自由です。止まっているときの下の端から、上向きに測った高さを $x$ とし、鎖の横のずれを $u(x, t)$ とします（図1）。ずれは小さく、空気の抵抗は無視します。重力加速度の大きさを $g$ とします。

  #zu([1], fig-chain, [天井からつるした鎖。横のずれは大きく描いてある。])

  0次のベッセル関数 $J_0 (s)$ は、0次のベッセルの方程式 $s^2 y'' + s y' + s^2 y = 0$ の、$s = 0$ で有限な解です。次の値を使ってかまいません。$J_0$ の1番目と2番目の正の零点は $alpha_(0 1) = 2.405$、$alpha_(0 2) = 5.520$ で、2つの零点のあいだの谷は $s = 3.832$ にあります。
  #align(center, table(
    columns: 9, align: center + horizon, inset: (x: 6pt, y: 5pt), stroke: 0.5pt + c.line,
    [$s$], [$0$], [$1$], [$2$], [$2.405$], [$3$], [$3.832$], [$5$], [$5.520$],
    [$J_0 (s)$], [$1$], [$0.765$], [$0.224$], [$0$], [$-0.260$], [$-0.403$], [$-0.178$], [$0$],
  ))

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　高さ $x$ から $x + Delta x$ までの部分の、横の運動方程式から、次の式を導きなさい。
    $ rho (partial^2 u) / (partial t^2) = (partial) / (partial x) (rho g x (partial u) / (partial x)) $
    $u = X(x) cos omega t$ とおいて、$X$ の式を $(p X')' + lambda w X = 0$ の形に直しなさい。下の端 $x = 0$ では、どんな条件を課せばよいですか。],
    [(2)　$s = 2 omega sqrt(x \/ g)$ とおくと、$X$ が $s$ の関数として0次のベッセルの方程式を満たすことを示し、基準振動の角振動数 $omega_n$ を $J_0$ の $n$ 番目の正の零点 $alpha_(0 n)$ で表しなさい。$L = 1.0$~m の鎖の、いちばんゆっくりしたゆれの周期を求め、同じ長さの細い棒（上の端で支える。周期 1.64~s）、先に小さなおもりをつけた軽い糸（2.01~s）と比べなさい（$g = 9.8 space "m/s"^2$、$sqrt(9.8) approx 3.13$）。],
    [(3)　$n = 1$ と $n = 2$ の形を、縦に高さ $x \/ L$、横にずれ $X$ をとって描きなさい。また、$n = 2$ で動かない点の高さを求めなさい（$1 \/ 2.405^2 approx 0.173$、$1 \/ 5.520^2 approx 0.0328$）。],
    [(4)　違う $n$ の形は、どんな重みで直交しますか。$x \/ L = xi^2$ とおきかえて、これが、半径1の円い膜の形 $J_0 (alpha_(0 n) xi)$ の、重み $xi$ をつけた直交性と同じ式であることを示しなさい。],
  )
]
