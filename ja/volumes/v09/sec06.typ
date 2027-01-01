#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：熱をやりとりする2つの物体の温度。T1(0) = 80、T2(0) = 20 から、平均の50に近づく。差は e^(−2κt) で小さくなる
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.7
  let sy = 0.034
  xy-axes(x0: 0, x1: 2.6, y0: 0, y1: 90, sx: sx, sy: sy, xt: (1, 2), yt: (20, 50, 80), xl: [$kappa t$], yl: [温度（℃）])
  line((0, 50 * sy), (2.6 * sx, 50 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  fplot(u => 50 + 30 * calc.exp(-2 * u), 0, 2.6, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.2pt))
  fplot(u => 50 - 30 * calc.exp(-2 * u), 0, 2.6, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt))
  content((0.35 * sx, (50 + 30 * calc.exp(-0.7)) * sy + 0.08), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$T_1$])
  content((0.35 * sx, (50 - 30 * calc.exp(-0.7)) * sy - 0.08), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[$T_2$])
  content((2.6 * sx, 50 * sy + 0.3), anchor: "south-east", lab(size: 8pt, fill: c.sub)[平均 $(T_1 + T_2) \/ 2 = 50$])
})

#opener(no: 6, title: [連立微分方程式と行列], subtitle: [からみ合った変化も、固有ベクトルの向きでは指数関数になる])

#goals(time: [80〜100分],
  [いくつもの量がたがいに影響しながら変わるようすを、#strong[連立線形微分方程式] $bold(x)' = A bold(x)$ で表せる],
  [対角化で、ばらばらの1階の方程式に分け、初期条件に合う解を求められる],
  [#strong[行列の指数関数] $upright(e)^(A t)$ を級数で定め、解が $upright(e)^(A t) bold(x)(0)$ と書けることと、複素数の固有値が振動を表すことを説明できる],
)

#prereq[第2節（対角化、行列の何乗）、第2巻第5節（テイラー級数）、第2巻第7節（オイラーの公式）、第3巻第2節（冷めていく温度）、第3巻第5節（単振動）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3巻第2節では、コーヒーが冷めるようすを、温度の変わる速さが室温との差に比例するという、1つの量の微分方程式で表しました。

では、熱いお湯と冷たい水を、熱を通す壁ごしに接して置いたらどうでしょう。お湯の温度の変わり方は水の温度で決まり、水の温度の変わり方はお湯の温度で決まります。

2つの量が、たがいに影響しながら変わるので、1つずつは解けません。

このように、いくつもの量が、たがいの値に比例する速さで変わる場面は、物理のあちこちにあります。

この節では、それを行列を使った微分方程式 $bold(x)' = A bold(x)$ で表し、対角化で、ばらばらの1階の方程式に分けて解きます。

行列の何乗もすぐに計算できること（第2節）を使って、指数関数を行列に広げます。この節の $'$ は、時刻 $t$ での微分です。

#recall(src: [第2節、第2巻第5・7節、第3巻第2・5節])[
  - 対角化（第2節）：1次独立な固有ベクトルを列に並べた $P$ で、$P^(-1) A P = D$（対角に固有値が並ぶ）です。$A = P D P^(-1)$ なので、$A^k = P D^k P^(-1)$ で、$D^k$ は対角の数を $k$ 乗するだけです。
  - テイラー級数（第2巻第5節）：どんな $x$ でも $upright(e)^x = 1 + x + x^2 \/ 2! + x^3 \/ 3! + dots.c$ です。$cos x = 1 - x^2 \/ 2! + x^4 \/ 4! - dots.c$、$sin x = x - x^3 \/ 3! + x^5 \/ 5! - dots.c$ です。
  - オイラーの公式（第2巻第7節）：$upright(e)^(ii theta) = cos theta + ii sin theta$ で、$upright(e)^(ii theta) + upright(e)^(-ii theta) = 2 cos theta$、$upright(e)^(ii theta) - upright(e)^(-ii theta) = 2 ii sin theta$ です。$lambda$ が複素数でも、$(upright(e)^(lambda t))' = lambda upright(e)^(lambda t)$ です。
  - 冷めていく温度（第3巻第2節）：$T' = -k (T - T_s)$ の解は $T = T_s + (T(0) - T_s) upright(e)^(-k t)$ です。一般に、$y' = lambda y$ の解は $y(t) = y(0) upright(e)^(lambda t)$ です。
  - 単振動（第3巻第5節）：$x'' = -omega^2 x$ の解は $x = x_0 cos omega t + (v_0 \/ omega) sin omega t$（$x_0$、$v_0$ は $t = 0$ の位置と速度）です。
]

