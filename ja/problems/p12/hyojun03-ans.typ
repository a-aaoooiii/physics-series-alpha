#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：b = 1 の縮尺で、45° の坂（橙の破線）、壁に水平に着くサイクロイド θ = π（青）、θ = 2.1 と θ = 4.3 で壁に着くサイクロイド（緑）
#let fig-family = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 4.0
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.3, 0), (b + 0.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((b + 0.95, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, 0.25), (0, -5.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, -5.36), anchor: "north", lab(size: 8pt, fill: c.sub)[$y$])
  rect((b, 0.3), (b + 0.25, -5.3), fill: c.gray-l, stroke: none)
  line((b, 0.3), (b, -5.3), stroke: (paint: c.ink, thickness: 1.2pt))
  let cyc(te) = {
    let R = b / (te - calc.sin(te * 1rad))
    t => (R * (t - calc.sin(t * 1rad)), -R * (1 - calc.cos(t * 1rad)))
  }
  line((0, 0), (b, -b), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  for te in (2.1, 4.3) { curve(cyc(te), 0, te, stroke: (paint: c.green, thickness: 1pt, dash: "dotted")) }
  curve(cyc(calc.pi), 0, calc.pi, stroke: (paint: c.blue, thickness: 1.6pt))
  let yy(te) = -b / (te - calc.sin(te * 1rad)) * (1 - calc.cos(te * 1rad))
  let L(y, col, body) = content((b + 0.36, y), anchor: "west", lab(size: 8pt, fill: col)[#body])
  L(yy(calc.pi), c.blue, [$theta = pi$（最も早い）])
  L(yy(4.3), c.green, [$theta = 4.3$])
  L(yy(2.1), c.green, [$theta = 2.1$])
  L(-b, c.orange, [45° の坂])
})

#solution([3], level: "hyojun", title: [壁まで、いちばん早く着く坂], aim: [端を自由にすると、部分積分で残る端の項が、新しい条件を1つ生むこと。その条件で、解の中の定数を決めること。], fuda: "12-2, 12-3, 12-4", back: [第2節のすべり下りる時間の汎関数、第3節の部分積分による変分の書き直し、第4節のサイクロイド])[
  #plan[
    両端を止めた変分では、部分積分で出てくる端の項が0になりました。壁の上の端が自由なら、その項が残ります。そこで、ずらし方を2段階に分けます。まず壁の上も動かさないずらし方だけを使うと、いつものオイラー-ラグランジュ方程式が出ます。次に壁の上も動かすと、残った端の項から、壁での条件が出ます。

    (4) では、変分を使わずに、サイクロイドの仲間の中だけで比べます。1つの変数 $theta$ のふつうの関数の最小の問題です。
  ]
  #solve[
    #strong[(1)]　針金が水平となす角を $alpha$ とすると、$tan alpha = k$ です。針金に沿った長さは $b sqrt(1 + k^2)$ で、針金に沿った加速度は
    $ g sin alpha = (g k) / sqrt(1 + k^2) $
    で一定です。静かにはなしてから時間 $t$ で進む距離は（加速度）× $t^2 \/ 2$ なので、これが針金の長さに等しいとおいて $t^2$ について解きます。
    $ t^2 = (2 b sqrt(1 + k^2)) / (g k \/ sqrt(1 + k^2)) = (2 b (1 + k^2)) / (g k) = (2 b) / g (k + 1 / k) $
    $k + 1 \/ k$ を $k$ で微分すると $1 - 1 \/ k^2$ で、$k < 1$ では負、$k > 1$ では正です。したがって $k = 1$ で最も小さく、値は2です。
    #kotae[$sqrt(2 b (1 + k^2) \/ (g k))$。$k = 1$（水平と 45°）で最も短く、$2 sqrt(b \/ g)$。]

    #strong[(2)]　$y$ が $epsilon eta$、$y'$ が $epsilon eta'$ だけ変わるので、$epsilon$ の1次の変わり方は
    $ delta J = epsilon integral_0^b ((partial f) / (partial y) eta + (partial f) / (partial y') eta') dif x $
    です。2つ目の項を部分積分すると、端の項 $[(partial f \/ partial y') eta]_0^b$ が出ます。$x = 0$ では $eta = 0$ なので消えますが、$x = b$ の分は残ります。
    $ delta J = epsilon lr((partial f) / (partial y') |)_(x = b) eta(b) + epsilon integral_0^b ((partial f) / (partial y) - upright(d) / (upright(d) x) (partial f) / (partial y')) eta dif x $

    まず、$eta(b) = 0$ のずらし方だけを考えます。端の項は0なので、残った積分が、両端で0のどんな $eta$ でも0です。これは両端を止めた問題と同じ条件で、かっこの中が0、つまりオイラー-ラグランジュ方程式が成り立ちます。

    次に、$eta(b) != 0$ のずらし方も使います。オイラー-ラグランジュ方程式が成り立つので、積分はもう0です。残るのは端の項だけで、$eta(b)$ は0でない値を選べるので、$x = b$ で $partial f \/ partial y' = 0$ が必要です。$f$ を $y'$ で偏微分すると
    $ (partial f) / (partial y') = y' / (sqrt(1 + y'^2) sqrt(2 g y)) = 0 quad (x = b) $
    です。分母は有限なので、$y' = 0$ です。

    $y' = 0$ は、針金が水平だということです。鉛直な壁に、水平に、つまり垂直に着きます。もし斜めに着いているなら、着く高さを少し動かすだけで、時間が1次で短くなります。
    #kotae[$eta(b) = 0$ のずらし方からオイラー-ラグランジュ方程式、$eta(b) != 0$ のずらし方から $x = b$ で $y' = 0$。針金は壁に垂直に着く。]

    #strong[(3)]　サイクロイドの傾きは
    $ y' = (dif y \/ upright(d) theta) / (dif x \/ upright(d) theta) = (R sin theta) / (R (1 - cos theta)) = (sin theta) / (1 - cos theta) $
    です。$0 < theta < 2 pi$ でこれが0になるのは $theta = pi$、いちばん低い点だけです。壁にはこの点で着くので、$x = pi R = b$ から $R = b \/ pi$ です。着くまでの時間は、使ってよい式に $theta = pi$ を入れて
    $ sqrt(R / g) thin pi = pi sqrt(b / (pi g)) = sqrt((pi b) / g) $
    です。(1) の最も短い時間 $2 sqrt(b \/ g)$ で割ると、$sqrt(pi) \/ 2 approx 0.89$ 倍です。約11%早く着きます。

    $b = 2.0$~m では、$sqrt(b \/ g) approx 0.452$~s なので、サイクロイドで $1.77 times 0.452 approx 0.80$~s、まっすぐな針金で $2 times 0.452 approx 0.90$~s です。サイクロイドが壁に着く深さは $2 R = 2 b \/ pi approx 1.3$~m です。まっすぐな針金は深さ 2.0 m まで下るので、壁に着いたときの速さはそちらが大きいのですが、早く着くのはサイクロイドのほうです。
    #kotae[$R = b \/ pi$、時間 $sqrt(pi b \/ g)$ で、(1) の $sqrt(pi) \/ 2 approx 0.89$ 倍。\ $b = 2.0$~m で 0.80 s と 0.90 s、着く深さは約 1.3 m。]

    #strong[(4)]　$theta$ で壁に着くサイクロイドでは $R (theta - sin theta) = b$ なので、$R = b \/ (theta - sin theta)$ です。$theta - sin theta$ は0から $2 pi$ まで増え続けるので、$R > b \/ (2 pi)$ なら、どの $R$ にも $theta$ が1つ決まります（$R$ がこれより小さいと、壁に届く前に $y = 0$ へ戻ってしまいます）。かかる時間は
    $ t(theta) = sqrt(R / g) thin theta = sqrt(b / g) theta / sqrt(theta - sin theta) $
    です。$theta (theta - sin theta)^(-1 \/ 2)$ を積の微分と合成関数の微分で微分します。$theta - sin theta$ の微分は $1 - cos theta$ です。
    $ upright(d) / (upright(d) theta) theta / sqrt(theta - sin theta) = 1 / (theta - sin theta)^(1 \/ 2) - (theta (1 - cos theta)) / (2 (theta - sin theta)^(3 \/ 2)) $
    分母を $2 (theta - sin theta)^(3 \/ 2)$ にそろえると、分子は
    $ 2 (theta - sin theta) - theta (1 - cos theta) = theta (1 + cos theta) - 2 sin theta $
    です。分母は正なので、増えるか減るかは、この分子の符号で決まります。

    この符号は、半分の角 $phi = theta \/ 2$ で書くと見やすくなります（$phi$ の範囲は $0 < phi < pi$ です）。使うのは、半角の公式と倍角の公式です。
    $ 1 + cos theta = 2 cos^2 phi, quad sin theta = 2 sin phi cos phi $
    この2つを入れると、次のように因数に分かれます。
    $ theta (1 + cos theta) - 2 sin theta = 4 cos phi (phi cos phi - sin phi) $
    かっこの中 $phi cos phi - sin phi$ は、$phi = 0$ で0で、微分すると $-phi sin phi$、これは $0 < phi < pi$ で負です。したがって、かっこの中はずっと負です。$cos phi$ は $phi < pi \/ 2$ で正、$phi > pi \/ 2$ で負なので、分子は $theta < pi$ で負、$theta = pi$ で0、$theta > pi$ で正です。

    時間は $theta = pi$ まで減り、そのあと増えるので、$theta = pi$ で最も短くなります。(2) の「壁に垂直に着く」と同じ答えです（図2）。
    #kotae[$t(theta) = sqrt(b \/ g) thin theta \/ sqrt(theta - sin theta)$。微分の符号は $theta < pi$ で負、$theta > pi$ で正なので、$theta = pi$ で最も短い。]

    #zu([2], fig-family, [壁へ向かうサイクロイドの仲間。どれも原点では真下を向いて始まる。$theta = pi$ のもの（青）は壁に水平に着き、最も早い。壁に斜めに着くもの（緑の点線）と 45° の坂（橙の破線）は、それより遅い。])
  ]
  #verify(
    unit: [$sqrt(pi b \/ g)$ は、m ÷（m/s²）= s² の平方根で s です。$R = b \/ pi$ と深さ $2 b \/ pi$ は長さです。],
    limit: [(4) で $theta -> 0$ とすると、$theta - sin theta approx theta^3 \/ 6$ なので、時間は $sqrt(6 b \/ (g theta))$ に近づき、限りなく長くなります。うんと大きなサイクロイドのはじめの部分だけを使うと、ほとんど真下へ深く落ちる遠回りになるからです。],
    number: [$theta = pi$ の両側の値と比べます。$theta \/ sqrt(theta - sin theta)$ は、$theta = 2.1$ で約 1.89、$theta = pi$ で約 1.77、$theta = 4.3$ で約 1.88 です。どちらへずらしても長くなります。45° の坂は2で、このどれよりも遅くなります。],
  )
  #pitfall[
    #slip([端の項を、いつものくせで0として捨てる。], [端の項が消えるのは、$eta(b) = 0$ と決めたときだけです。壁の上の高さが自由なら、$eta(b)$ は0とは限りません。], [オイラー-ラグランジュ方程式だけでは、サイクロイドの $R$ が決まりません。決まらない定数が残ったら、使っていない条件を探します。])
    #slip([壁の高さは自由だから、どこに着いても時間は同じだと考える。], [着く高さを自由に選べることと、時間が高さによらないことは別です。], [図2の3本のサイクロイドで、着く時間が違います。$b = 2.0$~m では、$theta = 2.1$ で約 0.85 s、$theta = pi$ で約 0.80 s です。])
    #slip([(3) で、着く点を $y = 2 R$ とし、(1) の深さ $b$ と等しいとおいて $R = b \/ 2$ とする。], [着く深さは、坂と同じとは限りません。壁に着く条件は $x = b$ です。], [$R = b \/ 2$ では、最も低い点が $x = pi b \/ 2 approx 1.57 b$ で、壁の向こう側になります。])
  ]
  #further[
    壁が斜めに傾いていても、同じように端の項を調べると、いちばん早い針金は壁に垂直に着きます。端を自由にすると、方程式が変わるのではなく、端の条件が1つ加わります。弦の端を棒に沿って自由に動くようにすると、端で弦の傾きが0になります（第11巻第5節「定在波と境界条件」）。それも同じしくみで出てきます。
  ]
]
