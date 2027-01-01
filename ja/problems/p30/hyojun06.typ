#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節 ステップ2・3は、止まった状態からまっすぐ加速する運動。確認問題5.1は、その瞬間の力と加速度の関係だけを見る。ここは、はじめの速度に垂直な一定の力で曲がる2次元の運動を最後まで解き、力のない向きの速さが減ることと、軌道の形を調べる。

// 図1：x の向きに p0 で入ってきた物体に、y の向きの力 F がはたらく
#let fig-in = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.9, 0), (3.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3), (0, 1.9), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.95), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  line((-1.7, 0), (0, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  curve(q => (q, 0.625 * 1.0 * q * q / 2.6), 0, 2.4, stroke: (paint: c.blue, thickness: 1.4pt, dash: "dashed"))
  circle((0, 0), radius: 0.1, fill: c.blue, stroke: none)
  arr((0.05, -0.16), (1.1, -0.16), color: c.blue, w: 1.2pt)
  content((0.6, -0.26), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$p_0$])
  arr((0, 0.12), (0, 1.0), color: c.orange, w: 1.3pt)
  content((-0.12, 0.65), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$F$])
})

#problem([6], level: "hyojun", title: [横へ押すと、前への速さが減る], fuda: "30-3, 30-5, 2-7", time: [40分], types: ([長い計算], [作図]))[
  質量 $m$ の物体が、$x$ の向きに、運動量 $p_0$、エネルギー $E_0 = sqrt((p_0 c)^2 + (m c^2)^2)$、速さ $u_0$ で進んできました。物体が原点を通る時刻0から、$y$ の向きに一定の大きさ $F$ の力だけがはたらきます（図1）。運動方程式は $dif bold(p) \/ upright(d) t = bold(F)$、速度は $bold(u) = bold(p) c^2 \/ E$ です。

  #zu([1], fig-in, [$x$ の向きに運動量 $p_0$ で進んできた物体が、原点から先で、$y$ の向きの一定の力 $F$ を受ける。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　時刻 $t$ での運動量、エネルギー $E$、速度の成分 $u_x$、$u_y$ を求めなさい。$x$ の向きには力がはたらかないのに、$u_x$ が減っていく理由を説明しなさい。],
    [(2)　$u_0 = 0.60 c$ のとき、$u_x$ がはじめの半分になる瞬間の、速度の成分と速さを求めなさい。],
    [(3)　時刻 $t$ での位置 $x$、$y$ を求めなさい。また、$t$ を消して、軌道の式が次の形になることを示しなさい。
      $ y = E_0 / F (cosh (F x) / (p_0 c) - 1) $
      $integral dif s \/ sqrt(1 + s^2) = op("arsinh") s$ を使ってかまいません（$op("arsinh")$ は $sinh$ の逆関数です）。],
    [(4)　$x$ が小さいところで、軌道が、質量を $gamma_0 m$（$gamma_0$ は $u_0$ のローレンツ因子）にしたニュートン力学の放物線 $y = F x^2 \/ (2 gamma_0 m u_0^2)$ に重なることを示しなさい。],
    [(5)　$u_0 = 0.60 c$ とし、長さの単位を $m c^2 \/ F$ として、$F x \/ (p_0 c) = 0$、1、2 の点を通る軌道と、(4) の放物線を、同じ図にかきなさい。また、(2) の瞬間の $x$ を求め、前への速さが $u_0$ のまま変わらないとした場合と比べなさい。$cosh 1 = 1.54$、$cosh 2 = 3.76$、$op("arsinh") sqrt(3) = 1.32$ を使ってかまいません。],
  )
]
