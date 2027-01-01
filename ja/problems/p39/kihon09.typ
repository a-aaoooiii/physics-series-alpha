#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第8節ステップ6・確認問題8.3(1)・到達テスト8(3) は、1つの幅での閉じこめの下限を計算する。ここは、下限をこえていても通れるとは言えないことを見たうえで、横の閉じこめが、進む向きの運動にとっての段になることを変数分離で示し、第8節の見積もりを、第1節のはね返りにつなぐ。

// 図1：通路を上から見た図。左の幅 1.0 nm から右の 0.50 nm へなめらかに狭くなる（1 nm を 1.7 cm）。半分の幅 h(x) = 0.375 − 0.125 tanh(x/0.45)（nm）。
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.7
  let tanh(u) = (calc.exp(u) - calc.exp(-u)) / (calc.exp(u) + calc.exp(-u))
  let h(x) = 0.375 - 0.125 * tanh(x / 0.45)
  let xs = range(0, 81).map(i => -2.4 + 4.8 * i / 80)
  for sg in (1, -1) {
    line(..xs.map(x => (x * s, sg * h(x) * s)), (2.4 * s, sg * 0.68 * s), (-2.4 * s, sg * 0.68 * s), close: true, fill: c.gray-l, stroke: none)
    line(..xs.map(x => (x * s, sg * h(x) * s)), stroke: 1.2pt + c.ink)
  }
  line((-1.75 * s, 0), (-1.75 * s, 0.5 * s), stroke: 0.7pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line((-1.75 * s, 0), (-1.75 * s, -0.5 * s), stroke: 0.7pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((-1.7 * s, 0.24 * s), anchor: "west", lab(size: 8pt)[1.0 nm])
  line((1.6 * s, 0), (1.6 * s, 0.25 * s), stroke: 0.7pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line((1.6 * s, 0), (1.6 * s, -0.25 * s), stroke: 0.7pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((1.65 * s, 0), anchor: "west", lab(size: 8pt)[0.50 nm])
  arr((-1.35 * s, 0), (-0.55 * s, 0), color: c.blue, w: 1.3pt, s: 0.6)
  content((-0.95 * s, -0.06 * s), anchor: "north", lab(size: 8pt, fill: c.blue)[電子])
  arr((-3.0 * s, -0.55 * s), (-2.6 * s, -0.55 * s), color: c.sub, w: 0.6pt, s: 0.4)
  arr((-3.0 * s, -0.55 * s), (-3.0 * s, -0.15 * s), color: c.sub, w: 0.6pt, s: 0.4)
  content((-2.58 * s, -0.55 * s), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.sub)[$x$]))
  content((-3.0 * s, -0.12 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
})

#problem([9], level: "kihon", title: [狭い通路に入れない粒子], fuda: "39-1, 39-8", time: [20分], types: ([見積もり], [説明]))[
  電子が、平らな面の上の通路を、$x$ の向きに進みます（図1）。通路の幅 $W$ は、途中で 1.0 nm から 0.50 nm へ、電子の波長より長い距離をかけてなめらかに狭くなり、そのまま長く続きます。両側の壁は無限に高く、通路の中はどこも $V = 0$ です。面に垂直な向きの運動は考えません。
  #zu([1], fig-k09, [通路を上から見た図。灰色は、入れない壁。])
  $ℏ^2 \/ (2 m) = 0.0381 space "eV·nm"^2$（$m$ は電子の質量）、$pi^2 = 9.87$、$sqrt(0.0381) = 0.195$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　通路の中の電子は、横の向き（$y$）に、幅 $W$ の範囲に閉じこめられています。このとき $sigma_y <= W \/ 2$ です。不確定性関係 $sigma_y sigma_p >= ℏ \/ 2$ から、幅 0.50 nm のところでの、横の向きの運動エネルギーの下限を求めなさい。全エネルギーが 1.0 eV なら、この下限より大きくなります。このことから「電子は狭いほうへ進める」と言えますか。幅 $W$ の無限井戸のいちばん低いエネルギー $pi^2 ℏ^2 \/ (2 m W^2)$ ともくらべて、理由を答えなさい。],
    [(2)　幅 $W$ が一定のところで、通路の下の壁を $y = 0$、上の壁を $y = W$ とします。定常状態を $phi(x) sin(pi y \/ W)$ とおくと、$phi(x)$ が、高さ $U = pi^2 ℏ^2 \/ (2 m W^2)$ のポテンシャルの中の1次元の方程式を満たすことを示しなさい。全エネルギー 1.0 eV の電子が、広いほうから横の向きのいちばん低い状態で来ると、狭いほうへ進めないことを説明し、狭いほうへしみ出す深さ（確率密度が $1 \/ ee$ になる距離）を求めなさい。],
    [(3)　全エネルギー 1.0 eV の電子が進める、いちばん狭い幅を求めなさい。古典的な小さい玉なら、自分より広い通路は通れます。電子ではそうならない理由を、横の向きの運動量の広がりと、エネルギーの出どころから説明しなさい。],
  )
]
