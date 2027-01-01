#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：横 a/r₀ = u/cosh u、縦 A/(2πr₀²) = tanh u + u/cosh²u。青（実線）は u ≤ 1.1997（太い膜）、橙（破線）は u ≥ 1.1997（細い膜）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 11.5
  let sy = 3.3
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let us = 1.19968
  let P(u) = (u / calc.cosh(u) * sx, (calc.tanh(u) + u / calc.pow(calc.cosh(u), 2)) * sy)
  xy-axes(x0: 0, x1: 0.72, y0: 0, y1: 1.3, sx: sx, sy: sy, xt: (0.2, 0.4), yt: (0.5, 1), xl: [$a \/ r_0$], yl: [$A \/ (2 pi r_0^2)$])
  // 平らな膜2枚
  line((0, sy), (0.72 * sx, sy), stroke: (paint: c.green, thickness: 1pt, dash: "dash-dotted"))
  content((0.3 * sx, sy - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.green)[平らな膜2枚])
  curve(P, 0, us, n: 120, stroke: (paint: c.blue, thickness: 1.5pt))
  curve(P, us, 7, n: 200, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  content((0.2 * sx, 0.36 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[太い膜])
  content((0.32 * sx, 1.07 * sy), anchor: "south", lab(size: 8.5pt, fill: c.orange)[細い膜])
  // とがった点
  let tip = P(us)
  line((tip.at(0), 0), tip, stroke: dot)
  line((0, tip.at(1)), tip, stroke: dot)
  circle(tip, radius: 0.075, fill: c.red, stroke: 0.6pt + white)
  content((tip.at(0) + 0.05, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[0.66])
  content((-0.12, tip.at(1)), anchor: "east", lab(size: 8pt, fill: c.sub)[1.20])
  // 面積が等しくなる点
  let q = P(0.63923)
  line((q.at(0), 0), q, stroke: dot)
  circle(q, radius: 0.065, fill: c.green, stroke: 0.6pt + white)
  content((q.at(0), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[0.53])
  content((tip.at(0) + 0.1, tip.at(1) + 0.05), anchor: "south", lab(size: 8pt, fill: c.red)[ここで切れる])
})

#solution([2], level: "hatten", title: [輪をどこまで離せるか：膜が切れるまで], aim: [単位のない1つの変数 $u$ で、間隔と面積の両方を書き、そのグラフから、つり合いの形がなくなるところを読むこと。「停留」と「最小」を使い分けて、現象を説明すること。], fuda: "12-3, 12-4, 2-7", back: [第3節の停留の条件、第4節の最小回転面、第2巻第7節の双曲線関数])[
  #plan[
    輪の条件 $r_0 = c cosh (a \/ c)$ と面積の積分を、どちらも $u = a \/ c$ で書きます。すると、$r_0$ を決めたときの膜は、$u$ という1つの数で並べられます。$u$ が小さいほうが太い膜、大きいほうが細い膜です。

    $dif A \/ upright(d) a$ は、$A$ と $a$ をそれぞれ $u$ で微分した比で求めます。2つの膜の大小は、$A$ を直接比べず、2つの膜が1つになる点から、$dif A \/ upright(d) a$ を積分して比べます。
  ]
  #solve[
    #strong[(1)]　輪の上で $y = r_0$ なので、$r_0 = c cosh (a \/ c) = c cosh u$ です。$a = c u$ をこれで割ると、$c$ が消えます。
    $ a / r_0 = u / (cosh u) $

    次に、面積です。$x$ 軸のまわりに回した面の面積は $2 pi integral y sqrt(1 + y'^2) dif x$（$y' = upright(d) y \/ upright(d) x$）です。$y' = sinh (x \/ c)$ なので、$sqrt(1 + y'^2) = cosh (x \/ c)$ で
    $ A = 2 pi c integral_(-a)^a cosh^2 x / c dif x $
    です。$cosh^2 w = (1 + cosh 2 w) \/ 2$ を使って積分します。
    $ A = 2 pi c [x / 2 + c / 4 sinh (2 x) / c]_(-a)^a = 2 pi c (a + c / 2 sinh 2 u) $
    $a = c u$ と $sinh 2 u = 2 sinh u cosh u$ を入れると、$A = 2 pi c^2 (u + sinh u cosh u)$ です。これを $2 pi r_0^2 = 2 pi c^2 cosh^2 u$ で割ると、$c$ が消えます。
    $ A / (2 pi r_0^2) = tanh u + u / (cosh^2 u) $

    #strong[いちばん遠く]まで離すには、$a \/ r_0 = u \/ cosh u$ を最大にします。商の微分から
    $ upright(d) / (upright(d) u) (u / (cosh u)) = (cosh u - u sinh u) / (cosh^2 u) = (1 - u tanh u) / (cosh u) $
    #par(justify: false)[です。$u tanh u$ は、$u > 0$ で0から限りなく大きくなるまで増え続けるので、1になる $u$ はただ1つです。それより手前では $a \/ r_0$ が増え、先では減るので、最大の条件は $u tanh u = 1$ です。$1.20 times 0.834 approx 1.00$ なので、$u approx 1.20$ で、このとき $a \/ r_0 approx 1.20 \/ 1.81 approx 0.66$ です。]

    面積の式に、この条件を入れます。$tanh u = 1 \/ u$ で、$1 \/ cosh^2 u = 1 - tanh^2 u = 1 - 1 \/ u^2$ です（$cosh^2 u - sinh^2 u = 1$ を $cosh^2 u$ で割りました）。
    $ A / (2 pi r_0^2) = 1 / u + u (1 - 1 / u^2) = u $
    $1 \/ u$ が打ち消し合い、面積の比は $u$ そのものになります。

    #kotae[$a \/ r_0 = u \/ cosh u$、$A \/ (2 pi r_0^2) = tanh u + u \/ cosh^2 u$。\ いちばん遠いのは $u tanh u = 1$（$u approx 1.20$、$a \/ r_0 approx 0.66$）のときで、面積はちょうど $u$ 倍、約 1.20 倍。]

    #strong[(2)]　$r_0$ を変えないので、(1) の2つの式で変わるのは $u$ だけです。$a$ と $A$ を、それぞれ $u$ で微分します。$tanh u$ の微分は $1 \/ cosh^2 u$ です。
    $ (dif a) / (dif u) &= r_0 (cosh u - u sinh u) / (cosh^2 u) \
      (dif A) / (dif u) &= 2 pi r_0^2 (1 / (cosh^2 u) + 1 / (cosh^2 u) - (2 u sinh u) / (cosh^3 u)) = 4 pi r_0^2 (cosh u - u sinh u) / (cosh^3 u) $
    同じ形の $cosh u - u sinh u$ が、両方にあります。比をとると約されて、$r_0 = c cosh u$ から
    $ (dif A) / (dif a) = (4 pi r_0) / (cosh u) = 4 pi c $
    です。割り算ができるのは $u tanh u != 1$ のときで、太い膜でも細い膜でも、同じ式になります。

    #strong[大小を比べます]。$a$ をいちばん大きな値 $a_"max"$ にすると、2つの膜は同じ1つの膜になり、面積も同じ値 $A_"max"$ です。そこから $a$ を小さくしていくと、どちらの膜でも
    $ A(a) = A_"max" - integral_a^(a_"max") 4 pi c dif a' $
    です（$a'$ は積分の変数）。太い膜は、どの $a'$ でも、細い膜より $c$ が大きいので、引かれる量が大きくなります。したがって、同じ $a$ では、細い膜のほうが面積が大きくなります。

    #strong[グラフ]は、$u$ を0から大きくしながら点を打つと描けます（図2）。太い膜は、原点から傾き2で出発します。縦軸と横軸をそれぞれ $2 pi r_0^2$ と $r_0$ で割ったので、傾きは $4 pi c dot r_0 \/ (2 pi r_0^2) = 2 c \/ r_0$ で、$a -> 0$ では $c -> r_0$ だからです。

    細い膜は、$u -> infinity$ で $(0, 1)$ に近づき、そこでの傾きは0です。くびれが糸のように細くなり、ほとんど平らな膜2枚になります。2本の曲線は $(0.66, 1.20)$ で、同じ傾きになってつながり、とがります。

    #zu([2], fig2, [2つの膜の面積。青の実線は太い膜、橙の破線は細い膜。緑の一点鎖線は平らな膜2枚の面積。太い膜は $a \/ r_0 approx 0.53$ で緑の線をこえ、$0.66$ で細い膜とつながって終わる。])

    #kotae[$dif A \/ upright(d) a = 4 pi c$。同じ $a$ では、細い膜のほうが面積が大きい。グラフは図2。]

    #strong[(3)]　$u = 0.64$ を (1) の式に入れます。
    $ a / r_0 = 0.64 / 1.21 approx 0.53, quad A / (2 pi r_0^2) approx 0.565 + 0.64 / 1.21^2 approx 0.565 + 0.437 approx 1.00 $
    太い膜の面積は、平らな膜2枚とほぼ同じです。$dif A \/ upright(d) a > 0$ なので、輪をさらに離すと、平らな膜2枚より大きくなります。

    #strong[それでも切れない理由]。膜の形は、少しずつしか変わりません。面積が減る向きへ形が動くので、膜が切れるには、いまの形のすぐ近くに、面積のより小さい形がなければなりません。

    ところが太い膜は、近くのどの形よりも面積が小さい形です。平らな膜2枚は、もっと面積が小さいのですが、近くの形ではありません。そこへ行くにはくびれを細くしていくことになり、途中で面積がいったん増えます。細い膜は、その途中にある、面積が停留するけれども最小ではない形です。「どの形よりも小さい」のではなくても、「近くのどの形よりも小さい」なら、膜はとどまれるのです。

    #strong[切れるところ]は、とどまれる形がなくなるところです。$a \/ r_0$ が約 0.66 に近づくと、太い膜と細い膜の面積の差はなくなっていき、0.66 で2つは1つになります。それより離すと、停留する形がなくなります。どの形からでも面積を減らせるので、くびれは細くなり続けて切れ、2枚の平らな膜が残ります。

    #strong[1つの輪を引く力]の大きさを $F$ とします。2つの輪を両側から同じ力で、それぞれ $dif a$ だけゆっくり引くと、引く力のする仕事は、2つの輪の分を合わせて $2 F dif a$ です。これが、面積を増やす仕事 $tau dif A = 4 pi tau c dif a$ に等しいので、$2 dif a$ で割って次のとおりです。
    $ F = 2 pi tau c $

    切れる直前には $u approx 1.20$ で、$c = r_0 \/ cosh u approx 5.0 \/ 1.81 approx 2.8$~cm です。輪の間隔と引く力は、次のとおりです。
    $ 2 a = 2 times 5.0 times 1.20 / 1.81 approx 6.6 "cm" $
    $ F = 2 times 3.14 times 0.050 times (5.0 times 10^(-2)) / 1.81 approx 8.7 times 10^(-3) "N" $

    #kotae[$u = 0.64$ で面積の比は約 1.00。太い膜は近くのどの形よりも面積が小さいので、とどまれる。\ 切れるのは、停留する形がなくなる $a \/ r_0 approx 0.66$。\ 引く力は $F = 2 pi tau c$。直前の間隔は約 6.6 cm、力は約 $8.7 times 10^(-3)$~N。]
  ]
  #verify(
    unit: [$dif A \/ upright(d) a$ の単位は $"m"^2\/"m" = "m"$ で、$4 pi c$ と同じです。$tau$ は、仕事を面積で割った $"J/m"^2 = "N/m"$ なので、$2 pi tau c$ の単位は N です。],
    limit: [$a$ が $r_0$ よりずっと小さいとき、$u$ も小さく、$A \/ (2 pi r_0^2) approx 2 u approx 2 a \/ r_0$、つまり $A approx 4 pi r_0 a$ です。これは、半径 $r_0$、長さ $2 a$ の円筒の側面積です。くびれがほとんどなく、円筒に近いことと合っています。],
    number: [(1) の「ちょうど $u$ 倍」を、数値で確かめます。面積の式に $u = 1.20$ を入れると、1つ目の項は 0.834、2つ目の項は $1.20 \/ 1.81^2 approx 0.366$ です。和は 1.20 で、$u$ と同じになります。],
    other: [引く力は、くびれのところで膜を切って考えても求まります。切り口は、まわりの長さが $2 pi c$ の円です。幅 $w$ の膜を $Delta x$ だけのばす仕事は $tau w Delta x$ なので、膜は、切り口 1 m あたり $tau$ の力で引きます。全体では $2 pi c tau$ で、同じ答えです。],
  )
  #pitfall[
    #slip([(2) で、$c$ を止めたまま $A = 2 pi c (a + (c \/ 2) sinh (2 a \/ c))$ を $a$ で微分する], [$c$ を止めて $a$ を大きくすると、輪の半径 $c cosh (a \/ c)$ まで大きくなります。止めるのは $r_0$ です。], [答えは $4 pi c cosh^2 u$ になります。$u$ が小さいうちは $4 pi c$ とほとんど同じで気づけませんが、$u = 1.20$ では約 3.3 倍です。$c$ だけの式にならないことで気づけます。])
    #slip([平らな膜2枚より面積が大きくなったところで、膜が切れるとする], [近くの形だけでなく、遠くの形とも比べてしまっています。], [切れる間隔が、$2 times 0.53 times 5.0 approx 5.3$~cm になります。このとき太い膜はまだ停留していて、近くのどの形よりも面積が小さいことを思い出すと気づけます。])
    #slip([引く力を $F = tau (dif A \/ upright(d) a) = 4 pi tau c$ とする], [$a$ を $dif a$ だけ増やすと、輪の間隔 $2 a$ は $2 dif a$ 増えます。], [くびれで切った切り口の長さは $2 pi c$ しかなく、力が $2 pi tau c$ をこえないことで気づけます。])
  ]
  #further[
    $r_0$ が2倍の輪でも、切れるときの $a \/ r_0$ は同じ 0.66 です。膜の形を決める式に、長さをもつ量が $a$ と $r_0$ しか入っていないからです。では、$tau$ が大きい膜のほうが、遠くまで離せるでしょうか。答えは「変わらない」です。$tau$ はエネルギー全体にかかるだけで、停留する形を変えません。
  ]
]
