#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題6.2・到達テスト4(2) は、自然光を1回散乱した光の偏光を調べる。ここは、その直線偏光した光をもう1回散乱させ、2回目の散乱の向きの分布を描く。(3) では、その分布が「光は横波」の確かめになるわけを説明する。

// 図1：斜めから見た図（x 右、z 上、y 奥）。原点 O の電子の集まりに下から自然光、x の向きへ散乱された光が A の電子の集まりへ。
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pr(x, y, z) = (x + 0.42 * y, z + 0.34 * y)
  let st = (paint: c.sub, thickness: 0.5pt)
  // 軸
  line(pr(-1.0, 0, 0), pr(6.6, 0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.68, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line(pr(0, 0, 0), pr(0, 0, 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.82), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  line(pr(0, -1.6, 0), pr(0, 2.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(pr(0, 2.55, 0), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$y$])
  // 自然光
  arr((0, -1.75), (0, -0.3), color: c.orange, w: 1.5pt)
  content((-0.12, -1.35), anchor: "east", lab(size: 8pt, fill: c.orange)[自然光])
  // 散乱光
  arr((0.3, 0), (4.0, 0), color: c.blue, w: 1.3pt)
  content((2.2, -0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[O から散乱された光])
  // O, A
  for (x, nm) in ((0, [O]), (4.4, [A])) {
    circle((x, 0), radius: 0.2, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  }
  content((-0.2, 0.2), anchor: "south-east", lab(size: 8pt)[O])
  content((4.22, 0.2), anchor: "south-east", lab(size: 8pt)[A])
  // A での yz 面の円と、向き ψ
  let Rr = 1.45
  line(..range(0, 61).map(i => { let t = i * 6deg; pr(4.4, Rr * calc.sin(t), Rr * calc.cos(t)) }), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed"))
  line(pr(4.4, 0, 0.2), pr(4.4, 0, Rr + 0.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.4, Rr + 0.36), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$ の向き])
  let ps = 50deg
  arr(pr(4.4, 0.14, 0.12), pr(4.4, Rr * calc.sin(ps), Rr * calc.cos(ps)), color: c.green, w: 1.3pt)
  line(..range(0, 13).map(i => { let t = i / 12 * ps; pr(4.4, 0.7 * calc.sin(t), 0.7 * calc.cos(t)) }), stroke: (paint: c.ink, thickness: 0.6pt))
  content((4.6, 1.16), lab(size: 8pt)[$psi$])
  content((5.05, 1.5), anchor: "west", lab(size: 8pt, fill: c.green)[もう1回散乱された光])
})

#problem([6], level: "kihon", title: [2回の散乱で、光が消える向き], fuda: "28-6", time: [15分], types: ([作図], [説明]))[
  自由な電子の集まりが、原点 O と、$x$ 軸の上の点 A に置いてあります（図1）。$+z$ の向きに進む自然光が O に当たり、O から $+x$ の向きへ散乱された光だけが A に当たるようにします。A の電子は、その光をもう1回散乱します。1つの集まりの中で2回以上散乱される光は、少ないので考えません。

  #zu([1], fig-k06, [2回の散乱。緑の破線の円は、A を通って $x$ 軸に垂直な面の中にある。])

  自由な電子は、当たった光の電場の向きに加速されます。直線偏光の光に対する電子1個の微分断面積は $r_e^2 sin^2 Theta$ です（$r_e$ は古典電子半径、$Theta$ は、電場の向きと散乱の向きのあいだの角）。自然光は、進む向きに垂直な、たがいに垂直な2つの向きの直線偏光が、同じ強度で混ざったものとして扱います。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　O から $+x$ の向きへ散乱されて A に届く光は、どの向きに偏光していますか。また、O での $+x$ の向きへの散乱の微分断面積を、$r_e$ で表しなさい。],
    [(2)　A から、$x$ 軸に垂直な向き $hat(bold(n)) = (0, sin psi, cos psi)$ へ散乱される光の強さは、$z$ の向きから測った角 $psi$ でどう変わりますか。微分断面積を $r_e$ と $psi$ で表し、A からの距離で強さを表すグラフを、$y z$ 平面に描きなさい。最も強い向き、その半分になる向き、光が出ない向きを答えなさい。],
    [(3)　比べるために、自然光を $+x$ の向きに直接 A に当てます。(2) と同じ $hat(bold(n))$ の向きへの微分断面積が、$psi$ によらないことを示しなさい。次に、2回散乱の実験で (2) の「光が出ない向き」を見つけると、「光は横波で、電場は進む向きの成分をもたない」ことの確かめになる理由を説明しなさい。],
  )
]
