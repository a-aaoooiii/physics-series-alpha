#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：切れ目（正の実軸）の両側を通る積分路。大きな円（反時計回り）→ 切れ目の下側を内へ → 小さな円（時計回り）→ 上側を外へ
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.85
  let e = 0.42
  let d = 0.13
  let aR = calc.asin(d / R)
  let ae = calc.asin(d / e)
  line((-2.35, 0), (2.55, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.05), (0, 2.15), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  // 切れ目
  line((0, 0), (2.25, 0), stroke: (paint: c.red, thickness: 1.8pt))
  // 大きな円
  arc((0, 0), start: aR, stop: 360deg - aR, radius: R, anchor: "origin", stroke: (paint: c.orange, thickness: 1.2pt))
  arr((R * calc.cos(62deg), R * calc.sin(62deg)), (R * calc.cos(67deg), R * calc.sin(67deg)), color: c.orange, w: 1.2pt, s: 0.6)
  arr((R * calc.cos(242deg), R * calc.sin(242deg)), (R * calc.cos(247deg), R * calc.sin(247deg)), color: c.orange, w: 1.2pt, s: 0.6)
  // 小さな円（時計回り）
  arc((0, 0), start: ae, stop: 360deg - ae, radius: e, anchor: "origin", stroke: (paint: c.green, thickness: 1.2pt))
  arr((e * calc.cos(215deg), e * calc.sin(215deg)), (e * calc.cos(195deg), e * calc.sin(195deg)), color: c.green, w: 1.2pt, s: 0.5)
  // 切れ目の両側
  let xe = e * calc.cos(ae)
  let xR = R * calc.cos(aR)
  line((xe, d), (xR, d), stroke: (paint: c.blue, thickness: 1.4pt))
  line((xe, -d), (xR, -d), stroke: (paint: c.blue, thickness: 1.4pt))
  arr((0.95, d), (1.2, d), color: c.blue, w: 1.4pt, s: 0.55)
  arr((1.2, -d), (0.95, -d), color: c.blue, w: 1.4pt, s: 0.55)
  // 極
  let q = 0.09
  line((-1 - q, -q), (-1 + q, q), stroke: (paint: c.red, thickness: 1.4pt))
  line((-1 - q, q), (-1 + q, -q), stroke: (paint: c.red, thickness: 1.4pt))
  content((-1.02, 0.17), anchor: "south", lab(size: 8pt, fill: c.red)[$-1 = ee^(ii pi)$])
  content((2.08, 0.2), anchor: "south-west", lab(size: 8pt, fill: c.blue)[上側（$theta = 0$）])
  content((2.08, -0.2), anchor: "north-west", lab(size: 8pt, fill: c.blue)[下側（$theta = 2 pi$）])
  content((-1.3, 1.3), anchor: "south-east", lab(size: 8pt, fill: c.orange)[半径 $R$])
  content((-0.42, -0.42), anchor: "north-east", lab(size: 8pt, fill: c.green)[半径 $epsilon$])
})

