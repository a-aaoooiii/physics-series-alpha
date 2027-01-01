#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ψ₂ = (4x² − 2)e^{−x²/2}。うすい帯は x² < 5 の範囲。零点（橙）・極値（黒）・±√5（白丸）
#let k04-psi(x) = (4 * x * x - 2) * calc.exp(-x * x / 2)
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.15, 0.85)
  let r5 = calc.sqrt(5)
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-r5 * sx, -2.35 * sy), (r5 * sx, 2.75 * sy), fill: c.blue-l, stroke: none)
  line((-4.2 * sx, 0), (4.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.5 * sy), (0, 3.1 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.42 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 3.15 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$psi_2$])
  for s in (-1, 1) {
    line((s * r5 * sx, -2.35 * sy), (s * r5 * sx, 2.75 * sy), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  }
  fplot(k04-psi, -4.1, 4.1, sx: sx, sy: sy, n: 180, stroke: (paint: c.blue, thickness: 1.5pt))
  let q = 1 / calc.sqrt(2)
  let m = calc.sqrt(2.5)
  for s in (-1, 1) {
    circle((s * q * sx, 0), radius: 0.075, fill: c.orange, stroke: none)
    circle((s * m * sx, k04-psi(m) * sy), radius: 0.07, fill: c.ink, stroke: none)
    circle((s * r5 * sx, k04-psi(r5) * sy), radius: 0.075, fill: white, stroke: (paint: c.orange, thickness: 1.2pt))
  }
  circle((0, -2 * sy), radius: 0.07, fill: c.ink, stroke: none)
  content((q * sx + 0.1, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$1 \/ sqrt(2)$])
  content((-q * sx - 0.1, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.orange)[$-1 \/ sqrt(2)$])
  content((r5 * sx + 0.14, k04-psi(r5) * sy + 0.06), anchor: "west", lab(size: 8pt, fill: c.orange)[$x = sqrt(5)$])
  content((-r5 * sx - 0.14, k04-psi(r5) * sy + 0.06), anchor: "east", lab(size: 8pt, fill: c.orange)[$x = -sqrt(5)$])
  content((m * sx, k04-psi(m) * sy + 0.1), anchor: "south", lab(size: 8pt)[$2.29$])
  content((-m * sx, k04-psi(m) * sy + 0.1), anchor: "south", lab(size: 8pt)[$2.29$])
  content((0.12, -2 * sy - 0.02), anchor: "north-west", lab(size: 8pt)[$-2$])
  content((3.15 * sx, -1.75 * sy), lab(size: 8pt, fill: c.sub)[$x^2 > 5$])
  content((1.5 * sx, -1.75 * sy), lab(size: 8pt, fill: c.blue)[$x^2 < 5$])
})

