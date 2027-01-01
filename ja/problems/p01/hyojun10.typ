#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「台車の変位と道のり」は、1本の直線の v-t グラフの面積から変位と道のりを求める。ここは途中で傾きが変わる折れ線の v-t グラフから、面積と傾きだけで x-t グラフ全体を描き、折り返しの時刻と位置、ある位置を通る時刻を読む。

// 図1：折れ線の v-t グラフ
#let fig-vt10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.55, 0.36)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (10.8 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -4.8 * sy), (0, 4.9 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((10.8 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((0, 4.9 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$v$（m/s）])
  for k in (2, 4, 6, 8, 10) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx + (if k == 6 { -0.12 } else if k == 10 { 0.16 } else { 0 }), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in (-4, -2, 2, 4) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in (4, -4) {
    line((0, k * sy), (10 * sx, k * sy), stroke: (paint: c.line, thickness: 0.4pt, dash: "dotted"))
  }
  line((0, 0), (2 * sx, 4 * sy), (4 * sx, 4 * sy), (8 * sx, -4 * sy), (10 * sx, 0), stroke: (paint: c.blue, thickness: 1.4pt))
})

#problem([10], level: "hyojun", title: [$v$-$t$ グラフの面積だけで $x$-$t$ グラフを描く], fuda: "1-1, 1-5", time: [25分], types: ([作図],))[
  直線上を動く物体の速度 $v$（m/s）が、時刻 $t$（s）とともに、図1の折れ線のように変わりました。$0 <= t <= 2$ では0から4まで一定の割合で増え、$2 <= t <= 4$ では4のまま、$4 <= t <= 8$ では4から $-4$ まで一定の割合で減り、$8 <= t <= 10$ では $-4$ から0まで一定の割合で増えます。$t = 0$ での位置は $x = 0$ です。

  #zu([1], fig-vt10, [物体の速度の $v$-$t$ グラフ（折れ線）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$v$-$t$ グラフの面積だけを使って、$t = 2, 4, 6, 8, 10$~s での位置を求めなさい。],
    [(2)　$0 <= t <= 10$ の $x$-$t$ グラフを描きなさい。各区間でグラフが直線か、上に凸か、下に凸かと、つなぎ目での傾きの値を、$v$-$t$ グラフから決めて描くこと。],
    [(3)　物体が向きを変える時刻と、そのときの位置を求めなさい。また、$t = 0$ から 10 s までの変位と道のりを求めなさい。],
    [(4)　物体が $x = 14$~m のところにいる時刻を、すべて求めなさい。],
  )
]
