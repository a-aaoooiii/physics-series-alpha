#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：到達テスト8(1)(2) は動く点電荷の流束と円板、第2節の例題・確認問題2.1 は極板のあいだの磁場。ここは止まった2つの球に電荷がたまる、端のある導線で、ビオ-サバールの法則とアンペール-マクスウェルの法則の答えを突き合わせ、変位電流をどちらで数えるかを問う。

// 図1：端のある導線（−h から h）と、平面 z = 0 の円板、点 P（s = h の縮尺）
#let fig-wire = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.35
  let s = 1.9
  circle((0, 0), radius: (s, 0.42), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  line((0, -h), (0, -0.42), stroke: (paint: c.ink, thickness: 1.2pt))
  line((0, 0), (0, h), stroke: (paint: c.ink, thickness: 1.2pt))
  line((0, -0.42), (0, 0), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  circle((0, h), radius: 0.11, fill: c.orange, stroke: none)
  circle((0, -h), radius: 0.11, fill: c.blue, stroke: none)
  content((0.2, h + 0.05), anchor: "west", lab[$+Q$（$z = h$）])
  content((0.2, -h - 0.05), anchor: "west", lab[$-Q$（$z = -h$）])
  arr((-0.2, 0.55), (-0.2, 1.1), color: c.orange, w: 1.1pt)
  content((-0.3, 0.82), anchor: "east", lab(fill: c.orange)[$I$])
  line((0, 0), (s, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((s / 2 + 0.1, 0.06), anchor: "south", lab(size: 8pt)[$s$])
  circle((s, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((s + 0.12, 0), anchor: "west", lab[P])
  content((-s - 0.1, 0), anchor: "east", lab(size: 8pt, fill: c.blue)[平面 $z = 0$ の円板])
})

#problem([2], level: "hyojun", title: [端のある導線のまわりの磁場を、2つの道で], fuda: "21-1, 21-2, 19-4", time: [35分], types: ([説明],))[
  $z$ 軸の上の2点 $(0, 0, h)$ と $(0, 0, -h)$ に小さな金属球があり、まっすぐな細い導線で結ばれています（図1）。導線には、下から上へ一定の電流 $I$ が流れています。電流は球で行き止まりなので、上の球の電荷 $+Q$ と下の球の電荷 $-Q$ の大きさが、$dif Q \/ upright(d) t = I$ で増えていきます。磁場は時間によらず、誘導電場はありません。各時刻の電場は、その時刻の2つの球の電荷（点電荷とみなします）から、クーロンの法則で決まるとします。導線の表面の電荷は無視します。

  平面 $z = 0$ の上の、導線から距離 $s$ の点 P の磁場を、2つの道で求めます。

  #zu([1], fig-wire, [端のある導線。平面 $z = 0$ の上の、半径 $s$ の円板の縁に点 P がある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　導線の電流だけを使い、ビオ-サバールの法則で、P の磁場の向きと大きさを求めなさい。次の積分を使ってかまいません。
      $ integral_(-h)^h (dif z) / (s^2 + z^2)^(3 \/ 2) = (2 h) / (s^2 sqrt(s^2 + h^2)) $],
    [(2)　原点を中心とする、平面 $z = 0$ の上の半径 $s$ の円板を通る変位電流を求めなさい。次に、アンペール-マクスウェルの法則で P の磁場を求め、(1) と比べなさい。],
    [(3)　円板を通る電流 $I$ だけを数えて変位電流を忘れると、$s = h$ の点の磁場は、正しい値の何倍になりますか。また、正しい磁場は、$h$ が $s$ よりずっと大きいときと、$s$ が $h$ よりずっと大きいときに、それぞれどんな式に近づきますか。],
    [(4)　(1) では変位電流を数えなかったのに、(2) では数えなければなりませんでした。その理由を説明しなさい。次のことを使ってかまいません：電場が各時刻の電荷からクーロンの法則で決まるとき、変位電流の密度 $epsilon_0 partial bold(E) \/ partial t$ を、ビオ-サバールの法則の $bold(J)$ のところに入れて空間全体で積分すると、どの点でも0になる。],
  )
]
