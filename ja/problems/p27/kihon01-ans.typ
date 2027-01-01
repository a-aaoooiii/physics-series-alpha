#import "/template/companion.typ": *

#solution([1], level: "kihon", title: [立方体の対角線を軸にした模様], aim: [加法定理を「軸の向きを変える式」として使い、軸を変えても $l$ は同じで $m$ だけが混ざることを、多項式の次数から説明すること。], fuda: "27-1, 26-7", back: [第1節の加法定理と、$r^l Y_(l m)$ が $x$、$y$、$z$ の多項式になること])[
  #plan[$cos gamma$ は、2つの向きの単位ベクトルの内積です。(2) では、加法定理の右辺で、対角線の向き $(theta', phi')$ の値がただの数になるので、それが係数です。(3) は、$r^2$ をかけると2次の多項式になることに注目します。]
  #solve[
    #strong[(1)]　対角線の向きの単位ベクトルは $(1, 1, 1) \/ sqrt(3)$、$bold(r)$ の向きの単位ベクトルは $(x, y, z) \/ r$ です。内積をとると
    $ cos gamma = (x + y + z) / (sqrt(3) thin r) $
    です。2乗して3倍すると、$sqrt(3)$ が消えます。
    $ 3 cos^2 gamma = (x + y + z)^2 / r^2 = (x^2 + y^2 + z^2 + 2 (x y + y z + z x)) / r^2 $
    $x^2 + y^2 + z^2 = r^2$ なので、右辺は $1 + 2 (x y + y z + z x) \/ r^2$ です。ここから1を引いて2で割ると、$P_2 (cos gamma)$ になります。
    #kotae[$cos gamma = (x + y + z) \/ (sqrt(3) thin r)$。2乗を展開し、$x^2 + y^2 + z^2 = r^2$ を使うと $P_2 (cos gamma) = (x y + y z + z x) \/ r^2$。]

    #strong[(2)]　加法定理の両辺に $sqrt(5 \/ (4 pi))$ をかけます。右辺の数は $sqrt(5 \/ (4 pi)) times 4 pi \/ 5 = sqrt(4 pi \/ 5)$ なので、係数は次の式です。
    $ c_m = sqrt((4 pi) / 5) thin overline(Y_(2 m) (theta', phi')) $

    対角線の向きを角で表します。$z$ 成分から $cos theta' = 1 \/ sqrt(3)$ で、$sin^2 theta' = 2 \/ 3$ です。$x$ 成分と $y$ 成分は等しく、どちらも正なので、$phi' = pi \/ 4$ です。

    $m = 0$ では、$3 cos^2 theta' - 1 = 0$ なので $c_0 = 0$ です。$m = plus.minus 1$ では、$sin theta' cos theta' = sqrt(2) \/ 3$ と、共役をとった位相 $ee^(minus.plus ii phi')$ を入れて
    $ c_(plus.minus 1) = minus.plus sqrt((4 pi) / 5 dot 15 / (8 pi)) dot sqrt(2) / 3 thin ee^(minus.plus ii pi \/ 4) = minus.plus sqrt(3 / 2) dot sqrt(2) / 3 thin ee^(minus.plus ii pi \/ 4) = minus.plus 1 / sqrt(3) thin ee^(minus.plus ii pi \/ 4) $
    です。$m = plus.minus 2$ では、$ee^(minus.plus 2 ii phi') = ee^(minus.plus ii pi \/ 2) = minus.plus ii$ なので、次のようになります。
    $ c_(plus.minus 2) = sqrt((4 pi) / 5 dot 15 / (32 pi)) dot 2 / 3 dot (minus.plus ii) = sqrt(3 / 8) dot 2 / 3 dot (minus.plus ii) = minus.plus ii / sqrt(6) $

    大きさの2乗は、$m = plus.minus 1$ が $1 \/ 3$ ずつ、$m = plus.minus 2$ が $1 \/ 6$ ずつなので、和は $2 \/ 3 + 2 \/ 6 = 1$ です。
    #kotae[$c_0 = 0$、$c_(plus.minus 1) = minus.plus ee^(minus.plus ii pi \/ 4) \/ sqrt(3)$、$c_(plus.minus 2) = minus.plus ii \/ sqrt(6)$（複号同順）。2乗の和は 1。]

    #strong[(3)]　(1) から $r^2 P_2 (cos gamma) = x y + y z + z x$ です。どの項も、$x$、$y$、$z$ のそれぞれについては1次以下なので、同じ文字で2回微分すると0になります。だから、$nabla^2 (x y + y z + z x) = 0$ です。

    この多項式は原点でも有限なので、$r^l Y_(l m)$ の重ね合わせで書けます。向きを変えずに $r$ を2倍にすると、左辺の2次の多項式は4倍になります。右辺の $r^l Y_(l m)$ の項は $2^l$ 倍です。$Y_(l m)$ は直交しているので、係数は1つずつ比べられます。$2^l = 4$ でない項の係数は0で、残るのは $l = 2$ の項だけです。

    ほかの向きを軸にしても同じです。軸の向きの単位ベクトルを $hat(bold(n))$ とすると
    $ r^2 P_2 (cos gamma) = (3 (hat(bold(n)) dot bold(r))^2 - r^2) / 2 $
    で、いつも2次の多項式です。$nabla^2 (hat(bold(n)) dot bold(r))^2 = 2$、$nabla^2 r^2 = 6$ なので、これもラプラス方程式を満たします。だから、軸の向きが決めるのは、$l = 2$ の5つの形 $Y_(2 m)$ を混ぜる割合だけです。

    2乗の和は、大きさをそろえた模様の、球面の上の2乗の積分です（$Y_(2 m)$ の直交性で、$abs(c_m)^2$ の和だけが残ります）。軸が $z$ 軸なら、この模様は $Y_(2 0)$ そのもので、積分は1です。球面には特別な向きがないので、軸を傾けても積分は変わらず、和は1です。
    #kotae[$r^2 P_2 (cos gamma)$ は、どの軸でも、ラプラス方程式を満たす2次の多項式なので、$l = 2$ だけ。\ 2乗の和は、模様の2乗の積分なので、軸の向きによらず 1。]
  ]
  #verify(
    number: [$z$ 軸の向きでは、(1) から $P_2 (cos gamma) = 0$ です。$theta = 0$ では、$Y_(2 0)$ のほかはすべて0で、$c_0 = 0$ なので、和も0です。対角線に垂直な向き $(1, -1, 0)$ では、$x y \/ r^2 = -1 \/ 2$ で、$P_2 (0) = -1 \/ 2$ と合います。],
    other: [係数を入れて和を直交座標に戻すと、$m = plus.minus 1$ の2つの項の和は $sqrt(5 \/ (4 pi)) thin z (x + y) \/ r^2$、$m = plus.minus 2$ の2つの項の和は $sqrt(5 \/ (4 pi)) thin x y \/ r^2$ です。合わせると (1) の式に戻ります。],
  )
  #pitfall[
    #slip([対角線だから $theta' = 45 degree$ とする], [$45 degree$ は、正方形の対角線が辺となす角です。立方体の対角線では $cos theta' = 1 \/ sqrt(3)$ で、$theta'$ はおよそ $54.7 degree$ です。], [$c_0 = 1 \/ 4$ となり、$z$ 軸の向きで模様が0になりません。2乗の和は、この場合も1なので、そこでは気づけません。])
    #slip([$c_m$ で共役をとり忘れ、$c_1 = -ee^(ii pi \/ 4) \/ sqrt(3)$、$c_2 = ii \/ sqrt(6)$ などとする], [加法定理では、2つの向きの片方に共役がつき、位相は差 $phi - phi'$ の形になります。共役を忘れると、軸の方位角が $-pi \/ 4$ の模様になります。], [対角線の向き $(1, 1, 1)$ での $P_2$ が、1ではなく $-1 \/ 3$ になります。2乗の和は1のままなので、ここでも気づけません。])
  ]
  #further[$c_0 = 0$ になったのは、$P_2 (cos theta') = 0$ だからです。一般に、軸を $z$ 軸から角 $beta$ だけ傾けた $P_l$ の模様では、$m = 0$ の係数は $P_l (cos beta)$ です。量子力学では、$l$ が角運動量の大きさを、$m$ がその $z$ 成分を決めるので、この問題は「軸を選び直すと、$z$ 成分だけが混ざる」ことにあたります（第41巻第4節「軌道角運動量の固有関数」）。]
]
