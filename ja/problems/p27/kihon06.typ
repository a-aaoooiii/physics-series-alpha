#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第6節（重みと σ の関係）と第18巻 第5節は、像を使って面の電荷 σ を求める。ここは逆に、σ だけがつくるポテンシャルを考え、像が「本当にある面の電荷を、上から見た姿」であることと、導体の中が0になるしくみを、面の下の側まで含めて説明する。

// 図1：接地した導体（z ≤ 0）と点電荷 q
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 3.0
  let d = 1.15
  rect((-W, -0.85), (W, 0), fill: c.gray-l, stroke: none)
  line((-W, 0), (W, 0), stroke: (paint: c.ink, thickness: 1.1pt))
  arr((0, 0), (0, d + 0.75), color: c.sub, w: 0.5pt, s: 0.4)
  content((0.08, d + 0.75), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  circle((0, d), radius: 0.13, fill: white, stroke: (paint: c.red, thickness: 1pt))
  line((-0.07, d), (0.07, d), stroke: (paint: c.red, thickness: 0.9pt))
  line((0, d - 0.07), (0, d + 0.07), stroke: (paint: c.red, thickness: 0.9pt))
  content((-0.22, d), anchor: "east", lab(size: 8.5pt, fill: c.red)[$q$])
  line((-0.95, 0.04), (-0.95, d), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  line((-1.05, d), (-0.5, d), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((-1.05, d / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$d$])
  // 面の電荷（電荷の真下ほど濃い）
  for x in (-2.6, -1.9, -1.4, -1.0, -0.68, -0.4, -0.14, 0.14, 0.4, 0.68, 1.0, 1.4, 1.9, 2.6) {
    line((x - 0.055, 0.1), (x + 0.055, 0.1), stroke: (paint: c.blue, thickness: 1pt))
  }
  line((0, -0.14), (1.9, -0.14), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((0.95, -0.2), anchor: "north", lab(size: 8pt, fill: c.sub)[$s$])
  content((2.0, 0.2), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$sigma(s)$])
  content((-1.45, -0.62), lab(size: 8pt, fill: c.sub)[接地した導体（$z <= 0$）])
  content((W + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z = 0$])
})

#problem([6], level: "kihon", title: [像の正体は、面に並んだ電荷], fuda: "27-6, 18-5", time: [20分], types: ([作図], [説明]))[
  接地した（ポテンシャルを0に保った）導体が、$z <= 0$ をすべて満たしています。その前の点 $(0, 0, d)$ に、点電荷 $q$（$q > 0$）を置きます（図1）。導体の外（$z > 0$）のポテンシャルは、次の形になります。
  $ phi = q / (4 pi epsilon_0) (1 / R_+ - 1 / R_-) quad (z > 0) $
  $R_+$ は点 $(0, 0, d)$ からの距離、$R_-$ は、面について折り返した点 $(0, 0, -d)$ からの距離です。2つ目の項は、折り返した点に置いた像 $-q$ のポテンシャルですが、そこには実際には何もありません。本当にある電荷は、$q$ と、導体の表面 $z = 0$ の面電荷だけです。その密度は
  $ sigma(s) = -(q d) / (2 pi (s^2 + d^2)^(3 \/ 2)) $
  です（$s$ は $z$ 軸からの距離）。以上のことは使ってかまいません。

  #zu([1], fig-k06, [接地した導体の前の点電荷 $q$ と、導体の表面に現れる負の電荷。])

  表面の電荷 $sigma$ だけがつくるポテンシャルを $phi_sigma$ と書きます。点電荷のポテンシャルの重ね合わせなので、次の式です（$bold(r)'$ は面 $z = 0$ の上の点）。
  $ phi_sigma (bold(r)) = integral.double_(z' = 0) (sigma(s')) / (4 pi epsilon_0 abs(bold(r) - bold(r)')) dif S' $
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$phi_sigma$ が、面の上と下で対称である（$z$ を $-z$ に変えても同じ値になる）理由を答えなさい。このことを使って、$phi_sigma$ は、$z > 0$ では点 $(0, 0, -d)$ に置いた $-q$ のポテンシャルに、$z < 0$ では点 $(0, 0, d)$ に置いた $-q$ のポテンシャルに等しいことを示しなさい。導体の中で、$q$ と $sigma$ のポテンシャルの和が0になることも確かめなさい。],
    [(2)　$z$ 軸の上の点 $(0, 0, z)$（$z > 0$）で、$phi_sigma$ を面の上の積分から直接求め、(1) と合うことを確かめなさい。次の積分は使ってかまいません。
      $ integral_0^infinity (s dif s) / ((s^2 + d^2)^(3 \/ 2) sqrt(s^2 + z^2)) = 1 / (d (d + z)) $],
    [(3)　$sigma$ だけがつくる電場の電気力線を、面の上と下の両方に描きなさい。また、$q$ と $sigma$ を合わせた電場の電気力線も描きなさい。$z > 0$ の領域のグリーン関数 $G_upright(D)$ は、$G_0$（点の源だけの項）に、領域の中でラプラス方程式を満たす関数を足したものです。この足した関数は、実際には何がつくっているものですか。],
  )
]
