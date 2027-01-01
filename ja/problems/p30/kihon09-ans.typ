#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：E′ と E。真後ろ（青）と 90°（橙）。横 1 MeV = 1.55 cm、縦 100 keV = 0.8 cm。
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.55
  let sy = 0.8
  let mc = 0.511
  let st = (paint: c.sub, thickness: 0.5pt)
  xy-axes(x0: 0, x1: 5.2, y0: 0, y1: 5.5, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5), yt: (), xl: [$E$（MeV）], yl: [$E'$（keV）])
  for k in (1, 2, 3, 4, 5) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#(k * 100)])
  }
  let f(k) = E => if E < 1e-6 { 0 } else { 10 / (1 / E + k / mc) }
  line((0, 5.11 * sy), (5.2 * sx, 5.11 * sy), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  line((0, 2.555 * sy), (5.2 * sx, 2.555 * sy), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  content((5.2 * sx + 0.08, 5.11 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[上限 511])
  content((5.2 * sx + 0.08, 2.555 * sy + 0.06), anchor: "west", lab(size: 8pt, fill: c.blue)[上限 256])
  fplot(f(1), 0, 5.15, sx: sx, sy: sy, n: 200, stroke: (paint: c.orange, thickness: 1.5pt))
  fplot(f(2), 0, 5.15, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.6pt))
  for q in (0.5, 1, 2, 10) {
    circle((q * mc * sx, f(1)(q * mc) * sy), radius: 0.06, fill: c.orange, stroke: none)
    circle((q * mc * sx, f(2)(q * mc) * sy), radius: 0.06, fill: c.blue, stroke: none)
  }
  for E in (1.17, 1.33, 2.61) {
    line((E * sx, 0), (E * sx, f(2)(E) * sy), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
    circle((E * sx, f(2)(E) * sy), radius: 0.07, fill: white, stroke: (paint: c.blue, thickness: 1pt))
  }
  content((3.3 * sx, 4.2 * sy), anchor: "north", lab(size: 8pt, fill: c.orange)[$theta = 90 degree$])
  content((3.7 * sx, 2.2 * sy), anchor: "north", lab(size: 8pt, fill: c.blue)[真後ろ（$theta = 180 degree$）])
})

#solution([9], level: "kihon", title: [真後ろに返る光の上限], aim: [散乱後のエネルギーを、当てたエネルギーの関数としてグラフにし、当てたエネルギーによらない上限があることを、波長の伸びから説明すること。], fuda: "30-6", back: [第6節のコンプトン散乱と、光子のエネルギーと波長])[
  #plan[式の右辺は、当てた光子で決まる $1 \/ E$ と、角で決まる $(1 - cos theta) \/ (m c^2)$ の和です。$E$ を大きくすると1つ目が0に近づき、2つ目だけが残ります。(2) から (4) まで、この「2つの項のどちらが大きいか」に注目します。]
  #solve[
    #strong[(1)]　$1 \/ E$ は正なので
    $ 1 / E' > (1 - cos theta) / (m c^2) quad "より" quad E' < (m c^2) / (1 - cos theta) $
    です（$theta != 0$ で、両辺とも正なので、逆数をとると不等号の向きが変わります）。真後ろでは $1 - cos 180 degree = 2$ なので $511 \/ 2 approx 256$~keV、$90 degree$ では $1 - cos 90 degree = 1$ なので 511 keV です。
    #kotae[$1 \/ E > 0$ から $E' < m c^2 \/ (1 - cos theta)$。真後ろで 256 keV、$90 degree$ で 511 keV。]

    #strong[(2)]　$E = n m c^2$ とおくと、式は $m c^2 \/ E' = 1 \/ n + (1 - cos theta)$ です。よって
    $ "真後ろでは" quad E' / (m c^2) = n / (1 + 2 n), quad quad 90 degree "では" quad E' / (m c^2) = n / (1 + n) $
    です。$n = 1 / 2$、1、2、10 を入れて、511 keV をかけると、次の表になります。
    #align(center, table(
      columns: 5, stroke: none, inset: (x: 9pt, y: 7.5pt), align: center + horizon,
      table.hline(stroke: 0.6pt + c.line),
      [$E$], [$1 \/ 2 times m c^2$\ 256 keV], [$m c^2$\ 511 keV], [$2 m c^2$\ 1.02 MeV], [$10 m c^2$\ 5.11 MeV],
      table.hline(stroke: 0.6pt + c.line),
      [真後ろ], [$1 / 4$、128 keV], [$1 / 3$、170 keV], [$2 / 5$、204 keV], [$10 / 21$、243 keV],
      [$90 degree$], [$1 / 3$、170 keV], [$1 / 2$、256 keV], [$2 / 3$、341 keV], [$10 / 11$、465 keV],
      table.hline(stroke: 0.6pt + c.line),
    ))
    グラフは図1です。どちらの曲線も、はじめは傾き1の直線にそって上がり、やがて、それぞれの上限に下から近づいて、平らになります。
    #zu([1], fig-k09, [散乱後のエネルギー。点は (2) の4つの $E$、白い丸は (4) の3種類のガンマ線。])
    #kotae[真後ろ：$1 / 4$、$1 / 3$、$2 / 5$、$10 / 21$ 倍（128、170、204、243 keV）。\ $90 degree$：$1 / 3$、$1 / 2$、$2 / 3$、$10 / 11$ 倍（170、256、341、465 keV）。グラフは図1。]

    #strong[(3)]　はじめの式の両辺に $h c$ をかけると、$h c \/ E = lambda$、$h c \/ E' = lambda'$ なので
    $ lambda' = lambda + (h c) / (m c^2) (1 - cos theta) $
    です。波長の伸びは角だけで決まり、当てた光の波長によりません。真後ろでは、伸びは $2 times 2.43 = 4.86$~pm です。$lambda > 0$ なので、$lambda'$ は 4.86 pm より長くなります。当てる光の波長をどれだけ短くしても、伸びの分は必ず残るのです。(1) のエネルギーの上限は、この「いちばん短い波長」をエネルギーに直したものです。
    #kotae[$lambda' = lambda + (h c \/ m c^2)(1 - cos theta)$。真後ろに返る光の波長は 4.86 pm より長い。]

    #strong[(4)]　(2) の真後ろの式を $E' = E \/ (1 + 2 E \/ (m c^2))$ と書いて、数を入れます。
    $ 1170 / (1 + 4.58) approx 210, quad 1330 / (1 + 5.21) approx 214, quad 2610 / (1 + 10.2) approx 233 $
    （単位は keV）です。図1の白い丸のように、3種類とも、真後ろの曲線がもう平らになりかけたところにあります。ここでは、横軸の $E$ が大きく違っても、縦軸の $E'$ は上限 256 keV の少し下に集まります。

    波長で言えば、当てた光の波長は 1.06 pm から 0.48 pm までで、どれも伸びの 4.86 pm よりずっと短くなっています。返ってくる光の波長は、ほとんどが伸びの分で決まるので、もとの違いが目立たなくなります。
    #kotae[およそ 210、214、233 keV。\ $E$ が大きいところでは、真後ろの曲線が上限の近くで平らになるから。]
  ]
  #verify(
    limit: [$E$ が $m c^2$ よりずっと小さいと、$1 \/ E$ の項だけが残って $E' approx E$ です。目に見える光（約 2.5 eV）では、真後ろに返っても、エネルギーの減り方は、割合にして $10^(-5)$ ほどです。],
    number: [$E = m c^2$ で真後ろに返るとき、電子が受け取る運動エネルギーは $2 / 3 m c^2$ で、電子の全エネルギーは $5 / 3 m c^2$ です。電子の運動量は、光子の向きが逆になるので $(1 + 1 / 3) m c = 4 / 3 m c$ です。$(5 / 3)^2 = (4 / 3)^2 + 1$ で、エネルギー運動量関係を満たします。],
  )
  #pitfall[
    #slip([「真後ろに返る光はいつも 256 keV」とする], [256 keV は、$E$ を限りなく大きくしたときに近づく上限です。散乱でエネルギーが増えることもないので、$E'$ は $E$ より小さくなります。], [$E = 256$~keV を当てたときは 128 keV です。図1の曲線は、いつも上限の線より下にあります。])
    #slip([波長の伸びが決まっているから、エネルギーの減り方も決まっているとする], [エネルギーは波長に反比例します。同じ 4.86 pm の伸びでも、もとの波長が短いほど、エネルギーは大きく減ります。], [真後ろで減る分は、$E = 511$~keV では 341 keV、5.11 MeV では 4.87 MeV です。])
  ]
  #further[角が小さいほど上限は高くなり、$theta = 60 degree$ で $2 m c^2 approx 1.02$~MeV です。どんなにエネルギーの大きいガンマ線でも、物質の中の電子に当たって $60 degree$ より大きく曲がると、1.02 MeV より小さいエネルギーになります。]
]
