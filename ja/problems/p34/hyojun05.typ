#import "/template/companion.typ": *
// 本編との違い：本編の中心極限定理の導出と到達テスト5(3) は、特性関数の2次まで（平均と分散）を見る。ここは3次と4次の項を残し、もとの分布の特徴がどんな速さで消えるかを求める。

#problem([5], level: "hyojun", title: [3乗と4乗で、ガウス分布への近さを測る], fuda: "34-3, 34-6, 34-7", time: [35分], types: ([長い計算],))[
  平均 $mu$、標準偏差 $sigma$ の確率変数 $X$ について、平均からのずれを $X' = X - mu$ と書きます。分布の形を表す、単位のない2つの数
  $ A = (chevron.l X'^3 chevron.r) / sigma^3, quad B = (chevron.l X'^4 chevron.r) / sigma^4 - 3 $
  を考えます。どの確率変数も、ずれの4乗の期待値が有限だとします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ガウス分布では $A = 0$、$B = 0$ であることを示しなさい。$integral_(-infinity)^infinity ee^(-a x^2) dif x = sqrt(pi) a^(-1 \/ 2)$（$a > 0$）を使ってかまいません。],
    [(2)　$X$ と $Y$ が独立なとき、次の2つを示しなさい。
      $ chevron.l (X' + Y')^3 chevron.r &= chevron.l X'^3 chevron.r + chevron.l Y'^3 chevron.r \
        chevron.l (X' + Y')^4 chevron.r - 3 sigma_(X + Y)^4 &= (chevron.l X'^4 chevron.r - 3 sigma_X^4) + (chevron.l Y'^4 chevron.r - 3 sigma_Y^4) $],
    [(3)　互いに独立で同じ分布にしたがう $N$ 個の確率変数の和では、$A$ と $B$ が、1個のときのそれぞれ何倍になりますか。それを使って、次の2つを求めなさい。
      - 期待値 $tau$ の指数分布にしたがう独立な100個の和の、$A$ と $B$（$chevron.l T^n chevron.r = n! thin tau^n$ を使ってかまいません）
      - 1歩ごとに独立に、確率 $1 \/ 2$ ずつで $+a$ か $-a$ 進むランダムウォークの、$N$ 歩のあとの位置 $X_N$ の $chevron.l X_N^4 chevron.r$],
    [(4)　$mu = 0$、$sigma = 1$ とします。$X$ の特性関数 $phi(k)$ の対数 $ln phi(k)$ を $k^4$ の項まで展開し、係数を $A$ と $B$ で表しなさい。それを使って、「たくさん足すと、もとの分布の、平均と分散のほかの特徴は忘れられる」ことを、忘れる速さもふくめて説明しなさい。],
  )
]
