#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.3 は位相の差が π/2 に決まった板、確認問題4.3 は偏光板だけの3枚。到達テスト2(3) は、位相の差を π/3 に決めて透過軸の角 θ を動かす（(2) と近い計算。ここは θ を ±45° に決めて、位相の差を動かす）。ここは2つの屈折率と厚さから位相の差を作り、差が波長で変わることから、透明な板に色がつくことを説明する。

// 図1：光が通る順に、1枚目の偏光板・透明な板・2枚目の偏光板。光が向かってくる側から見た向き（x は右、y は上）
#let fig-stack = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 1.0
  let st = (paint: c.sub, thickness: 0.5pt)
  let frame(ox, fill) = rect((ox - w, -w), (ox + w, w), fill: fill, stroke: (paint: c.sub, thickness: 0.8pt))
  let dbl(ox, ang, col) = {
    let (u, v) = (0.95 * calc.cos(ang), 0.95 * calc.sin(ang))
    line((ox - u, -v), (ox + u, v), stroke: (paint: col, thickness: 1.5pt), mark: (start: "stealth", end: "stealth", fill: col, scale: 0.5))
  }
  frame(0, c.gray-l)
  dbl(0, 45deg, c.blue)
  content((0, -w - 0.12), anchor: "north", lab(size: 8.5pt)[1枚目の偏光板])
  content((0, -w - 0.55), anchor: "north", lab(size: 8pt, fill: c.blue)[透過軸 $45 degree$])
  let o2 = 4.1
  frame(o2, c.orange-l)
  line((o2 - 0.85, 0), (o2 + 0.85, 0), stroke: (paint: c.orange, thickness: 1.1pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.4))
  line((o2, -0.85), (o2, 0.85), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.4))
  content((o2 + 0.5, 0.08), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$n_1$])
  content((o2 + 0.08, 0.62), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$n_2$])
  content((o2, -w - 0.12), anchor: "north", lab(size: 8.5pt)[透明な板（厚さ $d$）])
  let o3 = 8.2
  frame(o3, c.gray-l)
  dbl(o3, -45deg, c.blue)
  content((o3, -w - 0.12), anchor: "north", lab(size: 8.5pt)[2枚目の偏光板])
  content((o3, -w - 0.55), anchor: "north", lab(size: 8pt, fill: c.blue)[透過軸 $-45 degree$])
  // 光の順
  arr((-2.2, 0), (-1.2, 0), color: c.red, w: 1.1pt)
  content((-1.75, 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[白い光])
  arr((w + 0.35, 0), (o2 - w - 0.35, 0), color: c.red, w: 1.1pt)
  content(((o2) / 2, 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[強度 $I_1$])
  arr((o2 + w + 0.35, 0), (o3 - w - 0.35, 0), color: c.red, w: 1.1pt)
  arr((o3 + w + 0.2, 0), (o3 + w + 1.2, 0), color: c.red, w: 1.1pt)
  // 座標軸
  arr((-2.15, -1.55), (-1.6, -1.55), color: c.sub, w: 0.7pt, s: 0.4)
  arr((-2.15, -1.55), (-2.15, -1.0), color: c.sub, w: 0.7pt, s: 0.4)
  content((-1.56, -1.55), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((-2.15, -0.96), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
})

#problem([4], level: "hyojun", title: [透明なのに色がつく板], fuda: "23-3, 23-4, 23-5", time: [35分], types: ([作図], [説明]))[
  光は $z$ の向きに進みます。厚さ $d$ の透明な板があり、$x$ の向きに振動する光には屈折率 $n_1$、$y$ の向きに振動する光には屈折率 $n_2$ をもちます（$n_2 > n_1$）。どちらの向きの直線偏光も、偏光を変えずに板を通りぬけます。

  この板を、2枚の理想的な偏光板のあいだに入れます（図1）。1枚目の透過軸は $x$ 軸から $45 degree$、2枚目は $-45 degree$ の向きで、互いに直交しています。1枚目を通った光の強度を $I_1$、真空の中の波長を $lambda_0$ とします。板の面での反射と、板の吸収は無視します。

  #zu([1], fig-stack, [光が通る順に、左から右へ並べた3枚の板。どれも、光が向かってくる側から見た向きで描いた（$x$ が右、$y$ が上）。矢印は、偏光板では透過軸、透明な板では2つの軸。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　板の中の波数から、板を出た光の $y$ 成分の位相が、$x$ 成分より $delta = 2 pi (n_2 - n_1) d \/ lambda_0$ だけ遅れることを示しなさい。],
    [(2)　2枚目を通った光の強度が $I_1 sin^2 (delta \/ 2)$ であることを示しなさい。2枚目を回して、透過軸を1枚目と平行にすると、強度はいくらになりますか。2つの強度を足すとどうなりますか。その理由も答えなさい。],
    [(3)　$n_2 - n_1 = 0.012$（波長によらないとします）、$d = 0.10$~mm とします。目に見える光（波長 380〜780 nm）で、2枚が直交しているとき、消える波長と、いちばん強く通る波長を求めなさい。$sin^2 (delta \/ 2)$ を波長の関数として描き、白い光がどんな色に寄って見えるか、2枚目を平行に回すと色がどう変わるかを説明しなさい。光の色は、およそ 450 nm が青、490 nm が青緑、530 nm が緑、580 nm が黄、600 nm が橙、650 nm が赤です。目は、700 nm より長い波長をほとんど感じません。],
    [(4)　同じ板をもう1枚、$90 degree$ 回して重ね、直交した2枚の偏光板のあいだに入れます。どんな色に見えますか。理由も答えなさい。],
  )
]
