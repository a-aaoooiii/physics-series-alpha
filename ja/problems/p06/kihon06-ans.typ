#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：φ = 45° の瞬間。(a) 速度（大きさ 2Rω、−x の向き）とその成分、(b) 加速度（大きさ 4Rω²、−y の向き）とその成分
#let fig-k06a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.5
  let q = calc.sqrt(0.5)
  let base(ox, name, toC) = {
    let st = (paint: c.sub, thickness: 0.5pt)
    line((ox - 0.45, 0), (ox + 2 * R + 0.55, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -R - 0.15), (ox, R + 0.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 2 * R + 0.6, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox - 0.1, R + 0.75), anchor: "east", lab(size: 8pt, fill: c.sub)[$y$])
    circle((ox + R, 0), radius: R, stroke: (paint: c.ink, thickness: 0.9pt))
    line((ox, 0), (ox + R, R), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    if toC { line((ox + R, 0), (ox + R, R), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted")) }
    arc((ox, 0), start: 0deg, stop: 45deg, radius: 0.42, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
    content((ox + 0.5, 0.17), anchor: "west", lab(size: 8pt)[$45 degree$])
    circle((ox + R, 0), radius: 0.05, fill: c.ink, stroke: none)
    content((ox + R, -0.1), anchor: "north", lab(size: 8.5pt)[C])
    content((ox - 0.08, -0.08), anchor: "north-east", lab(size: 8.5pt)[O])
    content((ox + R, -R - 0.45), anchor: "north", lab(size: 8.5pt, name))
  }
  // (a) 速度
  base(0, [(a) 速度], false)
  let P = (R, R)
  let vl = 1.3
  let k = vl * 0.5
  line(P, (R - k, R - k), stroke: (paint: c.blue, thickness: 0.9pt, dash: "densely-dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  line(P, (R - k, R + k), stroke: (paint: c.blue, thickness: 0.9pt, dash: "densely-dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  arr(P, (R - vl, R), color: c.blue, w: 1.4pt)
  content((R - vl + 0.12, R + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$bold(v)$])
  content((R - k + 0.2, R + k + 0.06), anchor: "west", lab(size: 8pt, fill: c.blue)[$r phi' = sqrt(2) R omega$])
  content((R - k + 0.22, R - k - 0.04), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$r' = -sqrt(2) R omega$])
  circle(P, radius: 0.08, fill: c.ink, stroke: none)
  content((R + 0.1, R + 0.1), anchor: "south-west", lab(size: 8.5pt)[P])
  // (b) 加速度
  let ox = 5.9
  base(ox, [(b) 加速度], true)
  let P2 = (ox + R, R)
  let al = 1.35
  let j = al * 0.5
  line(P2, (ox + R - j, R - j), stroke: (paint: c.red, thickness: 0.9pt, dash: "densely-dashed"), mark: (end: "stealth", fill: c.red, scale: 0.4))
  line(P2, (ox + R + j, R - j), stroke: (paint: c.red, thickness: 0.9pt, dash: "densely-dashed"), mark: (end: "stealth", fill: c.red, scale: 0.4))
  arr(P2, (ox + R, R - al), color: c.red, w: 1.4pt)
  content((ox + R + 0.1, R - al + 0.1), anchor: "west", lab(size: 8.5pt, fill: c.red)[$bold(a)$])
  circle(P2, radius: 0.08, fill: c.ink, stroke: none)
  content((ox + R + 0.1, R + 0.1), anchor: "south-west", lab(size: 8.5pt)[P])
})

#solution([6], level: "kihon", title: [円の上の点を原点にとると], aim: [極座標の速度と加速度の式を、$r$ も $phi$ も変わる運動に使い、直交座標で見た姿と一致させること。], fuda: "6-4", back: [第4節の極座標の速度と加速度])[
  #plan[速度は $r' bold(e)_r + r phi' bold(e)_phi$、加速度は $(r'' - r phi'^2) bold(e)_r + (2 r' phi' + r phi'') bold(e)_phi$ です。$r$ と $phi$ を時刻で微分して、これに入れます。$bold(e)_r$ と $bold(e)_phi$ は直交するので、大きさは三平方の定理で求まります。(3) では、直交座標に直して、道筋がどんな曲線かを見ます。]
  #solve[
    #strong[(1)]　$r = 2 R cos omega t$ と $phi = omega t$ を時刻で微分すると、$r' = -2 R omega sin omega t$、$phi' = omega$ です。速度の成分は
    $ r' = -2 R omega sin omega t, quad r phi' = 2 R omega cos omega t $
    です。2つの成分は直交する向きなので、速さは
    $ sqrt(r'^2 + (r phi')^2) = 2 R omega sqrt(sin^2 omega t + cos^2 omega t) = 2 R omega $
    で、時刻によりません。
    #kotae[$bold(e)_r$ 成分 $-2 R omega sin omega t$、$bold(e)_phi$ 成分 $2 R omega cos omega t$。速さは一定の $2 R omega$。]

    #strong[(2)]　もう1回微分すると、$r'' = -2 R omega^2 cos omega t$、$phi'' = 0$ です。$bold(e)_r$ 成分は
    $ r'' - r phi'^2 = -2 R omega^2 cos omega t - 2 R omega^2 cos omega t = -4 R omega^2 cos omega t $
    です。1つ目は、O からの距離の変わり方から出る項で、2つ目は、O のまわりを回っていることから出る項です。$bold(e)_phi$ 成分は
    $ 2 r' phi' + r phi'' = 2 times (-2 R omega sin omega t) times omega + 0 = -4 R omega^2 sin omega t $
    です。加速度の大きさは、2つの成分の2乗を足して、平方根をとったものです。$cos^2 omega t + sin^2 omega t = 1$ なので、大きさは $4 R omega^2$ で、やはり時刻によりません。

    O を中心とする中心力なら、加速度の $bold(e)_phi$ 成分は、いつも0のはずです。上の $bold(e)_phi$ 成分は、$t = 0$ のときのほかは0ではないので、中心力ではありません。$r^2 phi' = 4 R^2 omega cos^2 omega t$ が一定でないことからも、同じことがわかります。
    #kotae[$bold(e)_r$ 成分 $-4 R omega^2 cos omega t$、$bold(e)_phi$ 成分 $-4 R omega^2 sin omega t$、大きさ $4 R omega^2$。\ $bold(e)_phi$ 成分があるので、O を中心とする中心力ではない。]

    #strong[(3)]　$x = r cos phi$ と $y = r sin phi$ に、$r$ と $phi$ の式を入れます。2倍角の公式から、$2 cos^2 omega t$ は $1 + cos 2 omega t$ に、$2 sin omega t cos omega t$ は $sin 2 omega t$ に直せるので、次のようになります。
    $ x = 2 R cos^2 omega t = R + R cos 2 omega t, quad y = 2 R cos omega t sin omega t = R sin 2 omega t $
    これから $(x - R)^2 + y^2 = R^2 (cos^2 2 omega t + sin^2 2 omega t) = R^2$ なので、道筋は C$(R, 0)$ を中心とする半径 $R$ の円です。C から P への向きの角は $2 omega t$ なので、P は C のまわりを、一定の角速度 $2 omega$ で回っています。

    $phi = omega t = 45 degree$ のとき、$r = 2 R cos 45 degree = sqrt(2) R$ で、P は $(R, R)$、つまり C の真上にいます。速度の成分は $r' = -sqrt(2) R omega$ と $r phi' = sqrt(2) R omega$ です。大きさの等しい、O へ向かう矢印と、それを時計回りに $90 degree$ 回した矢印を合わせると、速度は $-x$ の向きになります（図1の (a)）。

    加速度の成分は、どちらも $-2 sqrt(2) R omega^2$ です。O へ向かう矢印と、$-bold(e)_phi$ の向き（右下）の矢印を合わせると、加速度は $-y$ の向き、つまり真下の C を向きます（図1の (b)）。
    #zu([1], fig-k06a, [$phi = 45 degree$ の瞬間の、(a) 速度（青）と、(b) 加速度（赤）。破線の矢印は $bold(e)_r$ 成分と $bold(e)_phi$ 成分。加速度は、原点 O ではなく円の中心 C を向く。])
    #kotae[$(x - R)^2 + y^2 = R^2$。$phi = 45 degree$ の図は図1（加速度は C を向く）。\ C のまわりの角速度は $omega$ の2倍。]
  ]
  #verify(
    number: [C のまわりの等速円運動とみると、速さは $R times 2 omega = 2 R omega$、加速度は中心向きに $R (2 omega)^2 = 4 R omega^2$ です。極座標で求めた (1)、(2) の値と一致します。],
    other: [$t = 0$ では、P は円の右端 $(2 R, 0)$ にいて、$bold(e)_r$ は $x$ の向き、$bold(e)_phi$ は $y$ の向きです。速度は真上へ $2 R omega$、加速度は左の C へ向かって $4 R omega^2$ となり、円運動と合います。],
  )
  #pitfall[
    - 加速度の $bold(e)_r$ 成分を $r''$ だけとする→$bold(e)_r$ の向きも時刻とともに変わるので、$-r phi'^2$ が要ります。→$t = 0$ での加速度が $2 R omega^2$ となり、等速円運動の $R (2 omega)^2 = 4 R omega^2$ の半分になるので、気づけます。
    - 「$phi = omega t$ だから、円の中心のまわりの角速度も $omega$」→$phi$ は、C からではなく O から見た角です。→加速度が $R omega^2$ となり、(2) の $4 R omega^2$ の4分の1になってしまいます。
  ]
  #further[C から見た角が O から見た角の2倍になるのは、「中心角は円周角の2倍」という定理そのものです。原点をどこにとっても加速度の矢印は同じで、変わるのは成分だけです。どんな座標でも同じ手順で運動方程式を作る方法は、第12巻第6節「ラグランジュ方程式を使う」で学びます。]
]
