#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.1(2) はばね定数が時刻で変わる振動子で h が一定にならないこと、本文の時刻に比例するずらしは重心の等速運動。ここは時刻のずらしと場所のずらしを組にしないと保存量が出ない系で、その保存量から最後の速度と運ばれる距離を決める。

// 図1：(a) 速さ u で進むポテンシャルエネルギーの山と、その前で止まっている物体。(b) (4) の、頂上が幅 w だけ平らな山
#let fig-hill = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a)
  let (xc, b, h) = (1.7, 1.15, 1.15)
  line((-0.1, 0), (6.1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.16, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(s => (xc + s, h * calc.pow(calc.cos(90deg * s / b), 2)), -b, b, stroke: (paint: c.blue, thickness: 1.3pt))
  line((0.0, 0), (xc - b, 0), stroke: (paint: c.blue, thickness: 1.3pt))
  line((xc + b, 0), (4.35, 0), stroke: (paint: c.blue, thickness: 1.3pt))
  arr((xc + 0.15, h + 0.22), (xc + 1.15, h + 0.22), color: c.red, w: 1.0pt)
  content((xc + 1.22, h + 0.22), anchor: "west", lab(fill: c.red)[速さ $u$])
  line((xc - 1.5, 0), (xc - 1.5, h), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  line((xc - 1.58, h), (xc, h), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((xc - 1.58, h / 2), anchor: "east", lab[$U_0$])
  rect((4.4, 0.02), (4.95, 0.42), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  content((4.67, 0.5), anchor: "south", lab(fill: c.orange)[質量 $m$、静止])
  content((2.9, -0.35), anchor: "north", lab(size: 8.5pt)[(a) 山が物体に近づく])
  // (b)
  let ox = 7.6
  line((ox - 0.2, 0), (ox + 3.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 3.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((ox - 0.1, 0), (ox + 0.6, 0), (ox + 0.72, 0.95), (ox + 2.6, 0.95), (ox + 2.72, 0), (ox + 3.3, 0), stroke: (paint: c.blue, thickness: 1.3pt))
  line((ox + 0.72, 1.17), (ox + 2.6, 1.17), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((ox + 1.66, 1.23), anchor: "south", lab[$w$])
  content((ox + 1.66, -0.35), anchor: "north", lab(size: 8.5pt)[(b) (4) の、頂上が平らな山])
})

#problem([1], level: "hyojun", title: [進む山に押された物体], fuda: "13-2, 13-3, 7-5", time: [35分], types: ([作図], [説明]))[
  なめらかでまっすぐなレール（$x$ 軸）の上に、質量 $m$ の物体があります。物体は、レールに沿って動く装置から力を受け、そのポテンシャルエネルギーは $U(x - u t)$ です。$U$ は、高さ $U_0 > 0$ の1つの山の形をした関数で、山の外では0です（図1(a)）。装置は、この山を、形を変えずに、一定の速さ $u$ で $+x$ の向きに進ませ続けます。

  はじめ、物体は山のずっと前（$x$ の大きい側）で静止しています。空気の抵抗は考えません。また、$U_0$ は $(1 \/ 2) m u^2$ とちょうど等しくはないとします。物体のラグランジアンは、次の式です。
  $ L = 1 / 2 m dot(x)^2 - U(x - u t) $

  #zu([1], fig-hill, [縦の向きは、物体のポテンシャルエネルギー。(a) 高さ $U_0$ の山が、形を変えずに速さ $u$ で進み、止まっている物体に近づく。(b) (4) で考える、頂上が幅 $w$ だけ平らな山。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　時刻のずらしと場所のずらしを組にした変換 $x(t) -> x(t + epsilon) - epsilon u$ を考えます。$epsilon$ の1次までで、$delta x = epsilon (dot(x) - u)$ です。この変換で、どんな動き $x(t)$ に対しても $delta L = epsilon dif L \/ upright(d) t$ となることを示しなさい。また、対応する保存量を求め、運動量 $p = m dot(x)$ とエネルギー関数 $h$ で表しなさい。],
    [(2)　物体が山から離れたあとの速度として、ありうる値をすべて求めなさい。],
    [(3)　山といっしょに進む座標 $s = x - u t$ について、エネルギー図を描きなさい。それを使って、(2) のどの値になるかが、$U_0$ によってどう決まるかを答えなさい。また、最後に物体が動いている場合に、装置が物体に与えたエネルギーを求め、それが $u$ と物体の運動量の変化の積に等しい理由を説明しなさい。],
    [(4)　山の頂上が、幅 $w$ だけ平らだとします（図1(b)。両側の坂の幅は $w$ よりずっと小さく、無視できます）。$U_0 = (3 \/ 4) times (1 \/ 2) m u^2$ のとき、物体は、はじめの位置からどれだけ進んで止まりますか。],
  )
]
