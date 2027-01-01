#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の到達テスト8(2)(3) は、双極子と点電荷のあいだの力を求めるまで。ここは力の式を与え、「向きがそろう運動」と「引かれる運動」の速さを比べ、どちらが先に起こるかを見積もる。

// 図1：点電荷 Q と、傾いた棒
#let fig-rod = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let G = (4.8, 0)
  let al = 26deg
  let hd = 1.2
  let pp = (G.at(0) + hd * calc.cos(al), hd * calc.sin(al))
  let pm = (G.at(0) - hd * calc.cos(al), -hd * calc.sin(al))
  line((0, 0), (6.7, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: 0.2, fill: c.red-l, stroke: (paint: c.red, thickness: 0.9pt))
  content((0, 0), lab(size: 9pt, fill: c.red)[+])
  content((0, 0.3), anchor: "south", lab(fill: c.red)[$Q$（固定）])
  line(pm, pp, stroke: (paint: c.ink, thickness: 1.3pt))
  circle(pp, radius: 0.16, fill: c.red-l, stroke: (paint: c.red, thickness: 0.9pt))
  content(pp, lab(size: 8pt, fill: c.red)[+])
  circle(pm, radius: 0.16, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  content(pm, lab(size: 8pt, fill: c.blue)[−])
  content((pp.at(0) + 0.25, pp.at(1)), anchor: "west", lab[$q$、$m$])
  content((pm.at(0) - 0.25, pm.at(1)), anchor: "east", lab[$-q$、$m$])
  circle(G, radius: 0.045, fill: c.ink, stroke: none)
  arc(G, start: 0deg, stop: al, radius: 0.6, anchor: "origin", stroke: (paint: c.ink, thickness: 0.5pt))
  content((G.at(0) + 0.68, 0.15), anchor: "west", lab(size: 8pt)[$alpha$])
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3)
  line((0, -1.0), (G.at(0), -1.0), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((2.4, -1.05), anchor: "north", lab[$r$])
  for x in (0, G.at(0)) { line((x, if x == 0 { -0.25 } else { -0.08 }), (x, -1.1), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted")) }
  // 棒の長さ d
  let n = (calc.sin(al), -calc.cos(al))
  let off = 0.42
  line((pm.at(0) - off * n.at(0), pm.at(1) - off * n.at(1)), (pp.at(0) - off * n.at(0), pp.at(1) - off * n.at(1)), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((G.at(0) - (off + 0.08) * n.at(0) - 0.05, -(off + 0.08) * n.at(1)), anchor: "south-east", lab[$d$])
})

#problem([9], level: "hyojun", title: [まず向きをそろえ、それから引かれる], fuda: "17-10, 3-11", time: [30分], types: ([見積もり], [説明]))[
  質量がどちらも $m$ の2つの小さな粒に、電荷 $q$ と $-q$（$q > 0$）を固定し、長さ $d$ の軽い棒でつなぎます。これを、重力も摩擦もない真空の中の、固定された点電荷 $Q$（$Q > 0$）から距離 $r$ のところに置きます。$r$ は $d$ よりずっと大きいとします。棒は、$-q$ の端が $Q$ に近く、$Q$ と棒の中心を結ぶ直線から、小さい角 $alpha$ だけ傾いています（図1）。この状態で、棒を静かに放します。

  棒の中心の位置に $Q$ がつくる電場の大きさを $E$ とします。棒の向きがこの直線にそろっているとき、棒の全体が $Q$ に引かれる力の大きさは $2 q d E \/ r$ です。このことは使ってかまいません。

  #zu([1], fig-rod, [点電荷 $Q$ と、2つの粒をつないだ棒。$r$ は、実際には $d$ よりずっと大きい。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　棒の向きの運動を調べます。棒のまわりの電場はどこでも $E$ で一様だとみなして、$alpha$ が小さいときの振動の角振動数 $omega$ を求めなさい。],
    [(2)　棒の中心が $Q$ のほうへ引かれる加速度の大きさ $A$ を、$q$、$d$、$E$、$m$、$r$ で表しなさい。また、棒の全体が受ける力は、1つの粒が受ける力 $q E$ の何倍ですか。ずっと小さくなる理由も説明しなさい。],
    [(3)　加速度がずっと $A$ のままだとして、棒が距離 $r$ を進む時間を見積もりなさい。そのあいだに、(1) の振動は何回くり返されますか。$r = 100 d$ の場合の数を求め、「向きがそろう運動」と「引かれる運動」のどちらが速いかを答えなさい。],
    [(4)　はじめに棒が逆向き、つまり $+q$ の端が $Q$ に近い側に置かれていたとします。棒がちょうど逆向きにそろっているとき、全体が受ける力の向きと大きさを答えなさい。また、そこからわずかに傾いていたとき、傾きはそのあとどう変わりますか。傾きが小さいあいだの運動方程式を使って説明しなさい。],
  )
]
