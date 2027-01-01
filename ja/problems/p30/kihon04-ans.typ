#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：Y = √(1+X²)（青）、Y = X（緑の破線）、Y = 1 + X²/2（橙の点線）。1目盛り 1.25 cm
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.3
  xy-axes(x0: 0, x1: 3, y0: 0, y1: 4.2, sx: s, sy: s, xt: (1, 2, 3), yt: (1, 2, 3, 4), xl: [$X = p c \/ (m c^2)$], yl: [$Y = E \/ (m c^2)$])
  fplot(x => x, 0, 3, sx: s, sy: s, n: 2, stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"))
  fplot(x => 1 + x * x / 2, 0, 2.53, sx: s, sy: s, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dotted"))
  fplot(x => calc.sqrt(1 + x * x), 0, 3, sx: s, sy: s, stroke: 1.6pt + c.blue)
  for x in (3 / 4, 4 / 3, 12 / 5) {
    circle((x * s, (1 + x * x / 2) * s), radius: 0.055, fill: c.orange, stroke: none)
    circle((x * s, calc.sqrt(1 + x * x) * s), radius: 0.065, fill: c.blue, stroke: none)
  }
  content((3 * s + 0.1, 3.2 * s), anchor: "west", lab(size: 8pt, fill: c.blue)[(ア) 質量 $m$ の物体])
  content((3 * s + 0.1, 2.93 * s), anchor: "west", lab(size: 8pt, fill: c.green)[(イ) 質量0の粒子])
  content((2.3 * s, 4.05 * s), anchor: "east", lab(size: 8pt, fill: c.orange)[(ウ) ニュートン力学])
  // 点の札は、(イ) の線より右下に置き、細い線で点と結ぶ
  for (x, y, lx, t) in ((3 / 4, 5 / 4, 1.75, [$Y = 5 \/ 4$、傾き $3 \/ 5$]), (4 / 3, 5 / 3, 2.15, [$Y = 5 \/ 3$、傾き $4 \/ 5$]), (12 / 5, 13 / 5, 3.05, [$Y = 13 \/ 5$、傾き $12 \/ 13$])) {
    line((x * s + 0.1, y * s - 0.02), (lx * s - 0.06, y * s - 0.18), stroke: (paint: c.blue, thickness: 0.4pt))
    content((lx * s, y * s - 0.2), anchor: "west", lab(size: 8pt, fill: c.blue, t))
  }
})

// 図2：X = 3/4 の直角三角形（mc² = 4、pc = 3、E = 5。1目盛り 0.95 cm）。底辺の長さを斜辺に写す弧
#let fig-k04b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.95
  let ang = calc.atan2(4, 3)
  let u = (calc.cos(ang), calc.sin(ang))
  line((0, 0), (4 * s, 0), (4 * s, 3 * s), close: true, stroke: (paint: c.ink, thickness: 1pt))
  line((4 * s - 0.22, 0), (4 * s - 0.22, 0.22), (4 * s, 0.22), stroke: (paint: c.sub, thickness: 0.6pt))
  arc((4 * s, 0), start: 0deg, stop: ang, radius: 4 * s, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((4 * s * u.at(0), 4 * s * u.at(1)), (5 * s * u.at(0), 5 * s * u.at(1)), stroke: (paint: c.orange, thickness: 3pt))
  circle((4 * s * u.at(0), 4 * s * u.at(1)), radius: 0.06, fill: c.orange, stroke: none)
  arc((0.75, 0), start: 0deg, stop: ang, radius: 0.75, stroke: (paint: c.sub, thickness: 0.7pt))
  content((1.0 * calc.cos(ang / 2), 1.0 * calc.sin(ang / 2)), lab(size: 8.5pt)[$theta$])
  content((2 * s, -0.12), anchor: "north", lab(size: 8.5pt)[$m c^2$（4）])
  content((4 * s + 0.12, 1.5 * s), anchor: "west", lab(size: 8.5pt)[$p c$（3）])
  content((1.7 * s, 1.5 * s), anchor: "south-east", lab(size: 8.5pt)[$E$（5）])
  content((4.45 * s * u.at(0) - 0.12, 4.45 * s * u.at(1) + 0.12), anchor: "south-east", lab(size: 8.5pt, fill: c.orange)[$K = E - m c^2$（1）])
})

