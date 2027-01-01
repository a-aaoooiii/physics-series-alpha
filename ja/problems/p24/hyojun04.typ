#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編のステップ1は「偏光の向きが互いに垂直なら、強度はいつも I1 + I2」の1文で終わる。ここはその先で、縞の情報が偏光の変わり方として残っていることを調べ、偏光板で縞を取り出す。第23巻の確認問題（3枚の偏光板）は1本の光の強度だけを追う。

// 図1：偏光板をつけた2つのスリット（縮尺は正しくない）。横が z、縦が x、紙面の手前が y
#let fig-slits = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 1.45
  let dd = 0.5
  let x2 = 6.0
  let yP = 0.85
  let wall = (paint: c.ink, thickness: 2pt)
  for yy in (-0.95, -0.35, 0.25, 0.85) { arr((-1.7, yy), (-0.55, yy), color: c.red, w: 0.8pt, s: 0.4) }
  content((-1.75, 0), anchor: "east", lab(size: 8pt, fill: c.red, w: 2.3cm, al: right)[$x$ 軸と $45 degree$ の\ 直線偏光])
  line((0, -H), (0, -dd - 0.08), stroke: wall)
  line((0, -dd + 0.08), (0, dd - 0.08), stroke: wall)
  line((0, dd + 0.08), (0, H), stroke: wall)
  content((-0.12, dd + 0.1), anchor: "south-east", lab(size: 8pt)[$upright(S)_1$])
  content((-0.12, -dd - 0.1), anchor: "north-east", lab(size: 8pt)[$upright(S)_2$])
  // 偏光板
  for (yy, col) in ((dd, c.blue), (-dd, c.orange)) {
    rect((0.16, yy - 0.3), (0.3, yy + 0.3), fill: if col == c.blue { c.blue-l } else { c.orange-l }, stroke: (paint: col, thickness: 0.8pt))
  }
  // 道
  line((0.3, dd), (x2, yP), stroke: (paint: c.blue, thickness: 0.8pt))
  line((0.3, -dd), (x2, yP), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  content((0.42, dd + 0.42), anchor: "west", lab(size: 8pt, fill: c.blue)[透過軸 $x$ の偏光板])
  content((0.42, -dd - 0.42), anchor: "west", lab(size: 8pt, fill: c.orange)[透過軸 $y$ の偏光板])
  line((x2, -H), (x2, H), stroke: (paint: c.sub, thickness: 1.4pt))
  circle((x2, yP), radius: 0.06, fill: c.ink, stroke: none)
  content((x2 + 0.12, yP), anchor: "west", lab(size: 8.5pt)[P])
  content((x2 + 0.12, -H + 0.12), anchor: "west", lab(size: 8pt, fill: c.sub)[スクリーン])
  // 座標軸
  let o = (4.1, -1.15)
  arr(o, (o.at(0) + 0.6, o.at(1)), color: c.sub, w: 0.6pt, s: 0.38)
  arr(o, (o.at(0), o.at(1) + 0.6), color: c.sub, w: 0.6pt, s: 0.38)
  circle(o, radius: 0.09, stroke: (paint: c.sub, thickness: 0.6pt), fill: white)
  circle(o, radius: 0.028, fill: c.sub, stroke: none)
  content((o.at(0) + 0.66, o.at(1)), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((o.at(0) + 0.08, o.at(1) + 0.62), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((o.at(0) - 0.14, o.at(1)), anchor: "east", lab(size: 8pt, fill: c.sub)[$y$])
})

#problem([4], level: "hyojun", title: [偏光板で縞を消し、また出す], fuda: "24-4, 23-3", time: [30分], types: ([作図], [説明]))[
  2つの細いスリット $upright(S)_1$、$upright(S)_2$ に、$z$ の向きに進む単色の光を垂直に当てます。光は、電場が $x$ 軸と $45 degree$ をなす（$x$ 軸から $y$ 軸のほうへ $45 degree$ 傾いた）直線偏光です。$upright(S)_1$ には透過軸が $x$ の向きの偏光板を、$upright(S)_2$ には透過軸が $y$ の向きの偏光板をつけます（図1）。

  一方のスリットだけを開けたときのスクリーンの強度は、どちらのスリットでも $I_0$ で、どこでも同じとします。角は小さいので、2つの光は、スクリーンの上でどちらもほぼ $z$ の向きに進むとみてかまいません。スクリーンの点 P に届く $upright(S)_2$ からの光の位相が、$upright(S)_1$ からの光より $Delta phi$ だけ遅れているとします（$upright(S)_2$ からの道のりが1波長だけ長ければ、$Delta phi = 2 pi$ です）。

  #zu([1], fig-slits, [偏光板をつけた2つのスリット（縮尺は正しくない）。$y$ 軸は、紙面の裏から手前の向き。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　スクリーンの強度は、どこでも $2 I_0$ で、縞が出ないことを示しなさい。],
    [(2)　点 P の電場の複素振幅は $(1, thin ee^(ii Delta phi), thin 0)$ に比例します。$Delta phi = 0$、$pi \/ 2$、$pi$、$3 pi \/ 2$ のところの偏光を答え、円偏光なら回る向きも答えなさい。また、$Delta phi$ が $0$ から $2 pi$ まで変わるあいだに、偏光がどう移り変わるかを図に描きなさい。],
    [(3)　スクリーンのすぐ前に、透過軸が $x$ 軸から $y$ 軸のほうへ $45 degree$ 傾いた偏光板を置きます。強度が $I_0 (1 + cos Delta phi)$ の縞になることを示しなさい。偏光板を回して、透過軸を $x$ 軸から反対のほうへ $45 degree$ 傾けると、縞はどうなりますか。この2つの縞の強度を足すと、いくらになりますか。],
    [(4)　(3) の偏光板をスクリーンの前に置いたまま、スリットに当てる光を、波長も強度も同じ自然光に変えます。縞は見えますか。理由とともに答えなさい。],
  )
]
