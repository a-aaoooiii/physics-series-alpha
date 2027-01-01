#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.3 は、2つの湧き出しの場の発散と、球面の流束の合計を求める。ここは湧き出しと吸い込みの組で、流線の1本1本がどこへ行くかを、輪に張った面の流束から決める。

// 図1：O（湧き出し）、P（吸い込み）、点 Q と、角 α・β。z 軸は上向き
#let fig1 = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let P = (0, 1.25)
  let Q = (2.3, 2.15)
  line((0, -0.45), (0, 2.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.81), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, 0), Q, stroke: (paint: c.orange, thickness: 0.9pt))
  line(P, Q, stroke: (paint: c.blue, thickness: 0.9pt))
  // 角 α（O のまわり）、β（P のまわり）。z 軸の正の向きから測る
  let aQ = calc.atan2(Q.at(1), Q.at(0))
  let bQ = calc.atan2(Q.at(1) - P.at(1), Q.at(0))
  curve(u => (0.5 * calc.sin(u * 1deg), 0.5 * calc.cos(u * 1deg)), 0, aQ.deg(), n: 40, stroke: (paint: c.orange, thickness: 0.7pt))
  curve(u => (0.42 * calc.sin(u * 1deg), 1.25 + 0.42 * calc.cos(u * 1deg)), 0, bQ.deg(), n: 40, stroke: (paint: c.blue, thickness: 0.7pt))
  content((0.62 * calc.sin(aQ / 2), 0.62 * calc.cos(aQ / 2)), anchor: "center", lab(fill: c.orange)[$alpha$])
  content((0.58 * calc.sin(bQ / 2), 1.25 + 0.58 * calc.cos(bQ / 2)), anchor: "center", lab(fill: c.blue)[$beta$])
  circle((0, 0), radius: 0.065, fill: c.red, stroke: none)
  circle(P, radius: 0.065, fill: c.blue, stroke: none)
  circle(Q, radius: 0.045, fill: c.ink, stroke: none)
  content((-0.13, 0), anchor: "east", lab(size: 8pt)[O（湧き出し、強さ4）])
  content((-0.13, 1.25), anchor: "east", lab(size: 8pt)[P（吸い込み、強さ1）])
  content((Q.at(0) + 0.1, Q.at(1)), anchor: "west", lab[Q])
})

#problem([1], level: "hatten", title: [吸い込まれる流れ、逃げる流れ], fuda: "15-1, 15-4, 15-7", time: [75分], types: ([作図], [説明]))[
  原点 O に強さ4の湧き出しがあり、$z$ 軸の上の点 $upright(P)(0, 0, d)$（$d > 0$）に強さ1の吸い込みがあります。強さ $q$ の湧き出しとは、それだけを囲む閉じた面から、合計 $4 pi q$ の流束が出ていくという意味です。2つを合わせた場は、$bold(e)_z$ を $z$ 軸の正の向きの単位ベクトルとして
  $ bold(A) = 4 bold(r) / r^3 - (bold(r) - d bold(e)_z) / abs(bold(r) - d bold(e)_z)^3 $
  です。この場は、$z$ 軸のまわりに回しても変わりません。$z$ 軸の上にない点 Q について、$z$ 軸の正の向きと、O から Q への向きのなす角を $alpha$、$z$ 軸の正の向きと、P から Q への向きのなす角を $beta$ とします（図1）。

  #zu([1], fig1, [湧き出し O、吸い込み P と、点 Q を見る角 $alpha$、$beta$。どちらの角も、$z$ 軸の正の向きから測る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$z$ 軸の上で $bold(A) = bold(0)$ となる点をすべて求め、$z$ 軸の上の流れの向きを、区間ごとに答えなさい。また、O と P の両方を囲む閉じた面から出ていく流束を求め、O から湧き出した量のうち、どれだけの割合が P に吸い込まれるかを答えなさい。],
    [(2)　$z$ 軸の上にない1本の流線を考えます。この流線の上では、$cos alpha$ と $cos beta$ のある組み合わせが、いつも同じ値になります。その組み合わせを見つけ、値が変わらない理由を示しなさい。],
    [(3)　O から、$z$ 軸の正の向きと角 $alpha_0$（$0 < alpha_0 < 180 degree$）をなす向きに出た流線は、どこへ行きますか。$alpha_0$ の値で場合を分けて答え、遠くへ去る流線については、最後に向かう向きも求めなさい。また、$alpha_0 = 90 degree$ の流線を含めて、流線の図を描きなさい。],
  )
]
