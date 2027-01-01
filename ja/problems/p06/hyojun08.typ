#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題7.1(3) は、近点の面積速度と楕円の面積から1周の時間を出す。ここは半周ずつにかかる時間の差を、離心率の1次の近似で積分して求め、暦の日数と比べ、逆に暦から離心率を見積もる。

// 図1：地球の軌道（e = 0.3 に誇張）。太陽を通り長い軸に垂直な線で2つに分ける
#let fig-season = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, e) = (2.35, 0.3)
  let p = a * (1 - e * e)
  let r(t) = p / (1 + e * calc.cos(t))
  let at(t) = (r(t) * calc.cos(t), r(t) * calc.sin(t))
  line(..range(61).map(i => at(-90deg + 3deg * i)), close: true, fill: c.blue-l, stroke: none)
  line(..range(61).map(i => at(90deg + 3deg * i)), close: true, fill: c.orange-l, stroke: none)
  line((-a * (1 + e) - 0.3, 0), (a * (1 - e) + 0.3, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(at(90deg), at(-90deg), stroke: (paint: c.sub, thickness: 0.8pt))
  line(..range(121).map(i => at(3deg * i)), stroke: (paint: c.ink, thickness: 1.2pt))
  circle((0, 0), radius: 0.13, fill: c.orange, stroke: none)
  content((-0.17, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.orange)[太陽])
  for t in (0deg, 90deg, 180deg, 270deg) { circle(at(t), radius: 0.07, fill: c.ink, stroke: none) }
  content((a * (1 - e) + 0.35, 0), anchor: "west", lab(size: 8pt)[近点（1月はじめ）\ $phi = 0$])
  content((-a * (1 + e) - 0.35, 0), anchor: "east", lab(size: 8pt)[遠点（7月はじめ）])
  content((0.12, p + 0.08), anchor: "south-west", lab(size: 8pt)[春分（$phi = 90 degree$）])
  content((0.12, -p - 0.08), anchor: "north-west", lab(size: 8pt)[秋分（$phi = -90 degree$）])
  // 回る向き
  let q(t) = (1.0 * at(t).at(0) * 1.08, at(t).at(1) * 1.08)
  line(..range(9).map(i => q(35deg + 3deg * i)), stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
})

#problem([8], level: "hyojun", title: [カレンダーに見える楕円：春分から秋分まではなぜ長い？], display: [カレンダーに見える楕円：\ 春分から秋分まではなぜ長い？], fuda: "6-6, 6-7, 2-1", time: [30分], types: ([見積もり], [説明]))[
  地球の軌道は、離心率 $e = 0.017$ の、円に近い楕円です。地球は毎年1月はじめに近点を通ります。春分の日と秋分の日の地球の位置を結ぶ直線は、太陽を通り、軌道の長い軸とほぼ垂直です。そこで、近点の向きから測った角 $phi$ を使って、秋分の位置を $phi = -90 degree$、春分の位置を $phi = 90 degree$ とみなします（図1）。

  軌道の方程式は $r = p \/ (1 + e cos phi)$ です。公転の周期は $T = 365$~日とし、太陽は動かず、ほかの惑星の引力は無視します。$e$ は1よりずっと小さいので、$e$ の1次まで残す近似を使ってかまいません（$h$ が小さいとき $(1 + h)^n approx 1 + n h$）。

  #zu([1], fig-season, [地球の軌道と、太陽を通る春分・秋分の線。離心率を $0.3$ に誇張して描いた。青は近点側、橙は遠点側。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　地球が太陽のまわりを回る角速度は、近点では、遠点での約何倍ですか。],
    [(2)　地球が近点側（$phi = -90 degree$ から $90 degree$ まで）を通るのにかかる時間が
      $ T (1 / 2 - (2 e) / pi) $
      となることを、$e$ の1次までの近似で示しなさい。また、近点側と遠点側を通る日数を、それぞれ整数で見積もりなさい。],
    [(3)　暦を調べると、春分から秋分までは約186日、秋分から次の春分までは約179日です。(2) と比べ、春分から秋分までのほうが長い理由を、図1の青と橙の面積を使って説明しなさい。],
    [(4)　地球の軌道が楕円であることは知っていても、離心率の値は知らなかったとします。(3) の暦の日数だけから、離心率を見積もりなさい。また、本当の値とのずれの原因を1つ挙げなさい。],
  )
]
