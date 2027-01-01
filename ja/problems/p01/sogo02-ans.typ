#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：U/ε = ξ^(−4) − 2ξ^(−2)（ξ = x/x0）。E = −3ε/4 の線と、その折り返し点 √(2/3) x0、√2 x0
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0
  let sy = 1.8
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let u(xi) = 1 / calc.pow(xi, 4) - 2 / (xi * xi)
  line((-0.2, 0), (3.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.3 * sy), (0, 1.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.3 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.25 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$U$])
  // 目盛り
  line((sx, -0.06), (sx, 0.06), stroke: st)
  content((sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$x_0$])
  line((0.7071 * sx, -0.06), (0.7071 * sx, 0.06), stroke: st)
  content((0.7071 * sx - 0.05, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$x_0 \/ sqrt(2)$])
  for (k, tx) in ((-1, [$-epsilon$]), (-0.75, [$-3 epsilon \/ 4$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  line((0, -sy), (sx, -sy), stroke: dot)
  line((sx, 0), (sx, -sy), stroke: dot)
  // E = −3ε/4
  line((0, -0.75 * sy), (2.2 * sx, -0.75 * sy), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  content((2.2 * sx + 0.06, -0.75 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$E = -3 epsilon \/ 4$])
  // U(x)
  curve(xi => (xi * sx, u(xi) * sy), 0.645, 3.25, n: 200, stroke: (paint: c.blue, thickness: 1.4pt))
  content((2.3 * sx, u(2.3) * sy - 0.08), anchor: "north-west", lab(fill: c.blue)[$U(x)$])
  for xi in (0.8165, 1.4142) {
    circle((xi * sx, -0.75 * sy), radius: 0.055, fill: c.red, stroke: none)
  }
  content((0.8165 * sx - 0.2, -0.75 * sy + 0.05), anchor: "south-east", lab(size: 8pt)[$sqrt(2 \/ 3) x_0$])
  content((1.4142 * sx + 0.06, -0.75 * sy - 0.06), anchor: "north-west", lab(size: 8pt)[$sqrt(2) x_0$])
  circle((sx, -sy), radius: 0.05, fill: c.blue, stroke: none)
})

#solution([2], level: "sogo", title: [近づくと押し返し、離れると引き寄せる力], aim: [ポテンシャルエネルギーから、力・つり合い・動ける範囲・逃げる条件・切る力を順に読み取ること。自然な目盛り（$x_0$ と $epsilon$）で式を書き直して、計算を軽くすること。], fuda: "1", back: [第10節のポテンシャルエネルギー・エネルギー図・無限大までの積分、第3節の微分の計算規則、第8節の $F$-$t$ グラフの面積と速度の変化、第9節の仕事])[
  #plan[
    力は $F = -upright(d) U \/ upright(d) x$、つり合いは $F = 0$、動ける範囲は $U <= E$ で決まります。途中で $epsilon$ と $x_0$ を使って $U$ を書き直すと、どの量も「$x_0$ の何倍」「$epsilon$ の何倍」という形になり、計算が軽くなります。逃がす問題は、押した直後の速度を $F$-$t$ グラフの面積から出し、力学的エネルギーが0以上になる条件に直します。ゆっくり引く問題は、引く力が、引き寄せる力と各位置でつり合い続けることから考えます。
  ]
  #solve[
    #strong[(1)]　$alpha \/ x^4 = alpha x^(-4)$ の導関数は $-4 alpha x^(-5)$、$-beta \/ x^2 = -beta x^(-2)$ の導関数は $2 beta x^(-3)$ です。したがって
    $ F(x) = - (dif U) / (dif x) = (4 alpha) / x^5 - (2 beta) / x^3 = 2 / x^5 (2 alpha - beta x^2) $
    です（最後の式は、$2 \/ x^5$ でくくりました）。$x > 0$ では $2 \/ x^5 > 0$ なので、$F$ の符号は $2 alpha - beta x^2$ の符号と同じです。$x < sqrt(2 alpha \/ beta)$ では $F > 0$（押し返す）、$x > sqrt(2 alpha \/ beta)$ では $F < 0$（引き寄せる）で、境目の $x = sqrt(2 alpha \/ beta)$ で $F = 0$ になります。

    #kotae[$F(x) = 4 alpha \/ x^5 - 2 beta \/ x^3$。$x < x_0$ で押し返し、$x > x_0$ で引き寄せる。つり合いの位置は $x_0 = sqrt(2 alpha \/ beta)$。]

    #strong[(2)]　$x_0^2 = 2 alpha \/ beta$、$x_0^4 = 4 alpha^2 \/ beta^2$ を入れると
    $ U(x_0) = alpha dot beta^2 / (4 alpha^2) - beta dot beta / (2 alpha) = beta^2 / (4 alpha) - beta^2 / (2 alpha) = - beta^2 / (4 alpha) $
    です。$dif U \/ upright(d) x = -F$ は、$x < x_0$ では負（$U$ は減る）、$x > x_0$ では正（$U$ は増える）なので、$U$ は $x_0$ でいちばん小さくなります。

    残りの様子は、$U$ を1つの分数にまとめて調べます。
    $ U(x) = (alpha - beta x^2) / x^4 $
    $U = 0$ となるのは $x^2 = alpha \/ beta$ のときで、$x = sqrt(alpha \/ beta) = x_0 \/ sqrt(2)$ です。$x -> 0$ では、分子が $alpha > 0$ に近づき、分母が0に近づくので、$U$ は限りなく大きくなります。$x > x_0 \/ sqrt(2)$ では分子が負なので $U < 0$ です。$x -> infinity$ では $alpha \/ x^4$ も $beta \/ x^2$ も0に近づくので、$U$ は負のまま0に近づきます。

    グラフは図1のとおりです。近いところは急な壁、遠いところはゆるやかな坂になっています。

    #zu([1], fig1, [$U(x) = alpha \/ x^4 - beta \/ x^2$ のグラフ（$epsilon = beta^2 \/ (4 alpha)$）。$x_0$ でいちばん低く $-epsilon$。内側は急な壁、外側はゆるやかな坂。$E = -3 epsilon \/ 4$ の原子は、$sqrt(2 \/ 3) x_0$ と $sqrt(2) x_0$ のあいだを動く。])

    #kotae[$U(x_0) = -beta^2 \/ (4 alpha)$ が最小。$U = 0$ は $x = x_0 \/ sqrt(2)$。$x -> 0$ で限りなく大きくなり、$x -> infinity$ で負のまま0に近づく。グラフは図1。]

    #strong[(3)]　$epsilon = beta^2 \/ (4 alpha)$ と $x_0^2 = 2 alpha \/ beta$ から
    $ epsilon x_0^4 = beta^2 / (4 alpha) dot (4 alpha^2) / beta^2 = alpha, quad 2 epsilon x_0^2 = 2 dot beta^2 / (4 alpha) dot (2 alpha) / beta = beta $
    です。これを $U$ に入れると
    $ U(x) = (epsilon x_0^4) / x^4 - (2 epsilon x_0^2) / x^2 = epsilon ((x_0 / x)^4 - 2 (x_0 / x)^2) $
    です。

    ゆっくり運ぶとは、原子の速さがほとんど0のまま動かすことです。そのためには、外から加える力が、各位置で原子どうしの力 $F(x)$ とちょうど打ち消し合い、$-F(x)$ でなければなりません。この力が $x_0$ から十分遠くまでにする仕事は、$-F$ が $U$ の導関数に等しいので
    $ W = integral_(x_0)^infinity (-F) dif x = integral_(x_0)^infinity (dif U) / (dif x) dif x = U(infinity) - U(x_0) = 0 - (-epsilon) = epsilon $
    です（$U(infinity)$ は $x -> infinity$ での $U$ の極限0の意味です）。

    #kotae[$alpha = epsilon x_0^4$、$beta = 2 epsilon x_0^2$ を入れると、問題文の形になる。$x_0$ から十分遠くまでゆっくり運ぶ仕事は $W = 0 - U(x_0) = epsilon$。]

    #strong[(4)]　$U(x) = E$ を (3) の形で書きます。$e = E \/ epsilon$、$u = (x \/ x_0)^2$ とおくと、$(x_0 \/ x)^2 = 1 \/ u$ なので
    $ 1 / u^2 - 2 / u = e $
    です。両辺に $u^2$ をかけて整理すると、$u$（つまり $x^2$）についての2次方程式
    $ e u^2 + 2 u - 1 = 0 $
    になります（もとの記号なら、$U = E$ に $x^4$ をかけた $E x^4 + beta x^2 - alpha = 0$ です）。$e != 0$ なので、解の公式から
    $ u = (-1 plus.minus sqrt(1 + e)) / e $
    です。分子を簡単にするため、プラスの解の分子と分母には $1 + sqrt(1 + e)$ を、マイナスの解の分子と分母には $1 - sqrt(1 + e)$ をかけます。$(1 + sqrt(1 + e))(1 - sqrt(1 + e)) = -e$ なので、どちらも分子が $e$ になり、$e$ で約分できて
    $ u_"内" = 1 / (1 + sqrt(1 + e)), quad u_"外" = 1 / (1 - sqrt(1 + e)) $
    です。

    $-1 < e < 0$ では $0 < sqrt(1 + e) < 1$ なので、どちらも正で、$u_"内" < 1 < u_"外"$ です。$U$ は $x_0$ でいちばん低く、その内側では減り、外側では増えるので、$U <= E$ となるのは2つの解のあいだです。動ける範囲は
    $ x_0 / sqrt(1 + sqrt(1 + e)) <= x <= x_0 / sqrt(1 - sqrt(1 + e)) $
    です。$E = -3 epsilon \/ 4$ では $e = -3 \/ 4$、$sqrt(1 + e) = 1 \/ 2$ なので、$u_"内" = 2 \/ 3$、$u_"外" = 2$ で
    $ sqrt(2 / 3) x_0 <= x <= sqrt(2) x_0 quad (0.82 x_0 "から" 1.41 x_0) $
    です。

    $E >= 0$ のときは、$sqrt(1 + e) >= 1$ なので、$u_"外"$ は負になるか（$e > 0$）、式が作れません（$e = 0$）。折り返し点は内側の $x_0 \/ sqrt(1 + sqrt(1 + e))$ だけです（$E = 0$ では $x_0 \/ sqrt(2)$ で、$U = 0$ の位置です）。

    それより外はどこでも $U < E$ で、速さが0になる位置はありません。そこで、はじめ外向きに動いている原子は、そのままどこまでも遠ざかります。はじめ内向きに動いている原子は、内側の折り返し点で1回だけ向きを変え、そのあとはどこまでも遠ざかります。どちらも、もう戻ってきません。結びつきが切れたのです（$E = 0$ では、遠ざかるほど速さが0に近づきますが、途中で止まることはありません）。

    #kotae[$x_0 \/ sqrt(1 + sqrt(1 + E \/ epsilon)) <= x <= x_0 \/ sqrt(1 - sqrt(1 + E \/ epsilon))$。\
    $E = -3 epsilon \/ 4$ では $sqrt(2 \/ 3) x_0 <= x <= sqrt(2) x_0$。\
    $E >= 0$ では、内側へ動いていても1回だけ折り返し、どこまでも遠ざかる。]

    #strong[(5)]　ごく短い時間だけ押すと、押す力の $F$-$t$ グラフの面積 $J$ を質量で割った分だけ、速度が変わります。原子ははじめ止まっていて、そのあいだの原子どうしの力の影響は無視できるので、押した直後の速度は外向きに $J \/ m$ です。位置はほとんど $x_0$ のままなので、押した直後の力学的エネルギーは
    $ E = 1 / 2 m (J / m)^2 + U(x_0) = J^2 / (2 m) - epsilon $
    です。そのあとは原子どうしの力だけがはたらくので、$E$ は一定です。(4) から、遠くへ逃げるのは $E >= 0$ のときなので
    $ J^2 / (2 m) >= epsilon quad "より" quad J >= sqrt(2 m epsilon) = sqrt(2 m beta^2 / (4 alpha)) = beta sqrt(m / (2 alpha)) $
    です（外向きに押すので、内側の折り返し点にもどることなく、そのまま遠ざかります）。

    #kotae[押した直後の $E = J^2 \/ (2 m) - epsilon$ が0以上になる条件が $J >= sqrt(2 m epsilon) = beta sqrt(m \/ (2 alpha))$ で、このとき原子は逃げる。]

    #strong[(6)]　$J = (1 \/ 2) sqrt(2 m epsilon)$ のとき、押した直後の運動エネルギーは $J^2 \/ (2 m) = epsilon \/ 4$ なので、$E = -epsilon + epsilon \/ 4 = -3 epsilon \/ 4$ です。(4) から、動く範囲は $sqrt(2 \/ 3) x_0 <= x <= sqrt(2) x_0$ です。

    内側へ動く幅は $x_0 - sqrt(2 \/ 3) x_0 approx 0.18 x_0$、外側へ動く幅は $sqrt(2) x_0 - x_0 approx 0.41 x_0$ で、外側のほうが2倍以上大きくなります。

    理由は、図1の谷の形にあります。内側は急な壁です。近づくと、$4 alpha \/ x^5$ の押し返す力が急に強くなるからです。外側はゆるやかな坂です。谷の底から $epsilon \/ 4$ だけ上の水平線は、急な壁とは底の近くで、ゆるやかな坂とは底から遠いところで交わります。

    #kotae[$sqrt(2 \/ 3) x_0 <= x <= sqrt(2) x_0$。内側へ約 $0.18 x_0$、外側へ約 $0.41 x_0$ で、外側へ大きく動く。谷の内側が急な壁、外側がゆるやかな坂だから。]

    #strong[(7)]　ゆっくり引くので、原子は各位置でほとんど止まっています。そのためには、引く力の大きさ $f$ が、その位置での引き寄せる力の大きさ $-F(x)$ に等しくなければなりません。$x > x_0$ で $-F(x)$ を調べます。(3) の形から
    $ G(x) = -F(x) = (dif U) / (dif x) = 4 epsilon ((x_0^2) / x^3 - (x_0^4) / x^5) $
    です。もう1回微分すると
    $ (dif G) / (dif x) = 4 epsilon (- (3 x_0^2) / x^4 + (5 x_0^4) / x^6) = (4 epsilon x_0^2) / x^6 (5 x_0^2 - 3 x^2) $
    です。$G$ は $x_1 = sqrt(5 \/ 3) x_0 approx 1.29 x_0$ までは増え、そのあとは減って0に近づきます。いちばん大きな値は、$(x_0 \/ x_1)^2 = 3 \/ 5$ を使って
    $ G(x_1) = (4 epsilon) / x_0 (x_0 / x_1)^3 (1 - (x_0 / x_1)^2) = (4 epsilon) / x_0 dot (3 / 5)^(3 \/ 2) dot 2 / 5 $
    です。$(3 \/ 5)^(3 \/ 2) = (3 \/ 5) sqrt(3 \/ 5) = (3 \/ 5)(sqrt(15) \/ 5) = 3 sqrt(15) \/ 25$ なので
    $ G(x_1) = (24 sqrt(15)) / 125 epsilon / x_0 approx 0.74 epsilon / x_0 $
    です。

    引く力 $f$ がこの値より小さいうちは、$x_0$ と $x_1$ のあいだに、$f$ と引き寄せる力がつり合う位置があり、原子はそこに止まっていられます。結びつきは切れません。$f$ がこの値をこえると、$x_0$ より外のどこでも、引く力が引き寄せる力より大きくなり、原子は外へ加速して離れていきます。

    #kotae[$(24 sqrt(15) \/ 125) epsilon \/ x_0 approx 0.74 epsilon \/ x_0$ をこえる必要がある。これは、引き寄せる力のいちばん大きな値。]

    #strong[(8)]　(5) の $J$ の最小は
    $ J = sqrt(2 m epsilon) = sqrt(2 times 2.5 times 10^(-26) times 4.5 times 10^(-19)) = sqrt(2.25 times 10^(-44)) = 1.5 times 10^(-22) "N" dot "s" $
    です。押された直後の速さは
    $ J / m = (1.5 times 10^(-22)) / (2.5 times 10^(-26)) = 6.0 times 10^3 "m/s" $
    です。(7) の力の大きさは、$24 times 3.87 \/ 125 approx 0.743$ を使って
    $ 0.743 times (4.5 times 10^(-19)) / (1.0 times 10^(-10)) approx 3.3 times 10^(-9) "N" $
    です。

    #kotae[$J$ の最小は $1.5 times 10^(-22)$~N·s、押された直後の速さは $6.0 times 10^3$~m/s、(7) の力の大きさは約 $3.3 times 10^(-9)$~N。]
  ]
  #verify(
    unit: [$U$ が J なので、$alpha$ は $"J" dot "m"^4$、$beta$ は $"J" dot "m"^2$ です。$x_0 = sqrt(2 alpha \/ beta)$ は m、$epsilon = beta^2 \/ (4 alpha)$ は J、$J = sqrt(2 m epsilon)$ は $sqrt("kg" dot "J") = "kg" dot "m/s" = "N" dot "s"$ で、どれもそろっています。],
    limit: [$E -> -epsilon$ では $u_"内"$、$u_"外"$ がどちらも1に近づき、動ける範囲は $x_0$ の1点に縮みます（谷の底で止まっている）。$E -> 0$（負の側から）では $u_"外"$ が限りなく大きくなり、外の折り返し点が遠ざかって、$E >= 0$ で逃げることにつながります。],
    number: [(8) の速さのとき、運動エネルギーは
      $ 1 / 2 times 2.5 times 10^(-26) times (6.0 times 10^3)^2 = 4.5 times 10^(-19) "J" $
      で、$epsilon$ と一致します。また、切る力 $3.3 times 10^(-9)$~N に、引き離す距離の目安 $x_0$ をかけると $3.3 times 10^(-19)$~J で、$epsilon$ と同じくらいの大きさです。],
  )
  #pitfall[
    - (1) で $1 \/ x^4$ の導関数を $4 \/ x^5$ と、符号を落とす誤り：$x^(-4)$ の導関数は $-4 x^(-5)$ です。符号を落とすと、$F$ がどこでも負（引き寄せる向き）になり、つり合いの位置がなくなってしまうことで気づけます。
    - (4) で、$u = (x \/ x_0)^2$ の解をそのまま $x \/ x_0$ だと思う誤り：$u$ は $x^2$ についての量なので、最後に平方根をとります。$E = -3 epsilon \/ 4$ の外側の端を $2 x_0$ としてしまうと、$U(2 x_0) = epsilon (1 \/ 16 - 1 \/ 2) = -7 epsilon \/ 16$ で、$E$ と合わないことで気づけます。
    - (7) で、切るのに要る力を $epsilon \/ x_0$ とする誤り：$epsilon \/ x_0$ は大きさの目安にはなりますが、$0.74 epsilon \/ x_0$ より大きすぎます。要るのは、引き寄せる力のいちばん大きな値です。答えを出すまでに、引き寄せる力がいちばん大きい位置 $x_1$ を求めたかを見直すと気づけます。
  ]
  #further[
    $E$ が $-epsilon$ に近いとき、原子は $x_0$ のまわりを行ったり来たりします。谷の底の近くの $U$ は、第2巻第4節「テイラー展開」で2次式に近づけて扱えます。(6) のように、エネルギーが大きいほど外側へ長く動くので、温めると原子のあいだの平均の距離がのびます。これが、物が温まるとふくらむ理由の1つです。
  ]
]
