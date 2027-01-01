#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「ボールを蹴る」は1つの力の形で速度と位置を求め、確認問題8.2(3) は面積が同じなら速度の変化が同じことを確かめ、到達テスト5 は (2 − t)^2 に比例する力で進む距離を重み t − s の積分でも求める。ここは面積が同じ3つの力の形で、押しているあいだに進む距離を重み T − s で比べ、どんな形でも距離が 0 と JT/m のあいだにあることを示す。

// 図1：3通りの押し方の F-t グラフ（面積はどれも 120 N·s）
#let fig-ft3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.35, 0.044)
  xy-axes(x0: 0, x1: 3.3, y0: 0, y1: 65, sx: sx, sy: sy, xt: (1, 2, 3), yt: (20, 40, 60), xl: [$t$（s）], yl: [$F$（N）])
  line((0, 40 * sy), (3 * sx, 40 * sy), stroke: (paint: c.ink, thickness: 1.2pt))
  fplot(z => 20 * (9 - z * z) / 3, 0, 3, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(z => 20 * (6 * z - z * z) / 3, 0, 3, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  line((3 * sx, 0), (3 * sx, 60 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.5 * sx, 50 * sy), anchor: "center", lab(fill: c.blue)[(b)])
  content((2.5 * sx, 50 * sy), anchor: "center", lab(fill: c.orange)[(c)])
  content((1.5 * sx, 40 * sy - 0.08), anchor: "north", lab[(a)])
})

#problem([6], level: "hyojun", title: [$F$-$t$ グラフの面積が同じでも、動く距離はちがう], fuda: "1-6, 1-8", time: [30分], types: ([説明],))[
  なめらかな氷の上に、そり（質量 $m = 40$~kg）が止まっています。人が、時刻 $t = 0$ から $t = T = 3$~s までのあいだ、そりを水平にまっすぐ押します。押す力 $F$（N）の時刻による変わり方は、次の3通りを考えます（図1）。
  - (a)　一定の力：$F = 40$
  - (b)　はじめに強く押し、だんだん弱める：$F = 20 (9 - t^2) \/ 3$
  - (c)　はじめは弱く、だんだん強める：$F = 20 (6 t - t^2) \/ 3$
  どの押し方でも、$F$-$t$ グラフの面積は $J = integral_0^T F dif t = 120$~N·s です。氷とそりの摩擦と空気の抵抗は無視し、そりのはじめの位置を原点とします。止まっていた物体の時刻 $T$ での位置が
  $ x(T) = 1 / m integral_0^T (T - s) F(s) dif s $
  と書けることを、使ってかまいません。

  #zu([1], fig-ft3, [3通りの押し方の $F$-$t$ グラフ。(a) 実線、(b) 青の実線、(c) 橙の破線。どれも面積は 120 N·s。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　3通りとも、時刻 $T$ でのそりの速さは同じです。その速さを求め、同じになる理由を説明しなさい。],
    [(2)　3通りのそれぞれについて、押しているあいだに進む距離 $x(T)$ を求めなさい。],
    [(3)　押す力 $F(t)$ がいつも0以上で、$F$-$t$ グラフの面積が $J$ なら、押し方によらず $0 <= x(T) <= J T \/ m$ であることを示しなさい。また、$x(T)$ が上限 $J T \/ m$ に近くなるのは、どんな押し方のときですか。],
    [(4)　$t > T$ では、(b) のそりと (c) のそりの間隔は変わりません。その間隔を求め、変わらない理由を説明しなさい。],
  )
]
