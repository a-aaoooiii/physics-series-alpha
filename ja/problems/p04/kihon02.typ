#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題2.1(3)・到達テスト1(2) は、1つのベクトルを平行な部分と直交する部分に分けて終わる。ここは、分けた片方だけを逆向きにすると反射になることを使い、3回くり返すと全体が逆向きになることまで進む。

// 図1左：1枚の鏡に当たる光（鏡は水平、n は上向き。入る向き (1, −0.75)、出る向き (1, 0.75)）
// 図1右：互いに垂直な3枚の鏡のかどと、1回ずつ当たる光の道すじ。x は左手前、y は右手前、z は上（同じ割合で縮めて描く）
#let iso(x, y, z) = ((y - x) * 0.866, z - (x + y) * 0.5)
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左
  for i in range(0, 17) { line((-2.0 + 0.25 * i, 0), (-2.15 + 0.25 * i, -0.16), stroke: (paint: c.sub, thickness: 0.5pt)) }
  line((-2.1, 0), (2.1, 0), stroke: (paint: c.ink, thickness: 1.4pt))
  arr((-2.0, 1.5), (0, 0), color: c.orange, w: 1.3pt)
  arr((0, 0), (2.0, 1.5), color: c.red, w: 1.3pt)
  arr((0, 0), (0, 1.25), color: c.green, w: 1.5pt)
  content((-1.15, 1.0), anchor: "south-west", lab(fill: c.orange)[$bold(a)$])
  content((1.12, 1.0), anchor: "south-east", lab(fill: c.red)[$bold(b)$])
  content((0, 1.3), anchor: "south", lab(fill: c.green)[$hat(bold(n))$])
  content((0, -0.28), anchor: "north", lab[鏡])
  content((0, -1.77), anchor: "north", lab[1枚の鏡（真横から見た図）])
  // 右
  group({
    translate((7.4, 0.45))
    let L = 2.1
    let face(pts, f) = line(..pts.map(p => iso(..p)), close: true, fill: f, stroke: (paint: c.sub, thickness: 0.6pt))
    face(((0, 0, 0), (0, L, 0), (0, L, L), (0, 0, L)), c.blue-l)
    face(((0, 0, 0), (L, 0, 0), (L, 0, L), (0, 0, L)), c.gray-l)
    face(((0, 0, 0), (L, 0, 0), (L, L, 0), (0, L, 0)), c.green-l)
    let ax(p, l, an) = {
      line(iso(0, 0, 0), iso(..p), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
      content(iso(..p), anchor: an, lab(size: 8pt, fill: c.sub, l))
    }
    ax((2.5, 0, 0), [$x$], "north-east")
    ax((0, 2.5, 0), [$y$], "north-west")
    ax((0, 0, 2.5), [$z$], "south")
    // 光の道すじ。鏡で折り返す前の座標 X(s) = P − s d を、絶対値で折り返す
    let P = (0.84, 0.44, 2.04)
    let d = (0.33, 0.47, 1.19)
    let at(s) = iso(..range(3).map(i => calc.abs(P.at(i) - s * d.at(i))))
    let ss = range(3).map(i => P.at(i) / d.at(i)).sorted()
    let ks = (-0.75, ..ss, 4.1)
    for i in range(4) {
      let col = if i == 0 { c.orange } else if i == 3 { c.red } else { c.ink }
      if i == 0 or i == 3 { arr(at(ks.at(i)), at(ks.at(i + 1)), color: col, w: 1.2pt) } else { line(at(ks.at(i)), at(ks.at(i + 1)), stroke: (paint: col, thickness: 1pt, dash: "dashed")) }
    }
    for k in ss { circle(at(k), radius: 0.055, fill: c.ink, stroke: none) }
    content((0, -2.22), anchor: "north", lab[互いに垂直な3枚の鏡])
  })
})

#problem([2], level: "kihon", title: [3枚の鏡で、来たほうへもどる光], fuda: "4-2", time: [15分], types: ([説明],))[
  平らな鏡に光が当たると、光は速さを変えずに向きを変えます。そのとき、進む向きを表す単位ベクトルのうち、鏡に垂直な部分だけが逆向きになり、鏡に平行な部分は変わりません（使ってかまいません）。当たる前の光の進む向きを $bold(a)$、当たったあとの光の進む向きを $bold(b)$ とします（$|bold(a)| = 1$、図1の左）。

  #zu([1], fig-k02, [左：1枚の鏡に当たる光と、鏡に垂直な単位ベクトル $hat(bold(n))$。右：$x$ 軸、$y$ 軸、$z$ 軸のそれぞれに垂直な3枚の鏡のかどに入り（橙）、3枚に1回ずつ当たって出ていく（赤）光の例。黒い点が、鏡に当たるところ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　鏡に垂直な単位ベクトルを $hat(bold(n))$ とします。$bold(a)$ を、$hat(bold(n))$ に平行な部分と、$hat(bold(n))$ に直交する部分に分けて、$bold(b) = bold(a) - 2 (bold(a) dot hat(bold(n))) hat(bold(n))$ であることを示しなさい。また、$|bold(b)| = 1$ であることを、内積の計算で確かめなさい。],
    [(2)　$x$ 軸、$y$ 軸、$z$ 軸のそれぞれに垂直な3枚の鏡に、光が1回ずつ当たりました（図1の右）。出ていく光の向きが、当たる順番によらず $-bold(a)$ になることを示しなさい。自転車の後ろの反射板には、この3枚の組がたくさん並んでいます。反射板が、照らした人のほうへ光を送り返せる理由を説明しなさい。],
    [(3)　鏡が、$x$ 軸に垂直なものと $y$ 軸に垂直なものの2枚だけで、光が1回ずつ当たったとします。$bold(a) = 1 / 3 (2, 1, 2)$ の光が出ていく向きと、来たほうへもどる向き $-bold(a)$ とのなす角を $theta$ として、$cos theta$ を求めなさい。また、2枚だけでも光が来たほうへもどるのは、$bold(a)$ がどんなときですか。],
  )
]
