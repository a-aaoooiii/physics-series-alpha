#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題8.2 はひもの長さ、到達テスト8 は見かけの重力を変える。どちらも、変えるのは外から決めるパラメータで、いつもハミルトニアンで書ける。ここは質量が変わり、(q, p) でハミルトニアンに書ける場合（雪）と書けない場合（砂）を、面積の変わり方までくらべる。

// 図1：(a) 雪が鉛直に積もるそり、(b) 底から砂がこぼれるそり
#let fig-sled = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sled(ox, load, col) = {
    line((ox - 0.1, 0), (ox + 5.0, 0), stroke: (paint: c.sub, thickness: 0.8pt))
    line((ox, 0), (ox, 1.15), stroke: (paint: c.sub, thickness: 1.6pt))
    // ばね
    let zz = ((ox, 0.42), (ox + 0.2, 0.42))
    for i in range(9) { zz.push((ox + 0.2 + (i + 0.5) * 0.17, if calc.rem(i, 2) == 0 { 0.56 } else { 0.28 })) }
    zz.push((ox + 1.73, 0.42))
    zz.push((ox + 1.95, 0.42))
    line(..zz, stroke: (paint: c.blue, thickness: 0.9pt))
    content((ox + 0.98, 0.66), anchor: "south", lab(size: 8pt, fill: c.blue)[$k$])
    // そり
    rect((ox + 1.95, 0.14), (ox + 3.75, 0.62), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
    line((ox + 1.8, 0.05), (ox + 3.9, 0.05), stroke: (paint: c.ink, thickness: 1.3pt))
  }
  sled(0, true, c.blue)
  // 雪
  line((1.95, 0.62), (2.3, 0.86), (2.85, 0.96), (3.4, 0.86), (3.75, 0.62), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.6pt))
  for (x, y) in ((2.1, 1.95), (2.6, 2.1), (3.1, 1.9), (3.6, 2.1), (2.35, 1.5), (2.88, 1.62), (3.4, 1.45)) {
    circle((x, y), radius: 0.045, fill: c.blue, stroke: none)
  }
  arr((4.15, 2.05), (4.15, 1.35), color: c.blue, w: 0.9pt)
  content((4.3, 1.75), anchor: "west", lab(size: 8pt, fill: c.blue)[雪])
  content((2.6, -0.25), anchor: "north", lab(size: 8.5pt)[(a) 雪が積もるそり])
  // 砂
  let ox = 6.5
  sled(ox, false, c.orange)
  line((ox + 1.95, 0.62), (ox + 2.4, 0.82), (ox + 2.85, 0.9), (ox + 3.3, 0.82), (ox + 3.75, 0.62), close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.6pt))
  for (x, y) in ((2.8, 0.09), (2.95, 0.09), (2.7, 0.03), (2.88, 0.03), (3.05, 0.03)) {
    circle((ox + x, y), radius: 0.035, fill: c.orange, stroke: none)
  }
  line((ox + 2.5, 0), (ox + 2.88, 0.1), (ox + 3.26, 0), close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.5pt))
  arr((ox + 2.88, 0.55), (ox + 2.88, 0.16), color: c.orange, w: 0.9pt)
  content((ox + 3.85, 0.85), anchor: "west", lab(size: 8pt, fill: c.orange)[砂])
  content((ox + 2.6, -0.25), anchor: "north", lab(size: 8.5pt)[(b) 砂がこぼれるそり])
})

#problem([8], level: "hyojun", title: [雪が積もるそり、砂がこぼれるそり], fuda: "14-6, 14-8, 5-1", time: [35分], types: ([説明],))[
  なめらかで水平な面の上のそりが、ばね定数 $k$ の軽いばねで壁につながれ、つり合いの位置のまわりを振動しています。つり合いの位置からのずれを $q$、のせたものを含むそりの質量を $m(t)$ とします。$m(t)$ は、1周期のあいだの変化がわずかになるほど、ゆっくり変わります。次の2つの場合を考えます（図1）。
  - 雪の場合：雪が鉛直に（水平の速度0で）降ってきて、そりに乗った瞬間に、そりと同じ速度になります。
  - 砂の場合：積んである砂が、そりの底の穴からこぼれます。砂は、そりに対して水平の速さ0で離れます。

  #zu([1], fig-sled, [ばねにつながれて振動するそり。(a) では質量が増え、(b) では減る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　雪の場合に、そりの水平な運動量 $p = m(t) dot(q)$ が $dot(p) = -k q$ に従うことを説明し、運動が $H = p^2 \/ (2 m(t)) + (1 \/ 2) k q^2$ の正準方程式に従うことを示しなさい。振幅を $a$ とするとき、質量が4倍になると、$a$ とエネルギー $(1 \/ 2) k a^2$ は、それぞれ何倍になりますか。],
    [(2)　砂の場合に、運動方程式が $m(t) dot.double(q) = -k q$ になることを説明しなさい。次に、$v = dot(q)$ とおき、$q$ と $v$ を座標と運動量の組とみて、$h = v^2 \/ 2 + (1 \/ 2) omega(t)^2 q^2$（$omega = sqrt(k \/ m)$）が $q$ と $v$ のハミルトニアンの役目をすることを確かめなさい。質量が $1 \/ 4$ になると、$a$ とエネルギーは、それぞれ何倍になりますか。],
    [(3)　砂の場合を、$q$ と $p = m(t) dot(q)$ の平面で見直します。短い時間 $epsilon$ の写像を $1 + epsilon A$ と書いたときの $"tr" A$ を求め、同じ軌道の上に並んだたくさんの状態が囲む面積が、$m$ に比例して変わることを示しなさい。これから、(2) の $a$ の変わり方を導き直しなさい。],
    [(4)　質量が増えても減っても、振れは小さくなりました。減ったエネルギーは、それぞれの場合に、どこへ行ったのですか。],
  )
]
