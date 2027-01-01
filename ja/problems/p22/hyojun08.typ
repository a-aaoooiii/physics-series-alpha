#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「すき間のある鉄の輪」と確認問題8.2は、電流がすき間に磁場をつくる。ここは電流がなく（H の循環が0）、磁石がすき間に磁場をつくる。磁石の体積がいちばん小さくなる使い方を求める。

// 図1：左の辺に磁石（緑、磁化は上向き）、残りは鉄（灰）、右の辺にすき間。紫の破線は H の循環をとる道（時計回り）
#let fig-yoke = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, H, t) = (5.6, 2.9, 0.62)
  let (g0, g1) = (1.22, 1.68)
  let (m0, m1) = (0.82, 2.08)
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  let ir = (paint: c.sub, thickness: 0.8pt)
  let f = rgb("#dfe3e9")
  // 鉄：上半分と下半分
  line((0, m1), (0, H), (W, H), (W, g1), (W - t, g1), (W - t, H - t), (t, H - t), (t, m1), close: true, fill: f, stroke: ir)
  line((0, m0), (0, 0), (W, 0), (W, g0), (W - t, g0), (W - t, t), (t, t), (t, m0), close: true, fill: f, stroke: ir)
  // 磁石
  rect((0, m0), (t, m1), fill: c.green-l, stroke: (paint: c.green, thickness: 0.9pt))
  arr((t / 2 - 0.13, m0 + 0.3), (t / 2 - 0.13, m1 - 0.3), color: c.purple, w: 1.2pt, s: 0.45)
  // 循環の道
  let p = t / 2 + 0.08
  line((p, p), (p, H - p), (W - p, H - p), (W - p, p), close: true, stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  arr((W / 2 - 0.15, H - p), (W / 2 + 0.15, H - p), color: c.blue, w: 0.9pt, s: 0.45)
  arr((W / 2 + 0.15, p), (W / 2 - 0.15, p), color: c.blue, w: 0.9pt, s: 0.45)
  content((W / 2, H - t - 0.1), anchor: "north", lab(size: 8pt)[鉄])
  content((W / 2, t + 0.1), anchor: "south", lab(size: 8pt)[鉄])
  // 寸法と名前
  line((-0.2, m0), (-0.2, m1), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((-0.28, (m0 + m1) / 2), anchor: "east", lab[磁石の長さ $ell_upright(m)$])
  content((t + 0.1, (m0 + m1) / 2 + 0.22), anchor: "west", lab(size: 8pt, fill: c.purple)[$bold(M)$])
  content((t + 0.1, (m0 + m1) / 2 - 0.18), anchor: "west", lab(size: 8pt)[断面積 $A_upright(m)$])
  line((W + 0.2, g0), (W + 0.2, g1), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((W + 0.28, (g0 + g1) / 2), anchor: "west", lab[すき間の幅 $g$])
  content((W - t - 0.1, (g0 + g1) / 2), anchor: "east", lab(size: 8pt)[断面積 $A_upright(g)$])
})

#problem([8], level: "hyojun", title: [すき間に磁場をつくる、いちばん小さな磁石], fuda: "22-7, 22-8", time: [40分], types: ([作図], [説明]))[
  永久磁石を使って、せまいすき間に強い磁場をつくります。図1のように、磁石（長さ $ell_upright(m)$、断面積 $A_upright(m)$）の両端に鉄をつなぎ、断面積 $A_upright(g)$、幅 $g$ のすき間をあけます。導線は巻いてありません。次のように考えます。
  - 磁場は、磁石・鉄・すき間だけを通り、外へはもれないとします。磁石の中とすき間の中では、それぞれ一様とします。
  - 鉄の比透磁率はとても大きく、鉄の中の磁場の強さは0とみなせます。
  - 磁石の磁化 $M_0$ は、まわりの磁場によらず一定で、磁石の中では $B = mu_0 (H + M_0)$ です。$mu_0 M_0 = 1.2$~T とします。

  図1の破線を矢印の向きに進む向き（磁石の中では磁化の向き）を正とします。磁石の中の値を $B_upright(m)$、$H_upright(m)$、すき間の中の値を $B_upright(g)$、$H_upright(g)$ と書きます。

  #zu([1], fig-yoke, [磁石（緑）と鉄（灰）で作った、すき間に磁場をつくる装置。青の破線は、磁石・鉄・すき間を通って1周する道。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　鉄の中の磁場の強さが0とみなせる理由を述べなさい。また、$B_upright(m)$ と $B_upright(g)$ の関係、$H_upright(m)$ と $H_upright(g)$ の関係を求め、$H_upright(m)$ の符号を答えなさい。],
    [(2)　磁石の体積 $V_upright(m) = A_upright(m) ell_upright(m)$ と、すき間の体積 $V_upright(g) = A_upright(g) g$ のあいだに、次の関係が成り立つことを示しなさい。
      $ -B_upright(m) H_upright(m) V_upright(m) = B_upright(g)^2 / mu_0 V_upright(g) $],
    [(3)　横軸を $H_upright(m)$、縦軸を $B_upright(m)$ として、磁石の中の関係をグラフに描きなさい。$B_upright(g)$ と $V_upright(g)$ を決めたとき、磁石の体積がいちばん小さくてすむのは、$B_upright(m)$ がいくらのときですか。そのときの $V_upright(m)$ を $B_upright(g)$、$V_upright(g)$、$mu_0 M_0$ で表しなさい。],
    [(4)　$A_upright(g) = 4.0$~cm²、$g = 5.0$~mm のすき間に、$B_upright(g) = 0.60$~T をつくる場合と $1.2$~T をつくる場合について、いちばん小さな磁石の $A_upright(m)$、$ell_upright(m)$、$V_upright(m)$ を求めなさい。また、$1.2$~T を、磁石のかわりに鉄に巻いた導線の電流でつくるときの、（巻き数）×（電流）を求めなさい（$mu_0 = 4 pi times 10^(-7)$~T·m/A）。磁石は、この電流のどんな役目をかわりにしていますか。],
  )
]
