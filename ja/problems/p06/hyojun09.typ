#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題5.4 は決まった力 −κr の有効ポテンシャル、確認問題8.1 は万有引力の円軌道のまわりの振動を扱う。ここは、引く側のおもりも自分で動くので、r の運動の質量と、回る運動の質量が違う。

// 図1：台の上の球と、穴の下のおもり
#let fig-table = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 台（斜めから見た平行四辺形）と厚み
  line((0, 0), (6.9, 0), (8.3, 1.9), (1.4, 1.9), close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  line((0, 0), (0, -0.14), (6.9, -0.14), (6.9, 0), stroke: (paint: c.sub, thickness: 0.8pt))
  line((6.9, -0.14), (8.3, 1.76), (8.3, 1.9), stroke: (paint: c.sub, thickness: 0.8pt))
  let H = (3.1, 0.95)
  // 球の道筋の一部
  circle(H, radius: (1.95, 0.62), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  circle(H, radius: (0.09, 0.05), fill: c.ink, stroke: none)
  let P = (H.at(0) + 1.95 * calc.cos(-35deg), H.at(1) + 0.62 * calc.sin(-35deg))
  line(H, P, stroke: (paint: c.ink, thickness: 1pt))
  arr(P, (P.at(0) + 0.75, P.at(1) + 0.42), color: c.red, w: 1.2pt)
  circle(P, radius: 0.12, fill: c.blue, stroke: none)
  content((P.at(0) + 0.25, P.at(1) - 0.12), anchor: "west", lab(size: 8pt, fill: c.blue)[球（質量 $m$）])
  content((3.95, 0.86), anchor: "south", lab[$r$])
  content((H.at(0) - 0.12, H.at(1) + 0.05), anchor: "south-east", lab(size: 8pt)[穴])
  // 台の下の糸とおもり
  line((H.at(0), -0.14), (H.at(0), -1.05), stroke: (paint: c.ink, thickness: 1pt))
  line(H, (H.at(0), 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  rect((H.at(0) - 0.25, -1.5), (H.at(0) + 0.25, -1.05), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  content((H.at(0) + 0.35, -1.27), anchor: "west", lab(size: 8pt, fill: c.orange)[おもり（質量 $M$）])
  line((H.at(0) - 0.5, -0.95), (H.at(0) - 0.5, -1.6), stroke: (paint: c.orange, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.4))
})

#problem([9], level: "hyojun", title: [台の上を回る球と、穴の下のおもり], fuda: "6-5, 6-8, 3-11", time: [35分], types: ([作図],))[
  なめらかな水平の台に小さな穴があり、軽くてのびない糸が通っています。糸の、台の上の端には質量 $m$ の小さな球が、穴の下の端には質量 $M$ のおもりがついています（図1）。球は台の上をすべって動き、おもりは上下にだけ動きます。摩擦と空気の抵抗は無視し、糸はたるまないとします。

  穴から球までの距離を $r$、球の、穴のまわりの角運動量を $L$（$> 0$）、重力の加速度を $g$ とします。おもりの重力によるポテンシャルエネルギーは、$r = 0$ のときのおもりの位置を0の基準にとります。「′」は時刻での微分です。

  #zu([1], fig-table, [台の上の球と、穴の下のおもり。球が穴から遠ざかると、その分だけ、おもりが上がる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　球とおもりを合わせた力学的エネルギー $E$ を、$r$、$r'$ と定数だけの式で表しなさい。その式から、有効ポテンシャル $U_"eff" (r)$ を読みとり、グラフの形を描きなさい。],
    [(2)　球を、穴から $r_1$ の点で、糸と垂直に速さ $v_1$ で打ち出すと、穴からの距離は $r_1$ と $2 r_1$ のあいだを行き来しました。$v_1$ を求めなさい。また、同じ角運動量で円を描いて回るときの半径を求めなさい。$m = 0.10$~kg、$M = 0.20$~kg、$r_1 = 0.30$~m、$g = 9.8 space "m/s"^2$ のときの値も答えなさい。$(8 \/ 3)^(1 \/ 3) approx 1.39$ を使ってよいです。],
    [(3)　半径 $r_0$ の円を描いて回っている球を、$r$ の向きに少しだけずらします。$r$ が振動する角振動数 $omega_r$ と、球が穴のまわりを回る角速度 $omega_phi$ の比を求めなさい。球が1周するごとに、ちょうど同じ向きで穴に最も近づくのは、$M$ が $m$ の何倍のときですか。],
    [(4)　(1) の $E$ の式で、$r'$ を含む項と、$L$ を含む項とでは、入っている質量が違います。その理由を説明しなさい。],
  )
]
