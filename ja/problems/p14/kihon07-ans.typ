#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：U0 = 0 のとき。時刻0に物体の真上にあった S 一定の線（破線）は、時刻 t には物体までの半分のところ（実線）
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 6.4                      // 物体が時間 t に進む距離 Vt（図の長さ）
  line((-0.9, 0), (d + 1.6, 0), stroke: (paint: c.sub, thickness: 0.6pt))
  content((d + 1.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[軌道])
  line((0, -0.95), (0, 1.15), stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
  line((d / 2, -0.95), (d / 2, 1.15), stroke: (paint: c.green, thickness: 1.4pt))
  content((0, 1.2), anchor: "south", lab(size: 8pt, fill: c.green)[時刻0の線])
  content((d / 2, 1.2), anchor: "south", lab(size: 8pt, fill: c.green)[時刻 $t$ の、同じ $S$ の値の線])
  arr((0.06, 0.6), (d / 2 - 0.06, 0.6), color: c.green, w: 0.9pt)
  content((d / 4, 0.66), anchor: "south", lab(size: 8pt, fill: c.green)[$V t \/ 2$])
  // 直角の印
  line((d / 2 + 0.18, 0), (d / 2 + 0.18, 0.18), (d / 2, 0.18), stroke: (paint: c.sub, thickness: 0.6pt))
  arr((0.06, -0.62), (d - 0.06, -0.62), color: c.blue, w: 0.9pt)
  content((d * 0.75, -0.68), anchor: "north", lab(size: 8pt, fill: c.blue)[$V t$])
  line((d, -0.15), (d, -0.8), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  circle((0, 0), radius: 0.11, fill: white, stroke: (paint: c.blue, thickness: 1pt))
  circle((d, 0), radius: 0.11, fill: c.blue, stroke: none)
  arr((d + 0.12, 0), (d + 1.1, 0), color: c.red, w: 1.1pt)
  content((d + 0.65, 0.08), anchor: "south", lab(size: 8pt, fill: c.red)[$bold(p)$])
  content((d, 0.2), anchor: "south", lab(size: 8pt, fill: c.blue)[物体])
})

#solution([7], level: "kihon", title: [$S$ が一定の線は、物体の半分の速さで進む], aim: [主関数 $S$ の一定の線の動きを、物体の動きと区別すること。エネルギーの基準の選び方で変わるものと、変わらないものを分けられること。], fuda: "14-7", back: [第7節の $S = W - E t$、「運動量は、$W$ 一定の面に垂直」、自由な物体の主関数])[
  #plan[物体の進む向きに測った長さを $s$ とすると、$bold(p) dot bold(r) = m V s$ です。$S$ の値を決めて $s$ を時刻の式で書けば、線の位置と速さがわかります。(2) は、同じ式の $E$ だけを取りかえます。(3) の差も、(1) の $S = m V s - E t$ と同じ形なので、値を決めて $q$ を $t$ の式で書けば、速さがわかります。]
  #solve[
    #strong[(1)]　物体の進む向き（$bold(p)$ の向き）に、原点から測った長さを $s$ とします。$bold(p) dot bold(r)$ は、$bold(p)$ の大きさ $m V$ に、$bold(r)$ の $bold(p)$ の向きの成分 $s$ をかけたものなので
    $ S = m V s - E t $
    です。時刻 $t$ を1つ決めると、$S$ が同じ値の点は、$s$ が同じ点です。これは、$bold(p)$ に垂直な直線です。物体は $bold(p)$ の向きに進むので、軌道と垂直に交わります。

    次に、$S$ の値を $S_1$ に決めて、線の位置 $s$ を時刻の式で書きます。
    $ s = (S_1 + E t) / (m V) $
    $t$ が1増えるごとに、$s$ は $E \/ (m V)$ だけ増えます。$E = (1 \/ 2) m V^2$ を入れると、線の速さは次の値です（図1）。
    $ E / (m V) = (m V^2 \/ 2) / (m V) = V / 2 $
    #zu([1], fig-k07, [時刻0に物体と重なっていた $S$ 一定の線（破線）は、時刻 $t$ には、物体までの半分のところまでしか進んでいない（実線）。])
    #kotae[$S$ が一定の点は $s$ が一定の点で、$bold(p)$ に垂直な直線。\ 線の速さは $E \/ (m V) = V \/ 2$。]

    #strong[(2)]　運動量は $m V$ のままで、$E$ だけが $(1 \/ 2) m V^2 + U_0$ に変わります。(1) と同じ計算で、線の速さは
    $ E / (m V) = (m V^2 \/ 2 + U_0) / (m V) = V / 2 + U_0 / (m V) $
    です。$U_0 = (1 \/ 2) m V^2$ を入れると、ちょうど $V$ になります。

    $U_0$ は、ポテンシャルエネルギーの基準をどこにとるかという、書く人の約束です。約束を変えても、力は0のままで、物体の動きは変わりません。ところが、線の速さは $U_0$ でいくらにでも変わります。約束しだいで変わる速さは、物体の速さではありません。
    #kotae[速さは $V \/ 2 + U_0 \/ (m V)$ で、$U_0 = (1 \/ 2) m V^2$ なら $V$。\ 物体の運動は同じなのに、エネルギーの基準の選び方だけで線の速さが変わるから。]

    #strong[(3)]　2つの主関数の差をとると、$p q$ と $E t$ が消えて、次の式が残ります。
    $ S_"B" - S_"A" = Delta p thin q - Delta E thin t $
    この値を $D$ に決めると、$q = (D + Delta E thin t) \/ Delta p$ です。$t$ が1増えるごとに、$q$ は $Delta E \/ Delta p$ だけ増えるので、これが点の速さです。

    次に、$Delta E$ を運動量で書きます。どちらの物体のエネルギーも、運動エネルギーに $U_0$ を足したものです。
    $ Delta E = ((p + Delta p)^2 / (2 m) + U_0) - (p^2 / (2 m) + U_0) = (p Delta p) / m + (Delta p)^2 / (2 m) $
    $U_0$ は、両方に同じだけ入っているので、差をとると消えます。両辺を $Delta p$ で割り、$p = m V$ を入れます。
    $ (Delta E) / (Delta p) = p / m + (Delta p) / (2 m) = V + (Delta p) / (2 m) $
    これは、A の速さ $V$ と B の速さ $V + Delta p \/ m$ の、ちょうどまん中です。$U_0$ がいくらでも、$Delta p$ を0に近づけると、$V$ に近づきます。
    #kotae[速さは $Delta E \/ Delta p = V + Delta p \/ (2 m)$。\ $U_0$ は差をとると消えるので、$U_0$ がいくらでも、$Delta p -> 0$ で $V$ に近づく。]
  ]
  #verify(
    unit: [$E \/ (m V)$ の単位は、J を kg·m/s で割ったものです。J は $"kg" dot "m"^2\/"s"^2$ なので、m/s になります。],
    limit: [$U_0 = -(1 \/ 2) m V^2$ なら $E = 0$ で、線は止まります。もっと小さくすると、線は物体と逆の向きに進みます。物体の動きとは別のものだと、はっきりわかります。],
    other: [物体といっしょに進みながら見ると、$S$ は $upright(d) S \/ upright(d) t = L = (1 \/ 2) m V^2 - U_0$ の割合で変わるはずです。$S = m V s - E t$ に $s = V t$ を入れると $m V^2 t - E t$ で、割合は $m V^2 - E = (1 \/ 2) m V^2 - U_0$ となり、合います。$U_0 = (1 \/ 2) m V^2$ では0で、物体は同じ線に乗ったまま進みます。],
  )
  #pitfall[
    #slip([(2) で、運動量も $sqrt(2 m E)$ のまま、新しい $E$ を入れる], [$E$ には $U_0$ が入っています。運動量を決めるのは、運動エネルギー $E - U_0$ です。], [$U_0 = (1 \/ 2) m V^2$ のとき $E = m V^2$ なので、$sqrt(2 m E) = sqrt(2) thin m V$ となり、物体の速さまで $sqrt(2)$ 倍になってしまいます。力が0なのに速さが変わるのは、おかしいと気づけます。])
    #slip([(3) で、$Delta E = (Delta p)^2 \/ (2 m)$ とする], [$(p + Delta p)^2 - p^2$ には、$(Delta p)^2$ のほかに、$2 p Delta p$ の項があります。], [速さが $Delta p \/ (2 m)$ になり、$Delta p$ を0に近づけると、$V$ ではなく0に近づいてしまいます。])
  ]
  #further[(1) の線の速さは $E \/ p$、(3) の点の速さは $Delta E \/ Delta p$ です。波の位相速度 $omega \/ k$ と、波数の近い2つの波を重ねてできる強弱の模様の速さ $Delta omega \/ Delta k$ も、同じ形です（第11巻第9節「分散と群速度」）。物体を波で表すとき、物体の速さになるのは、群速度 $upright(d) omega \/ upright(d) k$ のほうです（第38巻第3節「ド・ブロイの関係」）。また、(3) の差を $Delta E$ で割って $Delta E -> 0$ とすると、$partial S \/ partial E$ になります。$partial S \/ partial E$ が一定の点を追うと物体の運動が求まるのは、このためです。]
]
