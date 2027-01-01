#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題10.2・10.4・到達テスト8(2)〜(4) は、m・ω0・γ を与えて、山の高さと2つの角振動数、その差が γ になることを出す。ここは、差が γ であることは与え、積が ω0² で、ω0 が真ん中より小さいことを示す。それを使って、測った山の高さと2つの角振動数から m・k・b をすべて読み戻し、押すのをやめたあとの止まり方まで予言する。

// 図1：仕事率の平均の山（ω0 = 9.0、γ = 1.9、最大 0.19 W）。曲線は式から描く
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.62, 14.5)
  let P = w => 0.19 / (1 + calc.pow((81 - w * w) / (1.9 * w), 2))
  let st = (paint: c.sub, thickness: 0.5pt)
  let o = 4                                   // 横軸は 4 rad/s から
  line((0, 0), (11.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 0.225 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((11.6 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega$（rad/s）])
  content((0, 0.225 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[仕事率の平均（W）])
  let pts = range(0, 221).map(i => 4 + 11 * i / 220).map(w => ((w - o) * sx, P(w) * sy))
  line(..pts, stroke: (paint: c.blue, thickness: 1.4pt))
  for (v, tt) in ((0.19, [0.19]), (0.095, [0.095])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tt))
  }
  line((0, 0.19 * sy), (5 * sx, 0.19 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line((0, 0.095 * sy), (6 * sx, 0.095 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  for (w, tt, an, dx) in ((8.1, [8.1], "north", -0.05), (10.0, [10.0], "north", 0.05)) {
    let x = (w - o) * sx
    line((x, 0), (x, P(w) * sy), stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
    circle((x, P(w) * sy), radius: 0.06, fill: c.red, stroke: none)
    content((x + dx, -0.12), anchor: an, lab(size: 8pt, fill: c.red, tt))
  }
  line((0, -0.06), (0, 0.06), stroke: st)
  content((0, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[4])
  content((10 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[14])
  line((10 * sx, -0.06), (10 * sx, 0.06), stroke: st)
})
#problem([9], level: "kihon", title: [共鳴の山から、装置の中身を読む], fuda: "3-10, 3-8", time: [15分], types: ([説明],))[
  箱の中に、ばねと抵抗力を受ける物体が入っていて、質量 $m$、ばね定数 $k$、抵抗力 $-b x'$ の $b$ がわかりません。箱を開けずに、外から力 $F_0 cos omega t$（$F_0 = 0.38$~N）で物体を押し続け、角振動数 $omega$ を変えながら、押す力がする仕事率（1秒あたりにする仕事）の平均を測りました（図1）。いちばん大きい値は 0.19 W で、その半分になる角振動数は、8.1 rad/s と 10.0 rad/s でした。

  #zu([1], fig-k09, [押す力がする仕事率の平均。赤い点が、最大の半分になるところ。])

  押す力がする仕事率の平均は、$gamma = b \/ m$、$omega_0 = sqrt(k \/ m)$ として
  $ chevron.l P chevron.r = P_"max" / (1 + ((omega_0^2 - omega^2) \/ (gamma omega))^2), quad P_"max" = F_0^2 / (2 m gamma) $
  です（使ってかまいません）。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$chevron.l P chevron.r$ が $P_"max"$ の半分になる角振動数を、小さいほうから $omega_-$、$omega_+$ とします。2つの差は $omega_+ - omega_- = gamma$ です（使ってかまいません）。2つの積が $omega_+ omega_- = omega_0^2$ であることと、$omega_0$ が、2つのちょうど真ん中より小さいことを示しなさい。],
    [(2)　$omega_0$、$gamma$、Q値 $Q = omega_0 \/ gamma$、$b$、$m$、$k$ を求めなさい。],
    [(3)　押すのをやめると、物体の振れ幅は、およそ何秒で $1 \/ upright(e)$ になりますか。押し続けて測った山の形だけから、押すのをやめたあとの止まり方がわかるのは、なぜですか。],
  )
]
