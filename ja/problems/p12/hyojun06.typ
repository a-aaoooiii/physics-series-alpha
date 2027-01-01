#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題8.2 はまっすぐな針金のビーズ、到達テスト6(2) は球面をすべる小物体で、どちらも質点1つ・乗数1つ。ここは大きさのある棒で、拘束が2本・乗数が2つ。離れたあとに拘束が1本減って、循環座標が現れるところまでつなぐ。

// 図1：壁と床に立てかけた棒。θ は棒が鉛直となす角、G は重心（x は壁から、y は床から）
#let fig-rod = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 4.2
  let t = 35deg
  let A = (0, l * calc.cos(t))
  let B = (l * calc.sin(t), 0)
  let G = (B.at(0) / 2, A.at(1) / 2)
  rect((-0.25, -0.25), (0, 4.1), fill: c.gray-l, stroke: none)
  rect((-0.25, -0.25), (4.6, 0), fill: c.gray-l, stroke: none)
  line((0, 4.1), (0, 0), (4.6, 0), stroke: (paint: c.ink, thickness: 1.1pt))
  content((-0.35, 3.0), anchor: "east", lab(size: 8pt)[壁])
  content((4.1, -0.32), anchor: "north", lab(size: 8pt)[床])
  line(A, B, stroke: (paint: c.blue, thickness: 3pt, cap: "round"))
  // 重心の座標
  let dash = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  line(G, (0, G.at(1)), stroke: dash)
  line(G, (G.at(0), 0), stroke: dash)
  content((G.at(0) / 2, G.at(1) - 0.06), anchor: "north", lab(size: 8.5pt)[$x$])
  content((G.at(0) - 0.08, G.at(1) / 2), anchor: "east", lab(size: 8.5pt)[$y$])
  circle(G, radius: 0.1, fill: c.orange, stroke: none)
  content((G.at(0) + 0.16, G.at(1) + 0.1), anchor: "south-west", lab(fill: c.orange)[重心 G])
  // 角 θ（下の端で、鉛直な線と）
  line(B, (B.at(0), 1.9), stroke: dash)
  arc(B, start: 90deg, stop: 90deg + t, radius: 0.95, anchor: "origin", stroke: (paint: c.green, thickness: 0.9pt))
  content((B.at(0) - 0.33, 1.18), anchor: "center", lab(fill: c.green)[$theta$])
  // 長さ
  content(((A.at(0) + G.at(0)) / 2 + 0.16, (A.at(1) + G.at(1)) / 2 + 0.08), anchor: "south-west", lab(fill: c.blue)[長さ $ell$、質量 $m$])
})

#problem([6], level: "hyojun", title: [壁に立てかけた棒は、いつ壁を離れるか], fuda: "12-7, 12-8, 5-9", time: [40分], types: ([長い計算], [説明]))[
  長さ $ell$、質量 $m$ の一様な細い棒を、なめらかな鉛直の壁と、なめらかな水平の床に立てかけて、静かにはなします（図1）。棒は、壁と垂直な鉛直の平面の中だけを動きます。棒が鉛直となす角を $theta$、はじめの値を $theta_0$（$0 < theta_0 < 90°$）とします。重心 G の位置を、壁からの距離 $x$ と床からの高さ $y$ で表します。重心のまわりの慣性モーメントは $I = m ell^2 \/ 12$ で、棒の運動エネルギーは $(1 \/ 2) m (dot(x)^2 + dot(y)^2) + (1 \/ 2) I dot(theta)^2$ です。棒の下の端は、ずっと床に触れているとします。

  #zu([1], fig-rod, [なめらかな壁と床に立てかけた棒。$theta$ は棒が鉛直となす角、$x$ と $y$ は重心 G の、壁と床からの距離。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$x$、$y$、$theta$ の3つを座標にとります。棒が床に触れている条件を $h_1 = 0$、壁に触れている条件を $h_2 = 0$ として、$h_1 = y - (ell \/ 2) cos theta$、$h_2 = x - (ell \/ 2) sin theta$ であることを確かめなさい。$L$ に $lambda_1 h_1 + lambda_2 h_2$ を足して、3本の方程式を書きなさい。$lambda_1$ と $lambda_2$ は何の力ですか。$theta$ の方程式の右辺の意味も説明しなさい。],
    [(2)　棒が壁と床の両方に触れているあいだは
    $ dot.double(theta) = (3 g) / (2 ell) sin theta, quad dot(theta)^2 = (3 g) / ell (cos theta_0 - cos theta) $
    であることを示しなさい。],
    [(3)　壁が棒を押す力を $theta$ の式で表し、棒が壁を離れるときの $cos theta$ を、$theta_0$ で表しなさい。そのときに床が棒を押す力が、$theta_0$ によらないことを示しなさい。],
    [(4)　棒が壁を離れたあとは、$x$ が循環座標になることを示し、重心の水平の速さを、$ell$、$g$、$theta_0$ で表しなさい。棒をほぼ真っすぐに立ててはなしたとき（$cos theta_0 approx 1$）、壁を離れる角と、$ell = 2.0$~m、$g = 9.8 space "m/s"^2$ での水平の速さを求めなさい（$cos 48° approx 0.67$、$sqrt(19.6) approx 4.43$）。また、離れる前と後のそれぞれで、力学的エネルギーと、水平の向きの運動量は一定ですか。理由とともに答えなさい。],
  )
]
