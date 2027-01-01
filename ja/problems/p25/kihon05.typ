#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題6.1 は、0から 2i への2つの道で z²（どこでも正則）と z̄（どこでも正則でない）を比べる。ここは正則でない点（原点）をはさんで上と下を通り、1/z、1/z²、√z の違いを、原始関数が1価かどうかで分ける。

// 図1：1 から −1 までの2つの道。単位円の上半分 C+（実線）と下半分 C−（破線）
#let fig-k05 = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  axes2(r: 1.45, pad: 0.1, xl: [実軸], yl: [虚軸])
  arc((0, 0), start: 0deg, stop: 180deg, radius: 1, anchor: "origin", stroke: (paint: c.blue, thickness: 1.4pt))
  arc((0, 0), start: 0deg, stop: 62deg, radius: 1, anchor: "origin", stroke: (paint: c.blue, thickness: 1.4pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
  arc((0, 0), start: 0deg, stop: -180deg, radius: 1, anchor: "origin", stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  arc((0, 0), start: -50deg, stop: -62deg, radius: 1, anchor: "origin", stroke: (paint: c.orange, thickness: 1.4pt), mark: (end: "stealth", fill: c.orange, scale: 0.6))
  for d in ((-0.07, -0.07), (-0.07, 0.07)) { line(d, (-d.at(0), -d.at(1)), stroke: (paint: c.red, thickness: 1.4pt)) }
  circle((1, 0), radius: 0.05, fill: c.ink, stroke: none)
  circle((-1, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((1.07, -0.08), anchor: "north-west", lab[$1$])
  content((-1.07, -0.08), anchor: "north-east", lab[$-1$])
  content((0.78, 0.78), anchor: "south-west", lab(fill: c.blue)[$C_+$（上を通る）])
  content((0.78, -0.78), anchor: "north-west", lab(fill: c.orange)[$C_-$（下を通る）])
  content((0.1, -0.1), anchor: "north-west", lab(fill: c.red, size: 8pt)[原点])
})

#problem([5], level: "kihon", title: [上を通るか、下を通るか], fuda: "25-2, 25-6", time: [20分], types: ([説明],))[
  $z = 1$ から $z = -1$ まで、単位円の上半分を通る道 $C_+$ と、下半分を通る道 $C_-$ の2通りで積分します（図1）。$z = ee^(ii theta)$ とおくと、$C_+$ では $theta$ が $0$ から $pi$ まで増え、$C_-$ では $0$ から $-pi$ まで減ります。3つの関数 $1 \/ z$、$1 \/ z^2$、$sqrt(z)$ は、どれも、2つの道のあいだにある原点では正則ではありません。

  #zu([1], fig-k05, [1から $-1$ までの2つの道。原点（×）をはさんで、上と下を通る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$C_+$ と $C_-$ に沿った $integral dif z \/ z$ を、それぞれ求めなさい。2つの値の差は、何を表していますか。],
    [(2)　$C_+$ と $C_-$ に沿った $integral dif z \/ z^2$ を、それぞれ求めなさい。$1 \/ z^2$ も原点で正則でないのに、この結果になる理由を、原始関数を使って説明しなさい。],
    [(3)　$sqrt(z)$ は、$z = 1$ での値を1とし、道に沿って値がとばないように追います。$C_+$ と $C_-$ に沿った $integral sqrt(z) dif z$ を、それぞれ求めなさい。終点 $z = -1$ での $sqrt(z)$ の値を2つの道で比べ、積分の値が違う理由を説明しなさい。],
    [(4)　長さ $L$ の曲線の上で $abs(f) <= M$ なら、積分の大きさは $M L$ 以下です。(1)〜(3) の6つの積分の大きさが、どれも $M L$ 以下であることを確かめなさい（$2 sqrt(2) \/ 3 approx 0.94$ を使ってよい）。],
  )
]
