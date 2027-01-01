#import "/template/companion.typ": *

#solution([5], level: "hyojun", title: [大きさを変えない変化は、どんな行列から来るか], aim: [「大きさが変わらない」という条件を、行列の条件に翻訳すること。エルミート行列の対角化を使って、零行列だと言い切ること。], fuda: "9-4, 9-6", back: [第4節のエルミート行列の固有値とユニタリ行列による対角化、第6節の連立線形微分方程式と行列の指数関数])[
  #plan[
    大きさの2乗を微分すると、$bold(z)' = A bold(z)$ が左右に1回ずつ現れ、$A$ と $A^dagger$ の和にまとまります。あとは、この和がどんな行列なら、どんな $bold(z)$ でも微分が0になるかを調べます。

    $A + A^dagger$ はエルミート行列なので、固有ベクトルで調べ尽くせます。(4) では、$bold(z)$ を $H$ の固有ベクトルに分けて、それぞれの成分に指数関数をかけます。
  ]
  #solve[
    #strong[(1)]　$abs(bold(z))^2 = overline(z_1) z_1 + dots.c + overline(z_n) z_n$ の各項を積の微分で微分すると、左だけを微分した項と、右だけを微分した項が出ます。
    $ (abs(bold(z))^2)' = chevron.l bold(z)', bold(z) chevron.r + chevron.l bold(z), bold(z)' chevron.r = chevron.l A bold(z), bold(z) chevron.r + chevron.l bold(z), A bold(z) chevron.r $
    1つ目の項の $A$ を、右のベクトルの側へ移します。使うのは、エルミート共役の性質 $chevron.l bold(z), B bold(w) chevron.r = chevron.l B^dagger bold(z), bold(w) chevron.r$ です。$B = A^dagger$、$bold(w) = bold(z)$ とすると、$(A^dagger)^dagger = A$ なので、右辺は $chevron.l A bold(z), bold(z) chevron.r$ になります。つまり、これは $chevron.l bold(z), A^dagger bold(z) chevron.r$ に等しいのです。したがって、次の式が成り立ちます。
    $ (abs(bold(z))^2)' = chevron.l bold(z), A^dagger bold(z) chevron.r + chevron.l bold(z), A bold(z) chevron.r = chevron.l bold(z), (A + A^dagger) bold(z) chevron.r $
    #kotae[左のベクトルにかかる $A$ が、右へ移ると $A^dagger$ になるから。]

    #strong[(2)]　まず、$A = -ii H$ と書けるとします。エルミート共役をとると、数の $-ii$ は共役の $ii$ になり、$H^dagger = H$ なので、$A^dagger = ii H$ です。すると $A + A^dagger = -ii H + ii H$ は零行列で、(1) から $abs(bold(z))^2$ の微分はいつも0です。大きさは変わりません。

    逆に、どんな $bold(z)(0)$ から始めても、大きさが変わらないとします。$S = A + A^dagger$ とおくと、$t = 0$ での (1) の式から、どんなベクトル $bold(z)$ でも
    $ chevron.l bold(z), S bold(z) chevron.r = 0 $
    です。$S^dagger = A^dagger + A = S$ なので、$S$ はエルミート行列です。そこで、$S$ の長さ1の固有ベクトル $bold(u)$（固有値 $lambda$）を $bold(z)$ に入れると
    $ 0 = chevron.l bold(u), S bold(u) chevron.r = lambda chevron.l bold(u), bold(u) chevron.r = lambda $
    です。固有ベクトルはどれを選んでもよいので、$S$ の固有値はすべて0です。エルミート行列は、ユニタリ行列 $U$ で必ず $U^dagger S U = D$ と対角化でき、$D$ の対角には固有値が並びます。ここでは $D$ が零行列なので、$S = U D U^dagger$ も零行列です。

    したがって $A^dagger = -A$ です。ここで $H = ii A$ とおきます。$H^dagger = -ii A^dagger = ii A = H$ なので、$H$ はエルミート行列です。また、$-ii H = -ii dot ii A = A$ なので、$A = -ii H$ と書けました。
    #kotae[どちらも、$A + A^dagger$ が零行列であることと同じ。\ 決め手は、$A + A^dagger$ がエルミート行列で、固有値がすべて0なら零行列になること。]

    #strong[(3)]　$H bold(u) = lambda bold(u)$ なら $A bold(u) = -ii lambda bold(u)$ です。$H$ の固有ベクトルは $n$ 個そろい、基底になるので、$A$ の固有値は $-ii lambda_1$、…、$-ii lambda_n$ で全部です。$H$ の固有値 $lambda_i$ は実数なので、$A$ の固有値の実部は0です。

    次に、$H = U D U^dagger$（$D$ の対角に $lambda_i$ が並ぶ）と対角化します。指数関数は、対角化の $U$ と $U^dagger = U^(-1)$ ではさんで計算でき
    $ upright(e)^(-ii H t) = U upright(e)^(-ii D t) U^dagger, quad (upright(e)^(-ii H t))^dagger = U upright(e)^(ii D t) U^dagger $
    です（2つ目は、積のエルミート共役で順番が逆になり、対角の $upright(e)^(-ii lambda_i t)$ が共役の $upright(e)^(ii lambda_i t)$ になりました）。2つをかけると、あいだの $U^dagger U$ が $I$ になり
    $ (upright(e)^(-ii H t))^dagger upright(e)^(-ii H t) = U upright(e)^(ii D t) upright(e)^(-ii D t) U^dagger = U U^dagger = I $
    です。対角の $upright(e)^(ii lambda_i t) upright(e)^(-ii lambda_i t)$ がすべて1だからです。これは、$upright(e)^(-ii H t)$ がユニタリ行列であることを表しています。
    #kotae[$A$ の固有値は $-ii lambda_i$（$lambda_i$ は実数）で、実部は0。\ $upright(e)^(-ii H t)$ のエルミート共役は $upright(e)^(ii H t)$ で、かけると $I$ になる。]

    #strong[(4)]　$H = ii A$ です。$A$ の0でない成分は $ii delta$ で、$ii dot ii delta = -delta$ なので
    $ A = mat(0, ii delta; ii delta, 0), quad H = mat(0, -delta; -delta, 0) $
    です。$H$ は実対称行列なので、エルミート行列の仲間です。$H$ をかけると、$(1, 1)$ は $-delta$ 倍、$(1, -1)$ は $delta$ 倍になります。この2つが固有ベクトルで、固有値は、順に $-delta$ と $delta$ です。

    はじめの状態は $(theta_0, 0) = (theta_0 \/ 2) (1, 1) + (theta_0 \/ 2) (1, -1)$ です。それぞれの成分が $upright(e)^(-ii lambda t)$ 倍になるので
    $ bold(z)(t) = theta_0 / 2 upright(e)^(ii delta t) mat(1; 1) + theta_0 / 2 upright(e)^(-ii delta t) mat(1; -1) = theta_0 mat(cos delta t; ii sin delta t) $
    です。大きさの2乗は、それぞれ
    $ abs(z_1)^2 = theta_0^2 cos^2 delta t, quad abs(z_2)^2 = theta_0^2 sin^2 delta t $
    で、一方が減った分だけ、もう一方が増えます。和はいつも $theta_0^2$ です。

    $abs(z_1)$ と $abs(z_2)$ は、振り子1と振り子2の、ゆっくり変わる振れ幅です。同じ振り子なので、振れ幅の2乗は、それぞれの振り子のエネルギーに比例します（弱いばねにたまる分は無視できます）。(2) で示したことは、エネルギーが2つの振り子のあいだを行き来しても、合計は変わらないことを意味します。
    #kotae[$H$ は1行目が $(0, -delta)$、2行目が $(-delta, 0)$。$bold(z) = theta_0 (cos delta t, ii sin delta t)$。\ $abs(z_1)^2 = theta_0^2 cos^2 delta t$、$abs(z_2)^2 = theta_0^2 sin^2 delta t$。和が一定なのは、エネルギーの合計が保たれること。]
  ]
  #verify(
    unit: [$bold(z)' = A bold(z)$ から、$A$ と $H$ の成分の単位は 1/s です。$delta$ も角振動数の差の半分なので 1/s で、$H t$ と $delta t$ には単位がありません。],
    limit: [ばねをなくすと $delta -> 0$ で、$A$ は零行列、$bold(z)$ は $(theta_0, 0)$ のままです。つながっていない振り子は、それぞれの振れ幅を変えずに振れ続けます。],
    number: [$delta t = pi \/ 2$ で $abs(z_1) = 0$、$abs(z_2) = theta_0$ です。時刻は $t = pi \/ (omega_2 - omega_1)$ で、うなりで振れ幅がすべて移るまでの時間と一致します。もとの角に戻すと $theta_1 = theta_0 cos delta t cos overline(omega) t$、$theta_2 = theta_0 sin delta t sin overline(omega) t$ で、これもうなりの式です。],
  )
  #pitfall[
    #slip([$A$ がエルミート行列なら、大きさは変わらないと考える], [必要なのは $A + A^dagger$ が零行列になることです。$A$ がエルミート行列なら、和は $2 A$ で、零行列になりません。], [問題文の (4) の式で $ii delta$ を $delta$ に変えて、$(1, 1)$ から始めてみます。$bold(z) = upright(e)^(delta t) (1, 1)$ となり、大きさは増え続けます。])
    #slip([「固有値の実部がすべて0なら、大きさは変わらない」と、(3) を逆に読む], [固有ベクトルが直交しない行列では、実部が0でも大きさは変わります。], [$x' = v$、$v' = -4 x$（角振動数 2 rad/s の単振動）の固有値は $plus.minus 2 ii$ です。しかし、$(x, v) = (1, 0)$ から始めると、4分の1周期後には $(0, -2)$ となり、大きさは2倍です。])
  ]
  #further[
    平面を一定の角速度で回る $x' = -omega y$、$y' = omega x$ も、大きさを変えない変化の仲間です。量子力学では、状態を表す複素数のベクトルの大きさは変わってはならないので、時間の変化はいつも $bold(z)' = -ii H bold(z)$ の形になり、$H$ はエネルギーを表すエルミート行列に比例します（第40巻第8節「時間発展の描像」）。
  ]
]