#solution([4], level: "kihon", title: [方程式から形を読む：$psi_n$ の曲がり方], aim: [方程式の符号だけから、解のグラフの曲がる向きと、零点や極値のある範囲を読みとること。], fuda: "27-4", back: [第4節の、$psi_n = H_n ee^(-x^2 \/ 2)$ が満たす方程式])[
  #plan[2階微分 $psi''$ が正なら下へふくらむ形（谷の形）、負なら上へふくらむ形（山の形）です。方程式は、$psi''$ の符号が、$x^2 - epsilon$ と $psi$ の符号の積だと言っています。(3) では、$psi$ と $psi'$ の積を1つの関数と見て、遠くから内側へ向かって符号を決めます。]
  #solve[
    #strong[(1)]　$x^2 < epsilon$ では、$x^2 - epsilon$ が負なので、$psi''$ は $psi$ と反対の符号です。$psi > 0$ なら $psi'' < 0$ で山の形、$psi < 0$ なら $psi'' > 0$ で谷の形です。どちらも、$x$ 軸に近づく側へ曲がっています。

    $x^2 > epsilon$ では、$psi''$ は $psi$ と同じ符号です。$psi > 0$ なら谷の形、$psi < 0$ なら山の形で、どちらも $x$ 軸から離れる側へ曲がっています。
    #kotae[$x^2 < epsilon$ では $psi''$ と $psi$ が反対の符号なので $x$ 軸に近づく側へ、$x^2 > epsilon$ では同じ符号なので離れる側へ曲がる。]

    #strong[(2)]　零点は $4 x^2 - 2 = 0$ から $x = plus.minus 1 \/ sqrt(2)$（およそ $plus.minus 0.71$）です。

    $epsilon = 5$ なので、$psi''_2 = (x^2 - 5) psi_2$ です。この積の符号が変わるのは、$x^2 - 5$ の符号が変わる $x = plus.minus sqrt(5)$（およそ $plus.minus 2.24$）と、$psi_2$ の符号が変わる零点 $x = plus.minus 1 \/ sqrt(2)$ の、4つの点です。

    極大・極小の点では $psi'_2 = 0$ です。積の微分で
    $ psi'_2 = (8 x - x (4 x^2 - 2)) ee^(-x^2 \/ 2) = 2 x (5 - 2 x^2) ee^(-x^2 \/ 2) $
    なので、$x = 0$ と $x = plus.minus sqrt(5 \/ 2)$（およそ $plus.minus 1.58$）です。値は $psi_2 (0) = -2$ と
    $ psi_2 (plus.minus sqrt(5 / 2)) = (10 - 2) ee^(-5 \/ 4) = 8 times 0.2865 approx 2.29 $
    です。$x = 0$ では $psi_2 < 0$ なので谷（極小）、$x = plus.minus sqrt(5 \/ 2)$ では $psi_2 > 0$ なので山（極大）です。どちらも $x^2 < 5$ の範囲にあり、(1) の曲がり方と合います。グラフは図1 のようになります。

    #zu([1], fig-k04, [$psi_2$ のグラフ。橙の丸は曲がる向きが変わる点で、塗った2つは零点でもある。黒丸は極大・極小。色をつけた範囲が $x^2 < 5$。])
    #kotae[零点は $x = plus.minus 1 \/ sqrt(2)$。曲がる向きが変わる点は $x = plus.minus 1 \/ sqrt(2)$ と $plus.minus sqrt(5)$。\ $x = 0$ で極小値 $-2$、$x = plus.minus sqrt(5 \/ 2)$ で極大値 $8 ee^(-5 \/ 4) approx 2.29$。グラフは図1。]

    #strong[(3)]　積の微分に、$psi'' = (x^2 - epsilon) psi$ を入れます。
    $ (psi psi')' = psi'^2 + psi psi'' = psi'^2 + (x^2 - epsilon) psi^2 $
    $x^2 > epsilon$ では、2つの項はどちらも0以上なので、$(psi psi')' >= 0$ です。

    $x >= sqrt(epsilon)$ の側を考えます。ここで $psi psi'$ は、$x$ とともに増えるか、変わらないかのどちらかです。そして、遠くでは0に近づきます。減らずに0に近づくのですから、途中の値は0以下です。

    もし、ある点 $x_0 >= sqrt(epsilon)$ で $psi psi' = 0$ だとすると、そこから先は、減ることも0をこえることもできないので、ずっと0です。すると微分 $psi'^2 + (x^2 - epsilon) psi^2$ も0で、$x > x_0$ のどこでも $psi = 0$ になってしまいます。$psi_n$ は、0でない多項式に $ee^(-x^2 \/ 2)$ をかけたものなので、そうなることはありません。

    だから、$x >= sqrt(epsilon)$ では $psi psi' < 0$ です。$psi$ も $psi'$ も0にならないので、零点も、極大・極小もありません。$psi_n$ は偶関数か奇関数なので、$x <= -sqrt(epsilon)$ の側でも同じです。

    $psi_n$ の零点は $H_n$ の零点と同じです。$epsilon = 2 n + 1$ なので、$H_n$ の実数の零点は、すべて $abs(x) < sqrt(2 n + 1)$ の範囲にあります。
    #kotae[$x >= sqrt(epsilon)$ では $psi psi' < 0$ なので、$psi$ も $psi'$ も0にならない（反対側も同じ）。\ $H_n$ の零点はすべて $abs(x) < sqrt(2 n + 1)$ にある。]
  ]
  #verify(
    number: [$H_3 = 8 x^3 - 12 x$ の零点は $0$ と $plus.minus sqrt(3 \/ 2)$（およそ $plus.minus 1.22$）です。(3) の範囲 $abs(x) < sqrt(7)$（およそ 2.65）の中にあります。$n = 2$ では、零点の 0.71 も、極大の 1.58 も、$sqrt(5) approx 2.24$ より内側です。],
    limit: [$n = 0$ では $psi_0 = ee^(-x^2 \/ 2)$、$epsilon = 1$ です。$psi''_0 = (x^2 - 1) psi_0$ なので、曲がる向きが変わるのは $x = plus.minus 1$ で、ガウス関数の、よく知っている山の形です。],
  )
  #pitfall[
    #slip([曲がる向きが変わる点を、$x = plus.minus sqrt(5)$ だけだとする], [$psi''_2$ は $x^2 - 5$ と $psi_2$ の積なので、$psi_2$ の符号が変わる零点でも符号が変わります。], [$x = 0$ は谷、$x = plus.minus 1.58$ は山です。谷から山へ移るには、途中で1回、曲がる向きが変わるはずです。])
    #slip([(3) で、$psi psi'$ が増えるから $psi psi' > 0$ だとする], [増えていても、0へ向かって下から近づくなら、値は負です。], [$psi psi' = (psi^2)' \/ 2$ が正なら、$psi^2$ は外へ向かって大きくなり、遠くで0に近づけません。])
  ]
  #further[$abs(x) < sqrt(epsilon)$ では波打ち、その外では波打たずに0へ近づきます。量子力学では、この境目が、ばねにつながれた粒子の、ふつうの力学での折り返し点にあたります。境目の外にも $psi$ が残ることと、零点の数については、第39巻第4節「束縛状態の性質」で扱います。]
]
