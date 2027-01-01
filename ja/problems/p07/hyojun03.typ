#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編のステップ5、例題「ボウリングの球」、確認問題2.4、到達テスト2(3) は、はじめに速さを与えた物体が床をすべる運動。ここは、加速する布の上の転がりを慣性力で解き、台に移ってから止まるまでを追い、必ず止まることを、台の上の点のまわりの角運動量（値がずっと0）から説明する。

// 図1：台に敷いた布の上の球。布を右（前）へ引く
#let fig-cloth = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-3.4, 0), (4.2, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  for i in range(0, 30) { line((-3.25 + 0.25 * i, 0), (-3.4 + 0.25 * i, -0.15), stroke: (paint: c.sub, thickness: 0.4pt)) }
  // 布
  line((-1.9, 0.05), (2.9, 0.05), stroke: (paint: c.blue, thickness: 2.4pt))
  arr((2.95, 0.05), (3.9, 0.05), color: c.blue, w: 1.2pt)
  content((3.45, 0.2), anchor: "south", lab(fill: c.blue)[加速度 $A$])
  content((-1.9, 0.18), anchor: "south", lab(size: 8pt, fill: c.blue)[布の後ろの端])
  // 球
  circle((0, 0.95), radius: 0.85, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  circle((0, 0.95), radius: 0.045, fill: c.ink, stroke: none)
  line((0, 0.95), (0.85 * calc.cos(40deg), 0.95 + 0.85 * calc.sin(40deg)), stroke: (paint: c.sub, thickness: 0.5pt))
  content((0.24, 1.3), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$R$])
  content((-0.12, 0.98), anchor: "east", lab(size: 8.5pt)[$M$])
  content((-2.9, -0.22), anchor: "north", lab(size: 8pt)[台])
  arr((1.6, 1.3), (2.4, 1.3), color: c.sub, w: 0.8pt)
  content((2.46, 1.3), anchor: "west", lab(size: 8pt, fill: c.sub)[前])
})

#problem([3], level: "hyojun", title: [敷いた布を引き抜いても、球は止まる], fuda: "7-2, 7-6", time: [35分], types: ([説明],))[
  水平な台の上に薄い布を敷き、その上に、質量 $M$、半径 $R$ の一様な球（中心を通る軸のまわりの慣性モーメントは $(2 \/ 5) M R^2$）をのせます。はじめは、布も球も止まっています。時刻0から、布を水平に一定の加速度 $A = 4.9 space "m/s"^2$ で引くと、時刻 $t_1 = 0.50$~s に布の後ろの端が球の下を抜け、球は台の上に移りました（図1）。布を引く向きを「前」と呼びます。

  布の厚さは無視でき、球が台に移るのは一瞬のことで、そのあいだに球の速度も回転も変わらないとします。球と台のあいだの動摩擦係数は $mu' = 0.25$ で、台は十分に広く、$g = 9.8 space "m/s"^2$ とします。(1)〜(3) では、球は布の上ですべらないとします。

  #zu([1], fig-cloth, [台に敷いた布の上に、球をのせる。布を前へ、一定の加速度 $A$ で引く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　布といっしょに動く座標系で、慣性力を加えて、球の運動方程式と、中心のまわりの回転の式を書きなさい。それを解いて、球の中心の加速度の向きと大きさを、布から見た場合と、台から見た場合のそれぞれについて、$A$ で表しなさい。],
    [(2)　球が布の上ですべらないために、球と布のあいだの静止摩擦係数は、少なくともいくら必要ですか。また、時刻 $t_1$ での、台から見た球の中心の速さ $V_1$、角速度を $omega_1$ としたときの $R omega_1$ の値、球の回る向きを答えなさい。],
    [(3)　台に移った球は、台の上をすべり始めます。移ってから中心の速さが0になるまでの時間を求め、そのとき球の回転はどうなっているかを答えなさい。また、球が、はじめの位置から台に対して動いた距離を求めなさい。],
    [(4)　布の引き方を変えて、布の加速度が一定でなくても、球が布の上ですべっても、布が抜けたあと、球は最後に必ず止まります。その理由を、球が動く直線の真下にある、台の上の決まった点のまわりの角運動量を使って説明しなさい。],
  )
]
