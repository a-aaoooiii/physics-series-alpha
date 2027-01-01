#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第9節のステップ2 と到達テスト6(3) は接地した導体球、到達テスト8(1) は点電荷と導体球。第22巻の誘電体の球は一様な電場（l = 1）だけ。ここは誘電体の球で一般の l を解き、形ごとにどれだけ中へ通るかを比べる。点電荷を置いた問題では、中心の電場が l = 1 の項だけで決まることを読む。

// 図1：誘電体の球と、z 軸の上の点電荷
#let fig-ball = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.95
  let b = 2.6
  line((-1.7, 0), (4.0, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  circle((0, 0), radius: R, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.0pt))
  line((-1.7, 0), (R + 0.3, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  content((0.0, -0.08), anchor: "north-west", lab(size: 8pt)[O])
  // 半径 R
  arr((0, 0), (R * calc.cos(215deg), R * calc.sin(215deg)), color: c.blue, w: 0.7pt, s: 0.35)
  content((-0.62, -0.18), anchor: "east", lab(size: 8pt, fill: c.blue)[$R$])
  content((0.3, -0.62), lab(size: 8pt, fill: c.blue)[$epsilon_upright(r)$])
  // 点電荷
  circle((b, 0), radius: 0.11, fill: c.red, stroke: none)
  content((b, 0.18), anchor: "south", lab(size: 8.5pt, fill: c.red)[$q$])
  line((0, -1.1), (b, -1.1), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((b / 2 + 0.3, -1.05), anchor: "south", lab(size: 8.5pt)[$b$])
  for q in (0, b) { line((q, if q == 0 { -0.98 } else { -0.15 }), (q, -1.17), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted")) }
  // 位置 (r, θ)
  let th = 42deg
  arr((0, 0), (1.5 * calc.cos(th), 1.5 * calc.sin(th)), color: c.ink, w: 0.7pt, s: 0.35)
  content((1.5 * calc.cos(th) - 0.1, 1.5 * calc.sin(th) - 0.05), anchor: "south-east", lab(size: 8.5pt)[$r$])
  arc((0, 0), start: 0deg, stop: th, radius: 0.42, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.58, 0.22), lab(size: 8.5pt)[$theta$])
})

#problem([8], level: "hyojun", title: [誘電体の球は、外の場のどの形をどれだけ通すか], display: [誘電体の球は、\ 外の場のどの形をどれだけ通すか], fuda: "26-9, 22-4", time: [35分], types: ([説明],))[
  真空の中の固定された電荷が、原点のまわりに静電ポテンシャル $A r^l P_l (cos theta)$ を作っています（$A$ は定数、$l$ は1以上の整数の1つ、$theta$ は $z$ 軸からの角）。原点を中心に、比誘電率 $epsilon_upright(r)$、半径 $R$ の誘電体の球（自由な電荷はない）を置くと、中のポテンシャルは元の定数倍に変わり、外には、遠くで0になるポテンシャルが加わります。

  #zu([1], fig-ball, [誘電体の球。(3) と (4) では、$z$ 軸の上に点電荷 $q$ を置く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　球の中のポテンシャルは、置く前の何倍になりますか。この倍率を $alpha_l$ とします。また、球の外に加わるポテンシャルを求めなさい。],
    [(2)　$epsilon_upright(r) = 4$ のとき、$alpha_1$、$alpha_2$、$alpha_3$ を求めなさい。$l$ を限りなく大きくすると、$alpha_l$ はいくらに近づきますか。一般の $epsilon_upright(r)$ についても、その値を求めなさい。],
    [(3)　球の中心から距離 $b$（$b > R$）の、$z$ 軸の上の点に、点電荷 $q$ を置きます（図1）。$r < b$ では、点電荷だけのポテンシャルは
    $ q / (4 pi epsilon_0) sum_(l = 0)^infinity r^l / b^(l + 1) P_l (cos theta) $
    です（使ってかまいません）。球の中心のポテンシャルと電場を求め、球がないときの何倍かを答えなさい。],
    [(4)　中心の電場の倍率は、一様な電場の中に球を置いたときと同じです。点電荷の電場は一様でないのに、同じになる理由を説明しなさい。中心以外の点ではどうですか。また、球の中の電場は $R$ によりますか。],
  )
]