#part[連立線形微分方程式]

#step(1, [たがいに影響しながら変わる2つの温度])[
  同じ熱容量の2つの物体（たとえば、同じ量の水を入れた2つの容器）を、熱を通す壁ごしに接して置き、まわりとは熱が出入りしないようにします。

  温度を $T_1$、$T_2$ とします。熱の流れる速さが温度差に比例するとすれば、それを熱容量で割った温度の変わる速さも温度差に比例して
  $ T'_1 = -kappa (T_1 - T_2), quad T'_2 = -kappa (T_2 - T_1) $
  と変わります（$kappa$ は正の定数です）。$T_1 > T_2$ なら、$T_1$ は下がり、$T_2$ は上がります。$bold(x) = (T_1, T_2)$ とまとめると
  $ bold(x)' = A bold(x), quad A = kappa mat(-1, 1; 1, -1) $
  です。$T_1$ の変わり方が $T_2$ にもよるので、1つずつは解けません。
]

#definition(title: [定義　連立線形微分方程式])[
  $n$ 個の関数 $x_1(t)$、…、$x_n (t)$ の導関数が、それらの1次式で書ける方程式
  $ bold(x)' = A bold(x) $
  を、#strong[連立線形微分方程式]（system of linear differential equations）と呼びます。

  この節では、$A$ は時刻によらない $n$ 行 $n$ 列の行列とします。
]

#step(2, [固有ベクトルの向きに分けると、ばらばらになる])[
  $A$ が $P^(-1) A P = D$ と対角化できるとします。新しい変数 $bold(y)$ を $bold(x) = P bold(y)$ で決めます。$P$ は時刻によらないので $bold(x)' = P bold(y)'$ で、方程式は $P bold(y)' = A P bold(y)$ です。左から $P^(-1)$ をかけると
  $ bold(y)' = P^(-1) A P bold(y) = D bold(y), quad "つまり" quad y'_i = lambda_i y_i quad (i = 1, dots, n) $
  です。$y_i$ ごとにばらばらの1階の方程式になったので、それぞれ $y_i (t) = y_i (0) upright(e)^(lambda_i t)$ です。もとの変数に戻すと、$P$ の列が固有ベクトル $bold(v)_i$ なので
  $ bold(x)(t) = P bold(y)(t) = y_1(0) upright(e)^(lambda_1 t) bold(v)_1 + y_2(0) upright(e)^(lambda_2 t) bold(v)_2 + dots.c + y_n (0) upright(e)^(lambda_n t) bold(v)_n $
  です。#strong[固有ベクトルの向きの成分は、それぞれ $upright(e)^(lambda_i t)$ 倍になるだけです]。係数 $y_i (0)$ は、$t = 0$ の値 $bold(x)(0) = P bold(y)(0)$ から、$bold(y)(0) = P^(-1) bold(x)(0)$ で決まります。
]