#solution([4], level: "kihon", title: [$E$ と $p$ のグラフの傾きは、速さ], aim: [エネルギーと運動量の関係をグラフと直角三角形で表し、傾き・辺・角に、速さと運動エネルギーを読むこと。], fuda: "30-3, 1-9", back: [第30巻第3節のエネルギー運動量関係と静止エネルギー、第1巻第9節の仕事と運動エネルギーの関係])[
  #plan[$E^2 = (p c)^2 + (m c^2)^2$ を $(m c^2)^2$ で割ると、$Y^2 = X^2 + 1$ になります。(2) の2つ目の道では、「進んだ距離に力をかけると、エネルギーの増え方」「かかった時間に力をかけると、運動量の増え方」になることを並べます。(3) は、エネルギー運動量関係を三平方の定理と見ます。]
  #solve[
    #strong[(1)]　両辺を $m c^2$ で割ります。(ウ) の $p^2 \/ (2 m)$ は、割ると $(p c)^2 \/ (2 (m c^2)^2) = X^2 \/ 2$ になります。3つの式は次のとおりです。
    $ "(ア)" space Y = sqrt(1 + X^2), quad "(イ)" space Y = X, quad "(ウ)" space Y = 1 + X^2 / 2 $
    3つの $X$ を入れると、(ア) は $Y = 5 / 4$、$5 / 3$、$13 / 5$ です（3:4:5 と 5:12:13 の三角形）。(ウ) は $1 + 9 / 32 approx 1.28$、$1 + 8 / 9 approx 1.89$、$1 + 2.88 = 3.88$ です。
    #zu([1], fig-k04, [青の実線が (ア)、緑の破線が (イ)、橙の点線が (ウ)。(ア) と (ウ) は、左の端で重なって始まる。(ウ) は $X = 3$ で $Y = 5.5$ になるが、上のほうは省いた。])
    #kotae[(ア) $5 / 4$、$5 / 3$、$13 / 5$。(ウ) およそ 1.28、1.89、3.88。グラフは図1。]

    #strong[(2)]　1つ目の道：$m c^2$ は定数なので、両辺を $p$ で微分すると、次のようになります。
    $ 2 E (dif E) / (dif p) = 2 p c^2 quad "より" quad (dif E) / (dif p) = (p c^2) / E = u $

    #par(justify: false)[2つ目の道：$dif x$ 進むあいだに力がする仕事の分だけエネルギーが増えるので、$dif E = F dif x$ です。運動量は、力に時間をかけた分だけ増えるので、$dif p = F dif t$ です。この2つを割り算すると、$F$ が消えて]
    $ (dif E) / (dif p) = (F dif x) / (F dif t) = (dif x) / (dif t) = u $
    となります。同じ力で押しても、速く動くものほど、同じ時間に長い距離を進むので、運動量の増え方のわりにエネルギーが多く増えるのです。

    グラフの傾きは $dif Y \/ upright(d) X = (1 \/ c) dif E \/ upright(d) p = u \/ c$ です。$u \/ c = X \/ Y$ なので、3つの点では $3 / 5$、$4 / 5$、$12 / 13$ です。(イ) の傾きは1、つまり速さ $c$ です。(ア) では $Y$ が $X$ より大きいので、$X \/ Y$ はいつも1より小さく、どれだけ運動量を増やしても、速さは $c$ をこえません。一方、(ウ) の傾きは $X$ なので、$X > 1$（$p > m c$）で1より大きくなり、光より速くなってしまいます。
    #kotae[$dif E \/ upright(d) p = p c^2 \/ E = u$。3つの点で $u \/ c = 3 / 5$、$4 / 5$、$12 / 13$。\ (イ) の傾きをこえないとは、光より速くならないこと。(ウ) は $X > 1$ でこえる。]

    #strong[(3)]　三平方の定理から、斜辺の長さは $sqrt((p c)^2 + (m c^2)^2) = E$ です。$sin theta$ は、向かい合う辺と斜辺の比、$cos theta$ は、角をはさむ辺と斜辺の比なので
    $ sin theta = (p c) / E = u / c, quad cos theta = (m c^2) / E = 1 / gamma_u $
    です（$E = gamma_u m c^2$）。$X = 3 / 4$ の三角形は、辺の比が 3:4:5 です。運動エネルギー $K = E - m c^2$ は、斜辺から底辺の長さを引いた残りです。底辺の長さを、コンパスで斜辺の上に写すと、残りの部分が $K$ になります（図2の太い橙の線）。
    #zu([2], fig-k04b, [$X = 3 / 4$ の三角形（かっこの中は長さの比）。破線は、底辺を斜辺に写す円の一部。])
    #kotae[$sin theta = u \/ c$、$cos theta = 1 \/ gamma_u$。運動エネルギーは、斜辺と底辺の長さの差（図2）。]
  ]
  #verify(
    limit: [$X$ が小さいとき $sqrt(1 + X^2) approx 1 + X^2 \/ 2$ なので、(ア) は (ウ) に重なります。$X$ がとても大きいと $Y approx X$ で、(ア) は (イ) に近づきます。どちらも図1のとおりです。],
    number: [となり合う点を結ぶ直線の傾きで、傾きの値を確かめます。1つ目と2つ目の点のあいだは $(5 / 3 - 5 / 4) \/ (4 / 3 - 3 / 4) = 5 / 7 approx 0.71$ で、0.60 と 0.80 のあいだです。2つ目と3つ目のあいだは $(13 / 5 - 5 / 3) \/ (12 / 5 - 4 / 3) = 7 / 8 approx 0.88$ で、0.80 と 0.92 のあいだです。],
  )
  #pitfall[
    #slip([速さを、原点と点を結ぶ直線の傾き $Y \/ X$ とする], [速さは、グラフの接線の傾き $dif E \/ upright(d) p$ です。原点からの直線の傾き $E \/ (p c)$ は、逆数の $c \/ u$ です。], [$X = 3 / 4$ で $5 / 3$ となり、光より速くなってしまいます。])
    #slip([(ウ) を、原点を通る $Y = X^2 \/ 2$ で描く], [静止エネルギー $m c^2$ を足し忘れています。止まっていても $Y = 1$ です。], [$X = 3 / 4$ で 0.28 となり、(ア) の 1.25 とまったく合いません。遅いときに (ア) と重なるはずです。])
    #slip([「速さが頭打ちになるので、エネルギーも頭打ちになる」とする], [頭打ちになるのは傾きだけで、$X$ も $Y$ も限りなく大きくなります。], [$X$ を $12 / 5$ から2倍にすると、$Y$ は 2.6 から 4.9 へ増えますが、$u \/ c$ は 0.92 から 0.98 になるだけです。])
  ]
  #further[傾きが速さになる形は、波でも出てきました。角振動数 $omega$ と波数 $k$ のグラフの傾き $dif omega \/ upright(d) k$ が、波の群速度です。光子の $E = h f$、$p = h \/ lambda$ を使うと、$omega$ は $E$ に、$k$ は $p$ に比例します。この似方が偶然でないことは、第38巻第3節「ド・ブロイの関係」で見ます。]
]
