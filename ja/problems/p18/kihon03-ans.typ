#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：上は、すき間の電場（橙）と面の電荷。下は φ(x)（V と 0 を行き来する折れ線）
#let fig-k03a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (g, h, oy) = (1.75, 0.75, 3.1)
  for i in range(5) {
    let x = i * g
    let col = if calc.even(i) { c.red } else { c.blue }
    line((x, oy - h), (x, oy + h), stroke: (paint: col, thickness: 2.2pt))
    content((x, oy + h + 0.06), anchor: "south", lab(size: 8pt, fill: col, str(i + 1)))
    for y in (-0.5, 0, 0.5) {
      let s = if calc.even(i) [$+$] else [$-$]
      if i > 0 { content((x - 0.17, oy + y), lab(size: 8pt, fill: col, s)) }
      if i < 4 { content((x + 0.17, oy + y), lab(size: 8pt, fill: col, s)) }
    }
    line((x, oy - h - 0.05), (x, 0), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  }
  for i in range(4) {
    let (a, b) = (i * g + 0.36, (i + 1) * g - 0.36)
    for y in (-0.5, 0, 0.5) {
      if calc.even(i) { arr((a, oy + y), (b, oy + y), color: c.orange, w: 1.1pt, s: 0.45) }
      else { arr((b, oy + y), (a, oy + y), color: c.orange, w: 1.1pt, s: 0.45) }
    }
  }
  // φ(x)
  let v = 1.35
  line((-0.3, 0), (4 * g + 0.7, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, v + 0.45), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4 * g + 0.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((-0.1, v + 0.42), anchor: "east", lab(size: 8pt, fill: c.sub)[$phi$])
  content((-0.1, v), anchor: "east", lab(size: 8pt, fill: c.sub)[$V$])
  line((0, v), (g, 0), (2 * g, v), (3 * g, 0), (4 * g, v), stroke: (paint: c.ink, thickness: 1.5pt))
  for i in range(5) {
    content((i * g - if i == 0 { 0.16 } else { 0 }, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, ([0], [$d$], [$2 d$], [$3 d$], [$4 d$]).at(i)))
  }
})

