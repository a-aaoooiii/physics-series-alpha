#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節 ステップ4 と確認問題4.2 は、終点を決めた2点のあいだで、サイクロイドと線分の時間を比べる。ここは終点を壁の上で自由にし、部分積分で残る端の項から「壁に垂直に着く」条件を出す。いろいろな R のサイクロイドを比べる別の道でも、同じ答えを確かめる。

// 図1：原点から、b だけ離れた鉛直な壁へ張ったいろいろな針金（どれも一般の形。最短の形は示さない）
#let fig-wall = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 4.2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.4, 0), (b + 0.95, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((b + 1.0, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, 0.3), (0, -3.9), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, -3.96), anchor: "north", lab(size: 8pt, fill: c.sub)[$y$（鉛直下向き）])
  // 壁
  rect((b, 0.35), (b + 0.28, -3.9), fill: c.gray-l, stroke: none)
  line((b, 0.35), (b, -3.9), stroke: (paint: c.ink, thickness: 1.2pt))
  content((b + 0.42, -1.0), anchor: "west", lab(size: 8pt)[壁])
  // 針金の候補
  line((0, 0), (b, -1.5), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  line((0, 0), (b, -3.5), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  curve(t => (b * t, -2.5 * calc.pow(t, 0.62)), 0, 1, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((0, 0), radius: 0.11, fill: c.red, stroke: none)
  content((-0.16, -0.14), anchor: "north-east", lab(size: 8pt, fill: c.red)[ビーズ])
  let q = 0.24
  content((b * q + 0.02, -2.5 * calc.pow(q, 0.62) - 0.16), anchor: "north-east", lab(fill: c.blue)[$y(x)$])
  // 幅 b
  line((0, 0.62), (b, 0.62), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((b / 2, 0.7), anchor: "south", lab[$b$])
})

#problem([3], level: "hyojun", title: [壁まで、いちばん早く着く坂], fuda: "12-2, 12-3, 12-4", time: [35分], types: ([長い計算],))[
  原点で静かにはなしたビーズを、水平に $b$ だけ離れた鉛直な壁まで、なめらかな針金に沿ってすべらせます（図1）。#strong[壁のどの高さに着いてもかまいません]。$x$ は水平、$y$ は鉛直下向きにとります。深さ $y$ での速さは $sqrt(2 g y)$ なので、壁に着くまでの時間は、針金の形 $y(x)$ の汎関数
  $ J[y] = integral_0^b f dif x, quad f = sqrt(1 + y'^2) / sqrt(2 g y) quad (y(0) = 0) $
  です。出発点では $f$ が限りなく大きくなりますが、積分は有限で、変分の計算はふつうどおりに進めてよいとします。

  #zu([1], fig-wall, [原点から壁まで張った、いろいろな針金。壁に着く高さは決まっていない。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　まっすぐな針金 $y = k x$（$k > 0$）で壁に着く時間を求めなさい。時間が最も短くなる $k$ と、そのときの時間を答えなさい。],
    [(2)　$J$ を最も小さくする形 $y(x)$ を、$eta(0) = 0$ を満たす $eta$ で $y + epsilon eta$ にずらします。壁の上の $eta(b)$ は0でなくてもかまいません。部分積分で $delta J$ を書き、どんな $eta$ でも $delta J = 0$ となるには、オイラー-ラグランジュ方程式のほかに、$x = b$ で $y' = 0$ が必要であることを示しなさい。この条件は、針金が壁にどう着くことを表していますか。],
    [(3)　オイラー-ラグランジュ方程式の解のうち、原点を通るものはサイクロイド
    $ x = R (theta - sin theta), quad y = R (1 - cos theta) $
    で、出発してから $theta$ の点に着くまでの時間は $sqrt(R \/ g) thin theta$ です（使ってよい）。(2) の条件から $R$ を $b$ で表し、サイクロイドが壁に着く時間を求めなさい。その時間は、(1) の最も短い時間の何倍ですか。また、$b = 2.0$~m、$g = 9.8 space "m/s"^2$ のときの2つの時間と、サイクロイドが壁に着く深さを求めなさい（$sqrt(pi) approx 1.77$、$sqrt(2.0 \/ 9.8) approx 0.452$）。],
    [(4)　(2) の条件を使わない、別の道で確かめます。$R > b \/ (2 pi)$ のサイクロイドは、$R$ の値ごとに、ある $theta$（$0 < theta < 2 pi$）で壁に着きます。壁に着く時間を $b$、$g$、$theta$ で表し、$theta = pi$ のときに最も短くなることを、微分して示しなさい。],
  )
]
