#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「剛体球での散乱角」・確認問題9.1・9.2・到達テスト7(1)(2) は、球の的だけで、散乱角と断面積の割合を計算する。ここは同じ散乱断面積をもつ円錐と球を並べ、散乱角の散らばり方のグラフから的の形を言い当てる。球の割合は判定の材料にだけ使う。

// 図1：左が円錐（頂点をビームに向ける）、右が剛体球。どちらも半径 a の影
#let k10-beam(x0, x1, a) = {
  import cetz.draw: *
  for y in (-1.3, -0.65, 0.65, 1.3) { arr((x0, y * a), (x1, y * a), color: c.orange, w: 0.9pt, s: 0.45) }
}
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.0
  let al = 35deg
  let h = a / calc.tan(al)
  // 円錐
  k10-beam(-2.2, -0.9, a)
  line((-2.3, 0), (h + 0.7, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((h, a), (0, 0), (h, -a), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  line(..range(0, 37).map(i => { let q = 10deg * i; (h + 0.2 * calc.cos(q), a * calc.sin(q)) }), close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  arc((0, 0), start: 0deg, stop: al, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.72 * calc.cos(al / 2), 0.72 * calc.sin(al / 2)), lab[$alpha$])
  line((h + 0.45, 0), (h + 0.45, a), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((h + 0.52, a / 2), anchor: "west", lab(fill: c.sub)[$a$])
  content((0.1, -1.7), anchor: "north", lab[円錐])
  content((-1.6, 1.42), anchor: "south", lab(fill: c.orange)[ビーム])
  // 剛体球
  let o = 7.0
  k10-beam(o - 3.0, o - 1.7, a)
  line((o - 3.1, 0), (o + 1.7, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((o, 0), radius: a, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  line((o, 0), (o, a), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((o + 0.08, a / 2), anchor: "west", lab(fill: c.sub)[$a$])
  content((o - 0.6, -1.7), anchor: "north", lab[球])
  content((o - 2.4, 1.42), anchor: "south", lab(fill: c.orange)[ビーム])
})

#problem([10], level: "kihon", title: [同じ影をもつ、とがった的と丸い的], fuda: "7-9", time: [15分], types: ([作図], [説明]))[
  平行にそろえた一様な粒子の流れ（ビーム）を、固定した的に当てます。的は、次の2種類です（図1）。
  - 円錐：底面の半径が $a$ で、頂点をビームに向ける。軸はビームに平行で、軸と側面のなす角（半頂角）は $alpha$（$0 < alpha < 90 degree$）。
  - 球：半径 $a$。

  どちらもなめらかでかたく、粒子は当たると、速さを変えずにはね返ります。面に沿った速度の成分は変わらず、面に垂直な成分は向きだけが逆になります。粒子は小さく、粒子どうしの衝突は考えません。ビームに垂直な面の単位面積を、単位時間に通る粒子の数を、ビームの流れ $J$ とします。

  #zu([1], fig-k10, [2種類の的。左の円錐も右の球も、ビームの来る向きから見ると、半径 $a$ の円に見える。])

  粒子が進んでくる直線と、的の軸（球では、中心を通りビームに平行な直線）との距離を衝突径数 $b$、はね返ったあとの速度の向きが、はじめの速度の向きとなす角を散乱角 $theta$ とします。球に当たった粒子では $b = a cos(theta \/ 2)$ が成り立つことを、使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　円錐に当たった粒子の散乱角は、衝突径数によらず $2 alpha$ になることを、図を描いて示しなさい。],
    [(2)　2つの的の散乱断面積（単位時間に散乱される粒子の数を、ビームの流れ $J$ で割った面積）を求めなさい。また、横軸を $b$、縦軸を $theta$ として、球と、$alpha = 30 degree$ の円錐のグラフを、同じ図に描きなさい。],
    [(3)　箱に隠した2つの的 X、Y に、同じビームを当てました。一方は球、もう一方は円錐で、影の半径はどちらも $a$ です。単位時間に散乱された粒子の数は、X と Y で同じでした。X では、散乱された粒子の半分が、散乱角 $90 degree$ をこえて手前にはね返りました。Y では、散乱された粒子の全部が、散乱角 $60 degree$ の向きに出ました。X と Y は、それぞれどちらの的ですか。円錐の半頂角も答えなさい。また、散乱された粒子の数を数えるだけでは、的の形がわからない理由を説明しなさい。],
  )
]
