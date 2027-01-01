#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：確率密度 |φ|²。横は λ = 2π/k を単位に −0.8〜0.35。x < 0 で 3/2 + √2 cos(4πx/λ ∓ 135°)、x > 0 で 1/2。
// (a) 引力：谷 −1/16、山 −5/16。(b) 斥力：山 −3/16、谷 −7/16。山 2.914、谷 0.086。x = 0 の矢印がデルタ関数の向き。
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.4
  let sy = 0.95
  for (ox, sg, ttl) in ((0, 1, [(a) 引力]), (6.3, -1, [(b) 斥力])) {
    let X(u) = ox + u * sx
    let f(u) = 1.5 + calc.sqrt(2) * calc.cos(4 * calc.pi * u * 1rad - sg * 135deg)
    line((X(-0.82), 0), (X(0.38), 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
    content((X(0.39), 0), anchor: "west", lab(size: 8pt)[$x$])
    line((X(-0.82), 0), (X(-0.82), 3.2 * sy), stroke: 0.5pt + c.sub)
    for v in (1, 2, 3) {
      line((X(-0.82), v * sy), (X(-0.82) - 0.08, v * sy), stroke: 0.5pt + c.sub)
      content((X(-0.82) - 0.12, v * sy), anchor: "east", lab(size: 8pt)[$#v$])
    }
    line((X(0), 0), (X(0), 3.1 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    let (mx, mn, tx, tn) = if sg > 0 { (-5 / 16, -1 / 16, [$-5 lambda \/ 16$], [$-lambda \/ 16$]) } else { (-3 / 16, -7 / 16, [$-3 lambda \/ 16$], [$-7 lambda \/ 16$]) }
    line(..range(0, 241).map(i => { let u = -0.8 + 0.8 * i / 240; (X(u), f(u) * sy) }), (X(0.35), 0.5 * sy), stroke: 1.4pt + c.blue)
    for (u, t) in ((mx, tx), (mn, tn)) {
      line((X(u), 0), (X(u), f(u) * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
      line((X(u), 0), (X(u), -0.08), stroke: 0.5pt + c.sub)
      content((if u > -0.1 { X(0) - 0.06 } else { X(u) }, -0.14), anchor: if u > -0.1 { "north-east" } else { "north" }, lab(size: 8pt)[#t])
    }
    if sg > 0 { arr((X(0), -0.2), (X(0), -1.0), color: c.orange, w: 1.2pt, s: 0.5) } else { arr((X(0), -1.0), (X(0), -0.2), color: c.orange, w: 1.2pt, s: 0.5) }
    content((X(0) + 0.1, -0.7), anchor: "west", lab(size: 8pt, fill: c.orange)[#if sg > 0 [$-alpha delta(x)$] else [$+alpha delta(x)$]])
    circle((X(0), 0.5 * sy), radius: 0.06, fill: c.blue, stroke: none)
    content((X(-0.25), 3.25 * sy), anchor: "south", lab(size: 8pt)[#ttl])
  }
  content((-0.82 * sx, 3.25 * sy), anchor: "south", lab(size: 8pt)[$abs(phi)^2$])
})

#solution([7], level: "kihon", title: [縞の位置で、井戸か壁かを見分ける], aim: [反射率が同じ引力と斥力でも、はね返る波の位相がちがうことを、確率密度の縞に直して読み取ること。], fuda: "39-1, 39-6", back: [第1節の来る波とはね返る波の干渉、第6節の傾きのとび])[
  #plan[つなぎの条件で $r$ を求めると、引力と斥力で、大きさが同じで位相だけがちがいます。位相のちがいは、来る波とはね返る波が強め合う場所のちがいです。$r$ を大きさと偏角で書いて $|phi|^2$ を計算すると、縞の位置がそのまま読めます。図は、山と谷と $x = 0$ の値を決めてから描きます。]
  #solve[
    #strong[(1)]　$phi$ がつながるので $1 + r = t$、$phi(0) = t$ です。$m alpha \/ ℏ^2 = k$ なので、傾きのとびの条件は
    $ ii k t - ii k (1 - r) = minus.plus 2 k t $
    です。左辺は、$t = 1 + r$ を入れると $2 ii k r$ です。両辺を $2 ii k$ で割ると、$-1 \/ ii = ii$ なので $r = plus.minus ii t$ です。これと $t = 1 + r$ から $t (1 minus.plus ii) = 1$ となり
    $ t = 1 / (1 minus.plus ii) = (1 plus.minus ii) / 2, quad r = t - 1 = (-1 plus.minus ii) / 2 $
    です（上の符号が引力）。$|r|^2 = (1 + 1) \/ 4 = 1 \/ 2$ で、どちらも半分がはね返ります。
    #kotae[引力で $r = (-1 + ii) \/ 2$、斥力で $r = (-1 - ii) \/ 2$。はね返る割合は、どちらも $1 \/ 2$。]

    #strong[(2)]　$r = |r| ee^(ii theta)$ と書くと、$|r| = 1 \/ sqrt(2)$ です。$r$ の実部は負なので、偏角は、引力で $theta = 135 degree$、斥力で $theta = -135 degree$ です。
    $ |phi|^2 = |ee^(ii k x) + r ee^(-ii k x)|^2 = 1 + |r|^2 + 2 |r| cos(2 k x - theta) $
    に $|r|^2 = 1 \/ 2$、$2 |r| = sqrt(2)$ を入れると、問題文の式になります。山は $3 \/ 2 + sqrt(2) approx 2.91$、谷は $3 \/ 2 - sqrt(2) approx 0.086$ で、どちらの場合も同じです。

    $2 k x$ は、$x = -lambda \/ 2$ で $-360 degree$ なので、$-lambda \/ 16$ ごとに $-45 degree$ 変わります。
    - 引力：$cos$ の中身は、$x = 0$ で $-135 degree$ です。左へ進むと、$-180 degree$ で谷、$-360 degree$ で山になります。$2 k x = -45 degree$、$-225 degree$ なので、谷は $x = -lambda \/ 16$、山は $x = -5 lambda \/ 16$ です。
    - 斥力：$cos$ の中身は、$x = 0$ で $135 degree$ です。左へ進むと、$0 degree$ で山、$-180 degree$ で谷になります。$2 k x = -135 degree$、$-315 degree$ なので、山は $x = -3 lambda \/ 16$、谷は $x = -7 lambda \/ 16$ です。
    $x > 0$ では $|phi|^2 = |t|^2 = 1 \/ 2$ で一定です。$x = 0$ の値も、左の式で $3 \/ 2 - 1 = 1 \/ 2$ となり、つながります（図1）。
    #zu([1], fig-k07, [確率密度。山と谷の高さも、$x > 0$ の値も同じで、縞の位置だけがちがう。$x = 0$ の左で、(a) 引力では増えながら、(b) 斥力では減りながら 0.5 に着く。])
    #kotae[引力：谷が $-lambda \/ 16$、山が $-5 lambda \/ 16$。斥力：山が $-3 lambda \/ 16$、谷が $-7 lambda \/ 16$。\ 図は図1。$x > 0$ はどちらも $1 \/ 2$ で一定。]

    #strong[(3)]　図1 のとおり、引力では増えながら、斥力では減りながら $1 \/ 2$ に着きます。傾きのとびから、理由を考えます。$|phi|^2$ の傾きは、$|phi|^2 = phi^* phi$ を微分した $2 op("Re")(phi^* phi')$ です。すぐ右では $|phi|^2$ が一定なので、傾きは0です。

    すぐ左の $phi'$ は、すぐ右の $phi'$ から、とびの分を引いたものです。引力では、とびが $-2 k phi(0)$ なので $phi'(0^-) = phi'(0^+) + 2 k phi(0)$ です。すると、すぐ左での $|phi|^2$ の傾きは
    $ 0 + 2 op("Re")(phi^*(0) dot 2 k phi(0)) = 4 k |phi(0)|^2 = 2 k > 0 $
    で、増えながら着きます。斥力では、とびの符号が逆なので $-2 k$ で、減りながら着きます。$x = 0$ を過ぎるところで、引力は $phi$ を0に近づく向きに折り、斥力は0から離れる向きに折る、と言えます。
    #kotae[引力では増え、斥力では減る。すぐ右の傾きは0なので、とびの分だけ、引力では左の傾きが正に、斥力では負になる。]
  ]
  #verify(
    limit: [$E$ を0に近づけると、はね返る割合は1に近づきます。引力でも斥力でも $r -> -1$ で、縞は $x = 0$ が谷（値は0）の、固定端の定在波になります。このときは、縞を見ても2つを見分けられません。],
    number: [山と谷の平均は $(2.91 + 0.09) \/ 2 = 1.5$ で、来る波の1と、はね返る波の $1 \/ 2$ の和です。となりの山と谷の間隔は、引力で $4 lambda \/ 16$、斥力でも $4 lambda \/ 16$ で、どちらも縞の間隔 $lambda \/ 2$ の半分です。],
  )
  #pitfall[
    #slip([$r = (-1 + ii) \/ 2$ の偏角を、$tan theta = -1$ から $-45 degree$ とする], [$tan$ が $-1$ の角は2つあります。実部が負なので、第2象限の $135 degree$ です。], [$x = 0$ の確率密度が $3 \/ 2 + sqrt(2) cos 45 degree = 2.5$ となり、右側の $1 \/ 2$ とつながりません。])
    #slip([引力なら粒子が $x = 0$ に集まり、確率密度がそこでいちばん大きいと考える], [束縛状態ではそうなりますが、通り過ぎる粒子では、縞の位置は、来る波とはね返る波の干渉で決まります。], [$x = 0$ の確率密度は $|t|^2$ で、引力でも斥力でも $1 \/ 2$ です。はね返る割合が同じなら、$|t|^2$ も同じです。])
  ]
  #further[はね返る割合だけでは、井戸か壁かはわかりません。けれども、波の位相まで測れば、引力か斥力かがわかります。はね返る波や散らばる波の位相から力の性質を読む考えは、第44巻第9節「部分波展開」で、3次元の散乱に広げます。]
]
