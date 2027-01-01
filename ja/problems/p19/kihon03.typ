#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「地球の磁場の中の電子」・確認問題2.1〜2.3 は、粒子と速さから円の半径・回る向きを出す。到達テスト2 は、半径から陽子の運動エネルギーを出す。ここは逆に、軌跡の図だけから、進んだ向き・電荷の符号・板で失ったエネルギーを読み取る。

// 図1：紙面の裏から表へ向かう磁場の中の軌跡。板（y = 0）の下側は半径 20 cm、上側は 15 cm。8 cm を図の 1 cm で描く
#let k03-R1 = 2.5
#let k03-R2 = 1.875
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 磁場の印（軌跡・文字に重ならない格子点だけ）
  for i in range(-4, 3) {
    for j in range(-3, 4) {
      let (px, py) = (i * 0.95 + 0.35, j * 0.72 + 0.0)
      if j == 0 { continue }
      let d1 = calc.abs(calc.sqrt(calc.pow(px + k03-R1, 2) + py * py) - k03-R1)
      let d2 = calc.abs(calc.sqrt(calc.pow(px + k03-R2, 2) + py * py) - k03-R2)
      if (py < 0 and d1 < 0.2) or (py > 0 and d2 < 0.2) { continue }
      if (i, j) in ((-2, -1), (-1, -2), (-1, 1), (-1, 2), (-2, 1), (-2, -2), (-1, -1)) { continue }
      circle((px, py), radius: 0.06, stroke: (paint: c.sub, thickness: 0.4pt))
      circle((px, py), radius: 0.015, fill: c.sub, stroke: none)
    }
  }
  // 板
  rect((-0.75, -0.05), (0.75, 0.05), fill: c.sub, stroke: none)
  content((0.85, 0), anchor: "west", lab[薄い板])
  // 軌跡
  curve(t => (-k03-R1 + k03-R1 * calc.cos(t), k03-R1 * calc.sin(t)), -1.15, 0, stroke: (paint: c.orange, thickness: 1.5pt))
  curve(t => (-k03-R2 + k03-R2 * calc.cos(t), k03-R2 * calc.sin(t)), 0, 2.0, stroke: (paint: c.orange, thickness: 1.5pt))
  // 中心と半径
  for (R, a, tx) in ((k03-R1, -0.62, [20 cm]), (k03-R2, 0.75, [15 cm])) {
    circle((-R, 0), radius: 0.04, fill: c.ink, stroke: none)
    line((-R, 0), (-R + R * calc.cos(a), R * calc.sin(a)), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
    content((-R + 0.52 * R * calc.cos(a), 0.52 * R * calc.sin(a)), box(fill: white, inset: 1.5pt, lab(tx)))
  }
  content((2.45, 1.44), anchor: "west", lab(fill: c.sub)[$bold(B)$（裏から表へ）])
})

#problem([3], level: "kihon", title: [軌跡から読み取る], fuda: "19-2", time: [20分], types: ([作図], [説明]))[
  真空の中に、紙面の裏から表へ向かう、大きさ 1.0 T の一様な磁場があります。電荷をもつ1個の粒子が、紙面の中を動いて薄い板を通りぬけ、図1の軌跡を残しました。軌跡は、板の下側では半径 20 cm の円弧、上側では半径 15 cm の円弧です。軌跡には、どちら向きに進んだかの印は残っていません。粒子は、板の中で原子とぶつかって遅くなりますが、板を通るあいだに進む向きは変わらなかったとします。

  #zu([1], fig-k03, [磁場の中に残った、1個の粒子の軌跡（橙）。$dot.o$ は、磁場が紙面の裏から表へ向かうことを表す。破線は円弧の半径。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　粒子は、板を下から上へ通りましたか、それとも上から下へ通りましたか。理由も説明しなさい。],
    [(2)　粒子の電荷は、正と負のどちらですか。理由も説明しなさい。],
    [(3)　電荷の大きさは $e = 1.6 times 10^(-19)$~C、質量は陽子と同じ $m = 1.67 times 10^(-27)$~kg だとします。板に入る前の速さを求めなさい。また、板に入る前と出たあとの運動エネルギーを MeV の単位で求め、板で失った割合を答えなさい（$1 "MeV" = 1.6 times 10^(-13)$~J）。],
    [(4)　板を取りのぞき、同じ磁場の中の1点 O から、質量 $m$、電荷 $+e$ の粒子と、質量 $m$、電荷 $-e$ の粒子を、同時に、(3) で求めた板に入る前の速さで、図の上向きに出します。2つの粒子の軌道を1つの図に描きなさい。円を半周するのは、どちらかが先ですか、それとも同時ですか。理由も説明しなさい。また、$+e$ の粒子が半周したときの、2つの粒子のあいだの距離を求めなさい。粒子どうしの力は無視します。],
  )
]
