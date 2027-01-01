#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「鉄心を入れたトロイダルコイル」は、鉄がコイルの中を満たす。確認問題7.1 は、電流の流れる銅線そのもの。ここは鉄がコイルを満たさず、すき間の空気と、鉄の管の空洞では磁場が強まらないことを、境界条件と、2つの面の磁化電流の両方で説明する。

// 図1：長いソレノイドと、同じ軸の鉄の棒の断面（軸を含む平面）
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, b, L) = (0.45, 0.95, 3.6)
  rect((-L, -a), (L, a), fill: c.gray-l, stroke: none)
  for s in (-1, 1) { line((-L, s * a), (L, s * a), stroke: (paint: c.ink, thickness: 0.9pt)) }
  for i in range(19) {
    let x = -3.6 + 0.4 * i
    for s in (-1, 1) { circle((x, s * b), radius: 0.09, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt)) }
  }
  line((-L - 0.4, 0), (L + 0.9, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((L + 0.95, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[軸])
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-2.0, 0), (-2.0, a), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((-1.92, 0.22), anchor: "west", lab(size: 8pt)[$a$])
  line((0.6, 0), (0.6, b - 0.02), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((0.68, 0.7), anchor: "west", lab(size: 8pt)[$b$])
  content((2.0, -0.02), anchor: "center", box(fill: c.gray-l, inset: 2pt, lab[鉄の棒]))
  content((L + 0.25, b), anchor: "west", lab(fill: c.orange)[コイル])
  content((2.0, 0.68), anchor: "center", lab(size: 8pt)[空気])
})

#problem([9], level: "kihon", title: [コイルに鉄を入れる：すき間と、管の中の磁場], fuda: "22-7, 22-8, 19-5", time: [15分], types: ([作図], [説明]))[
  長さ 1 m あたり $n = 1000$ 回巻いた、半径 $b$ の長いソレノイドに、$I = 0.50$~A の電流が流れています。その中に、同じ軸で、半径 $a$（$a < b$）の長い鉄の棒を入れます（図1）。鉄は線形な物質とみなし、比透磁率を $mu_upright(r) = 1000$ とします。棒とコイルのあいだは空気で、空気の磁化は無視します。端の効果も無視し、$mu_0 = 1.26 times 10^(-6)$~T·m/A とします。

  #zu([1], fig-k09, [鉄の棒を入れた長いソレノイドの断面。])

  面電流が軸のまわりを回る長い円筒では、長さあたりの電流が $K$ のとき、円筒のつくる磁場は、中では軸の向きに $mu_0 K$、外では0です。このことは、使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　鉄の棒の中と、棒とコイルのあいだの空気の、磁場の強さ $H$ と磁場 $B$ を求めなさい。軸からの距離 $s$ を横軸にとり、$B$ と $mu_0 H$ のグラフを、コイルの外まで描きなさい（縦軸の目盛りは、正確でなくてかまいません）。],
    [(2)　鉄の棒の側面を流れる磁化電流の面密度を求めなさい。それを $mu_0$ 倍したものが、(1) の $B$ の、$s = a$ での跳びに等しいことを確かめなさい。],
    [(3)　棒のかわりに、外側の半径が $a$ で、内側の半径が $a \/ 2$ の、長い鉄の管を同じ軸で入れます。管の空洞の磁場を求め、鉄がないときと比べなさい。その結果を、管の2つの面を流れる磁化電流で説明しなさい。],
  )
]
