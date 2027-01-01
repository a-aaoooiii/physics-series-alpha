#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題9.1 は、なめらかな密度の山が形を変えずに動く例で連続の式を確かめる。ここは密度がとぶ境目（車の列の最後尾）の動く速さを、車を数えて求め、なめらかなところの連続の式も、短い区間の車の数から導く。

#let k09-car(x, y, col) = {
  import cetz.draw: *
  rect((x - 0.17, y + 0.05), (x + 0.17, y + 0.22), fill: col, stroke: none, radius: 1.5pt)
  circle((x - 0.09, y + 0.05), radius: 0.045, fill: c.ink, stroke: none)
  circle((x + 0.09, y + 0.05), radius: 0.045, fill: c.ink, stroke: none)
}
// 図1：左から来る車（間隔 6）と、止まった列（間隔 1）。密度の比 20 : 120 = 1 : 6 を、間隔 2.4 cm と 0.4 cm で表す
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-5.6, 0), (5.4, 0), stroke: (paint: c.ink, thickness: 1pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
  content((5.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for x in (-5.0, -2.6, -0.2) {
    k09-car(x, 0, c.orange)
    arr((x + 0.25, 0.13), (x + 1.0, 0.13), color: c.orange, w: 0.9pt)
  }
  for k in range(9) { k09-car(1.4 + 0.4 * k, 0, c.blue) }
  line((1.2, -0.12), (1.2, 0.75), stroke: (paint: c.red, thickness: 1pt, dash: "dashed"))
  content((1.2, 0.82), anchor: "south", lab(fill: c.red)[列の最後尾])
  content((-2.6, -0.2), anchor: "north", lab(fill: c.orange)[20台/\u{2060}km、60 km/h で走る])
  content((3.2, -0.2), anchor: "north", lab(fill: c.blue)[120台/\u{2060}km、止まっている])
})

#problem([9], level: "kihon", title: [車の列の、最後尾の速さ], fuda: "15-9", time: [20分], types: ([説明],))[
  まっすぐな1車線の道を、車が $x$ 軸の正の向きに走っています。前のほうで道がふさがり、車が列をつくって止まっています（図1）。列の先頭は動きません。1 km あたりの車の数を密度 $rho$（台/\u{2060}km）、道の決まった地点を1時間に通り過ぎる車の数を流れ $j$（台/\u{2060}h）とします。車は途中で増えたり減ったりしません。

  列の中では、密度は120台/\u{2060}km で、車は止まっています。列の後ろからは、密度20台/\u{2060}km、速さ 60 km/h の車が続けて来て、次々に列の最後尾につきます。車が止まるまでにかかる距離は短いので、無視します。

  #zu([1], fig-k09, [ある瞬間の道のようす。赤い破線が、列の最後尾。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　列の後ろの、車が走っているところと、列の中とで、それぞれ流れ $j$ を求めなさい。],
    [(2)　列の最後尾は、後ろ向き（$x$ 軸の負の向き）に動いていきます。その速さを $W$（km/h）とします。短い時間 $Delta t$ のあいだに最後尾が動いた区間を考え、区間の中の車の数が、はじめから何台増えたかを2通りに数えて、$W$ を求めなさい。また、5分間で列は何 km のびますか。その5分間に列に加わった車の数を、後ろから来た車の数と、はじめに区間にいた車の数から数え直して、確かめなさい。],
    [(3)　密度がなめらかに変わるところでは、密度と流れは $rho(x, t)$、$j(x, t)$ と書けます。$x$ から $x + Delta x$ までの短い区間に出入りする車の数から、次の式を導きなさい。
      $ (partial rho) / (partial t) + (partial j) / (partial x) = 0 $
      また、列の中の車は止まっているのに、列の最後尾は動きます。動いているのは何かを、言葉で説明しなさい。],
  )
]
