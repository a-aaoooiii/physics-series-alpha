#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題9.1 は、与えられた2つの標準偏差から和と差の標準偏差を出すだけ。ここは同じ2回の測定でも、のせ方の組み合わせを変えると、求めた2つの質量のばらつきと共分散が変わることを比べる。第9節 ステップ3 の平均（同じ量を N 回）を、違う量を一緒に測る場合へ広げる。

// 図1：3つの測り方。それぞれ左が1回目、右が2回目。
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (ox) に天びんを1台描く。L・R は皿にのせるおもりの並び
  let bal(ox, L, R, cap) = {
    line((ox - 0.6, 1.0), (ox + 0.6, 1.0), stroke: (paint: c.ink, thickness: 1.2pt))
    line((ox, 0), (ox, 1.0), stroke: (paint: c.ink, thickness: 1.2pt))
    line((ox - 0.3, 0), (ox + 0.3, 0), stroke: (paint: c.ink, thickness: 1.2pt))
    for (s, items) in ((-1, L), (1, R)) {
      let px = ox + s * 0.6
      line((px, 1.0), (px - 0.32, 0.42), stroke: (paint: c.sub, thickness: 0.5pt))
      line((px, 1.0), (px + 0.32, 0.42), stroke: (paint: c.sub, thickness: 0.5pt))
      line((px - 0.34, 0.42), (px + 0.34, 0.42), stroke: (paint: c.sub, thickness: 1.2pt))
      let n = items.len()
      for (i, it) in items.enumerate() {
        let x0 = px + (i - (n - 1) / 2) * 0.32
        let col = if it == "A" { c.blue } else { c.orange }
        let bg = if it == "A" { c.blue-l } else { c.orange-l }
        rect((x0 - 0.15, 0.45), (x0 + 0.15, 0.79), fill: bg, stroke: (paint: col, thickness: 0.7pt), radius: 1pt)
        content((x0, 0.62), text(size: 8pt, fill: col, weight: "bold", it))
      }
    }
    content((ox, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, cap))
  }
  let W = 4.75
  for (k, (name, a, b, ca, cb)) in (
    ([(ア)], (("A",), ()), (("B",), ()), [1回目], [2回目]),
    ([(イ)], (("A", "B"), ()), (("A",), ("B",)), [1回目：$s$], [2回目：$d$]),
    ([(ウ)], (("A",), ()), (("A", "B"), ()), [1回目：$u$], [2回目：$v$]),
  ).enumerate() {
    let ox = k * W
    bal(ox, a.at(0), a.at(1), ca)
    bal(ox + 2.15, b.at(0), b.at(1), cb)
    content((ox + 1.075, 1.32), anchor: "south", lab(size: 9pt, name))
    if k > 0 { line((ox - 1.3, -0.5), (ox - 1.3, 1.7), stroke: (paint: c.line, thickness: 0.6pt)) }
  }
})

#problem([9], level: "kihon", title: [2つ一緒にのせて、2つとも良く測る], fuda: "34-9", time: [15分], types: ([説明],))[
  左右に皿のある天びんで、2つのおもり A、B の質量を測ります。読みは、左の皿にのせた質量の合計から、右の皿にのせた質量の合計を引いた値に、毎回独立なばらつき（平均0、標準偏差 $sigma = 2.0$~mg）が加わったものです。ばらつきの大きさは、何をのせても変わりません。天びんの左右の腕に違いはないとします。

  測れるのは2回だけです。次の3つの測り方を比べます（図1。「左」「右」は、のせる皿です）。
  - (ア)　1回目は A だけを左、2回目は B だけを左。
  - (イ)　1回目は A と B を左（読み $s$）、2回目は A を左、B を右（読み $d$）。
  - (ウ)　1回目は A だけを左（読み $u$）、2回目は A と B を左（読み $v$）。

  #zu([1], fig-k09, [3つの測り方。どれも、左の図が1回目、右の図が2回目。])

  読みから求めた A、B の質量を $m_A$、$m_B$ とします。「ばらつき」は標準偏差を指します。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　(イ) で $s = 80.003$~g、$d = 20.001$~g でした。$m_A$ と $m_B$ を $s$、$d$ で表し、値を求めなさい。],
    [(2)　(イ) の $m_A$、$m_B$ のばらつきを求め、(ア) と比べなさい。$m_A$ と $m_B$ の共分散も求めなさい。],
    [(3)　(ウ) で、$m_A$ と $m_B$ を $u$、$v$ で表し、それぞれのばらつきと、$m_A$ と $m_B$ の相関係数を求めなさい。],
    [(4)　どの測り方も、測るのは2回です。(イ) がいちばん良い理由を、A と B をそれぞれ何回のせたかに注目して説明しなさい。],
  )
]
