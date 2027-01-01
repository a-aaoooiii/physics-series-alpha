#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：x/x₀ と t/T。x = cos²u、t/T = (2/π)(u + sin u cos u)。破線：はじめの加速度のまま x/x₀ = 1 − (π²/16)(t/T)²（0 になるのは t/T = 4/π = 1.27）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 5.6
  let sy = 3.0
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  xy-axes(x0: 0, x1: 1.33, y0: 0, y1: 1.1, sx: sx, sy: sy, xt: (0.5, 1), yt: (0.5, 1), xl: [$t \/ T$], yl: [$x \/ x_0$])
  // t = T/2 での値 0.838
  line((0.5 * sx, 0), (0.5 * sx, 0.838 * sy), (0, 0.838 * sy), stroke: dot)
  content((-0.12, 0.838 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$0.84$])
  curve(q => (q * sx, (1 - calc.pi * calc.pi / 16 * q * q) * sy), 0, 4 / calc.pi, n: 120, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  curve(u => (2 / calc.pi * (u + calc.sin(u * 1rad) * calc.cos(u * 1rad)) * sx, calc.pow(calc.cos(u * 1rad), 2) * sy), 0, calc.pi / 2, n: 200, stroke: (paint: c.blue, thickness: 1.5pt))
  circle((0.5 * sx, 0.838 * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((0.78 * sx, 0.42 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[近づくほど速く落ちる])
  content((1.08 * sx, 0.36 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[はじめの加速度のまま])
})

#solution([5], level: "hatten", title: [止まった地球が、太陽に落ちるまで], aim: [位置の関数としてわかる速さから、置換積分で時刻を求めること。知らない定数を、同じ力で起こる別の運動（円運動）の時間で置きかえて消すこと。逆に解けない式を、展開で逆に解くこと。], fuda: "2-3, 2-4, 2-7, 1-10", back: [第3節の「時刻を位置の関数と見る」積分、第4節の $sin$ の展開、第7節の円の上を回る点、第1巻第10節の力学的エネルギー保存則])[
  #plan[
    (1) は、力学的エネルギー保存則から速さを位置の式で書き、$1 \/ v$ を位置で積分して時刻を求めます。$x = x_0 cos^2 u$ とおくと、平方根が $tan u$ になって消えます。

    (2) は、同じ力で円の上を回る運動を $z = x_0 ee^(ii omega t)$ と書き、$alpha \/ m$ を $omega$ で表します。すると (1) の答えから、知らない量が消えます。

    (3) では、$u$ を $t$ の式で書くことはできません。けれども $u$ が小さいときなら、$t$ を $u$ で展開し、それを逆に解いて、$u$ を $t$ のべきで表せます。
  ]
  #solve[
    #strong[(1)]　力は原点に向かう向き（$x$ が減る向き）なので、$F = -alpha \/ x^2$ です。$F = -upright(d) U \/ upright(d) x$ となるポテンシャルエネルギーは $U = -alpha \/ x$ です（微分すると $alpha \/ x^2$ で、符号を変えると $F$ になります）。$x = x_0$ で速さが0なので、力学的エネルギー保存則から、$v^2$ が次のように決まります。
    $ 1 / 2 m v^2 - alpha / x = - alpha / x_0 quad "より" quad v^2 = (2 alpha) / m (1 / x - 1 / x_0) $

    $x = x_0 cos^2 u$ とおきます。$u = 0$ が $x_0$、$u$ が $pi \/ 2$ に近づくと $x$ は0に近づきます。落ちていくあいだ、$u$ は増え続けます。かっこの中は
    $ 1 / x - 1 / x_0 = 1 / x_0 (1 / (cos^2 u) - 1) = (tan^2 u) / x_0 $
    です。$x$ は減っていくので、速度は負のほうをとります。
    $ (dif x) / (dif t) = - sqrt((2 alpha) / (m x_0)) tan u $
    いっぽう、$x = x_0 cos^2 u$ を $u$ で微分すると $dif x \/ upright(d) u = -2 x_0 cos u sin u$ です。$t$ を $u$ の関数と見ると、合成関数の微分から
    $ (dif t) / (dif u) = (dif x) / (dif u) div (dif x) / (dif t) = (2 x_0 cos u sin u) / (sqrt(2 alpha \/ (m x_0)) tan u) = 2 sqrt((m x_0^3) / (2 alpha)) cos^2 u $
    です（$cos u sin u \/ tan u = cos^2 u$ を使いました）。$1 \/ v$ は出発点 $u = 0$ で限りなく大きくなるのに、$u$ で書くと、どこでも有限の、おとなしい関数になりました。

    $2 cos^2 u = 1 + cos 2 u$ なので、$t = 0$ で $u = 0$ から積分すると
    $ t = sqrt((m x_0^3) / (2 alpha)) (u + (sin 2 u) / 2) = sqrt((m x_0^3) / (2 alpha)) (u + sin u cos u) $
    です。太陽に着くまでの時間は、$u$ を $pi \/ 2$ に近づけた値で、次のとおりです。
    $ T = pi / 2 sqrt((m x_0^3) / (2 alpha)) $
    着く直前の速さは限りなく大きくなりますが、時間は有限です。

    #kotae[$t = sqrt(m x_0^3 \/ (2 alpha)) (u + sin u cos u)$、$T = (pi \/ 2) sqrt(m x_0^3 \/ (2 alpha))$。]

    #strong[(2)]　太陽を原点とする複素平面で、円の上を回る地球の位置を $z = x_0 ee^(ii omega t)$ と書きます。1周で偏角が $2 pi$ 増えるので、$omega = 2 pi \/ P$ です。$ee^(ii omega t)$ を微分すると $ii omega$ 倍になるので、2回微分すると
    $ (dif^2 z) / (dif t^2) = (ii omega)^2 z = - omega^2 z $
    です。加速度は、中心の向きに大きさ $omega^2 x_0$ です。力も中心の向きに大きさ $alpha \/ x_0^2$ なので、運動方程式から
    $ m omega^2 x_0 = alpha / x_0^2 quad "つまり" quad alpha / m = omega^2 x_0^3 $
    です。これを (1) の平方根に入れると、$x_0$ も $m$ も消えます。
    $ sqrt((m x_0^3) / (2 alpha)) = 1 / (sqrt(2) omega) = P / (2 sqrt(2) pi) $
    したがって、落ちる時間と1周の時間の比は、ただの数になります。
    $ T = pi / 2 dot P / (2 sqrt(2) pi) = P / (4 sqrt(2)) $

    $P = 365$ 日なら、$T = 365 \/ (4 times 1.414) approx 64.5$ 日です。地球が太陽に落ちるまで、およそ65日、2か月あまりかかります。

    太陽の質量や距離は、力の強さ（$alpha$）と、落ちる長さ（$x_0$）を決める量です。この2つは、1周の時間 $P$ も、落ちる時間 $T$ も、同じ $sqrt(m x_0^3 \/ alpha)$ という組で決めています。だから、1年の長さを測った時点で、必要な情報はもう入っていて、比をとると消えるのです。

    #kotae[$T = P \/ (4 sqrt(2))$ で、約 65 日。$T$ も $P$ も同じ組 $sqrt(m x_0^3 \/ alpha)$ に比例するので、比には太陽の質量も距離も残らない。]

    #strong[(3)]　(2) から $sqrt(m x_0^3 \/ (2 alpha)) = 1 \/ (sqrt(2) omega)$ なので、(1) の式は
    $ sqrt(2) omega t = u + (sin 2 u) / 2 $
    と書けます。また、落ちた割合は $s = 1 - cos^2 u = sin^2 u$ です。

    落ち始めでは、$x$ がまだ $x_0$ に近く、$u$ は小さい数です。そこで右辺を、$u$ の3次まで展開します。$sin 2 u approx 2 u - (2 u)^3 \/ 6 = 2 u - 4 u^3 \/ 3$ から
    $ sqrt(2) omega t approx u + u - 2 / 3 u^3 = 2 u - 2 / 3 u^3 quad "つまり" quad u approx (omega t) / sqrt(2) + u^3 / 3 $
    です。右辺にまだ $u$ が残っています。$q = omega t \/ sqrt(2)$ とおくと、いちばん粗い近似は $u approx q$ です。これを小さいほうの項 $u^3 \/ 3$ に入れると、3次まで正しい式になります。
    $ u approx q + q^3 / 3 $

    $s = sin^2 u$ も展開します。$sin u approx u - u^3 \/ 6$ を2乗して4次まで残すと、$s approx u^2 - u^4 \/ 3$ です。$u^2 approx q^2 + 2 q^4 \/ 3$、$u^4 approx q^4$ を入れると
    $ s approx q^2 + 2 / 3 q^4 - 1 / 3 q^4 = q^2 + q^4 / 3 $
    です。$q^2 = (omega t)^2 \/ 2$ に戻すと、次の式になります。
    $ s approx 1 / 2 (omega t)^2 + 1 / 12 (omega t)^4 $

    1つ目の項は、$x_0$ をかけると $(1 \/ 2) omega^2 x_0 t^2$ です。$omega^2 x_0 = alpha \/ (m x_0^2)$ は、出発点での加速度の大きさなので、これは「はじめの加速度がそのまま続くとき」に落ちる距離です。2つ目の項は、太陽に近づくと力が強くなり、もっと速く落ちることを表します。だから、符号は正です（図1）。

    $t = T \/ 2$ では、$omega t = (2 pi \/ P) times P \/ (8 sqrt(2)) = pi \/ (4 sqrt(2))$ なので、$(omega t)^2 = pi^2 \/ 32 approx 0.308$ です。
    $ s approx 0.308 / 2 + 0.308^2 / 12 = 0.154 + 0.008 = 0.162 $
    時間が半分たっても、地球は、はじめの距離のおよそ16%しか落ちていません。残りの84%を、あとの半分の時間で落ちます。

    #zu([1], fig1, [落ちていく地球の、太陽からの距離。破線は、はじめの加速度がずっと続くとした場合。落ち始めは2つがほとんど重なり、近づくほど、実線が下へ離れていく。])

    #kotae[$s approx (omega t)^2 \/ 2 + (omega t)^4 \/ 12$。1つ目は、はじめの加速度のまま落ちる分、2つ目は、近づいて力が強くなる分。$t = T \/ 2$ では、およそ 16%。]
  ]
  #verify(
    unit: [$alpha \/ x^2$ が力なので、$alpha$ の単位は N·m² $=$ kg·m³/s² です。$m x_0^3 \/ alpha$ の単位は kg·m³ $div$ (kg·m³/s²) $=$ s² で、平方根をとると s になります。],
    limit: [もし力が出発点の大きさのまま変わらなければ、$x_0 = (1 \/ 2) omega^2 x_0 t^2$ から $t = sqrt(2) \/ omega = P \/ (sqrt(2) pi)$、つまり約82日かかります。近づくほど強くなる力では、これより短いはずで、約65日はたしかに短くなっています。],
    other: [加速度の大きさは $alpha \/ (m x^2)$ で、$s$ で書くと $s'' = omega^2 (1 - s)^(-2) approx omega^2 (1 + 2 s)$ です（$'$ は時刻での微分）。右辺の $s$ に1つ目の項を入れると、$omega^2 (1 + omega^2 t^2)$ です。これを時刻で2回積分すると、$(omega t)^2 \/ 2 + (omega t)^4 \/ 12$ で、置換を使わなくても同じ式になります。],
    other-label: [別の道],
  )
  #pitfall[
    - はじめの加速度のまま落ちるとして $T$ を求める誤り：約82日になります。落ちるにつれて力が強くなることが抜けています。図1の破線が、落ち始めでしか実線と重ならないことを見ると気づけます。
    - (3) で、$u$ を1次の項だけで止める誤り：$u approx omega t \/ sqrt(2)$ を $s = sin^2 u$ に入れると、$s approx (omega t)^2 \/ 2 - (omega t)^4 \/ 12$ となり、4次の項の符号が逆になります。$t = T \/ 2$ では 15% です。力は近づくほど強くなるので、2つ目の項は落ちる量を増やすはずだと考えると、符号で気づけます。
    - (2) で $omega = 1 \/ P$ とする誤り：1周で進む偏角は1ではなく $2 pi$ です。このまま計算すると $T = pi P \/ (2 sqrt(2)) approx 1.1 P$ となり、落ちるのに1年以上かかることになります。$z = x_0 ee^(ii omega t)$ に $t = P$ を入れると、1 rad しか回っておらず、もとの位置に戻らないことで気づけます。同じ $omega$ を使うと、はじめの加速度のまま落ちる時間も $sqrt(2) P approx 1.4 P$ と長く出るので、2つの時間を比べても気づけません。
  ]
  #further[
    まっすぐ落ちる道は、とても細長くつぶれた軌道の半分と見られます。すると、1周の時間と軌道の大きさのあいだの法則から、$P \/ (4 sqrt(2))$ が、積分なしで出てきます（第6巻第7節「ケプラーの法則」）。
  ]
]
