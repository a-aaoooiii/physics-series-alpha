#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：磁場 B を同じにして、E/(cB) = 0.60、1、5/3 の道すじ。長さは mc/(qB) が単位。w = qBτ/m
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.72
  xy-axes(x0: 0, x1: 7.9, y0: 0, y1: 6.6, sx: s, sy: s, xt: (2, 4, 6), yt: (2, 4, 6), xl: [$x$], yl: [$y$])
  // E = 0.60cB：1周期
  curve(w => (0.9375 * (w - calc.sin(0.8 * w) / 0.8) * s, 0.9375 * (1 - calc.cos(0.8 * w)) * s), 0, 2 * calc.pi / 0.8, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  // E = cB：y³ = (9/2)x²
  curve(w => (w * w * w / 6 * s, w * w / 2 * s), 0, 3.55, stroke: (paint: c.green, thickness: 1.4pt, dash: "dashed"))
  // E = (5/3)cB
  curve(w => (0.9375 * (0.75 * calc.sinh(4 * w / 3) - w) * s, 0.9375 * (calc.cosh(4 * w / 3) - 1) * s), 0, 2.08, stroke: (paint: c.orange, thickness: 1.4pt))
  // 進む向きの傾き 4/3
  line((1.9 * s, 5.2 * s), (2.8 * s, 6.4 * s), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  content((1.85 * s, 5.75 * s), anchor: "east", lab(size: 8pt, fill: c.sub)[傾き $4 \/ 3$])
  content((3.72 * s, 6.72 * s), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$E = (5 \/ 3) c B$])
  content((6.3 * s, 5.35 * s), anchor: "north-west", lab(size: 8.5pt, fill: c.green)[$E = c B$])
  content((3.68 * s, 1.35 * s), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$E = 0.60 c B$])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
})

