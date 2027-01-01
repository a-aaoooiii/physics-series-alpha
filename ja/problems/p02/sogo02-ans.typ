#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：α = 144° の道 z_0 → z_1 → … → z_5 = z_0 と、円（中心 ℓ/(1 − e^(iα)) = (1/2 + (i/2)cot 72°)ℓ、半径 ℓ/(2 sin 72°)）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 4.0
  let al = 144deg
  let st = (paint: c.sub, thickness: 0.5pt)
  let cx = 0.5 * L
  let cy = 0.5 * calc.cos(al / 2) / calc.sin(al / 2) * L
  let R = L / (2 * calc.sin(al / 2))
  let pts = ((0, 0),)
  for k in range(5) {
    let (x, y) = pts.last()
    pts.push((x + L * calc.cos(k * al), y + L * calc.sin(k * al)))
  }
  line((-0.9, 0), (L + 1.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.75), (0, 2.9), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((L + 1.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実軸])
  content((0, 2.96), anchor: "south", lab(size: 8pt, fill: c.sub)[虚軸])
  circle((cx, cy), radius: R, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  circle((cx, cy), radius: 0.05, fill: c.orange, stroke: none)
  for k in range(5) {
    let (a, b) = (pts.at(k), pts.at(k + 1))
    line(a, b, stroke: (paint: c.blue, thickness: 1.3pt))
    // まん中より少し先に矢印
    let m(s) = (a.at(0) + s * (b.at(0) - a.at(0)), a.at(1) + s * (b.at(1) - a.at(1)))
    line(m(0.2), m(0.3), stroke: (paint: c.blue, thickness: 1.3pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
  }
  for k in range(5) { circle(pts.at(k), radius: 0.07, fill: c.ink, stroke: none) }
  content((-0.12, -0.12), anchor: "north-east", lab(size: 8pt)[$z_0 = z_5$])
  content((pts.at(1).at(0) + 0.12, -0.12), anchor: "north-west", lab(size: 8pt)[$z_1$])
  content((pts.at(2).at(0) - 0.05, pts.at(2).at(1) + 0.1), anchor: "south-east", lab(size: 8pt)[$z_2$])
  content((pts.at(3).at(0), pts.at(3).at(1) - 0.13), anchor: "north", lab(size: 8pt)[$z_3$])
  content((pts.at(4).at(0) + 0.08, pts.at(4).at(1) + 0.1), anchor: "south-west", lab(size: 8pt)[$z_4$])
  content((cx, cy + 0.12), anchor: "south", lab(size: 8pt, fill: c.orange)[中心])
  // 1つ目の角の、回る角 α
  arc((L + 0.6, 0), start: 0deg, stop: al, radius: 0.6, stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  content((L + 0.42, 0.62), anchor: "south-west", lab(size: 8pt, fill: c.red)[$alpha = 144 degree$])
})

// 図2：なめらかに曲がる道 z(t) = v₀τ (1 − e^((−1 + ix)s))/(1 − ix)（s = t/τ、x = Ωτ）。x = 0、0.5、1、3、−1。単位 v₀τ = 1
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 5.2
  let st = (paint: c.sub, thickness: 0.5pt)
  let z(x, s) = {
    let e = calc.exp(-s)
    let a = 1 - e * calc.cos(x * s * 1rad)
    let b = -e * calc.sin(x * s * 1rad)
    let d = 1 + x * x
    ((a - b * x) / d * S, (b + a * x) / d * S)
  }
  line((-0.5, 0), (S + 1.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.5 * S - 0.35), (0, 0.5 * S + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((S + 1.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実軸])
  content((0, 0.5 * S + 0.51), anchor: "south", lab(size: 8pt, fill: c.sub)[虚軸])
  circle((0.5 * S, 0), radius: 0.5 * S, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  for (x, w) in ((0, 1.3pt), (0.5, 1.1pt), (1, 1.5pt), (3, 1.1pt), (-1, 1.1pt)) {
    curve(s => z(x, s), 0, 9, n: 260, stroke: (paint: if x == 1 { c.blue } else { c.ink }, thickness: w))
    circle((S / (1 + x * x), x * S / (1 + x * x)), radius: 0.075, fill: if x == 1 { c.blue } else { c.ink }, stroke: none)
  }
  content((S + 0.08, -0.12), anchor: "north-west", lab(size: 8pt)[$Omega tau = 0$])
  content((0.8 * S + 0.1, 0.4 * S + 0.08), anchor: "south-west", lab(size: 8pt)[$Omega tau = 1 \/ 2$])
  content((0.5 * S - 0.15, 0.5 * S + 0.16), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$Omega tau = 1$])
  content((-0.12, 0.3 * S + 0.1), anchor: "east", lab(size: 8pt)[$Omega tau = 3$])
  content((0.5 * S - 0.15, -0.5 * S - 0.16), anchor: "north-east", lab(size: 8pt)[$Omega tau = -1$])
})

#solution([2], level: "sogo", title: [曲がりながら止まるロボットは、どこに着くか], aim: [「進んで回る」のくり返しを、複素数の公比の等比級数として書き、和の式から、道の形と着く場所を読むこと。とびとびの動きの極限が、なめらかな動きになることを確かめること。], fuda: "2", back: [第5節の等比級数の部分和、第6節のかけ算と回転、第7節のオイラーの公式と複素指数関数の微分、第4節の $sin$ の展開、第1節の1次の近似、第2節の指数関数])[
  #plan[
    1組の動きで進む矢印は、1つ前の矢印を角 $alpha$ だけ回したものです。複素数では、回すことは $ee^(ii alpha)$ をかけることなので、進んだ矢印の和 $z_n$ は、等比級数の部分和になります。

    (1)〜(4) は、この和の式をいろいろな形に直して読みます。(5) は、和のかわりに積分です。(6) で2つをつなぎ、(7) では、着く場所の式が表す図形を調べます。
  ]
  #solve[
    #strong[(1)]　はじめの向きは偏角0で、1組ごとに $alpha$ ずつ増えます。だから、$k$ 組を終えたあとに進む矢印は、長さが $ell$、偏角が $k alpha$ の $ell ee^(ii k alpha) = ell (ee^(ii alpha))^k$ です。$n$ 組の位置は、$k = 0$ から $n - 1$ までの和です。
    $ z_n = ell (1 + ee^(ii alpha) + ee^(2 ii alpha) + dots.c + ee^(ii (n - 1) alpha)) = ell (1 - ee^(ii n alpha)) / (1 - ee^(ii alpha)) $
    等比級数の部分和の式は、「公比をかけて引く」だけで出したので、公比が複素数でも使えます。$0 < alpha < 2 pi$ なので $ee^(ii alpha) != 1$ で、分母は0になりません。

    分子と分母は、どちらも $1 - ee^(ii gamma)$ の形です。ここから、角が半分の $ee^(ii gamma \/ 2)$ をくくり出すと、$ee^(ii gamma \/ 2) - ee^(-ii gamma \/ 2) = 2 ii sin (gamma \/ 2)$ なので
    $ 1 - ee^(ii gamma) = ee^(ii gamma \/ 2) (ee^(-ii gamma \/ 2) - ee^(ii gamma \/ 2)) = -2 ii sin gamma / 2 dot ee^(ii gamma \/ 2) $
    です。分子に $gamma = n alpha$、分母に $gamma = alpha$ を入れると、$-2 ii$ が約分されて、示したい式になります。
    $ z_n = ell (sin (n alpha \/ 2) ee^(ii n alpha \/ 2)) / (sin (alpha \/ 2) ee^(ii alpha \/ 2)) = ell (sin (n alpha \/ 2)) / (sin (alpha \/ 2)) ee^(ii (n - 1) alpha \/ 2) $

    #kotae[$k$ 組のあとに進む矢印は $ell ee^(ii k alpha)$。公比 $ee^(ii alpha)$ の等比級数の部分和を、$1 - ee^(ii gamma) = -2 ii sin (gamma \/ 2) ee^(ii gamma \/ 2)$ で書き直すと、与えられた式になる。]

    #strong[(2)]　中心を $c = ell \/ (1 - ee^(ii alpha))$ とおくと、(1) の途中の式は $z_n = c (1 - ee^(ii n alpha))$、つまり
    $ z_n - c = - c ee^(ii n alpha) $
    です。$abs(ee^(ii n alpha)) = 1$ なので、$c$ からの距離は、$n$ によらず $abs(c)$ です。(1) の書き直しから $abs(1 - ee^(ii alpha)) = 2 sin (alpha \/ 2)$ なので（$0 < alpha \/ 2 < pi$ で $sin$ は正です）、半径は次のとおりです。
    $ abs(c) = ell / (2 sin (alpha \/ 2)) $

    $alpha = 144 degree$ のとき、向きは $0 degree$、$144 degree$、$288 degree$、$432 degree$（$72 degree$ と同じ）、$576 degree$（$216 degree$ と同じ）と変わります。$5 alpha = 720 degree$ は2周分なので、$ee^(5 ii alpha) = 1$、$z_5 = 0$ です。道は、5組で出発点に戻る星の形になります（図1）。

    #zu([1], fig1, [$alpha = 144 degree$ の道（青）と、すべての $z_n$ が並ぶ円（破線）。円の半径は $ell \/ (2 sin 72 degree) approx 0.53 ell$。])

    出発点は円の上の点です。まっすぐ進む道（円の弦）が円と出会うのは両端だけなので、出発点に戻るのは、$z_n = 0$、つまり $ee^(ii n alpha) = 1$ となる自然数 $n$ があるときです。これは、$n alpha$ が $2 pi$ の整数倍になることなので、$alpha \/ (2 pi)$ が有理数（整数の比）のときです。たとえば $alpha = 1$~rad では、$pi$ が無理数なので $1 \/ (2 pi)$ も無理数で、円の上をいつまでも回り、ちょうど出発点に戻ることはありません。

    #kotae[$z_n - c = -c ee^(ii n alpha)$ なので、距離はいつも $abs(c) = ell \/ (2 sin (alpha \/ 2))$。$144 degree$ の道は図1の星形。戻るのは、$alpha$ が $2 pi$ の有理数倍のとき。]

    #strong[(3)]　$alpha$ は小さいので、$sin$ を3次まで展開します。
    $ sin alpha / 2 approx alpha / 2 - 1 / 6 (alpha / 2)^3 = alpha / 2 (1 - alpha^2 / 24) $
    $1 \/ (1 - x) approx 1 + x$ を使うと、半径は
    $ ell / (2 sin (alpha \/ 2)) approx ell / (alpha (1 - alpha^2 \/ 24)) approx ell / alpha (1 + alpha^2 / 24) $
    です。円周はこの $2 pi$ 倍です。いっぽう、ロボットが1周で進む道のりは $N ell = 2 pi ell \/ alpha$ です。比をとると
    $ (N ell) / (2 pi (ell \/ alpha)(1 + alpha^2 \/ 24)) = 1 / (1 + alpha^2 \/ 24) approx 1 - alpha^2 / 24 $
    で、道のりは、円周より $alpha^2 \/ 24$ の割合だけ短くなります。ロボットは円の弧ではなく、弦の上を進むからです。

    $N = 60$ なら $alpha = 2 pi \/ 60 = pi \/ 30$ なので、$alpha^2 \/ 24 = 9.87 \/ (900 times 24) approx 4.6 times 10^(-4)$、つまり 0.046% です。60 角形は、もうほとんど円です。

    #kotae[$sin (alpha \/ 2) approx (alpha \/ 2)(1 - alpha^2 \/ 24)$ から、半径と、道のりと円周の比 $1 - alpha^2 \/ 24$ が出る。$N = 60$ で 0.046% 短い。]

    #strong[(4)]　$k$ 組を終えたあとに進む矢印は、長さが $ell beta^k$、偏角が $k alpha$ です。$w = beta ee^(ii alpha)$ とおくと、これは $ell w^k$ と書けます。和は、(1) と同じく等比級数の部分和です。
    $ z_n = ell (1 + w + w^2 + dots.c + w^(n - 1)) = ell (1 - w^n) / (1 - w) $
    $abs(w^n) = beta^n$ は、$n$ を大きくすると0に近づきます。複素数の絶対値が0に近づけば、実部も虚部も0に近づくので、$w^n -> 0$ です。したがって、$z_n$ は次の点に近づきます。
    $ z_n -> ell / (1 - w) = ell / (1 - beta ee^(ii alpha)) $

    $beta = 1 \/ 2$、$alpha = 90 degree$ では、$w = ii \/ 2$ です。分母と分子に $1 + ii \/ 2$ をかけると
    $ ell / (1 - ii \/ 2) = (1 + ii \/ 2) / (1 + 1 \/ 4) ell = (0.8 + 0.4 ii) ell $
    です。道のりの合計は、長さだけの等比級数で、$ell (1 + 1 \/ 2 + 1 \/ 4 + dots.c) = 2 ell$ です。

    #kotae[公比 $w = beta ee^(ii alpha)$ の部分和で、$abs(w^n) = beta^n -> 0$ なので $ell \/ (1 - w)$ に近づく。数値の場合は $(0.8 + 0.4 ii) ell$、道のりは $2 ell$。]

    #strong[(5)]　$dif z \/ upright(d) t$ は、大きさが速さ $v_0 ee^(-t \/ tau)$、偏角が $Omega t$ の複素数です。
    $ (dif z) / (dif t) = v_0 ee^(-t \/ tau) ee^(ii Omega t) = v_0 ee^(lambda t), quad lambda = - 1 / tau + ii Omega $
    $(ee^(lambda t))' = lambda ee^(lambda t)$ なので、$ee^(lambda t) \/ lambda$ を微分すると $ee^(lambda t)$ になります。微分も積分も実部と虚部で別々に行うので、基本定理がそのまま使えて、時刻 $X$ での位置は
    $ z(X) = v_0 integral_0^X ee^(lambda t) dif t = v_0 (ee^(lambda X) - 1) / lambda $
    です。$abs(ee^(lambda X)) = ee^(-X \/ tau)$ は、$X$ が大きくなると0に近づくので
    $ z(X) -> - v_0 / lambda = v_0 / (1 \/ tau - ii Omega) = (v_0 tau) / (1 - ii Omega tau) $
    です。最後に、分子と分母に $tau$ をかけました。

    数値では $v_0 tau = 6.0$~m、$Omega tau = 1$ なので、近づく点は
    $ 6.0 / (1 - ii) = (6.0 (1 + ii)) / 2 = 3.0 + 3.0 ii quad "（m）" $
    です。出発点からの距離は $3.0 sqrt(2) approx 4.2$~m です。

    #kotae[$dif z \/ upright(d) t = v_0 ee^(lambda t)$ を積分すると、$-v_0 \/ lambda = v_0 tau \/ (1 - ii Omega tau)$ に近づく。数値の場合は $3.0 + 3.0 ii$（m）で、出発点から 4.2 m。]

    #strong[(6)]　公比は $beta ee^(ii alpha) = ee^(-Delta t \/ tau) ee^(ii Omega Delta t) = ee^(lambda Delta t)$ です。$lambda$ は (5) と同じ数です。(4) の点は
    $ ell / (1 - beta ee^(ii alpha)) = (v_0 Delta t) / (1 - ee^(lambda Delta t)) = - v_0 div (ee^(lambda Delta t) - 1) / (Delta t) $
    と書けます。最後の分数は、$ee^(lambda t)$ の $t = 0$ から $t = Delta t$ までの平均の変化率です。$Delta t -> 0$ では、$t = 0$ での導関数 $lambda ee^0 = lambda$ に近づきます。1次の近似で書けば、$ee^(lambda Delta t) approx 1 + lambda Delta t$ です。

    したがって、(4) の点は $-v_0 \/ lambda$ に近づきます。これは (5) の点です。小さく進んで小さく回ることを細かくくり返すと、なめらかに曲がる動きになるのです。

    #kotae[公比は $ee^(lambda Delta t)$ で、$(ee^(lambda Delta t) - 1) \/ Delta t -> lambda$。(4) の点は、(5) の点 $-v_0 \/ lambda$ に近づく。]

    #strong[(7)]　$x = Omega tau$、近づく点を $z_* = v_0 tau \/ (1 - ii x)$ とおきます。出発点0を通る直径 $v_0 tau$ の円の候補として、中心が実軸の上の $v_0 tau \/ 2$、半径が $v_0 tau \/ 2$ の円を考えます。$z_*$ から中心を引くと
    $ z_* - (v_0 tau) / 2 = (v_0 tau) / 2 (2 / (1 - ii x) - 1) = (v_0 tau) / 2 dot (1 + ii x) / (1 - ii x) $
    です。分子 $1 + ii x$ と分母 $1 - ii x$ は共役なので、絶対値が等しく、比の絶対値は1です。だから、$x$ がどんな実数でも $abs(z_* - v_0 tau \/ 2) = v_0 tau \/ 2$ で、近づく点はこの円の上にあります（図2）。

    #zu([2], fig2, [曲がり方をかえたときの道。どの道も、走る長さは同じ $v_0 tau$。近づく点（黒と青の丸）は、出発点を通る直径 $v_0 tau$ の円（破線）の上に並ぶ。])

    実軸からのずれは、$z_*$ の虚部です。分母と分子に $1 + ii x$ をかけると
    $ z_* = v_0 tau (1 + ii x) / (1 + x^2), quad op("Im") z_* = v_0 tau x / (1 + x^2) $
    です。円の、実軸からいちばん遠い点は、中心の真上と真下で、ずれは半径と同じ $v_0 tau \/ 2$ です。$x \/ (1 + x^2) = plus.minus 1 \/ 2$ は $(x minus.plus 1)^2 = 0$ と同じなので、$x = plus.minus 1$ のときです（符号は、左へ曲がるときが正）。

    走る道のりは、速さを積分して $integral_0^infinity v_0 ee^(-t \/ tau) dif t = v_0 tau$ で、$Omega$ によりません。同じ長さを走るのに、着く場所は曲がり方で変わります。出発点からの距離は
    $ abs(z_*) = (v_0 tau) / sqrt(1 + Omega^2 tau^2) $
    です。まっすぐ（$Omega = 0$）なら、走った長さがそのまま距離になります。きつく曲がるほど、進んだ分を、向きの変わった進みで打ち消すので、出発点の近くで止まります。横へのずれは、曲がりがゆるすぎても、きつすぎても小さく、$Omega tau = plus.minus 1$ のときにいちばん大きくなります。

    #kotae[$z_* - v_0 tau \/ 2$ の絶対値はいつも $v_0 tau \/ 2$（図2）。ずれの最大は $Omega tau = plus.minus 1$ のときの $v_0 tau \/ 2$。走る道のりは、いつも $v_0 tau$。きつく曲がるほど、出発点の近くに着く。]
  ]
  #verify(
    unit: [$Omega$ と $1 \/ tau$ の単位は、どちらも 1/s なので、$Omega tau$ は単位のない数で、1から引けます。$v_0 tau$ の単位は (m/s) × s $=$ m で、位置の単位です。],
    limit: [$Omega -> 0$ とすると、着く点は $v_0 tau$（まっすぐ走った長さ）になります。(4) で $beta -> 1$ とすると、着く点は $ell \/ (1 - ee^(ii alpha))$ で、(2) の円の中心です。円の上を回りながら、ごくゆっくり巻きこむので、中心に着くのです。],
    number: [(4) の数値の場合、はじめの5組の位置は、$ell$ を単位にして $1$、$1 + 0.5 ii$、$0.75 + 0.5 ii$、$0.75 + 0.375 ii$、$0.8125 + 0.375 ii$ です。もう $0.8 + 0.4 ii$ のすぐ近くにいます。],
  )
  #pitfall[
    - 「回ってから進む」と読んで、はじめの矢印を $ell ee^(ii alpha)$ とする誤り：すべての位置が、原点のまわりに $alpha$ だけ回ります。(4) の数値の場合、近づく点が $(-0.4 + 0.8 ii) ell$ になります。$n = 1$ を入れて、$z_1 = ell$（実軸の上）になるかを確かめると気づけます。(2) の半径や (3) の割合は、まちがえたままでも同じ値になるので、そこでは気づけません。
    - (4) の道のりを、着いた点までの距離 $abs(0.8 + 0.4 ii) ell approx 0.89 ell$ とする誤り：道のりは、進んだ長さをすべて足したもので、向きは関係ありません。最初の1組だけで $ell$ 進んでいるので、それより短いのはおかしいと気づけます。
    - (5) で、下の端 $t = 0$ の値の符号をまちがえて、$v_0 \/ lambda$ とする誤り：数値の場合に $-3.0 - 3.0 ii$（m）となります。$Omega = 0$ を入れると $-v_0 tau$ で、前へ進むロボットが後ろに着くことになるので、気づけます。下の端の値を引くのを忘れたときは、$z(X) = v_0 ee^(lambda X) \/ lambda$ となり、近づく点は0です。こちらは、$X = 0$ で原点にいないことで気づけます。
  ]
  #further[
    $1 \/ (1 - ii Omega tau)$ という形は、ゆれる力や電圧に、遅れてついていくものを調べると、何度も出てきます。そのとき $Omega$ は、ゆれの速さです。第3巻第7節「複素数で解く振動」の方法で、抵抗とゆれる力を受ける物体の速度を求めると、この形になります。
  ]
]
