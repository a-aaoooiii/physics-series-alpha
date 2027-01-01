#import "/template/companion.typ": *
// 本編との違い：確認問題7.1(2) は [x̂, Ĥ] を計算するところまで、確認問題4.1(1) は x の行列要素を積分で求めるところまで。ここは交換子を固有ケットではさんで、x と p の行列要素の関係を作る。リングで同じ式が使えないわけを、端の項を計算して調べる。
#problem([7], level: "kihon", title: [位置の行列要素から、運動量の行列要素を出す], fuda: "40-4, 40-7, 38-7", time: [15分], types: ([説明],))[
  質量 $m$ の粒子のハミルトニアンを $hat(H) = hat(p)^2 \/ (2 m) + V(hat(x))$ とします。規格化したエネルギー固有ケットを $|n chevron.r$、固有値を $E_n$ とし、位置と運動量の行列要素を $x_(j k) = chevron.l j|hat(x)|k chevron.r$、$p_(j k) = chevron.l j|hat(p)|k chevron.r$ と書きます。交換子 $[hat(x), hat(H)] = ii ℏ hat(p) \/ m$ は、使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$|j chevron.r$ と $|k chevron.r$ が束縛状態のとき、次の式を示しなさい。
      $ p_(j k) = (ii m) / ℏ (E_j - E_k) x_(j k) $
      この式から、1つの束縛状態 $|n chevron.r$ での運動量の期待値は、いくらだとわかりますか。],
    [(2)　幅 $L$ の無限井戸（$0 < x < L$）では、$phi_n = sqrt(2 \/ L) sin (n pi x \/ L)$、$E_n = n^2 pi^2 ℏ^2 \/ (2 m L^2)$ で、$x_(12) = -16 L \/ (9 pi^2)$ です。(1) の式で $p_(12)$ を求めなさい。また、積分 $integral_0^L phi_1 (-ii ℏ phi'_2) dif x$ を直接計算して、一致することを確かめなさい。],
    [(3)　円周の長さ $L$ のリングの上の自由な粒子では、$phi_1 = ee^(2 pi ii x \/ L) \/ sqrt(L)$（$0 <= x < L$）が、$hat(H) = hat(p)^2 \/ (2 m)$ の固有関数です。(1) の式で $j$ も $k$ もこの状態にすると、$chevron.l p chevron.r = 0$ となりそうです。ところが、$phi_1$ は運動量 $p_1 = 2 pi ℏ \/ L$ の固有関数でもあるので、$chevron.l p chevron.r = p_1$ です。(1) の導き方のどこが、リングでは使えないのかを説明しなさい。無限井戸では使えた理由も答えなさい。],
  )
]
