#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：M = 3m（θ = 30°）のときの点 (X, Y) の動き。円の半径 √M V0。角は 180°、−120°、120°、−60°、60°、0°
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 2.1
  let th = 30deg
  let st = (paint: c.sub, thickness: 0.5pt)
  let P(a, l) = (l * calc.cos(a), l * calc.sin(a))
  // もう衝突しない扇形
  let pts = ((0, 0),)
  for k in range(16) { pts.push(P(th * k / 15, r)) }
  line(..pts, close: true, fill: c.green-l, stroke: none)
  circle((0, 0), radius: r, stroke: (paint: c.line, thickness: 0.8pt))
  line((-r - 0.7, 0), (r + 1.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -r - 0.35), (0, r + 0.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((r + 1.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$X$])
  content((0, r + 0.56), anchor: "south", lab(size: 8pt, fill: c.sub)[$Y$])
  // 角 θ の直線
  line(P(th, -r - 0.35), P(th, r + 0.75), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  let e = P(th, r + 0.8)
  content((e.at(0) + 0.03, e.at(1)), anchor: "west", lab(size: 8pt, fill: c.orange)[$V = v$ の直線])
  arc((0, 0), start: 0deg, stop: th, radius: 0.75, anchor: "origin", stroke: (paint: c.orange, thickness: 0.7pt))
  content((0.82, 0.21), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$theta$])
  // 点の動き
  let angs = (180deg, -120deg, 120deg, -60deg, 60deg, 0deg)
  for k in range(5) {
    let a = P(angs.at(k), r)
    let b = P(angs.at(k + 1), r)
    arr(a, b, color: if calc.rem(k, 2) == 0 { c.blue } else { c.red }, w: 1.1pt, s: 0.5)
  }
  for (k, a) in angs.enumerate() {
    circle(P(a, r), radius: 0.055, fill: c.ink, stroke: none)
    let off = if k == 0 { (-0.1, 0.1) } else if k == 5 { (0.1, -0.1) } else { (0, 0) }
    let q = P(a, r + 0.26)
    if k == 0 { content((-r - 0.1, 0.1), anchor: "south-east", lab(size: 8.5pt)[はじめ]) } else if k == 5 { content((r + 0.1, -0.1), anchor: "north-west", lab(size: 8.5pt)[5]) } else { content(q, lab(size: 8.5pt)[#k]) }
  }
})

#solution([3], level: "hatten", title: [壁と2つの物体：衝突を、回転で数える], aim: [保存則を「長さと1つの成分が変わらない操作」と読みかえ、衝突を折り返し、衝突2回を回転として、くり返しを角で数えること。], fuda: "8-2, 8-7, 8-8, 5-2", back: [第2節の回転行列と行列の積、第7節の正規直交基底での成分、第8節の折り返しと回転、第5巻第2節の弾性衝突])[
  #plan[
    衝突を1回ずつ計算すると、回数が多いときに手に負えません。くり返しに共通の形を探します。

    $X$、$Y$ と目盛りを変えると、運動エネルギーの2倍が $X^2 + Y^2$、つまり原点からの距離の2乗になります。どの衝突でも運動エネルギーは変わらないので、点は1つの円の上を動きます。A と B の衝突では、さらに運動量が変わりません。これは「ある向きの成分が変わらない」ことなので、操作は折り返しに決まります。

    折り返し2回は回転なので、角を追えば、何回目で止まるかがわかります。
  ]
  #solve[
    #strong[(1)]　運動エネルギーの和は
    $ 1 / 2 M V^2 + 1 / 2 m v^2 = 1 / 2 (X^2 + Y^2) $
    です。弾性衝突では、これが変わりません。つまり、どの衝突でも、点 $(X, Y)$ の原点からの距離は変わりません。

    #strong[A と B の衝突]。運動量の和 $M V + m v = sqrt(M) X + sqrt(m) Y$ も変わりません。そこで、$(sqrt(M), sqrt(m))$ の向きの単位ベクトル $bold(f)_1$ と、それに直交する単位ベクトル $bold(f)_2$ をとります。
    $ bold(f)_1 = (cos theta, sin theta), quad bold(f)_2 = (-sin theta, cos theta), quad tan theta = sqrt(m / M) $
    この正規直交基底での $(X, Y)$ の成分を、$c_1 = X cos theta + Y sin theta$、$c_2 = -X sin theta + Y cos theta$ とします。

    $cos theta = sqrt(M) \/ sqrt(M + m)$、$sin theta = sqrt(m) \/ sqrt(M + m)$ なので、運動量の和は $sqrt(M + m) thin c_1$ です。したがって、衝突で $c_1$ は変わりません。距離の2乗 $c_1^2 + c_2^2$ も変わらないので、$c_2^2$ も変わらず、$c_2$ はそのままか、符号が変わるかのどちらかです。

    $c_2$ がそのままなら、2つの速度は変わらず、衝突は起こっていません。したがって、衝突では #strong[$c_1$ がそのままで、$c_2$ の符号だけが変わります]。これは、$bold(f)_1$ に平行な直線（$X$ 軸と角 $theta$ をなす直線）についての折り返しです。

    この直線の上では $Y = X tan theta$、つまり $sqrt(m) v = sqrt(m \/ M) sqrt(M) V$ で、$v = V$ です。2つの速度が等しい直線なので、$c_2$ は速度の差に比例します。

    #strong[A と壁の衝突]。B の速度は変わらず、A は同じ速さではね返るので、$v$ の符号だけが変わります。$(X, Y)$ は $(X, -Y)$ に移り、これは $X$ 軸についての折り返しです。

    #kotae[A と B の衝突は、$X$ 軸と角 $theta$（$tan theta = sqrt(m \/ M)$）をなす、原点を通る直線（$v = V$ の直線）についての折り返し。\ A と壁の衝突は、$X$ 軸についての折り返し。]

    #strong[(2)]　#strong[終わりの条件]。A は B の左にあるので、$v > V$ なら、いずれ B に追いついて当たります。$v < 0$ なら、A は左へ動いているので、いずれ壁か B に当たります。どちらでもないのは $0 <= v <= V$ のときで、このとき A と B はもう近づかず、A は壁にも近づきません。

    $(X, Y)$ の平面では $0 <= Y <= X tan theta$ です。$X$ 軸の正の側から測った角を $phi$ とすると、$0 <= phi <= theta$ の扇形です（図2の緑）。

    #strong[角を追う]。点は円の上を動くので、角 $phi$ だけを追います。はじめの点 $(-sqrt(M) V_0, 0)$ では、$phi = 180 degree$ です。角 $theta$ の直線についての折り返しで $phi$ は $2 theta - phi$ に、$X$ 軸についての折り返しで $phi$ は $-phi$ に移ります。

    はじめは $v > V$ なので、まず A と B が当たります。$phi$ は $2 theta - 180 degree$ になります。これが0以上なら扇形に入って終わりです（$theta <= 45 degree$ なので、1回では終わりません）。負なら A は左へ動いているので、次は壁に当たり、$phi$ は $180 degree - 2 theta$ になります。

    #zu([2], fig2, [$M = 3 m$（$theta = 30 degree$）のとき、点 $(X, Y)$ が移っていくようす。数は、衝突の回数。青い矢印は A と B の衝突（破線についての折り返し）、赤い矢印は壁との衝突（$X$ 軸についての折り返し）。緑の扇形に入ると、もう衝突は起こらない。])

    つまり、#strong[2回で1組の衝突は、角 $-2 theta$ の回転]です。まだ $phi > theta$ なら $v > V$ なので、また A と B の衝突から始まります。くり返すと、$j$ 組が終わったあとと、その次の A と B の衝突のあとの角は、次のとおりです。
    $ phi &= 180 degree - 2 j theta quad (2 j "回のあと") \
      phi &= 2 (j + 1) theta - 180 degree quad (2 j + 1 "回のあと") $

    #strong[どこで止まるか]。扇形の端は2つありますが、調べるのは片方で足ります。$phi > theta$ の点は折り返すと $2 theta - phi < theta$ に、$phi < 0$ の点は折り返すと $-phi > 0$ に移るので、もう一方の端の条件は、いつも満たされるからです。

    偶数回（$N = 2 j$）で止まるのは、$180 degree - N theta <= theta$ となったときです。奇数回（$N = 2 j + 1$）で止まるのは、$(N + 1) theta - 180 degree >= 0$ となったときです。どちらも、書き直すと同じ条件です。
    $ (N + 1) theta >= 180 degree $
    1回ずつ調べて、はじめてこの条件を満たしたところで止まるので、$N$ は、この条件を満たすいちばん小さい整数です。

    #kotae[条件は $0 <= v <= V$ で、$X$ 軸の正の側から角 $theta$ までの扇形（図2の緑）。\ $N$ は、$(N + 1) theta >= 180 degree$ を満たすいちばん小さい整数。]

    #strong[(3)]　#strong[$M = 3 m$]。$tan theta = 1 \/ sqrt(3)$ なので $theta = 30 degree$ です。$(N + 1) times 30 degree >= 180 degree$ から $N + 1 >= 6$ で、$N = 5$ です。

    最後の角は、奇数回の式から $6 times 30 degree - 180 degree = 0 degree$ です。点は $(X, Y) = (sqrt(M) V_0, 0)$ にあるので、$V = V_0$、$v = 0$ です。B は、来たときと同じ速さで帰っていき、A は止まります。

    #strong[$M = 36 m$]。$u = tan theta = 1 \/ 6$ なので、$theta$ の下限と、それに足して上限を作る項は
    $ u - u^3 / 3 &= 1 / 6 - 1 / 648 = 107 / 648 = 0.165123 dots \
      u^5 / 5 &= 1 / 38880 = 0.000025 dots $
    です。下限は切り捨て、上限は切り上げて、$0.16512 < theta < 0.16515$ とします。条件の $180 degree$ は $pi = 3.14159 dots$ なので、$(N + 1) theta$ を $pi$ と比べます。
    $ 19 theta < 19 times 0.16515 = 3.13785 < pi, quad quad 20 theta > 20 times 0.16512 = 3.3024 > pi $
    したがって $N + 1 = 20$、$N = 19$ です。

    $theta$ をおおまかに $u = 1 \/ 6$ とすると、$19 \/ 6 = 3.166 dots > pi$ となって、$N = 18$ と1回少なく数えてしまいます。$19 theta$ が $pi$ のすぐ近くにあるので、次の項まで入れて上下からはさむ必要があったのです。

    #kotae[$M = 3 m$ のとき $N = 5$、最後は $V = V_0$、$v = 0$。$M = 36 m$ のとき $N = 19$。]
  ]
  #verify(
    unit: [$X$ と $Y$ は、どちらも（質量の平方根）×（速度）で、同じ単位です。だから2つを同じ目盛りの平面に描け、$X^2 + Y^2$ は J の単位になります。$tan theta = sqrt(m \/ M)$ には単位がありません。],
    limit: [$M = m$ では $theta = 45 degree$、$N + 1 = 4$ で3回です。同じ質量の弾性衝突では速度が入れかわるので、B が止まって A が速さ $V_0$ で壁へ行き、はね返って B に当たり、B が $V_0$ で帰る、という3回と合います。$M$ が $m$ よりずっと大きいと、$theta$ は0に近づき、回数は限りなく増えます。],
    number: [$M = 3 m$ の衝突を1回ずつ計算すると、A と B の衝突のあとは $V' = (V + v) \/ 2$、$v' = (3 V - v) \/ 2$ です。$(V, v) \/ V_0$ は $(-1, 0)$ から、$(-1 \/ 2, -3 \/ 2)$、$(-1 \/ 2, 3 \/ 2)$、$(1 \/ 2, -3 \/ 2)$、$(1 \/ 2, 3 \/ 2)$、$(1, 0)$ と変わり、5回で終わります。壁が A に与えた力積は、$3 m V_0$ が2回で $6 m V_0$ です。これは、全体の運動量の変化 $2 M V_0$ と等しくなっています。],
  )
  #pitfall[
    #slip([目盛りを変えずに、$(V, v)$ の平面で折り返しや回転を使う], [$(V, v)$ の平面では、運動エネルギーが一定の線は円ではなく楕円です。原点からの距離が変わるので、衝突は折り返しになりません。], [$M = 3 m$ の1回目で、点は $(-1, 0)$ から $(-1 \/ 2, -3 \/ 2)$ へ移ります。原点からの距離は1から $sqrt(10) \/ 2 approx 1.58$ に変わっています。])
    #slip([1組で $2 theta$ 回るので、$180 degree$ 回るのに $180 degree \/ theta$ 回かかるとする], [止まるのは、点が $phi = 0$ に着いたときではなく、扇形 $0 <= phi <= theta$ に入ったときです。], [$M = 3 m$ では6回になります。5回目のあとは $V = V_0$、$v = 0$ で、A は止まり、B は離れていくので、6回目の相手がいません。])
    #slip([$M = 36 m$ で $theta approx 1 \/ 6$ として $N = 18$ とする], [$theta$ を大きめに見積もると、回数が少なく出ます。$19 theta$ と $pi$ のように近い数を比べるときは、近似のずれが結論を変えないかを確かめます。], [18回のあとの角は $pi - 18 theta approx 0.169$ で、$theta approx 0.165$ より大きいままです。まだ $v > V$ なので、もう1回当たります。])
  ]
  #further[
    $M$ が $m$ よりずっと大きいとき、$theta approx sqrt(m \/ M)$ なので、回数はおよそ $pi sqrt(M \/ m)$ です。円の上を回る角で数えているので、直線の上の衝突の回数に円周率が現れます。$X = sqrt(M) V$ のように、質量の平方根で目盛りを変えて運動エネルギーを $X^2 + Y^2$ の形にする方法は、質量の違うおもりの振動を調べる第9巻第8節「基準座標」でも使います。
  ]
]
