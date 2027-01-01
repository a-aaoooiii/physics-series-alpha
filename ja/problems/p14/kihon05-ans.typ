#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：m = 1、ω = 2、E = 1 の単位での軌道。(a) (q, p) の楕円（横の半径 1/√2、縦の半径 √2）、(b) (Q, P) の円（半径 1）。
// 青い点は時刻0、橙の点は ωt = 60° の状態（どちらの平面でも同じ状態）
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.15
  let st = (paint: c.sub, thickness: 0.5pt)
  let cc = calc.sqrt(2)
  let u0 = 20deg
  let u1 = 80deg
  let pane(ox, a, b, xl, yl, ttl, xr) = {
    line((ox - xr * s, 0), (ox + xr * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.65 * s), (ox, 1.75 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + xr * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
    content((ox, 1.75 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
    curve(u => (ox + a * calc.sin(u) * s, b * calc.cos(u) * s), 0, 2 * calc.pi, n: 140, stroke: (paint: c.blue, thickness: 1.2pt))
    // 向き
    arr((ox + a * calc.sin(128deg) * s, b * calc.cos(128deg) * s), (ox + a * calc.sin(136deg) * s, b * calc.cos(136deg) * s), color: c.blue, w: 1.2pt, s: 0.5)
    arr((ox + a * calc.sin(308deg) * s, b * calc.cos(308deg) * s), (ox + a * calc.sin(316deg) * s, b * calc.cos(316deg) * s), color: c.blue, w: 1.2pt, s: 0.5)
    content((ox, -1.8 * s), anchor: "north", lab(size: 8.5pt, ttl))
  }
  pane(0, 1 / cc, cc, [$q$], [$p$], [(a) $(q, p)$ の平面], 1.25)
  pane(5.4, 1.0, 1.0, [$Q$], [$P$], [(b) $(Q, P)$ の平面], 1.5)
  // 状態
  let pt(ox, a, b, u) = (ox + a * calc.sin(u) * s, b * calc.cos(u) * s)
  for (ox, a, b) in ((0, 1 / cc, cc), (5.4, 1.0, 1.0)) {
    line((ox, 0), pt(ox, a, b, u0), stroke: (paint: c.sub, thickness: 0.6pt))
    line((ox, 0), pt(ox, a, b, u1), stroke: (paint: c.sub, thickness: 0.6pt))
    circle(pt(ox, a, b, u0), radius: 0.075, fill: c.blue, stroke: none)
    circle(pt(ox, a, b, u1), radius: 0.075, fill: c.orange, stroke: none)
  }
  curve(u => (5.4 + 0.42 * calc.sin(u) * s, 0.42 * calc.cos(u) * s), 20 * calc.pi / 180, 80 * calc.pi / 180, n: 30, stroke: (paint: c.ink, thickness: 0.7pt))
  content((5.4 + 0.6 * calc.sin(50deg) * s, 0.6 * calc.cos(50deg) * s), lab(size: 8pt)[$omega t$])
  let l0 = pt(5.4, 1.0, 1.0, u0)
  let l1 = pt(5.4, 1.0, 1.0, u1)
  content((l0.at(0) + 0.08, l0.at(1) + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.blue)[時刻0])
  content((l1.at(0) + 0.12, l1.at(1) + 0.12), anchor: "west", lab(size: 8pt, fill: c.orange)[時刻 $t$])
  let k0 = pt(0, 1 / cc, cc, u0)
  let k1 = pt(0, 1 / cc, cc, u1)
  content((k0.at(0) + 0.1, k0.at(1) + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.blue)[時刻0])
  content((k1.at(0) + 0.12, k1.at(1) + 0.12), anchor: "west", lab(size: 8pt, fill: c.orange)[時刻 $t$])
  // 半径
  content((-0.08, -cc * s - 0.02), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$-1.41$])
  content((-s / cc - 0.06, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$-0.71$])
  content((5.4 - 0.08, -s - 0.02), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$-1$])
  content((5.4 - s - 0.06, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$-1$])
})

