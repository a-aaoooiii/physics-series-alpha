#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "../../volumes/v20/circuit.typ": odot
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題3.1(1)〜(3)（一様な磁場の誘導電場、定数ベクトルを足しても式を満たす）・3.2（1本のソレノイドの中と外の大きさ）は、ソレノイドが1本。ここは、軸のずれた2本の誘導電場を重ねて、磁場がずっと0の場所に一様な電場ができる場面を作り、循環と rot E の言葉で説明する。

// 図1：軸の向きから見た断面。大きいソレノイド（半径 a、橙）の中に、軸を x の向きに d ずらした細いソレノイド（半径 c、青）。穴の外だけに磁場（⊙、緑）
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, d, cc) = (2.1, 0.85, 0.75)
  circle((0, 0), radius: a, fill: c.green-l, stroke: (paint: c.orange, thickness: 1.5pt))
  for p in ((-0.55, 0.5), (-0.55, -0.5), (-1.3, 0.2), (-1.3, -0.55), (-0.6, 1.4), (-0.6, -1.4), (0.35, 1.35), (0.35, -1.35), (1.25, 1.2), (1.25, -1.2), (-1.35, 1.15), (-1.35, -1.15)) {
    odot(p, r: 0.08)
  }
  circle((d, 0), radius: cc, fill: white, stroke: (paint: c.blue, thickness: 1.5pt))
  // 軸
  line((-2.6, 0), (2.7, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.5), (0, 2.6), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.66), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  circle((d, 0), radius: 0.045, fill: c.blue, stroke: none)
  // 長さ
  line((0, -0.14), (d, -0.14), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content((d * 0.6, -0.2), anchor: "north", lab(size: 8pt)[$d$])
  line((d, 0), (d + cc * calc.cos(50deg), cc * calc.sin(50deg)), stroke: (paint: c.blue, thickness: 0.6pt))
  content((d + 0.14, 0.36), lab(size: 8pt, fill: c.blue)[$c$])
  line((0, 0), (a * calc.cos(158deg), a * calc.sin(158deg)), stroke: (paint: c.orange, thickness: 0.6pt))
  content((-1.02, 0.28), lab(size: 8pt, fill: c.orange)[$a$])
  // 引き出し線
  line((a * calc.cos(35deg), a * calc.sin(35deg)), (2.5, 1.55), stroke: (paint: c.orange, thickness: 0.5pt))
  content((2.55, 1.6), anchor: "west", lab(size: 8pt, fill: c.orange)[大きいソレノイド])
  line((d + cc * calc.cos(-40deg), cc * calc.sin(-40deg)), (2.5, -1.35), stroke: (paint: c.blue, thickness: 0.5pt))
  content((2.55, -1.4), anchor: "west", lab(size: 8pt, fill: c.blue)[細いソレノイド（中が穴）])
  content((-2.2, -1.75), anchor: "east", lab(size: 8pt, fill: c.green)[磁場 $B(t)$])
  line((-2.15, -1.72), (-1.44, -1.2), stroke: (paint: c.green, thickness: 0.5pt))
})

#problem([3], level: "kihon", title: [磁場のない穴の中の、そろった電場], fuda: "20-3", time: [20分], types: ([作図], [説明]))[
  半径 $a$ の長いソレノイドの中に、半径 $c$ の細くて長いソレノイドを、軸を平行にして入れます（図1）。大きいソレノイドの軸を $z$ 軸とします。細いソレノイドの軸は、$x$ の向きに $d$ だけずれていて、$c + d < a$ です。2つのソレノイドには逆向きの電流を流し、中につくる磁場が、大きいほうは $B(t) bold(e)_z$、細いほうは $-B(t) bold(e)_z$ となるように、いつもそろえて変えます。細いソレノイドの中を「穴」と呼ぶことにします。穴の中では、2つの磁場が打ち消し合い、磁場はいつも0です。

  #zu([1], fig-k03, [2つのソレノイドを軸の向きから見た断面。磁場（緑、紙面の裏から表）は、2つのソレノイドにはさまれた部分だけにある。])

  どちらのソレノイドも、自分の外には磁場をつくらないとし、電荷はどこにもないとします。電流はゆっくり変わり、磁場はその時刻の電流で決まるとします（準定常電流）。$z$ 軸を軸とする1本の長いソレノイドの中の磁場が $B(t) bold(e)_z$ のとき、その中の誘導電場が
  $ bold(E) = 1 / 2 (dif B) / (dif t) (y, -x, 0) $
  であることは、使ってかまいません。$upright(d) B \/ upright(d) t > 0$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　細いソレノイドが穴の中につくる誘導電場を書き、大きいソレノイドの誘導電場と重ねて、穴の中の電場が、場所によらない $(0, -(d \/ 2) thin upright(d) B \/ upright(d) t, 0)$ になることを示しなさい。$d = 3.0$~cm、$upright(d) B \/ upright(d) t = 0.20$~T/s のときの大きさも求めなさい。],
    [(2)　断面の図に、穴の中の電場の矢印を何本か描きなさい。また、穴の中にかいた円を1周する電場の循環が、0になることを確かめなさい。],
    [(3)　大きいソレノイドの巻き線のすぐ内側にある、$z$ 軸を中心とする半径 $a$ の円を、反時計回りに1周する電場の循環を求めなさい。また、穴の中の磁場はいつも0なのに、穴の中に電場があることが、ファラデーの法則と食いちがわない理由を、$op("rot") bold(E)$ と循環の言葉で説明しなさい。],
  )
]
