#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の第9節と確認問題9.2 は、境界がちょうど r = 一定の球面。ここは外の球面の中心がずれていて、境界の条件を1次の近似で r = b の条件に直すところから始める。電荷・力・静電容量まで通し、1次の力から2次の静電容量を読む。

// 図1：中心のずれた球形コンデンサーの断面。z 軸は上向き。ずれ δ は大きく描いた
#let fig1 = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let a = 0.85
  let b = 1.75
  let d = 0.38
  let st = (paint: c.sub, thickness: 0.5pt)
  // 殻
  circle((0, d), radius: b + 0.16, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.6pt))
  circle((0, d), radius: b, fill: white, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((0, 0), radius: a, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.2pt))
  line((0, -1.95), (0, 2.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.81), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  // 中心
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  circle((0, d), radius: 0.05, fill: c.blue, stroke: none)
  content((-0.1, -0.02), anchor: "east", lab(size: 8pt)[原点])
  line((0.16, 0), (0.16, d), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.28))
  content((0.24, 0.2), anchor: "west", lab(size: 8pt)[$delta$])
  // 半径 a（下向き左）、b（左上）
  let ta = 215deg
  line((0, 0), (a * calc.cos(ta), a * calc.sin(ta)), stroke: (paint: c.orange, thickness: 0.7pt))
  content((0.75 * a * calc.cos(ta) + 0.08, 0.75 * a * calc.sin(ta) - 0.02), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$a$])
  let tb = 150deg
  line((0, d), (b * calc.cos(tb), d + b * calc.sin(tb)), stroke: (paint: c.blue, thickness: 0.7pt))
  content((0.62 * b * calc.cos(tb), d + 0.62 * b * calc.sin(tb) + 0.06), anchor: "south", lab(size: 8pt, fill: c.blue)[$b$])
  // 点 (r, θ)
  let P = (1.08, 0.98)
  line((0, 0), P, stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  circle(P, radius: 0.05, fill: c.red, stroke: none)
  content((P.at(0) + 0.02, P.at(1) + 0.06), anchor: "south", lab(size: 8pt, fill: c.red)[$(r, theta)$])
  arc((0, 0), start: 42deg, stop: 90deg, radius: 0.62, anchor: "origin", stroke: (paint: c.ink, thickness: 0.5pt))
  content((0.34, 0.7), lab(size: 8pt)[$theta$])
  // 名前
  line((0.55, -0.5), (2.35, -0.72), stroke: (paint: c.sub, thickness: 0.4pt))
  content((2.4, -0.72), anchor: "west", lab(size: 8pt, fill: c.orange)[導体球（$V_0$）])
  line((1.45, 1.58), (2.35, 1.85), stroke: (paint: c.sub, thickness: 0.4pt))
  content((2.4, 1.85), anchor: "west", lab(size: 8pt, fill: c.blue)[導体の殻（接地）])
})

#problem([4], level: "hatten", title: [中心がわずかにずれた球形のコンデンサー], fuda: "26-8, 26-9, 18-4", time: [80分], types: ([長い計算], [説明]))[
  半径 $a$ の導体球を、内側の面が半径 $b$（$b > a$）の球面になっている導体の殻で囲みます。あいだは真空です。殻は接地し、中の導体球は、静電ポテンシャルを正の定数 $V_0$ に保ちます。

  殻の球面の中心は、導体球の中心から $z$ 軸の向きに $delta$ だけずれています（図1）。$delta$ は $b - a$ よりずっと小さいとします。導体球の中心を原点とし、点の位置を、原点からの距離 $r$ と、$z$ 軸からの角 $theta$ で表します。

  #zu([1], fig1, [中心がずれた球形のコンデンサーの、$z$ 軸を含む断面。ずれ $delta$ は大きく描いてある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　2つの導体のあいだの静電ポテンシャル $phi(r, theta)$ を、$delta$ の1次まで求めなさい。],
    [(2)　導体球の表面の電荷密度と、導体球が受ける力を、$delta$ の1次まで求めなさい。導体球は、中心をそろえた位置からわずかにずれると、元の位置へ戻されますか、離れていきますか。電荷の分布から理由を説明しなさい。],
    [(3)　(2) で求めた電荷密度を足し合わせると、導体球の全電荷は、中心がそろっているときと変わりません。それでも、静電容量は $delta$ の2次で変わります。$delta$ の2次までポテンシャルを求め直すことはせずに、(2) の力から、静電容量が中心のそろったときからどれだけ変わるかを求めなさい。増えるか減るかも答えなさい。$b = 2 a$、$delta = 0.10 a$ のとき、変化は何%ですか。],
  )
]
