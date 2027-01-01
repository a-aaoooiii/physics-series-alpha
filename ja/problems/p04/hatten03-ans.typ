#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左 円い丘（R = 5.0 m、v0 = 3.5 m/s）。cosθ = 3/4 の点 (3.307, 3.75) で離れ、そのあとは放物運動（速度 (4.547, −4.010) m/s）
//      右 放物線の丘 z = −x²/(2L) と、同じ頂上から水平に投げ出された物体の軌道 z = −g x²/(2 v0²)（v0² = gL/2、2gL）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let tens = (paint: c.sub, thickness: 0.6pt, dash: "dotted")
  // 左
  let u = 0.58
  let pts = range(61).map(i => { let a = 105deg - 105deg * i / 60; (5 * calc.cos(a) * u, 5 * calc.sin(a) * u) })
  line(..pts, (5 * calc.cos(105deg) * u, 0), close: true, fill: c.gray-l, stroke: none)
  line(..pts, stroke: (paint: c.ink, thickness: 1.2pt))
  line((5 * calc.cos(105deg) * u, 0), (6.3 * u, 0), stroke: st)
  line((0, 0), (0, 5 * u), stroke: tens)
  line((0, 0), (3.307 * u, 3.75 * u), stroke: tens)
  arc((0, 0.75), start: 90deg, stop: 48.59deg, radius: 0.75, stroke: (paint: c.ink, thickness: 0.7pt))
  content((0.98 * calc.cos(69deg), 0.98 * calc.sin(69deg)), anchor: "center", lab()[$theta$])
  content((1.75 * u, 1.5 * u), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$R$])
  let th = range(41).map(i => { let a = 90deg - 41.41deg * i / 40; (5 * calc.cos(a) * u, 5 * calc.sin(a) * u) })
  line(..th, stroke: (paint: c.blue, thickness: 2pt))
  curve(t => ((3.3072 + 4.5466 * t) * u, (3.75 - 4.0098 * t - 4.9 * t * t) * u), 0, 0.5566, n: 40, stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  arr((0, 5 * u + 0.1), (0.9, 5 * u + 0.1), color: c.blue)
  content((0.95, 5 * u + 0.12), anchor: "west", lab(size: 8pt, fill: c.blue)[$v_0$])
  circle((3.3072 * u, 3.75 * u), radius: 0.07, fill: c.red, stroke: none)
  content((3.3072 * u + 0.12, 3.75 * u + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.red)[離れる点])
  // 右
  let ox = 5.7
  let oy = 5 * u
  let w = 1.75
  let hill(x) = -x * x / 2
  let xm = 2.3
  line(..range(61).map(i => { let x = -0.55 + (xm + 0.55) * i / 60; (ox + x * w, oy + hill(x) * w * 0.7) }), (ox - 0.55 * w, oy + hill(xm) * w * 0.7), close: true, fill: c.gray-l, stroke: none)
  curve(x => (ox + x * w, oy + hill(x) * w * 0.7), -0.55, xm, n: 80, stroke: (paint: c.ink, thickness: 1.2pt))
  curve(x => (ox + x * w, oy - x * x / 4 * w * 0.7), 0, 2.75, n: 80, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  curve(x => (ox + x * w, oy - x * x * w * 0.7), 0, 1.63, n: 80, stroke: (paint: c.green, thickness: 1.2pt, dash: "dash-dotted"))
  arr((ox, oy + 0.1), (ox + 0.9, oy + 0.1), color: c.blue)
  content((ox + 0.95, oy + 0.12), anchor: "west", lab(size: 8pt, fill: c.blue)[$v_0$])
  content((ox + 2.0 * w, oy - 0.85 * w * 0.7), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$v_0^2 = 2 g L$])
  content((ox + 1.62 * w, oy - 2.68 * w * 0.7), anchor: "north", lab(size: 8pt, fill: c.green)[$v_0^2 = g L \/ 2$])
  content((ox + 0.35 * w, oy - 1.7 * w * 0.7), anchor: "center", lab(size: 8pt, fill: c.sub)[丘 $z = -x^2 \/ (2 L)$])
})

