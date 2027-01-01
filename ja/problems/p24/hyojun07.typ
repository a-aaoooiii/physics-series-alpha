#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編のステップ1・2 と確認問題6.1〜6.3 は、すべてのすき間が同じ格子。ここは1本おきに位相をずらした格子で、2本ずつ組にして足し、もとの線のまん中に新しい線が現れて、0次の線まで消せることを求める。

// 図1：1本おきに膜をつけた格子（左から光が当たる）。すき間の間隔 d、膜は橙
#let fig-grating = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 0.62
  let n = 6
  let g = 0.13
  let y(j) = (j - (n - 1) / 2) * d
  let wall = (paint: c.ink, thickness: 2.2pt)
  let top = y(n - 1) + 0.42
  let yy = -top
  for j in range(n) {
    line((0, yy), (0, y(j) - g), stroke: wall)
    yy = y(j) + g
  }
  line((0, yy), (0, top), stroke: wall)
  for j in range(5) { arr((-1.6, -0.9 + 0.6 * j), (-0.35, -0.9 + 0.6 * j), color: c.red, w: 0.8pt, s: 0.4) }
  for j in range(n) {
    if calc.odd(j) {
      rect((0.06, y(j) - g - 0.07), (0.24, y(j) + g + 0.07), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt))
    }
    let th = 20deg
    arr((0.32, y(j) + 0.1), (0.32 + 1.55 * calc.cos(th), y(j) + 0.1 + 1.55 * calc.sin(th)), color: c.blue, w: 0.7pt, s: 0.35)
  }
  line((-0.32, y(0)), (-0.32, y(1)), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.4, (y(0) + y(1)) / 2 - 0.02), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8.5pt)[$d$]))
  line((0.32, y(0) + 0.1), (2.2, y(0) + 0.1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((1.5, y(0) + 0.3), lab(size: 8.5pt)[$theta$])
  arr((0.15, 2.3), (0.15, y(5) + g + 0.13), color: c.orange, w: 0.6pt, s: 0.3)
  content((0.15, 2.36), anchor: "south", lab(size: 8pt, fill: c.orange)[膜（位相を $chi$ だけ遅らせる）])
})

#problem([7], level: "hyojun", title: [1本おきに細工をした格子], fuda: "24-5, 24-6, 2-7", time: [35分], types: ([作図], [長い計算]))[
  細いすき間が、間隔 $d$ で $N = 2 M$ 本並んだ格子に、波長 $lambda$ の光を垂直に当てます。すき間に、1本おきに透明な薄い膜をかぶせ、膜を通る光の位相を $chi$ だけ遅らせます（図1）。膜は光を弱めないとします。遠くの角 $theta$ の向きでの、となりどうしのすき間の位相の差を $phi = 2 pi d sin theta \/ lambda$ とします。

  すき間に、端から $j = 0, 1, dots, 2 M - 1$ と番号をつけ、膜は奇数番につけます。1本のすき間の広がり方は、どのすき間でも同じです。そこで、番号 $j$ のすき間からの波を、膜がなければ $ee^(-ii j phi)$、あれば $ee^(ii chi) ee^(-ii j phi)$ とし、全部の和を $S$ と書きます。強度は $abs(S)^2$ に比例します。

  #zu([1], fig-grating, [1本おきに膜をつけた格子（一部。縮尺は正しくない）。光は左から当たる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　次の式を示しなさい。
    $ abs(S)^2 = 4 cos^2 ((phi - chi) / 2) dot (sin^2 M phi) / (sin^2 phi) $],
    [(2)　$M$ が大きいとき、鋭い明るい線が現れるのは $phi = pi q$（$q$ は整数）の向きです。その理由を述べ、線の強度 $abs(S)^2$ を、$q$ が偶数のときと奇数のときについて、$N$ と $chi$ で表しなさい。また、$chi = 0$、$pi \/ 2$、$pi$ の3つの場合について、$d sin theta \/ lambda$ を横軸にとって、線の位置と強さを図に描きなさい。],
    [(3)　$chi = pi$ にすると、まっすぐ進む $theta = 0$ の光まで消えます。その理由を言葉で説明しなさい。また、屈折率 1.5 の膜で、真空の中の波長 600 nm の光の位相を $pi$ だけ遅らせるには、膜の厚さがいくらあればよいですか（いちばん薄いもの）。],
    [(4)　膜をつけるかわりに、奇数番のすき間をふさぎます。(2) の2種類の線の強度は、それぞれどうなりますか。2種類の線の強度の和が、膜のときは $chi$ によらず同じで、ふさぐと半分になる理由を、エネルギーの面から説明しなさい。],
  )
]