#solution([3], level: "kihon", title: [板を何枚も重ねたコンデンサー], aim: [電荷を板ごとでなく面ごとに数え、すき間1つを1つのコンデンサーと見て、並列の足し算につなげること。], fuda: "18-2", back: [第2節の平行板コンデンサーと並列])[
  #plan[となり合う板は、いつも違う組に入っています。だから、どのすき間でもポテンシャルの差は $V$ で、向きだけが1つごとに入れかわります。電場がわかれば、向かい合う面の電荷がわかります。板の電荷は、左右の面の電荷の和です。最後に、$+$ の面が全部でいくつあるかを数えます。]
  #solve[
    #strong[(1)]　電場は、ポテンシャルの高い奇数番の板から、低い偶数番の板へ向かいます。すき間1（板1と2のあいだ）では右向き、すき間2（板2と3のあいだ）では左向きと、交互に入れかわります。

    すき間の電場は一様なので、ポテンシャルは直線で変わります。差はどのすき間でも $V$、幅は $d$ なので、電場の大きさはどこでも $V \/ d$ です。グラフは、$V$ と0を行き来する折れ線になります（図2）。

    #zu([2], fig-k03a, [上：$n = 4$ のときの電場（橙）と、向かい合う面の電荷。下：ポテンシャルのグラフ。])
    #kotae[図2。電場の大きさはどこも $V \/ d$ で、向きは右、左、右、左。]

    #strong[(2)]　はじめに、両端の板の外側の面を調べます。広い板の1つ1つは、両側に、自分の面電荷密度を $2 epsilon_0$ で割った大きさの電場をつくります。いちばん外では、すべての板の分が同じ向きの成分として足し合わさり、面電荷密度の合計は0なので、電場は0です。だから、両端の板の外側の面に電荷はありません。

    すき間の側の面では、導体の表面のすぐ外の電場が、面電荷密度を $epsilon_0$ で割ったものです。電場の大きさは $V \/ d$ なので、すき間に向いた面1つの電荷の大きさは、どれも
    $ q_1 = epsilon_0 V / d times A = (epsilon_0 A V) / d $
    です。符号は、奇数番の板の面で $+$、偶数番の板の面で $-$ です。

    $n = 4$ では、板1と板5は面1つ分、板2、3、4は面2つ分の電荷をもちます。奇数番の組には、$1 + 2 + 1 = 4$ つの面があるので、$Q = 4 q_1$、つまり $q_1 = Q \/ 4$ です。

    一般の $n$ でも、すき間1つには、$+$ の面と $-$ の面が1つずつ向かい合っています。すき間は $n$ 個なので、$+$ の面は全部で $n$ 個です。したがって
    $ Q = n q_1 = (n epsilon_0 A) / d V quad "より" quad C = Q / V = (n epsilon_0 A) / d $
    です。すき間1つは $epsilon_0 A \/ d$ の平行板コンデンサーで、$n$ 個がどれも同じポテンシャルの差 $V$ につながっているので、並列の足し算になっています。
    #kotae[板1から順に $Q \/ 4$、$-Q \/ 2$、$Q \/ 2$、$-Q \/ 2$、$Q \/ 4$。\ $C = n epsilon_0 A \/ d$（すき間1つの静電容量の $n$ 倍）。]

    #strong[(3)]　すき間1つの静電容量は、次の値です。
    $ (epsilon_0 A) / d = (8.85 times 10^(-12) times 0.010) / (5.0 times 10^(-4)) = 1.77 times 10^(-10) "F" = 0.177 "nF" $
    すき間が5つなら 0.885 nF で足りず、6つなら 1.062 nF で 1.0 nF をこえます。すき間が6つになるのは、板が7枚のときです。
    #kotae[7枚（すき間6つで、およそ 1.06 nF）。]
  ]
  #verify(
    limit: [$n = 1$ なら板は2枚で、$C = epsilon_0 A \/ d$ となり、ふつうの平行板コンデンサーに戻ります。],
    number: [板7枚に $V = 100$~V をかけると、電場は $2.0 times 10^5$~V/m、面1つの電荷は $1.77 times 10^(-8)$~C です。$+$ の面は6つなので合計は $1.06 times 10^(-7)$~C で、$C V = 1.06 times 10^(-9) times 100$ と一致します。],
  )
  #pitfall[
    #slip([板の枚数を数えて、$C = (n + 1) epsilon_0 A \/ d$ とする], [電荷がたまるのは、向かい合う面の組です。両端の板の外側の面には、電荷がありません。], [$n = 1$ を入れると、板2枚の静電容量が $2 epsilon_0 A \/ d$ になり、平行板コンデンサーと合いません。(3) では6枚と答えてしまいますが、6枚では 0.885 nF です。])
    #slip([すき間が1列に並んでいるので、直列と考える], [直列になるのは、まん中の板が外のどこにもつながっていないときです。ここでは、1枚おきにつないであるので、どのすき間にも差 $V$ がかかります。], [直列なら、ポテンシャルは同じ向きに下がり続けます。(1) のグラフは、$V$ と0のあいだを行き来しています。静電容量も $epsilon_0 A \/ (n d)$ となり、板を増やすほど小さくなるので、(3) の 1.0 nF には何枚重ねても届きません。])
  ]
  #further[偶数番の板だけを横にずらして、向かい合う面積を半分にすると、静電容量も半分の $n epsilon_0 A \/ (2 d)$ になります（端の効果は考えません）。ずらす量で静電容量を変えられます。すき間に絶縁体をはさんで、さらに大きくする話は、第22巻第3節「電束密度」にあります。]
]
