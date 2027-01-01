#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// C/k_B = 1/2 + a² Var(cos φ)、a = U0/(k_B T)。重み e^(a (cos φ − 1)) の和（周期関数なので等間隔の和で足りる）
#let crot(t) = {
  let a = 1 / t
  let n = 160
  let (s0, s1, s2) = (0.0, 0.0, 0.0)
  for i in range(n) {
    let x = calc.cos(2 * calc.pi * i / n)
    let w = calc.exp(a * (x - 1))
    s0 += w
    s1 += w * x
    s2 += w * x * x
  }
  0.5 + a * a * (s2 / s0 - s1 * s1 / (s0 * s0))
}

// 図1：C/k_B（青）、(1) と (2) の近似（橙の破線、緑の点線）、C = k_B/2 の線、はさまれた面積（うすい青）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.9
  let sy = 3.0
  let ts = range(0, 101).map(i => 0.03 + (3.0 - 0.03) * i / 100)
  let pts = ((0, sy),) + ts.map(t => (t * sx, crot(t) * sy))
  line(..pts, (3.0 * sx, 0.5 * sy), (0, 0.5 * sy), close: true, fill: c.blue-l, stroke: none)
  xy-axes(x0: 0, x1: 3.0, y0: 0, y1: 1.3, sx: sx, sy: sy, xt: (1, 2, 3), yt: (0.5, 1), xl: [$k_upright(B) T \/ U_0$], yl: [$C \/ k_upright(B)$])
  line((0, 0.5 * sy), (3.1 * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  line((0, sy), (3.1 * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  // 近似
  line((0, sy), (0.95 * sx, (1 + 0.95 / 4) * sy), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  fplot(t => 0.5 + 0.5 / (t * t), 0.8, 3.0, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.2pt, dash: "dotted"))
  line(..pts, stroke: (paint: c.blue, thickness: 1.5pt))
  content((0.97 * sx, 1.245 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[(1) の答え])
  content((1.02 * sx, 1.08 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[(2) の答え])
  content((0.75 * sx, 0.7 * sy), anchor: "center", lab(size: 8pt, fill: c.blue)[面積が $U_0$ を表す])
  content((2.45 * sx, 0.47 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[$C_infinity = k_upright(B) \/ 2$])
})

#solution([2], level: "hatten", title: [谷の中でゆれるか、ぐるぐる回るか], aim: [2乗でない項の分配関数を低温と高温の両端で近似し、熱容量の全体の形をつかむこと。等分配則の破れとの違いを見分けること。], fuda: "36-1, 36-2, 36-5, 36-6", back: [第2節の $chevron.l E chevron.r = -partial ln z \/ partial beta$、第5節の等分配則とガウス積分の微分、第6節の等分配則の破れ、第1節の相空間の確率])[
  #plan[
    運動エネルギーの項は $p$ の2乗なので、温度によらず $k_upright(B) \/ 2$ だけ熱容量を増やします。調べるのは、角の積分だけです。

    低温では、谷の底の近くでゆれるだけなので、$cos phi$ を展開します。2次までなら調和振動子で、ずれは4次の項から出ます。高温では、ボルツマン因子がほとんど1なので、指数関数を展開します。(3) の積分は、2つの端のエネルギーの差になります。
  ]
  #solve[
    #strong[準備：熱容量を、角の積分で書く]　$a = U_0 \/ (k_upright(B) T) = beta U_0$ とおきます。分配関数は、$p$ のガウス積分と角の積分の積です。
    $ z = 1 / h sqrt(2 pi I k_upright(B) T) thin q(a), quad q(a) = integral_(-pi)^pi ee^(-a (1 - cos phi)) dif phi $
    平均のエネルギーは $-partial ln z \/ partial beta$ です。$p$ の積分の部分は、等分配則のとおり $k_upright(B) T \/ 2$ になります。角の積分の部分では、$beta$ での微分が $a$ での微分の $U_0$ 倍になることを使います。
    $ chevron.l E chevron.r = 1 / 2 k_upright(B) T - U_0 (dif ln q) / (dif a) $
    熱容量は、これを $T$ で微分したものです。$ln q$ が分かれば、$C$ が決まります。

    #strong[(1)]　#strong[$k_upright(B)$ に近づくわけ]　低温では、ボルツマン因子 $ee^(-a (1 - cos phi))$ は $phi = 0$ の近くだけで大きく、分子は谷の底の近くにいます。そこでは $1 - cos phi approx phi^2 \/ 2$ なので、ポテンシャルエネルギーも2乗の項です。2乗の項が2つなので、等分配則から $chevron.l E chevron.r approx k_upright(B) T$、$C approx k_upright(B)$ です。

    #strong[次の項]　$cos phi$ を4次まで展開すると
    $ a (1 - cos phi) approx (a phi^2) / 2 - (a phi^4) / 24 $
    です。$phi$ の大きさは、$a phi^2 \/ 2$ が1くらいになる $1 \/ sqrt(a)$ の程度です。すると4次の項は $a phi^4 tilde 1 \/ a$ の程度で、$a$ が大きいとき小さくなります。その次の6次の項は $a phi^6 tilde 1 \/ a^2$ の程度なので、捨てます。

    小さい4次の項だけ、指数関数を1次まで展開します。
    $ ee^(-a (1 - cos phi)) approx ee^(-a phi^2 \/ 2) (1 + (a phi^4) / 24) $
    積分の範囲は $-infinity$ から $infinity$ に広げます。$phi = plus.minus pi$ でのボルツマン因子は $ee^(-2 a)$ で、$a$ が大きいとき $1 \/ a$ のどんなべきよりも小さいからです。

    #strong[ガウス積分]　$J(a) = integral_(-infinity)^infinity ee^(-a phi^2 \/ 2) dif phi = sqrt(2 pi) thin a^(-1 \/ 2)$ を $a$ で1回微分すると、被積分関数に $-phi^2 \/ 2$ がかかります。2回微分すると $phi^4 \/ 4$ がかかるので
    $ 1 / 4 integral_(-infinity)^infinity phi^4 ee^(-a phi^2 \/ 2) dif phi = J''(a) = 3 / 4 sqrt(2 pi) thin a^(-5 \/ 2) $
    です。両辺を4倍して $J(a)$ で割ると、ガウス分布での平均は $chevron.l phi^4 chevron.r = 3 \/ a^2$ です。したがって
    $ q(a) approx sqrt((2 pi) / a) (1 + a / 24 dot 3 / a^2) = sqrt((2 pi) / a) (1 + 1 / (8 a)) $
    です。対数をとり、$ln(1 + x) approx x$ を使います。
    $ ln q approx "定数" - 1 / 2 ln a + 1 / (8 a), quad (dif ln q) / (dif a) approx -1 / (2 a) - 1 / (8 a^2) $

    #strong[エネルギーと熱容量]　$U_0 \/ a = k_upright(B) T$、$U_0 \/ a^2 = (k_upright(B) T)^2 \/ U_0$ なので
    $ chevron.l E chevron.r approx k_upright(B) T + (k_upright(B) T)^2 / (8 U_0) $
    です。$T$ で微分すると、熱容量が決まります。
    $ C approx k_upright(B) (1 + (k_upright(B) T) / (4 U_0)) $
    ずれは大きくなる向きです。$1 - cos phi$ の谷は、放物線 $phi^2 \/ 2$ より外側でゆるやかに広がっています。温度を上げると、放物線のときより遠くまでゆれるようになり、その分だけ余分にエネルギーを受け取ります。

    #kotae[$C approx k_upright(B) [1 + k_upright(B) T \/ (4 U_0)]$。$k_upright(B)$ より大きい向きに、温度に比例してずれる。]

    #strong[(2)]　高温では $a$ が小さいので、指数関数のほうを展開します。$q(a) = ee^(-a) integral_(-pi)^pi ee^(a cos phi) dif phi$ と書いて、$a$ の2次までとります。
    $ integral_(-pi)^pi ee^(a cos phi) dif phi approx integral_(-pi)^pi (1 + a cos phi + a^2 / 2 cos^2 phi) dif phi = 2 pi (1 + 0 + a^2 / 4) $
    $cos phi$ の1周の平均は0、$cos^2 phi$ の平均は $1 \/ 2$ です。1次の項が消えるので、2次まで要ります。

    対数をとって $a$ で微分します。
    $ ln q approx "定数" - a + a^2 / 4, quad (dif ln q) / (dif a) approx -1 + a / 2 $
    $U_0 a = U_0^2 \/ (k_upright(B) T)$ なので
    $ chevron.l E chevron.r approx 1 / 2 k_upright(B) T + U_0 - U_0^2 / (2 k_upright(B) T) $
    です。$T$ で微分します。$1 \/ T$ の微分は $-1 \/ T^2$ です。
    $ C approx 1 / 2 k_upright(B) + U_0^2 / (2 k_upright(B) T^2) = k_upright(B) [1 / 2 + 1 / 2 (U_0 / (k_upright(B) T))^2] $
    温度が高いと、山の高さ $2 U_0$ は $k_upright(B) T$ にくらべて小さく、分子はぐるぐる回ります。残るのは運動エネルギーの1項だけなので、$C$ は $k_upright(B) \/ 2$ に近づきます。

    #kotae[$k_upright(B) \/ 2$ に近づく。$C approx k_upright(B) [1 \/ 2 + (1 \/ 2)(U_0 \/ (k_upright(B) T))^2]$ で、上から近づく。]

    #strong[(3)]　#strong[グラフと山]　(1) から、$C$ は $T -> 0$ で $k_upright(B)$ に近づき、温度を少し上げると $k_upright(B)$ をこえます。(2) から、温度を限りなく上げると $k_upright(B) \/ 2$ に近づきます。$C$ は温度とともに切れ目なく変わるので、いったん $k_upright(B)$ をこえたあと、どこかで最大になり、$k_upright(B)$ より下まで減らなければなりません。だから、$k_upright(B)$ をこえる山が必ずあります。

    #zu([1], fig1, [熱容量（青の実線）と、(1) の答え（橙の破線）、(2) の答え（緑の点線）。山の頂上は $k_upright(B) T approx 0.40 U_0$ で、$C approx 1.18 k_upright(B)$（積分を数値で計算した値）。うすい青の部分は、右へどこまでも続く。])

    数値で積分すると、頂上は $k_upright(B) T approx 0.40 U_0$ のところにあり、$C approx 1.18 k_upright(B)$ です（図1）。$k_upright(B) T = U_0$ では $0.85 k_upright(B)$ まで下がっています。

    #strong[面積]　$C = upright(d) chevron.l E chevron.r \/ upright(d) T$ で、$C_infinity = k_upright(B) \/ 2$ です。微分の積分なので、両端の値の差になります。
    $ integral_0^infinity (C - 1 / 2 k_upright(B)) dif T = [chevron.l E chevron.r - 1 / 2 k_upright(B) T]_(T = 0)^(T -> infinity) $
    角かっこの中は、ポテンシャルエネルギーの平均です。$T = 0$ では、分子は谷の底にいて0です。$T -> infinity$ では、(2) の $chevron.l E chevron.r$ の式から $U_0$ に近づきます。どの角にも同じ確率でいるので、$U_0 (1 - cos phi)$ の1周の平均 $U_0$ になるのです。したがって
    $ integral_0^infinity (C - C_infinity) dif T = U_0 $
    です。熱容量を低温から高温まで測り、$k_upright(B) \/ 2$ の線より上の面積を求めれば、$U_0$ が分かります。谷の中をのぞかなくても、山の高さ $2 U_0$ が熱容量だけから読めます。

    #strong[等分配則の破れとの違い]　ここで熱容量が変わるのは、角のエネルギーが、低温では2乗の項としてふるまい、高温ではそうでなくなるからです。どちらも古典的な統計力学だけで説明できます。谷の底が2乗の形なら、古典論では $T -> 0$ で必ず $k_upright(B)$ に近づき、0にはなりません。

    等分配則の破れは、エネルギーがとびとびの値しかとれず、$k_upright(B) T$ がその間隔に届かないために起こります。熱容量は $T -> 0$ で0に近づき、古典論では説明できません。測った熱容量が、低温で一定の値に近づくか、0に向かうかで見分けられます。

    #kotae[グラフは図1。はじめは $k_upright(B)$ から増え、最後は $k_upright(B) \/ 2$ に減るので、途中に $k_upright(B)$ をこえる山がある。\ $integral_0^infinity (C - C_infinity) dif T = U_0$ で、面積から山の高さ $2 U_0$ が読める。\ この変化は谷の形によるもので古典論で説明でき、低温で0にならない。]
  ]
  #verify(
    unit: [$U_0 \/ (k_upright(B) T)$ は、J を J で割った、単位のない数です。$C$ はどちらの式でも $k_upright(B)$ と同じ J/K、面積は J/K に K をかけた J で、$U_0$ と同じエネルギーです。],
    limit: [$U_0 -> 0$ では谷がなくなり、(2) の式は $k_upright(B) \/ 2$、面積は0です。力を受けずに回る物体の、運動エネルギー1項だけの熱容量です。$U_0 -> infinity$ では (1) の式が $k_upright(B)$ になり、底でゆれるだけの調和振動子に戻ります。],
    number: [角の積分を数値で計算した $C$ とくらべます。$k_upright(B) T = 0.1 U_0$ では、(1) の式が $1.025 k_upright(B)$、数値は $1.030 k_upright(B)$ です。$k_upright(B) T = 3 U_0$ では、(2) の式が $0.556 k_upright(B)$、数値は $0.553 k_upright(B)$ です。どちらの端でもよく合います。],
  )
  #pitfall[
    #slip([(1) で、4次の項の符号を取りちがえ、$C approx k_upright(B) [1 - k_upright(B) T \/ (4 U_0)]$ とする], [$1 - cos phi$ の4次の項は $-phi^4 \/ 24$ で、ボルツマン因子の肩では $+a phi^4 \/ 24$ になります。], [谷が放物線よりゆるいのに、エネルギーを受け取りにくいという答えになっています。$k_upright(B) T = 0.1 U_0$ で $0.975 k_upright(B)$ となり、数値の $1.030 k_upright(B)$ と、ずれの向きが逆です。])
    #slip([(2) で、$ee^(a cos phi)$ を1次までしか展開せず、「ずれは0」とする], [1次の項は1周の平均で消えます。消えたら、次の次数まで進む必要があります。], [面積が0になってしまい、$T -> infinity$ で平均のエネルギーに $U_0$ が残ることと合いません。])
    #slip([運動エネルギーの項を忘れ、低温で $k_upright(B) \/ 2$、高温で0とする], [角の積分だけでは、$p$ の2乗の項が入っていません。], [高温で自由に回る物体の熱容量が0、というおかしな答えになります。ただし (3) の面積は、差をとるので、忘れても同じ $U_0$ になり、面積だけでは気づけません。])
  ]
  #further[
    1周に谷が $n$ 個あるとき（$U_0 (1 - cos n phi)$）も、角の平均は同じになるので、$C$ の式は $n$ によりません。面積から読めるのは谷の深さで、谷の数は読めません。実際の分子では、低温でエネルギーがとびとびなため、$C$ は0へ向かいます（第45巻第10節「分子の比熱」）。
  ]
]
