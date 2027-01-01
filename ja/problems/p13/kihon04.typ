#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.2・到達テスト3 は、1組の座標で基準振動を求める。ここは片側だけがつながれた鉛直の2つのおもりを、2組の座標（それぞれのずれ／ずれとばねの伸び）で解き、座標の混ざる場所が K から M へ移っても角振動数が変わらない理由を、行列式の性質で示す。

// 図1：天井から、ばね・おもり・ばね・おもりの順につるす。点線はつり合いの高さ
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let zig(x, y0, y1) = {
    let n = 12
    let pts = ((x, y0),)
    pts.push((x, y0 + (y1 - y0) * 0.1))
    for i in range(1, n) {
      pts.push((x + if calc.rem(i, 2) == 1 { 0.13 } else { -0.13 }, y0 + (y1 - y0) * (0.1 + 0.8 * i / n)))
    }
    pts.push((x, y0 + (y1 - y0) * 0.9))
    pts.push((x, y1))
    line(..pts, stroke: (paint: c.ink, thickness: 0.7pt))
  }
  line((-0.9, 0), (0.9, 0), stroke: (paint: c.ink, thickness: 1.2pt))
  for i in range(0, 8) { line((-0.8 + 0.23 * i, 0), (-0.68 + 0.23 * i, 0.14), stroke: (paint: c.sub, thickness: 0.5pt)) }
  // つり合いの高さ：-1.3 と -3.1。図では、おもり1を 0.45、おもり2を 0.73 だけ下にずらして描く（遅い振動の形 1 : 1.62）
  let e1 = -1.3
  let e2 = -3.1
  let y1 = e1 - 0.45
  let y2 = e2 - 0.73
  zig(0, 0, y1 + 0.2)
  zig(0, y1 - 0.2, y2 + 0.2)
  for (y, n) in ((y1, [1]), (y2, [2])) {
    rect((-0.33, y - 0.2), (0.33, y + 0.2), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt), radius: 2pt)
    content((0, y), lab(size: 8pt, fill: c.orange)[$m$])
  }
  content((0.3, (0 + y1) / 2 + 0.1), anchor: "west", lab[$k$])
  content((0.3, (y1 + y2) / 2), anchor: "west", lab[$k$])
  content((-0.45, y1), anchor: "east", lab(size: 8pt)[おもり1])
  content((-0.45, y2), anchor: "east", lab(size: 8pt)[おもり2])
  for (e, y, n) in ((e1, y1, [$x_1$]), (e2, y2, [$x_2$])) {
    line((0.4, e), (1.75, e), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    arr((1.25, e), (1.25, y), color: c.blue, w: 1pt, s: 0.4)
    line((0.38, y), (1.45, y), stroke: (paint: c.blue, thickness: 0.4pt))
    content((1.36, (e + y) / 2), anchor: "west", lab(fill: c.blue, n))
    content((1.85, e), anchor: "west", lab(size: 8pt, fill: c.sub)[つり合いの高さ])
  }
})

#problem([4], level: "kihon", title: [座標を取りかえても、角振動数は変わらない], fuda: "13-4", time: [20分], types: ([説明],))[
  天井から、ばね、おもり1、ばね、おもり2の順につるします。2本のばねのばね定数はどちらも $k$、2つのおもりの質量はどちらも $m$ で、ばねの質量と空気の抵抗は無視します。おもりは鉛直な向きにだけ動きます。つり合いの位置からの下向きのずれを、$x_1$、$x_2$ とします（図1）。

  #zu([1], fig-k04, [天井からつるした2つのおもり。ずれ $x_1$、$x_2$ は、それぞれのつり合いの高さ（破線）から下向きに測る。])

  重力の項は、つり合いでのばねの伸びの分と打ち消し合うので、ポテンシャルエネルギーは、定数を除いて次の式になります（これは使ってかまいません）。
  $ U = 1 / 2 k x_1^2 + 1 / 2 k (x_2 - x_1)^2 $
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$x_1$、$x_2$ を座標にして、質量行列 $M$ と、$U$ の2階の偏微分の行列 $K$ を書き、2つの基準振動の角振動数の2乗と、形 $x_2 \/ x_1$ を求めなさい（$sqrt(5) approx 2.24$）。],
    [(2)　$x_1$ と、下のばねの伸び $s = x_2 - x_1$ を座標にして、質量行列 $M'$ と行列 $K'$ を書きなさい（「′」は新しい座標での行列の印です）。2つの座標の混ざった項は、(1) ではどちらの行列にあり、(2) ではどちらの行列にありますか。角振動数が (1) と同じになることも確かめなさい。],
    [(3)　2組の座標を、$bold(x) = (x_1, x_2)$、$bold(q) = (x_1, s)$ と書きます。2つの関係は、2行2列の定数の行列 $P$ で $bold(x) = P bold(q)$ と表せます。$M' = P^upright(T) M P$、$K' = P^upright(T) K P$ となることと
      $ det(K' - omega^2 M') = (det P)^2 det(K - omega^2 M) $
      を示し、座標を取りかえても角振動数が変わらない理由を説明しなさい。],
  )
]
