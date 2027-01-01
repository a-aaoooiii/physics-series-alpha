#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題1.2(1)・3.1 と到達テスト1は、回る場の循環を、原点を中心とする道で計算する。ここは回転の中心を外した輪に玉を通し、循環を「1周の仕事」として、抵抗力との出入りから玉の平均の速さを決める。

// 図1：原点のまわりに回そうとする力（橙）と、中心を (d, 0) に置いた輪（青）。R = 1.2、d = 1.7（d > R の場合）
#let fig-ring = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let (R, d) = (1.2, 1.7)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.7, 0), (4.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.6), (0, 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.81), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  content((-0.08, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[O])
  circle((d, 0), radius: R, stroke: (paint: c.blue, thickness: 1.4pt))
  // 輪の上の力（同じ割合 0.3 倍に縮めて描く）
  for a in (345deg, 100deg, 140deg, 180deg, 220deg, 260deg, 305deg) {
    let p = (d + R * calc.cos(a), R * calc.sin(a))
    arr(p, (p.at(0) - 0.3 * p.at(1), p.at(1) + 0.3 * p.at(0)), color: c.orange, w: 1pt)
  }
  // 玉と、角 alpha
  let a = 50deg
  let p = (d + R * calc.cos(a), R * calc.sin(a))
  line((d, 0), p, stroke: (paint: c.ink, thickness: 0.7pt))
  arr(p, (p.at(0) - 0.3 * p.at(1), p.at(1) + 0.3 * p.at(0)), color: c.orange, w: 1pt)
  circle(p, radius: 0.1, fill: c.ink, stroke: none)
  content((p.at(0) + 0.14, p.at(1) + 0.02), anchor: "west", lab[玉])
  curve(u => (d + 0.32 * calc.cos(u), 0.32 * calc.sin(u)), 0deg, a, n: 20, stroke: st)
  content((d + 0.4, 0.17), anchor: "west", lab[$alpha$])
  content((d + 0.28, 0.56), anchor: "south", lab(size: 8.5pt)[$R$])
  circle((d, 0), radius: 0.04, fill: c.ink, stroke: none)
  content((d, -0.1), anchor: "north", lab[$(d, 0)$])
  content((d + 1.35, 1.35), anchor: "south-west", lab(fill: c.orange)[力 $bold(F)$])
  content((d + 0.75, -1.05), anchor: "north-west", lab(fill: c.blue)[輪])
})

#problem([1], level: "hyojun", title: [回す力の中の、輪に通した玉], fuda: "16-1, 16-3, 4-9", time: [30分], types: ([説明],))[
  水平な机の上に $x y$ 平面をとり、半径 $R$ のなめらかな細い輪を、中心が点 $(d, 0)$ にくるように固定します（$d >= 0$）。輪には、質量 $m$ の小さな玉が通してあります。玉の位置は、輪の中心から見た角 $alpha$（$x$ 軸の正の向きから反時計回りに測る）で表します（図1）。

  玉には、次の2つの力がはたらきます（$k$、$b$ は正の定数で、単位は N/m と kg/s です）。
  - 原点 O のまわりに回そうとする力 $bold(F) = k (-y, x, 0)$
  - 速度 $bold(v)$ と逆向きの抵抗力 $-b bold(v)$
  重力と、机や輪が玉を押す力は、どれも玉の動く向きに垂直です。

  #zu([1], fig-ring, [力 $bold(F)$（橙。同じ割合で縮めて描いた）の中に固定した輪（青）を、上から見た図。$d > R$ の場合を描いた。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$bold(F)$ の、反時計回りに進む向きの成分 $F_t$ を $alpha$ で表しなさい。また、玉が輪を反時計回りに1周するあいだに、$bold(F)$ がする仕事を求めなさい。],
    [(2)　$d > R$ のとき、$bold(F)$ が玉を時計回りに押す場所があることを確かめなさい。それでも (1) の仕事が $d$ によらない理由を、$bold(F)$ の回転を使って説明しなさい。],
    [(3)　$d = 0$ とします。時刻 $t = 0$ に玉を静かに放しました。時刻 $t$ での速さ $v$ を求めなさい。],
    [(4)　$d > 0$ とします。玉は反時計回りに回り続け、やがて、毎周まったく同じ運動をくり返すようになりました。このときの速さを、道のり $l$ について1周で平均した値 $overline(v) = (1 \/ (2 pi R)) integral.cont v dif l$ を求めなさい。],
  )
]
