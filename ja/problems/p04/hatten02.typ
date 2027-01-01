#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.1〜4.3 と第4節の例題は、決まった軌道 r(t) を微分して速度を求める。ここは軌道の式がわからないまま、2つの点を結ぶ矢印の長さと成分の変わる速さだけから、追いつくまでの時間を出す。

// 図1：いつも P を向いて進む Q
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P = (4.6, 2.3)
  let Q = (1.4, 0.4)
  let d = (P.at(0) - Q.at(0), P.at(1) - Q.at(1))
  let n = calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1))
  // P の道
  line((0.2, 2.3), (8.2, 2.3), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((0.25, 2.38), anchor: "south-west", lab(size: 8pt, fill: c.sub)[P の道])
  // Q から P への矢印 s
  arr(Q, (P.at(0) - 0.09 * d.at(0) / n, P.at(1) - 0.09 * d.at(1) / n), color: c.green, w: 1.1pt)
  content((3.15, 1.18), anchor: "north-west", lab(fill: c.green)[$bold(s)$（長さ $ell$）])
  // 速度
  arr(P, (P.at(0) + 1.5, P.at(1)), color: c.blue, w: 1.4pt)
  content((P.at(0) + 1.15, P.at(1) - 0.1), anchor: "north", lab(fill: c.blue)[速さ $V$])
  arr(Q, (Q.at(0) + 1.7 * d.at(0) / n, Q.at(1) + 1.7 * d.at(1) / n), color: c.orange, w: 1.6pt)
  content((Q.at(0) + 0.55, Q.at(1) + 0.78), anchor: "south-east", lab(fill: c.orange)[速さ $u$])
  // e
  arr((6.9, 1.2), (7.9, 1.2), color: c.ink, w: 1pt)
  content((7.4, 1.12), anchor: "north", lab()[$hat(bold(e))$])
  // 角 θ（s を P の先へのばした破線と、P の道のあいだ）
  line(P, (P.at(0) + 1.35 * d.at(0) / n, P.at(1) + 1.35 * d.at(1) / n), stroke: (paint: c.green, thickness: 0.6pt, dash: "dotted"))
  let th = calc.atan2(d.at(0), d.at(1))
  arc((P.at(0) + 0.75, P.at(1)), start: 0deg, stop: th, radius: 0.75, stroke: (paint: c.ink, thickness: 0.7pt))
  content((P.at(0) + 0.98 * calc.cos(th / 2), P.at(1) + 0.98 * calc.sin(th / 2)), anchor: "center", lab()[$theta$])
  circle(P, radius: 0.08, fill: c.blue, stroke: none)
  circle(Q, radius: 0.08, fill: c.orange, stroke: none)
  content((P.at(0), P.at(1) - 0.14), anchor: "north-west", lab(fill: c.blue)[P])
  content((Q.at(0) - 0.12, Q.at(1)), anchor: "east", lab(fill: c.orange)[Q])
})
#problem([2], level: "hatten", title: [いつも相手を向いて追う], fuda: "4-1, 4-2, 4-4, 1-5", time: [60分], types: ([説明],))[
  平面の上を、2つの点 P と Q が動きます。P は、一定の速さ $V$ で、まっすぐ進みます。Q は、一定の速さ $u$ で、いつも、その瞬間に P がいる向きへ進みます。P が動くにつれて、Q の進む向きは変わり続けます。

  P の進む向きの単位ベクトルを $hat(bold(e))$、Q から P への矢印のベクトルを $bold(s)$、その長さを $ell = abs(bold(s))$、$bold(s)$ と $hat(bold(e))$ のなす角を $theta$ とします（図1）。時刻 $t = 0$ で $ell = L$、$theta = theta_0$ です（$L > 0$）。Q が P に追いつくとは、$ell = 0$ になることです。

  #zu([1], fig1, [ある瞬間の P と Q。P は破線の道をまっすぐ進み、Q はその瞬間の P のほうへ進む。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　長さ $ell$ の変わる速さ $dif ell \/ upright(d) t$ と、$bold(s)$ の $hat(bold(e))$ の向きの成分 $q$ の変わる速さ $dif q \/ upright(d) t$ を、$u$、$V$、$theta$ で表しなさい。],
    [(2)　$u > V$ とします。Q が P に追いつくまでの時間 $T$ を、$L$、$u$、$V$、$theta_0$ で表しなさい。時刻 $T$ より前には追いつかないことと、時刻 $T$ にたしかに追いつくことの理由も書きなさい。また、$L = 54$~m、$u = 15$~m/s、$V = 12$~m/s、$theta_0 = 90 degree$ のとき、$T$ と、それまでに P と Q が進む道のりを求めなさい。],
    [(3)　$u = V$、$theta_0 = 90 degree$ とします。Q は P に追いつけないことを示しなさい。時間が十分にたつと、$ell$ はどんな値に近づきますか。その理由も説明しなさい。],
  )
]