#solution([1], level: "hatten", title: [1つの行列が、3種類の運動を生む], aim: [運動の種類が行列の固有値で決まり、固有値が2つの不変量で決まることを使って、3つの場合を1つの計算でまとめて解くこと。], fuda: "31-3, 31-5, 31-7, 9-6", back: [第3節の電磁場テンソルと4元力、第5節の不変量と場の変換、第7節の相対論的な運動方程式、第9巻第6節の行列の指数関数])[
  #plan[
    (1) は、慣性系を変えると $M$ が $Lambda M Lambda^(-1)$ の形に変わることを示します。固有値がどの系でも同じなら、いちばん計算しやすい系を選んで求めれば十分です。

    (2) は、行列の指数関数で解きます。$M$ を3回かけると $M$ の定数倍に戻るので、級数は3つの項にまとまります。その定数の符号が、振動・多項式・指数関数のどれになるかを決めます。(3) は、(2) の式から周期と最大値を読みます。
  ]
  #solve[
    #strong[(1)]　#strong[固有値は、どの系でも同じ]　行列で書くと $M = F eta$ です。慣性系を変えると、上つきの添字ごとに $Lambda$ がかかるので、$F' = Lambda F Lambda^upright(T)$ です（$Lambda^upright(T)$ は転置）。$eta$ はどの系でも同じ値なので、次のとおりです。
    $ M' = F' eta = Lambda F Lambda^upright(T) eta $

    2つの4元ベクトルの内積は、変換しても変わりません。このことを行列で書くと $Lambda^upright(T) eta Lambda = eta$ です。両辺の右から $Lambda^(-1)$ をかけると $Lambda^upright(T) eta = eta Lambda^(-1)$ なので
    $ M' = Lambda F eta Lambda^(-1) = Lambda M Lambda^(-1) $
    です。固有値を決める行列式を計算すると、$det (A B) = det A det B$ から
    $ det (M' - lambda I) = det (Lambda (M - lambda I) Lambda^(-1)) = det (M - lambda I) $
    で、固有値の方程式が同じになります。だから、固有値も同じです。

    #strong[$bold(E) dot bold(B) != 0$ のとき]　電場と磁場が平行に見える系を選び、その向きに $x$ 軸をとります。そこでの大きさを $bold(E) = (E_0, 0, 0)$、$bold(B) = (B_0, 0, 0)$ とします。$M$ は、$F^(mu nu)$ の表の0列目だけ、符号を変えたものなので
    $ M = mat(0, E_0 \/ c, 0, 0; E_0 \/ c, 0, 0, 0; 0, 0, 0, B_0; 0, 0, -B_0, 0) $
    です。左上と右下の2行2列に分かれ、左上からは $lambda^2 = E_0^2 \/ c^2$、右下からは $lambda^2 = -B_0^2$ が出ます。2つを1つの方程式にまとめると
    $ (lambda^2 - E_0^2 / c^2) (lambda^2 + B_0^2) = lambda^4 + (B_0^2 - E_0^2 / c^2) lambda^2 - (E_0 B_0)^2 / c^2 = 0 $
    です。この系で $B_0^2 - E_0^2 \/ c^2$ と $E_0 B_0$ は、ちょうど2つの不変量です。どの系でも同じ値なので、もとの系の値に書きかえられます。
    $ lambda^4 + (B^2 - E^2 / c^2) lambda^2 - (bold(E) dot bold(B))^2 / c^2 = 0 $

    #strong[$bold(E) dot bold(B) = 0$ のとき]　平行にはできないので、直接確かめます。$bold(E)$ の向きに $y$ 軸、$bold(B)$ の向きに $z$ 軸をとり、$epsilon = E \/ c$ と書くと
    $ M = mat(0, 0, epsilon, 0; 0, 0, B, 0; epsilon, -B, 0, 0; 0, 0, 0, 0) $
    です。4行目と4列目は0だけなので、$det (M - lambda I)$ は、$-lambda$ と、左上の3行3列の行列式の積です。1行目で展開すると
    $ det (M - lambda I) = -lambda (-lambda (lambda^2 + B^2) + epsilon^2 lambda) = lambda^2 (lambda^2 + B^2 - E^2 / c^2) $
    で、上の方程式で $bold(E) dot bold(B) = 0$ としたものと同じです。

    #kotae[$M' = Lambda M Lambda^(-1)$ なので、固有値はどの慣性系でも同じ。\
    $lambda^4 + (B^2 - E^2 \/ c^2) lambda^2 - (bold(E) dot bold(B))^2 \/ c^2 = 0$。]

    #strong[(2)]　#strong[級数を3つの項にまとめる]　$epsilon = E \/ c$ とします。$bold(E) = (0, E, 0)$、$bold(B) = (0, 0, B)$ の $M$ は、いま使った行列です。2回、3回とかけると
    $ M^2 = mat(epsilon^2, -epsilon B, 0, 0; epsilon B, -B^2, 0, 0; 0, 0, epsilon^2 - B^2, 0; 0, 0, 0, 0), quad M^3 = (epsilon^2 - B^2) M $
    です。3回目で、もとの $M$ の定数倍に戻ります。

    $U^mu$ の解は、行列の指数関数を使って $U(tau) = upright(e)^(q M tau \/ m) U(0)$ です。$k = q \/ m$、$N = epsilon^2 - B^2$ と書くと、$M^3 = N M$、$M^4 = N M^2$、$M^5 = N^2 M$、…なので、級数は $I$、$M$、$M^2$ の3つの項にまとまります。
    $ upright(e)^(k tau M) &= I + S M + C M^2 \
      S &= k tau + (N (k tau)^3) / 3! + (N^2 (k tau)^5) / 5! + dots.c \
      C &= (k tau)^2 / 2! + (N (k tau)^4) / 4! + (N^2 (k tau)^6) / 6! + dots.c $

    はじめ止まっているので $U(0) = (c, 0, 0, 0)$ です。これに $M$ をかけると $c (0, 0, epsilon, 0)$、$M^2$ をかけると $c (epsilon^2, epsilon B, 0, 0)$ です。したがって
    $ U^0 = c (1 + epsilon^2 C), quad U^1 = c epsilon B C, quad U^2 = c epsilon S, quad U^3 = 0 $
    です。$dif t \/ upright(d) tau = U^0 \/ c$、$dif x \/ upright(d) tau = U^1$、$dif y \/ upright(d) tau = U^2$ なので、あとは $tau$ で積分します。

    以下、$D = sqrt(abs(B^2 - E^2 \/ c^2))$、$Omega = q D \/ m$ と書きます。

    #strong[$E < c B$（$N = -D^2$）]　級数は三角関数になり、$S = sin (Omega tau) \/ D$、$C = (1 - cos (Omega tau)) \/ D^2$ です。0から $tau$ まで積分すると、$c epsilon = E$ から
    $ t &= tau + E^2 / (c^2 D^2) (tau - (sin Omega tau) / Omega), quad x = (E B) / D^2 (tau - (sin Omega tau) / Omega) \
      y &= (m E) / (q D^2) (1 - cos Omega tau) $
    です。$y$ は0に戻ることをくり返し、$x$ は進み続けます。

    #strong[$E = c B$（$N = 0$）]　級数は初めの項だけが残り、$S = k tau$、$C = (k tau)^2 \/ 2$ です。$w = q B tau \/ m$ とおくと、$epsilon = B$ から $U^0 = c (1 + w^2 \/ 2)$、$U^1 = c w^2 \/ 2$、$U^2 = c w$ なので
    $ c t = (m c) / (q B) (w + w^3 / 6), quad x = (m c) / (q B) w^3 / 6, quad y = (m c) / (q B) w^2 / 2 $
    です。$w$ を消すと $y^3 = (9 \/ 2) (m c \/ (q B)) x^2$ です。

    #strong[$E > c B$（$N = D^2$）]　級数は双曲線関数になり、$S = sinh (Omega tau) \/ D$、$C = (cosh (Omega tau) - 1) \/ D^2$ です。
    $ t &= tau + E^2 / (c^2 D^2) ((sinh Omega tau) / Omega - tau), quad x = (E B) / D^2 ((sinh Omega tau) / Omega - tau) \
      y &= (m E) / (q D^2) (cosh Omega tau - 1) $

    十分に時間がたつと、$sinh Omega tau$ も $cosh Omega tau$ も $upright(e)^(Omega tau) \/ 2$ に近づき、ほかの項は比べて小さくなります。進む向きは
    $ (dif y) / (dif x) = U^2 / U^1 = S / (B C) -> D / B = sqrt(E^2 \/ c^2 - B^2) / B $
    で、一定の向きに近づきます。エネルギーは $m c U^0$ です。時刻とともに
    $ U^0 approx E^2 / (c D^2) upright(e)^(Omega tau) / 2, quad t approx E^2 / (c^2 D^2 Omega) upright(e)^(Omega tau) / 2 $
    に近づくので、$U^0 approx c Omega t$ です。エネルギーは時刻に比例して増え続けます。
    $ m c U^0 approx m c^2 Omega t = q c sqrt(E^2 - c^2 B^2) t $

    #zu([1], fig1, [原点から静かに放した粒子の道すじ。磁場 $B$ を同じにして、電場だけを変えた。長さの単位は $m c \/ (q B)$。$E = 0.60 c B$（実線、青）は1周期分で、このあと同じ形をくり返す。$E = c B$（破線、緑）と $E = (5 \/ 3) c B$（実線、橙）は、戻ってこない。])

    #strong[3つの場合の意味]　$E < c B$ では、電場が消えて磁場だけになる慣性系（速さ $E \/ B$）があり、そこでは円運動です。$E > c B$ では、磁場が消えて電場だけになる系（速さ $c^2 B \/ E$）があり、そこでは一定の電場で加速され続けます。$E = c B$ では、どちらの系もありません。

    #kotae[
      $D = sqrt(abs(B^2 - E^2 \/ c^2))$、$Omega = q D \/ m$、$w = q B tau \/ m$ として
      - $E < c B$：$t = tau + E^2 (tau - sin (Omega tau) \/ Omega) \/ (c^2 D^2)$、\ $x = E B (tau - sin (Omega tau) \/ Omega) \/ D^2$、$y = m E (1 - cos Omega tau) \/ (q D^2)$
      - $E = c B$：$(c t, x, y) = (m c \/ (q B)) (w + w^3 \/ 6, thin w^3 \/ 6, thin w^2 \/ 2)$
      - $E > c B$：$E < c B$ の式で、$tau - sin (Omega tau) \/ Omega$ を $sinh (Omega tau) \/ Omega - tau$ に、$1 - cos Omega tau$ を $cosh Omega tau - 1$ に替えたもの。進む向きは、傾き $D \/ B$ の一定の向きに近づき、エネルギーは $q c sqrt(E^2 - c^2 B^2) t$ に近づく。
    ]

    #strong[(3)]　$gamma_0 = 1 \/ sqrt(1 - E^2 \/ (c B)^2)$ とおくと、$E = 0.60 c B$ では $gamma_0 = 1.25$ で、$D = B \/ gamma_0$ です。

    #strong[周期]　同じ動きに戻るのは $Omega tau = 2 pi$ のときで、固有時では $tau = 2 pi gamma_0 m \/ (q B)$ です。このとき $sin Omega tau = 0$ なので
    $ t = tau (1 + E^2 / (c^2 D^2)) = tau (D^2 + E^2 \/ c^2) / D^2 = tau B^2 / D^2 = gamma_0^2 tau $
    です。実験室の時計では、周期は $T = gamma_0^3 times 2 pi m \/ (q B)$ で、$1.25^3 = 1.95$ 倍です。

    #strong[平均の速さ]　1周期で進む距離は $x = E B tau \/ D^2 = gamma_0^2 (E \/ B) tau$ です。$T = gamma_0^2 tau$ で割ると、平均の速さは $E \/ B = 0.60 c$ です。

    #strong[$y$ の最大]　$cos Omega tau = -1$ のときで、次のとおりです。
    $ y_"max" = (2 m E) / (q D^2) = 2 gamma_0^2 (m E) / (q B^2) = 2 times 1.5625 times 0.60 (m c) / (q B) approx 1.9 (m c) / (q B) $

    #strong[いちばん大きい速さ]　磁場の力は仕事をしないので、エネルギーは、電場のした仕事 $q E y$ だけ増えます。だから、いちばん速いのは $y$ が最大のときです。そこでは $C = 2 \/ D^2$、$S = 0$ なので、速度は $x$ の向きで
    $ v = c U^1 / U^0 = c (2 E B \/ (c D^2)) / (1 + 2 E^2 \/ (c^2 D^2)) = c (2 E B \/ c) / (B^2 + E^2 \/ c^2) = (2 times 0.60) / (1 + 0.36) c = 15 / 17 c approx 0.88 c $
    です。2つ目の等号のあと、分母と分子に $D^2 = B^2 - E^2 \/ c^2$ をかけました。

    #strong[遅いときの式と比べる]　$E$ が $c B$ よりずっと小さければ、$gamma_0 approx 1$、$D approx B$ です。

    #align(center, table(columns: 5, align: center + horizon, inset: (x: 7pt, y: 4.5pt), stroke: 0.5pt + c.line,
      [], [周期], [平均の速さ], [$y$ の最大], [最大の速さ],
      [遅いときの式], [$2 pi m \/ (q B)$], [$E \/ B$], [$2 m E \/ (q B^2)$], [$2 E \/ B$],
      [その式に $E = 0.60 c B$], [1 倍], [$0.60 c$], [1.2 倍], [$1.2 c$],
      [正しい値], [1.95 倍], [$0.60 c$], [1.9 倍], [$0.88 c$],
    ))
    平均の速さだけは同じ式です。遅いときの式では、最大の速さが光の速さをこえてしまうので、この式が使えないことがはっきりわかります。

    #kotae[周期は $2 pi m \/ (q B)$ の 1.95 倍、平均の速さ $0.60 c$、$y$ の最大は $m c \/ (q B)$ の 1.9 倍、最大の速さ $(15 \/ 17) c = 0.88 c$。遅いときの式は、最大の速さを $1.2 c$ としてしまう。]
  ]
  #verify(
    unit: [$q B \/ m$ は 1/s なので、$w$ と $Omega tau$ には単位がなく、$m c \/ (q B)$ は m です。$q c sqrt(E^2 - c^2 B^2)$ は、力に速さをかけたもので、J/s です。],
    limit: [磁場がないとき（$B -> 0$）は、$D -> E \/ c$、$x = 0$ です。$c t$ は $sinh Omega tau$ に、$y$ は $cosh Omega tau - 1$ に比例し、比例の定数はどちらも $m c^2 \/ (q E)$ です。これは、一定の力で押され続ける粒子の双曲線運動です。また、$D -> 0$ では $tau - sin (Omega tau) \/ Omega approx Omega^2 tau^3 \/ 6$ なので、$E < c B$ の式が $E = c B$ の式につながります。],
    number: [(3) で $y$ が最大のとき、$U^0 \/ c = 1.36 \/ 0.64 = 2.125$、$U^1 \/ c = 1.2 \/ 0.64 = 1.875$ です。$2.125^2 - 1.875^2 = 4.516 - 3.516 = 1$ で、4元速度の条件 $U_mu U^mu = -c^2$ を満たします。],
  )
  #pitfall[
    #slip([$E > c B$ でも、平均の速さを $E \/ B$ とする], [$E \/ B$ は、同じ動きがくり返す $E < c B$ のときだけの答えです。], [$E = (5 \/ 3) c B$ なら $1.67 c$ となり、光の速さをこえます。])
    #slip([くり返しの周期を、固有時のまま $2 pi gamma_0 m \/ (q B)$ と答える], [これは、粒子がもつ時計で測った時間です。実験室の時計では、$gamma_0^2$ 倍になります。], [1.25 倍になります。1周期で進む距離をこれで割ると $0.94 c$ で、まだ気づけませんが、$E = 0.80 c B$ で同じ計算をすると $2.2 c$ になり、おかしいとわかります。])
    #slip([$M$ を作るとき、0列目の符号を変えない（$F^(mu nu)$ の表をそのまま使う）], [$U$ の上つきの成分にかけるには、$eta$ で添字を1つ下げる必要があります。], [電場だけのとき、固有値が $lambda^2 = -E^2 \/ c^2$ となり、止まっていた粒子が振動してしまいます。$U^0 = c cos Omega tau$ は $c$ より小さくなり、気づけます。])
  ]
  #further[
    1周期で平均した速さ $E \/ B$ は、粒子の質量にも電荷にもよりません。電場と磁場の中の粒子が、そろって横へ流れていくこの動きは、第60巻第4節「荷電粒子のドリフト」で、場がゆっくり変わる場合へ広げます。
  ]
]
