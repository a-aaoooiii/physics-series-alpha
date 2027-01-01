#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「速度選別器」は、電場と磁場の力がつり合ってまっすぐ進む粒子、確認問題2.2 は加速したあとの円運動の半径。ここは電場で加速されながら曲がる電子が向かいの極板に届かなくなる条件を、軌道を解かずに、通りすぎた磁束とエネルギーで決める。

// 図1：極板と座標、磁場の3通りの集め方。mode：0 一様、1 正の極板の側の半分、2 負の極板の側の半分
#let fig-gap(mode) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (3.0, 1.9)
  // 磁場のある範囲
  let (ya, yb) = if mode == 0 { (0, h) } else if mode == 1 { (h / 2, h) } else { (0, h / 2) }
  rect((0, ya), (w, yb), fill: c.green-l, stroke: none)
  let rows = if mode == 0 { (0.35, 0.95, 1.55) } else if mode == 1 { (1.2, 1.65) } else { (0.27, 0.72) }
  let nx = if mode == 0 { 4 } else { 6 }
  for yy in rows {
    for i in range(nx) {
      let xx = w * (i + 0.5) / nx
      if mode == 0 and yy < 0.5 and calc.abs(xx - w / 2 - 0.2) < 0.5 { continue }
      circle((xx, yy), radius: 0.07, stroke: (paint: c.green, thickness: 0.6pt), fill: white)
      circle((xx, yy), radius: 0.018, fill: c.green, stroke: none)
    }
  }
  if mode != 0 { line((0, h / 2), (w, h / 2), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed")) }
  // 極板
  rect((0, h), (w, h + 0.13), fill: c.ink.lighten(55%), stroke: (paint: c.ink, thickness: 0.6pt))
  rect((0, -0.13), (w, 0), fill: c.ink.lighten(55%), stroke: (paint: c.ink, thickness: 0.6pt))
  // 電子の出発点
  if mode == 0 {
    circle((w / 2, 0.07), radius: 0.075, fill: c.blue, stroke: none)
    content((w / 2 + 0.13, 0.17), anchor: "west", lab(size: 8pt, fill: c.blue)[電子])
    content((w / 2, h + 0.2), anchor: "south", lab(size: 8pt)[正の極板])
    content((w / 2, -0.2), anchor: "north", lab(size: 8pt)[負の極板])
    // 座標
    line((-0.55, 0), (-0.55, h + 0.35), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((-0.55, h + 0.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    line((-0.55, 0), (-0.12, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((-0.3, -0.07), anchor: "north", lab(size: 8pt, fill: c.sub)[$x$])
    line((-0.61, h), (-0.49, h), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.68, h), anchor: "east", lab(size: 8pt)[$d$])
    content((-0.68, 0), anchor: "east", lab(size: 8pt)[$0$])
  } else {
    content((w + 0.08, (ya + yb) / 2), anchor: "west", lab(size: 8pt, fill: c.green)[$2 B$])
    content((w + 0.08, h - (ya + yb) / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[$0$])
  }
})

#problem([2], level: "hyojun", title: [向かいの極板に届かない電子], fuda: "19-2, 19-9, 17-7", time: [40分], types: ([作図], [説明]))[
  真空の中に、広い2枚の極板が、距離 $d$ だけ離れて平行に向かい合っています。負の極板は $y = 0$、正の極板は $y = d$ にあり、正の極板のポテンシャルは負の極板より $V$ だけ高く、あいだの電場は一様です。さらに、極板に平行で、紙面の裏から表へ向かう磁場 $bold(B) = B(y) bold(e)_z$（$B(y) >= 0$）をかけます（図1）。

  $y = 0$ から静かに（速さ0で）出た電子（質量 $m$、電荷 $-e$）の運動を考えます。電子どうしの力、極板の端の効果、重力は考えません。

  #zu([1], {
    set text(size: 9pt)
    grid(columns: 3, column-gutter: 9mm, row-gutter: 5pt, align: center + bottom,
      fig-gap(0), fig-gap(1), fig-gap(2),
      [(a) 一様な磁場], [(b) 正の極板の側の半分], [(c) 負の極板の側の半分],
    )
  }, [極板のあいだの磁場（緑の印は、紙面の裏から表へ向かう向き）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　電子が高さ $y$ に来たときの速度の $x$ 成分について
      $ m v_x = -e integral_0^y B(y') dif y' $
      を示しなさい。右辺の積分は、どんな量ですか。],
    [(2)　磁場が一様で、大きさが $B$ のとき、$B$ がある値 $B_upright(c)$ をこえると、電子は正の極板に届かなくなります。$B_upright(c)$ を求めなさい。また、$V = 320$~V、$d = 5.0$~mm のときの値を求めなさい（$m = 9.1 times 10^(-31)$~kg、$e = 1.6 times 10^(-19)$~C、$sqrt(36.4) = 6.03$）。],
    [(3)　$B > B_upright(c)$ の一様な磁場で、電子が達するいちばん高い位置 $h$ を求めなさい。横軸を $B \/ B_upright(c)$、縦軸を $h \/ d$ として、グラフを描きなさい（正の極板に届くときは $h = d$ とします）。],
    [(4)　磁場を、極板のあいだの半分だけに、2倍の大きさ $2 B$ で集めます（残りの半分では0。平均の大きさは $B$ のまま）。正の極板の側の半分に集めたとき（図1(b)）と、負の極板の側の半分に集めたとき（図1(c)）で、電子が正の極板に届かなくなる境目の $B$ は、それぞれ $B_upright(c)$ の何倍ですか。違いが出る理由も説明しなさい。],
  )
]
