#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：Γ = 2πQ の流線。(a) z 平面のらせん r = r0 e^{−θ/2π}、(b) ζ = log z の平面の平行な直線（横と縦は同じ縮尺）
#let fig-k04 = {
  let R = 2.1
  let sp(t0) = t => { let r = R * calc.exp(-(t - t0) / (2 * calc.pi)); (r * calc.cos(t * 1rad), r * calc.sin(t * 1rad)) }
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    axes2(r: 2.3, pad: 0.1, xl: [$x$], yl: [$y$])
    circle((0, 0), radius: R, stroke: (paint: c.line, thickness: 0.7pt, dash: "dotted"))
    let f = sp(0)
    let g = sp(calc.pi)
    // 橙は (b) と同じく、θ = 2π（つまり θ = 0）で r = r0 e^{−1/2} のところから描く
    curve(g, 2 * calc.pi, 7 * calc.pi, n: 200, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
    curve(f, 0, 7 * calc.pi, n: 220, stroke: (paint: c.blue, thickness: 1.3pt))
    for t in (0.9, 2.6, 4.4, 7.4) { arr(f(t - 0.02), f(t + 0.06), color: c.blue, w: 1.3pt, s: 0.6) }
    for t in (7.9, 10.4) { arr(g(t - 0.02), g(t + 0.06), color: c.orange, w: 1.0pt, s: 0.55) }
    circle((R, 0), radius: 0.05, fill: c.ink, stroke: none)
    circle((R / calc.e, 0), radius: 0.05, fill: c.ink, stroke: none)
    content((R + 0.04, -0.08), anchor: "north-west", lab(size: 8pt)[$r_0$])
    content((1.0, -0.62), anchor: "north-west", box(fill: white, inset: 1pt, lab(size: 8pt)[$r_0 \/ ee$]))
    line((1.08, -0.62), (R / calc.e + 0.03, -0.06), stroke: (paint: c.sub, thickness: 0.4pt))
  })
  let u = 0.56
  let pb = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let st = (paint: c.sub, thickness: 0.5pt)
    line((-1.75, 0), (1.55, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((-1.6, -0.25), (-1.6, 4.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((1.6, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$ln r$])
    content((-1.6, 4.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$theta$])
    let H = 2 * calc.pi * u
    line((-1.6, H), (1.3, H), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
    content((-1.68, H), anchor: "east", lab(size: 8pt)[$2 pi$])
    // (a) と同じ2本。細い線は2周目（θ から 2π を引いて描く）。橙は θ = −π で r0 を通るので、θ = 0 では ln r0 − 1/2
    for (x0, col, d, w) in ((1.1, c.blue, "solid", 1.3pt), (1.1 - 0.5 * u, c.orange, "dashed", 1.3pt), (1.1 - u, c.blue, "solid", 0.6pt), (1.1 - 1.5 * u, c.orange, "dashed", 0.6pt)) {
      line((x0, 0), (x0 - u, H), stroke: (paint: col, thickness: w, dash: d))
      arr((x0 - 0.5 * u, 0.5 * H), (x0 - 0.53 * u, 0.53 * H), color: col, w: 0.9pt, s: 0.55)
    }
    line((1.1, 0), (1.1, -0.06), stroke: st)
    line((1.1 - u, 0), (1.1 - u, -0.06), stroke: st)
        content((1.1, -0.1), anchor: "north", lab(size: 8pt)[$ln r_0$])
    content((0.36, -0.42), anchor: "north", lab(size: 8pt)[$ln r_0 - 1$])
    line((0.5, -0.4), (1.1 - u, -0.08), stroke: (paint: c.sub, thickness: 0.4pt))
  })
  grid(columns: 2, column-gutter: 14mm, row-gutter: 4pt, align: center + bottom,
    pa, pb,
    text(size: 8.5pt)[(a) $z$ 平面], text(size: 8.5pt)[(b) $zeta = log z$ の平面])
}

#solution([4], level: "kihon", title: [排水口に吸い込まれる渦], aim: [複素ポテンシャル1つから、流れの向き・流線・流れに乗った点の動きを順に読むこと。], fuda: "25-4, 25-5", back: [第4節の複素ポテンシャルと湧き出し・渦、第5節の対数関数])[
  #plan[流速は $Phi$ の微分から、流線は $Phi$ の虚部から出します。$z = r ee^(ii theta)$ と書くと、向き $ee^(ii theta)$ をくくり出すだけで、中心へ向かう成分と回る成分に分かれます。(4) は、半径の変わる速さが $r$ だけで決まるので、$r^2$ の時間変化を見ると1行で積分できます。]
  #solve[
    #strong[(1)]　$log z$ の導関数は $1 \/ z$ なので
    $ F_x - ii F_y = -(Q + ii Gamma) / (2 pi z) = -(Q + ii Gamma) / (2 pi r) ee^(-ii theta) $
    です。流速の矢印は、この共役 $F_x + ii F_y$ です。$ii$ の符号を変えて
    $ F_x + ii F_y = (-Q + ii Gamma) / (2 pi r) ee^(ii theta) = -Q / (2 pi r) ee^(ii theta) + Gamma / (2 pi r) ii ee^(ii theta) $
    となります。$ee^(ii theta)$ は原点から離れる向き、$ii ee^(ii theta)$ は反時計回りの向きです。だから流速は、中心へ向かう成分 $Q \/ (2 pi r)$ と、反時計回りの成分 $Gamma \/ (2 pi r)$ に分かれます。

    2つの成分の向きは直角なので、流速の大きさは $sqrt(Q^2 + Gamma^2) \/ (2 pi r)$ です。流れの向きと、中心へ向かう向きのなす角の正接は、2つの成分の比をとって $Gamma \/ Q$ です。$r$ も $theta$ も残らないので、原点以外のどこでも同じです。
    #kotae[流速の大きさは $sqrt(Q^2 + Gamma^2) \/ (2 pi r)$。角の正接は $Gamma \/ Q$ で、どこでも同じ。]

    #strong[(2)]　$log z = ln r + ii theta$ を入れて、$Phi$ の虚部をとります。
    $ (Q + ii Gamma)(ln r + ii theta) = (Q ln r - Gamma theta) + ii (Gamma ln r + Q theta) $
    なので、$psi = -(Gamma ln r + Q theta) \/ (2 pi)$ です。流線の上では $Gamma ln r + Q theta$ が一定で、点 $(r_0, theta_0)$ での値と等しいとおくと
    $ Gamma ln r + Q theta = Gamma ln r_0 + Q theta_0, quad "つまり" quad ln r / r_0 = -Q / Gamma (theta - theta_0) $
    です。両辺の指数をとると、問題文の式になります。$theta$ が増えるほど $r$ が小さくなるので、反時計回りに回りながら中心に近づくらせんです。

    $Gamma = 2 pi Q$ のときは、1周で $theta - theta_0 = 2 pi$ 増えるので、指数は $-2 pi Q \/ (2 pi Q) = -1$ となり、$r$ は $1 \/ ee$ 倍になります（図1(a)）。
    #kotae[$psi$ が一定から、問題文の式になる。$Gamma = 2 pi Q$ なら、1周ごとに $1 \/ ee$ 倍（約0.37）。]

    #zu([1], fig-k04, [$Gamma = 2 pi Q$ の流線。(a) 1周ごとに $r$ が $1 \/ ee$ 倍になるらせん（2本）。(b) $zeta = log z$ の平面では、どの流線も同じ傾きの直線になる（細い線は、2周目を $2 pi$ だけ下げて描いたもの）。])

    #strong[(3)]　$zeta = ln r + ii theta$ なので、横軸は $ln r$、縦軸は $theta$ です。流線の上では $Gamma ln r + Q theta$ が一定で、これは横と縦の座標の1次式なので、流線は直線になります。定数だけが違うので、どの流線も平行になります（図1(b)）。

    中心へ向かう向きは、$theta$ が一定で $ln r$ が減る向きなので、$zeta$ の平面では、いつも左向きです。平行な直線が左向きとなす角は、どこでも同じです。$log z$ の導関数 $1 \/ z$ は0にならず、すぐそばでは「回転と拡大」としてはたらくので、角はもとの平面でも同じ大きさです。だから、らせんと中心への向きのなす角も、どこでも同じです。
    #kotae[傾きの等しい、平行な直線。左向き（中心への向き）となす角がどこでも同じなので、$z$ 平面でも角が一定になる。]

    #strong[(4)]　流れに乗った点の $r$ は、(1) の、中心へ向かう成分の速さで小さくなります。
    $ (dif r) / (dif t) = -Q / (2 pi r) $
    両辺に $2 r$ をかけると、左辺は $r^2$ の時間微分になり、右辺から $r$ が消えます。
    $ (dif (r^2)) / (dif t) = -Q / pi, quad r^2 = r_0^2 - (Q t) / pi $
    $r = 0$ になるのは $t = pi r_0^2 \/ Q$ のときです。$pi r_0^2$ は半径 $r_0$ の円の面積で、奥行き1あたりの水の量です。水は縮まないので、円の中の水がすべて吸い込まれるまでに、（円の面積）÷（毎秒吸い込む量）だけかかります。円の縁にあった水が着くのは、ちょうどそのときです。

    回った角は、(2) の式から $theta - theta_0 = (Gamma \/ Q) ln(r_0 \/ r)$ です。$r -> 0$ で限りなく大きくなるので、有限の時間に、限りなく多く回ります。中心のごく近くで、速さ $sqrt(Q^2 + Gamma^2) \/ (2 pi r)$ が限りなく大きくなるためです。これは、排水口を1点にした理想化から来ています。
    #kotae[$r^2 = r_0^2 - Q t \/ pi$、中心に着くまでの時間は $pi r_0^2 \/ Q$ で、円の面積を、吸い込む量で割ったもの。回る回数は、限りなく多い。]
  ]
  #verify(
    unit: [$pi r_0^2$ は m#super[2]、$Q$ は m#super[2]/s なので、$pi r_0^2 \/ Q$ は時間（s）です。$Gamma \/ Q$ は単位のない数で、正接として読めます。],
    limit: [$Gamma -> 0$ では正接が0で、流れはまっすぐ中心へ向かいます。着くまでの時間は $Gamma$ によらないので、変わりません。$Q -> 0$ では $r = r_0$ のままの円で、渦だけの流れに戻り、中心に着くまでの時間は限りなく長くなります。],
  )
  #pitfall[
    #slip([$Phi$ の#strong[実部]が一定の曲線を、流線とする], [流線は虚部 $psi$ が一定の曲線です。実部が一定の曲線は等ポテンシャル線で、流線と直角に交わります。], [$r = r_0 ee^((Gamma \/ Q)(theta - theta_0))$ となり、反時計回りに回るほど中心から離れます。吸い込みの流れと合いません。])
    #slip([着くまでの時間を、はじめの速さで割って $r_0 div (Q \/ 2 pi r_0) = 2 pi r_0^2 \/ Q$ とする], [中心に近づくほど速くなるので、はじめの速さのままではありません。], [円の面積を吸い込む量で割った時間の2倍になります。円の中にない水まで吸い込むことになり、量が合いません。])
    #slip([「限りなく多く回るのだから、限りなく時間がかかる」とする], [1周にかかる時間は、中心に近いほど短くなります。$Gamma = 2 pi Q$ なら $r^2$ が1周で $1 \/ ee^2$ 倍になるので、1周の時間も、毎回 $1 \/ ee^2$ 倍です。], [比が1より小さい等比級数なので、足しても有限です。])
  ]
  #further[実際の排水口には大きさがあります。$Gamma = 2 pi Q$ で、排水口の半径が $r_0$ の $1 \/ 20$ なら、着くまでに回る回数は $ln 20 approx 3.0$ 回です。]
]
