#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：r_min（10^-14 m）と θ。κ/2E は、E = 4.3e-12 J で 0.4407、E = 2.8e-12 J で 0.6768
#let fig-rmin = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.038
  let sy = 1.45
  let st = (paint: c.sub, thickness: 0.5pt)
  // はさんだ範囲
  rect((0, 1.2 * sy), (180 * sx, 1.5 * sy), fill: c.orange-l, stroke: none)
  line((-0.1, 0), (180 * sx + 0.45, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 3.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((180 * sx + 0.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$（度）])
  content((0, 3.18 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$r_"min"$（$10^(-14)$~m）])
  for v in (50, 70, 90, 180) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  for v in (1, 2, 3) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.13, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  let f(k) = t => (t * sx, k * (1 + 1 / calc.sin(t * 0.5deg)) * sy)
  curve(f(0.6768), 34.0, 180, n: 90, stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"))
  curve(f(0.4407), 19.9, 180, n: 90, stroke: (paint: c.blue, thickness: 1.4pt))
  for v in (50, 70) {
    let p = f(0.4407)(v)
    line((v * sx, 0), p, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    circle(p, radius: 0.07, fill: c.blue, stroke: none)
  }
  content((128 * sx, 0.72 * sy), anchor: "north", lab(size: 8pt, fill: c.blue)[$E = 4.3 times 10^(-12)$~J])
  content((74 * sx, 2.02 * sy), anchor: "south-west", lab(size: 8pt, fill: c.green)[$E = 2.8 times 10^(-12)$~J])
  content((180 * sx + 0.08, 1.35 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$r_0$ の範囲])
})

#solution([10], level: "hyojun", title: [どこまで近づいたか：原子核の大きさをはさむ], display: [どこまで近づいたか：\ 原子核の大きさをはさむ], aim: [散乱角を「どこまで近づいたか」に読みかえ、公式に合う・合わないという記録から、力の様子が変わる距離を上下からはさむこと。], fuda: "7-9, 7-10", back: [第9節の衝突径数と角運動量の保存、第10節の衝突径数と散乱角の関係、金の原子核の例題の考え方])[
  #plan[
    最も近づく瞬間には、O からの距離が変わらないので、速度は、O と粒子を結ぶ直線に垂直です。このときの速さを、角運動量の保存で $r_"min"$ と結びつけ、エネルギーの保存に入れます。(2) からは、散乱角の大きい粒子ほど原子核に近づいたことを使って、数の記録を距離に読みかえます。
  ]
  #solve[
    #strong[(1)]　遠くでの速さを $v_0$、最も近づいたときの速さを $v$ とします。遠くでは $E = (1 \/ 2) m v_0^2$、角運動量は $m v_0 b$ です。最も近いところでは、速度が O と粒子を結ぶ直線に垂直なので、角運動量は $m v r_"min"$ です。角運動量の保存から
    $ m v r_"min" = m v_0 b, quad v = (v_0 b) / r_"min" $
    です。エネルギーの保存 $E = (1 \/ 2) m v^2 + kappa \/ r_"min"$ に入れると、$(1 \/ 2) m v^2 = E b^2 \/ r_"min"^2$ なので
    $ E = E b^2 / r_"min"^2 + kappa / r_"min" $
    です。両辺に $r_"min"^2 \/ E$ をかけて整理すると、$r_"min"$ の2次方程式になります。
    $ r_"min"^2 - kappa / E r_"min" - b^2 = 0 $

    $r_"min" > 0$ なので、解の公式のプラスのほうをとります。
    $ r_"min" = kappa / (2 E) + sqrt((kappa / (2 E))^2 + b^2) $
    ここに $b = (kappa \/ (2 E)) cot(theta \/ 2)$ を入れます。平方根の中は、$1 + cot^2 x = 1 \/ sin^2 x$ を使うと1つにまとまり、平方根が外れます。
    $ r_"min" = kappa / (2 E) + kappa / (2 E) 1 / (sin(theta \/ 2)) = kappa / (2 E) (1 + 1 / (sin(theta \/ 2))) $
    #kotae[$r_"min" = (kappa \/ (2 E)) (1 + 1 \/ sin(theta \/ 2))$]

    #strong[(2)]　$theta$ が大きいほど $sin(theta \/ 2)$ は大きく、$r_"min"$ は小さくなります。数えた粒子のうち、最も近づいたのは $theta = 120 degree$ の粒子です。$E = 8.0 times 10^(-13)$~J では
    $ kappa / (2 E) = (3.79 times 10^(-26)) / (2 times 8.0 times 10^(-13)) approx 2.37 times 10^(-14) "m" $
    です。$sin 60 degree = sqrt(3) \/ 2$ なので、$1 \/ sin 60 degree = 2 \/ sqrt(3) = 2 sqrt(3) \/ 3 approx 1.15$ で、(1) の式は次の値になります。
    $ r_"min" approx 2.37 times 10^(-14) times (1 + 1.15) approx 5.1 times 10^(-14) "m" $

    ここまで近づいた粒子も公式どおりに散乱されたので、この距離より外側では、力はクーロン力だけだと言えます。$120 degree$ より大きく曲がる粒子はもっと近づきますが、数えていないので、それより内側のことは、この記録ではわかりません。
    #kotae[約 $5.1 times 10^(-14)$~m まで。]

    #strong[(3)]　$E = 4.3 times 10^(-12)$~J では
    $ kappa / (2 E) = (3.79 times 10^(-26)) / (2 times 4.3 times 10^(-12)) approx 4.41 times 10^(-15) "m" $
    です。(1) の式から、$50 degree$ と $70 degree$ に散乱される粒子の、最も近い距離を求めます。
    $ 50 degree : quad 4.41 times 10^(-15) times (1 + 1 / 0.423) &approx 1.48 times 10^(-14) "m", \
      70 degree : quad 4.41 times 10^(-15) times (1 + 1 / 0.574) &approx 1.21 times 10^(-14) "m" $

    $50 degree$ の粒子は、$1.48 times 10^(-14)$~m まで近づいても公式どおりでした。別の力には出会っていないので、$r_0$ はこれより大きくありません。$70 degree$ の粒子は公式に合わなかったので、最も近づいたときには、$r_0$ より内側に入っています。$r_0$ は $1.21 times 10^(-14)$~m より大きいことになります。

    下は切り捨て、上は切り上げて、2桁にまとめます（図1）。
    $ 1.2 times 10^(-14) "m" < r_0 < 1.5 times 10^(-14) "m" $
    2つの中心がこの距離まで近づくと、原子核と α 粒子は、クーロン力とは別の力をおよぼし合い始めます。鉛の原子核の半径は、これより小さいはずです。
    #kotae[$r_0$ は $1.2 times 10^(-14)$~m より大きく、$1.5 times 10^(-14)$~m より小さい。]

    #zu([1], fig-rmin, [散乱角 $theta$ と、最も近づく距離 $r_"min"$。$E = 4.3 times 10^(-12)$~J（青）では、$50 degree$ と $70 degree$ のあいだで $r_0$ の範囲（橙）を横切る。$E = 2.8 times 10^(-12)$~J（緑の破線）では、大きな角だけが $r_0$ の範囲に届く。])

    #strong[(4)]　同じエネルギーの粒子のうち、原子核に最も近づくのは、まっすぐはね返される $theta = 180 degree$ の粒子で、その距離は $kappa \/ E$ です。ほかの角へ行く粒子は、もっと遠くを通ります。

    $E$ を上げると、どの角の $r_"min"$ も小さくなります。はじめて $r_0$ に届くのは、いちばん近づいている $180 degree$ の粒子です。だから、公式からのずれは、まず $180 degree$ の近くに現れます。さらに $E$ を上げると、もっと小さい角へ行くはずの粒子も $r_0$ に届き、ずれは小さい角のほうへ広がっていきます。

    現れ始めるのは $kappa \/ E = r_0$、つまり $E = kappa \/ r_0$ のときです。(3) の範囲を入れると
    $ (3.79 times 10^(-26)) / (1.5 times 10^(-14)) approx 2.53 times 10^(-12) "J", quad (3.79 times 10^(-26)) / (1.2 times 10^(-14)) approx 3.16 times 10^(-12) "J" $
    なので、$2.5 times 10^(-12)$~J と $3.2 times 10^(-12)$~J のあいだです。$8.0 times 10^(-13)$~J はこれより小さいので、(2) で数えた角がどれも公式に合ったことと、つじつまが合います。
    #kotae[まず $180 degree$ の近くに現れる（原子核に最も近づくから）。\ エネルギーは $2.5 times 10^(-12)$~J より大きく、$3.2 times 10^(-12)$~J より小さい。]
  ]
  #verify(
    unit: [$kappa \/ E$ は（J·m）÷（J）で m です。(1) の2次方程式の3つの項は、どれも m² です。],
    limit: [$theta -> 180 degree$ では $r_"min" -> kappa \/ E$ で、正面から来て止まる粒子の $E = kappa \/ r_"min"$ に戻ります。$theta -> 0$ では $r_"min"$ は限りなく大きくなり、遠くを通る粒子がほとんど曲がらないことと合います。$kappa -> 0$（力がない）では、2次方程式から $r_"min" = b$ です。],
    number: [$theta = 60 degree$ では $sin 30 degree = 1 \/ 2$ なので、$r_"min" = 3 kappa \/ (2 E) approx 1.32 times 10^(-14)$~m です。$50 degree$ と $70 degree$ の値のあいだにあります。],
  )
  #pitfall[
    #slip([最も近い点で速さが0になると考え、どの角でも $r_"min" = kappa \/ E$ とする], [速さが0になるのは、正面から来た粒子だけです。ほかの粒子は、最も近いところでも、横向きに動いています。], [$E = 4.3 times 10^(-12)$~J では、$50 degree$ でも $70 degree$ でも同じ $8.8 times 10^(-15)$~m になり、公式に合う角と合わない角の違いが説明できません。])
    #slip([衝突径数 $b$ を、最も近づく距離だと考える], [$b$ は、力がなくてまっすぐ進んだときの、最も近い距離です。$50 degree$ では $b approx 9.5 times 10^(-15)$~m となり、$r_0$ の上限が小さく出すぎます。], [反発する力は粒子を遠ざけるので、$r_"min"$ は必ず $b$ より大きくなるはずです。])
  ]
  #further[
    クーロン力とは別のこの力は、第56巻第3節「核力」で扱います。原子核の大きさそのものは、第56巻第1節「原子核の大きさと構成」で、電子を当てる実験からくわしく調べます。電子には核力がはたらかないので、原子核の中まで入っても、電気の広がりだけを見られます。
  ]
]
