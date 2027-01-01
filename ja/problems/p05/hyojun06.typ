#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「円柱の体積」「球の体積」と確認問題7.2(2)（球殻の体積）は、1つの形の体積を求める。ここは半径 R と a の2つの文字が1つの長さ h にまとまって消える結果を出し、切り口の面積による説明と、1次の近似による納得まで進む。

// 図1：球に円柱の穴をあけた残りの、中心の軸を含む平面での断面（R = 5、a = 3 の縮尺。h = 8）
#let fig-napkin = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.0
  let a = 1.2
  let H = calc.sqrt(R * R - a * a)
  let b = calc.asin(H / R) // ふちの角
  // 輪の断面（左右）
  let right = range(0, 41).map(i => { let t = -b + 2 * b * i / 40; (R * calc.cos(t), R * calc.sin(t)) })
  line(..right, close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  line(..right.map(p => (-p.at(0), p.at(1))), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  // もとの球（取り去った部分）
  curve(t => (R * calc.cos(t), R * calc.sin(t)), b, 180deg - b, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  curve(t => (R * calc.cos(t), R * calc.sin(t)), 180deg + b, 360deg - b, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  // 軸
  line((0, -2.45), (0, 2.5), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.02, 2.55), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  // a と R
  line((0, -0.55), (a, -0.55), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((a / 2, -0.62), anchor: "north", lab[$a$])
  line((0, 0), (a, H), stroke: (paint: c.orange, thickness: 0.9pt))
  content((0.5, 0.98), anchor: "east", lab(fill: c.orange)[$R$])
  // h
  line((-a, H), (-3.0, H), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-a, -H), (-3.0, -H), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-2.75, -H), (-2.75, H), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-2.85, 0), anchor: "east", lab[$h$])
  content((2.15, 0.0), anchor: "west", lab(fill: c.blue)[残った輪の断面])
  content((1.1, 2.0), anchor: "west", lab(size: 8pt, fill: c.sub)[取り去った部分])
})

#problem([6], level: "hyojun", title: [穴をあけた球：残りの体積は、高さだけで決まる], fuda: "5-6, 5-7", time: [30分], types: ([説明],))[
  半径 $R$ の球に、中心を通る半径 $a$（$0 < a < R$）の円柱の形の穴を、反対側までまっすぐにあけます。穴の上下にあたる帽子の形の部分も、いっしょに取り去ります。残るのは輪の形で、その高さ（穴の壁の長さ）を $h$ とします。図1の橙の半径を斜辺とする直角三角形から、$h = 2 sqrt(R^2 - a^2)$ です。

  球の中心を原点とし、穴の軸を $z$ 軸とします。

  #zu([1], fig-napkin, [$z$ 軸を含む平面で切った断面。青が残った輪。破線は、もとの球のうち取り去った部分のふち。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　円筒座標の体積積分で、輪の体積を求めなさい。答えを $h$ だけで表し、$R$ にも $a$ にもよらないことを確かめなさい。],
    [(2)　輪を、高さ $z$（$-h \/ 2 < z < h \/ 2$）の水平な平面で切ったときの、切り口の面積を求めなさい。それが、直径 $h$ の球を中心から高さ $z$ のところで切ったときの切り口の面積と同じになることを示し、(1) の結果を、積分を計算せずに説明しなさい。],
    [(3)　$h = 6.0$~cm の輪の体積を求めなさい。また、この輪を、半径 5.0 cm の球から作るときと、地球の大きさの球（$R = 6.4 times 10^6$~m）から作るときについて、輪のいちばん厚いところの厚さ $R - a$ を、それぞれ求めなさい。地球の大きさの球では、$h \/ R$ がとても小さいことを使って近似すること。],
    [(4)　地球の大きさの球から作った輪は、小さな球から作った輪よりずっと長いのに、体積が同じなのはなぜですか。輪の1周の長さと厚さが $R$ とともにどう変わるかを使って説明しなさい。],
  )
]
