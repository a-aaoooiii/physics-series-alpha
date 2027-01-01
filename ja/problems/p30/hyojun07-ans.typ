#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：単位 c²/g。O = (0, −1)。A：x + 1 = cosh φ、ct = sinh φ。B：半径 1.25 の双曲線（L = c²/(4g)）。
// 同時の線：O を通り、傾き tanh φ（φ = 0、0.5、1）。光の線（灰の点線）は傾き1
#let fig-hyp = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 3.1
  let st = (paint: c.sub, thickness: 0.5pt)
  let P(x, ct) = (x * s, ct * s)
  line(P(-1.12, 0), P(1.55, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, -0.1), P(0, 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.55 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x \/ (c^2 \/ g)$])
  content((0, 1.75 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t \/ (c^2 \/ g)$])
  for k in (0.5, 1) {
    line((k * s, -0.05), (k * s, 0.05), stroke: st)
    content((k * s, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in (0.5, 1, 1.5) {
    line((-0.05, k * s), (0.05, k * s), stroke: st)
    content((-0.1, k * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  // 光の線
  line(P(-1, 0), P(0.72, 1.72), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  content(P(0.70, 1.74), anchor: "south", lab(size: 8pt, fill: c.sub)[光])
  // 同時の線
  for (ph, xe, tx) in ((0.0, 1.45, none), (0.5, 1.32, [$0.5$]), (1.0, 1.24, [$1$])) {
    let m = calc.tanh(ph)
    line(P(-1, 0), P(xe, m * (xe + 1)), stroke: (paint: c.green, thickness: 1.0pt, dash: "dashed"))
    if tx != none { content((xe * s + 0.06, m * (xe + 1) * s), anchor: "west", lab(size: 8pt, fill: c.green)[$g tau \/ c =$ #tx]) }
  }
  content((1.06 * s, 0.07), anchor: "south", lab(size: 8pt, fill: c.green)[$g tau \/ c = 0$])
  // 世界線
  curve(ph => P(calc.cosh(ph) - 1, calc.sinh(ph)), 0, 1.29, stroke: 1.6pt + c.blue)
  curve(ph => P(1.25 * calc.cosh(ph) - 1, 1.25 * calc.sinh(ph)), 0, 1.09, stroke: 1.6pt + c.orange)
  content(P(calc.cosh(1.29) - 1, calc.sinh(1.29) + 0.02), anchor: "south", lab(size: 8.5pt, fill: c.blue)[A])
  content(P(1.25 * calc.cosh(1.09) - 1 + 0.02, 1.25 * calc.sinh(1.09) + 0.02), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[B])
  // 点
  for ph in (0.0, 0.5, 1.0) {
    circle(P(calc.cosh(ph) - 1, calc.sinh(ph)), radius: 0.06, fill: c.blue, stroke: none)
    circle(P(1.25 * calc.cosh(ph) - 1, 1.25 * calc.sinh(ph)), radius: 0.06, fill: c.orange, stroke: none)
  }
  circle(P(-1, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((-1 * s, -0.14), anchor: "north", lab(size: 8.5pt)[O $(x = -c^2 \/ g)$])
})

#solution([7], level: "hyojun", title: [双曲線は、時空の円：長い船の前とうしろ], aim: [4元ベクトルの「直交」から、加速し続ける船の同時の線を読むこと。円運動との対応から、長い船の前とうしろで感じる加速度の違いを説明すること。], fuda: "30-1, 30-5, 29-5", back: [第1節の不変な内積、第5節の双曲線運動、第29巻第5節の時空図と同時の線])[
  #plan[
    原点を O に移すと、双曲線の式から $-1$ が消えて、$cosh$ と $sinh$ だけの形になります。円の $(r cos theta, r sin theta)$ とそっくりなので、円運動で成り立つ式を、内積の式に写して確かめます。

    鍵は $X_mu U^mu = 0$ です。円では「半径と速度が直角」という式ですが、時空では「その矢印の両端が、船 A の系で同じ時刻に起きる」という意味になります。(5) と (6) は、この読みかえだけで解けます。
  ]
  #solve[
    #strong[(1)]　O から船 A への矢印は、座標の差なので
    $ X^mu = (c t - 0, x + c^2 / g) = c^2 / g (sinh phi, cosh phi) $
    です。内積は、時間成分にマイナスをつけて足します。
    $ X_mu X^mu = (c^2 / g)^2 (-sinh^2 phi + cosh^2 phi) = (c^2 / g)^2 $
    $ X_mu U^mu = c^3 / g (-sinh phi cosh phi + cosh phi sinh phi) = 0 $

    $U^mu$ の微分では、$dif phi \/ upright(d) tau = g \/ c$ を使います。
    $ (dif U^mu) / (dif tau) = c times g / c (sinh phi, cosh phi) = g (sinh phi, cosh phi) = g^2 / c^2 X^mu $
    最後は、$(sinh phi, cosh phi) = (g \/ c^2) X^mu$ と置きかえました。
    #kotae[$X^mu = (c^2 \/ g)(sinh phi, cosh phi)$。$cosh^2 phi - sinh^2 phi = 1$ と、$dif phi \/ upright(d) tau = g \/ c$ から3つの式が出る。]

    #strong[(2)]　並べると、次のようになります。
    #table(
      columns: (1.35fr, 1fr, 1.15fr),
      stroke: none,
      inset: (x: 8pt, y: 6pt),
      align: (left + horizon, center + horizon, center + horizon),
      fill: (_, y) => if y == 0 { c.gray-l } else { none },
      table.header([意味], [等速円運動], [双曲線運動]),
      [中心から同じ「距離」にいる], [$bold(r) dot bold(r) = r^2$], [$X_mu X^mu = (c^2 \/ g)^2$],
      [速度は、中心からの矢印に直交する], [$bold(r) dot bold(v) = 0$], [$X_mu U^mu = 0$],
      [加速度は、中心からの矢印に比例する], [$bold(a) = -omega^2 bold(r)$], [$dif U^mu \/ upright(d) tau = (g^2 \/ c^2) X^mu$],
    )
    似ていないところは、たとえば次の2つです。
    - 加速度の符号が逆です。円運動では中心へ向かいますが、双曲線運動では O から離れる向きです。
    - 円運動は1周してもとの場所に戻りますが、双曲線運動は、同じところに2度と戻りません。$cos$ と $sin$ がくり返すのに対して、$cosh$ と $sinh$ は増え続けるからです。
    #kotae[表のとおり。違いは、加速度の符号（中心へ向かうか、O から離れるか）と、もとの場所に戻るかどうか。]

    #strong[(3)]　船 A が止まって見える系では、$U^mu = (c, 0)$ です。船 A の位置から、あるできごとへの矢印を $D^mu$ とすると、この系での内積は $D_mu U^mu = -c D^0$ です。したがって
    $ D_mu U^mu = 0 quad "と" quad D^0 = 0 $
    は同じ意味です。$D^0 = 0$ は、その系で船 A と同じ時刻に起きることを表します。内積はどの系でも同じなので、「$D_mu U^mu = 0$ を満たすできごと」が、船 A の同時の線です。

    船 A から O への矢印は $-X^mu$ です。(1) から、いつでも $-X_mu U^mu = 0$ なので、O は、どの瞬間の同時の線の上にもあります。

    船 A の系では $X^mu$ の時間成分が0なので、$X_mu X^mu$ は、O までの距離の2乗です。(1) から、距離はいつも $c^2 \/ g$ です。
    #kotae[$X_mu U^mu = 0$ は、O と船 A が、船 A の系で同じ時刻だという意味だから。\ O までの距離は、いつも $c^2 \/ g$。]

    #strong[(4)]　同時の線は、O と船 A を結ぶ直線です。傾きは、$X^mu$ の時間成分と $x$ 成分の比から
    $ (c t) / (x + c^2 \/ g) = (sinh phi) / (cosh phi) = tanh phi $
    で、0、0.46、0.76 です。O から、この傾きの直線を3本ひきます（図1）。船 A の印は、双曲線との交点です。$phi = 0.5$ では $(x, c t) = (0.13, 0.52)$、$phi = 1$ では $(0.54, 1.18)$（単位は $c^2 \/ g$）です。
    #zu([1], fig-hyp, [船 A の世界線（青）と、$g tau \/ c = 0$、0.5、1 の同時の線（緑の破線）。3本とも O を通る。橙は、(5) の船 B の世界線（$L = c^2 \/ (4 g)$ の場合）。どの同時の線の上でも、船 B は、船 A の系で測って $L$ だけ前にいる。灰色の点線は光の世界線。])
    #kotae[O を通る、傾き 0、0.46、0.76 の3本の直線（図1）。]

    #strong[(5)]　船 A の系で「同じ時刻に $L$ だけ前」にあるできごとは、同時の線の上で、O とは反対側に $L$ 進んだところです。船 A は O から $c^2 \/ g$ のところにいるので、船 B は、O から $c^2 \/ g + L$ のところにいます。同じ向きの矢印なので
    $ X_B^mu = (c^2 / g + L) (sinh phi, cosh phi) $
    です。成分に戻すと、$cosh^2 phi - sinh^2 phi = 1$ から
    $ (x + c^2 / g)^2 - (c t)^2 = (c^2 / g + L)^2 $
    で、O を中心とする、ひとまわり大きな双曲線です。$phi = 0$ では $x = L$ で、はじめの位置とも合っています。

    船 B が、船 A の系で止まっていることも確かめます。双曲線の $phi$ の点での接線の向きは、$(sinh phi, cosh phi)$ を $phi$ で微分した $(cosh phi, sinh phi)$ で、船 A の $U^mu$ と同じ向きです。その瞬間、船 B の速度は船 A と同じなので、船 A の系で船 B は止まっています。

    感じる加速度は、双曲線の大きさで決まります。大きさ $c^2 \/ g$ の双曲線なら加速度が $g$ なので、船 B の加速度を $g_B$ とすると、$c^2 \/ g_B = c^2 \/ g + L$ です。
    $ g_B = c^2 / (c^2 \/ g + L) = g / (1 + g L \/ c^2) $
    - $L = c^2 \/ (4 g)$：$g_B = g \/ 1.25 = 0.80 g$ です。
    - $L = 100$~m：$g L \/ c^2 = 9.8 times 100 \/ (9.0 times 10^16) approx 1.1 times 10^(-14)$ で、この割合だけ $g$ より小さくなります。ふつうの大きさの船では、測れないほど小さな違いです。
    #kotae[$(x + c^2 \/ g)^2 - (c t)^2 = (c^2 \/ g + L)^2$。$g_B = g \/ (1 + g L \/ c^2)$ で、$0.80 g$ と、\ $g$ より割合で $1.1 times 10^(-14)$ だけ小さい値。]

    #strong[(6)]　前の端は船 B、うしろの端は船 A にあたるので、うしろの人のほうが、感じる加速度が大きくなります。

    同心円を同じ速さ $v$ で走る2人では、外側の走者の加速度 $v^2 \/ r$ のほうが小さくなります。円が大きいほど、同じ長さを走るあいだの向きの変わり方が、ゆるいからです。時空図でも、前の船の双曲線は大きいので、4元速度の向きの変わり方がゆるく、加速度が小さくなります。4元速度の「長さ」は、どの船でも $U_mu U^mu = -c^2$ で決まっているので、「同じ速さで走る」にあたります。

    たとえが合わないところは、たとえば加速度の向きです。走者は、いつも中心へ向かって加速しますが、船は、O から離れる向きに加速します。
    #kotae[うしろの端の人。前の端の双曲線は大きく、4元速度の向きがゆるく変わる。\ 合わないところは、加速度の向きが中心と反対であること、など。]
  ]
  #verify(
    unit: [$c^2 \/ g$ は、m²/s² を m/s² で割るので m です。$g L \/ c^2$ には単位がないので、$1 + g L \/ c^2$ と書けます。],
    limit: [$L -> 0$ で $g_B -> g$ です。$c -> infinity$ としても $g_B -> g$ で、ニュートン力学では、前とうしろの加速度に違いはありません。],
    number: [$L = c^2 \/ (4 g)$、$phi = 1$ では、船 A は $(c t, x) = (1.175, 0.543)$、船 B は $(1.469, 0.929)$ です（単位は $c^2 \/ g$）。差の矢印の内積は $0.386^2 - 0.294^2 approx 0.0625 = 0.25^2$ で、たしかに $L$ の2乗です。],
  )
  #pitfall[
    #slip([(3) で、$X_mu U^mu = 0$ を見て、時空図の上で2つの矢印が $90 degree$ をなすように同時の線をひく], [マイナスの入った内積なので、「直交」は図の上の直角ではありません。同時の線と世界線は、光の線をはさんで対称に傾きます。], [$phi = 1$ で直角にひくと、傾きが負になり、O を通りません。])
    #slip([(5) で、船 B も同じ加速度 $g$ で、同時に出発すればよいとする], [それは、S で測った間隔が $L$ のまま変わらない動きです。船 A の系で測ると、間隔は開いていきます。], [$L = c^2 \/ (4 g)$、$phi = 1$ で計算すると、船 A の系での間隔は、はじめの約1.7倍になります。])
    #slip([(6) で、「外側の走者は速く走らないと並べないので、加速度 $omega^2 r$ は外側のほうが大きい」とたとえる], [それは、同じ角速度で回る2人です。4元速度の長さはどの船でも同じなので、「同じ速さ」で比べます。], [(5) の $g_B < g$ と、大小が逆になります。])
  ]
  #further[
    船 B がもっとうしろ、O に近いところにいるとどうなるでしょうか。(5) の式で $L$ を負にすると、O に近づくほど、感じる加速度は限りなく大きくなります。前の端の人が $g$ を感じる船では、うしろの端を、前の端から $c^2 \/ g$ より遠くまではのばせません。時計の進み方も、場所で違います。同じ同時の線の上で、船 A の時計は $phi c \/ g$、船 B の時計は $phi c \/ g_B$ を指すので、前の船の時計のほうが速く進みます。重力の中で、高いところの時計ほど速く進むことと結びつきます（第48巻第2節「重力と時間」）。
  ]
]
