#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第7節 ステップ2・確認問題7.1(2) は外積の発散の公式を示し、計算で確かめるところまで。ここは、その公式から面の上の外積の積分を回転の体積積分に直す式を作り、水の圧力のトルクに使って、浮かぶ角材がまっすぐ立っていられる形を決める。

// 図1：角材の断面。a : h = 1.29 : 1、水面は断面の中心を通る
#let fig1 = cetz.canvas(length: 0.86cm, {
  import cetz.draw: *
  let a = 1.75
  let h = 1.36
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-2.6, -1.0), (2.6, 0), fill: c.blue-l, stroke: none)
  line((-2.6, 0), (2.6, 0), stroke: (paint: c.blue, thickness: 0.9pt))
  content((2.68, 0), anchor: "west", lab(size: 8.5pt, fill: c.blue)[水面])
  rect((-a / 2, -h / 2), (a / 2, h / 2), fill: c.orange-l, stroke: (paint: c.ink, thickness: 1.1pt))
  line((-a / 2, 0), (a / 2, 0), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0.08, 0.06), anchor: "south-west", lab(size: 8.5pt)[中心])
  line((-a / 2, h / 2 + 0.22), (a / 2, h / 2 + 0.22), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((0, h / 2 + 0.28), anchor: "south", lab(fill: c.sub)[$a$])
  line((-a / 2 - 0.25, -h / 2), (-a / 2 - 0.25, h / 2), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((-a / 2 - 0.32, 0.35), anchor: "east", lab(fill: c.sub)[$h$])
})

#problem([5], level: "hatten", title: [木の角材は、まっすぐ浮いていられるか], fuda: "16-2, 16-7, 15-4", time: [75分], types: ([長い計算], [説明]))[
  物体が、静かな水に浮かんで止まっています。水の密度を $rho$、重力加速度の大きさを $g$ とします。圧力は大気圧との差で測り、水面からの深さが $d$ のところで $p = rho g d$、水面より上では0です。物体の表面の小さな部分 $dif S$ は、力 $-p hat(bold(n)) dif S$ を受けます（$hat(bold(n))$ は、物体から外へ向かう単位法線ベクトル）。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　準備として、閉じた面 $S$ と、その中の領域 $V$ を考えます（$hat(bold(n))$ は外向き）。なめらかな場 $bold(G)$ について、次の式を示しなさい（積分は、ベクトルの成分ごとにとります）。
      $ integral.surf_S hat(bold(n)) times bold(G) dif S = integral_V op("rot") bold(G) dif V $],
    [(2)　物体の、水面より下にある部分の体積を $V$ とします。水から受ける力の、原点のまわりのトルクの合計は、大きさ $rho g V$ の上向きの力が、ある1点にはたらくときのトルクと同じです。このことを示し、その点がどこかを答えなさい。],
    [(3)　断面が幅 $a$、高さ $h$ の長方形の、長い一様な角材があり、密度は水の半分です。図1のように、幅の辺を水平にして浮かべました。長い軸のまわりに、小さな角 $alpha$ だけ傾けたとき、水の力と重力のトルクが、傾きをもとに戻す向きになるための $a \/ h$ の条件を求めなさい。計算は $alpha$ の1次までとします。正方形の断面なら、どうなりますか。],
  )

  #zu([1], fig1, [浮かべた角材の断面。密度が水の半分なので、面積の半分が水面より下にある。])
]
