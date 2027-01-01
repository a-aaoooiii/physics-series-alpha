#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) 輪を切り開いてくり返した棒の上の熱核の写し（p = 4πDt/L² = 1/2 のとき）と、その和。縦は u ÷ (A0/L)、横は x/L
// g(ξ, p) = e^{−πξ²/p}/√p は、G·L（ξ = x/L）
#let gk(xi, p) = calc.exp(-calc.pi * xi * xi / p) / calc.sqrt(p)
#let wrap(xi, p) = range(-6, 7).map(n => gk(xi + n, p)).sum()
#let fig1a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0
  let sy = 1.35
  let p = 0.5
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-0.5 * sx, 0), (0.5 * sx, 1.75 * sy), fill: c.gray-l, stroke: none)
  line((-1.55 * sx, 0), (1.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 2.0 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.6 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x \/ L$])
  content((0, 2.0 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$u div (A_0 \/ L)$])
  for (k, tx) in ((-1, [$-1$]), (0, [$0$]), (1, [$1$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((-0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  let col = (c.sub, c.orange, c.sub)
  for n in (-1, 0, 1) {
    let c0 = if n == 0 { c.orange } else { c.green }
    fplot(xi => gk(xi - n, p), -1.5, 1.5, sx: sx, sy: sy, n: 160, stroke: (paint: c0, thickness: 0.9pt, dash: if n == 0 { "dashed" } else { "dash-dotted" }))
  }
  fplot(xi => wrap(xi, p), -1.5, 1.5, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  content((0.62 * sx, 1.45 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[和])
  content((0, -0.62), anchor: "north", lab(size: 8pt)[(a)　切り開いた輪と、熱核の写し])
})
// 図1 (b)：x = 0 の温度。S(p) = Σ e^{−πn²p}
#let S0(p) = range(-12, 13).map(n => calc.exp(-calc.pi * n * n * p)).sum()
#let S(p) = if p >= 1 { S0(p) } else { S0(1 / p) / calc.sqrt(p) }
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.2
  let sy = 1.35
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (2.25 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 2.0 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.25 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t \/ t^*$])
  content((0, 2.0 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$u(0, t) div (A_0 \/ L)$])
  for k in (1, 2) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  line((0, sy), (2.1 * sx, sy), stroke: (paint: c.green, thickness: 1.1pt, dash: "dash-dotted"))
  fplot(p => 1 / calc.sqrt(p), 0.27, 2.1, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  fplot(p => S(p), 0.27, 2.1, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  line((sx, 0), (sx, 1.086 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((sx, 1.086 * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((0.72 * sx, 1.36 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[本当の温度])
  content((2.1 * sx, 0.62 * sy), anchor: "north-east", lab(size: 8pt, fill: c.orange)[(b) の $n = 0$ だけ])
  content((0.08, 0.9 * sy), anchor: "north-west", lab(size: 8pt, fill: c.green)[(a) の定数だけ])
  content((1.1 * sx, -0.62), anchor: "north", lab(size: 8pt)[(b)　$x = 0$ の温度])
})
#let fig1 = grid(columns: (auto, auto), column-gutter: 14pt, align: bottom, fig1a, fig1b)

#solution([2], level: "hatten", title: [輪に置いた1点の熱：2つの足し算が出会う時刻], aim: [同じ温度を、波の和と熱核の和の2通りで書き、早い時刻と遅い時刻で、少ない項で足りるほうを選んで見積もること。], fuda: "26-2, 26-3, 10-3", back: [第2節の拡散方程式の変数分離、第3節の熱核とその変換、第10巻の複素フーリエ級数とデルタ関数])[
  #plan[
    (a) は、1周で元に戻る波の形に分けます。使える波数は $2 pi m \/ L$ で、1点に集めた熱は、どの波も同じだけ含みます。(b) は、輪を切り開いて、同じ温度が $L$ ごとにくり返す無限に長い棒と見ます。1点の熱の写しが $L$ ごとに並ぶので、熱核を並べて足します。

    2つの和の指数を比べると、(a) は時刻に比例し、(b) は時刻に反比例します。遅い時刻には (a) の項が、早い時刻には (b) の項が速く小さくなるので、時刻によって使い分けます。
  ]
  #solve[
    #strong[(1)]　#strong[(a) 波の和]　積の形の解は、$X'' = -k^2 X$ と、時刻の部分 $ee^(-D k^2 t)$ に分かれます。$x$ と $x + L$ は同じ点なので、$X$ は周期 $L$ をもたなければなりません。複素数で書くと、使えるのは次の形です。
    $ ee^(ii k_m x) ee^(-D k_m^2 t), quad k_m = (2 pi m) / L quad (m = 0, plus.minus 1, plus.minus 2, dots) $

    係数は、はじめの温度の複素フーリエ係数です。熱は $x = 0$ の1点に集まっているので、はじめの温度は $A_0 delta(x)$ と書けます。デルタ関数は、かけた関数の $x = 0$ での値を取り出すので、係数はどの $m$ でも同じ値になります。
    $ 1 / L integral_(-L \/ 2)^(L \/ 2) A_0 delta(x) ee^(-ii k_m x) dif x = A_0 / L $
    $m$ と $-m$ の項を組にすると $2 cos k_m x$ になるので、温度は次のように書けます。
    $ u = A_0 / L sum_(m = -infinity)^infinity ee^(ii k_m x) ee^(-D k_m^2 t) = A_0 / L [1 + 2 sum_(m = 1)^infinity ee^(-(2 pi m \/ L)^2 D t) cos (2 pi m x) / L] $

    #strong[(b) 熱核の和]　輪を $x = plus.minus L \/ 2$ で切り開き、同じ温度の写しを $L$ ごとに並べると、無限に長い棒の温度になります。はじめ、この棒には、$x = n L$（$n$ はすべての整数）の点に、同じ量の熱が集まっています。1点の熱がつくる温度は $A_0 G$ なので、全部を足します。
    $ u = A_0 sum_(n = -infinity)^infinity G(x + n L, t) $
    この和は、$x$ を $L$ だけずらしても、$n$ の番号が1つずれるだけなので、同じ値です。だから、輪の上の温度とみなせます。$t -> 0$ では、$-L \/ 2 < x < L \/ 2$ に残るのは $n = 0$ の山だけで、はじめの条件にも合います。

    #strong[2つが同じであること]　(b) の和は周期 $L$ をもつので、複素フーリエ係数を計算できます。和と積分の順序を入れかえ、各項で $y = x + n L$ とおきます。$k_m n L = 2 pi m n$ なので、$ee^(-ii k_m x) = ee^(-ii k_m y)$ です。
    $ 1 / L integral_0^L A_0 sum_n G(x + n L, t) ee^(-ii k_m x) dif x = A_0 / L sum_n integral_(n L)^((n + 1) L) G(y, t) ee^(-ii k_m y) dif y $
    右辺は、長さ $L$ の区間の積分を、すべての $n$ について足したものです。区間は切れ目なく並ぶので、全体では $-infinity$ から $infinity$ までの積分になります。これは熱核のフーリエ変換で、値は $ee^(-D k_m^2 t)$ です。
    $ A_0 / L integral_(-infinity)^infinity G(y, t) ee^(-ii k_m y) dif y = A_0 / L ee^(-D k_m^2 t) $
    (a) の係数と、すべての $m$ で一致します。フーリエ係数がすべて同じなので、2つは同じ関数です。

    #kotae[(a) $u = (A_0 \/ L) [1 + 2 sum_(m = 1)^infinity ee^(-(2 pi m \/ L)^2 D t) cos(2 pi m x \/ L)]$\ (b) $u = A_0 sum_n G(x + n L, t)$\ どちらも、複素フーリエ係数は $(A_0 \/ L) ee^(-(2 pi m \/ L)^2 D t)$。]

    #strong[(2)]　$x = 0$ とおきます。時刻を、単位のない変数 $p = 4 pi D t \/ L^2$ で表すと、(a) の指数は $(2 pi m \/ L)^2 D t = pi m^2 p$ です。(b) では、$4 D t = p L^2 \/ pi$ なので、指数は $n^2 L^2 \/ (4 D t) = pi n^2 \/ p$、前の因子は $1 \/ sqrt(4 pi D t) = 1 \/ (L sqrt(p))$ です。
    $ "(a)" quad u(0, t) = A_0 / L sum_(m = -infinity)^infinity ee^(-pi m^2 p), quad quad "(b)" quad u(0, t) = A_0 / L dot 1 / sqrt(p) sum_(n = -infinity)^infinity ee^(-pi n^2 \/ p) $

    2つの和は、$p$ を $1 \/ p$ に入れかえた形をしています。1項ずつ等しくなるのは $p = 1$ のときで、その時刻は $t^* = L^2 \/ (4 pi D)$ です。

    #strong[3つの項で足りるか]　$t >= t^*$（$p >= 1$）では (a) を使います。捨てる項のうち、いちばん大きいのは $m = plus.minus 2$ の $2 ee^(-4 pi p)$ で、$p >= 1$ では $2 ee^(-4 pi)$ 以下です。$t <= t^*$（$p <= 1$）では (b) を使います。捨てる項は、$n = 0$ の項の $2 ee^(-4 pi \/ p)$ 倍で、これも $2 ee^(-4 pi)$ 以下です。
    $ 2 ee^(-4 pi) = 2 (ee^(-pi))^4 approx 2 times 0.0432^4 approx 7 times 10^(-6) $
    $m = plus.minus 3$ より先の項は $ee^(-9 pi)$ 以下で、さらに小さくなります。本当の値は、(a) では $A_0 \/ L$ 以上、(b) では $n = 0$ の項以上なので、差の割合は、どの時刻でも $10^(-5)$ より小さくなります（切りかえる時刻が $t^*$ から2%ほどずれても、$10^(-5)$ には収まります）。

    #strong[理由]　早い時刻には、熱は出発点の近くにしか広がっていません。広がりの幅は $sqrt(2 D t)$ で、$t^*$ でも約 $0.40 L$ です。(b) の $n = plus.minus 1$ の項は、輪を1周してもどってきた熱にあたります。早いうちは、これがほとんどありません。一方、とがった山を波で作るには、短い波長の波がたくさん要るので、(a) では多くの項が必要です。

    遅い時刻には、短い波長の波が消えて、温度はほとんど平らです。(a) は、定数と、いちばん長い波だけで足ります。(b) では、何周もした熱を全部足さなければなりません。図1(b) では、2つの和の「まん中の項だけ」の値が、$t^*$ を境に役を入れかえています。

    #zu([1], fig1, [(a) $t = t^* \/ 2$ の温度（青の実線）は、$x = 0$ の熱核（橙の破線）と、$L$ だけずらした写し（緑の一点鎖線）の和。灰色の部分が輪の1周。(b) $x = 0$ の温度（青の実線）。早い時刻には $n = 0$ の熱核だけ（橙の破線）が、遅い時刻には定数だけ（緑の一点鎖線）が、よい近似になる。])

    #kotae[$t^* = L^2 \/ (4 pi D)$。$t <= t^*$ では (b)、$t >= t^*$ では (a) を使えば、差の割合は $2 ee^(-4 pi) approx 7 times 10^(-6)$ 以下。早い時刻は1周してもどる熱がまだ少なく、遅い時刻は長い波しか残っていないから。]

    #strong[(3)]　時刻の目安になる $L^2 \/ D$ と $t^*$ を、先に求めておきます。
    $ L^2 / D = 0.30^2 / (2.0 times 10^(-5)) = 4500 "s", quad t^* = 4500 / (4 pi) approx 360 "s" $

    #strong[1つ目]は、まだ無限に長い棒とほとんど同じころなので、(b) を使います。(b) の $n = 0$ の項が、無限に長い棒の温度です。1% だけ高くなるのは、$n = plus.minus 1$ の2つの項の和が、$n = 0$ の項の 0.01 倍になるときです。
    $ 2 ee^(-L^2 \/ (4 D t)) = 0.01 quad "より" quad L^2 / (4 D t) = ln 200 approx 5.30 $
    $ t = 1 / (4 times 5.30) dot L^2 / D approx 0.047 times 4500 approx 210 "s" $

    #strong[2つ目]は、ほとんど平らになったころなので、(a) を使います。残っているのは、定数と $m = 1$ の波だけとみます。温度は $x = 0$ で最高、反対側の $x = L \/ 2$ で最低で、差は $m = 1$ の波の振幅 $2 (A_0 \/ L) ee^(-4 pi^2 D t \/ L^2)$ の2倍です。平均の温度は $A_0 \/ L$ なので、次の式を解きます。
    $ 4 ee^(-4 pi^2 D t \/ L^2) = 0.01 quad "より" quad (4 pi^2 D t) / L^2 = ln 400 approx 5.99 $
    $ t = 5.99 / (4 times 9.87) dot L^2 / D approx 0.152 times 4500 approx 680 "s" $

    1つ目は $t^*$ より前、2つ目は $t^*$ よりあとで、それぞれの和の選び方と合っています。$x = 0$ の温度だけを測っていても、3分半ほどたつと輪になっていることがわかり、11分ほどで、輪のどこも同じ温度に見えます。

    #kotae[1つ目は $t = L^2 \/ (4 D ln 200) approx 0.047 L^2 \/ D$ で約 210 s、2つ目は $t = L^2 ln 400 \/ (4 pi^2 D) approx 0.152 L^2 \/ D$ で約 680 s。]
  ]
  #verify(
    unit: [$A_0 \/ L$ は K·m ÷ m $=$ K です。$D t \/ L^2$ は (m²/s)·s ÷ m² で単位がなく、$p$ にも単位がありません。$t^* = L^2 \/ (4 pi D)$ は s です。],
    limit: [$t -> infinity$ では (a) から $u -> A_0 \/ L$ で、熱が輪に一様に広がります。$t$ を止めて $L -> infinity$ とすると、(b) で残るのは $n = 0$ だけで、無限に長い棒に戻ります。],
    number: [$t^*$ の温度は、(a) から、$x = 0$ で平均の $1 + 2 ee^(-pi) approx 1.086$ 倍、$x = L \/ 2$ で $1 - 2 ee^(-pi) approx 0.914$ 倍です。(b) で $x = L \/ 2$ とすると、となり合う2つの山のまん中なので、$2 ee^(-pi \/ 4) approx 2 times 0.456 = 0.912$ に、次の2つの山の $2 ee^(-9 pi \/ 4) approx 0.002$ を足して、同じ $0.914$ 倍です。],
  )
  #pitfall[
    #slip([(1) の (a) で、両端を 0 ℃ に保つ棒の $sin(n pi x \/ L)$ を使う], [輪には端がありません。条件は、1周で元に戻ることです。], [$x = 0$ の温度が、いつも0になります。熱を与えた点なので、合いません。])
    #slip([(a) で、$m$ と $-m$ の2つがあることを忘れ、$1 + sum ee^(-pi m^2 p)$ とする], [$cos$ の項の係数は、$ee^(ii k_m x)$ と $ee^(-ii k_m x)$ の2つ分です。], [$t^*$ の $x = 0$ の温度が $1.043$ 倍となり、(b) から計算した $1.086$ 倍と合いません。])
    #slip([遅い時刻にも、(b) の $n = 0$ の項だけを使う], [輪では、広がった熱が1周してもどってきます。], [680 s の $x = 0$ の温度が、平均の約 $0.73$ 倍になります。最高のはずの点が平均より低くなるので、気づけます。])
  ]
  #further[
    (2) の2つの式から、$S(p) = sum ee^(-pi n^2 p)$ は、$S(1 \/ p) = sqrt(p) S(p)$ を満たします。項が少しずつしか小さくならない和を、すぐに小さくなる和に取りかえる式です。点に集めた熱や力への応答を、形の和で書く方法は、第27巻第8節「固有関数展開」で扱います。
  ]
]
