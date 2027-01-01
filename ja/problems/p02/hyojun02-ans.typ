#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：U/D = (1 − e^(−u))²（u = αy）と放物線 u²、E = 0.36D の線と折り返し点
#let fig-u2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 2.3)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.15 * sx, 0), (3.45 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 1.42 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.45 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$alpha y$])
  content((0, 1.42 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$U$])
  for (k, tx) in ((-1, [$-1$]), (1, [$1$]), (2, [$2$]), (3, [$3$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  // y が大きいときに近づく値 D
  line((-0.75 * sx, sy), (3.3 * sx, sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  content((3.3 * sx + 0.08, sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$U = D$])
  // 放物線
  curve(u => (u * sx, u * u * sy), -1.13, 1.13, n: 60, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((1.13 * sx + 0.1, 1.27 * sy), anchor: "west", lab(fill: c.orange)[$D alpha^2 y^2$])
  // U
  curve(u => (u * sx, calc.pow(1 - calc.exp(-u), 2) * sy), -0.757, 3.3, n: 140, stroke: (paint: c.blue, thickness: 1.4pt))
  content((2.35 * sx, 0.74 * sy), anchor: "north-west", lab(fill: c.blue)[$U(y)$])
  // E = 0.36D
  let (u1, u2) = (-calc.ln(1.6), -calc.ln(0.4))
  line((u1 * sx, 0.36 * sy), (u2 * sx, 0.36 * sy), stroke: (paint: c.red, thickness: 1.0pt))
  for u in (u1, u2) {
    line((u * sx, 0), (u * sx, 0.36 * sy), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
    circle((u * sx, 0.36 * sy), radius: 0.05, fill: c.red, stroke: none)
  }
  content((u2 * sx + 0.14, 0.33 * sy), anchor: "west", lab(fill: c.red)[$E = 0.36 D$])
  let um = (u1 + u2) / 2
  line((um * sx, 0.36 * sy - 0.1), (um * sx, 0.36 * sy + 0.1), stroke: (paint: c.red, thickness: 1.0pt))
  content((um * sx + 0.04, 0.36 * sy + 0.14), anchor: "south", lab(size: 8pt, fill: c.red)[中点])
})

#solution([2], level: "hyojun", title: [左右の傾きが違う谷：あたためるとのびるわけ], aim: [谷の底のまわりの展開で、2次の項（ばね）の次に来る3次の項が、どんな現象を起こすかを読むこと。正確な式と展開を比べて、原因の項を突きとめること。], fuda: "2-2, 2-4, 1-10", back: [第4節のポテンシャルエネルギーの谷の近くの展開、第2節の自然対数、第1巻第10節の折り返し点])[
  #plan[
    この谷は、底のごく近くでは2次の項だけで表せて、ばねと同じ形になり、左右は対称です。左右の違いは、その次の3次の項に現れます。そこでまず3次まで展開し、グラフの左右の違いと見比べます。

    折り返し点は、運動エネルギーが0になるところ、つまり $U(y) = E$ の解です。この $U$ では自然対数で正確に解けるので、正確な中点と、3次まで展開した式から出る中点を比べれば、どの項が中点をずらしたのかがわかります。
  ]
  #solve[
    #strong[(1)]　$u = alpha y$ とおきます。$ee^(-u)$ を3次まで展開すると $1 - u + u^2 \/ 2 - u^3 \/ 6$ なので
    $ 1 - ee^(-u) approx u - u^2 / 2 + u^3 / 6 $
    です。これを2乗して、$u$ の3次までの項を集めます。$u^2$ は $u times u$ から、$u^3$ は $u times (-u^2 \/ 2)$ の2つ分から出ます。$u^3 \/ 6$ の項は、かけても4次以上にしかならないのでここでは省けます。
    $ (1 - ee^(-u))^2 approx u^2 - u^3 $
    $u = alpha y$ に戻して $D$ をかけると
    $ U(y) approx D alpha^2 y^2 - D alpha^3 y^3 $
    となります。揺れがごく小さければ、3次の項は2次の項よりずっと小さくなります。残った $D alpha^2 y^2$ を、ばねのポテンシャルエネルギー $(1 \/ 2) k y^2$ と比べると、$k = 2 D alpha^2$ です。
    #kotae[$U approx D alpha^2 y^2 - D alpha^3 y^3$。ばね定数にあたる値は $2 D alpha^2$。]

    #strong[(2)]　$U \/ D = (1 - ee^(-u))^2$ に、$u = alpha y$ の値を入れます。$ee^(-1 \/ 2) = 1 \/ 1.65$ のように、与えられた値の逆数を使います。
    #align(center, table(columns: 7, align: center + horizon, inset: (x: 8pt, y: 5pt), stroke: 0.5pt + c.sub,
      [$u$], [$-1 \/ 2$], [$0$], [$1 \/ 2$], [$1$], [$2$], [$3$],
      [$ee^(-u)$], [$1.65$], [$1$], [$0.606$], [$0.368$], [$0.135$], [$0.0498$],
      [$(1 - ee^(-u))^2$], [$0.42$], [$0$], [$0.155$], [$0.40$], [$0.75$], [$0.90$],
    ))
    $u$ が大きくなると $ee^(-u)$ は0に近づくので、$U$ は $D$ に近づきます。いっぽう $u$ が負の向きに大きくなると、$ee^(-u)$ が大きくなり、$U$ は限りなく大きくなります。これらをつなぐと図1です。

    #zu([1], fig-u2, [$U(y)$（青の実線）は、谷の底の近くでは放物線 $D alpha^2 y^2$（橙の破線）に重なるが、左では放物線より急に、右ではゆるやかになり、$D$（点線）に近づく。$E = 0.36 D$ の揺れは2つの赤い点のあいだを往復し、その中点は $alpha y approx 0.22$ にある。])

    同じ $1 \/ 2$ だけずれたところで比べると、放物線 $D alpha^2 y^2$ の値は左右とも $0.25 D$ です。$U$ は、左ではそれより大きい $0.42 D$、右では小さい $0.155 D$ です。間隔が広がる側（$y > 0$）の坂がゆるやかで、縮む側が急です。(1) の3次の項 $-D alpha^3 y^3$ が、$y > 0$ では負、$y < 0$ では正になることと合っています。
    #kotae[値は順に 0.42、0、0.155、0.40、0.75、0.90。グラフは図1で、\ $y$ が大きいと $D$ に近づく。ゆるやかなのは、間隔が広がる側（$y > 0$）。]

    #strong[(3)]　折り返し点では運動エネルギーが0なので、$U(y) = E$ です。$epsilon = sqrt(E \/ D)$ とおくと、$0 < epsilon < 1$ で
    $ (1 - ee^(-alpha y))^2 = epsilon^2 quad "つまり" quad 1 - ee^(-alpha y) = plus.minus epsilon $
    です。$ee^(-alpha y) = 1 minus.plus epsilon$ は正の数なので、両辺の自然対数をとって $y$ を求められます。
    $ y_2 = - 1 / alpha ln (1 - epsilon), quad y_1 = - 1 / alpha ln (1 + epsilon) $
    $1 - epsilon < 1$ なので $y_2 > 0$、$1 + epsilon > 1$ なので $y_1 < 0$ です。

    中点を求めます。対数の和は積の対数になり、$(1 - epsilon)(1 + epsilon) = 1 - epsilon^2 = 1 - E \/ D$ なので
    $ y_upright(m) = - 1 / (2 alpha) (ln (1 - epsilon) + ln (1 + epsilon)) = - 1 / (2 alpha) ln (1 - E / D) $
    となり、問題文の式になりました。$E \/ D$ が小さいときは、$ln (1 + x) approx x$ を $x = -E \/ D$ として使うと
    $ y_upright(m) approx E / (2 alpha D) $
    となり、中点は $E$ に比例して外へずれます。

    $E = 0.36 D$ では $epsilon = 0.6$ なので、$y_2 = -ln 0.4 \/ alpha approx 0.916 \/ alpha$、$y_1 = -ln 1.6 \/ alpha approx -0.470 \/ alpha$ です。中点は $(0.916 - 0.470) \/ (2 alpha) = 0.223 \/ alpha$ です。
    #kotae[$y_2 = -ln (1 - sqrt(E \/ D)) \/ alpha$、$y_1 = -ln (1 + sqrt(E \/ D)) \/ alpha$、小さい $E$ で $y_upright(m) approx E \/ (2 alpha D)$。\ $E = 0.36 D$ では、$y_1 approx -0.470 \/ alpha$、$y_2 approx 0.916 \/ alpha$、$y_upright(m) approx 0.223 \/ alpha$。]

    #strong[(4)]　$U$ が $D alpha^2 y^2$ だけなら、折り返し点は $y = plus.minus epsilon \/ alpha$ で、中点はいつも0です。$E$ が大きくなっても、揺れの範囲が左右に同じだけ広がるので、中点は動きません。

    次に、3次の項も残します。$u = alpha y$ と書くと、$U = E$ は
    $ u^2 (1 - u) = epsilon^2 $
    です。両辺を $1 - u$ で割って平方根をとり、$(1 - u)^(-1 \/ 2) approx 1 + u \/ 2$ を使うと
    $ u = plus.minus epsilon (1 - u)^(-1 \/ 2) approx plus.minus epsilon (1 + u / 2) $
    です。右辺の $u$ は小さな補正の中にあるので、1次の値 $u approx plus.minus epsilon$ を入れれば足ります。同じ符号どうしをかけるので、補正はどちらの折り返し点でも正です。
    $ u approx plus.minus epsilon (1 plus.minus epsilon / 2) = plus.minus epsilon + epsilon^2 / 2 $

    つまり、右の折り返し点は $epsilon^2 \/ 2$ だけ遠くなり、左の折り返し点は $epsilon^2 \/ 2$ だけ近くなります。中点は $u = epsilon^2 \/ 2$、$y$ に戻すと
    $ y_upright(m) approx epsilon^2 / (2 alpha) = E / (2 alpha D) $
    で、(3) の正確な式から出した値と一致します。2次の項だけでは0だった中点が、3次の項を入れただけで正しい値になったので、中点をずらしたのは3次の項です。

    物をあたためると、原子の揺れのエネルギー $E$ が大きくなります。揺れの範囲は、坂のゆるやかな、間隔が広がる側へ大きくのび、範囲の真ん中が外へずれます。そのため、原子の間隔は、ならして見ると広がります。

    $E$ が $D$ に近づくと、$1 - epsilon$ が0に近づくので、$y_2 = -ln (1 - epsilon) \/ alpha$ は限りなく大きくなります。広がる側の折り返し点がなくなり、間隔がどこまでも広がる、つまり結びつきが切れるのです。$D$ は、結びつきを切るのに要るエネルギーです。
    #kotae[放物線なら中点は0のまま。3次の項は、両方の折り返し点を外の向きへ $E \/ (2 alpha D)$ だけずらす。\ $E$ が $D$ に近づくと $y_2$ は限りなく大きくなり、結びつきが切れる。]
  ]
  #verify(
    unit: [$alpha y$ は指数に入るので、単位のない数です。だから $1 \/ alpha$ は長さです。$E \/ D$ は単位のない数なので、$y_upright(m) = E \/ (2 alpha D)$ も長さになります。$2 D alpha^2$ は J を m² で割った N/m で、ばね定数の単位です。],
    limit: [$E -> 0$ では、$y_1$、$y_2$、$y_upright(m)$ のどれも0に近づきます。揺れがなければ、間隔はつり合いのままだということです。],
    number: [$E = 0.01 D$ なら、正確な中点は $-ln 0.99 \/ (2 alpha) approx 0.00503 \/ alpha$、1次の式では $0.005 \/ alpha$ で、よく合います。$E = 0.36 D$ では、正確な値 $0.223 \/ alpha$ に対して $0.18 \/ alpha$ で、揺れが大きいと、次の次数の項も無視できません。],
  )
  #pitfall[
    - (1) で、$1 - ee^(-u) approx u$ と1次で止めてから2乗する誤りです。$U approx D u^2$ となって、3次の項が消えます。3次の項まで求めるには、2乗する前に2次の項 $-u^2 \/ 2$ を残します。(2) の値は左右で違うのに、式が左右対称になってしまうことで気づけます。
    - (3) で、$1 - ee^(-alpha y) = epsilon$ だけを解いて、負のほうを落とす誤りです。$y_2$ しか出ません。エネルギー図に高さ $E$ の線を引くと、谷の両側で1回ずつ交わるので、解は2つあるはずです。
    - (4) で、「両方の折り返し点が外側へ同じだけ遠ざかる」と考える誤りです。それなら中点は動きません。右は遠くなり、左は近くなる（どちらも $y$ の正の向きへずれる）ので、中点が動きます。$E = 0.36 D$ の値で、$0.916 > 0.6 > 0.470$ となることを見て確かめられます。
  ]
  #further[
    中点は、時間で平均した位置とは違います。物体は、ゆるやかな坂の側に長くとどまるので、$E$ が小さいときの時間の平均は $3 E \/ (4 alpha D)$ で、中点の1.5倍です。どちらも $E$ に比例することは同じです。実際の固体では、原子がたくさんつながっていることなど、ほかにも考えることがあります。3次の項を量子力学で扱う方法は、第43巻第2節「2次の摂動」に出てきます。
  ]
]
