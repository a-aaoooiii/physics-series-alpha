#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) x を2倍にする写像。α e^{iθ}（青）と β e^{−iθ}（橙）の和（緑の点）が、だ円の上を動く。(b) ずらし変形の像のだ円
#let k03-ax(x1, y1) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-x1, 0), (x1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -y1), (0, y1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x1 + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$u$])
  content((0, y1 + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$v$])
}
#let fig-k03 = {
  let s = 1.3
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    k03-ax(2.95, 2.1)
    circle((0, 0), radius: s, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
    curve(t => (2 * s * calc.cos(t * 1deg), s * calc.sin(t * 1deg)), 0, 360, n: 120, stroke: (paint: c.green, thickness: 1.2pt))
    // θ = 0 と π/2 では2本が重なるので、少しずらして描く
    for (t, dx, dy) in ((0deg, 0, 0.06), (60deg, 0, 0), (90deg, -0.06, 0)) {
      let p = (1.5 * s * calc.cos(t), 1.5 * s * calc.sin(t))
      let q = (p.at(0) + 0.5 * s * calc.cos(t), p.at(1) - 0.5 * s * calc.sin(t))
      arr((dx, dy), (p.at(0) + dx, p.at(1) + dy), color: c.blue, w: 1.2pt, s: 0.55)
      arr((p.at(0) - dx, p.at(1) + dy), (q.at(0) - dx, q.at(1) + dy), color: c.orange, w: 1.2pt, s: 0.55)
      circle(q, radius: 0.06, fill: c.green, stroke: none)
    }
    content((0.68, -0.1), anchor: "north", lab(size: 8pt)[$theta = 0$])
    content((1.42, 1.32), anchor: "west", lab(size: 8pt)[$theta = pi \/ 3$])
    content((-0.16, 1.62), anchor: "east", lab(size: 8pt)[$theta = pi \/ 2$])
    content((2.62, -0.08), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$2$])
    content((-0.12, 1.2), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$1$])
  })
  let s2 = 1.45
  let pb = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    k03-ax(2.35, 2.1)
    circle((0, 0), radius: s2, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
    curve(t => (s2 * (calc.cos(t * 1deg) + calc.sin(t * 1deg)), s2 * calc.sin(t * 1deg)), 0, 360, n: 120, stroke: (paint: c.green, thickness: 1.2pt))
    // 軸の向き：長いほうは (arg α + arg β)/2 = 31.7°
    let ph = (90deg - calc.atan(0.5)) / 2
    let g = (calc.sqrt(5) + 1) / 2
    let h = (calc.sqrt(5) - 1) / 2
    line((0, 0), (g * s2 * calc.cos(ph), g * s2 * calc.sin(ph)), stroke: (paint: c.red, thickness: 1.2pt))
    line((0, 0), (-h * s2 * calc.sin(ph), h * s2 * calc.cos(ph)), stroke: (paint: c.purple, thickness: 1.2pt, dash: "dashed"))
    content((2.12, 1.3), anchor: "west", lab(size: 8pt, fill: c.red)[$(sqrt(5) + 1) \/ 2$])
    content((-1.0, 1.28), anchor: "south-east", lab(size: 8pt, fill: c.purple)[$(sqrt(5) - 1) \/ 2$])
    line((-1.05, 1.32), (-0.42, 0.66), stroke: (paint: c.purple, thickness: 0.4pt))
  })
  grid(columns: 2, column-gutter: 8mm, row-gutter: 4pt, align: center + horizon,
    pa, pb,
    text(size: 8.5pt)[(a) $x$ の向きに2倍], text(size: 8.5pt)[(b) ずらし変形])
}

