#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：cot y と μy（μ = 0.3、2）。交点 y_n は解いた値
#let fig-cot = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 0.72
  let hp = calc.pi
  let ytop = 3.2
  // 色の帯：(n−1)π < y < (n−1/2)π
  for n in range(3) { rect((n * hp * sx, 0), ((n + 0.5) * hp * sx, ytop * sy), fill: c.blue-l, stroke: none) }
  xy-axes(x0: 0, x1: 9.6, y0: -2.0, y1: ytop, sx: sx, sy: sy, xl: [$y$], yl: [])
  for (k, tx) in ((0.5, [$pi \/ 2$]), (1, [$pi$]), (1.5, [$3 pi \/ 2$]), (2, [$2 pi$]), (2.5, [$5 pi \/ 2$]), (3, [$3 pi$])) {
    line((k * hp * sx, -0.06), (k * hp * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    if k == 2 { content((k * hp * sx - 0.04, -0.13), anchor: "north-east", lab(size: 8pt, fill: c.sub, tx)) } else if calc.rem(2 * k, 2) == 0 { content((k * hp * sx + 0.05, -0.13), anchor: "north-west", lab(size: 8pt, fill: c.sub, tx)) } else { content((k * hp * sx + 0.06, 0.07), anchor: "south-west", lab(size: 8pt, fill: c.sub, tx)) }
  }
  for n in range(1, 4) { line((n * hp * sx, -2.0 * sy), (n * hp * sx, ytop * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted")) }
  for n in range(3) {
    let d0 = calc.atan(1 / ytop).rad()
    let d1 = hp - calc.atan(1 / 2.0).rad()
    fplot(t => calc.cos(t) / calc.sin(t), n * hp + d0, n * hp + d1, sx: sx, sy: sy, n: 80, stroke: 1.3pt + c.blue)
  }
  fplot(t => 0.3 * t, 0, 9.6, sx: sx, sy: sy, n: 2, stroke: 1.2pt + c.orange)
  fplot(t => 2 * t, 0, ytop / 2, sx: sx, sy: sy, n: 2, stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"))
  for q in (1.21995, 3.85460, 6.74233) { circle((q * sx, 0.3 * q * sy), radius: 0.07, fill: c.orange, stroke: none) }
  circle((0.65327 * sx, 2 * 0.65327 * sy), radius: 0.07, fill: c.red, stroke: none)
  content((1.75 * sx, ytop * sy + 0.02), anchor: "south-west", lab(size: 8pt, fill: c.red)[$mu y$（$mu = 2$）])
  content((9.65 * sx, 0.3 * 9.6 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$mu y$（$mu = 0.3$）])
  content((2.4 * sx, -1.2 * sy), anchor: "north-east", lab(size: 8.5pt, fill: c.blue)[$cot y$])
  // 番号は、交点の真下の横軸の上に置く（曲線と直線に重ならないように、細い線でつなぐ）
  for (q, tx) in ((1.21995, [$y_1$]), (3.85460, [$y_2$]), (6.74233, [$y_3$])) {
    line((q * sx, -0.12), (q * sx, 0.3 * q * sy), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dotted"))
    content((q * sx + (if q > 6 { 0.08 } else { 0 }), -0.13), anchor: "north", lab(size: 8.5pt, fill: c.orange, tx))
  }
})

#solution([2], level: "hyojun", title: [弦の先のおもり：重みは、質量そのもの], aim: [端の条件に固有値が入るときに、端の項から計算し直して、何をはさんだ内積で直交するかを見つけること。重みを質量として読むこと。], fuda: "27-2, 11-5", back: [第2節の端の項のまとめ方と、密度が場所で変わる弦の重み、第11巻第5節の境界条件（自由端の軽い輪）])[
  #plan[
    右端の条件は、輪の運動方程式です。輪は $cos omega t$ で動くので、加速度は $-omega^2$ 倍になり、条件の中に $omega^2$ が残ります。(2) では、2つの方程式に相手をかけて引くいつもの計算をして、右端に残る項を (1) の条件で書きかえます。$omega_j^2 - omega_n^2$ でくくれる形になれば、それが新しい直交の式です。(4) では、$y$ が小さいことを使って $y tan y = 1 \/ mu$ を近似します。
  ]
  #solve[
    #strong[(1)]　輪にはたらく上下の力は、弦が引く力の上下の成分だけです（棒はなめらかで、重力は無視します）。右端で弦が右上がり（$partial u \/ partial x > 0$）なら、弦は輪を左下へ引くので、上向きの力は $-T partial u \/ partial x$ です。$x = L$ での輪の運動方程式は、次の式です。
    $ M (partial^2 u) / (partial t^2) = -T (partial u) / (partial x) $
    $u = X cos omega t$ を入れると、左辺は $-omega^2 M X(L) cos omega t$ になります。両辺を $-cos omega t$ で割ると、$omega^2 M X(L) = T X'(L)$ です。

    次に、$X = sin k x$、$X' = k cos k x$ を入れます。$k = omega sqrt(rho \/ T)$ から $omega^2 = T k^2 \/ rho$ なので、次の式になります。
    $ T k cos k L = (T k^2) / rho M sin k L $
    両辺を $T k sin k L$ で割ります（$sin k L = 0$ なら右辺は0なのに、左辺の $cos k L$ は0にならないので、$sin k L != 0$ です）。
    $ cot k L = (k M) / rho = k L dot M / (rho L) $
    $k L = y$、$M \/ (rho L) = mu$ なので、$cot y = mu y$ です。
    #kotae[$T X'(L) = omega^2 M X(L)$ に $X = sin k x$ を入れて、$cot y = mu y$。]

    #strong[(2)]　2つの形は、$T X''_j = -rho omega_j^2 X_j$ と $T X''_n = -rho omega_n^2 X_n$ を満たします。1つめに $X_n$、2つめに $X_j$ をかけて、引きます。
    $ T (X_n X''_j - X_j X''_n) = -rho (omega_j^2 - omega_n^2) X_j X_n $
    左辺のかっこの中は $(X_n X'_j - X_j X'_n)'$ です（微分すると、$X'_n X'_j$ の項が打ち消し合います）。両辺を、0から $L$ まで積分します。
    $ T [X_n X'_j - X_j X'_n]_0^L = -rho (omega_j^2 - omega_n^2) integral_0^L X_j X_n dif x $

    左端では $X_j = X_n = 0$ なので、端の項は0です。右端では、(1) の条件 $T X'_j = omega_j^2 M X_j$、$T X'_n = omega_n^2 M X_n$ を使います。右端の項は0にならず、次の値が残ります。
    $ X_n (L) dot omega_j^2 M X_j (L) - X_j (L) dot omega_n^2 M X_n (L) = (omega_j^2 - omega_n^2) M X_j (L) X_n (L) $
    これを左辺に入れ、右辺の項を左辺に移して $omega_j^2 - omega_n^2$ でくくります。
    $ (omega_j^2 - omega_n^2) [rho integral_0^L X_j X_n dif x + M X_j (L) X_n (L)] = 0 $
    $omega_j != omega_n$ なので、かっこの中が0です。

    この式は、積 $X_j X_n$ に、その場所の質量をかけて足したものです。弦の小さな部分には質量 $rho dif x$ が、右端には、集まった質量 $M$ があります。重みは「その場所にある質量」で、弦のところには $rho$ が一様に、右端の1点には $M$ がまとめてついています。
    #kotae[$rho integral_0^L X_j X_n dif x + M X_j (L) X_n (L) = 0$。重みは、その場所の質量（弦の分と、右端の輪の分）。]

    #strong[(3)]　$y > 0$ では、$mu y$ は正で、増えていく直線です。$cot y$ は、$n = 1, 2, 3$ のそれぞれの区間 $(n - 1) pi < y < n pi$ で、$+infinity$ から $-infinity$ まで減りつづけ、まん中の $(n - 1 \/ 2) pi$ で0になります（図2）。

    区間の前半では、$cot y$ は $+infinity$ から0まで減り、$mu y$ は増えるので、2つはちょうど1回交わります。後半では $cot y <= 0$ なのに $mu y > 0$ なので、交わりません。だから、解は1つの区間に1つずつで、$(n - 1) pi < y_n < (n - 1 \/ 2) pi$ です。

    $mu -> 0$ では、直線が横軸に近づくので、交点は $cot y = 0$ の点、つまり $y_n -> (n - 1 \/ 2) pi$ に近づきます。輪が軽くて、右端の傾きが0になる、自由端の弦の振動です。

    $mu -> infinity$ では、直線が急になるので、交点は区間の左端へ寄り、$y_n -> (n - 1) pi$ です。$n >= 2$ では $sin y_n -> 0$ で、右端がほとんど動きません。重い輪が壁の役をして、両端を固定した弦の振動になります。$n = 1$ だけは $y_1 -> 0$ です。弦がほぼまっすぐなまま、重い輪がゆっくり上下する振動です。
    #kotae[$(n - 1) pi < y_n < (n - 1 \/ 2) pi$。$mu -> 0$ で $(n - 1 \/ 2) pi$（右端が自由端の弦）、\ $mu -> infinity$ で $(n - 1) pi$（1つは輪のゆっくりした上下、残りは両端を固定した弦）。]

    #zu([2], fig-cot, [$cot y$（青）と $mu y$（橙は $mu = 0.3$、赤の破線は $mu = 2$）。$y > 0$ の交点は、色をつけた区間 $(n - 1) pi < y < (n - 1 \/ 2) pi$ に1つずつある。])

    #strong[(4)]　$cot y = mu y$ を $y tan y = 1 \/ mu$ と書き直します。$mu$ が大きいと、右辺が小さいので $y_1$ も小さく、$tan y approx y + y^3 \/ 3$ を使えます。
    $ y^2 (1 + y^2 / 3) approx 1 / mu $
    かっこの中の $y^2 \/ 3$ は小さな補正なので、いちばん粗い近似 $y^2 approx 1 \/ mu$ を入れてかまいません。
    $ y^2 approx (1 \/ mu) / (1 + 1 \/ (3 mu)) = 1 / (mu + 1 \/ 3) $
    角振動数に直します。$omega^2 = T k^2 \/ rho = T y^2 \/ (rho L^2)$ で、$rho L^2 = m L$ です。$m mu = M$ も使うと、次の式になります。
    $ omega_1^2 approx T / (m L (mu + 1 \/ 3)) = T / (L (M + m \/ 3)) $

    3分の1の理由は、弦の形にあります。$y$ が小さいと $sin k x approx k x$ なので、弦は、左端で0、右端で輪と同じだけずれる直線です。輪の速さが $V$ のとき、点 $x$ の速さは $(x \/ L) V$ です。弦の運動エネルギーは、次のとおりです。
    $ integral_0^L 1 / 2 (x / L)^2 V^2 rho dif x = 1 / 2 V^2 dot rho / L^2 dot L^3 / 3 = 1 / 2 dot m / 3 dot V^2 $
    これは、輪に質量 $m \/ 3$ を足したのと同じです。左端に近い部分ほど動きが小さいので、輪の質量に換算すると全質量の一部にしかなりません。一方、まっすぐな弦の傾きは $u \/ L$ なので、輪を戻す力の大きさは $T u \/ L$ です。$omega_1^2$ は、$T \/ L$ をばね定数、$M + m \/ 3$ を質量とした単振動の値になっています。

    $mu = 1$ では $y_1 approx 1 \/ sqrt(4 \/ 3) = sqrt(3) \/ 2 approx 0.866$ です。正しい値 $0.860$ より $0.7%$ 大きいだけで、おもりが弦と同じ重さでも、よく合います。
    #kotae[$omega_1^2 approx T \/ (L (M + m \/ 3))$。まっすぐな弦の運動エネルギーは、輪に $m \/ 3$ を足した分になる。\ $mu = 1$ では $0.866$ で、正しい値 $0.860$ との差は1%以内。]
  ]
  #verify(
    unit: [$T \/ (L M)$ は $"N"\/("m" dot "kg")$ で、$"N" = "kg" dot "m"\/"s"^2$ なので $1\/"s"^2$ です。(2) の2つの項は、どちらも（質量）×（$X$ の2乗）で、そろっています。],
    limit: [(2) で $M = 0$ とすると、右端が自由端の弦の、ふつうの直交の式に戻ります。(4) で $m -> 0$ とすると $omega_1^2 = T \/ (L M)$ で、質量のない弦に引かれるおもりの単振動です。],
    number: [$mu = 1$ では $y_1 = 0.860$、$y_2 = 3.426$ です。(2) の式を $m$ で割って、2つの項を計算します（$s = x \/ L$）。輪の項は $sin y_1 sin y_2 = 0.758 times (-0.280) = -0.212$ です。弦の項 $integral_0^1 sin(y_1 s) sin(y_2 s) dif s$ は $0.212$ で、足すと0になります。],
  )
  #pitfall[
    #slip([右端の条件の符号を逆にして、$T X'(L) = -omega^2 M X(L)$ とする], [弦が輪を引く力 $-T partial u \/ partial x$ の負の符号を落としています。], [$cot y = -mu y$ になり、$mu = 1$ で $y_1 = 2.80$ です。輪がないときの $pi \/ 2 = 1.57$ より大きく、おもりをつけると速く振動することになります。])
    #slip([「違う固有値の形は直交する」から、$integral_0^L X_j X_n dif x = 0$ とする], [ふつうの直交の定理は、どの形も同じ端の条件を満たすときのものです。ここでは条件に $omega$ が入り、形ごとに違います。], [$mu = 1$ の $y_1$、$y_2$ で計算すると、積分は $0.212 L$ で、0になりません。])
    #slip([弦の全質量を足して、$omega_1^2 = T \/ (L (M + m))$ とする], [弦の左の部分は、輪よりずっと小さくしか動きません。], [$mu = 1$ で $y_1 = 1 \/ sqrt(2) approx 0.707$ となり、正しい値 $0.860$ より2割近く小さくなります。])
  ]
  #further[
    ばねの先につけたおもりでも、ばねの質量の3分の1がおもりに加わります。ばねののびも、固定した端からの距離に比例するからです。また (2) の式は、線密度を「一様な $rho$ と、右端に集まった $M$ のデルタ関数」とみて、重みを $rho + M delta(x - L)$ としたものと読めます。
  ]
]
