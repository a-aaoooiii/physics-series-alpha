#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「まっすぐ進む物体」は、直線の運動から r と φ の式を作り、確認問題4.2(1) は r = bt のらせんの加速度を求める。ここは逆に、ある瞬間の測定値だけから、まっすぐか曲がっているかを判定し、最も近づく時刻と距離まで言い当てる。

// 図1：レーダー（原点）と飛行機。距離 r と角 φ
#let fig-radar = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ph = 32deg
  let r = 4.6
  let P = (r * calc.cos(ph), r * calc.sin(ph))
  line((-0.4, 0), (5.2, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.25, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[決まった向き])
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.7pt, dash: "dashed"))
  arc((0, 0), start: 0deg, stop: ph, radius: 0.85, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.98, 0.27), anchor: "west", lab[$phi$])
  content((P.at(0) / 2 - 0.05, P.at(1) / 2 + 0.1), anchor: "south-east", lab[$r$])
  let er = (calc.cos(ph), calc.sin(ph))
  let ep = (-calc.sin(ph), calc.cos(ph))
  arr(P, (P.at(0) + 0.95 * er.at(0), P.at(1) + 0.95 * er.at(1)), color: c.red, w: 1.3pt)
  arr(P, (P.at(0) + 0.95 * ep.at(0), P.at(1) + 0.95 * ep.at(1)), color: c.blue, w: 1.3pt)
  content((P.at(0) + 1.02 * er.at(0), P.at(1) + 1.02 * er.at(1)), anchor: "west", lab(fill: c.red)[$bold(e)_r$])
  content((P.at(0) + 1.02 * ep.at(0), P.at(1) + 1.02 * ep.at(1)), anchor: "south", lab(fill: c.blue)[$bold(e)_phi$])
  circle(P, radius: 0.09, fill: c.orange, stroke: none)
  content((P.at(0) + 0.12, P.at(1) - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.orange)[飛行機])
  circle((0, 0), radius: 0.09, fill: c.ink, stroke: none)
  content((0, -0.14), anchor: "north", lab(size: 8pt)[レーダー])
})

#problem([5], level: "hyojun", title: [レーダーの画面から、飛行機の動きを読む], fuda: "6-4, 4-2", time: [30分], types: ([作図], [説明]))[
  原点に置いたレーダーが、飛行機までの距離 $r$ と、決まった向きから測った角 $phi$ を測り続けています（図1）。高さの違いは無視し、飛行機は1つの平面の上を動くとみなします。「′」は時刻での微分です。ある瞬間に、2機の飛行機 A と B について、距離、角、それらの変わる割合が、どちらも
  $ r = 5.0 "km", quad r' = -200 "m/s", quad phi' = 0.030 "rad/s" $
  でした。A と B で違っていたのは、$r''$ と $phi''$ だけです。

  #zu([1], fig-radar, [レーダーと飛行機。$bold(e)_r$ はレーダーから遠ざかる向き、$bold(e)_phi$ は $phi$ が増える向きの単位ベクトル。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　この瞬間の飛行機の速度の $bold(e)_r$ 成分と $bold(e)_phi$ 成分、速さを求め、速度の矢印を、レーダーの位置といっしょに図に描きなさい。],
    [(2)　飛行機 A では、この瞬間に $r'' = 4.5 space "m/s"^2$、$phi'' = 2.4 times 10^(-3) space "rad/s"^2$ でした。A の加速度を求めなさい。A がこのあとも同じ加速度のまま飛び続けるとき、レーダーに最も近づくのは何秒後で、そのときの距離はいくらですか。],
    [(3)　飛行機 B では、この瞬間に $r'' = 0$、$phi'' = 0$ でした。B の加速度の2つの成分と大きさを求めなさい。また、加速度を、進む向きの成分と、進む向きに垂直な成分に分け、B の速さと進む向きがどう変わりつつあるかを答えなさい。],
    [(4)　「B では、距離も角も一定の割合で変わっているのだから、B は一定の速度で飛んでいる」という考えの、どこが誤りかを説明しなさい。],
  )
]