#solution([3], level: "hatten", title: [丘を越える物体は、いつ面を離れるか], aim: [面が押す力を直接求めるかわりに、「速度の水平成分の増え方」として読み、面を離れる条件を1つの関数の増減に言いかえること。], fuda: "4-4, 4-5, 4-11, 1-4", back: [第11節の、速度と垂直な力が仕事をしないこと、第5節の成分に分けた運動方程式、第4節の速度の成分、第1巻第4節の、速度が位置で決まるときの加速度])[
  #plan[
    物体は、面の形に沿って動くので、速度の鉛直成分は水平成分で書けます。面が押す力は速度と垂直で仕事をしないので、力学的エネルギー保存則から、位置 $x$ ごとの $v_x$ が決まります。

    次に、水平の向きの運動方程式を見ます。重力には水平成分がないので、$v_x$ を変えるのは面が押す力だけです。面は外向きに押すことしかできないので、下り坂では $v_x$ は増えるしかありません。「面の上にいるとしたときの $v_x$」が増えなくなるところが、面を離れるところです。

    (2)(3) では、$v_x^2$ の式を作り、その増減を調べます。
  ]
  #solve[
    #strong[(1)]　面の上では、いつも $z = h(x)$ が成り立ちます。この両辺を時刻で微分すると、合成関数の微分から、速度の鉛直成分は $v_z = h'(x) v_x$ です。速さの2乗は
    $ abs(bold(v))^2 = v_x^2 + v_z^2 = {1 + h'(x)^2} v_x^2 $
    です。面が押す力は、いつも速度と垂直なので仕事をしません。力学的エネルギー保存則から
    $ 1 / 2 m {1 + h'(x)^2} v_x^2 + m g h(x) = 1 / 2 m v_0^2 + m g h(0) $
    です。$v_x^2$ について解くと、次のようになります。
    $ v_x^2 = (v_0^2 + 2 g {h(0) - h(x)}) / (1 + h'(x)^2) $

    次に、面が押す力を成分に分けます。面に沿う向きは $(1, h')$（$x$ 成分、$z$ 成分の順）なので、これと直交して上を向く単位ベクトルは $(-h', 1) \/ sqrt(1 + h'^2)$ です。面が押す力の水平成分は $-h' N \/ sqrt(1 + h'^2)$ で、重力には水平成分がありません。

    $v_x$ は位置 $x$ で決まるので、水平の加速度は、合成関数の微分で
    $ (dif v_x) / (dif t) = (dif v_x) / (dif x) (dif x) / (dif t) = v_x (dif v_x) / (dif x) = 1 / 2 (dif (v_x^2)) / (dif x) $
    と書けます。水平の向きの運動方程式は
    $ m / 2 (dif (v_x^2)) / (dif x) = (-h'(x)) / sqrt(1 + h'(x)^2) N $
    です。$x > 0$ では $h'(x) != 0$ なので、$N$ について解けます。
    $ N = (m sqrt(1 + h'(x)^2)) / (-h'(x)) dot 1 / 2 (dif (v_x^2)) / (dif x) $

    下り坂では $-h' > 0$ なので、$N$ の符号は $v_x^2$ の導関数の符号と同じです。面は物体を引けず、$N$ は負になれません。そこで、上の式で作った $v_x^2$ が増えているあいだは、物体は面の上にいられます。増えなくなるところで $N = 0$ になり、その先は、面の上にいるためには $N < 0$ が必要になるので、物体は面を離れます。

    #kotae[$v_x^2 = [v_0^2 + 2 g {h(0) - h(x)}] \/ {1 + h'(x)^2}$、\ $N = m sqrt(1 + h'(x)^2) \/ {-2 h'(x)} times upright(d) (v_x^2) \/ upright(d) x$。\ 面を離れるのは、面の上での $v_x$ が増えなくなる（最大になる）ところ。]

    #strong[(2)]　円の中心を原点にとり直すと、面の上の点は $x = R sin theta$、$h = R cos theta$ です。頂上から下がった高さは $h(0) - h = R (1 - cos theta)$ です。円の接線は半径と直交するので、傾きは $h' = -tan theta$ で、$1 + h'^2 = 1 \/ cos^2 theta$ です。これらを (1) の式に入れると、次のようになります。
    $ v_x^2 = cos^2 theta {v_0^2 + 2 g R (1 - cos theta)} $

    $x = R sin theta$ は、$0 <= theta < 90 degree$ で $theta$ とともに増えるので、$x$ のかわりに $theta$ についての増減を調べてかまいません。さらに $C = cos theta$ とおくと、$theta$ が増えるとき $C$ は1から減っていきます。$v_x^2 = f(C)$ とすると
    $ f(C) = (v_0^2 + 2 g R) C^2 - 2 g R C^3, quad (dif f) / (dif C) = 2 C (v_0^2 + 2 g R - 3 g R C) $
    です。$C$ が減るとき $f$ が増えるのは、$dif f \/ upright(d) C < 0$ のとき、つまり
    $ C > (v_0^2 + 2 g R) / (3 g R) = 2 / 3 + v_0^2 / (3 g R) $
    のときです。$v_0^2 < g R$ なので右辺は1より小さく、物体は頂上ですぐには離れません。$C$ が右辺の値まで下がると、$v_x^2$ は最大になり、そこで面を離れます。

    頂上から下がった高さは
    $ R (1 - cos theta) = R (1 / 3 - v_0^2 / (3 g R)) = R / 3 - v_0^2 / (3 g) $
    で、$v_0 -> 0$ では $R \/ 3$ に近づきます。

    数値を入れます。$v_0^2 \/ (g R) = 12.25 \/ 49 = 1 \/ 4$ なので
    $ cos theta = 2 / 3 + 1 / 3 times 1 / 4 = 3 / 4 $
    です。離れる位置は、頂上から $5.0 times 1 \/ 4 = 1.25$~m 下です（図2の左）。

    #kotae[$cos theta = 2 \/ 3 + v_0^2 \/ (3 g R)$ のところ。$v_0 -> 0$ では、頂上から $R \/ 3$ 下がったところに近づく。\ 数値では $cos theta = 3 \/ 4$ で、頂上から 1.25 m 下。]

    #strong[(3)]　$h = -x^2 \/ (2 L)$ なので、$h' = -x \/ L$、$h(0) - h = x^2 \/ (2 L)$ です。(1) の式に入れ、分子と分母に $L^2$ をかけると
    $ v_x^2 = (v_0^2 + g x^2 \/ L) / (1 + x^2 \/ L^2) = (L^2 v_0^2 + g L x^2) / (L^2 + x^2) $
    です。分子を $g L (L^2 + x^2) - L^2 (g L - v_0^2)$ と書き直すと、割り算ができて、増減が見やすくなります。
    $ v_x^2 = g L - (L^2 (g L - v_0^2)) / (L^2 + x^2) $

    $x$ で微分すると、$1 \/ \(L^2 + x^2\)$ の微分が $-2 x \/ (L^2 + x^2)^2$ なので
    $ 1 / 2 (dif (v_x^2)) / (dif x) = (L^2 (g L - v_0^2) x) / (L^2 + x^2)^2 $
    です。いっぽう、(1) の $N$ の式の、残りの部分は
    $ (m sqrt(1 + h'^2)) / (-h') = m sqrt(1 + x^2 / L^2) dot L / x = (m sqrt(L^2 + x^2)) / x $
    です。2つをかけると、$x$ が約分されます。
    $ N = (m L^2 (g L - v_0^2)) / ((L^2 + x^2)^(3 \/ 2)) $

    符号は $g L - v_0^2$ だけで決まり、$x$ によりません。だから、場合は3つに分かれます。
    - $v_0^2 < g L$ のとき：どこでも $N > 0$ です。坂がどれだけ急になっても、物体は面を離れません。
    - $v_0^2 = g L$ のとき：どこでも $N = 0$ です。
    - $v_0^2 > g L$ のとき：面の上にいるには、はじめから $N < 0$ が必要です。物体は、頂上ですぐに面を離れます。

    $v_0^2 = g L$ の場合を、頂上から水平に速さ $v_0$ で投げ出された物体と比べます。投げ出された物体は $x = v_0 t$、$z = -g t^2 \/ 2$ と動くので、$t$ を消すと、軌道は
    $ z = -(g x^2) / (2 v_0^2) $
    です。$v_0^2 = g L$ を入れると $z = -x^2 \/ (2 L)$ で、丘の形とぴったり重なります。重力だけで丘と同じ道を進めるので、面は押す必要がなく、$N = 0$ なのです。

    #zu([2], fig2, [左：$R = 5.0$~m、$v_0 = 3.5$~m/s の円い丘。$cos theta = 3 \/ 4$ の点で離れ、放物運動（破線）に移る。右：放物線の丘と、頂上から投げ出された物体の軌道。$v_0^2 = 2 g L$ なら丘の上を通る。$v_0^2 = g L \/ 2$ の軌道は丘の中に入るので、実際には面に押されて丘に沿う。])

    #kotae[$N = m L^2 (g L - v_0^2) \/ (L^2 + x^2)^(3 \/ 2)$。\ $v_0^2 < g L$ なら、どこまで下っても離れない。$v_0^2 > g L$ なら、頂上ですぐに離れる。\ $v_0^2 = g L$ なら、投げ出された物体の軌道が丘と重なるので、ずっと $N = 0$。]
  ]
  #verify(
    unit: [$v_x^2$ の分子は (m/s)²、分母の $h'$ は傾きで単位がありません。$N$ の式は、kg × (m/s)² ÷ m = kg·m/s² = N です。(3) の $N$ も、$m L^2 dot g L \/ L^3$ の形で $m g$ と同じ単位です。],
    limit: [(3) で $v_0 = 0$、$x -> 0$ とすると $N = m g$ で、平らな頂上に置いた物体の力のつり合いに戻ります。(2) で $v_0^2 -> g R$ とすると $cos theta -> 1$ で、頂上ですぐに離れる場合につながります。],
    number: [(2) の数値を、円の中心の向きの運動方程式で確かめます。1.25 m 下がると、速さの2乗は $3.5^2 + 2 times 9.8 times 1.25 = 36.75$（m²/s²）です。面を離れる瞬間は $N = 0$ で、重力の中心向きの成分 $m g cos theta$ だけで円に沿うので、速さの2乗は $g R cos theta = 49 times 3 \/ 4 = 36.75$（m²/s²）でなければなりません。2つは一致します。],
  )
  #pitfall[
    - 速さ $abs(bold(v))$ と水平成分 $v_x$ を取りちがえる誤り：下り坂では、速さはいつも増えます。$abs(bold(v))^2$ の増減を見ると、「円い丘でも、どこまでも離れない」という答えになります。横（$theta = 90 degree$）まで面に沿うなら、そこでの $v_x$ は0ですが、水平に押し戻す力はどこにもないことで気づけます。
    - 面が押す力を $N = m g cos theta$ とする誤り：これは止まっている物体か、まっすぐな斜面の式です。この式では $theta = 90 degree$ まで離れないことになります。(2) の数値の $cos theta = 3 \/ 4$ の点で、中心に向かう力の成分 $m g cos theta - N$ が0になり、円に沿って曲がれないことで気づけます。
    - 坂が急になれば必ず離れるとする誤り：放物線の丘は、下るほど急になりますが、$v_0^2 < g L$ なら離れません。(3) の $N$ の式の符号が、$x$ によらないことで気づけます。
  ]
  #further[
    鉛直の向きの運動方程式も使うと、$N = m {g + h''(x) v_x^2} \/ sqrt(1 + h'(x)^2)$ と書けます。離れるのは、丘の曲がり $abs(h'')$ が、その点から同じ速度で投げ出された物体の軌道の曲がり $g \/ v_x^2$ に追いつくところです。下るほど $v_x$ が増えて、$g \/ v_x^2$ は小さくなります。それでも、放物線の丘（$v_0^2 < g L$）では $v_x^2$ が $g L$ に届かないので、$g \/ v_x^2$ は $abs(h'') = 1 \/ L$ より大きいままで、丘の曲がりが追いつくことはありません。
  ]
]
