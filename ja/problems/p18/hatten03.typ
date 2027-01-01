#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：到達テスト7 は、一様な棒の遠くのポテンシャルを4重極まで展開する（軸の上だけ近似なし）。第5節は、導体の形を先に決めて像を探す。ここは、線分の電荷のポテンシャルをどの点でも近似なしに求め、その等ポテンシャル面を導体に置きかえて、細長い導体の静電容量と、先の強い電場を厳密に出す。

// 図1：線分（−c ≤ z ≤ c）と点 P、両端 F1・F2 からの距離 r1・r2
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 1.5
  let P = (1.75, 1.35)
  line((0, -2.05), (0, 2.45), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.1, 2.45), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$z$])
  line((-0.25, 0), (2.7, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.78, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$s$])
  line((0, -k), P, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  line((0, k), P, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  line((0, -k), (0, k), stroke: (paint: c.red, thickness: 2.6pt))
  circle(P, radius: 0.06, fill: c.ink, stroke: none)
  content((P.at(0) + 0.1, P.at(1)), anchor: "west", lab(size: 8.5pt)[P])
  content((0.98, 1.52), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$r_2$])
  content((1.12, -0.2), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[$r_1$])
  for (z, t, f) in ((k, [$c$], [$upright(F)_2$]), (-k, [$-c$], [$upright(F)_1$])) {
    circle((0, z), radius: 0.06, fill: c.red, stroke: none)
    content((-0.14, z), anchor: "east", lab(size: 8.5pt)[#f（$z =$ #t）])
  }
  content((-0.14, 0.45), anchor: "east", lab(size: 8.5pt, fill: c.red)[電荷 $Q$])
  content((-0.1, -0.05), anchor: "north-east", lab(size: 8.5pt)[O])
})

#problem([3], level: "hatten", title: [線分の電荷から、細長い導体を解く], fuda: "18-1, 18-2, 18-5, 17-8", time: [80分], types: ([長い計算],))[
  $z$ 軸の上の線分 $-c <= z <= c$ に、電荷 $Q$（$Q > 0$）が一様に広がっています。線分の両端を $upright(F)_1$（$z = -c$）、$upright(F)_2$（$z = c$）とします。線分の外の点 P の位置を、$z$ 座標と、$z$ 軸からの距離 $s$ で表し、P から $upright(F)_1$、$upright(F)_2$ までの距離を、それぞれ $r_1$、$r_2$ とします（図1）。ポテンシャルの基準は無限遠です。次の公式は使ってかまいません。
  $ integral (dif w) / sqrt(s^2 + w^2) = ln (w + sqrt(s^2 + w^2)) + ("定数") $

  #zu([1], fig1, [線分に一様に広がった電荷 $Q$（赤）と、点 P。$z$ 軸を含む平面で描いた。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　P のポテンシャルは、2つの端からの距離の和 $ell = r_1 + r_2$ だけで決まります。このことを示し、ポテンシャル $phi$ を $Q$、$c$、$ell$ で表しなさい。],
    [(2)　長半径 $a$、短半径 $b$（$a > b$）の楕円を、長い軸のまわりに1回転させてできる形の、孤立した導体があります。(1) の結果を利用して、この導体の静電容量を $a$、$b$ で表し、そう求めてよい理由を説明しなさい。答えの式を短くするために、$c = sqrt(a^2 - b^2)$ を使ってかまいません。また、$b$ が $a$ に近づくときと、$a$ が $b$ よりずっと大きいときの静電容量を調べなさい。],
    [(3)　(2) の導体の全電荷が $Q$ のとき、表面のすぐ外の電場の大きさを、先（長い軸の端）と、横腹（まん中の、いちばん太いところ）で求めなさい。先の電場は、横腹の何倍ですか。

      $a = 1.0$~m、$b = 1.0$~cm の細長い金属の棒とみなせる導体で、先の電場が、空気の放電の目安 $3.0 times 10^6$~V/m になるときの、全電荷とポテンシャルを求めなさい（$1 \/ (4 pi epsilon_0) = 8.99 times 10^9 "N" dot "m"^2"/C"^2$、$ln 200 = 5.30$）。],
  )
]
