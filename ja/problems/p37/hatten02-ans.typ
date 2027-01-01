#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：F(x') = (z−1) ln[cosh(x'+K)/cosh(x'−K)] と 2x'（z = 4）。K = 0.25（T > Tc）、K = 0.50（T < Tc）。Kc = 0.3466
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.2
  let sy = 0.72
  let F(k) = x => 3 * calc.ln(calc.cosh(x + k) / calc.cosh(x - k))
  xy-axes(x0: 0, x1: 2, y0: 0, y1: 4, sx: sx, sy: sy, xt: (1, 2), yt: (1, 2, 3, 4), xl: [$x'$], yl: [])
  fplot(x => 2 * x, 0, 2.0, sx: sx, sy: sy, stroke: 1.1pt + c.ink)
  fplot(F(0.25), 0, 2.1, sx: sx, sy: sy, n: 100, stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  fplot(F(0.50), 0, 2.1, sx: sx, sy: sy, n: 100, stroke: 1.3pt + c.orange)
  circle((1.236 * sx, 2.472 * sy), radius: 0.07, fill: c.orange, stroke: none)
  content((1.72 * sx, 3.75 * sy), anchor: "south-east", lab(size: 8.5pt)[$2 x'$])
  content((1.62 * sx, 2.5 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[$K = 0.50$（$T < T_upright(c)$）])
  content((1.62 * sx, 1.25 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[$K = 0.25$（$T > T_upright(c)$）])
})

#solution([2], level: "hatten", title: [隣を1段だけ正確に扱う], aim: [近似の中の、まだ決まっていない量を、「どの点も同じ」という条件から決めること。近似が何を数え落としているかを、近似が正確になる場合と比べて言うこと。], fuda: "37-3, 37-5, 37-10", back: [第5節の自己無撞着方程式とグラフの解き方、第10節の相関関数の和と磁化率、第3節のイジング模型])[
  #plan[
    もとの格子では、どの点も対等です。だから、取り出した部分でも、中心の平均 $chevron.l sigma_0 chevron.r$ と、隣の平均 $chevron.l sigma_1 chevron.r$ が等しくなければなりません。この条件が $h'$ を決めます。隣どうしは直接つながっていないので、$sigma_0$ を止めれば、隣の $z$ 個は独立に和をとれます。

    そろい始める温度は、平均場近似と同じように、0でない $h'$ の解が現れるところです。(3) は、輪がなければ2点を結ぶ道が1本しかないことを使って、相関関数を1次元の鎖と同じ形に直します。
  ]
  #solve[
    #strong[(1)]　#strong[平均を求める]　$beta = 1 \/ (k_upright(B) T)$、$x' = beta h'$ とおきます。$sigma_0$ を止めると、隣の1つ $sigma_k$ についての和は
    $ sum_(sigma_k = plus.minus 1) ee^((K sigma_0 + x') sigma_k) = 2 cosh (x' + K sigma_0) $
    です。隣は $z$ 個あり、互いに独立なので、$sigma_0 = +1$ と $sigma_0 = -1$ の重みは、それぞれ次のとおりです。
    $ Z_+ = [2 cosh (x' + K)]^z, quad Z_- = [2 cosh (x' - K)]^z $
    この重みで $sigma_0 = plus.minus 1$ を平均すると、中心の平均が出ます。
    $ chevron.l sigma_0 chevron.r = (Z_+ - Z_-) / (Z_+ + Z_-) $

    隣の1つ $sigma_1$ は、$sigma_0$ を止めれば、磁場の項 $h' + J sigma_0$ の中の独立な磁気モーメントなので、平均は $tanh (x' + K sigma_0)$ です。$sigma_0$ の2つの値について、重みをつけて足します。
    $ chevron.l sigma_1 chevron.r = (Z_+ tanh (x' + K) + Z_- tanh (x' - K)) / (Z_+ + Z_-) $

    #strong[条件を整理する]　$chevron.l sigma_0 chevron.r = chevron.l sigma_1 chevron.r$ の分子どうしを比べ、$Z_+$ と $Z_-$ の項にまとめます。
    $ Z_+ [1 - tanh (x' + K)] = Z_- [1 + tanh (x' - K)] $
    双曲線関数の定義から、$1 - tanh y = ee^(-y) \/ cosh y$、$1 + tanh y = ee^y \/ cosh y$ です。これを入れると、$cosh$ の指数が1つずつ減ります。
    $ cosh^(z - 1) (x' + K) ee^(-x' - K) = cosh^(z - 1) (x' - K) ee^(x' - K) $
    両辺の $ee^(-K)$ を消し、対数をとると、$h'$ を決める式が得られます。
    $ (z - 1) ln (cosh (x' + K)) / (cosh (x' - K)) = 2 x' $

    #strong[0でない解]　左辺を $F(x')$ とおきます。$x' = 0$ は、いつも解です。ほかの解があるかを、$F$ の傾きから調べます。
    $ F'(x') = (z - 1) [tanh (x' + K) - tanh (x' - K)] = (z - 1) (sinh 2 K) / (cosh (x' + K) cosh (x' - K)) $
    通分した分子は $sinh (x' + K) cosh (x' - K) - cosh (x' + K) sinh (x' - K)$ です。定義の指数関数で書いて展開すると、$ee^(plus.minus 2 x')$ の項は打ち消し合い、$(ee^(2 K) - ee^(-2 K)) \/ 2 = sinh 2 K$ だけが残ります。

    分母の積も、同じように展開すると $(cosh 2 x' + cosh 2 K) \/ 2$ となるので、$x' > 0$ で増え続けます。だから、$F$ の傾きは $x' = 0$ でいちばん大きく、そのあとは小さくなり続けて0に近づきます。

    原点での傾きは $F'(0) = 2 (z - 1) tanh K$ です。これが直線 $2 x'$ の傾き2より大きいときだけ、原点のほかに、$x' > 0$ の交点が現れます（図2）。

    #zu([2], fig2, [正方格子（$z = 4$）の場合。$F(x')$（橙と青の破線）と直線 $2 x'$ の交点が、$h'$ を決める。冷やして $K$ が大きくなると、原点のほかに交点（丸）が現れる。])

    そろい始める温度では、$(z - 1) tanh K_upright(c) = 1$ です。$tanh K = t$ を $K$ について解くと $K = (1 \/ 2) ln [(1 + t) \/ (1 - t)]$ です。$t = 1 \/ (z - 1)$ を入れると、かっこの中は $z \/ (z - 2)$ になります。
    $ K_upright(c) = 1 / 2 ln z / (z - 2), quad k_upright(B) T_upright(c) = J / K_upright(c) = (2 J) / (ln (z \/ (z - 2))) $

    #kotae[条件は $chevron.l sigma_0 chevron.r = chevron.l sigma_1 chevron.r$。\ $(z - 1) tanh (J \/ (k_upright(B) T_upright(c))) = 1$、つまり $k_upright(B) T_upright(c) = 2 J \/ ln (z \/ (z - 2))$。]

    #strong[(2)]　$z = 2$ に近づけると、$z \/ (z - 2)$ は限りなく大きくなり、$T_upright(c) -> 0$ です。隣が2個の格子は1次元の鎖なので、「$T > 0$ ではそろわない」という厳密な結果にもどります。平均場近似の $2 J$ という誤りが、直っています。

    $z$ が大きいときは、$ln (1 - epsilon) approx -epsilon - epsilon^2 \/ 2$ を $epsilon = 2 \/ z$ で使います。
    $ ln z / (z - 2) = -ln (1 - 2 / z) approx 2 / z (1 + 1 / z), quad k_upright(B) T_upright(c) approx (z J) / (1 + 1 \/ z) approx (z - 1) J $
    $z -> infinity$ では、平均場近似の $z J$ との比が1になります。隣が多いほど、平均で置きかえる近似がよくなることと合っています。

    数値は、正方格子で $2 J \/ ln 2 = 2.89 J$、立方格子で $2 J \/ ln 1.5 = 4.93 J$ です。どちらも、平均場近似より本当の値に近づきましたが、まだ高めです。
    #align(center, table(columns: 4, align: center, inset: (x: 8pt, y: 4pt), stroke: 0.5pt + c.sub,
      [$k_upright(B) T_upright(c) \/ J$], [平均場近似], [(1) の近似], [本当の値],
      [正方格子（$z = 4$）], [4（76% 高い）], [2.89（27% 高い）], [2.27],
      [立方格子（$z = 6$）], [6（33% 高い）], [4.93（9% 高い）], [4.51],
    ))

    #kotae[$z = 2$ では $T_upright(c) = 0$（1次元の厳密な結果）、$z -> infinity$ では平均場近似にもどる。\ 正方格子 $2.89 J \/ k_upright(B)$、立方格子 $4.93 J \/ k_upright(B)$ で、平均場近似と本当の値のあいだ。]

    #strong[(3)]　#strong[相関関数]　$h = 0$ で、$sigma_0$ から $r$ 歩離れた点 $sigma_j$ との相関を求めます。輪がないので、2点を結ぶ道は1本だけです。道の外にある枝を、いちばん先の点から順に片づけます。先の点についての和は、その根もとの向き $sigma$ が何であっても
    $ sum_(sigma' = plus.minus 1) ee^(K sigma sigma') = 2 cosh K $
    で、同じ数です。これをくり返すと、道の外の枝は定数になって消え、$sigma_0$ と $sigma_j$ を両端とする、長さ $r$ の鎖だけが残ります。

    鎖では、隣どうしの積が互いに独立で、平均が $tanh K$ です。$t = tanh K$ と書くと、$chevron.l sigma_0 sigma_j chevron.r = t^r$ です。高い温度では向きの平均は0なので、これがそのまま相関関数です。

    #strong[点の数と和]　1歩目の点は $z$ 個で、そのあとは、来た道のほかの $z - 1$ 本へ分かれます。$r$ 歩離れた点は $z (z - 1)^(r - 1)$ 個です。磁化率は、相関関数の和の $beta$ 倍なので
    $ chi = beta [1 + sum_(r = 1)^infinity z (z - 1)^(r - 1) t^r] = beta [1 + (z t) / (1 - (z - 1) t)] = beta (1 + t) / (1 - (z - 1) t) $
    です。等比級数は、$(z - 1) t < 1$ のときに収束します。冷やしていくと $t$ が大きくなり、$(z - 1) tanh K = 1$ で $chi$ が発散します。(1) の条件と、まったく同じです。

    つまり、(1) の近似の $T_upright(c)$ は、「輪のない枝分かれ」の正確な $T_upright(c)$ です。

    #strong[正方格子とのずれ]　正方格子には輪があるので、枝分かれでは別々だった点が、同じ点に重なります。たとえば、2歩の道は $4 times 3 = 12$ 通りありますが、行き先の点は8個だけです。ななめの4つの点には、2通りの道が届きます。

    同じ点に届く2つの道の効果は、単純な足し算より小さくなります。4つの点の輪だけを取り出し、向かい合う $sigma_1$ と $sigma_3$ を見ます。あいだの1点について和をとると、因子は $1 + t^2 sigma_1 sigma_3$ に比例します。道は2つあるので、この2乗をとり、$(sigma_1 sigma_3)^2 = 1$ を使うと
    $ (1 + t^2 sigma_1 sigma_3)^2 = (1 + t^4) + 2 t^2 sigma_1 sigma_3, quad chevron.l sigma_1 sigma_3 chevron.r = (2 t^2) / (1 + t^4) $
    で、道ごとの $t^2$ を2つ足した $2 t^2$ より小さい値です。

    (1) の近似は、輪を回って同じ点に届く道を、別々の点へ届く道として数えます。そのため、離れた点がそろう効果を多く見積もり、実際より高い温度でそろい始めると答えます。

    #kotae[$chi = beta (1 + t) \/ (1 - (z - 1) t)$（$t = tanh K$）で、発散する温度は (1) の $T_upright(c)$ と同じ。(1) は、輪のない枝分かれでは正確。正方格子では、輪で同じ点に重なる道を別々に数えるので、そろう効果を多く見積もり、$T_upright(c)$ が高めに出る。]
  ]
  #verify(
    unit: [$K = J \/ (k_upright(B) T)$ も $x' = beta h'$ も単位がありません。$k_upright(B) T_upright(c)$ は $J$ に数をかけた形、$chi$ は $beta$ に数をかけた形（1/J）で、$h$ がエネルギーであることと合っています。],
    limit: [$z = 2$ では、(3) の $chi$ は $beta (1 + t) \/ (1 - t) = beta ee^(2 K)$ で、1次元の鎖の厳密な磁化率です。高温（$K -> 0$）では、どの $z$ でも $chi -> beta$ で、互いに影響しない磁気モーメントにもどります。],
    number: [正方格子で $k_upright(B) T = 2.89 J$ のとき、$tanh K_upright(c) = 1 \/ 3$ です。$K_upright(c) = 0.6931 \/ 2 = 0.347$ で、$tanh 0.347 approx 0.347 - 0.347^3 \/ 3 approx 0.333$ となり、合っています。],
  )
  #pitfall[
    #slip([$h'$ を、平均場近似と同じように $(z - 1) J chevron.l sigma_0 chevron.r$ と決めてしまう], [隣の外側にある点の向きは、隣の向きにつられてゆらぎます。それを平均で置きかえると、中心と隣の平均が等しくならず、「どの点も同じ」という条件が破れます。そろい始める条件は $z (z - 1) K tanh K = 1$ になり、正方格子で $3.4 J$ と、高すぎる値になります。], [$z = 2$ を入れると $k_upright(B) T_upright(c) = 1.3 J$ で、0になりません。1次元の結果と合わないことで気づけます。])
    #slip([条件の指数を $z - 1$ でなく $z$ のままにする（(3) では、$r$ 歩の点を $z^r$ 個とする）], [隣の1つは、中心と1本の線でつながっているので、外側の線は $z - 1$ 本です。$z$ のままだと $tanh K_upright(c) = 1 \/ z$ で、正方格子は $3.9 J$ になります。], [(1) と (3) の両方で同じ誤りをすると、2つは一致してしまい、気づけません。ここでも $z = 2$ で確かめます。$1.8 J$ となり、0になりません。])
  ]
  #further[
    この近似でも、臨界指数 $beta$ は平均場近似と同じ $1 \/ 2$ です。条件の式を $x'$ の3次まで展開すると、$x'^2$ が $K - K_upright(c)$ に比例するからです。指数まで直すには、どこまでも大きくなるゆらぎを扱わなければなりません。正方格子や立方格子の値を計算機で求める方法は、第63巻第11節「メトロポリス法」で扱います。
  ]
]
