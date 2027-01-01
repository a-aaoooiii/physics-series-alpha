#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2(a)：V² / Vc² = (27/4) ξ (1 − ξ)²（ξ = x / d）。実線は安定、破線は不安定。V² = 0.75 Vc² の2点（ξ = 0.156、0.551）
#let fig-v2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (4.0, 2.3)
  let st = (paint: c.sub, thickness: 0.5pt)
  let f(u) = 6.75 * u * (1 - u) * (1 - u)
  line((-0.15, 0), (1.12 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.12 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.3 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$V^2$])
  line((0, sy), (sx / 3, sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((sx / 3, 0), (sx / 3, sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((-0.1, sy), anchor: "east", lab(size: 8pt)[$V_"c"^2$])
  content((sx / 3, -0.1), anchor: "north", lab(size: 8pt)[$d \/ 3$])
  content((sx, -0.1), anchor: "north", lab(size: 8pt)[$d$])
  line((0, 0.75 * sy), (0.78 * sx, 0.75 * sy), stroke: (paint: c.green, thickness: 0.6pt))
  content((0.8 * sx, 0.75 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$0.75 V_"c"^2$])
  curve(u => (u * sx, f(u) * sy), 0, 1 / 3, n: 40, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(u => (u * sx, f(u) * sy), 1 / 3, 1, n: 60, stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"))
  circle((0.156 * sx, 0.75 * sy), radius: 0.06, fill: c.blue, stroke: none)
  circle((0.551 * sx, 0.75 * sy), radius: 0.06, fill: white, stroke: (paint: c.red, thickness: 0.9pt))
  content((0.17 * sx, 0.36 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[安定])
  content((0.76 * sx, 0.46 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[不安定])
})
// 図2(b)：W(x) − W(0)（単位 k d²）。V² = 0.75 Vc²（実線）と 1.3 Vc²（破線）
#let fig-w = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (5.0, 34)
  let st = (paint: c.sub, thickness: 0.5pt)
  let g(v, u) = 0.5 * u * u - 4 / 27 * v * u / (1 - u)
  line((-0.15, 0), (0.86 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.062 * sy), (0, 0.032 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.86 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 0.032 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$W(x) - W(0)$])
  curve(u => (u * sx, g(0.75, u) * sy), 0, 0.745, n: 80, stroke: (paint: c.green, thickness: 1.3pt))
  curve(u => (u * sx, g(1.3, u) * sy), 0, 0.46, n: 60, stroke: (paint: c.purple, thickness: 1.1pt, dash: "dashed"))
  circle((0.156 * sx, g(0.75, 0.156) * sy), radius: 0.06, fill: c.blue, stroke: none)
  circle((0.551 * sx, g(0.75, 0.551) * sy), radius: 0.06, fill: white, stroke: (paint: c.red, thickness: 0.9pt))
  content((0.156 * sx + 0.05, g(0.75, 0.156) * sy - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.blue)[谷])
  content((0.551 * sx, g(0.75, 0.551) * sy + 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[山])
  content((0.755 * sx, -0.03 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$0.75 V_"c"^2$])
  content((0.33 * sx, -0.047 * sy), anchor: "east", lab(size: 8pt, fill: c.purple)[$1.3 V_"c"^2$])
})

#solution([4], level: "hyojun", title: [引き合う板とばね：どこで急に閉じるか], aim: [板の引き合う力とばねの力のつり合いを、グラフで調べること。電池の仕事も入れたエネルギーから安定性を判定し、電荷一定の場合との違いを力の変わり方で説明すること。], fuda: "18-3, 18-4, 3-11", back: [第3節のコンデンサーのエネルギー、第4節の仮想仕事の方法（電荷一定とポテンシャルの差一定）、第3巻第11節の平衡点の安定性])[
  #plan[
    動く板にはたらくのは、固定した板へ引く電気の力と、引き戻すばねの力です。(1) は、この2つのつり合いの式を $V^2$ について解き、いちばん大きい値を探します。

    (2) では、つり合いの位置から少しずらしたときの力の向きを、$W$ のグラフの谷と山で見分けます。(3) では、電気の力が $x$ によるかどうかに注目します。
  ]
  #solve[
    #strong[(1)]　間隔が $d - x$ なので、あいだの電場は $E = V \/ (d - x)$ です。導体の表面が受ける力は、面積あたり $epsilon_0 E^2 \/ 2$ なので、動く板は、固定した板へ向かって
    $ F_"電" = (epsilon_0 A V^2) / (2 (d - x)^2) $
    の力で引かれます。ばねは、$k x$ の力で引き戻します。つり合いの条件 $k x = F_"電"$ を $V^2$ について解くと、次の式になります。
    $ V^2 = (2 k x (d - x)^2) / (epsilon_0 A) $

    右辺は、$x = 0$ と $x = d$ で0で、そのあいだでは正です。いちばん大きいところを探すため、$x (d - x)^2$ を $x$ で微分すると
    $ (d - x)^2 - 2 x (d - x) = (d - x)(d - 3 x) $
    です。$0 < x < d$ では、$x = d \/ 3$ までは増え、そこから先は減ります（図2(a)）。$x = d \/ 3$ を入れると
    $ V_"c"^2 = (2 k) / (epsilon_0 A) times d / 3 times ((2 d) / 3)^2 = (8 k d^3) / (27 epsilon_0 A) $
    です。これより大きな $V$ では、ばねの力と電気の力がつり合う $x$ がありません。
    #kotae[$V^2 = 2 k x (d - x)^2 \/ (epsilon_0 A)$。\ $V_"c" = sqrt(8 k d^3 \/ (27 epsilon_0 A))$ で、そのとき $x = d \/ 3$。]

    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 9mm, row-gutter: 5pt, align: center + bottom,
        fig-v2, fig-w,
        [(a) つり合いの位置と $V^2$], [(b) 電池の分も入れたエネルギー],
      )
    }, [(a) 青の実線は安定、赤の破線は不安定なつり合い。$V^2 = 0.75 V_"c"^2$ では、つり合いの位置は $x approx 0.16 d$ と $0.55 d$ の2つ。(b) $0.75 V_"c"^2$（緑）には谷と山があり、$1.3 V_"c"^2$（紫の破線）にはどちらもない。])

    #strong[(2)]　静電容量は $C = epsilon_0 A \/ (d - x)$ で、静電エネルギーは $C V^2 \/ 2$ です。板が近づいて $C$ が $dif C$ だけ増えると、静電エネルギーは $V^2 dif C \/ 2$ だけ増えます。同時に、電池から電荷 $V dif C$ が流れこみ、電池は $V times V dif C = V^2 dif C$ の仕事をします。電池にたくわえられたエネルギーは、その分だけ減ります。

    静電エネルギーと電池のエネルギーを合わせた変化は
    $ 1 / 2 V^2 dif C - V^2 dif C = -1 / 2 V^2 dif C $
    で、マイナスになります。これにばねのエネルギー $k x^2 \/ 2$ を足すと、問題文の $W$ になります。
    $ W(x) = 1 / 2 k x^2 - 1 / 2 C V^2 = 1 / 2 k x^2 - (epsilon_0 A V^2) / (2 (d - x)) $

    $1 \/ (d - x)$ を $x$ で微分すると $1 \/ (d - x)^2$ なので
    $ -(dif W) / (dif x) = -k x + (epsilon_0 A V^2) / (2 (d - x)^2) $
    です。1つ目はばねが引き戻す力、2つ目は (1) の電気の力で、たしかに力の和です。

    つり合いの位置は、$W$ の傾きが0の点です。谷なら、少しずれたときに谷底へ戻す力がはたらくので安定、山なら不安定です。もう1回微分すると
    $ (dif^2 W) / (dif x^2) = k - (epsilon_0 A V^2) / (d - x)^3 $
    です。つり合いの位置では $epsilon_0 A V^2 = 2 k x (d - x)^2$ なので、これを入れて
    $ (dif^2 W) / (dif x^2) = k - (2 k x) / (d - x) = (k (d - 3 x)) / (d - x) $
    となります。$x < d \/ 3$ のつり合いは谷で安定、$x > d \/ 3$ のつり合いは山で不安定です（図2(b)）。$V$ を0から上げていくとき、板がいるのは、安定なほうの位置です。
    #kotae[マイナスは、電池のエネルギーが、静電エネルギーの増えた分の2倍減るから。$x < d \/ 3$ のほうは安定、$x > d \/ 3$ のほうは不安定。]

    #strong[(3)]　電池を切り離すと、電荷 $Q$ が一定です。あいだの電場は $E = Q \/ (epsilon_0 A)$ で、間隔によらないので、電気の力も
    $ F_"電" = epsilon_0 / 2 E^2 A = Q^2 / (2 epsilon_0 A) $
    で一定です。つり合いの条件 $k x = F_"電"$ から
    $ x = Q^2 / (2 epsilon_0 A k) $
    です。$x < d$ なので、このつり合いがあるのは $Q^2 < 2 epsilon_0 A k d$ のときです。

    この位置から $x$ が少し増えると、ばねの力 $k x$ だけが大きくなり、電気の力は変わらないので、板は引き戻されます。少し減れば、逆に電気の力が勝って、もとの位置へ引かれます。したがって、$x$ が $d \/ 3$ をこえていても、いつも安定です。

    違いは、近づいたときの電気の力の変わり方にあります。ポテンシャルの差が一定なら、板が近づくほど電池から電荷が流れこみ、力は $1 \/ (d - x)^2$ で強くなります。$x$ が $d \/ 3$ をこえると、その増え方が、ばねの力の増え方を上回ります。電荷が一定なら、電荷が増えないので、力は強くなりません。
    #kotae[$x = Q^2 \/ (2 epsilon_0 A k)$（$Q^2 < 2 epsilon_0 A k d$ のとき）で、いつも安定。電荷が増えないので、近づいても電気の力が強くならないから。]

    #strong[(4)]　$V_"c"^2$ の式に数を入れます。
    $ V_"c"^2 = (8 times 1.0 times (3.0 times 10^(-6))^3) / (27 times 8.85 times 10^(-12) times 1.0 times 10^(-8)) = (2.16 times 10^(-16)) / (2.39 times 10^(-18)) approx 90 space "V"^2 $
    平方根をとって $V_"c" approx 9.5$~V です。

    $V$ をゆっくり上げると、板は安定なつり合いの位置をたどって、$x = d \/ 3 = 1.0$~μm まで近づきます。$V$ が $V_"c"$ をわずかにこえると、つり合いの位置がなくなり、どの $x$ でも電気の力がばねの力を上回ります。板は、残りの 2.0 μm を一気に動いて、固定した板にぶつかります。
    #kotae[$V_"c" approx 9.5$~V。$x = 1.0$~μm まで近づいたあと、急に閉じる。]
  ]
  #verify(
    unit: [$epsilon_0$ の単位は F/m = C²/(N·m²) なので、$k d^3 \/ (epsilon_0 A)$ は (N/m) × m³ ÷ (C²/N) = (N·m/C)² = V² です。],
    limit: [$V$ が小さいとき、$x$ も小さいので $(d - x)^2 approx d^2$ とみなせて、$x approx epsilon_0 A V^2 \/ (2 k d^2)$ です。板が動かないときの力を $k$ で割ったものになります。$V = 0$ なら $x = 0$ です。],
    number: [ポテンシャルの差が $V_"c"$ のとき、縮んだあとの間隔は 2.0 μm です。電気の力を計算すると
      $ (epsilon_0 A V_"c"^2) / (2 (d - x)^2) = (8.85 times 10^(-20) times 90) / (2 times (2.0 times 10^(-6))^2) approx 1.0 times 10^(-6) "N" $
      です。ばねの力 $k x = 1.0 times 1.0 times 10^(-6)$~N と、つり合っています。],
  )
  #pitfall[
    #slip([力を（電荷）×（あいだの電場）$= Q V \/ (d - x)$ とする], [あいだの電場の半分は、動く板の電荷が自分でつくったものです。力は、その半分です。], [力が2倍になり、$V_"c"$ が $1 \/ sqrt(2)$ 倍の約 6.7 V になります。(2) の $-upright(d) W \/ upright(d) x$ と合わないことで気づけます。])
    #slip([$W$ の2つ目の項を $+C V^2 \/ 2$ とする], [電池がした仕事を数えていません。電池のエネルギーは、静電エネルギーの増えた分の2倍減ります。], [$-upright(d) W \/ upright(d) x$ の電気の力が、板を遠ざける向きになります。逆の符号の電荷をもつ板が反発することになり、おかしいとわかります。])
    #slip([(3) でも「$d \/ 3$ をこえると閉じる」とする], [$d \/ 3$ は、力が $1 \/ (d - x)^2$ で強くなる場合の答えです。], [電荷一定の力の式には $d - x$ がありません。力が $x$ で変わるかを、先に見ます。])
  ]
  #further[
    数 μm のすき間をもつ小さな機械は、電子回路と同じ板の上に作られ、加速度センサーやスイッチに使われています。急に閉じる性質は、スイッチでは役に立ち、センサーではさけなければなりません。すき間に電気を通さない物質を入れると力がどう変わるかは、第22巻第5節「誘電体とエネルギー」で扱います。
  ]
]
