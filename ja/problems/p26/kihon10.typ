#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「一様に帯電した円輪」・確認問題10.2 は、軸の上の値を2項展開で展開する。第17巻 確認問題8.2 と第18巻 到達テスト7 は、一様に帯電した棒の軸の上の値と、4重極までの展開を求める。ここは端ほど濃く帯電した棒で、上下の部分を組にして積分し、P_4 の項まで読みとる。軸の上の電荷の多重極モーメントを積分して係数を照らし合わせ、向きによる強め弱めを距離で説明する。

// 図1：z 軸の上の、−a から a までの帯電した棒と、r = 2a の2点（軸の上の A、横の B）
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.95
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, -a - 0.35), (0, 2 * a + 0.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2 * a + 0.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, 0), (2 * a, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  // 端ほど濃い色で、電荷の濃さ（中心からの距離に比例）を表す
  rect((-0.07, -a), (0.07, a), fill: gradient.linear(c.red, c.red.lighten(95%), c.red, angle: 90deg), stroke: (paint: c.red, thickness: 0.5pt))
  content((-0.16, a), anchor: "east", lab(size: 8pt)[$a$])
  content((-0.16, -a), anchor: "east", lab(size: 8pt)[$-a$])
  content((-0.16, 0), anchor: "east", lab(size: 8pt)[O])
  content((-0.62, 0.45), anchor: "east", lab(size: 8pt, fill: c.red)[電荷 $Q$ の棒\ （端ほど濃い）])
  circle((0, 2 * a), radius: 0.06, fill: c.ink, stroke: none)
  content((0.12, 2 * a), anchor: "west", lab(size: 8pt)[A（$r = 2 a$、$theta = 0$）])
  circle((2 * a, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((2 * a + 0.12, 0), anchor: "west", lab(size: 8pt)[B（$r = 2 a$、$theta = pi \/ 2$）])
})

#problem([10], level: "kihon", title: [端ほど濃く帯電した棒], fuda: "26-8, 26-10, 17-8", time: [20分], types: ([説明],))[
  $z$ 軸の上の $-a <= z <= a$ に、電荷 $Q$（$Q > 0$）が広がった細い棒があります（図1）。電荷は、中心からの距離に比例して濃くなっていて、線電荷密度は $Q abs(z) \/ a^2$ です。$phi$ は、遠くで0になる静電ポテンシャル、$theta$ は $z$ 軸からの角です。

  #zu([1], fig-k10, [$z$ 軸の上の、端ほど濃く帯電した棒と、原点から $2 a$ だけ離れた2点 A、B。])

  次のことは使ってかまいません。$abs(t) < 1$ で
  $ -ln (1 - t) = t + t^2 / 2 + t^3 / 3 + dots $
  です。また、$z$ 軸の上の $abs(z) <= a$ にある電荷が、$r > a$ につくるポテンシャルは
  $ phi = 1 / (4 pi epsilon_0) sum_(l = 0)^infinity Q_l / r^(l + 1) P_l (cos theta), quad Q_l = integral z^l dif q $
  です（$dif q$ は、位置 $z$ の小さな部分の電荷）。$P_l (1) = 1$、$P_2 (0) = -1 \/ 2$ です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　棒を小さな部分に分け、中心から同じ距離にある上下の部分を組にして足し合わせます。$z$ 軸の上の $z > a$ の点のポテンシャルが、次の式になることを示しなさい。
    $ phi(z) = -Q / (4 pi epsilon_0) dot z / a^2 ln (1 - a^2 / z^2) $],
    [(2)　(1) の結果を $1 \/ z$ のべきで展開し、$r > a$ のポテンシャル $phi(r, theta)$ を $P_4$ の項まで書きなさい。係数を、$Q_l$ の積分からも求めて、一致することを確かめなさい。],
    [(3)　原点に点電荷 $Q$ を置いたときと比べて、図1の A と B のポテンシャルはそれぞれ何倍ですか。$P_2$ の項まで使って求めなさい。A の値は、(1) の式の値とも比べなさい（$ln(4 \/ 3) approx 0.2877$）。A では1より大きく、B では1より小さい理由を、電荷までの距離から説明しなさい。],
  )
]
