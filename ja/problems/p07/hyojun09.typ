#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編のステップ1〜3・到達テスト8(1) は、距離の逆数の軌道の式を解いて散乱角を出す。ここは軌道を解かず、運動量の変化と力積の2つの見方だけで同じ関係を出し、それができるのが 1/r² の力に限られる理由を問う。

// 図1：反発するクーロン力の軌道。θ = 60°、b = 1.1（1/r = C cos φ − A、φ∞ = 60°）
#let fig-orbit = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 1.1
  let pinf = 60deg
  let C = 1 / (b * calc.sin(pinf))
  let A = C * calc.cos(pinf)
  let pos(f) = { let r = 1 / (C * calc.cos(f) - A); let a = 180deg - pinf - f; (r * calc.cos(a), r * calc.sin(a)) }
  // はじめの直線の延長と、O を通る平行線
  line((-4.3, 0), (3.2, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((-4.3, b), (3.0, b), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  // 軌道
  let f0 = 47.6deg
  curve(pos, -f0, f0, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  let e = pos(f0)
  arr(pos(f0 - 1.0deg), e, color: c.blue, w: 1.4pt)
  let s = pos(-f0)
  arr((s.at(0) - 0.05, s.at(1)), pos(-f0 + 2.2deg), color: c.blue, w: 1.4pt)
  // O、A
  let Ap = pos(0deg)
  line((0, 0), (Ap.at(0) * 1.45, Ap.at(1) * 1.45), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
  circle((0, 0), radius: 0.09, fill: c.red, stroke: none)
  content((0.1, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.red)[O])
  circle(Ap, radius: 0.06, fill: c.ink, stroke: none)
  content((Ap.at(0) - 0.14, Ap.at(1) + 0.06), anchor: "south-east", lab(size: 8pt)[A])
  // 粒子の位置と φ
  let P = pos(33deg)
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.6pt))
  circle(P, radius: 0.075, fill: c.blue, stroke: none)
  content((P.at(0) * 0.55 + 0.1, P.at(1) * 0.55 - 0.02), anchor: "north-west", lab(size: 8.5pt)[$r$])
  arc((0, 0), start: 120deg, stop: 87deg, radius: 0.75, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.3))
  content((1.0 * calc.cos(104deg), 1.0 * calc.sin(104deg)), lab(size: 8.5pt)[$phi$])
  // b
  line((-3.2, 0), (-3.2, b), stroke: (paint: c.orange, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content((-3.3, b / 2), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$b$])
  // θ：出ていく直線と、はじめの向き。出ていく直線は、入る直線と OA に垂直でない対称の位置 A' で交わる
  let X = (-b / calc.tan(60deg), b)
  arc(X, start: 0deg, stop: 60deg, radius: 2.1, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt))
  line(X, (X.at(0) + 2.9 * calc.cos(60deg), X.at(1) + 2.9 * calc.sin(60deg)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((X.at(0) + 2.35 * calc.cos(28deg), X.at(1) + 2.35 * calc.sin(28deg)), lab(size: 8.5pt, fill: c.red)[$theta$])
  content((s.at(0) + 0.1, s.at(1) + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.blue)[速さ $v_0$])
})

#problem([9], level: "hyojun", title: [軌道を求めずに、散乱角を出す], fuda: "7-9, 7-10, 5-1", time: [30分], types: ([作図], [説明]))[
  質量 $m$ の粒子が、止まった中心 O から、大きさ $kappa \/ r^2$（$kappa > 0$、$r$ は O からの距離）の反発するクーロン力を受けます。粒子は、遠くから速さ $v_0$、衝突径数 $b$ で近づき、散乱角 $theta$ で遠くへ去ります（図1）。軌道の式は使わずに、$theta$ と $b$ の関係を求めます。

  O に最も近づく点を A とします。O から見た粒子の向きを、OA から測った角 $phi$ で表し、粒子が進んでいく側を正とします。軌道が直線 OA について対称なことと、遠くへ去るときの速さも $v_0$ であることは、使ってかまいません。

  #zu([1], fig-orbit, [反発する中心 O のまわりの粒子の軌道（青）。A は O に最も近い点で、軌道は直線 OA（緑の破線）について対称になる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　遠くから近づくときの運動量 $bold(p)_1$、遠くへ去るときの運動量 $bold(p)_2$ と、その変化 $Delta bold(p) = bold(p)_2 - bold(p)_1$ を、1つの図に描きなさい。$Delta bold(p)$ の大きさを $m$、$v_0$、$theta$ で表し、向きが O から A への向きになることを示しなさい。],
    [(2)　粒子が遠くから来て遠くへ去るまでに、$phi$ はどこからどこまで変わりますか。$theta$ で表しなさい。また、クーロン力の力積のうち、OA に垂直な成分が0になる理由を説明しなさい。],
    [(3)　クーロン力の力積の、OA に沿った成分は $integral (kappa \/ r^2) cos phi dif t$ です。角運動量保存則を使って、これを $phi$ の積分に直し、$kappa$、$v_0$、$b$、$theta$ で表しなさい。その結果と (1) から、$tan(theta \/ 2)$ を $kappa$、$m$、$v_0$、$b$ で表しなさい。],
    [(4)　反発する力の大きさが $beta \/ r^k$（$beta$ と $k$ は正の定数）のとき、(3) のように、軌道を求めずに力積を計算できるのは $k = 2$ のときだけです。その理由を説明しなさい。],
  )
]
