#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本文の振り子は、拘束の力（張力）が動ける向きに垂直な例。よくある誤解は「摩擦のある運動には使えない」と言う。ここは、静止摩擦力がはたらいていても使える場合（すべらない転がり）を作り、使える理由と使えなくなる境目を接点の動きで言葉にする。回転の運動エネルギーが入る点も新しい。

// 図1：半径 R の円筒の溝と、半径 a の玉。玉の中心は半径 r = R − a の円を描く
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.7
  let a = 0.66
  let r = R - a
  let th = 34deg
  let st = (paint: c.sub, thickness: 0.5pt)
  let P(rad, t) = (rad * calc.sin(t), -rad * calc.cos(t))
  // 溝（ハッチの代わりに太い灰色の帯）
  arc((0, 0), start: -155deg, stop: -25deg, radius: R + 0.09, anchor: "origin", stroke: (paint: c.sub.lighten(45%), thickness: 5pt))
  arc((0, 0), start: -155deg, stop: -25deg, radius: R, anchor: "origin", stroke: (paint: c.sub.darken(30%), thickness: 1pt))
  // 玉の中心の通る円
  arc((0, 0), start: -140deg, stop: -40deg, radius: r, anchor: "origin", stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  line((0, 0), (0, -R), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  let g = P(r, th)
  line((0, 0), P(R, th), stroke: st)
  circle(g, radius: a, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  line(g, P(R, th), stroke: st)
  circle(g, radius: 0.05, fill: c.blue, stroke: none)
  circle(P(R, th), radius: 0.07, fill: c.red, stroke: none)
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  arc((0, 0), start: -90deg, stop: -90deg + th, radius: 0.7, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  content((0.27, -0.82), anchor: "north", lab(size: 8.5pt, fill: c.orange)[$theta$])
  content((0, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[円筒の軸])
  content((P(r * 0.5, th).at(0) + 0.1, P(r * 0.5, th).at(1) + 0.05), anchor: "south-west", lab(size: 8.5pt, fill: c.sub)[$r = R - a$])
  content((g.at(0) + 0.3, g.at(1) - 0.28), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$a$])
  content((P(R, th).at(0) + 0.12, P(R, th).at(1) - 0.22), anchor: "north-west", lab(size: 8pt, fill: c.red)[接点])
  line((0, 0), P(R, -52deg), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((P(R * 0.5, -52deg).at(0) - 0.08, P(R * 0.5, -52deg).at(1) + 0.08), anchor: "south-east", lab(size: 8.5pt, fill: c.sub)[$R$])
})

#problem([6], level: "kihon", title: [溝の底で転がる玉], fuda: "12-6, 7-2", time: [20分], types: ([説明],))[
  内側の半径が $R$ の円筒を水平に寝かせて固定し、その底の近くに、半径 $a$、質量 $m$ の一様な玉を置くと、玉は#strong[すべらずに]転がって往復しました（図1）。玉は、円筒の軸に垂直な平面の中だけを動きます。玉の中心は、軸から $r = R - a$ だけ離れた円の上を動きます。軸から玉の中心へ引いた線が、鉛直下向きとなす角を $theta$ とします。中心のまわりの玉の慣性モーメントは $(2 \/ 5) m a^2$ です。

  #zu([1], fig-k06, [円筒の溝を転がる玉。玉の中心は、半径 $r = R - a$ の円（青の点線）を描く。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　すべらないとき、玉の接点の速度は0です。このことから、玉が中心のまわりに回る角速度の大きさ $omega$ を、$r$、$a$、$dot(theta)$ で表しなさい。また、玉の運動エネルギーが $T = (7 \/ 10) m r^2 dot(theta)^2$ となることを示し、$theta$ のラグランジュ方程式を求めなさい。],
    [(2)　振れが小さいときの周期を、$r$ と $g$ で表しなさい。溝がなめらかで、玉が回らずにすべって往復するときの周期の、何倍ですか。$r = 0.25$~m のときの2つの周期も求めなさい（$g = 9.8 space "m/s"^2$、$sqrt(0.25 \/ 9.8) approx 0.160$、$sqrt(1.4) approx 1.18$）。],
    [(3)　転がる玉には、溝から静止摩擦力がはたらいています。それなのに、$L = T - U$ に摩擦力を入れなくても正しい方程式が出る理由を、接点の動きから説明しなさい。また、玉がすべり始めると、この方程式が使えなくなる理由を2つ挙げなさい。],
  )
]