#solution([2], level: "hatten", title: [切れ目をはさんで、行きと帰り], aim: [多価関数の「とび」を邪魔ものにせず、行きと帰りの積分が打ち消し合わないことに使うこと。求めた積分を、変数の比をとる置きかえで、ほかの積分に結びつけること。], fuda: "25-2, 25-5, 25-6, 25-10", back: [第2節の多価関数、第5節の切れ目と $z^a$、第6節の大きさの見積もり、第10節の留数定理、第10巻第7節のガンマ関数])[
  #plan[
    $z^(s - 1)$ は、切れ目の上側と下側で、決まった数だけ倍率が違います。だから、切れ目の上側を外へ行き、下側を通って帰ると、2つの積分は打ち消し合わずに、$I(s)$ の定数倍が残ります。

    行きと帰りを大きな円と小さな円でつなげば、閉じた積分路ができます。内側の極は $z = -1$ だけです。

    (2) は、2つの変数の比を新しい変数にすると、指数関数の積分が先に終わって、$I(s)$ の形が残ります。(3) は $x^p$ を新しい変数にします。
  ]
  #solve[
    #strong[(1)]　#strong[積分路]　$f(z) = z^(s - 1) \/ (1 + z)$ とします。図1のように、次の4つの道をつないで、閉じた積分路を作ります。

    + 切れ目のすぐ上側を、$x = epsilon$ から $x = R$ まで外へ進む。
    + 半径 $R$ の大きな円を、反時計回りに、切れ目の下側まで回る。
    + 切れ目のすぐ下側を、$x = R$ から $x = epsilon$ まで内へ戻る。
    + 半径 $epsilon$ の小さな円を、時計回りに、切れ目の上側まで回る。

    $epsilon < 1 < R$ とします。この道は切れ目をまたがないので、内側では $f$ の値が1つに決まり、正則でないのは $z = -1$ だけです。最後に、上下の道を切れ目へ近づけ、$epsilon -> 0$、$R -> infinity$ とします。

    #zu([1], fig1, [切れ目（赤の太線）の両側を通る積分路。×は極。閉じた道は切れ目をまたがない。])

    #strong[行きと帰り]　上側では $theta -> 0$ なので、$z^(s - 1) = x^(s - 1)$ です。下側では $theta -> 2 pi$ なので、次の値になります。
    $ z^(s - 1) = x^(s - 1) ee^(2 pi ii (s - 1)) = x^(s - 1) ee^(2 pi ii s) $
    最後の等号では、$ee^(-2 pi ii) = 1$ を使いました。分母の $1 + z$ は、どちら側でも $1 + x$ です。帰りは $x$ が減る向きに進むので、符号が変わります。行きと帰りを合わせると、次の形になります。
    $ (1 - ee^(2 pi ii s)) integral_epsilon^R (x^(s - 1)) / (1 + x) dif x $

    #strong[2つの円]　$abs(z^(s - 1)) = r^(s - 1)$ です。大きな円の上では、$abs(1 + z) >= R - 1$ で、長さは $2 pi R$ なので、積分の大きさは次の値以下です。
    $ (R^(s - 1)) / (R - 1) dot 2 pi R = (2 pi R^s) / (R - 1) $
    $s < 1$ なので、$R -> infinity$ で0に近づきます。小さな円の上では、$abs(1 + z) >= 1 - epsilon$ なので、次の値以下です。
    $ (epsilon^(s - 1)) / (1 - epsilon) dot 2 pi epsilon = (2 pi epsilon^s) / (1 - epsilon) $
    $s > 0$ なので、$epsilon -> 0$ で0に近づきます。もとの積分が両端で収束するのも、同じ2つの条件のおかげです。$x -> 0$ では $x^(s - 1)$、$x -> infinity$ では $x^(s - 2)$ のように変わるからです。

    #strong[留数]　$-1$ の偏角は、$0 < theta < 2 pi$ から選ぶと $pi$ です。$z = -1$ は1位の極で、留数は分子の値になります。
    $ op("Res")(f, -1) = (ee^(ii pi))^(s - 1) = ee^(ii pi (s - 1)) = -ee^(ii pi s) $

    #strong[まとめる]　留数定理から、$epsilon -> 0$、$R -> infinity$ で次の式が成り立ちます。
    $ (1 - ee^(2 pi ii s)) I(s) = -2 pi ii thin ee^(ii pi s) $
    両辺に $ee^(-ii pi s)$ をかけると、左辺のかっこは $ee^(-ii pi s) - ee^(ii pi s) = -2 ii sin(pi s)$ になります。両辺を $-2 ii sin(pi s)$ で割ります（$0 < s < 1$ では $sin(pi s) != 0$ です）。
    $ I(s) = pi / (sin(pi s)) $

    #kotae[$I(s) = pi \/ sin(pi s)$。大きな円に沿う積分が消えるのに $s < 1$、小さな円に沿う積分が消えるのに $s > 0$ が必要。]

    #strong[(2)]　$Gamma(1 - s) = integral_0^infinity y^(-s) ee^(-y) dif y$ です（$1 - s > 0$ なので使えます）。2つの積をまとめると、2重積分になります。
    $ Gamma(s) Gamma(1 - s) = integral_0^infinity integral_0^infinity x^(s - 1) y^(-s) ee^(-(x + y)) dif x dif y $
    $y$ を止めたまま、$x$ の代わりに、比 $u = x \/ y$ を変数にします。$x = u y$、$dif x = y dif u$ なので、べきの部分は次のように、$y$ が消えます。
    $ x^(s - 1) y^(-s) dif x = u^(s - 1) y^(s - 1) dot y^(-s) dot y dif u = u^(s - 1) dif u $
    指数の部分は $ee^(-(1 + u) y)$ です。被積分関数はどこでも正なので、積分の順序を入れかえてよく、$y$ の積分を先にします。
    $ Gamma(s) Gamma(1 - s) = integral_0^infinity u^(s - 1) (integral_0^infinity ee^(-(1 + u) y) dif y) dif u = integral_0^infinity (u^(s - 1)) / (1 + u) dif u $
    右辺は $I(s)$ そのものです。
    $ Gamma(s) Gamma(1 - s) = pi / (sin(pi s)) $
    $s = 1 \/ 4$ では $1 - s = 3 \/ 4$、$sin(pi \/ 4) = 1 \/ sqrt(2)$ なので、積は $sqrt(2) pi approx 4.44$ です。$Gamma(1 \/ 4)$ や $Gamma(3 \/ 4)$ のそれぞれは簡単な数で書けませんが、積はきれいな値になります。

    #kotae[$Gamma(s) Gamma(1 - s) = I(s) = pi \/ sin(pi s)$。$Gamma(1 \/ 4) Gamma(3 \/ 4) = sqrt(2) pi approx 4.44$。]

    #strong[(3)]　$t = x^p$ とおきます。$x = t^(1 \/ p)$ なので、$dif x = (1 \/ p) t^(1 \/ p - 1) dif t$ です。
    $ J(p) = 1 / p integral_0^infinity (t^(1 \/ p - 1)) / (1 + t) dif t = 1 / p I(1 / p) = (pi \/ p) / (sin(pi \/ p)) $
    $p > 1$ なら $0 < 1 \/ p < 1$ なので、(1) の結果が使えます。

    #strong[$p$ が大きいとき]　$pi \/ p$ が0に近づき、$sin(pi \/ p) approx pi \/ p$ なので、$J(p) -> 1$ です。$p$ が大きいと、$x^p$ は、$x < 1$ ではほとんど0、$x > 1$ ではとても大きくなります。$1 \/ (1 + x^p)$ のグラフは、$0 <= x < 1$ で高さ1、$x > 1$ で高さ0の段に近づき、その面積が1なのです。

    #strong[$p$ が1に近いとき]　$sin(pi \/ p) = sin(pi - pi \/ p)$ で、$pi - pi \/ p = pi (p - 1) \/ p$ は0に近づきます。だから、およその値は次のとおりです。
    $ J(p) approx (pi \/ p) / (pi (p - 1) \/ p) = 1 / (p - 1) $
    $p -> 1$ で、限りなく大きくなります。$x$ が大きいところで、グラフは $x^(-p)$ のように下がり、$p$ が1に近いほど下がり方がゆるやかになるからです。1より先の裾（すそ）の面積は、およそ $integral_1^infinity x^(-p) dif x = 1 \/ (p - 1)$ で、これが面積のほとんどを占めます。

    #kotae[$J(p) = (pi \/ p) \/ sin(pi \/ p)$。$p -> infinity$ では、グラフが幅1、高さ1の段に近づくので1。$p -> 1$ では、裾が長く残るので、およそ $1 \/ (p - 1)$ で限りなく大きくなる。]
  ]
  #verify(
    unit: [単位を調べるため、$x$ を長さとみて、分母の1を正の長さ $a$ にかえます。$x = a t$ と置きかえると、次のようになります。
      $ integral_0^infinity (x^(s - 1)) / (a + x) dif x = a^(s - 1) I(s) $
      左辺の単位は、長さの $(s - 1) - 1 + 1 = s - 1$ 乗で、右辺とそろいます。],
    limit: [$s -> 0$ では、$I(s) approx 1 \/ s$ で限りなく大きくなります。$x = 0$ の近くの面積 $integral_0^1 x^(s - 1) dif x = 1 \/ s$ が主な項になるからです。また、$x$ を $1 \/ x$ に置きかえると $I(1 - s) = I(s)$ となり、$sin(pi - pi s) = sin(pi s)$ と合います。],
    number: [$s = 1 \/ 2$ で $x = t^2$ とおくと、$I = 2 integral_0^infinity dif t \/ (1 + t^2) = pi$ で、$pi \/ sin(pi \/ 2) = pi$ と一致します。(2) の $Gamma(1 \/ 2)^2 = pi$ も、知っている $Gamma(1 \/ 2) = sqrt(pi)$ と合います。(3) の $p = 4$ の値 $pi \/ (2 sqrt(2))$ は、知られている $integral_(-infinity)^infinity dif x \/ (x^4 + 1) = pi \/ sqrt(2)$ のちょうど半分です。],
  )
  #pitfall[
    #slip([$-1$ の偏角を、主値のつもりで $-pi$ とする], [切れ目を正の実軸に置いたので、偏角は0から $2 pi$ のあいだで選びます。], [答えが $ee^(-2 pi ii s)$ 倍になります。$s = 1 \/ 2$ では $-pi$ となり、正の関数の積分なのに負です。])
    #slip([切れ目の下側でも $z^(s - 1) = x^(s - 1)$ とする], [下側の点は、偏角が $2 pi$ 近くまで増えています。], [行きと帰りが打ち消し合い、左辺が0になります。右辺の $-2 pi ii thin ee^(ii pi s)$ は0ではないので、つじつまが合いません。])
    #slip([帰りの道で、向きの符号を変え忘れる], [下側では、$x$ が減る向きに進みます。], [$(1 + ee^(2 pi ii s)) I$ となり、$I = -pi ii \/ cos(pi s)$ と、虚数が出てきます。実数の積分なので、おかしいと気づけます。])
  ]
  #further[
    $p$ が2以上の整数なら、$J(p)$ は扇形の道でも求まります。正の実軸を外へ行き、$ee^(2 pi ii \/ p)$ の向きの半直線を戻ると、帰りも $x^p$ は同じ値で、$dif z$ に $ee^(2 pi ii \/ p)$ がかかるだけです。行きと帰りに決まった倍率の差がつけば、同じ方法が使えるのです。
  ]
]
