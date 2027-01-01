#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.1・3.2・到達テスト3(1)(2) は、角速度ベクトルを知って、点の速度を求める。ここは逆に、点の速度から角速度ベクトルを決め、1点の速度で足りるか、測った速度が「形の変わらない物体」と矛盾しないかを判断する。

// 図1：斜めから見た座標軸（x 軸は手前、y 軸は右、z 軸は上）。点 P(1,0,0)・Q(0,1,0) と、測った速度の矢印（1 m/s を 0.42 で描く）
#let k03-pr(p) = (p.at(1) * 1.75 - p.at(0) * 0.95, p.at(2) * 1.75 - p.at(0) * 0.75)
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.6pt)
  // 物体の本体と、軸のおおい
  circle((0.05, 0.12), radius: (1.9, 1.25), fill: c.gray-l, stroke: (paint: c.line, thickness: 0.8pt))
  for (e, t, an) in (((1.9, 0, 0), [$x$], "north-east"), ((0, 1.75, 0), [$y$], "west"), ((0, 0, 1.25), [$z$], "south")) {
    line((0, 0), k03-pr(e), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content(k03-pr(e), anchor: an, padding: 0.06, lab(fill: c.sub, t))
  }
  circle((0, 0), radius: 0.34, fill: c.line, stroke: (paint: c.sub, thickness: 0.7pt))
  content((0, 0), lab(size: 8pt)[O])
  line((-0.24, 0.24), (-1.15, 1.5), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-1.2, 1.5), anchor: "south", lab[軸のおおい])
  // 点と速度
  let k = 0.24
  let P = (1, 0, 0)
  let Q = (0, 1, 0)
  let vP = (0, 3, -2)
  let vQ = (-3, 0, 1)
  let tip(p, v) = k03-pr((p.at(0) + k * v.at(0), p.at(1) + k * v.at(1), p.at(2) + k * v.at(2)))
  arr(k03-pr(P), tip(P, vP), color: c.orange, w: 1.2pt)
  arr(k03-pr(Q), tip(Q, vQ), color: c.orange, w: 1.2pt)
  content(tip(P, vP), anchor: "west", padding: 0.08, lab(fill: c.orange)[$bold(v)_upright(P)$])
  content(tip(Q, vQ), anchor: "west", padding: 0.08, lab(fill: c.orange)[$bold(v)_upright(Q)$])
  for (p, t, an) in ((P, [P], "south-east"), (Q, [Q], "north")) {
    circle(k03-pr(p), radius: 0.07, fill: c.ink, stroke: none)
    content(k03-pr(p), anchor: an, padding: 0.12, lab(t))
  }
})

#problem([3], level: "kihon", title: [2つの点の速度から、見えない回転の軸を決める], fuda: "7-3", time: [15分], types: ([説明],))[
  剛体が、原点 O を通る止まった軸のまわりに回っています。軸はおおいの中にあり、向きが見えません（図1）。角速度ベクトルを $bold(omega) = (omega_x, omega_y, omega_z)$ とすると、位置 $bold(r)$ にある剛体の点の速度は $bold(v) = bold(omega) times bold(r)$ です。

  ある瞬間に、剛体の上の2つの点の速度を測ると、次のとおりでした（位置は m、速度は m/s で測った数です）。
  - 点 P：位置 $bold(r)_upright(P) = (1, 0, 0)$、速度 $bold(v)_upright(P) = (0, 3, -2)$
  - 点 Q：位置 $bold(r)_upright(Q) = (0, 1, 0)$、速度 $bold(v)_upright(Q) = (-3, 0, 1)$

  #zu([1], fig-k03, [回る剛体の点 P、Q と、測った速度（橙）。軸は O を通るが、おおいに隠れて向きが見えない。$x$ 軸は手前、$y$ 軸は右、$z$ 軸は上を向く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$bold(omega)$ を求めなさい。],
    [(2)　P の速度だけからは、$bold(omega)$ のどの成分が決まり、どの成分が決まりませんか。決まらない成分がある理由を、その成分だけの回転で P がどう動くかを考えて説明しなさい。また、(1) を使って、剛体の点 $(1, 1, 1)$ の、この瞬間の速度を求めなさい。],
    [(3)　別の人が、同じ瞬間の Q の速度を $(-2, 0, 1)$ と報告しました（P の速度の報告は、上と同じです）。この報告どおりだとすると、P と Q の距離がこの瞬間に変わりつつあることになるのを示し、報告に誤りがあると説明しなさい。],
  )
]
