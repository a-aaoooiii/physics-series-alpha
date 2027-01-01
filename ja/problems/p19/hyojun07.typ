#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題6.3 は、端の軸の近くの B_s を1次の近似で求める。ここは、端の面のどこでも成り立つ正しい値を対称性で出し、磁束の行き先と、流線が端から出るか壁を抜けるかの境目を決める。

// 図1：z ≤ 0 の部分だけにあるソレノイドの、軸を含む断面。z 軸は右向き。上の巻き線は手前向き、下は奥向き
#let fig-half = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.8
  rect((-4.2, -R), (0, R), fill: c.gray-l, stroke: none)
  line((-4.9, 0), (2.3, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, -1.05), (0, 1.2), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  content((0.08, 1.1), anchor: "west", lab(size: 8pt, fill: c.blue)[端の面 $z = 0$])
  content((0.1, -0.08), anchor: "north-west", lab(size: 8pt)[$0$])
  for i in range(17) {
    let xx = -0.12 - i * 0.25
    circle((xx, R), radius: 0.09, stroke: (paint: c.orange, thickness: 0.7pt), fill: white)
    circle((xx, R), radius: 0.022, fill: c.orange, stroke: none)
    circle((xx, -R), radius: 0.09, stroke: (paint: c.orange, thickness: 0.7pt), fill: white)
    line((xx - 0.055, -R - 0.055), (xx + 0.055, -R + 0.055), stroke: (paint: c.orange, thickness: 0.7pt))
    line((xx - 0.055, -R + 0.055), (xx + 0.055, -R - 0.055), stroke: (paint: c.orange, thickness: 0.7pt))
  }
  content((-4.35, R), anchor: "east", lab[$dots.c$])
  content((-4.35, -R), anchor: "east", lab[$dots.c$])
  line((-2.9, 0), (-2.9, R - 0.1), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-2.82, 0.36), anchor: "west", lab(size: 8pt)[$R$])
  arr((-2.0, 0.36), (-1.0, 0.36), color: c.green, w: 1pt)
  content((-0.94, 0.38), anchor: "west", lab(fill: c.green)[$bold(B)$])
})

#problem([7], level: "hyojun", title: [ソレノイドの端から出ていく流線], fuda: "19-5, 19-6, 19-8", time: [35分], types: ([作図], [説明]))[
  半径 $R$ のソレノイドが、$z$ 軸の $z <= 0$ の部分だけに、限りなく長く続いています（図1）。巻き数は長さあたり $n$、電流は $I$ で、中の磁場は $+z$ の向きです。巻き線は、すきまなく連続した面電流とみなします。軸からの距離を $s$ とします。

  両側に無限に長いソレノイドの磁場（中はどこでも $mu_0 n I$、外は0）は、使ってかまいません。端から十分遠い奥（$z -> -infinity$）でも、磁場はこれと同じです。奥の断面を通る磁束を $Phi = mu_0 n I pi R^2$ とします。

  #zu([1], fig-half, [ソレノイドの、軸を含む断面。電流は、上で手前向き（$dot.o$）、下で奥向き（$times.o$）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　端の面（$z = 0$）の上の磁場の $z$ 成分は、$s < R$ のどこでも $mu_0 n I \/ 2$、$s > R$ のどこでも0であることを、対称性を使って示しなさい。],
    [(2)　ソレノイドの端の円（$z = 0$、$s < R$）から出ていく磁束は、$Phi$ の何倍ですか。奥から来た残りの磁束は、どこから出ていきますか。理由とともに答えなさい。],
    [(3)　奥で軸から $s_0$ の距離にある流線が、端の円を通って出ていくのは、$s_0$ がいくらより小さいときですか。端の円では、軸からどれだけ離れたところを通りますか。端から出ていく流線と、そうでない流線がわかるように、図を描きなさい。],
    [(4)　軸の上の磁場は $B_z = (mu_0 n I \/ 2)(1 - z \/ sqrt(R^2 + z^2))$ です（使ってかまいません）。端から遠い $z >> R$ での磁場を、$Phi$ と $z$ で表しなさい。その式から、遠くからは端がどのように見えるかを、(2) と結びつけて説明しなさい。],
  )
]