#block(breakable:false)[
  #strong[第3巻のコーヒーとの違い]　室温が一定の場合と、熱容量が等しい2つの物体が熱を交換する場合を比べます。
  #v(5pt)
  #grid(columns:(1fr,1fr),column-gutter:18pt,
    block(inset:(top:8pt),stroke:(top:1pt+c.blue))[
      #text(fill:c.blue,weight:"bold")[室温が一定のとき]
      $ D=T-T_s, quad T'_s=0 $
      $ D'=-kappa D $
      飲み物の温度だけが変わる。
    ],
    block(inset:(top:8pt),stroke:(top:1pt+c.green))[
      #text(fill:c.green,weight:"bold")[同じ熱容量の2つの物体]
      $ D=T_1-T_2 $
      $ D'=-kappa D-kappa D=-2 kappa D $
      一方が冷め、もう一方が温まる。
    ])
  #v(7pt)
  ここでは一方の温度が変わる割合を表す係数を、同じ $kappa$ として比べました。外と熱の出入りがない場合、2つの物体の内部エネルギーの和は一定です。
]

#example("read-7",title: [2つの温度は、平均に近づく])[
  ステップ1の $A$ の固有方程式は $(-kappa - lambda)^2 - kappa^2 = 0$ で、$-kappa - lambda = plus.minus kappa$ から、固有値は $0$ と $-2 kappa$ です。固有ベクトルは、$lambda = 0$ では $A$ の1行目 $kappa (-1, 1)$ から $(1, 1)$、$lambda = -2 kappa$ では $A + 2 kappa I$ の1行目 $kappa (1, 1)$ から $(1, -1)$ です。

  したがって、$c_i = y_i (0)$ と書くと
  $ bold(x)(t) = c_1 mat(1; 1) + c_2 upright(e)^(-2 kappa t) mat(1; -1) $
  です。$t = 0$ で $(T_1(0), T_2(0))$ になるには、$c_1 + c_2 = T_1(0)$、$c_1 - c_2 = T_2(0)$ から
  $ c_1 = (T_1(0) + T_2(0)) / 2, quad c_2 = (T_1(0) - T_2(0)) / 2 $
  です。$T_1(0) = 80$、$T_2(0) = 20$（℃）なら
  $ T_1(t) = 50 + 30 upright(e)^(-2 kappa t), quad T_2(t) = 50 - 30 upright(e)^(-2 kappa t) $
  で、2つの温度は、平均の50℃に近づきます（図6.1）。固有値0の向き $(1, 1)$ の成分（平均の温度）は変わりません。

  熱が外に逃げないので、2つの物体の内部エネルギーの和が保たれるからです。固有値 $-2 kappa$ の向き $(1, -1)$ の成分（温度差）は、$upright(e)^(-2 kappa t)$ で小さくなります。

  2つが同時に近づき合うので、片方の温度が変わらないとき（第3巻第2節の室温のように）の $upright(e)^(-kappa t)$ の2倍の速さです。
]

#readeq[
  - #strong[意味]：平均（固有値0の向き）は変わらず、温度差（固有値 $-2 kappa$ の向き）だけが減ります。
  - #strong[符号]：$kappa > 0$ なので差は縮みます。熱は、熱いほうから冷たいほうへ流れます。
  - #strong[単位]：$kappa$（$A$ の成分）は 1/s で、指数関数の肩の $kappa t$ や $A t$ は単位のない数です。
  - #strong[確かめ]：$t = 0$ で 80℃ と 20℃、$t -> infinity$ でどちらも 50℃ です。
]

#zu("6.1", fig61, [熱をやりとりする2つの物体の温度。$T_1$（赤）は80℃から、$T_2$（青）は20℃から、平均の50℃（破線）に近づく。平均は変わらず、温度差だけが $upright(e)^(-2 kappa t)$ で小さくなる。])

#part[行列の指数関数]

