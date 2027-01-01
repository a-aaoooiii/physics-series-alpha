#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：速度 v の複素平面での積分路。(a) Im ω > 0 では、極 v = ω/k（×）は実軸の上にあり、実軸に沿って積分する。
// (b) 解析接続で極が実軸の下へ移っても、積分路は極の下をまわる（ランダウの積分路）。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  for (x0, title) in ((0, [(a) $op("Im") omega > 0$]), (4.6, [(b) $op("Im") omega < 0$（解析接続）])) {
    line((x0 - 0.1, 0), (x0 + 3.8, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((x0 + 0.3, -1.1), (x0 + 0.3, 1.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((x0 + 3.85, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$op("Re") v$])
    content((x0 + 0.3, 1.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$op("Im") v$])
    content((x0 + 1.9, -1.25), anchor: "north", lab(size: 8pt, title))
  }
  // (a)
  line((0.0, 0.0), (3.6, 0.0), stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((2.0, 0.55), lab(size: 9pt, fill: c.red)[$times$])
  content((2.15, 0.6), anchor: "west", lab(size: 8pt, fill: c.red)[$v = omega slash k$])
  // (b)
  let x0 = 4.6
  line((x0, 0), (x0 + 1.6, 0), stroke: (paint: c.blue, thickness: 1.2pt))
  line(..range(0, 41).map(j => { let th = calc.pi + calc.pi * j / 40; (x0 + 2.0 + 0.4 * calc.cos(th), 0.75 * calc.sin(th)) }), stroke: (paint: c.blue, thickness: 1.2pt))
  line((x0 + 2.4, 0), (x0 + 3.6, 0), stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((x0 + 2.0, -0.45), lab(size: 9pt, fill: c.red)[$times$])
  content((x0 + 2.5, -0.62), anchor: "west", lab(size: 8pt, fill: c.red)[$v = omega slash k$])
})

// 図7.2：マクスウェル分布のランダウ減衰の割合 |γ|/ω_p = √(π/8) (kλ_D)^(−3) exp(−1/(2(kλ_D)²) − 3/2)（縦軸は対数）。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 11.0
  let sy = 0.55
  let x0 = 0.15
  let P(k, lg) = ((k - x0) * sx, (lg + 8) * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(x0, -8), P(0.58, -8), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(x0, -8), P(x0, 0.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for k in (0.2, 0.3, 0.4, 0.5) {
    line((P(k, -8).at(0), P(x0, -8).at(1) - 0.06), (P(k, -8).at(0), P(x0, -8).at(1) + 0.06), stroke: st)
    content((P(k, -8).at(0), P(x0, -8).at(1) - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
  }
  for lg in (-8, -6, -4, -2, 0) {
    line((-0.06, P(x0, lg).at(1)), (0.06, P(x0, lg).at(1)), stroke: st)
    content((-0.1, P(x0, lg).at(1)), anchor: "east", lab(size: 8pt, fill: c.sub)[$10^(#lg)$])
  }
  content((P(0.58, -8).at(0) + 0.06, P(x0, -8).at(1)), anchor: "west", lab(size: 8pt, fill: c.sub)[$k lambda_"D"$])
  content((0, P(x0, 0.6).at(1) + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$abs(gamma) slash omega_"p"$])
  let g(k) = calc.sqrt(calc.pi / 8) / calc.pow(k, 3) * calc.exp(-1 / (2 * k * k) - 1.5)
  // 近似式は kλ_D = 1/√3 で極大になり、0.4 をこえると頭打ちに見えるので、0.4〜0.5 は破線にする
  line(..range(0, 51).map(j => { let k = 0.15 + 0.25 * j / 50; P(k, calc.log(g(k), base: 10)) }), stroke: (paint: c.blue, thickness: 1.2pt))
  line(..range(0, 11).map(j => { let k = 0.4 + 0.1 * j / 10; P(k, calc.log(g(k), base: 10)) }), stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
})

// 図7.3：共鳴する電子と波のエネルギーのやりとり。位相速度 u = ω/k より少し遅い電子は速められ（波からエネルギーをもらう）、
// 少し速い電子は遅くされる（波にエネルギーをわたす）。マクスウェル分布のすそでは遅い電子のほうが多い。
#let fig73 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.6
  let sy = 32.0
  let F(v) = calc.exp(-v * v / 2) / calc.sqrt(2 * calc.pi)
  let u = 2.5
  let v0 = 1.6
  let P(v, y) = ((v - v0) * sx, y * sy)
  line(P(v0, 0), P(3.6, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((P(3.6, 0).at(0) + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$v$])
  line(..range(0, 41).map(j => { let v = v0 + 1.9 * j / 40; P(v, F(v)) }), stroke: (paint: c.blue, thickness: 1.2pt))
  content(P(1.85, F(1.75)), anchor: "west", lab(size: 8pt, fill: c.blue)[$F_0 (v)$])
  line(P(u, 0), P(u, 0.06), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  content(P(u, 0.061), anchor: "south", lab(size: 8pt, fill: c.red)[$u = omega slash k$])
  // 共鳴する電子の動き
  // 矢印は、曲線が点線と交わる高さ F(u) に置く（曲線は2つの矢じりのあいだを通り、矢印と交わらない）
  let ya = F(u)
  line(P(u - 0.5, ya), P(u - 0.12, ya), stroke: (paint: c.orange, thickness: 1.1pt), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  line(P(u + 0.5, ya), P(u + 0.12, ya), stroke: (paint: c.green, thickness: 1.1pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content(P(u - 0.55, ya), anchor: "east", lab(size: 8pt, fill: c.orange)[速められる（数が多い）])
  content(P(u + 0.55, ya), anchor: "west", lab(size: 8pt, fill: c.green)[遅くされる（数が少ない）])
})

#opener(no: 7, title: [ランダウ減衰], subtitle: [衝突がなくても、波は共鳴する粒子にエネルギーをわたして弱まる])

#goals(time: [90〜110分],
  [因果律に従って積分路を選び、#box[第6節]の分散関係の積分が主値積分と極のまわりの半円上の積分$ii pi F'_0$の和になることを示せる],
  [減衰の小さい波の減衰の割合を求め、マクスウェル分布のプラズマで、波長が短いほど急に強まる#strong[ランダウ減衰]を見積もれる],
  [波の位相速度に近い速さの電子と波のエネルギーのやりとりから、分布の傾きの符号で波が弱まるか強まるかが決まることを説明できる],
)

#prereq[#box[第1・2・6節]（デバイの長さ、プラズマ角振動数、ブラソフ方程式、静電的な電子の波の分散関係）、#box[第25巻第7・10・12節]（積分路の変形、留数、因果律と極の位置）、#box[第36巻第7節]（マクスウェル分布）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第6節]では、ブラソフ方程式から、電子の波の分散関係
$ 1 = omega_"p"^2 / k^2 integral_(-infinity)^infinity (F'_0 (v)) / (v - omega slash k) dif v $
を導きました。ところが、$omega$が実数だと、被積分関数は$v = omega slash k$で無限大になり、積分の値が決まりません。

この難しさを、1946~年にランダウが解きました。波を時刻0に立ち上げたとき、原因より前に結果が現れないという因果律にしたがって積分を扱うと、衝突がまったくなくても、波が時間とともに弱まることが導かれます。

この節では、#box[第25巻]の複素積分の道具を使ってその計算をし、波が弱まるしくみを、波と同じ速さで動く電子の運動から理解します。

#recall(src: [#box[第6節]、#box[第25巻第7・10・12節]、#box[第36巻第7節]])[
  - 電子の波の分散関係（#box[第6節]）：$F_0$は電子1~つあたりの速度の分布（#h(1.2pt)$integral F_0 dif v = 1$）、$F'_0 = upright(d) F_0 slash upright(d) v$です。位相速度$omega slash k$が熱運動の速さよりずっと大きいときの展開から$omega^2 approx omega_"p"^2 + 3 k^2 v_"t"^2$を得ました（$v_"t" = sqrt(k_"B" T slash m)$は熱運動の速さの目安）。
  - 積分路の変形（#box[第25巻第7節]）：被積分関数が正則な領域の中で積分路を動かしても、両端が同じなら、積分の値は変わりません。
  - 留数（#box[第25巻第10節]）：1位の極$a$の留数は$lim_(z -> a) (z - a) f(z)$です。
  - 因果律と極の位置（#box[第25巻第12節]）：場を$ee^(-ii omega t)$に比例させる約束では、応答関数$chi(omega)$が上半分と実軸で正則で、遠くで0に近づけば、インパルス応答は$t < 0$で0です。因果律を満たす応答関数の極は、すべて下半分にあります。
  - マクスウェル分布（#box[第36巻第7節]）：速度の1~つの成分の分布は、平均0、分散$v_"t"^2 = k_"B" T slash m_e$のガウス分布$F_0 (v) = ee^(-v^2 slash (2 v_"t"^2)) slash (sqrt(2 pi) v_"t")$です。
]

#part[因果律にしたがった積分]

#step(1, [どちらの$omega$で積分を決めるか])[
  分散関係の右辺は、電場への電子の応答から出てきたものです。外から角振動数$omega$の電場を加えた場合も、#box[第6節]のステップ7と同じ計算になり、電子の応答の係数（ゆらぎの電荷を$-nabla dot bold(P)$、$bold(P) = epsilon_0 chi bold(E)$と書いたときの電気感受率）は
  $ chi(omega) = -omega_"p"^2 / k^2 integral (F'_0 (v)) / (v - omega slash k) dif v $
  で、分散関係は$1 + chi(omega) = 0$です（$k > 0$とします）。因果律から、$chi(omega)$は$omega$の複素平面の上半分で正則な関数でなければなりません。

  $op("Im") omega > 0$なら、極$v = omega slash k$は実軸の上にあり、実軸に沿った積分はふつうに計算でき、$omega$について正則です（図7.1 (a)）。

  そこで、$chi(omega)$は、まず$op("Im") omega > 0$で積分によって決め、実軸とその下では、その関数を正則なまま広げたもの（解析接続、analytic continuation）だと考えます。

  広げ方は1~通りに決まります（このシリーズでは示しません）。
]

#step(2, [ランダウの積分路])[
  $op("Im") omega$を小さくしていくと、極$v = omega slash k$は実軸に近づき、やがて実軸の下へ移ります。$F'_0 (v)$をマクスウェル分布の式のまま複素数の$v$に広げると、被積分関数の正則でない点は極だけなので、積分路の変形の性質から、極をまたがないように積分路を動かしても、積分の値は変わりません。

  そこで、実軸の積分路を極の下へ押し下げ、極がいつも積分路の上にあるようにします（図7.1 (b)）。

  この、極の下をまわる積分路をランダウの積分路（Landau contour）と呼びます。こうして決めた関数が、解析接続です。
]

#zu("7.1", fig71, [速度$v$の複素平面での積分路（青）と、極$v = omega slash k$（×）。（a） $op("Im") omega > 0$では、極は実軸の上にある。（b）解析接続では、極が下へ移っても、積分路は極の下をまわる。])

#step(3, [極を避ける半円に沿って積分する])[
  $omega$が実数のとき（$u = omega slash k$が実数のとき）、ランダウの積分路は、実軸のうち$u$の前後の小さな区間$u - epsilon < v < u + epsilon$を除いた部分と、$u$のまわりで下をまわる半径$epsilon$の半円からできています。

  半円の上では$v = u + epsilon ee^(ii theta)$と書け、$theta$は$pi$から$2 pi$まで増えます（左から入って、下を通って右へ出る）。

  $dif v = ii epsilon ee^(ii theta) dif theta$なので、$epsilon -> 0$で
  $ integral_"半円" (F'_0 (v)) / (v - u) dif v = integral_pi^(2 pi) (F'_0 (u + epsilon ee^(ii theta))) / (epsilon ee^(ii theta)) ii epsilon ee^(ii theta) dif theta -> ii pi F'_0 (u) $
  です。留数$F'_0 (u)$に$2 pi ii$ではなく$pi ii$をかけた、半周分の値です。残りの実軸の部分は、$epsilon -> 0$の極限で
  $ upright(P) integral (F'_0 (v)) / (v - u) dif v = lim_(epsilon -> 0) (integral_(-infinity)^(u - epsilon) + integral_(u + epsilon)^infinity) (F'_0 (v)) / (v - u) dif v $
  です。極の両側で発散する部分が打ち消し合うため、この極限は有限です。これを主値積分（principal value integral）と呼び、$upright(P)$を付けます。#box[第25巻]で扱った対数の主値とは意味が違います。2つの積分を合わせると
  $ integral_"L" (F'_0 (v)) / (v - u) dif v = upright(P) integral (F'_0 (v)) / (v - u) dif v + ii pi F'_0 (u) $
  です（$upright(L)$はランダウの積分路）。
]

#stuck[
  - Q：極の上をまわってはいけないのですか。
  - A：上をまわると、虚部の符号が逆の$-ii pi F'_0 (u)$になり、$op("Im") omega > 0$の積分とつながらない関数になります。それは、原因より前に結果が現れる解に対応します。どちら側をまわるかは数学だけでは決まらず、因果律が決めます。
]

#part[減衰の割合]

#step(4, [減衰の小さい波])[
  分散関係を$D(omega) = 1 + chi(omega) = 0$と書き、$D = D_"r" + ii D_"i"$と実部と虚部に分けます。ステップ3から、実数の$omega$で
  $ D_"r" (omega) = 1 - omega_"p"^2 / k^2 upright(P) integral (F'_0 (v)) / (v - omega slash k) dif v, quad D_"i" (omega) = -(pi omega_"p"^2) / k^2 F'_0 (omega / k) $
  です。共鳴する電子が少なく$D_"i"$が小さいとき、解を$omega = omega_"r" + ii gamma$（#h(1.2pt)$abs(gamma) << omega_"r"$。$gamma < 0$なら振幅が減り、#h(1.2pt)$abs(gamma)$が減衰の割合です。この$gamma$は、#box[第2節]の圧力の係数$gamma$とは別のものです）とおき、$D$を$omega_"r"$のまわりで$gamma$について1#sym.wj;次まで展開し、小さな$gamma$と小さな$D_"i"$の積になる項$-gamma thin partial D_"i" slash partial omega$を落とすと
  $ D(omega_"r" + ii gamma) approx D_"r" (omega_"r") + ii D_"i" (omega_"r") + ii gamma (partial D_"r") / (partial omega) = 0 $
  です。実部からは$D_"r" (omega_"r") = 0$が出ます。主値積分を#box[第6節]と同じく展開すると、$omega_"r"^2 approx omega_"p"^2 + 3 k^2 v_"t"^2$です。虚部からは$gamma = -D_"i" slash (partial D_"r" slash partial omega)$が出ます。

  $D_"r" approx 1 - omega_"p"^2 slash omega^2$から、$omega approx omega_"p"$で$partial D_"r" slash partial omega approx 2 slash omega_"p"$なので
  $ gamma approx (pi omega_"p"^3) / (2 k^2) F'_0 (omega_"r" / k) $
  です。場は$ee^(-ii omega t) = ee^(-ii omega_"r" t) ee^(gamma t)$なので、$F'_0 < 0$なら$gamma < 0$で、波は弱まります。
]

#step(5, [マクスウェル分布のプラズマ])[
  マクスウェル分布では$F'_0 (v) = -(v slash v_"t"^2) F_0 (v)$です。$u = omega_"r" slash k$として、前の係数では$u approx omega_"p" slash k$とおくと
  $ gamma approx -(pi omega_"p"^3) / (2 k^2) omega_"p" / (k v_"t"^3 sqrt(2 pi)) ee^(-u^2 slash (2 v_"t"^2)) = -sqrt(pi / 8) omega_"p" / (k lambda_"D")^3 ee^(-u^2 slash (2 v_"t"^2)) $
  です。#box[第2節]で求めた$lambda_"D" omega_"p" = sqrt(k_"B" T slash m_e)$が$v_"t"$です。指数関数の値は指数のわずかな違いでも大きく変わるので、熱運動の補正を残し、$u^2 = omega_"r"^2 slash k^2 = (omega_"p"^2 + 3 k^2 v_"t"^2) slash k^2$を使って
  $ gamma approx -sqrt(pi / 8) omega_"p" / (k lambda_"D")^3 exp(-1 / (2 k^2 lambda_"D"^2) - 3 / 2) $
  です（図7.2）。この式は、減衰が小さい、$k lambda_"D"$が0.4ほどまでの波で、減衰の大きさを見積もる近似です。

  分散関係をこの近似を使わずに数値で解くと、$k lambda_"D"$が0.3〜0.4の波の$abs(gamma)$は、この式の値の3#sym.wj;分の2ほどです（このシリーズでは解きません）。
]

#definition(title: [定義　ランダウ減衰])[
  衝突の無視できるプラズマで、波の位相速度に近い速さの粒子が波とエネルギーをやりとりし、その速さでの速度の分布の傾きが負のとき、波が時間とともに弱まることを、#strong[ランダウ減衰]（Landau damping）と呼びます。

  電子の波で減衰が小さいとき、振幅は$ee^(gamma t)$で変わり、$gamma approx (pi omega_"p"^3 slash (2 k^2)) F'_0 (omega_"r" slash k)$です（弱まる割合は$abs(gamma)$#h(1.2pt)）。
]

#zu("7.2", fig72, [マクスウェル分布のプラズマのランダウ減衰の割合（ステップ5の近似式。縦軸は対数。破線の範囲では近似が粗い）。$k lambda_"D"$が0.2から0.4に変わるあいだに、1000倍以上大きくなる。])

#readeq[
  - #strong[意味]：分布のすそ（$u >> v_"t"$）の、波と同じ速さでの速度の分布の傾き$F'_0 (u)$で、減衰が決まります。
  - #strong[符号]：電子が全体として止まっていて、波が$v$の正の向きへ進む（$k > 0$、$omega_"r" > 0$）なら、$F'_0 (u) < 0$で$gamma < 0$（減衰）、$F'_0 (u) > 0$で$gamma > 0$（成長）です。逆の向きへ進む波（$u < 0$）では、#h(1.2pt)$partial D_"r" slash partial omega$の符号が変わるので、$F'_0$の符号と減衰・成長の対応は逆になります。
  - #strong[単位]：$omega_"p"^3 slash k^2$は$"s"^(-3) dot "m"^2$、$F'_0$は$("m/s")^(-2)$なので、$gamma$は$"s"^(-1)$です。
  - #strong[確かめ]：$k lambda_"D" -> 0$（波長がとても長い）では、指数$ee^(-1 slash (2 k^2 lambda_"D"^2))$で$gamma$は急に0に近づきます。位相速度が熱運動よりずっと速く、共鳴する電子がほとんどいないからで、#box[第2節]の冷たいプラズマの振動に戻ります。
]

#example("read-6",split:false,title: [何回振動すると弱まるか])[
  $k lambda_"D" = 0.30$の波では、$omega_"r" = omega_"p" sqrt(1 + 3 times 0.09) approx 1.13 omega_"p"$で
  $ abs(gamma) approx sqrt(pi / 8) omega_"p" / 0.027 exp(-5.56 - 1.50) approx 0.020 omega_"p" $
  です。振幅が$1 slash ee$になるまでの時間$1 slash abs(gamma)$のあいだに、振動する回数は
  $ omega_"r" / (2 pi abs(gamma)) approx 1.13 / (2 pi times 0.020) approx 9 $
  です。波長がもう少し短いと、減衰はさらに急に強まり、デバイの長さの十数倍より短い波長の電子の波は、プラズマの中をほとんど伝わりません（確認問題7.1）。
]

#part[共鳴する電子と波]

#step(6, [エネルギーはどこへ行くか])[
  波と一緒に動く座標系で見ると、波の電場は止まった山と谷の並びです。波の位相速度$u$よりずっと速い、またはずっと遅い電子は、山と谷を次々に越えていき、平均すると、エネルギーのやりとりはありません。

  ところが、$u$に近い速さの電子は、山と谷のあいだに長くとどまり、電場に押され続けます。1~つ1~つの電子が前と後ろのどちらへ押されるかは、はじめにいた場所によりますが、平均すると、$u$より少し遅い電子は速くなり（波からエネルギーをもらい）、少し速い電子は遅くなります（波にエネルギーをわたします。図7.3）。

  マクスウェル分布のすそでは、$F'_0 < 0$で、少し遅い電子のほうが少し速い電子より多いので、全体として電子がエネルギーをもらい、波は弱まります。

  $F'_0 > 0$の速さに位相速度があると、逆に波が強まります。
]

#zu("7.3", fig73, [位相速度$u$の近くの電子。少し遅い電子は速められ（橙）、少し速い電子は遅くされる（緑）。分布の傾きが負なので、速められる電子のほうが多く、波のエネルギーは電子に移る。])

#misread[
  ランダウ減衰を電子どうしの衝突による摩擦と考えると、衝突を無視したブラソフ方程式から減衰を導ける理由が説明できません。

  波のエネルギーは、熱になって失われるのではなく、共鳴する電子の運動エネルギーとして、速度の分布の形の中に移ります。

  1946~年のランダウの予言は、1960~年代にプラズマの実験で確かめられました。
]

#summary[因果律に従って極の下をまわると、主値積分に$ii pi F'_0 (omega slash k)$が加わります。\ $F'_0 < 0$なら、共鳴する電子が波からエネルギーを受け取り、波は弱まります。]

#exercise("E7-0", [波のエネルギーが半分になる時間],kind:[例題])[
電子の波の振幅がランダウ減衰で8.0~μsごとに半分になります。波のエネルギーは振幅の2#sym.wj;乗に比例します。

エネルギーが半分になる時間と、時間$t$で振幅が$exp(gamma t)$~倍になるときの定数$gamma$を求めてください。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  マクスウェル分布のプラズマで、ステップ5の式を使います。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$k lambda_"D" = 0.40$のとき、$omega_"r" slash omega_"p"$と$abs(gamma) slash omega_"p"$を求めなさい。],
    [(2)　（1）の波は、振幅が$1 slash ee$になるまでに、何回振動しますか。],
    [(3)　$k lambda_"D" = 0.20$のときの$abs(gamma) slash omega_"p"$を求め、（1）とくらべなさい。],
  )
]

#exercise("s7.2", [7.2])[
  ステップ3で求めた、極を避ける半円に沿った積分を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ3の$F'_0 (v)$を1でおきかえた主値積分$upright(P) integral_(u - a)^(u + a) dif v slash (v - u)$が0になることを示しなさい（$a > 0$）。],
    [(2)　同じ区間で、極の下をまわる積分路に沿った$integral dif v slash (v - u)$を求めなさい。また、極の上をまわる積分路ではいくらになりますか。],
    [(3)　$op("Im") omega > 0$から$omega$を実数に近づけるとき、極$v = omega slash k$（$k > 0$）は実軸のどちら側から近づきますか。そこから、（2）のどちらの積分路が因果律に合うかを説明しなさい。],
  )
]

