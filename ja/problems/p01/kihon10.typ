#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題10.4・到達テスト7 は、U(x) の式から、力・折り返し点・動ける範囲を計算する。ここは式のない U(x) の図だけから、動ける範囲と、速さ・力が大きいところを読み取り、F(x) のグラフの形を描き、山をはさんだ2つの谷を行き来できるかを言葉で説明する。

// U(x) の曲線：節点（x、U、傾き U'、2階微分 U''）を、区間ごとの5次式（5次のエルミート補間）でつなぐ。
// 傾きと曲がり方までつながるので、力 F = −dU/dx のグラフもなめらかになる。検算 check_p01_kihon.py と同じ節点
#let k10-knots = ((0.4, 7.4, -9.28, 5.65), (0.5, 6.5, -8.72, 5.74), (1, 3, -5, 8.55), (2, 1, 0, 4.37), (3, 3, 2.43, -2.89), (4, 4, 0, -1.71), (5, 3, -1.64, 0.05), (6, 2, 0, 2.03), (7, 3, 2.43, 4.72), (7.5, 5, 5.92, 8.65), (7.75, 6.75, 8.08, 8.5), (7.85, 7.6, 8.92, 8.47))
#let k10-eval(q, der) = {
  let out = none
  for i in range(k10-knots.len() - 1) {
    let (x0, y0, m0, a0) = k10-knots.at(i)
    let (x1, y1, m1, a1) = k10-knots.at(i + 1)
    if out == none and q >= x0 and q <= x1 {
      let h = x1 - x0
      let r = (q - x0) / h
      let (r2, r3, r4, r5) = (r * r, r * r * r, r * r * r * r, r * r * r * r * r)
      let H = if der == 0 {
        (1 - 10 * r3 + 15 * r4 - 6 * r5, r - 6 * r3 + 8 * r4 - 3 * r5, (r2 - 3 * r3 + 3 * r4 - r5) / 2, (r3 - 2 * r4 + r5) / 2, -4 * r3 + 7 * r4 - 3 * r5, 10 * r3 - 15 * r4 + 6 * r5)
      } else {
        (-30 * r2 + 60 * r3 - 30 * r4, 1 - 18 * r2 + 32 * r3 - 15 * r4, (2 * r - 9 * r2 + 12 * r3 - 5 * r4) / 2, (3 * r2 - 8 * r3 + 5 * r4) / 2, -12 * r2 + 28 * r3 - 15 * r4, 30 * r2 - 60 * r3 + 30 * r4)
      }
      let v = H.at(0) * y0 + H.at(1) * h * m0 + H.at(2) * h * h * a0 + H.at(3) * h * h * a1 + H.at(4) * h * m1 + H.at(5) * y1
      out = if der == 0 { v } else { v / h }
    }
  }
  out
}

// 図1：U(x) のグラフ（目盛りの線つき）
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.85, 0.5)
  let gst = (paint: c.line, thickness: 0.4pt)
  for k in range(1, 17) { line((k * 0.5 * sx, 0), (k * 0.5 * sx, 7 * sy), stroke: gst) }
  for k in range(1, 8) { line((0, k * sy), (8 * sx, k * sy), stroke: gst) }
  xy-axes(x0: 0, x1: 8, y0: 0, y1: 7, sx: sx, sy: sy, xt: range(1, 9), yt: range(1, 8), xl: [$x$（m）], yl: [$U$（J）])
  content((-0.14, -0.14), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$0$])
  let pts = range(0, 741).map(i => 0.4 + 7.4 * i / 740).filter(q => k10-eval(q, 0) != none and k10-eval(q, 0) <= 7.0).map(q => (q * sx, k10-eval(q, 0) * sy))
  line(..pts, stroke: (paint: c.blue, thickness: 1.4pt))
})

#problem([10], level: "kihon", title: [エネルギー図だけで運動を語る], fuda: "1-10", time: [15分], types: ([作図], [説明]))[
  質量 1 kg の物体が、直線（$x$ 軸）の上を動き、位置で決まる力だけを受けます。その力のポテンシャルエネルギー $U(x)$ のグラフが、図1です。$U(x)$ の式はわかりません。グラフの目盛りの線は、横が 0.5 m ごと、縦が 1 J ごとです。

  #zu([1], fig-k10, [物体のポテンシャルエネルギー $U(x)$。谷が2つ（$x = 2$~m と $x = 6$~m）、そのあいだに山が1つ（$x = 4$~m）ある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　力学的エネルギーが $E = 3$~J で、物体がはじめ $x = 2$~m の近くにいるとき、物体が動ける範囲（折り返し点）を、図から読み取りなさい。また、物体がいちばん速くなる位置と、そのときの速さを求めなさい。],
    [(2)　力 $F(x) = -upright(d) U \/ upright(d) x$ のグラフのおおよその形を、$0.5 <= x <= 7.5$ の範囲で描きなさい（$F = 0$ になる位置、$F$ の符号、大きさが大きいところがわかるように）。また、(1) の運動のあいだで、力の大きさがいちばん大きいのはどこで、力の向きはどちらですか。],
    [(3)　(1) と同じ $E = 3$~J の別の物体が、$x = 6$~m の近くにいます。この物体は、$U$ がもっと低い $x = 2$~m の谷へ行けますか。理由も答えなさい。また、$E = 5$~J の物体が $x = 2$~m から正の向きに動き出すと、どこで折り返しますか。$x = 4$~m を通るときの速さも求めなさい。],
  )
]