#step(3, [指数関数を、行列に広げる])[
  1つの量なら、$y' = lambda y$ の解は $y(t) = upright(e)^(lambda t) y(0)$ でした。同じように、$bold(x)' = A bold(x)$ の解を「$upright(e)^(A t) bold(x)(0)$」と書けないでしょうか。$upright(e)^x$ のテイラー級数の $x$ に、行列 $A t$ を入れてみます。
  $ upright(e)^(A t) = I + A t + 1 / 2! (A t)^2 + 1 / 3! (A t)^3 + dots.c $
  行列の和と積だけでできているので、意味があります。この級数がどんな正方行列でも収束することと、項ごとに微分してよいことは、ここでは証明せずに認めます。

  $t$ で項ごとに微分します。$k >= 1$ の項の微分は（$k = 0$ の項 $I$ は定数なので0）
  $ (1 / k! A^k t^k)' = k / k! A^k t^(k - 1) = 1 / (k - 1)! A^k t^(k - 1) $
  なので
  $ (upright(e)^(A t))' = A + A^2 t + 1 / 2! A^3 t^2 + dots.c = A (I + A t + 1 / 2! (A t)^2 + dots.c) = A upright(e)^(A t) $
  です。$t = 0$ では $upright(e)^(A dot 0) = I$ です。したがって、$bold(x)(t) = upright(e)^(A t) bold(x)(0)$ は、$bold(x)' = A bold(x)$ を満たし、$t = 0$ で $bold(x)(0)$ になる解です。1つの量のときとまったく同じ形です。
]

#definition(title: [定義　行列の指数関数])[
  $n$ 行 $n$ 列の行列 $M$ に対して
  $ upright(e)^M = I + M + 1 / 2! M^2 + 1 / 3! M^3 + dots.c = sum_(k = 0)^infinity 1 / k! M^k $
  を、#strong[行列の指数関数]（matrix exponential）と呼びます（$M^0 = I$）。

  $bold(x)' = A bold(x)$ の解は、$bold(x)(t) = upright(e)^(A t) bold(x)(0)$ です。
]

#step(4, [対角化できれば、指数関数もすぐに計算できる])[
  $A = P D P^(-1)$ なら、$(A t)^k = P (D t)^k P^(-1)$ なので、級数の各項に同じ $P$、$P^(-1)$ がつき
  $ upright(e)^(A t) = P (I + D t + 1 / 2! (D t)^2 + dots.c) P^(-1) = P upright(e)^(D t) P^(-1) $
  です。$D t$ は対角行列なので、$(D t)^k$ は対角の数 $lambda_i t$ を $k$ 乗するだけで、$upright(e)^(D t)$ は、対角に $upright(e)^(lambda_1 t)$、…、$upright(e)^(lambda_n t)$ が並ぶ対角行列です。

  #study-ref("read-7")[解説例「2つの温度は、平均に近づく」]では、$P$ の列が $(1, 1)$、$(1, -1)$ で、$P^(-1) = P \/ 2$ なので
  $ upright(e)^(A t) = mat(1, 1; 1, -1) mat(1, 0; 0, upright(e)^(-2 kappa t)) 1 / 2 mat(1, 1; 1, -1) = 1 / 2 mat(1 + upright(e)^(-2 kappa t), 1 - upright(e)^(-2 kappa t); 1 - upright(e)^(-2 kappa t), 1 + upright(e)^(-2 kappa t)) $
  です。これを $(80, 20)$ にかけると、1行目は
  $ (80 + 20) / 2 + (80 - 20) / 2 upright(e)^(-2 kappa t) = 50 + 30 upright(e)^(-2 kappa t) $
  で、#study-ref("read-7")[解説例「2つの温度は、平均に近づく」]の $T_1$ に一致します。
]

#part[複素数の固有値と振動]