#exercise("s7.3", [7.3])[
  マクスウェル分布の電子に、速いビームの電子を少し加えた、次の分布を考えます。
  $ F_0 (v) = 0.9 M(v; 0, v_"t") + 0.1 M(v; 4 v_"t", 0.5 v_"t") $
  ここで$M(v; v_0, s) = (1 slash (sqrt(2 pi) s)) ee^(-(v - v_0)^2 slash (2 s^2))$は、平均$v_0$、幅$s$のガウス分布です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$v = 3.5 v_"t"$での$F'_0$の符号を、2~つの項の大きさをくらべて求めなさい（$v_"t" = 1$の単位で計算してよい）。],
    [(2)　位相速度が$3.5 v_"t"$の電子の波は、弱まりますか、強まりますか。そのエネルギーはどこからくるか説明しなさい。],
  )
]

#deepdive[
  波の振幅が大きくなると、共鳴する電子は、波のポテンシャルエネルギーの谷に捕まって往復するようになり、速度の分布の傾きが位相速度のまわりで平らになって、減衰は止まります。

  このように、波が分布の形を変えて自分の減衰や成長を変える現象は、非線形な波と粒子の相互作用として研究されています。

  また、ランダウ減衰と同じしくみは、プラズマの外でも、銀河の中の星の集団の波などに現れます。このシリーズでは扱いません。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([分散関係の積分の極を因果律にしたがって扱い、主値積分と$ii pi F'_0$の和になることを導ける], [ステップ1〜3、図7.1、手が止まりやすいところ、確認問題7.2]),
  ([減衰の小さい波の減衰の割合を求め、マクスウェル分布のプラズマでランダウ減衰を見積もれる], [ステップ4・5、定義（ランダウ減衰）、図7.2、式を読む、#study-ref("read-6")[解説例「何回振動すると弱まるか」]、確認問題7.1]),
  ([共鳴する電子と波のエネルギーのやりとりから、分布の傾きの符号で減衰か成長かが決まることを説明できる], [ステップ6、図7.3、よくある誤解、確認問題7.3]),
)

#nextsec([第61巻　非線形力学とカオス])[
  この巻では、プラズマの小さなゆらぎを1#sym.wj;次まで書いて扱いました。次の巻では、1#sym.wj;次の近似が使えない非線形な運動を扱い、決まった法則に従っているのに予測できなくなる運動（カオス）を調べます。
]
]
