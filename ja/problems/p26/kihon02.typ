#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題2.2 は、両端を断熱した棒を cos の級数で解き、段の形の初めの温度を扱う。ここは端のない輪で、「1周で同じ点に戻る」条件から波数を決める。初めの温度は cos² で、輪を切って断熱しても温度の変わり方が同じになる理由を、熱の流れで読む。

// 図1：(a) 輪。位置 x は、いちばん上のつなぎ目から時計回りに測る。(b) x = 0 で切ってのばした棒（両端は断熱）
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.25
  circle((0, 0), radius: R, stroke: (paint: c.blue, thickness: 5pt))
  line((0, R - 0.16), (0, R + 0.16), stroke: (paint: c.ink, thickness: 1pt))
  content((0, R + 0.22), anchor: "south", lab(size: 8pt)[$x = 0$（$x = L$ と同じ点）])
  content((0, -R - 0.18), anchor: "north", lab(size: 8pt)[$x = L \/ 2$])
  // x の向き（輪の内側の矢印。時計回り）
  arc((0, 0), start: 78deg, stop: 0deg, radius: 0.92, anchor: "origin", stroke: (paint: c.orange, thickness: 0.9pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  content((-0.05, 0.05), lab(size: 8pt, fill: c.orange)[$x$ の向き])
})
#let fig-k02b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 5.2
  line((0, 0), (W, 0), stroke: (paint: c.blue, thickness: 5pt))
  for (x0, x1) in ((-0.2, -0.02), (W + 0.02, W + 0.2)) {
    rect((x0, -0.32), (x1, 0.32), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.6pt))
  }
  content((-0.1, 0.4), anchor: "south", lab(size: 8pt, fill: c.sub)[断熱材])
  content((W + 0.1, 0.4), anchor: "south", lab(size: 8pt, fill: c.sub)[断熱材])
  content((0, -0.42), anchor: "north", lab(size: 8pt)[$x = 0$])
  content((W / 2, -0.42), anchor: "north", lab(size: 8pt)[$x = L \/ 2$])
  content((W, -0.42), anchor: "north", lab(size: 8pt)[$x = L$])
  line((W / 2, -0.16), (W / 2, 0.16), stroke: (paint: c.ink, thickness: 0.8pt))
})
#let fig-k02 = grid(columns: (auto, auto), column-gutter: 28pt, row-gutter: 7pt, align: center + horizon,
  fig-k02a, fig-k02b,
  lab(size: 8pt)[(a) 棒の両端をつないだ輪], lab(size: 8pt)[(b) $x = 0$ で切ってのばした棒],
)

#problem([2], level: "kihon", title: [棒を輪につなぐ], fuda: "26-2", time: [15分], types: ([説明],))[
  長さ $L$ の細い一様な棒を曲げ、両端をつないで輪にします（図1 (a)）。つなぎ目から輪にそって測った位置を $x$ とします。輪の太さは $L$ よりずっと小さく、表面はすべて断熱されているので、温度 $u(x, t)$ は、まっすぐな棒と同じ拡散方程式 $partial u \/ partial t = D partial^2 u \/ partial x^2$ を満たします（$D$ は熱拡散率）。輪を1周すると同じ点に戻るので、どの $x$ と $t$ でも $u(x + L, t) = u(x, t)$ です。

  #zu([1], fig-k02, [(a) 輪。位置 $x$ は、つなぎ目から輪にそって測る。(b) (3) で考える、$x = 0$ で切ってのばした棒。])

  両端を 0~℃ に保った、長さ $L$ のまっすぐな棒では、いちばん長い時定数は $tau_1 = L^2 \/ (pi^2 D)$ でした。これは使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$u = X(x) g(t)$ の形の解をすべて求めなさい。温度が波打つ解の時定数を、$tau_1$ を使って表しなさい。],
    [(2)　初めの温度が $u(x, 0) = U_0 cos^2 (pi x \/ L)$ のとき、$u(x, t)$ を求めなさい。温度の凹凸が消える時定数は $tau_1$ の何倍ですか。そうなる理由を、使える波の波長で説明しなさい。],
    [(3)　輪を $x = 0$ で切り、2つの切り口を断熱して、まっすぐにのばします（図1 (b)）。(2) と同じ初めの温度から始めると、温度の変わり方は輪のときとまったく同じです。このことを式で示し、切っても何も変わらない理由を、熱の流れで説明しなさい。],
  )
]
