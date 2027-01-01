#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「平方根の近似」・確認問題1.2(1)・到達テスト1(1) は、近似の式に数を入れて値を出す。ここは √(1+x) の近似を長さの式に使い、逆に解いて「長さの小さな差が、平方根で大きなずれに見える」ことを読む。

// 図1：2点に張ったロープと、まん中をつまんで持ち上げた形（縦は大きく誇張）
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, hh) = (4.2, 1.5)
  // 2点を結ぶ線
  line((-w, 0), (w, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  // ロープ
  line((-w, 0), (0, hh), (w, 0), stroke: (paint: c.blue, thickness: 1.5pt))
  // 柱
  for x in (-w, w) {
    line((x, 0), (x, -0.75), stroke: (paint: c.ink, thickness: 1.4pt))
    circle((x, 0), radius: 0.07, fill: c.ink, stroke: none)
  }
  line((-w - 0.5, -0.75), (w + 0.5, -0.75), stroke: (paint: c.ink, thickness: 0.8pt))
  // 高さ h
  line((0, 0), (0, hh), stroke: (paint: c.orange, thickness: 1pt, dash: "dotted"))
  content((0.1, 0.62), anchor: "west", lab(fill: c.orange)[$h$])
  circle((0, hh), radius: 0.07, fill: c.orange, stroke: none)
  content((0, hh + 0.12), anchor: "south", lab[つまんで持ち上げる])
  // 横の長さ
  content((-w / 2, -0.1), anchor: "north", lab[$a = 50$~m])
  content((w / 2, -0.1), anchor: "north", lab[$a = 50$~m])
  // ロープの長さ
  content((w / 2 + 0.25, hh / 2 + 0.12), anchor: "south-west", lab(fill: c.blue)[ロープ（全体で $2 a + delta$）])
})

#problem([1], level: "kihon", title: [少しのゆるみが、大きな高さになる], fuda: "2-1", time: [15分], types: ([見積もり], [説明]))[
  同じ高さで 100 m 離れた2点のあいだに、のびないロープを張ります。ロープは 100 m より $delta = 1.0$~cm だけ長く、そのぶんゆるんでいます。まん中をつまみ、左右のロープがどちらもまっすぐになるまで持ち上げたところ、つまんだ点は、2点を結ぶ線から高さ $h$ のところに来ました（図1）。ロープの重さによるたるみは無視します。2点の間隔の半分を $a = 50$~m とします。

  #zu([1], fig-k01, [まん中をつまんで持ち上げたロープ。縦の向きは、実際よりずっと大きく描いてある。])

  必要なら、次の2つを使ってかまいません。$abs(x)$ が小さいとき $sqrt(1 + x) approx 1 + x \/ 2$ です。また、$f(x)$ の $x = 0$ のまわりでの1次の近似のずれは、0 から $x$ までの区間で $abs(f'') <= M$ なら、$(M \/ 2) x^2$ 以下です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　三平方の定理と $sqrt(1 + x) approx 1 + x \/ 2$ から、$delta approx h^2 \/ a$ であることを示しなさい。また、$h$ はおよそ何 m ですか。],
    [(2)　$x = h^2 \/ a^2$ とおきます。(1) で使った近似のずれは、残した項 $x \/ 2$ の何倍以下ですか。],
    [(3)　ゆるみを2倍の 2.0 cm にすると、$h$ は何倍になりますか。また、同じ2点のあいだに、長さがちょうど 100 m の、のび縮みするロープがぴんと張ってあるとします。まん中を 10 cm だけ横に引くとき、ロープ全体は何 mm のびますか。これらの結果をもとに、長さの小さな差が大きなずれとして見える理由を説明しなさい。],
  )
]
