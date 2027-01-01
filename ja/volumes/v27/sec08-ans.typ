#import "/template/physics.typ": *

#ans-chapter([第8節　固有関数展開])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [傾きが0の端の条件の固有関数で完全性の関係を書き、$n = 0$ の項が全体の量の保存を表すことを確かめること。])[
  #strong[(1)]　$n = 0$ では、$phi_0 = 1$ なので $N_0 = L$ です。$n >= 1$ では
  $ N_n = integral_0^L cos^2 (n pi x) / L dif x = L / 2 $
  です。重みは $w = 1$ なので、完全性の関係は
  $ 1 / L + 2 / L sum_(n = 1)^infinity cos (n pi x) / L cos (n pi x') / L = delta(x - x') $
  です。

  #strong[(2)]　各成分 $cos(n pi x \/ L)$ は $ee^(-D (n pi \/ L)^2 t)$ で小さくなり、$n = 0$ の成分は変わらないので
  $ G(x, x', t) = 1 / L + 2 / L sum_(n = 1)^infinity cos (n pi x) / L cos (n pi x') / L dot ee^(-D (n pi \/ L)^2 t) $
  です。$x$ で0から $L$ まで積分すると、$n >= 1$ の項は、$cos(n pi x \/ L)$ の積分が0なので消えます。残るのは $1 \/ L times L = 1$ です。

  両端から熱が出入りしないので、はじめに置いた熱の量が、いつまでも保たれることを表しています。

  十分に時間がたつと、$G -> 1 \/ L$ で、熱は棒全体に一様に広がります。
]
]

#pagebreak(weak:true)
#answer("s8.2", [8.2], aim: [揺すった弦のグリーン関数を、つなぎの条件から閉じた形で求め、固有関数の和の形と、共鳴の位置と止まった弦の極限で一致することを確かめること。])[
  #strong[(1)]　$x != x'$ では $T G'' + rho omega^2 G = 0$、つまり $G'' + k^2 G = 0$ です。$x = 0$ で0なので $x < x'$ では $G = A sin k x$、$x = L$ で0なので $x > x'$ では $G = B sin k (L - x)$ です。つながる条件は
  $ A sin k x' = B sin k (L - x') $
  で、傾きの飛びの条件 $T (G'(x' + 0) - G'(x' - 0)) = -1$ は
  $ -T k (B cos k (L - x') + A cos k x') = -1 $
  です。$A = sin k (L - x') \/ (T k sin k L)$、$B = sin k x' \/ (T k sin k L)$ とおくと、1つ目は成り立ち、2つ目の左辺は、加法定理 $sin k x' cos k (L - x') + cos k x' sin k (L - x') = sin k L$ から $-T k sin k L \/ (T k sin k L) = -1$ で成り立ちます。したがって、$x <= x'$ では
  $ G_omega (x, x') = (sin k x sin k (L - x')) / (T k sin k L) $
  です。

  #strong[(2)]　分母が0になるのは、$sin k L = 0$、つまり $k L = n pi$ のときです。$k = omega sqrt(rho \/ T)$ なので
  $ omega = (n pi) / L sqrt(T / rho) = omega_n $
  で、ステップ5の基準振動の角振動数と一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$omega -> 0$ では $k -> 0$ で、$sin k x approx k x$、$sin k (L - x') approx k (L - x')$、$sin k L approx k L$ です。
  $ G_omega -> (k x times k (L - x')) / (T k times k L) = (x (L - x')) / (T L) $
  で、第5節の $G(x, x')$ です。
  ]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [固有関数の和で書いたグリーン関数を、知っている級数の和を使って、具体的な点で計算できること。])[
  問題の式で $x = x' = L \/ 4$ とすると
  $ G(L / 4, L / 4) = (2 L) / (T pi^2) sum_(n = 1)^infinity (sin^2 (n pi \/ 4)) / n^2 $
  です。$sin^2 (n pi \/ 4)$ は、$n$ が奇数なら $1 \/ 2$、$n$ が4で割ると2余る数（$2, 6, 10, dots$）なら1、4の倍数なら0です。

  奇数の部分は $(1 \/ 2)(pi^2 \/ 8) = pi^2 \/ 16$ です。$n = 2 (2 j + 1)$ の部分は、$1 \/ n^2 = 1 \/ (4 (2 j + 1)^2)$ なので $(1 \/ 4)(pi^2 \/ 8) = pi^2 \/ 32$ です。和は $3 pi^2 \/ 32$ で
  $ G(L / 4, L / 4) = (2 L) / (T pi^2) times (3 pi^2) / 32 = (3 L) / (16 T) $
  です。第5節の式で $x = x' = L \/ 4$ とした $(L \/ 4)(3 L \/ 4) \/ (T L) = 3 L \/ (16 T)$ と一致します。
]
]
