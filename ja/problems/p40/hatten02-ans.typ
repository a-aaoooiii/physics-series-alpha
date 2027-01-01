#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：横は s = σE t/ℏ。下限 cos²s（灰色の破線。2準位を半分ずつの状態はこの線の上）、3準位 (1 + 2cos(s/√(2/3)))²/9（橙。s = 1.71 で0）、
// コヒーレント状態 |α| = 3 の exp(−36 sin²(s/6))（青）。
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.3
  let sy = 2.6
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (2.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.36 * sx + 0.04, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$sigma_E t \/ ℏ$])
  line((0, -0.1), (0, 1.13 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.14 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$p(t)$])
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  for (v, t) in ((1, [$1$]), (calc.pi / 2, [$pi \/ 2$])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  line((1.71 * sx, -0.06), (1.71 * sx, 0.06), stroke: st)
  content((1.71 * sx + 0.02, -0.14), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$1.71$])
  line((sx, 0), (sx, 0.371 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, 0.371 * sy), (sx, 0.371 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((-0.12, 0.371 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1 \/ upright(e)$])
  let k = calc.sqrt(1.5)
  fplot(s => calc.exp(-36 * calc.pow(calc.sin(s / 6), 2)), 0, 2.2, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(s => calc.pow(1 + 2 * calc.cos(k * s), 2) / 9, 0, 2.2, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.3pt))
  fplot(s => calc.pow(calc.cos(s), 2), 0, calc.pi / 2, sx: sx, sy: sy, n: 100, stroke: (paint: c.ink, thickness: 1.2pt, dash: "dashed"))
  content((1.18 * sx, 0.42 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[コヒーレント状態（$abs(alpha) = 3$）])
  line((1.17 * sx, 0.4 * sy), (1.12 * sx, 0.3 * sy), stroke: 0.4pt + c.blue)
  content((0.28 * sx, 0.22 * sy), anchor: "west", lab(size: 8pt)[下限 $cos^2$])
  line((0.78 * sx, 0.22 * sy), (1.06 * sx, 0.235 * sy), stroke: 0.4pt + c.ink)
  content((1.82 * sx, 0.14 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[3つの準位])
})

#solution([2], level: "hatten", title: [別の状態になりきるまでの最短時間], aim: [調べたいことに合う観測量を自分で選び、変わる速さの不等式を時間で積分して、時間の下限を出すこと。], fuda: "40-5, 40-7, 40-8, 40-10", back: [第5節の射影演算子、第7節の一般の不確定性関係、第8節のハイゼンベルクの運動方程式とエネルギー固有ケットでの時間発展、第10節のコヒーレント状態の時間発展と重なり])[
  #plan[
    $p(t)$ は、もとの状態への射影演算子 $hat(A) = |psi(0) chevron.r chevron.l psi(0)|$ の期待値です。そこで、$hat(A)$ を観測量に選び、期待値の変わる速さと一般の不確定性関係を組み合わせます。射影演算子は $hat(A)^2 = hat(A)$ なので、$sigma_A$ も $p$ だけで書けて、$p$ だけの不等式になります。

    できた不等式は、$p$ のままだと積分しにくい形です。$p = cos^2 theta$ と置きかえると、「角 $theta$ の変わる速さは $sigma_E \/ ℏ$ 以下」という簡単な形になり、かかる時間が読めます。
  ]
  #solve[
    #strong[(1)]　#strong[観測量を選ぶ]　$hat(A) = |psi(0) chevron.r chevron.l psi(0)|$ とします。時刻 $t$ の期待値は、ちょうど $p(t)$ です。
    $ chevron.l psi(t)|hat(A)|psi(t) chevron.r = chevron.l psi(t)|psi(0) chevron.r chevron.l psi(0)|psi(t) chevron.r = p(t) $
    射影演算子は2回かけても同じで、$hat(A)^2 = hat(A)$ です。だから $chevron.l A^2 chevron.r$ も $p$ に等しく、分散は $p$ だけで書けます。
    $ sigma_A^2 = chevron.l A^2 chevron.r - chevron.l A chevron.r^2 = p - p^2 = p (1 - p) $

    #strong[変わる速さ]　ハイゼンベルクの運動方程式の期待値をとると、$upright(d) p \/ upright(d) t = chevron.l [hat(A), hat(H)] chevron.r \/ (ii ℏ)$ です。一般の不確定性関係 $sigma_A sigma_E >= abs(chevron.l [hat(A), hat(H)] chevron.r) \/ 2$ と合わせると、変わる速さに上限がつきます。
    $ abs((dif p) / (dif t)) <= (2 sigma_E) / ℏ sqrt(p (1 - p)) $

    #strong[角で書く]　$0 <= p <= 1$ なので、$p = cos^2 theta$（$0 <= theta <= pi \/ 2$）とおけます。$p = 1$ が $theta = 0$、$p = 0$ が $theta = pi \/ 2$ です。$0 < p < 1$ のあいだは、次のように書けます。
    $ (dif p) / (dif t) = -2 cos theta sin theta (dif theta) / (dif t), quad sqrt(p (1 - p)) = cos theta sin theta $
    不等式の両辺を、正の数 $2 cos theta sin theta$ で割ると
    $ abs((dif theta) / (dif t)) <= sigma_E / ℏ $
    です。角 $theta$ は、毎秒 $sigma_E \/ ℏ$ より速くは変われません。

    #strong[時間を読む]　はじめて $p = 0$ になる時刻を $T$ とします。$T$ より前で、最後に $p = 1$ だった時刻を $t_1$ とします（1度も1に戻らなければ $t_1 = 0$ です）。$t_1$ から $T$ までは $0 < p < 1$ なので、上の不等式が使えます。このあいだに、$theta$ は0から $pi \/ 2$ まで、切れ目なく変わります。
    $ pi / 2 = integral_(t_1)^T (dif theta) / (dif t) dif t <= sigma_E / ℏ (T - t_1) <= (sigma_E T) / ℏ $
    したがって $T >= pi ℏ \/ (2 sigma_E)$ です。

    同じ積分を途中の時刻 $t$ で止めると、$theta(t) <= sigma_E t \/ ℏ$ です。0から $pi \/ 2$ までの角では $cos$ は減り続けるので、$t$ が $pi ℏ \/ (2 sigma_E)$ 以下のあいだは、次の下限も成り立ちます。
    $ p(t) >= cos^2 (sigma_E t) / ℏ $

    #kotae[直交するまでの時間は $pi ℏ \/ (2 sigma_E)$ 以上。途中でも $p(t) >= cos^2 (sigma_E t \/ ℏ)$。]

    #strong[(2)]　#strong[最短の状態]　2つの準位を半分ずつ重ねます。$hat(H) |a chevron.r = E_a |a chevron.r$、$hat(H) |b chevron.r = E_b |b chevron.r$、$E_b > E_a$ として、はじめの状態を $(|a chevron.r + |b chevron.r) \/ sqrt(2)$ とします。エネルギーは $E_a$ と $E_b$ が半々で出るので、平均からのずれはどちらも $(E_b - E_a) \/ 2$ で、$sigma_E = (E_b - E_a) \/ 2$ です。

    時間がたつと、それぞれの成分に $ee^(-ii E_a t \/ ℏ)$、$ee^(-ii E_b t \/ ℏ)$ がかかります。まんなかのエネルギーの位相をくくり出すと、残りはオイラーの公式で $cos$ になります。
    $ chevron.l psi(0)|psi(t) chevron.r = 1 / 2 (ee^(-ii E_a t \/ ℏ) + ee^(-ii E_b t \/ ℏ)) = ee^(-ii (E_a + E_b) t \/ (2 ℏ)) cos (sigma_E t) / ℏ $
    $p(t) = cos^2 (sigma_E t \/ ℏ)$ で、いつも (1) の下限の上にあり、ちょうど $t = pi ℏ \/ (2 sigma_E)$ で0になります。

    #strong[3つの準位]　$|n chevron.r$ の成分に $ee^(-ii (n + 1 \/ 2) omega t)$ をかけ、$n = 1$ の位相をくくり出します。
    $ chevron.l psi(0)|psi(t) chevron.r = 1 / 3 ee^(-3 ii omega t \/ 2) (ee^(ii omega t) + 1 + ee^(-ii omega t)), quad p(t) = (1 + 2 cos omega t)^2 / 9 $
    はじめて0になるのは $cos omega t = -1 \/ 2$ のときで、$omega t = 2 pi \/ 3 approx 2.09$ です。

    (1) の時間を求めます。$n$ は0、1、2が $1 \/ 3$ ずつなので、平均は1、分散は $(1 + 0 + 1) \/ 3 = 2 \/ 3$ で、$sigma_E = sqrt(2 \/ 3) ℏ omega$ です。
    $ omega dot (pi ℏ) / (2 sigma_E) = pi / 2 sqrt(3 / 2) approx 1.92 $
    直交する時刻は、最短の時間より約 9% 遅くなっています（図1）。

    #zu([1], fig1, [横軸を $sigma_E t \/ ℏ$ にそろえた、もとの状態に見つかる確率。破線は (1) の下限で、2つの準位を半分ずつ重ねた状態は、この線の上を進む。3つの準位の状態（橙）は1.71で0になる。コヒーレント状態（青）は0にならない。])

    #kotae[2つの準位を半分ずつ重ねた $(|a chevron.r + |b chevron.r) \/ sqrt(2)$。\ 3つの準位では $omega t = 2 pi \/ 3 approx 2.09$ で直交し、最短の1.92より遅い。]

    #strong[(3)]　コヒーレント状態は、全体の位相をのぞいて $|alpha ee^(-ii omega t) chevron.r$ に変わります。重なりの式 $abs(chevron.l beta|alpha chevron.r)^2 = ee^(-abs(alpha - beta)^2)$ を使います。
    $ p(t) = exp(-abs(alpha)^2 abs(1 - ee^(-ii omega t))^2) = exp(-4 abs(alpha)^2 sin^2 (omega t) / 2) $
    ここで $abs(1 - ee^(-ii omega t)) = 2 abs(sin (omega t \/ 2))$ です。指数関数は0にならないので、直交する時刻はありません。いちばん小さいのは半周期のときの $ee^(-4 abs(alpha)^2)$ です。

    #strong[約 $1 \/ upright(e)$ になる時間]　コヒーレント状態の $n$ の標準偏差は $abs(alpha)$ なので、$sigma_E = ℏ omega abs(alpha)$ です。$p$ が $1 \/ upright(e)$ になるのは $2 abs(alpha) sin(omega t \/ 2) = 1$ のときです。$abs(alpha)$ が大きいと、このとき $omega t$ は小さく、$sin(omega t \/ 2) approx omega t \/ 2$ と近似できます。
    $ abs(alpha) omega t approx 1 quad "より" quad t approx 1 / (omega abs(alpha)) = ℏ / sigma_E $

    #strong[進む距離]　波束の中心は、振幅 $A = sqrt(2) ell abs(alpha)$（$ell = sqrt(ℏ \/ (m omega))$）の単振動をします。いちばん速いときの速さは $omega A$ です。
    $ omega A dot 1 / (omega abs(alpha)) = sqrt(2) ell $
    位置の標準偏差は $sigma_x = ell \/ sqrt(2)$ なので、この距離は $2 sigma_x$、つまり波束の幅ほどです。

    #strong[意味]　波束が自分の幅ほど動くと、もとの波束との重なりは小さくなり、「別の状態になった」といえます。それにかかる時間が $ℏ \/ sigma_E$ くらいです。大きな振幅で速く動く波束ほど $abs(alpha)$ が大きく、エネルギーの広がり $sigma_E$ も大きくなっています。速く別の状態になるには、エネルギーが広がっていなければならないのです。エネルギーが1つに決まった状態は、$sigma_E = 0$ で、いつまでも変わりません。

    #kotae[$p(t) = exp(-4 abs(alpha)^2 sin^2 (omega t \/ 2))$ で、直交する時刻はない。約 $1 \/ upright(e)$ になる時間は $ℏ \/ sigma_E$、そのあいだに進む距離は $sqrt(2) ell = 2 sigma_x$。\ 波束が自分の幅だけ動く時間より速くは、別の状態になれない。]
  ]
  #verify(
    unit: [$ℏ \/ sigma_E$ は J·s ÷ J = s で、時間です。$sigma_E t \/ ℏ$ には単位がなく、$cos$ や指数関数の中に入れられます。],
    limit: [$sigma_E -> 0$ では、最短の時間は限りなく長くなり、エネルギーの決まった状態（定常状態）が変わらないことと合います。$t$ が短いとき、コヒーレント状態の $p approx 1 - (sigma_E t \/ ℏ)^2$ は、下限 $cos^2 (sigma_E t \/ ℏ) approx 1 - (sigma_E t \/ ℏ)^2$ と、2次まで同じです。],
    number: [$abs(alpha) = 3$ のとき、$t = ℏ \/ sigma_E$ での $p$ は $exp(-36 sin^2 (1 \/ 6)) approx 0.371$ で、$1 \/ upright(e) approx 0.368$ とのずれは1%です。質量 1.0 g、振動数 1.0 Hz、振幅 1.0 cm のおもりでは $abs(alpha) approx 5.5 times 10^13$ で、$ℏ \/ sigma_E approx 2.9 times 10^(-15)$~s です。この時間に進む $1.8 times 10^(-16)$~m は、$sqrt(2) ell$ と一致します。],
  )
  #pitfall[
    #slip([(1) で、$sqrt(p (1 - p)) <= 1 \/ 2$ を使って、$T >= ℏ \/ sigma_E$ で終える], [正しい不等式ですが、$sqrt(p (1 - p))$ が $1 \/ 2$ になるのは $p = 1 \/ 2$ の瞬間だけです。いつもその速さで変わることはできません。], [(2) で、この時間にちょうど直交する状態を探しても、見つかりません。2つの準位を半分ずつにしても、$pi \/ 2 approx 1.57$ 倍かかります。])
    #slip([(2) で、3つの準位の $sigma_E$ を、エネルギーの幅の半分とみて $ℏ omega$ とする], [標準偏差は、確率の重みをつけて求めます。まんなかの $n = 1$ にも $1 \/ 3$ の重みがあります。], [最短の時間が $omega t = 1.57$ になります。2.09 より短いので、不等式には反せず、比べただけでは気づけません。分散を $(1 + 0 + 1) \/ 3$ と書いて確かめます。])
    #slip([(3) で、短い時間の近似 $p approx exp(-abs(alpha)^2 omega^2 t^2)$ を、長い時間にも使う], [$sin(omega t \/ 2) approx omega t \/ 2$ は、$omega t$ が小さいときだけの式です。], [1周期たった $omega t = 2 pi$ でも $p$ がほとんど0のままになります。波束は1周期でもとの場所に戻るので、本当は $p = 1$ です。])
  ]
  #further[
    エネルギーの平均といちばん低い準位との差を $D$ とすると、直交するまでの時間は $pi ℏ \/ (2 D)$ 以上でもあることが知られています。いちばん低い準位ともう1つの準位を半分ずつ重ねた状態では $D = sigma_E$ で、2つの下限が一致します。
  ]
]
