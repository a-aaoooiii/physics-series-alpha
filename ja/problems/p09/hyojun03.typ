#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第3節 ステップ5は輪の上の3つのおもりで縮退を計算し、確認問題5.1 は与えられた2次形式を主軸変換する。ここは1つのおもりの平面の動きで、ばねの向きから行列を自分で作り、同じ道具で、縮退を計算と「120° 回しても同じ」の2通りで示す。

// 図1：真上から見た図。左は 0° と 60° の向きの2本、右は 0°、120°、240° の向きの3本
#let fig-top = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 1.75
  let spring(ox, a) = {
    let P(r, o) = (ox + r * calc.cos(a) - o * calc.sin(a), r * calc.sin(a) + o * calc.cos(a))
    let pts = (P(0.17, 0), P(0.4, 0))
    let n = 10
    for j in range(n) { pts.push(P(0.4 + 1.05 * (j + 0.5) / n, if calc.rem(j, 2) == 0 { 0.09 } else { -0.09 })) }
    pts.push(P(1.45, 0))
    pts.push(P(L, 0))
    line(..pts, stroke: (paint: c.ink, thickness: 0.7pt))
    line(P(L, -0.28), P(L, 0.28), stroke: (paint: c.sub, thickness: 2pt))
  }
  let ax(ox) = {
    let st = (paint: c.sub, thickness: 0.5pt)
    line((ox - 1.2, 0), (ox + 2.4, 0), stroke: (paint: c.line, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.2), (ox, 2.0), stroke: (paint: c.line, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 2.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox, 2.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  }
  let mass(ox) = circle((ox, 0), radius: 0.17, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  ax(0)
  spring(0, 0deg)
  spring(0, 60deg)
  mass(0)
  arc((0, 0), start: 0deg, stop: 60deg, radius: 0.62, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt))
  content((0.86 * calc.cos(30deg), 0.86 * calc.sin(30deg)), anchor: "west", lab(size: 8pt, fill: c.red)[$60 degree$])
  content((0.5, -1.95), anchor: "north", lab(size: 8.5pt)[(2) の2本])
  let ox = 6.2
  ax(ox)
  for a in (0deg, 120deg, 240deg) { spring(ox, a) }
  mass(ox)
  arc((ox, 0), start: 0deg, stop: 120deg, radius: 0.62, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt))
  content((ox + 0.42, 0.72), anchor: "west", lab(size: 8pt, fill: c.red)[$120 degree$])
  content((ox + 0.5, -1.95), anchor: "north", lab(size: 8.5pt)[(3) の3本])
})

#problem([3], level: "hyojun", title: [どの向きにも同じ硬さにするには], fuda: "9-3, 9-5, 9-7", time: [35分], types: ([作図], [説明]))[
  なめらかで水平な台の上に、質量 $m$ の小さなおもりを置き、何本かのばねで支えます。どのばねもばね定数は $k$ で、片方の端をおもりに、もう片方の端を、遠くの壁にとめてあります。おもりが原点にあるとき、どのばねもちょうど自然の長さです。おもりを、原点から $bold(r) = (x, y)$ だけずらします。ずれの大きさは、ばねの長さに比べてずっと小さいとします。

  #zu([1], fig-top, [真上から見た、おもり（青い丸）とばね。壁は、実際にはもっと遠くにある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　原点から見て、単位ベクトル $bold(n) = (n_x, n_y)$ の向きに、ばねが1本だけあるとします。ずれの1次の近似で、ばねの伸びが $-bold(n) dot bold(r)$ になることを示しなさい。また、ポテンシャルエネルギーを $U = bold(r)^upright(T) A bold(r) \/ 2$ と書く実対称行列 $A$ を作り、その固有値と固有ベクトルを、ばねの向きから言い当てなさい。],
    [(2)　$x$ 軸から $0 degree$ と $60 degree$ の向きに、1本ずつばねがあるとします（図1の左）。$A$ の固有値と主軸の向きを求め、主軸を図に描きなさい。2つの基準振動の角振動数の比も求めなさい。また、おもりを $x$ の向きに $a$ だけずらして静かにはなすと、おもりは原点へまっすぐ戻りますか。理由とともに答えなさい。],
    [(3)　$0 degree$、$120 degree$、$240 degree$ の向きに、1本ずつばねがあるとします（図1の右）。どの向きにずらして静かにはなしても、おもりは原点を通る直線の上をまっすぐ往復することを示し、その周期を求めなさい。],
    [(4)　(3) の行列 $A$ の2つの固有値が等しいことを、成分を計算せずに、「全体を $120 degree$ 回しても、ばねのつなぎ方は同じ」ということから説明しなさい。さらに、$A$ のトレースを使って、その固有値を求めなさい。],
  )
]
