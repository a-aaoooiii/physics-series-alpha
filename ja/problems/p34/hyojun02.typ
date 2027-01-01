#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の指数分布の待ち時間と到達テスト3(4) は、出来事を1つ数えたときから次までを待つ。ここは、間隔の並びとは無関係な時刻から待つ。当たる間隔の長さの分布を新しく作り、平均の待ち時間に分散がきくことを読む。

// 図1：バスの時刻の並びと、でたらめな時刻に来た人（間隔は、短いものと長いものが混ざる）
#let fig-line = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bus = (0.7, 1.7, 4.0, 4.8, 8.6, 9.7)
  line((0, 0), (10.6, 0), stroke: (paint: c.sub, thickness: 0.8pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((10.68, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
  line((4.8, 0), (8.6, 0), stroke: (paint: c.orange, thickness: 2.2pt))
  for x in bus {
    line((x, -0.16), (x, 0.16), stroke: (paint: c.blue, thickness: 1.6pt))
  }
  content((1.2, 0.32), anchor: "south", lab(size: 8pt, fill: c.blue)[バスが来た時刻])
  // 人が来た時刻
  arr((6.5, 1.0), (6.5, 0.08), color: c.red, w: 1.1pt)
  content((6.5, 1.06), anchor: "south", lab(size: 8.5pt, fill: c.red)[人が来た時刻])
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  line((6.5, -0.42), (8.6, -0.42), stroke: (paint: c.red, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((7.55, -0.5), anchor: "north", lab(size: 8.5pt, fill: c.red)[待つ時間])
  line((4.8, -1.12), (8.6, -1.12), stroke: (paint: c.orange, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content((6.7, -1.2), anchor: "north", lab(size: 8.5pt, fill: c.orange)[当たった間隔])
  for x in (4.8, 8.6) { line((x, -0.2), (x, -1.2), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted")) }
  line((6.5, -0.05), (6.5, -0.5), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
})

#problem([2], level: "hyojun", title: [いつ来ても、長い間隔に当たりやすい], fuda: "34-2, 34-3, 34-5", time: [35分], types: ([作図], [説明]))[
  ある停留所では、バスが来てから次のバスが来るまでの間隔 $T$ が、確率密度関数 $p(t)$（$t > 0$）にしたがって、1回ごとに独立にばらつきます。$T$ の期待値を $mu$、標準偏差を $sigma$ とします。

  バスの時刻を知らない人が、バスとは無関係な、でたらめな時刻に停留所へ来ます。その時刻をふくむ間隔を「当たった間隔」と呼び（図1）、その長さの確率密度関数を $f(t)$ とします。

  #zu([1], fig-line, [バスが来た時刻の並びと、でたらめな時刻に来た人。太い線が、当たった間隔。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　続けて $M$ 回（$M$ はとても大きい）の間隔をとり、長さが $t$ から $t + dif t$ までの間隔が、合わせてどれだけの時間をしめるかを考えて、$f(t) = t p(t) \/ mu$ を示しなさい。],
    [(2)　当たった間隔の長さの期待値と、次のバスを待つ時間の期待値を、$mu$ と $sigma$ で表しなさい。],
    [(3)　間隔の期待値がどれも10分の、3つの路線があります。待つ時間の期待値をそれぞれ求めなさい。アとイの間隔は飛び飛びの値ですが、(2) の結果はそのまま使えます。
      - ア：間隔がいつも10分
      - イ：間隔が、確率 $1 \/ 2$ ずつで5分か15分
      - ウ：間隔が、期待値10分の指数分布
      また、イで15分の間隔に当たる確率を求めなさい。],
    [(4)　ウの路線で、$p(t)$ と $f(t)$ のグラフを同じ図に描きなさい（$ee^(-1) approx 0.368$、$ee^(-2) approx 0.135$、$ee^(-3) approx 0.050$ とします）。

      ウでは、来た時刻から次のバスまでの時間と、前のバスから来た時刻までの時間は、互いに独立で、どちらも期待値10分の指数分布にしたがいます。このことから、2つの和の確率密度関数を計算し、$f(t)$ と一致することを確かめなさい。

      また、「バスの間隔は平均10分なのに、来た人が当たる間隔は平均20分」が食いちがいでないことを、何について平均したかに注目して説明しなさい。],
  )
]