#step(5, [単振動を、1階の連立方程式で書く])[
  ばねにつけたおもりの運動 $x'' = -omega^2 x$ は2階の方程式ですが、速度 $v = x'$ を新しい変数にすると、$x' = v$、$v' = -omega^2 x$ の1階の連立方程式になります。
  $ mat(x; v)' = mat(0, 1; -omega^2, 0) mat(x; v) $
  この行列の固有方程式は $lambda^2 + omega^2 = 0$ で、固有値は $plus.minus ii omega$ と、実数でない複素数です。$lambda = ii omega$ では、固有ベクトルを $(u_1, u_2)$ とすると、1行目 $-ii omega u_1 + u_2 = 0$ から $(1, ii omega)$、$lambda = -ii omega$ では $(1, -ii omega)$ です。ステップ2と同じように
  $ mat(x; v) = c_1 upright(e)^(ii omega t) mat(1; ii omega) + c_2 upright(e)^(-ii omega t) mat(1; -ii omega) $
  です。$t = 0$ で $x = x_0$、$v = 0$ とすると
  $ c_1 + c_2 = x_0, quad ii omega (c_1 - c_2) = 0 $
  なので、$c_1 = c_2 = x_0 \/ 2$ です。オイラーの公式から
  $ x = x_0 / 2 (upright(e)^(ii omega t) + upright(e)^(-ii omega t)) = x_0 cos omega t, quad v = (ii omega x_0) / 2 (upright(e)^(ii omega t) - upright(e)^(-ii omega t)) = -omega x_0 sin omega t $
  と、単振動になります。途中は複素数でも、答えは実数です。

  一般に、固有値 $lambda = alpha + ii beta$ の向きの成分は $upright(e)^(lambda t) = upright(e)^(alpha t) (cos beta t + ii sin beta t)$ 倍になります。#strong[固有値の実部 $alpha$ が、成分が増えるか（$alpha > 0$）減るか（$alpha < 0$）を決め、虚部 $beta$ が、振動の角振動数を決めます]。

  #study-ref("read-7")[解説例「2つの温度は、平均に近づく」]の温度は、固有値が実数で振動せず、ステップ5の単振動は、実部が0で、増えも減りもせずに振動し続けます。
]

#misread[
  「$upright(e)^(A t)$ の成分は、$A$ の成分の指数関数 $upright(e)^(a_(i j) t)$ を並べたもの」は誤りです。#study-ref("read-7")[解説例「2つの温度は、平均に近づく」]の $A$ の1行2列は $kappa$ ですが、$upright(e)^(A t)$ の1行2列は $(1 - upright(e)^(-2 kappa t)) \/ 2$ で、$upright(e)^(kappa t)$ ではありません。

  $upright(e)^(A t)$ は、行列の積を何回もくり返した級数で決まるので、成分ごとの指数関数とは違います。対角行列でも、指数関数になるのは対角の数だけで、0は0のままです。
]

#stuck[
  #qa(
    [$bold(x) = P bold(y)$ の $bold(y)$ は、何を表しているのですか。],
    [固有ベクトルを基底にしたときの、$bold(x)$ の成分です。#study-ref("read-7")[解説例「2つの温度は、平均に近づく」]では、$T_1 = y_1 + y_2$ と $T_2 = y_1 - y_2$ から、$y_1 = (T_1 + T_2) \/ 2$ は平均の温度、$y_2 = (T_1 - T_2) \/ 2$ は温度差の半分です。この2つは、たがいに影響し合わずに、$y_1$ は変わらず、$y_2$ は $upright(e)^(-2 kappa t)$ 倍になります。うまい組み合わせを作ると、からみ合いがほどけるのです。],
  )
]

#summary[連立線形微分方程式 $bold(x)' = A bold(x)$ の解は、対角化できれば固有ベクトルの向きの成分がそれぞれ $upright(e)^(lambda_i t)$ 倍になるだけで、行列の指数関数で $upright(e)^(A t) bold(x)(0)$ と書けます。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  2つの物体が、たがいに熱をやりとりしながら、それぞれ温度0℃のまわりにも熱を逃がしていて、温度が
  $ T'_1 = -3 T_1 + T_2, quad T'_2 = T_1 - 3 T_2 $
  と変わるとします（時刻の単位は適当にとりました）。$T_1(0) = 60$、$T_2(0) = 20$ のとき、$T_1(t)$、$T_2(t)$ を求めなさい。
]

