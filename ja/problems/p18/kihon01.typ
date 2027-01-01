#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題1.3・到達テスト1(2) は、1つの操作のあとの結果を1つずつ問う。ここは4つの操作と5つの量を1枚の表に並べ、変わるものと変わらないものの分かれ目を、1つの理由（中と外が別々の境界値の問題になる）で読む。

// 図1：空洞のある導体（外側も空洞も球ではない形）。左の大きな図がはじめの状態、右の4つが操作のあと。形は飾りで、寸法に意味はない
#let k01-plus(p, r: 0.1, col: c.red) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.9pt))
  line((p.at(0) - r * 0.55, p.at(1)), (p.at(0) + r * 0.55, p.at(1)), stroke: (paint: col, thickness: 0.9pt))
  line((p.at(0), p.at(1) - r * 0.55), (p.at(0), p.at(1) + r * 0.55), stroke: (paint: col, thickness: 0.9pt))
}
#let k01-body(o, s) = {
  import cetz.draw: *
  let P(x, y) = (o.at(0) + s * x, o.at(1) + s * y)
  hobby(P(-0.2, 1.0), P(1.15, 0.85), P(1.5, -0.1), P(0.75, -0.9), P(-0.6, -0.8), P(-1.45, -0.45), P(-1.3, 0.45), close: true,
    fill: luma(228), stroke: (paint: c.ink, thickness: 0.8pt))
  hobby(P(-0.75, 0.25), P(0.1, 0.5), P(0.7, 0.2), P(0.45, -0.4), P(-0.45, -0.38), close: true,
    fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
}
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // はじめの状態
  let s = 1.45
  k01-body((0, 0), s)
  k01-plus((0.3, 0.02), r: 0.13)
  content((0.48, 0.02), anchor: "west", lab[$q$])
  let tag(from, to, an, t) = {
    line(from, to, stroke: (paint: c.sub, thickness: 0.5pt))
    content(to, anchor: an, padding: 0.05, lab(size: 8pt, t))
  }
  tag((-1.05, 0.1), (-2.35, 0.75), "east", [壁])
  tag((-0.45, 0.05), (-2.35, 0.05), "east", [空洞の中])
  tag((-1.75, -0.82), (-2.35, -0.95), "east", [外側の表面])
  content((1.55, 0.05), lab(size: 8pt)[導体])
  content((-0.2, -1.85), lab[はじめの状態])
  // 4つの操作
  let k = 0.72
  let (x1, x2, y1, y2) = (4.6, 8.35, 0.95, -1.1)
  k01-body((x1, y1), k)
  k01-plus((x1 - 0.32, y1 - 0.05), r: 0.09)
  arr((x1 - 0.18, y1 - 0.05), (x1 + 0.3, y1 - 0.05), color: c.orange, w: 1pt, s: 0.4)
  content((x1, y1 - 0.98), lab(size: 8pt)[(ア) $q$ を動かす])
  k01-body((x2, y1), k)
  k01-plus((x2 + 0.1, y1 + 0.02), r: 0.09)
  k01-plus((x2 + 1.55, y1 + 0.3), r: 0.11)
  content((x2 + 1.72, y1 + 0.3), anchor: "west", lab(size: 8pt)[$Q$])
  content((x2, y1 - 0.98), lab(size: 8pt)[(イ) 外に $Q$ を置く])
  k01-body((x1, y2), k)
  k01-plus((x1 + 0.1, y2 + 0.02), r: 0.09)
  line((x1 + 1.07, y2 - 0.05), (x1 + 1.5, y2 - 0.05), (x1 + 1.5, y2 - 0.42), stroke: (paint: c.ink, thickness: 0.8pt))
  for (i, w) in ((0, 0.2), (1, 0.13), (2, 0.06)) {
    line((x1 + 1.5 - w, y2 - 0.42 - 0.08 * i), (x1 + 1.5 + w, y2 - 0.42 - 0.08 * i), stroke: (paint: c.ink, thickness: 0.8pt))
  }
  content((x1, y2 - 0.98), lab(size: 8pt)[(ウ) 大地につなぐ])
  k01-body((x2, y2), k)
  k01-plus((x2 + 0.1, y2 + 0.02), r: 0.09)
  arr((x2 + 1.75, y2 + 0.45), (x2 + 1.12, y2 + 0.17), color: c.orange, w: 1pt, s: 0.4)
  content((x2 + 1.78, y2 + 0.48), anchor: "west", lab(size: 8pt)[$Q_0$])
  content((x2, y2 - 0.98), lab(size: 8pt)[(エ) 電荷 $Q_0$ を与える])
})

#problem([1], level: "kihon", title: [変わるもの、変わらないもの], fuda: "18-1", time: [15分], types: ([説明],))[
  空洞が1つある導体を、ほかのものから離して、絶縁して置きます。導体の全電荷は0で、空洞の中には点電荷 $q$（$q > 0$）が、壁にふれないように置いてあります。導体の外に電荷はありません（図1の左）。導体の外側の形も、空洞の形も、球とは限りません。

  このはじめの状態から、次の操作のどれか1つだけを行い、静電平衡になるまで待ちます。
  #pad(left: 1em, grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.9em,
    [(ア)], [$q$ を、壁にふれないように、空洞の中の別の点へ動かす。],
    [(イ)], [導体の外の、導体に近い点に、点電荷 $Q$（$Q > 0$）を置く。],
    [(ウ)], [導体を大地につなぐ。],
    [(エ)], [導体に、電荷 $Q_0$（$Q_0 > 0$）を与える。],
  ))

  ポテンシャルの基準は無限遠にとり、大地のポテンシャルも0とします。

  #zu([1], fig-k01, [はじめの状態と、4つの操作。どの操作も、はじめの状態から始める。])

  次の5つの量に注目します。
  #pad(left: 1em, grid(columns: (auto, auto, auto), column-gutter: 1.6em, row-gutter: 0.9em,
    [A：空洞の壁の面電荷の分布], [B：空洞の中の電場], [],
    [C：外側の表面の面電荷の分布], [D：導体の外の電場], [E：導体のポテンシャル],
  ))
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　4つの操作のそれぞれで、A〜E が変わるか、変わらないかを、4行5列の表にしなさい。また、操作のあとの、壁の電荷の合計と、外側の表面の電荷の合計を、操作ごとに答えなさい。],
    [(2)　(1) の表が、A・B の組と C・D・E の組にきれいに分かれる理由を、導体の物質の中で電場が0であることと、境界の条件を決めると静電場の解がただ1つに決まることを使って、説明しなさい。],
  )
]
