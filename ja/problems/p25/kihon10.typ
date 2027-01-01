#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第12節の本文と到達テスト7(1) は、応答関数の式から極を求め、強さは文字のまま扱う。ここは極の位置だけを数で与え、そこから揺れ方のグラフと ω0・γ を読み、逆に、動きから極の位置を決める。揺れない振動子（虚軸の上の2つの極）も入れる。

// 図1：4つの振動子の極の位置（複素 ω 平面。単位 1/s）
#let k10-mark(p, kind, col) = {
  import cetz.draw: *
  let d = 0.11
  let (x, y) = p
  if kind == "A" { circle(p, radius: 0.11, fill: col, stroke: none) }
  if kind == "B" { rect((x - 0.1, y - 0.1), (x + 0.1, y + 0.1), fill: col, stroke: none) }
  if kind == "C" { line((x - d, y - 0.09), (x + d, y - 0.09), (x, y + 0.13), close: true, fill: col, stroke: none) }
  if kind == "D" { line((x - d, y - d), (x + d, y + d), stroke: (paint: col, thickness: 1.6pt)); line((x - d, y + d), (x + d, y - d), stroke: (paint: col, thickness: 1.6pt)) }
}
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.62, 0.78)
  let st = (paint: c.sub, thickness: 0.5pt)
  for x in range(-7, 8) { line((x * sx, -4.4 * sy), (x * sx, 0), stroke: (paint: c.line, thickness: 0.3pt)) }
  for y in range(1, 5) { line((-7.3 * sx, -y * sy), (7.3 * sx, -y * sy), stroke: (paint: c.line, thickness: 0.3pt)) }
  line((-7.6 * sx, 0), (7.8 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -4.7 * sy), (0, 1.0 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.9 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実部])
  content((0, 1.05 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[虚部])
  for x in (-6, -3, 3, 6) { content((x * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$#x$]) }
  for y in (-1, -2, -3, -4) { content((-7.45 * sx, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#y$]) }
  for (nm, col, ps) in (("A", c.blue, ((6, -0.5), (-6, -0.5))), ("B", c.orange, ((6, -2), (-6, -2))), ("C", c.green, ((3, -0.5), (-3, -0.5))), ("D", c.purple, ((0, -1), (0, -4)))) {
    for p in ps {
      k10-mark((p.at(0) * sx, p.at(1) * sy), nm, col)
      content((p.at(0) * sx + 0.17, p.at(1) * sy - 0.05), anchor: "north-west", lab(fill: col, nm))
    }
  }
})

#problem([10], level: "kihon", title: [極の地図から、揺れ方を読む], fuda: "25-12", time: [20分], types: ([作図], [説明]))[
  質量が同じ $m$ の4つの減衰振動子 A〜D があります。応答関数はどれも
  $ chi(omega) = 1 / (m (omega_0^2 - omega^2 - ii gamma omega)) $
  の形で、$omega_0$ は減衰がないときの角振動数、$gamma > 0$ は減衰の強さです。$omega_0$ と $gamma$ はわかりませんが、極の位置だけがわかっています（図1。単位は 1/s）。
  #align(center, table(columns: 4, align: center, inset: (x: 10pt, y: 5pt), stroke: 0.5pt + c.sub,
    [A], [B], [C], [D],
    [$plus.minus 6 - 0.5 ii$], [$plus.minus 6 - 2 ii$], [$plus.minus 3 - 0.5 ii$], [$-ii$ と $-4 ii$],
  ))

  #zu([1], fig-k10, [4つの振動子の極の位置（複素 $omega$ 平面、単位は 1/s）。A は丸、B は四角、C は三角、D はばつ印。])

  時刻 $t = 0$ に、止まっている振動子に同じ大きさのインパルス（瞬間の力）を加えると、どれも位置0から、同じ速さで動き始めます。2つの極を $a$、$b$ と書くと、$t > 0$ の変位は、$ee^(-ii a t)$ と $ee^(-ii b t)$ を、それぞれ定数倍して足したものです。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　A、B、C について、揺れる角振動数、振れ幅が $1 \/ ee$ になる時間、その時間のあいだに揺れる回数を求めなさい（$1 \/ pi approx 0.318$）。],
    [(2)　A〜D のインパルス応答のだいたいの形を、時刻0から4秒まで描きなさい。D がほかの3つと違うところを、極の位置から説明しなさい。],
    [(3)　2つの極の和 $a + b$ は $-ii gamma$、積 $a b$ は $-omega_0^2$ であることを示しなさい。これを使って、4つの振動子の $gamma$ と $omega_0$ を求めなさい（$sqrt(36.25) approx 6.02$、$sqrt(40) approx 6.32$、$sqrt(9.25) approx 3.04$）。$omega_0$ が原点から極までの距離に等しいのは、どの振動子ですか。],
    [(4)　1秒に2回揺れ、3秒で振れ幅が $1 \/ ee$ になる振動子の、極の位置を求めなさい（$pi approx 3.14$）。A と比べて、実軸に近いのはどちらですか。],
  )
]