#exercise("s6.2", [6.2])[
  原子核 A が崩壊して B になり、B が崩壊して安定な C になります。A と B の数を $N_A$、$N_B$ とすると、ある時間の単位で
  $ N'_A = -2 N_A, quad N'_B = 2 N_A - N_B $
  です。$N_A (0) = N_0$、$N_B (0) = 0$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この方程式の行列 $M$ の固有値と固有ベクトルを求めなさい。],
    [(2)　$N_A (t)$、$N_B (t)$ を求めなさい。],
    [(3)　$N_B$ が最も多くなる時刻と、そのときの $N_B$ を求めなさい。],
  )
]

#exercise("s6.3", [6.3])[
  1行目が $(0, 1)$、2行目が $(0, 0)$ の行列を $N$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$N^2$ の成分がすべて0（零行列）であることを確かめ、級数から $upright(e)^(N t)$ を求めなさい。],
    [(2)　力がはたらかない運動 $x' = v$、$v' = 0$ を $bold(x)' = N bold(x)$（$bold(x) = (x, v)$）と書き、(1) を使って解きなさい。],
  )
]

#exercise("s6.4", [6.4])[
  ステップ5の行列を $A$（1行目が $(0, 1)$、2行目が $(-omega^2, 0)$）とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$A^2 = -omega^2 I$ を確かめ、$A$ の固有値の実部と虚部を答えなさい。],
    [(2)　$upright(e)^(A t)$ の級数を、$A$ の偶数乗の項と奇数乗の項に分け、$cos$ と $sin$ のテイラー級数を使って、$upright(e)^(A t) = cos omega t space I + (sin omega t) \/ omega space A$ を示しなさい。],
    [(3)　$upright(e)^(A t)$ を $(x_0, v_0)$ にかけて単振動の解になることを確かめ、(1) と比べなさい。],
  )
]

#deepdive[
  対角化できない行列でも、$upright(e)^(A t)$ は級数で決まります。抵抗のある振動で、ちょうど振動しなくなる境目（第3巻第8節「減衰振動」の臨界減衰）は、ステップ5のように書くと、行列（1行目が $(0, 1)$、2行目が $(-omega_0^2, -2 omega_0)$）の固有値 $-omega_0$ が2重に重なり、固有ベクトルが1つしかない場合です。

  $N = A + omega_0 I$ とおくと $N^2$ は零行列で、$upright(e)^(A t) = upright(e)^(-omega_0 t) (I + N t)$ となります（$omega_0 I$ はどんな行列とも積の順番を入れかえられるので、指数関数を2つに分けられます）。

  臨界減衰の解に $t upright(e)^(-omega_0 t)$ が現れるのは、この $N t$ のためです。
]

#pagebreak(weak:true)
#part[要点・関連節]

#clear-check(
  ([たがいに影響しながら変わる量を、連立線形微分方程式で表せる], [ステップ1、連立線形微分方程式の定義、確認問題6.1・6.2]),
  ([対角化でばらばらの方程式に分け、初期条件に合う解を求められる], [ステップ2、#study-ref("read-7")[解説例「2つの温度は、平均に近づく」]、図6.1、手が止まりやすいところ、確認問題6.1・6.2]),
  ([行列の指数関数を級数で定め、解が $upright(e)^(A t) bold(x)(0)$ と書けることと、複素数の固有値が振動を表すことを説明できる], [ステップ3〜5、行列の指数関数の定義、よくある誤解、確認問題6.3・6.4]),
)

#nextsec([第7節　連成振動])[
  この節では、1階の連立方程式を、固有ベクトルの向きに分けて解きました。次の節では、ばねでつながれたおもりの運動方程式（2階の連立方程式）を、同じ考え方で、それぞれが単振動する動き方（基準振動）に分けます。
]
