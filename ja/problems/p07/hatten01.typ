#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節の確認問題4.3 は、周期が最も短くなる支点を1つ求める。第1節の例題「端を軸にして倒れる棒」と確認問題1.3 は、軸で留めた棒の回転と、つり合いの力だけ。ここは、たたいた直後・小さな振れ・支えを外した直後の3つを解き、同じ条件が現れる理由をつなぐ。

// 図1：3つの実験。左 (1) 氷の上で P をたたく（上から）、中 (2) O または P で支えて揺らす（横から）、右 (3) 2つの台（横から）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let q = 0.8
  let p = 1.25
  let rod = (paint: c.ink, thickness: 3pt, cap: "round")
  let thin = (paint: c.sub, thickness: 0.5pt)
  let dot(pt, col) = circle(pt, radius: 0.075, fill: col, stroke: 0.6pt + white)
  // (1)
  line((-1.25, 0), (1.6, 0), stroke: rod)
  dot((-q, 0), c.blue)
  dot((0, 0), c.ink)
  dot((p, 0), c.orange)
  content((-q, 0.14), anchor: "south", lab(size: 8.5pt, fill: c.blue)[O])
  content((0, 0.14), anchor: "south", lab(size: 8.5pt)[G])
  content((p, 0.14), anchor: "south", lab(size: 8.5pt, fill: c.orange)[P])
  arr((p, -1.15), (p, -0.12), color: c.orange, w: 1.4pt)
  content((p - 0.1, -0.98), anchor: "east", lab(size: 8pt, fill: c.orange)[たたく])
  line((-q, -0.3), (0, -0.3), stroke: thin, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  line((0, -0.3), (p - 0.08, -0.3), stroke: thin, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-q / 2, -0.38), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$q$])
  content((p / 2 - 0.2, -0.38), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$p$])
  content((0.15, -1.75), lab(size: 8pt)[(1) 氷の上（上から見た図）])
  // (2)
  let pend(ox, first, firstcol, second, secondcol, l1, l2, e1, e2) = {
    let th = 16deg
    let at(s) = (ox + s * calc.sin(th), 0.95 - s * calc.cos(th))
    line((ox, 0.95), (ox, -1.25), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line(at(-e1), at(l1 + l2 + e2), stroke: rod)
    dot(at(0), firstcol)
    dot(at(l1), c.ink)
    dot(at(l1 + l2), secondcol)
    content((ox - 0.16, 0.95), anchor: "east", lab(size: 8.5pt, fill: firstcol, first))
    content((at(l1).at(0) + 0.14, at(l1).at(1)), anchor: "west", lab(size: 8.5pt)[G])
    content((at(l1 + l2).at(0) + 0.14, at(l1 + l2).at(1)), anchor: "west", lab(size: 8.5pt, fill: secondcol, second))
  }
  pend(3.35, [O], c.blue, [P], c.orange, q * 0.85, p * 0.85, 0.35, 0.28)
  pend(5.15, [P], c.orange, [O], c.blue, p * 0.85, q * 0.85, 0.28, 0.35)
  content((4.4, -1.75), lab(size: 8pt)[(2) 小さく揺らす])
  // (3)
  let ox = 8.35
  line((ox - 1.25, 0), (ox + 1.6, 0), stroke: rod)
  for (s, col, name) in ((-q, c.blue, [O]), (p, c.orange, [P])) {
    line((ox + s, -0.09), (ox + s - 0.24, -0.62), (ox + s + 0.24, -0.62), close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.7pt))
    dot((ox + s, 0), col)
    content((ox + s, 0.14), anchor: "south", lab(size: 8.5pt, fill: col, name))
  }
  dot((ox, 0), c.ink)
  content((ox, 0.14), anchor: "south", lab(size: 8.5pt)[G])
  line((ox - 1.4, -0.62), (ox + 1.75, -0.62), stroke: (paint: c.ink, thickness: 0.8pt))
  arr((ox - q - 0.32, -0.42), (ox - q - 1.0, -0.42), color: c.red, w: 1.1pt)
  content((ox - q + 0.05, -0.76), anchor: "north", lab(size: 8pt, fill: c.red)[急に取り去る])
  content((ox + 0.15, -1.75), lab(size: 8pt)[(3) 2つの台で支える（横から）])
})

#problem([1], level: "hatten", title: [3つの実験に、同じ点が現れる], fuda: "7-1, 7-2, 7-4, 5-1", time: [75分], types: ([説明],))[
  質量 $M$ の、細くてまっすぐな棒があります。棒の重さにはむらがあり、重心 G が棒のまん中にあるとは限りません。G を通り、棒に垂直な軸のまわりの慣性モーメントを $M k^2$ とします（$k$ は長さの単位をもつ正の定数）。棒は細いので、この値は、棒に垂直な軸なら、どの向きの軸でも同じです。

  棒の上で、G をはさんで反対側に点 O と点 P をとり、O と G の距離を $q$、G と P の距離を $p$ とします（$p > 0$、$q > 0$）。この棒で、図1の3つの実験をします。重力の加速度の大きさを $g$ とし、空気の抵抗は無視します。

  #zu([1], fig1, [3つの実験。(1) は氷の上に置いた棒を上から見た図、(2) と (3) は鉛直な面の中の棒を横から見た図。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　棒を、なめらかで水平な氷の上に静かに置き、P を、棒に垂直に、水平な向きに、短い時間だけたたきます。たたいた直後に O の速度が0になるのは、$p$、$q$、$k$ のあいだにどんな関係があるときですか。たたいているあいだの棒の動きは無視します。],
    [(2)　棒を、水平な軸で支えて、鉛直な面の中で小さく揺らします。O で支えたときの周期と、P で支えたときの周期が等しくなるのは、どんなときですか。また、O と P の距離が 0.993 m の棒で実験すると、どちらで支えても周期は 2.00 s でした。G は O と P のちょうどまん中にはないことだけがわかっています。$g$ の値を求め、G の位置も $k$ も測らずに $g$ が決まる理由を説明しなさい（$pi^2 = 9.87$ とします）。],
    [(3)　O と P を2つの台にのせて、棒を水平に支えます。台は棒を下から押すだけで、棒は台に留められていません。O の台を急に取り去ります。取り去った直後に P の台が棒を押す力の大きさを求め、それが取り去る前と同じになる条件を求めなさい。さらに、その条件を (1) の条件と比べ、気づいたことの理由を、(1) の結果を使って説明しなさい。],
  )
]
