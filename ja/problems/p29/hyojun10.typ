#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第7節ステップ4 と確認問題7.2(2) は、止まった観測者が動く光源を横から見る。第4節の例題は円を回るミュー粒子の時計。ここは受け手も動く円板の上で、出す側と受ける側の時計を1つの慣性系から比べ、横ドップラー効果と逆の結果になるわけを説明する。

// 図1：回る円板を上から見た図
#let fig-disk = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.6
  circle((0, 0), radius: R, fill: c.gray-l, stroke: 1.0pt + c.sub)
  let P = (R, 0)
  let qa = 60deg
  let Q = (R * calc.cos(qa), R * calc.sin(qa))
  line((0, 0), P, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line((0, 0), Q, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  arr(P, (R, 1.0), color: c.red, w: 1.1pt)
  arr(Q, (Q.at(0) - 1.0 * calc.sin(qa), Q.at(1) + 1.0 * calc.cos(qa)), color: c.red, w: 1.1pt)
  for (p, col) in (((0, 0), c.ink), (P, c.blue), (Q, c.blue)) { circle(p, radius: 0.09, fill: col, stroke: none) }
  content((-0.1, -0.1), anchor: "north-east", lab[O])
  content((R + 0.12, -0.06), anchor: "north-west", lab(fill: c.blue)[P])
  content((Q.at(0) + 0.1, Q.at(1) + 0.12), anchor: "south-west", lab(fill: c.blue)[Q])
  content((R + 0.12, 0.85), anchor: "west", lab(fill: c.red)[速さ $beta c$])
  arc((0, 0), start: 200deg, stop: 290deg, radius: R + 0.28, anchor: "origin", stroke: (paint: c.sub, thickness: 0.8pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((-0.95, -R - 0.3), anchor: "north-east", lab(size: 8pt, fill: c.sub)[回る向き])
})

#problem([10], level: "hyojun", title: [回る円板の上の送り手と受け手], fuda: "29-4, 29-7", time: [30分], types: ([説明], [見積もり]))[
  慣性系 S に中心 O が止まっている円板が、S で測って一定の速さで回っています。縁の速さは $beta c$ です（$gamma = 1 \/ sqrt(1 - beta^2)$）。O と、縁の2つの点 P、Q に、同じ種類の原子が1つずつ取りつけてあります（図1）。どの原子も、自分の時計で測って振動数 $f_0$ の光を出します。また、どの原子も、届いた光の振動数を自分の時計で測ります。光は真空の中と同じように、まっすぐ速さ $c$ で進むとします。時計の進み方は、その瞬間の速さだけで決まり、加速度にはよりません。

  #zu([1], fig-disk, [上から見た円板。O は止まっていて、P と Q は速さ $beta c$ で円を描く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　O が出した光を P が受けるときの振動数と、P が出した光を O が受けるときの振動数を、それぞれ求めなさい。],
    [(2)　P が出した光を Q が受けるときの振動数を求めなさい。それは、P と Q がどれだけ離れているかによりますか。理由も説明しなさい。],
    [(3)　止まった観測者が、真横を通る光源の光を受けると、振動数は $f_0 \/ gamma$ に下がります（横ドップラー効果）。円板と一緒に回る P の人が、「自分から見れば、O の原子が速さ $beta c$ で真横に動いている。だから、O の光は $f_0 \/ gamma$ に下がるはずだ」と言いました。(1) の答えと比べて、この考えのどこが正しくないかを説明しなさい。],
    [(4)　縁の速さが 300 m/s のとき、P が受ける O の光の振動数は、$f_0$ からどれだけの割合で変わりますか。円板の半径が 0.10 m なら、1秒に約何回転していますか。また、P が O から 300 m/s でまっすぐ遠ざかっているときの、振動数の変わる割合と比べなさい。$c = 3.0 times 10^8$~m/s とします。],
  )
]
