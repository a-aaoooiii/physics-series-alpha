#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「同じ電荷が2つあるときの電場」・確認問題1.2 は、成分を足したり、つり合いの位置を解いたりする。ここは成分を計算せず、72°回しても並びが変わらないことと、「取り去る＝逆符号の電荷を重ねる」という見方だけで、中心の電場を求める。

// 図1：正五角形の頂点の電荷 q（A が真上、B が右どなり）。中心 O、中心から頂点まで a
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.45
  let v(k) = (R * calc.cos(90deg - 72deg * k), R * calc.sin(90deg - 72deg * k))
  line(..range(5).map(v), close: true, stroke: (paint: c.line, thickness: 0.8pt))
  line((0, 0), v(3), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((-0.32, -0.62), anchor: "south-east", lab[$a$])
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  content((0.1, 0.02), anchor: "west", lab[O])
  // A を外へずらした位置（(3) の δ）
  let A = v(0)
  circle((A.at(0), A.at(1) + 0.55), radius: 0.13, fill: white, stroke: (paint: c.red, thickness: 0.7pt, dash: "dotted"))
  line((A.at(0) + 0.42, A.at(1)), (A.at(0) + 0.42, A.at(1) + 0.55), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((A.at(0) + 0.5, A.at(1) + 0.28), anchor: "west", lab(fill: c.sub)[$delta$])
  for k in range(5) {
    let p = v(k)
    circle(p, radius: 0.13, fill: white, stroke: (paint: c.red, thickness: 0.9pt))
    line((p.at(0) - 0.07, p.at(1)), (p.at(0) + 0.07, p.at(1)), stroke: (paint: c.red, thickness: 0.8pt))
    line((p.at(0), p.at(1) - 0.07), (p.at(0), p.at(1) + 0.07), stroke: (paint: c.red, thickness: 0.8pt))
  }
  content((A.at(0) - 0.2, A.at(1) + 0.05), anchor: "east", lab[A])
  content((v(1).at(0) + 0.2, v(1).at(1)), anchor: "west", lab[B])
})

#problem([2], level: "kihon", title: [正五角形から、1つだけ動かす], fuda: "17-1, 17-2", time: [15分], types: ([作図], [説明]))[
  正五角形の5つの頂点に、同じ電荷 $q$（$q > 0$）を1つずつ固定します。中心 O から頂点までの距離は $a$ です。頂点の1つを A、そのとなりを B と呼びます（図1）。

  #zu([1], fig-k02, [正五角形の頂点に固定した5つの電荷 $q$。点線の丸は、(3) で A の電荷をずらした先（ずらす距離 $delta$ は、実際より大きく描いてある）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　中心 O の電場が0であることを、成分を計算せずに示しなさい。5つの電荷を、O のまわりにそろって $72 degree$ 回すと何が変わり、何が変わらないかを考えなさい。],
    [(2)　A の電荷だけを取り去ります。O の電場の向きと大きさを求めなさい。],
    [(3)　A の電荷を取り去るかわりに、O から遠ざかる向きへ、小さな距離 $delta$ だけずらします（$delta$ は $a$ よりずっと小さい）。O の電場の向きと大きさを、$delta$ の1次の近似で求めなさい。],
    [(4)　A と B の電荷を、どちらも O から遠ざかる向きへ $delta$ だけずらすと、O の電場の大きさは (3) の何倍になりますか。5つの電荷をすべて $delta$ だけずらすと、どうなりますか。それぞれの場合について、電場のベクトルを O から描いて答え、5つのときに5倍にならない理由を説明しなさい。$cos 36 degree = 0.809$ を使いなさい。],
  )
]
