#import "/template/companion.typ": *

#solution([7], level: "hyojun", title: [雨量計の針は、どれだけふらつくか], aim: [足す個数もばらつく和を、「個数が決まったとき」に分けて特性関数で扱うこと。合計のふらつきから、1つぶんの大きさを逆算すること。], fuda: "34-3, 34-5, 34-7", back: [第3節の分散の計算の形、第5節のポアソン分布、第7節の特性関数])[
  #plan[
    $S$ には、「粒の数」と「1粒の質量」の2種類のばらつきが入っています。いっぺんには扱いにくいので、まず粒の数が決まった場合を考えます。そのとき $S$ は独立な和なので、特性関数は積です。次に、粒の数について平均します。

    特性関数ができれば、$k$ で展開した1次と2次の項から、期待値と分散が読めます。積や指数関数の形なので、対数をとってから展開すると楽です。
  ]
  #solve[
    #strong[(1)]　粒の数が $n$ に決まったとき、$S$ は独立で同じ分布の $n$ 個の和です。独立な和の特性関数は積なので、$phi_m (k)^n$ です。$n = 0$ のときは $S = 0$ で、特性関数は $chevron.l ee^0 chevron.r = 1$ となり、この式で $n = 0$ とした値と合います。

    粒の数が $n$ になる確率は $lambda^n ee^(-lambda) \/ n!$ です。場合ごとの期待値に、その場合の確率をかけて足すと
    $ phi_S (k) = sum_(n = 0)^infinity (lambda^n ee^(-lambda)) / (n!) phi_m (k)^n = ee^(-lambda) sum_(n = 0)^infinity (lambda phi_m (k))^n / (n!) $
    です。右の和は、指数関数の級数 $ee^z = sum z^n \/ n!$ で $z = lambda phi_m (k)$ としたものです（$z$ が複素数でも成り立ちます）。したがって、示したい式になります。
    $ phi_S (k) = ee^(-lambda) ee^(lambda phi_m (k)) = exp(lambda (phi_m (k) - 1)) $
    #kotae[$n$ が決まれば $phi_m (k)^n$。ポアソン分布の確率をかけて足すと、指数関数の級数になる。]

    #strong[(2)]　どんな確率変数 $X$ でも、2乗の期待値が有限なら $phi(k) = 1 + ii k chevron.l X chevron.r - k^2 chevron.l X^2 chevron.r \/ 2 + dots.c$ です。まず、対数 $ln phi(k)$ を展開したとき、期待値と分散がどこに出るかを見ておきます。$ln(1 + u) = u - u^2 \/ 2 + dots.c$ を使います。$u$ の1次の項の2乗は $(ii k chevron.l X chevron.r)^2 = -k^2 chevron.l X chevron.r^2$ なので
    $ ln phi(k) = ii k chevron.l X chevron.r - k^2 / 2 (chevron.l X^2 chevron.r - chevron.l X chevron.r^2) + dots.c = ii k chevron.l X chevron.r - k^2 / 2 sigma^2 + dots.c $
    です。1次の係数が期待値、2次の係数が分散です。

    (1) の結果の対数をとり、$phi_m (k)$ の展開を入れると
    $ ln phi_S (k) = lambda (phi_m (k) - 1) = ii k lambda chevron.l m chevron.r - k^2 / 2 lambda chevron.l m^2 chevron.r + dots.c $
    です。上の形と見比べると、$chevron.l S chevron.r = lambda chevron.l m chevron.r$、$sigma_S^2 = lambda chevron.l m^2 chevron.r$ です。

    $chevron.l m^2 chevron.r = sigma_m^2 + chevron.l m chevron.r^2$ なので、分散は2つに分かれます。
    $ sigma_S^2 = lambda sigma_m^2 + lambda chevron.l m chevron.r^2 $
    1つ目は、粒の数がちょうど $lambda$ 個と決まっていても残る、質量のばらつきです。「$lambda sigma_m^2$ だ」という考えは、ここまでしか数えていません。2つ目は、粒の数のばらつきです。数の標準偏差は $sqrt(lambda)$ なので、1粒の質量をかけると $sqrt(lambda) chevron.l m chevron.r$ で、その2乗が $lambda chevron.l m chevron.r^2$ です。
    #kotae[$ln phi_S (k)$ の1次と2次の係数から示せる。足りないのは、粒の数のばらつきによる $lambda chevron.l m chevron.r^2$。]

    #strong[(3)]　(2) から、相対的なばらつきは $sigma_S \/ chevron.l S chevron.r = sqrt(chevron.l m^2 chevron.r) \/ (sqrt(lambda) chevron.l m chevron.r)$ です。

    粒の質量がどれも同じなら $chevron.l m^2 chevron.r = chevron.l m chevron.r^2$ なので、$1 \/ sqrt(lambda) = 1 \/ sqrt(800) = 1 \/ (20 sqrt(2)) approx 0.035$ です。

    質量が指数分布なら、標準偏差が期待値と同じ大きさなので、$chevron.l m^2 chevron.r = 2 chevron.l m chevron.r^2$ です。相対的なばらつきは $sqrt(2 \/ 800) = 1 \/ 20 = 0.050$ です。質量のばらつきと数のばらつきが、同じ大きさの項になっています。
    #kotae[質量がどれも同じなら約3.5%、指数分布なら5.0%。]

    #strong[(4)]　粒の質量がどれも $m$ なら、$chevron.l S chevron.r = lambda m$、$sigma_S^2 = lambda m^2$ です。割り算すると $lambda$ が消えて
    $ m = sigma_S^2 / (chevron.l S chevron.r) = 0.20^2 / 4.0 = 0.010 "g" $
    です。粒の数の期待値は $lambda = 4.0 \/ 0.010 = 400$ 個です。

    平均の質量だけでは、「大きな粒が少し」なのか「小さな粒がたくさん」なのかを区別できません。区別できるのは、ふらつきの大きさです。同じ 4.0 g でも、粒が大きいほど数が少なく、数の相対的なばらつき $1 \/ sqrt(lambda)$ が大きくなります。4.0 g に対する 0.20 g、つまり5%のふらつきが、400個という数を教えてくれるのです。
    #kotae[1粒 0.010 g、1分間に平均400個。平均が同じでも、粒が大きいほど数が少なく、ふらつきが大きくなるから。]
  ]
  #verify(
    unit: [$sigma_S^2$ も $lambda chevron.l m^2 chevron.r$ も、質量の2乗の単位です。(4) の $sigma_S^2 \/ chevron.l S chevron.r$ は、g² を g で割って g になります。],
    limit: [粒の質量がどれも1（単位の質量）なら、$S$ は粒の数そのものです。$phi_m (k) = ee^(ii k)$ なので $phi_S (k) = exp(lambda (ee^(ii k) - 1))$ となり、ポアソン分布の特性関数に戻ります。],
    number: [(4) を前向きに計算し直します。400個の数のばらつきは $sqrt(400) = 20$ 個で、1粒 0.010 g をかけると 0.20 g です。平均は $400 times 0.010 = 4.0$~g で、どちらも記録と合います。],
  )
  #pitfall[
    #slip([分散を $lambda sigma_m^2$ とする], [粒の数を $lambda$ 個に固定しています。数もばらつきます。], [粒の質量がどれも同じなら $sigma_m = 0$ で、$S$ がまったくふらつかないことになります。粒の数が変われば、質量も変わるはずです。指数分布の場合も、5.0%ではなく3.5%と、小さく出ます。])
    #slip([(4) の答えを、粒の質量がばらつく雨でも、1粒の質量の平均とみなす], [一般には $sigma_S^2 \/ chevron.l S chevron.r = chevron.l m^2 chevron.r \/ chevron.l m chevron.r$ で、ばらつきがあると $chevron.l m chevron.r$ より大きくなります。], [質量が指数分布なら、この比は $2 chevron.l m chevron.r$ です。同じ記録から、1粒の平均は 0.0050 g、数は800個となり、2倍も違います。])
  ]
  #further[
    同じしくみは、粒が見えないほど小さいものにも使えます。電流は、とびとびの電荷をもった粒がばらばらに通り過ぎる流れなので、わずかにふらつきます。粒が互いに独立に通るとみなせる電流なら、ある時間に通る電荷の分散を平均で割ると、粒1つの電荷が出てきます。
  ]
]
