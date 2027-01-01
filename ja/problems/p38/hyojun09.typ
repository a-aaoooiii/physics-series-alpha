#import "/template/companion.typ": *
// 本編との違い：確認問題8.2 は x(L−x) の係数を計算して |c1|² を求め、到達テスト7(1) は2つの状態の重ね合わせの ⟨H⟩ を求める。ここは、係数を計算する前に、エネルギーの期待値だけから基底状態の割合を押さえ、その逆が成り立たない例を作る。

#problem([9], level: "hyojun", title: [エネルギーが近ければ、形も近い。逆は？], fuda: "38-7, 38-8, 38-9", time: [35分], types: ([長い計算], [説明]))[
  幅 $L$ の無限井戸（$0 < x < L$）に入れた質量 $m$ の粒子を考えます。エネルギー固有値は $E_n = n^2 E_1$、$E_1 = pi^2 ℏ^2 \/ (2 m L^2)$、固有関数は $phi_n = sqrt(2 \/ L) sin(n pi x \/ L)$ です。規格化された波動関数を $psi = sum_n c_n phi_n$ と展開すると、$abs(c_n)^2$ は $n$ 番目の定常状態がしめる割合で
  $ sum_n abs(c_n)^2 = 1, quad chevron.l H chevron.r = sum_n abs(c_n)^2 E_n $
  です。井戸の中では $V = 0$ なので、$chevron.l H chevron.r = (ℏ^2 \/ (2 m)) integral_0^L abs(psi')^2 dif x$ とも書けます。

  ある時刻に、波動関数が
  $ psi(x) = A sin^2 (pi x) / L quad (0 <= x <= L, space A > 0) $
  だとします。$integral_0^L sin^4 (pi x \/ L) dif x = 3 L \/ 8$、$integral_0^L sin^3 (pi x \/ L) dif x = 4 L \/ (3 pi)$ を使ってかまいません。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$A$ を求め、$chevron.l H chevron.r$ が $E_1$ の何倍かを求めなさい。],
    [(2)　係数 $c_n$ を計算せずに、(1) の $chevron.l H chevron.r$ の値だけを使って、基底状態以外の割合 $1 - abs(c_1)^2$ がいくら以下かを求めなさい。$psi$ が井戸の中央について左右対称であることも使うと、いくら以下とわかりますか。],
    [(3)　$c_1$ を計算して、$1 - abs(c_1)^2$ の本当の値を (2) とくらべなさい（$pi^2 approx 9.87$）。],
    [(4)　こんどは逆に、「基底状態の割合が1に近ければ、エネルギーも $E_1$ に近い」と言えるかを調べます。$psi = sqrt(0.99) phi_1 + sqrt(0.01) phi_31$ の $chevron.l H chevron.r$ は $E_1$ の何倍ですか。基底状態の割合を 0.99 のままにして、$chevron.l H chevron.r$ をいくらでも大きくできることを示しなさい。わずか1%の成分が平均エネルギーを大きく変える理由を、波動関数の形から説明しなさい。],
  )
]