#solution([3], level: "kihon", title: [1次の写像を、回転と裏返しに分ける], aim: [1次の写像を $alpha z + beta overline(z)$ と書き、逆向きに回る2本の矢印の和として、像の形と面積を読むこと。], fuda: "25-2, 25-3", back: [第2節の1次関数の行列、第3節のコーシー-リーマンの関係式])[
  #plan[$x$ と $y$ を $z$ と $overline(z)$ で表して入れれば、$alpha$ と $beta$ は係数として出てきます。単位円の上では、$z = ee^(ii theta)$ は反時計回りに、$overline(z) = ee^(-ii theta)$ は時計回りに回ります。2本の矢印が同じ向きにそろうときと、反対向きになるときを探すと、だ円の軸の長さがわかります。]
  #solve[
    #strong[(1)]　$z = x + ii y$ と $overline(z) = x - ii y$ を足すと $2 x$、引くと $2 ii y$ なので
    $ x = (z + overline(z)) / 2, quad y = (z - overline(z)) / (2 ii) = -ii / 2 (z - overline(z)) $
    です。$w = u + ii v = (A + ii C) x + (B + ii D) y$ に入れて、$z$ と $overline(z)$ の係数をまとめます。
    $ alpha = 1 / 2 (A + ii C) - ii / 2 (B + ii D) = 1 / 2 {(A + D) + ii (C - B)} $
    $ beta = 1 / 2 (A + ii C) + ii / 2 (B + ii D) = 1 / 2 {(A - D) + ii (C + B)} $
    $beta = 0$ は、実部と虚部がどちらも0、つまり $A = D$、$B = -C$ と同じことです。偏導関数は $partial u \/ partial x = A$、$partial u \/ partial y = B$、$partial v \/ partial x = C$、$partial v \/ partial y = D$ なので、これはコーシー-リーマンの関係式そのものです。
    $ (partial u) / (partial x) = (partial v) / (partial y), quad (partial u) / (partial y) = -(partial v) / (partial x) $
    #kotae[$alpha = {(A + D) + ii (C - B)} \/ 2$、$beta = {(A - D) + ii (C + B)} \/ 2$。\ $beta = 0$ は $A = D$、$B = -C$ で、コーシー-リーマンの関係式と同じ。]

    #strong[(2)]　$A = 2$、$D = 1$、$B = C = 0$ なので、$alpha = 3 \/ 2$、$beta = 1 \/ 2$ です。3つの $theta$ での和は、次のとおりです（図1(a)）。
    $ theta = 0: 3 / 2 + 1 / 2 = 2, quad theta = pi / 3: 1 + sqrt(3) / 2 ii, quad theta = pi / 2: 3 / 2 ii - 1 / 2 ii = ii $
    一般の $theta$ では、オイラーの公式から
    $ w = 3 / 2 ee^(ii theta) + 1 / 2 ee^(-ii theta) = 2 cos theta + ii sin theta $
    です。$u = 2 cos theta$、$v = sin theta$ なので $u^2 \/ 4 + v^2 = 1$ となり、像はだ円です。

    2本の矢印の長さは、いつも $abs(alpha) = 3 \/ 2$ と $abs(beta) = 1 \/ 2$ です。和がいちばん長いのは、2本が同じ向きにそろう $theta = 0$、$pi$ のときで、$abs(alpha) + abs(beta) = 2$ です。いちばん短いのは、反対向きになる $theta = pi \/ 2$、$3 pi \/ 2$ のときで、$abs(alpha) - abs(beta) = 1$ です。
    #kotae[$alpha = 3 \/ 2$、$beta = 1 \/ 2$。像はだ円 $u^2 \/ 4 + v^2 = 1$。\ 最大 $abs(alpha) + abs(beta) = 2$（2本が同じ向き）、最小 $abs(alpha) - abs(beta) = 1$（反対向き）。]

    #zu([1], fig-k03, [単位円（点線）の像（緑）。(a) $alpha ee^(ii theta)$（青）と、その先につないだ $beta ee^(-ii theta)$（橙）。(b) ずらし変形の像。実線と破線は、軸の半分。])

    #strong[(3)]　$A = B = D = 1$、$C = 0$ なので、$alpha = 1 - ii \/ 2$、$beta = ii \/ 2$ です。長さは
    $ abs(alpha) = sqrt(1 + 1 / 4) = sqrt(5) / 2, quad abs(beta) = 1 / 2 $
    です。$alpha ee^(ii theta)$ と $beta ee^(-ii theta)$ は、はじめの向きが違っても、互いに逆向きに回るので、$theta$ が1周するあいだに、同じ向きにも反対向きにもなります。だから、原点からの距離の最大は長さの和、最小は長さの差で、これが2つの軸の半分です。
    $ p = (sqrt(5) + 1) / 2, quad q = (sqrt(5) - 1) / 2, quad p q = (5 - 1) / 4 = 1 $
    だ円の面積は $pi p q = pi$ で、単位円の面積と同じです。ずらし変形は、横に切った薄い層をそれぞれ横へずらすだけなので、面積が変わらないのです。
    #kotae[$alpha = 1 - ii \/ 2$、$beta = ii \/ 2$。軸の半分は $(sqrt(5) plus.minus 1) \/ 2$（およそ 1.62 と 0.62）。積は1で、面積は $pi$ のまま。]
  ]
  #verify(
    limit: [ずらす量を $k$ にした $u = x + k y$、$v = y$ では、$alpha = 1 - ii k \/ 2$、$beta = ii k \/ 2$ です。$k -> 0$ なら $alpha -> 1$、$beta -> 0$ で、何もしない写像に戻ります。],
    number: [(1) の式で $abs(alpha)^2 - abs(beta)^2$ を計算すると、行列式 $A D - B C$ になります。行列式は、面積が何倍になるかを表す数です。(2) では $9 \/ 4 - 1 \/ 4 = 2$、(3) では $5 \/ 4 - 1 \/ 4 = 1$ です。それぞれ、軸の半分の積 $2 times 1$ と $p q = 1$ に一致します。],
  )
  #pitfall[
    #slip([$y = (z - overline(z)) \/ 2$ として、$ii$ で割るのを忘れる], [$z - overline(z) = 2 ii y$ なので、$y$ を出すには $2 ii$ で割ります。], [何もしない写像 $u = x$、$v = y$ で試すと、$alpha = (1 + ii) \/ 2$、$beta = (1 - ii) \/ 2$ となり、$w = z$ に戻りません。])
    #slip([ずらし変形の軸の半分を、$z = 1$ と $z = ii$ の像 $1$ と $1 + ii$ の長さとする], [もとの軸の向きの点が、だ円の軸の先へ写るとは限りません。(2) でそうなったのは、$alpha$ と $beta$ がどちらも正の実数だったからです。], [長さの積が $1 times sqrt(2)$ となり、面積が $sqrt(2)$ 倍になってしまいます。行列式の1と合いません。])
  ]
  #further[$alpha = abs(alpha) ee^(ii a)$、$beta = abs(beta) ee^(ii b)$ とすると、2本がそろう向きは $(a + b) \/ 2$ です。ずらし変形では $a approx -27 degree$、$b = 90 degree$ なので、長い軸は約 $32 degree$ の向きです（図1(b)）。$abs(alpha) < abs(beta)$ なら行列式が負で、図形は裏返ります。]
]