#solution([5], level: "kihon", title: [楕円を、面積を変えずに円にする], aim: [縮尺を変えるだけの正準変換で単振動の軌道を円に直し、時間の進みを「円の上の回転」として見ること。], fuda: "14-5, 14-3", back: [第5節の「1自由度の正準変換の判定」、第3節の単振動の楕円])[
  #plan[片方を $c$ 倍にのばし、もう片方を $1 \/ c$ に縮めるので、面積は変わりません。これを ${Q, P} = 1$ で確かめます。$c$ は、$Q^2$ の係数と $P^2$ の係数が等しいという条件から決めます。(3) は、$Q(t)$ と $P(t)$ の候補の式を時刻で微分して、正準方程式を満たすことを見せます。]
  #solve[
    #strong[(1)]　$Q = c q$ は $p$ を、$P = p \/ c$ は $q$ を含まないので
    $ {Q, P} = (partial Q) / (partial q) (partial P) / (partial p) - (partial Q) / (partial p) (partial P) / (partial q) = c dot 1 / c - 0 = 1 $
    です。$c$ の値によらず、正準変換です。この変換は時刻を含まないので、新しいハミルトニアンは、$H$ を $Q$ と $P$ で書いたものです。

    $q = Q \/ c$、$p = c P$ を入れます。
    $ H = c^2 / (2 m) P^2 + (m omega^2) / (2 c^2) Q^2 $
    2つの係数が等しいのは $c^2 \/ (2 m) = m omega^2 \/ (2 c^2)$、つまり $c^4 = m^2 omega^2$ のときです。$c > 0$ なので $c = sqrt(m omega)$ で、係数はどちらも $omega \/ 2$ になります。
    $ H = omega / 2 (P^2 + Q^2) $
    #kotae[${Q, P} = 1$ なので、どんな $c$ でも正準変換。$c = sqrt(m omega)$ で、$H = (omega \/ 2)(P^2 + Q^2)$。]

    #strong[(2)]　$H = E$ は $P^2 + Q^2 = 2 E \/ omega$ なので、半径 $sqrt(2 E \/ omega)$ の円です。面積は $pi dot 2 E \/ omega = 2 pi E \/ omega$ です。

    $(q, p)$ の平面では、$H = E$ は楕円です。$p = 0$ とすると横の半径 $sqrt(2 E \/ (m omega^2))$、$q = 0$ とすると縦の半径 $sqrt(2 m E)$ がわかります。面積は、2つの半径の積に $pi$ をかけたものです。
    $ pi sqrt((2 E) / (m omega^2)) sqrt(2 m E) = (2 pi E) / omega $
    2つの面積は同じです。横に $c$ 倍、縦に $1 \/ c$ 倍にしたので、形は変わっても、面積は変わりません。

    $m = 1$、$omega = 2$、$E = 1$ では $c = sqrt(2)$ です。楕円の半径は、横が $1 \/ sqrt(2) approx 0.71$、縦が $sqrt(2) approx 1.41$ で、円の半径は1です。面積はどちらも $pi$ です（図1）。
    #zu([1], fig-k05, [$m = 1$、$omega = 2$、$E = 1$ の単位での軌道。(a) $(q, p)$ の平面の楕円。(b) $(Q, P)$ の平面の円。青と橙の点は、2つの平面で同じ状態を表す。])
    #kotae[半径 $sqrt(2 E \/ omega)$ の円。面積は、どちらの平面でも $2 pi E \/ omega$。]

    #strong[(3)]　$Q'$、$P'$ を $Q$ と $P$ の関数とみて、括弧を計算します。
    $ {Q', P'} = cos alpha dot cos alpha - sin alpha dot (-sin alpha) = cos^2 alpha + sin^2 alpha = 1 $
    したがって、正準変換です。また、2乗して足すと、$2 Q P sin alpha cos alpha$ の項が打ち消し合います。
    $ Q'^2 + P'^2 = (Q^2 + P^2)(cos^2 alpha + sin^2 alpha) = Q^2 + P^2 $
    $H$ は $P^2 + Q^2$ だけで決まるので、値は変わりません。

    次に、時間の進みを調べます。$H = (omega \/ 2)(P^2 + Q^2)$ の正準方程式は、$dot(Q) = omega P$、$dot(P) = -omega Q$ です。時刻0の値を $(Q, P)$ として、次の式を考えます。
    $ Q(t) = Q cos omega t + P sin omega t, quad P(t) = -Q sin omega t + P cos omega t $
    時刻で微分すると
    $ dot(Q)(t) = omega (-Q sin omega t + P cos omega t) = omega P(t) $
    $ dot(P)(t) = -omega (Q cos omega t + P sin omega t) = -omega Q(t) $
    で、正準方程式を満たします。$t = 0$ では $(Q, P)$ に一致します。はじめの状態から出発する運動はただ1つなので、これが求める運動です。そして、この式は、$alpha = omega t$ とした $(Q', P')$ そのものです。
    #kotae[${Q', P'} = 1$、$Q'^2 + P'^2 = Q^2 + P^2$。\ 時間が $t$ だけ進むことは、$(Q, P)$ の平面を時計回りに角 $omega t$ だけ回すことと同じ。]
  ]
  #verify(
    unit: [$Q^2 = m omega q^2$ の単位は $"kg" dot "m"^2\/"s"$、つまり J·s です。$P^2 = p^2 \/ (m omega)$ も同じ単位なので、足せます。$omega$ をかけると J になります。],
    limit: [$t = 2 pi \/ omega$ とすると、$alpha = 2 pi$ で、もとの点に戻ります。単振動の周期と合います。],
    number: [4分の1周期（$alpha = pi \/ 2$）では $Q' = P$、$P' = -Q$ です。$(Q, P) = (0, 1)$ は $(1, 0)$ に移ります。まん中を右向きに通った物体が、4分の1周期あとに右の端で止まることに合います。],
  )
  #pitfall[
    #slip([$q$ だけをのばして $Q = m omega q$、$P = p$ とし、$H = (P^2 + Q^2) \/ (2 m)$ とする], [軌道は円になりますが、${Q, P} = m omega$ で、1ではありません。正準変換でないので、この $H$ から正準方程式を作れません。], [作ると $dot(Q) = P \/ m$、$dot(P) = -Q \/ m$ で、角速度が $1 \/ m$ になります。$m = 1$、$omega = 2$ では1周の時間が $2 pi$ になり、正しい周期 $pi$ と合いません。])
    #slip([(3) の回転を、反時計回りとする], [上半分（$P > 0$）では $dot(Q) = omega P > 0$ なので、点は右へ進みます。], [$P > 0$、$Q = 0$ の点の少しあとの $Q$ の符号を調べます。反時計回りだと $Q < 0$ になり、右向きの運動量をもつ物体が左へ動くことになります。])
  ]
  #further[4分の1周期ごとに $Q' = P$、$P' = -Q$ と、座標と運動量の役目が入れかわります。単振動では、どちらを「座標」と呼ぶかに、本質的な違いはありません。量子力学でも、この2つを対等に組み合わせて単振動を解きます（第40巻第9節「生成消滅演算子」）。]
]
