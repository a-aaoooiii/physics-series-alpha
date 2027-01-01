#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：S の時空図。1 m を 3.6 cm で描く。棒1の帯（灰）0 ≤ x ≤ 1、棒2の帯（青）0.6ct ≤ x ≤ 0.8 + 0.6ct。
// S の同時の線 ct = 0（赤。切り口 0〜0.80）、S′ の同時の線 ct = 0.6x（緑。切り口 O〜B (1.0, 0.60)）。M (1.0, 1/3)
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 3.6
  let (t0, t1) = (-0.6, 1.0)
  let b = 0.6
  let P(x, t) = (x * s, t * s)
  line(P(0, t0), P(1, t0), P(1, t1), P(0, t1), close: true, fill: c.gray-l, stroke: none)
  line(P(b * t0, t0), P(0.8 + b * t0, t0), P(0.8 + b * t1, t1), P(b * t1, t1), close: true, fill: c.blue.transparentize(82%), stroke: none)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(-0.45, 0), P(1.75, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(1.77, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line(P(0, t0 - 0.03), P(0, t1 + 0.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(0, t1 + 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t$])
  // 世界線
  line(P(0, t0), P(0, t1), stroke: (paint: c.ink, thickness: 1.2pt))
  line(P(1, t0), P(1, t1), stroke: (paint: c.ink, thickness: 1.2pt))
  line(P(b * t0, t0), P(b * t1, t1), stroke: (paint: c.blue, thickness: 1.3pt))
  line(P(0.8 + b * t0, t0), P(0.8 + b * t1, t1), stroke: (paint: c.blue, thickness: 1.3pt))
  // 同時の線
  line(P(-0.35, -0.21), P(1.5, 0.9), stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
  line(P(0, 0), P(1, 0.6), stroke: (paint: c.green, thickness: 2.4pt))
  line(P(0, 0), P(0.8, 0), stroke: (paint: c.red, thickness: 2.4pt))
  // 点
  for (p, col) in ((P(0, 0), c.ink), (P(0.8, 0), c.red), (P(1, 0.6), c.green), (P(1, 1 / 3), c.orange)) {
    circle(p, radius: 0.075, fill: col, stroke: none)
  }
  content(P(-0.02, 0.03), anchor: "south-east", lab(size: 8.5pt)[O])
  content(P(0.83, -0.03), anchor: "north-west", lab(size: 8.5pt, fill: c.red)[A])
  content(P(0.97, 0.63), anchor: "south-east", lab(size: 8.5pt, fill: c.green)[B])
  content(P(1.04, 0.31), anchor: "west", lab(size: 8.5pt, fill: c.orange)[M])
  content(P(1.02, -0.03), anchor: "north-west", lab(size: 8pt, fill: c.sub)[1.0])
  content(P(-0.03, 1.0), anchor: "east", lab(size: 8pt, fill: c.sub)[1.0])
  content(P(1.52, 0.9), anchor: "west", lab(size: 8pt, fill: c.green)[S′ の同時の線])
  content(P(1.22, 0.03), anchor: "south-west", lab(size: 8pt, fill: c.red)[S の同時の線])
  content(P(0.5, t0 - 0.03), anchor: "north", lab(size: 8pt)[棒1（S に止まる）])
  content(P(1.0, t1 + 0.03), anchor: "south", lab(size: 8pt, fill: c.blue)[棒2（S′ に止まる）])
})

#solution([7], level: "kihon", title: [どちらも「相手の物差しが短い」と言う], aim: [長さを測ることは、棒の帯を「同時の線」で切ることだと見て、おたがいに相手が短いという2つの結論を、1枚の図に収めること。], fuda: "29-4, 29-5", back: [第4節の長さの縮み、第5節の時空図と同時の線])[
  #plan[棒は、時空図では、両端の世界線にはさまれた帯になります。長さを測るとは、両端の位置を同じ時刻に読むこと、つまり帯を同時の線で切ることです。S と S′ では同時の線の傾きが違うので、切り口も違います。(3) では、右端が重なるできごと M が、2本の同時の線のどちら側にあるかを見ます。]
  #solve[
    #strong[(1)]　棒1は S に止まっているので、両端の世界線は、縦の直線 $x = 0$ と $x = 1.0$~m です。棒2の両端は、$x' = 0$ と $x' = 1.0$~m です。ローレンツ変換の $x' = gamma (x - beta c t)$ に入れると、左端は $x = 0.60 c t$ です。右端は $x - 0.60 c t = (1.0 "m") \/ gamma$ となり、$gamma = 1.25$ なので
    $ x = 0.80 "m" + 0.60 c t $
    です。どちらも、縦軸から右へ同じだけ傾いた直線です（図1）。

    #kotae[棒1は $x = 0$ と $x = 1.0$~m、棒2は $x = 0.60 c t$ と $x = 0.80 "m" + 0.60 c t$（図1）。]

    #strong[(2)]　$c t = 0$ を棒2の両端の式に入れると、$x = 0$ と $x = 0.80$~m です。切り口（図1の赤い太線 OA）の長さは 0.80 m で、S の人にとって、棒2は短くなっています。

    #zu([1], fig-k07, [S の時空図（目盛りは m）。灰色が棒1の帯、青が棒2の帯。赤い太線 OA は、S の同時の線で切った棒2。緑の太線 OB は、S′ の同時の線で切った棒1。M は、右端どうしが重なるできごと。])

    S′ で時刻が0になる同時の線は、$c t' = 0$ から $c t = 0.60 x$ です。この線が棒1の右端 $x = 1.0$~m と交わるのは $c t = 0.60$~m のところで、図1の点 B です。S′ での位置は
    $ x' = 1.25 times (1.0 - 0.60 times 0.60) "m" = 1.25 times 0.64 "m" = 0.80 "m" $
    です。左の端 O は $x' = 0$ なので、S′ で測った棒1の長さは 0.80 m です。S′ の人にとっては、棒1のほうが短いのです。紙の上では緑の太線 OB のほうが長く見えますが、S′ の目盛りで読めば 0.80 m です。
    #kotae[棒2の切り口は 0.80 m。棒1の切り口の右の端は $x = 1.0$~m、$c t = 0.60$~m で、S′ で測った長さは 0.80 m。]

    #strong[(3)]　右端どうしが重なるのは、S では、棒2の右端が、棒1の右端の位置 $x = 1.0$~m に来るときです。(1) の式で $0.80 "m" + 0.60 c t = 1.0$~m から
    $ c t = (0.20 "m") / 0.60 = 1 / 3 "m" $
    です。S′ での時刻は、ローレンツ変換から次のようになります。
    $ c t' = 1.25 times (1 / 3 - 0.60 times 1.0) "m" = 1.25 times (-4 / 15) "m" = -1 / 3 "m" $
    左端が重なる O は、どちらの系でも時刻0です。だから、S では O が先で M があと、S′ では M が先で O があとです。

    図1で、M は、S の同時の線（赤）より上、S′ の同時の線（緑）より下にあります。S の人は、左端がそろった時刻に、棒2の右端がまだ棒1の右端に#strong[届いていない]ことを見つけ、棒2が短いと言います。S′ では、棒2は止まっていて、棒1が左へ動きます。S′ の人は、左端がそろった時刻には、棒1の右端が棒2の右端をもう#strong[通りすぎた]ことを知り、棒1が短いと言います。

    2人は、同じ2つの帯と、同じできごと O、M について話しています。違うのは「左端がそろった時刻に、右端はどこか」というときの、「そのとき」の線の引き方だけです。どちらの線も、それぞれの慣性系で正しくそろえた時計で引いてあり、特別な線はありません。棒の長さは、同時の線を決めて初めて決まるので、慣性系を言わずに「本当に短いのはどちらか」と問うても、答えはありません。
    #kotae[M は S で $c t = +1 \/ 3$~m（O よりあと）、S′ で $c t' = -1 \/ 3$~m（O より前）。長さは帯の切り方で決まり、切る線（同時の線）が慣性系ごとに違うので、慣性系を決めない問いには答えがない。]
  ]
  #verify(
    limit: [$beta -> 0$ とすると、2本の同時の線は重なり、帯も重なります。どちらの切り口も 1.0 m で、M も O と同じ時刻になります。],
    number: [不変間隔を学んだあとなら、O と M の不変間隔を、両方の系で計算して比べられます。S では $-(1 \/ 3)^2 + 1.0^2 = 8 \/ 9 space "m"^2$ です。S′ では、M は $x' = 1.0$~m にあるので、同じ $-(1 \/ 3)^2 + 1.0^2 = 8 \/ 9 space "m"^2$ です。正の値（空間的な間隔）なので、順番が系によって入れかわっても、因果の順番とは食い違いません。],
  )
  #pitfall[
    #slip([棒2の右端の世界線を、$x = 1.0 "m" + 0.60 c t$ とする], [1.0 m は S′ で測った長さです。S で $c t = 0$ のとき、右端は $(1.0 "m") \/ gamma = 0.80$~m にあります。], [左端と右端が同時に重なることになり、S では2本が同じ長さになって、長さの縮みがどこにも出てきません。])
    #slip([棒1の S′ での長さを、紙の上の OB の長さ $sqrt(1.0^2 + 0.60^2) approx 1.17$~m とする], [時空図では、紙の上の長さは、慣性系の目盛りと合いません。], [棒1が、止まって見える系の 1.0 m より長くなってしまいます。S′ の目盛りで読んだ、(2) の 0.80 m とも合いません。])
  ]
  #further[S に対して $beta = 1 \/ 3$ で動く系では、O と M が同時です。左端も右端も同じ時刻に重なるので、この系で測った2本の棒は同じ長さで、O と M の距離 $sqrt(8 \/ 9) "m" approx 0.94$~m です。2本の棒が、同じ速さ $c \/ 3$ で、逆の向きに動いて見える系です。どちらも同じだけ縮んでいます。]
]
