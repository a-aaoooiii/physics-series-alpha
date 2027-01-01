#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.2 は斜めに置いた平らな鏡、到達テスト4 は吸収する球形のちり。ここは鏡の球の受ける力を面積分で求め、黒い球と同じになる理由を、はね返る向きの平均で説明する。円すいの鏡では、頂角で力が変わることを読む。

// 図1：(a) 球：光は左から右（+z）。面の上の点（θ = 40°）での外向きの法線と、光の来る向きのあいだの角 θ。(b) 円すい：頂点が光の来る側、軸と側面の角 α = 30°
#let fig-setup = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.45
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a) 球
  line((-2.9, 0), (2.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  circle((0, 0), radius: R, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt))
  let th = 40deg
  let P = (-R * calc.cos(th), R * calc.sin(th))
  arr((-2.9, P.at(1)), (P.at(0) - 0.03, P.at(1)), color: c.red, w: 1.1pt)
  for y in (-0.9, -0.4) { arr((-2.9, y), (-R * calc.cos(calc.asin(y / R)) - 0.03, y), color: c.red, w: 0.8pt) }
  content((-2.9, -1.0), anchor: "north-west", lab(size: 8pt, fill: c.red)[強度 $I$ の光])
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.7pt))
  arr(P, (1.75 * P.at(0), 1.75 * P.at(1)), color: c.ink, w: 1.0pt)
  content((1.75 * P.at(0) + 0.02, 1.75 * P.at(1) + 0.05), anchor: "south", lab(size: 8pt)[外向きの法線])
  content((-0.42, 0.52), anchor: "south-west", lab(size: 8.5pt)[$a$])
  curve(t => (P.at(0) + 0.55 * calc.cos(t * 1deg), P.at(1) + 0.55 * calc.sin(t * 1deg)), 140, 180, n: 16, stroke: (paint: c.ink, thickness: 0.7pt))
  content((P.at(0) - 0.6, P.at(1) + 0.2), anchor: "east", lab(size: 8.5pt)[$theta$])
  curve(t => (0.42 * calc.cos(t * 1deg), 0.42 * calc.sin(t * 1deg)), 140, 180, n: 16, stroke: (paint: c.ink, thickness: 0.7pt))
  content((-0.5, 0.17), anchor: "east", lab(size: 8.5pt)[$theta$])
  content((-0.3, -1.75), anchor: "north", lab(size: 8.5pt)[(a)　半径 $a$ の球])
  // (b) 円すい（α = 30°、底面の半径 1.05）
  let ox = 5.2
  let a = 1.05
  let h = a / calc.tan(30deg)
  line((ox - 1.3, 0), (ox + h + 0.7, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + h + 0.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((ox, 0), (ox + h, a), (ox + h, -a), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt))
  line((ox, 0), (ox + h, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  curve(t => (ox + 0.62 * calc.cos(t * 1deg), 0.62 * calc.sin(t * 1deg)), 0, 30, n: 12, stroke: (paint: c.ink, thickness: 0.7pt))
  content((ox + 0.72, 0.18), anchor: "west", lab(size: 8.5pt)[$alpha$])
  line((ox + h + 0.18, 0), (ox + h + 0.18, a), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((ox + h + 0.26, a / 2), anchor: "west", lab(size: 8.5pt)[$a$])
  for y in (-0.7, 0.7) { arr((ox - 1.3, y), (ox + calc.abs(y) / calc.tan(30deg) - 0.03, y), color: c.red, w: 0.8pt) }
  content((ox + 0.6, -1.75), anchor: "north", lab(size: 8.5pt)[(b)　頂点を光に向けた円すい])
})

#problem([5], level: "hyojun", title: [鏡の玉と黒い玉、強く押されるのはどちらか], fuda: "23-4, 15-5", time: [35分], types: ([作図], [説明]))[
  真空の中を $+z$ の向きに進む、強度 $I$ の平行な光が、止まっている半径 $a$ の球に当たります（図1(a)）。$a$ は光の波長よりずっと大きいとします。球の後ろ側の半分には、光は当たりません。

  光は、進む向きに垂直な面積 1 m² あたり、1秒に $I \/ c$ の運動量を運びます。鏡の面に当たると、光の運動量は、面に垂直な成分だけが逆向きになります。そのため、面の外向きの法線と、光が来る向き（$-z$ の向き）とのあいだの角が $theta$ のとき、鏡の面は、面に垂直に $2 I cos^2 theta \/ c$ の圧力を受けます。

  #zu([1], fig-setup, [(a) 半径 $a$ の球。$theta$ は、面の外向きの法線と、光が来る向きとのあいだの角。(b) 底面の半径 $a$ の円すい。$alpha$ は、軸と側面のあいだの角。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　光をすべて吸収する黒い球が受ける力を求めなさい。力の大きさは、球の形の何で決まりますか。],
    [(2)　光をすべてはね返す鏡の球が受ける力を、球面の上の面積分で求め、(1) と比べなさい。],
    [(3)　$theta = 0 degree$、$30 degree$、$45 degree$、$60 degree$ の点に当たる光について、はね返る向きを図に描きなさい。また、球全体からはね返った光が1秒に運び去る運動量の、$z$ 成分の合計を計算し、(2) の結果を説明しなさい。],
    [(4)　底面の半径が $a$ で、軸と側面のあいだの角が $alpha$ の、鏡の円すいを、頂点を光に向けて置きます（図1(b)）。受ける力を求めなさい。それは、同じ半径 $a$ の黒い円板が光を垂直に受けるときの何倍ですか。$alpha = 30 degree$、$45 degree$、$90 degree$ の値を求め、$45 degree$ の結果になる理由を、はね返る向きで説明しなさい。],
  )
]
