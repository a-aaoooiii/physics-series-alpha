#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節の本文は、銅の管を落ちる磁石が終端速度になることを言葉で述べるだけで、式はない。到達テスト5(1)(2) は、2つの輪の相互インダクタンスと、1つの輪の起電力。ここは、管を細い輪に分けて熱を足し合わせ、力を速さの関数として求め、終端速度の数値、無視した効果の大きさ、大きさを変えたときのふるまいまで進む。
// 目次案からの変更：磁石の質量を 8.0 g から 8.5 g にした。与える力（0.42 N）を使っても、もとの式から計算しても、終端速度 0.20 m/s・時間 5.0 s・目安の時間 0.020 s が同じになる。

// 図1：管を軸を含む平面で切った図。磁石は上向きの磁気モーメントをもち、下向きに落ちる。磁石から高さ z の、幅 dz の輪を橙で示す
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let b = 1.0
  let h = 0.16
  let top = 2.35
  let bot = -1.75
  let z = 1.3
  let dz = 0.2
  for sg in (-1, 1) {
    rect((sg * b, bot), (sg * (b + h), top), fill: c.gray-l, stroke: st)
    rect((sg * b, z), (sg * (b + h), z + dz), fill: c.orange, stroke: none)
  }
  // 輪（奥は細く、手前は太く）
  let el(t) = (b * calc.cos(t), z + dz / 2 + 0.2 * calc.sin(t))
  line(..range(31).map(i => el(calc.pi * i / 30)), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  line(..range(31).map(i => el(calc.pi + calc.pi * i / 30)), stroke: (paint: c.orange, thickness: 1pt))
  // 軸
  line((0, bot), (0, top + 0.1), stroke: (paint: c.line, thickness: 0.6pt, dash: "dash-dotted"))
  // 磁石
  rect((-0.2, -0.24), (0.2, 0.24), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  line((0, -0.18), (0, 0.6), stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
  content((0.1, 0.5), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$bold(m)$])
  line((0, -0.3), (0, -1.0), stroke: (paint: c.red, thickness: 1.1pt), mark: (end: "stealth", fill: c.red, scale: 0.6))
  content((0.1, -0.85), anchor: "west", lab(size: 8.5pt, fill: c.red)[$v$])
  // z と dz
  line((-0.2, 0), (-2.0, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((-b - h, z + dz / 2), (-2.0, z + dz / 2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((-1.8, 0), (-1.8, z + dz / 2), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-1.9, 0.7), anchor: "east", lab(size: 8.5pt)[$z$])
  content((b + h + 0.12, z + dz / 2), anchor: "west", lab(size: 8.5pt, fill: c.orange)[幅 $dif z$ の輪])
  // b と h
  line((0, -1.35), (b, -1.35), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((0.5, -1.42), anchor: "north", lab(size: 8.5pt)[$b$])
  line((b + h + 0.45, -0.9), (b + h, -0.9), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
  line((b - 0.35, -0.9), (b, -0.9), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((b + h + 0.5, -0.9), anchor: "west", lab(size: 8.5pt)[厚さ $h$])
  content((b + h + 0.12, 0.35), anchor: "west", lab(size: 8.5pt)[銅の管])
})

#problem([2], level: "hatten", title: [銅の管を落ちる磁石の速さ], fuda: "20-2, 20-4, 20-5, 19-10", time: [75分], types: ([長い計算], [見積もり]))[
  半径 $b$、厚さ $h$（$h$ は $b$ よりずっと小さい）、電気伝導度 $sigma$ の長い銅の管を、鉛直に立てます。この管の軸にそって、質量 $m_0$ の小さな磁石が、向きを変えずに落ちていきます（図1）。

  磁石は、上向きの磁気モーメント $bold(m)$（大きさ $m$）をもつ磁気双極子とみなします。双極子から $bold(r) = r hat(bold(r))$ だけ離れた点のベクトルポテンシャルが $bold(A) = (mu_0 \/ 4 pi) (bold(m) times hat(bold(r))) \/ r^2$ であることは、使ってかまいません。電流は準定常電流とし、管を流れる渦電流がつくる磁場と、空気の抵抗は無視します。

  #zu([1], fig1, [管を、軸を含む平面で切った図。磁石から高さ $z$（磁石より下では負）のところにある、幅 $dif z$ の管の輪を考える。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　磁石の速さが $v$ のとき、磁石から高さ $z$ のところにある幅 $dif z$ の輪を流れる電流の大きさを求めなさい。その向きは、磁石より上の輪と下の輪で、それぞれ上から見てどちら回りですか。],
    [(2)　速さ $v$ の磁石が、管から受ける力の大きさを、$v$ の関数として求めなさい。定積分 $integral_(-pi \/ 2)^(pi \/ 2) sin^2 theta cos^6 theta dif theta = 5 pi \/ 128$ は使ってかまいません。],
    [(3)　$m = 1.0$~A·m²、$m_0 = 8.5$~g、$b = 1.0$~cm、$h = 1.0$~mm、$sigma = 6.0 times 10^7$~S/m のとき、(2) の力は速さ 1.0~m/s で 0.42~N になります（使ってかまいません）。長さ 1.0~m の管の上の端で静かに放した磁石が、下の端まで落ちるのにかかる時間を見積もり、管がないときと比べなさい（$g = 9.8 space "m/s"^2$）。渦電流がつくる磁場を無視してよかったかどうかも、見積もって確かめなさい。また、同じ材料のまま、磁石のすべての長さと、管の $b$ と $h$ を2倍にすると、一定になったときの速さは何倍になりますか。],
  )
]
