#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第2節 ステップ6 は長さの停留を折れ線で見る（速さは関係しない）。到達テスト3 は速さが高さに比例する場合の第一積分を計算し、円が解だと確かめる。ここは速さの違う2つの領域から始め、折れ曲がる条件 sinψ/v が等しいことを層を重ねて広げ、第一積分の意味を作る。最速降下線は、式を解かずに形を読む。

// 図1：固い地面（y > 0、4.0 m/s）と砂地（y < 0、3.0 m/s）。A(0, 3) から (u, 0) を通って B(7, −4) へ
#let fig-shore = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.62
  let P(x, y) = (x * k, y * k)
  rect(P(-1, -4.6), P(8.6, 0), fill: c.orange-l, stroke: none)
  rect(P(-1, 0), P(8.6, 4.1), fill: c.gray-l, stroke: none)
  line(P(-1, 0), P(8.9, 0), stroke: (paint: c.sub, thickness: 0.8pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(9.0, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content(P(8.4, 3.65), anchor: "east", lab(size: 8pt, fill: c.sub)[固い地面　$v_1 = 4.0$~m/s])
  content(P(-0.8, -4.2), anchor: "west", lab(size: 8pt, fill: c.orange)[砂地　$v_2 = 3.0$~m/s])
  line(P(0, 3), P(7, -4), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  // 折れ線の道（u = 4.6 の一般の位置で描く）
  let u = 4.7
  line(P(0, 3), P(u, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  line(P(u, 0), P(7, -4), stroke: (paint: c.blue, thickness: 1.4pt))
  // 境目に垂直な線
  line(P(u, 2.6), P(u, -3.2), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dotted"))
  // 角 ψ1（上：垂直な線と、A の側の道）、ψ2（下）
  let a1 = calc.atan2(-u, 3)      // A の向き
  arc(P(u, 0), start: 90deg, stop: a1, radius: 0.62, anchor: "origin", stroke: (paint: c.red, thickness: 0.9pt))
  content(P(u - 0.75, 1.25), anchor: "center", lab(fill: c.red)[$psi_1$])
  let a2 = calc.atan2(7 - u, -4)
  arc(P(u, 0), start: -90deg, stop: a2, radius: 0.85, anchor: "origin", stroke: (paint: c.red, thickness: 0.9pt))
  content(P(u + 1.2, -1.0), anchor: "center", lab(fill: c.red)[$psi_2$])
  for (p, t, an, dx, dy) in (((0, 3), [A$(0, 3)$], "south", 0.3, 0.12), ((7, -4), [B$(7, -4)$], "west", 0.15, 0)) {
    circle(P(..p), radius: 0.07, fill: c.ink, stroke: none)
    content((p.at(0) * k + dx * k, p.at(1) * k + dy), anchor: an, lab(size: 8pt)[#t])
  }
  circle(P(u, 0), radius: 0.07, fill: c.blue, stroke: none)
  content((u * k + 0.1, 0.08), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$(u, 0)$])
})

#problem([2], level: "hyojun", title: [いちばん早い道は、境目で折れる], fuda: "12-2, 12-4", time: [30分], types: ([説明],))[
  広く平らな海岸を上から見て、$x y$ 座標をとります（図1。長さは m）。$y > 0$ は固い地面で、速さ $v_1 = 4.0$~m/s で走れます。$y < 0$ は砂地で、速さ $v_2 = 3.0$~m/s でしか走れません。A$(0, 3)$ から B$(7, -4)$ まで、できるだけ早く着きたいとします。1つの領域の中では速さが変わらないので、線分に沿って走ります。道が、境目（$x$ 軸）に垂直な線となす角を、固い地面で $psi_1$、砂地で $psi_2$ とします。

  #zu([1], fig-shore, [固い地面と砂地を通る、A から B への道（青）。境目を $(u, 0)$ で横切る。破線は A と B を結ぶ線分、点線は境目に垂直な線。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　境目を $(u, 0)$（$0 <= u <= 7$）で横切るときの、かかる時間 $T(u)$ を書きなさい。$T(u)$ が停留する条件が
    $ (sin psi_1) / v_1 = (sin psi_2) / v_2 $
    であることと、そこで時間が最も短いことを示しなさい。],
    [(2)　$u = 4$~m が (1) の条件を満たすことを確かめ、かかる時間を求めなさい。A と B を結ぶ線分に沿って走る時間と比べなさい（$sqrt(2) approx 1.414$）。],
    [(3)　次に、速さが $y$ とともに少しずつ変わり、$v(y)$ と書ける場合を考えます。(1) の結果を、境目に平行な薄い層をたくさん重ねた場合に使って、いちばん早い道に沿って $(sin psi) \/ v(y)$ が一定であることを説明しなさい（$psi$ は、道が層に垂直な線となす角）。また、かかる時間の汎関数 $J[y] = integral f dif x$、$f = sqrt(1 + y'^2) \/ v(y)$ の第一積分 $y' (partial f \/ partial y') - f$ が一定であることと、これが同じ内容であることを示しなさい。],
    [(4)　原点で静かにはなしたビーズが、なめらかな針金をすべり下ります。鉛直#strong[下向き]に $y$ をとると、深さ $y$ での速さは $v = sqrt(2 g y)$ です。いちばん早く着く針金の形について、(3) の一定の値を $C$（$C > 0$）と書き、微分方程式を解かずに、次の3つを求めなさい：出発点での針金の向き、この針金が行ける最も深いところの深さ $y_upright(m)$ とそこでの向き、深さ $y_upright(m) \/ 4$ での $psi$。],
  )
]
