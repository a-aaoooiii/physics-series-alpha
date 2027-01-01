#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題1.4 は、中心を通るトンネルの運動方程式を作り、単振動の周期から時間を出す。ここは球の中の引力を与え、トンネルの物体が地表すれすれの衛星の「x 座標」と同じ動きをすることと、中心を通らないトンネルでも時間が同じことを示し、3つの動きを1枚の図に描く。

// 図1：地球の断面。中心 O を通るトンネル1と、O から h 離れて平行なトンネル2。h = 0.6R
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.15
  let h = 0.6 * R
  let S = 0.8 * R
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  // x 軸
  line((-R - 0.7, 0), (R + 1.3, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((R + 1.36, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  // トンネル
  line((-R, 0), (R, 0), stroke: (paint: white, thickness: 5pt))
  line((-R, 0.09), (R, 0.09), stroke: (paint: c.orange, thickness: 0.7pt))
  line((-R, -0.09), (R, -0.09), stroke: (paint: c.orange, thickness: 0.7pt))
  line((-S, -h), (S, -h), stroke: (paint: white, thickness: 5pt))
  line((-S, -h + 0.09), (S, -h + 0.09), stroke: (paint: c.green, thickness: 0.7pt))
  line((-S, -h - 0.09), (S, -h - 0.09), stroke: (paint: c.green, thickness: 0.7pt))
  content((-0.55 * R, 0.14), anchor: "south", lab(size: 8pt, fill: c.orange)[トンネル1])
  content((-S - 0.18, -h), anchor: "east", lab(size: 8pt, fill: c.green)[トンネル2])
  // O と h
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0.02, 0.14), anchor: "south", lab(size: 8.5pt)[O])
  line((0, -0.09), (0, -h), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  content((-0.08, -0.52 * h), anchor: "east", lab(size: 8.5pt)[$h$])
  // トンネル2の物体と s
  let s = 0.5 * R
  circle((s, -h), radius: 0.08, fill: c.green, stroke: none)
  line((0, -0.09), (s, -h), stroke: (paint: c.ink, thickness: 0.6pt))
  content((s * 0.55 + 0.1, -0.5 * h), anchor: "south-west", lab(size: 8.5pt)[$r$])
  line((0.02, -h - 0.28), (s, -h - 0.28), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((s * 0.55, -h - 0.33), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$s$])
  // 出発点
  circle((R, 0), radius: 0.09, fill: c.orange, stroke: none)
  line((R + 0.12, -0.12), (R + 0.55, -0.55), stroke: (paint: c.sub, thickness: 0.5pt))
  content((R + 0.58, -0.6), anchor: "north-west", lab(size: 8pt, w: 3.2cm, al: left)[物体1と衛星は、ここから同時に出発する])
  // 衛星の向き
  arc((0, 0), start: 8deg, stop: 40deg, radius: R + 0.22, anchor: "origin", stroke: (paint: c.blue, thickness: 1pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content(((R + 0.32) * calc.cos(27deg), (R + 0.32) * calc.sin(27deg)), anchor: "south-west", lab(size: 8pt, fill: c.blue)[衛星が回る向き])
})

#problem([2], level: "kihon", title: [トンネルを落ちる物体と、地表すれすれの衛星], fuda: "6-1", time: [20分], types: ([作図], [説明]))[
  地球を、半径 $R = 6.37 times 10^6$~m の一様な球とみなします。空気の抵抗、摩擦、地球の自転は無視します。このとき、地球の中で、中心 O から距離 $r$ のところにある質量 $m$ の物体は、O の向きに大きさ $(m g \/ R) r$ の引力を受けます（$g = 9.8 space "m/s"^2$ は地表の重力の加速度。このことは使ってかまいません）。

  地球に、まっすぐで細いトンネルを2本ほります（図1）。トンネル1は O を通り、その向きに $x$ 軸をとります。トンネル2は、トンネル1と平行で、O からの距離が $h$（$0 < h < R$）です。

  #zu([1], fig-k02, [地球の断面と2本のトンネル。$s$ は、トンネル2のまん中から測った物体の位置（右が正）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　トンネル1の入り口（$x = R$）で物体1を静かに離すのと同時に、同じ点から衛星が、地表すれすれの半径 $R$ の円軌道を、一定の速さで回り始めました。衛星の $x$ 座標が $x'' = -(g \/ R) x$ を満たすことを示し、物体1と衛星の $x$ 座標がいつも等しいことを説明しなさい。また、衛星の動きから、物体1が反対側の出口に着くまでの時間を分で求めなさい（$sqrt(65) approx 8.06$）。],
    [(2)　トンネル2の右の入り口（$s > 0$ の側）で物体2を静かに離します。引力の、トンネルに沿った向きの成分が $-(m g \/ R) s$ であることを示しなさい。また、反対側の出口に着くまでの時間が、$h$ によらず (1) と同じになることを示しなさい。],
    [(3)　$h = 0.6 R$ とし、衛星・物体1・物体2が同時に出発したとします。出発から反対側に着くまでの時間を3等分して、出発のとき、$1 \/ 3$、$2 \/ 3$ の時間がたったとき、着いたときの3つの位置を、1枚の図に描きなさい。また、「トンネル2は短いのだから、早く着くはずだ」という考えのどこが誤りかを説明しなさい。],
  )
]
