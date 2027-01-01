#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第10節の例題・ステップ3・確認問題10.1 は、1つの信号のスペクトルを求める。ここは信号の形を決めずに、遅れて重なった2つの信号のスペクトルが、もとの何倍になるかを角振動数ごとに読み、合計（パーセバルの等式）では重なりの効果が消えることを説明する。

// 図1：手をたたく人から聞く人へ、まっすぐ届く道と、壁で反射して届く道
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = (0, 0)
  let B = (5.2, 0)
  let W = (2.6, 1.75)
  // 壁
  line((-0.5, W.at(1)), (5.7, W.at(1)), stroke: (paint: c.ink, thickness: 1.2pt))
  for i in range(0, 25) { line((-0.45 + 0.25 * i, W.at(1)), (-0.3 + 0.25 * i, W.at(1) + 0.15), stroke: (paint: c.sub, thickness: 0.4pt)) }
  content((5.8, W.at(1)), anchor: "west", lab(size: 8pt, fill: c.sub)[壁])
  arr((0.2, 0), (4.95, 0), color: c.blue, w: 1.2pt)
  line((0.15, 0.1), W, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  line(W, (5.0, 0.13), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.55))
  circle(A, radius: 0.13, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  circle(B, radius: 0.13, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  content((-0.22, 0), anchor: "east", lab[手をたたく人])
  content((5.42, 0), anchor: "west", lab[聞く人])
  content((2.6, -0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[まっすぐ届く音])
  content((2.6, 0.72), anchor: "center", lab(size: 8pt, fill: c.orange)[壁ではね返る音])
})

#problem([10], level: "kihon", title: [遅れて重なる音], fuda: "10-10", time: [15分], types: ([作図], [説明]))[
  手を1回たたいた音が、まっすぐ届く道と、壁ではね返って届く道の、2つの道で聞く人に届きます（図1）。まっすぐ届いた音の圧力の変化を $p(t)$ とします。はね返った音は、形が同じで、大きさが $r$ 倍（$0 < r < 1$）になり、時間 $T$ だけ遅れて届くとします。聞く人のところでの圧力の変化は、2つの和です。
  $ q(t) = p(t) + r thin p(t - T) $

  #zu([1], fig-k10, [手をたたいた音の、2つの届き方（真上から見た図）。])

  $p$ の時間のフーリエ変換を $tilde(p)(omega) = integral_(-infinity)^infinity p(t) upright(e)^(ii omega t) dif t$、スペクトルを $|tilde(p)(omega)|^2$ とします。$p$ が実数のとき $integral_(-infinity)^infinity p^2 dif t = integral_(-infinity)^infinity |tilde(p)(omega)|^2 dif omega \/ 2 pi$ であることは、使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$q$ のスペクトルが、$p$ のスペクトルの $1 + r^2 + 2 r cos omega T$ 倍になることを示しなさい。],
    [(2)　2つの道の長さの差は 1.7 m、音の速さは 340 m/s です。$T$ を求めなさい。また、0 Hz から 500 Hz までの範囲で、(1) の倍率がいちばん大きくなる振動数と、いちばん小さくなる振動数を、すべて求めなさい。$r = 1 \/ 2$ として、横軸を振動数 $omega \/ 2 pi$ にとった倍率のグラフを描きなさい。],
    [(3)　$p$ が $T$ より短い時間で終わる音のとき、$integral_(-infinity)^infinity q^2 dif t = (1 + r^2) integral_(-infinity)^infinity p^2 dif t$ となることを示しなさい。振動数ごとには強められたり弱められたりするのに、合計ではその違いが消えます。その理由を、(2) のグラフを使って説明しなさい。],
  )
]
