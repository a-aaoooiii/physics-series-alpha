#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第6節 ステップ3は、宇宙ステーションの中の物体が「浮いて見える」ところまで。第7節の例題は、力を受けない物体を回る円板から見る。ここは、引力の場所によるちがいを1次まで入れた運動方程式を回転座標系で立て、静かに投げた工具のその後を解き、第6巻の第3法則で慣性系から確かめる。

// 図1：地球のまわりの円軌道（反時計回り）と、ステーションとともに回る座標系。x は外向き、y は進む向き
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r0 = 2.6
  let a0 = 90deg
  arc((0, 0), start: 35deg, stop: 145deg, radius: r0, anchor: "origin", stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  circle((0, 0), radius: 0.62, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.8pt))
  content((0.72, -0.1), anchor: "west", lab(size: 8pt)[地球])
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  line((0, 0), (0, r0), stroke: (paint: c.ink, thickness: 0.7pt))
  content((-0.1, 1.45), anchor: "east", lab(size: 8.5pt)[$r_0$])
  arr((0, r0), (0, r0 + 1.35), color: c.red, w: 1.1pt)
  content((0.12, r0 + 1.25), anchor: "west", lab(size: 8.5pt, fill: c.red)[$x$（外向き）])
  arr((0, r0), (-1.6, r0), color: c.red, w: 1.1pt)
  content((-1.68, r0 + 0.05), anchor: "east", lab(size: 8.5pt, fill: c.red)[$y$（進む向き）])
  rect((-0.13, r0 - 0.09), (0.13, r0 + 0.09), fill: c.orange-l, stroke: (paint: c.ink, thickness: 0.8pt))
  content((0.2, r0 + 0.1), anchor: "south-west", lab(size: 8pt)[ステーション])
  let P = (-0.75, r0 + 0.65)
  line((P.at(0), r0), P, (0, P.at(1)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle(P, radius: 0.07, fill: c.blue, stroke: none)
  content((P.at(0) - 0.12, P.at(1) + 0.06), anchor: "east", lab(size: 8pt, fill: c.blue)[工具])
  arc((0, 0), start: 60deg, stop: 32deg, radius: 1.25, anchor: "origin", stroke: (paint: c.green, thickness: 0.9pt), mark: (start: "stealth", fill: c.green, scale: 0.4))
  content((1.2, 0.95), anchor: "west", lab(size: 8.5pt, fill: c.green)[$omega$])
})

#problem([3], level: "hatten", title: [前へ投げた工具は、1周すると後ろにいる], fuda: "7-6, 7-7, 7-8, 6-7", time: [90分], types: ([長い計算], [説明]))[
  宇宙ステーションが、地球のまわりの半径 $r_0$ の円軌道を、一定の角速度 $omega$ で回っています。1周の時間は $T = 92$ 分、$r_0 = 6.8 times 10^6$~m です。飛行士が、ステーションから工具を静かに投げます。工具には、地球の中心からの距離の2乗に反比例する、地球の引力だけがはたらきます。ステーションの引力と空気の抵抗は無視します。

  地球の中心を原点とし、ステーションとともに角速度 $omega$ で回る座標系で考えます。ステーションから見た工具のずれを、外向き（地球の中心から遠ざかる向き）に $x$、ステーションの進む向きに $y$ とします（図1）。工具は軌道の面の中を動き、$x$ と $y$ の大きさは、いつも $r_0$ よりずっと小さいとします。この問題では、′ は時刻での微分を表します。

  #zu([1], fig1, [ステーションとともに回る座標系。工具の位置は、地球の中心から見て $(r_0 + x, y)$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$x \/ r_0$ と $y \/ r_0$ の2次以上の項を無視すると、工具の運動方程式が $x'' = 3 omega^2 x + 2 omega y'$、$y'' = -2 omega x'$ となることを示しなさい。],
    [(2)　時刻0に、ステーション（$x = y = 0$）から、ステーションに対する速さ $v$ で工具を投げます。前（進む向き）へ投げたときと、外向きへ投げたときのそれぞれについて、$x(t)$ と $y(t)$ を求め、ステーションから見た道筋の形を説明しなさい。また、$v = 0.10$~m/s のとき、ステーションが1周したときに、工具はそれぞれどこにありますか。],
    [(3)　前へ投げた工具が1周のあとにいる場所を、慣性系で確かめます。質量 $m$ の物体が、質量 $M$ の地球のまわりを長半径 $a$ の楕円軌道で回るとき、全エネルギーは $-G M m \/ (2 a)$ で、周期の2乗は $a^3$ に比例します。このことを使って、(2) の結果を導き直しなさい。そのうえで、前へ押すと後ろに遅れる理由を、式を使わずに説明しなさい。],
  )
]
