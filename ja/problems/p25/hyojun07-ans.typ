#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

#let xm(p, col) = {
  import cetz.draw: *
  let d = 0.08
  line((p.at(0) - d, p.at(1) - d), (p.at(0) + d, p.at(1) + d), stroke: (paint: col, thickness: 1.4pt))
  line((p.at(0) - d, p.at(1) + d), (p.at(0) + d, p.at(1) - d), stroke: (paint: col, thickness: 1.4pt))
}

// 図1：(a) 極の道すじ（ω0 = 10）、(b) 実軸にいちばん近い極の、実軸からの距離 κ(γ)
#let fig-path = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a)
  let u = 0.215
  line((-12.5 * u, 0), (12.5 * u, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -23 * u), (0, 2.6 * u), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((12.5 * u + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$op("Re") omega$])
  content((0.08, 2.6 * u), anchor: "west", lab(size: 8pt, fill: c.sub)[$op("Im") omega$])
  let bl = (paint: c.blue, thickness: 1.3pt)
  arc((0, 0), start: 0deg, stop: -90deg, radius: 10 * u, anchor: "origin", stroke: bl)
  arc((0, 0), start: 180deg, stop: 270deg, radius: 10 * u, anchor: "origin", stroke: bl)
  // 途中の矢じり
  let P(th) = (10 * u * calc.cos(th), 10 * u * calc.sin(th))
  arr(P(-19deg), P(-23deg), color: c.blue, w: 1.3pt, s: 0.55)
  arr(P(199deg), P(203deg), color: c.blue, w: 1.3pt, s: 0.55)
  let og = (paint: c.orange, thickness: 1.5pt)
  line((0, -10 * u), (0, -0.6 * u), stroke: og)
  line((0, -10 * u), (0, -22 * u), stroke: og)
  arr((0, -7.6 * u), (0, -6.6 * u), color: c.orange, w: 1.5pt, s: 0.55)
  arr((0, -14.5 * u), (0, -15.5 * u), color: c.orange, w: 1.5pt, s: 0.55)
  for (x, y, col) in ((10, 0, c.blue), (-10, 0, c.blue), (8, -6, c.blue), (-8, -6, c.blue), (6, -8, c.blue), (-6, -8, c.blue), (0, -10, c.red), (0, -5, c.orange), (0, -20, c.orange)) {
    xm((x * u, y * u), col)
  }
  content((10.6 * u, -0.1), anchor: "north-west", lab(size: 8pt)[$10$])
  content((-10.6 * u, -0.1), anchor: "north-east", lab(size: 8pt)[$-10$])
  content((8.6 * u, -6 * u), anchor: "west", lab(size: 8pt, fill: c.blue)[$gamma = 12$])
  content((6.6 * u, -8.5 * u), anchor: "west", lab(size: 8pt, fill: c.blue)[$gamma = 16$])
  content((0.16, -11.0 * u), anchor: "north-west", lab(size: 8pt, fill: c.red)[$gamma = 20$（重なる）])
  content((0.16, -5 * u), anchor: "west", lab(size: 8pt, fill: c.orange)[$gamma = 25$])
  content((0.16, -20 * u), anchor: "west", lab(size: 8pt, fill: c.orange)[$gamma = 25$])
  content((-0.16, -5 * u), anchor: "east", lab(size: 8pt)[$-5 ii$])
  content((-0.16, -20 * u), anchor: "east", lab(size: 8pt)[$-20 ii$])
  content((-0.16, -11.0 * u), anchor: "north-east", lab(size: 8pt)[$-10 ii$])
  content((0, -24.2 * u), anchor: "north", lab(size: 8.5pt)[(a) 極の道すじ（単位 s#super[−1]）])
  // (b)
  group({
    translate((5.2, -19 * u))
    let (sx, sy) = (0.07, 0.3)
    line((0, 0), (72 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, 0), (0, 12 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((72 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$gamma$])
    content((0, 12 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[実軸からの距離])
    curve(g => (g * sx, g / 2 * sy), 0, 20, n: 10, stroke: (paint: c.blue, thickness: 1.3pt))
    curve(g => (g * sx, (g / 2 - calc.sqrt(calc.max(g * g / 4 - 100, 0))) * sy), 20, 68, n: 160, stroke: (paint: c.orange, thickness: 1.5pt))
    line((20 * sx, 0), (20 * sx, 10 * sy), stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
    line((0, 10 * sy), (20 * sx, 10 * sy), stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
    circle((20 * sx, 10 * sy), radius: 0.06, fill: c.red, stroke: none)
    content((20 * sx, -0.1), anchor: "north", lab(size: 8pt)[$20$])
    content((-0.1, 10 * sy), anchor: "east", lab(size: 8pt)[$10$])
    content((0, -0.1), anchor: "north", lab(size: 8pt)[$0$])
    content((20 * sx + 0.15, 10 * sy + 0.05), anchor: "west", lab(size: 8pt, fill: c.red)[$gamma = 2 omega_0$])
    content((45 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[過減衰])
    content((10 * sx, -0.42), anchor: "north", lab(size: 8pt, fill: c.blue)[減衰振動])
    content((36 * sx, -5.2 * u), anchor: "north", lab(size: 8.5pt)[(b) 実軸に近いほうの極])
  })
})

#solution([7], level: "hyojun", title: [減衰を強くしていくと、極はどう動くか], aim: [パラメータを変えたときの極の道すじを描き、極の位置と位数から、時間の応答の形と落ち着く速さを読むこと。], fuda: "25-10, 25-12", back: [第10節の $m$ 位の極の留数、第12節の減衰振動子の極とインパルス応答])[
  #plan[
    極は、分母を0とおいた2次方程式の解です。ルートの中の符号が、$gamma = 2 omega_0$ を境に変わります。正なら2つの極は左右に並び、0なら重なり、負なら虚軸の上に上下に並びます。

    $G(t)$ は、どの場合も、下半分の半円を足して留数で求めます。変わるのは、極の位数と位置だけです。
  ]
  #solve[
    #strong[(1)]　$omega^2 + ii gamma omega - omega_0^2 = 0$ を解くと
    $ omega_(plus.minus) = -(ii gamma) / 2 plus.minus sqrt(omega_0^2 - gamma^2 / 4) $
    です。$gamma < 2 omega_0$ ではルートの中が正なので、実部は $plus.minus sqrt(omega_0^2 - gamma^2 \/ 4)$、虚部は $-gamma \/ 2$ です。原点からの距離の2乗は
    $ |omega_(plus.minus)|^2 = (omega_0^2 - gamma^2 / 4) + gamma^2 / 4 = omega_0^2 $
    で、$gamma$ によりません。極は、原点を中心とする半径 $omega_0$ の円の、下半分の上を動きます。

    $gamma = 12 space "s"^(-1)$ では、虚部が $-6$、実部が $plus.minus sqrt(100 - 36) = plus.minus 8$ です。$gamma = 16 space "s"^(-1)$ では、虚部が $-8$、実部が $plus.minus sqrt(100 - 64) = plus.minus 6$ です。
    #kotae[半径 $omega_0$ の円の下半分。$gamma = 12 space "s"^(-1)$ で $plus.minus 8 - 6 ii$、$16 space "s"^(-1)$ で $plus.minus 6 - 8 ii$（単位は s#super[−1]）。]

    #strong[(2)]　$gamma = 2 omega_0$ ではルートの中が0になり、2つの極は $-ii omega_0$ に重なります。分母は $omega_0^2 - omega^2 - 2 ii omega_0 omega = -(omega + ii omega_0)^2$ とまとまるので
    $ chi(omega) = -1 / (m (omega + ii omega_0)^2) $
    で、$-ii omega_0$ は2位の極です。

    $t > 0$ では $ee^(-ii omega t)$ が下半分の平面で小さくなるので、下に半円を足して閉じます。半径 $R$ の半円の上で $|chi| <= 1 \/ [m (R - omega_0)^2]$ なので、半円に沿う積分の絶対値は $pi R \/ [m (R - omega_0)^2]$ 以下で、0に近づきます。

    2位の極の留数は、$(omega + ii omega_0)^2$ をかけてから1回微分したものです。
    $ op("Res") = lim_(omega -> -ii omega_0) dif / (dif omega) (-1 / m ee^(-ii omega t)) = (ii t) / m ee^(-ii (-ii omega_0) t) = (ii t) / m ee^(-omega_0 t) $
    時計回りなので $-2 pi ii$ をかけ、$dif omega \/ 2 pi$ の $1 \/ 2 pi$ もかけると、合わせて $-ii$ です。
    $ G(t) = -ii dot (ii t) / m ee^(-omega_0 t) = t / m ee^(-omega_0 t) $
    前についた $t$ は、2位の極の留数で $ee^(-ii omega t)$ を $omega$ で微分したときに出てきたものです。
    #kotae[極は $-ii omega_0$ にあり、2位。$G(t) = (t \/ m) ee^(-omega_0 t)$。]

    #strong[(3)]　$gamma > 2 omega_0$ では、ルートの中が負です。2つの極は $omega = -ii kappa_(plus.minus)$ と書けて
    $ kappa_(plus.minus) = gamma / 2 plus.minus sqrt(gamma^2 / 4 - omega_0^2) $
    です。ルートの値は $gamma \/ 2$ より小さいので、$kappa_(plus.minus)$ はどちらも正です。極は2つとも虚軸の負の部分、つまり下半分の平面にあります。距離の積は、和と差の積で
    $ kappa_+ kappa_- = gamma^2 / 4 - (gamma^2 / 4 - omega_0^2) = omega_0^2 $
    です。一方が原点から遠ざかれば、もう一方は原点に近づきます。

    $gamma = 25 space "s"^(-1)$ では、$sqrt(156.25 - 100) = 7.5$ なので、$kappa_(plus.minus) = 12.5 plus.minus 7.5$、つまり20と5です。極は $-5 ii$ と $-20 ii$ で、$chi = -1 \/ [m (omega + 5 ii)(omega + 20 ii)]$ です。どちらも1位の極なので、$chi ee^(-ii omega t)$ の留数は
    $ op("Res")_(-5 ii) = -(ee^(-5 t)) / (m dot 15 ii), quad op("Res")_(-20 ii) = -(ee^(-20 t)) / (m dot (-15 ii)) = (ee^(-20 t)) / (15 ii m) $
    です。和に $-ii$ をかけると
    $ G(t) = -ii dot (-(ee^(-5 t) - ee^(-20 t)) / (15 ii m)) = (ee^(-5 t) - ee^(-20 t)) / (15 m) $
    です（$t$ は s で測った数値）。もう振動はなく、2つの指数関数の差になります。

    $gamma$ がとても大きいと、$kappa_+$ は $gamma$ に近いので、$kappa_- = omega_0^2 \/ kappa_+ approx omega_0^2 \/ gamma$ です。実軸に近いほうの極は、およそ $-ii omega_0^2 \/ gamma$ にあり、$gamma$ が大きいほど原点に近づきます。たとえば $gamma = 100 space "s"^(-1)$ では、この近似で $-ii$、正確には約 $-1.01 ii$ です。
    #kotae[虚軸の上の $-ii kappa_(plus.minus)$ で、$kappa_+ kappa_- = omega_0^2$。$gamma = 25 space "s"^(-1)$ で $G = (ee^(-5 t) - ee^(-20 t)) \/ (15 m)$。\ $gamma$ が大きいと、近いほうの極は約 $-ii omega_0^2 \/ gamma$。]

    #strong[(4)]　道すじは図1(a)のとおりです。実軸の上の $plus.minus omega_0$ から出発し、円に沿って降りて、$-ii omega_0$ で出会います。そのあとは虚軸の上を、上と下に分かれていきます。

    #zu([1], fig-path, [$omega_0 = 10 space "s"^(-1)$ の場合。(a) 青は $gamma < 2 omega_0$、橙は $gamma > 2 omega_0$ での極の道すじ。矢印は $gamma$ を大きくする向き。(b) 実軸にいちばん近い極と実軸との距離。深いほど、速く落ち着く。])

    極を $mu - ii kappa$（$mu$、$kappa$ は実数）と書くと、$kappa$ は極と実軸との距離です。この極が受け持つ項は $ee^(-ii mu t) ee^(-kappa t)$ で、大きさは $ee^(-kappa t)$ です。$kappa$ の大きい項は先に消えるので、長い時間のあとまで残るのは、実軸にいちばん近い極の項です。落ち着く速さは、その極の $kappa$ で決まります。
    - $gamma < 2 omega_0$：2つの極は同じ深さにあり、$kappa = gamma \/ 2$ です。$gamma$ とともに大きくなり、$omega_0$ に近づきます。
    - $gamma > 2 omega_0$：近いほうの極では $kappa_- = omega_0^2 \/ kappa_+$ です。$kappa_+ > omega_0$ なので $kappa_- < omega_0$ で、$gamma$ が大きくなるほど小さくなります。
    だから、$kappa$ がいちばん大きくなるのは $gamma = 2 omega_0$ のときです（図1(b)）。$omega_0 = 10 space "s"^(-1)$ なら、$gamma = 12$、20、25、$100 space "s"^(-1)$ で、$kappa$ は順に 6、10、5、$1.01 space "s"^(-1)$ です。

    $gamma = 2 omega_0$ では $ee^(-omega_0 t)$ に $t$ がかかりますが、$kappa < omega_0$ なら $t ee^(-omega_0 t) \/ ee^(-kappa t) = t ee^(-(omega_0 - kappa) t)$ は0に近づくので、長い時間のあとではやはりいちばん小さくなります。減衰を強くしすぎると、抵抗が、もとの位置へ戻る動きまでじゃまします。それが、上の極が実軸へ戻っていくことに表れています。
    #kotae[円に沿って降り、$-ii omega_0$ で重なり、虚軸の上を上下に分かれる。実軸にいちばん近い極の深さは $gamma = 2 omega_0$ で最大の $omega_0$ になるので、いちばん速く落ち着く。]
  ]
  #verify(
    unit: [$gamma$ も $omega_0$ も $kappa$ も s#super[−1] で、$omega_0^2 \/ gamma$ も s#super[−1] です。$G$ は力積1あたりの変位で、単位は m/(N·s) = s/kg です。$(t \/ m) ee^(-omega_0 t)$ も、$(ee^(-5 t) - ee^(-20 t)) \/ (15 m)$（15 の単位は s#super[−1]）も s/kg で合います。],
    limit: [$gamma < 2 omega_0$ の答え $ee^(-gamma t \/ 2) sin(omega_1 t) \/ (m omega_1)$（$omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4)$）で $gamma -> 2 omega_0$ とすると、$omega_1 -> 0$ で $sin(omega_1 t) \/ omega_1 -> t$ です。(2) の $t ee^(-omega_0 t) \/ m$ につながります。],
    number: [どの場合も、たたかれた直後の速さは $1 \/ m$ のはずです。(2) の微分は $(1 - omega_0 t) ee^(-omega_0 t) \/ m$ で、$t -> 0$ で $1 \/ m$ です。(3) の微分は $(-5 ee^(-5 t) + 20 ee^(-20 t)) \/ (15 m)$ で、$t -> 0$ で $15 \/ (15 m) = 1 \/ m$ です。],
  )
  #pitfall[
    #slip([過減衰でも「振れ幅は $ee^(-gamma t \/ 2)$ で減る」とする], [$ee^(-gamma t \/ 2)$ は、2つの極が同じ深さ $gamma \/ 2$ にあるときの減り方です。過減衰では、浅い極と深い極に分かれています。], [$gamma = 25 space "s"^(-1)$ で $ee^(-12.5 t)$ とすると、1 s 後に約 $4 times 10^(-6)$ 倍です。実際に残る $ee^(-5 t)$ は約 $7 times 10^(-3)$ 倍で、1000倍以上違います。])
    #slip([$1 \/ (omega + ii omega_0)^2$ の留数は0だから、$gamma = 2 omega_0$ では $G = 0$ とする], [留数をとるのは $chi$ ではなく、$chi ee^(-ii omega t)$ です。$ee^(-ii omega t)$ の1次の項とかけ合わさって、$(omega + ii omega_0)^(-1)$ の項が出ます。], [$G = 0$ だと、たたいても動かないことになり、直後の速さ $1 \/ m$ と合いません。])
  ]
  #further[
    $gamma$ をどれだけ大きくしても、2つの極は下半分の平面から出ません。だから、因果律（$t < 0$ で $G = 0$）は、減衰振動でも過減衰でも変わらず成り立ちます。もし $gamma < 0$（エネルギーを受け取る振動子）なら、極は上半分に移り、揺れは時間とともに大きくなります。
  ]
]
