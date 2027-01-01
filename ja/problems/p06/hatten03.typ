#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題6.4・8.2 は、与えられた力から軌道や安定性を調べる。ここは逆に、軌道の形から力を求め、有限の時間で中心に届くことと、同じ力の円軌道が不安定なことを、有効ポテンシャルのグラフでつなぐ。

// 図1：O を通る半径 R の円の上を動く物体。A は O から最も遠い点
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.55
  let f = 32deg
  line((-0.5, 0), (2 * R + 0.7, 0), stroke: (paint: c.line, thickness: 0.6pt))
  circle((R, 0), radius: R, stroke: (paint: c.blue, thickness: 1.3pt))
  let r = 2 * R * calc.cos(f)
  let P = (r * calc.cos(f), r * calc.sin(f))
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.8pt))
  arc((0, 0), start: 0deg, stop: f, radius: 0.62, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.72, 0.2), anchor: "west", lab(size: 8.5pt)[$phi$])
  content((P.at(0) * 0.52 - 0.06, P.at(1) * 0.52 + 0.06), anchor: "south-east", lab(size: 8.5pt)[$r$])
  // 半径
  line((R, 0), (R + R * calc.cos(-55deg), R * calc.sin(-55deg)), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  content((R + 0.28 * R + 0.2, -0.42 * R + 0.04), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$R$])
  circle((R, 0), radius: 0.04, fill: c.sub, stroke: none)
  // 動く向き（円の接線の向き。円の中心から見た角は 2φ）
  let t = (-calc.sin(2 * f), calc.cos(2 * f))
  arr(P, (P.at(0) + 0.95 * t.at(0), P.at(1) + 0.95 * t.at(1)))
  // O 向きの力
  arr(P, (P.at(0) - 0.8 * calc.cos(f), P.at(1) - 0.8 * calc.sin(f)), color: c.red, w: 1.1pt)
  content((P.at(0) - 0.42 * calc.cos(f) + 0.12, P.at(1) - 0.42 * calc.sin(f) - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.red)[引力])
  circle((0, 0), radius: 0.08, fill: c.ink, stroke: none)
  content((-0.12, -0.06), anchor: "north-east", lab(size: 8.5pt)[O])
  circle((2 * R, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((2 * R + 0.1, -0.06), anchor: "north-west", lab(size: 8.5pt)[A])
  circle(P, radius: 0.08, fill: c.orange, stroke: none)
})

#problem([3], level: "hatten", title: [中心を通る円：軌道の形から、力を読む], fuda: "6-4, 6-5, 6-6, 6-8", time: [60分], types: ([長い計算], [作図]))[
  質量 $m$ の物体が、点 O を中心とする中心力（引力）だけを受けて動き、図1のように、O を通る半径 $R$ の円の上を進みました。O から最も遠い点 A を通った時刻を0とします。O のまわりの角運動量 $L$ は正です。力は O からの距離 $r$ だけで決まり、$f(r)$（引力なら負）と書きます。O は大きさのない点で、物体が O に届いたあとの運動は考えません。

  #zu([1], fig1, [O を通る半径 $R$ の円の軌道。力はいつも O を向く。角 $phi$ は、OA の向きから測る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　この運動を起こす力が $f(r) = -(8 R^2 L^2) \/ (m r^5)$ であることを示しなさい。],
    [(2)　十分遠くを基準（0）にしたポテンシャルエネルギーを使って、この物体の全エネルギーを求めなさい。次に、A を出てから O に届くまでの時間を、$m$、$R$、$L$ で表しなさい。また、O に近づくとき、物体の速さはどうなりますか。],
    [(3)　同じ力を受け、同じ角運動量 $L$ をもつ物体が、O を中心とする円軌道を回れる半径を求め、その円軌道が安定か不安定かを判定しなさい。次に、有効ポテンシャルのグラフを描き、(2) の全エネルギーの線を引いて、図1の物体が A より遠くへ行けない理由と、角運動量があるのに O まで届いてしまう理由を説明しなさい。],
  )
]
