#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題・確認問題1.3 は、まっすぐな1本の導線の帯電だけ。ここは閉じた輪で、合計は0のまま向かい合う辺が正と負に帯電することを図に描き、角に電荷がたまらないことと、電気双極子モーメントまで調べる。

// 図1：S′ で止まっている長方形の輪。電流は反時計回り
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.9, 0), (4.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.6), (0, 3.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x'$])
  content((0, 3.55), anchor: "south", lab(size: 8pt, fill: c.sub)[$y'$])
  rect((0, 0), (2.8, 2.8), stroke: (paint: c.ink, thickness: 1.8pt))
  arr((0.95, 0), (1.85, 0), color: c.orange, w: 1.8pt, s: 0.7)
  arr((2.8, 0.95), (2.8, 1.85), color: c.orange, w: 1.8pt, s: 0.7)
  arr((1.85, 2.8), (0.95, 2.8), color: c.orange, w: 1.8pt, s: 0.7)
  arr((0, 1.85), (0, 0.95), color: c.orange, w: 1.8pt, s: 0.7)
  content((1.4, 0.12), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$I$])
  content((1.4, -0.14), anchor: "north", lab(size: 8pt)[下の辺（長さ $a$）])
  content((1.4, 2.92), anchor: "south", lab(size: 8pt)[上の辺])
  content((2.95, 1.4), anchor: "west", lab(size: 8pt)[右の辺（長さ $b$）])
  content((-0.15, 1.4), anchor: "east", lab(size: 8pt)[左の辺])
})

#problem([2], level: "kihon", title: [走る電流の輪：どこが帯電して見えるか], fuda: "31-1, 19-10", time: [15分], types: ([作図],))[
  細い導線の長方形の輪が、慣性系 S′ で止まっています（図1）。$x'$ の向きの辺の長さは $a = 5.0$~cm、$y'$ の向きの辺の長さは $b = 5.0$~cm です。S′ では、電流 $I = 2.0$~A が反時計回りに流れ、導線はどこも電気的に中性です。S′ は、S に対して $x$ の向きに速さ $V = 0.60 c$ で動いています。
  #zu([1], fig-k02, [S′ で見た輪。電流 $I$ は反時計回りに流れ、導線はどこも中性。])
  S での4元電流の成分は、S′ での成分から
  $ c rho = gamma (c rho' + beta J'_x), quad J_x = gamma (J'_x + beta c rho'), quad J_y = J'_y $
  と求められます。$c = 3.0 times 10^8$~m/s とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　S で測った、4つの辺それぞれの線密度（長さあたりの電荷）を求めなさい。また、下の辺と上の辺がもつ電荷と、輪全体の電荷を求めなさい。],
    [(2)　S で見た輪の形、帯電の符号、電流の向きを図に描きなさい。次に、導線の断面のうち、#strong[輪と一緒に動く]ものを考えます。この断面を1秒に通りぬける電荷は、下の辺では、S で止まった断面を通る電流から、断面が追いこしていく電荷 $lambda V$ を引いたものです（$lambda$ は下の辺の線密度）。この量を下の辺と右の辺で求め、輪の角に電荷がたまらないことを確かめなさい。],
    [(3)　S では、輪は電気双極子モーメント $bold(p)$ をもって見えます。$bold(p)$ の大きさと向きを求めなさい。また、S′ での輪の磁気モーメントを $bold(m)$（大きさ $I a b$、右ねじの向き）として、$bold(p) = bold(V) times bold(m) \/ c^2$ と書けることを確かめなさい。],
  )
]
