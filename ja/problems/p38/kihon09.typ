#import "/template/companion.typ": *
// 本編との違い：確認問題9.1 は ガウス型 × e^(ik₀x) の ⟨p⟩ と ⟨p²⟩ を計算し、5.1(3) は j = (ℏ/m)R²φ′ を示す。ここは同じ |ψ|² の3つの状態を並べ、運動エネルギーを「形の分」と「流れの分」に分ける式を作り、基底状態の位相がどこでも同じであることに使う。
#problem([9], level: "kihon", title: [写真は同じ、運動エネルギーはちがう], fuda: "38-5, 38-9", time: [20分], types: ([説明],))[
  質量 $m$ の粒子の、ある時刻の3つの状態をくらべます。どれも $psi = R(x) ee^(ii theta(x))$ の形です（$R$、$theta$ は実数）。$R$ は3つに共通で
  $ R = (2 pi sigma^2)^(-1 \/ 4) ee^(-x^2 \/ (4 sigma^2)) $
  ですが、位相 $theta$ が違います（$k$、$beta$ は正の定数）。
  #align(center, grid(columns: 3, column-gutter: 30pt, align: left, [ア：$theta = 0$], [イ：$theta = k x$], [ウ：$theta = beta x^2$]))
  位置を何度も測って分布の写真を作ると、どれも $abs(psi)^2 = R^2$ で、区別がつきません。次の式は使ってかまいません（「′」は $x$ での微分、$j$ は確率流です）。
  $ chevron.l p^2 chevron.r = ℏ^2 integral abs(psi')^2 dif x, quad j = ℏ / m R^2 theta', quad integral R^2 dif x = 1, quad integral x^2 R^2 dif x = sigma^2 $
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　運動エネルギーの期待値 $chevron.l K chevron.r = chevron.l p^2 chevron.r \/ (2 m)$ が、次の2つの和になることを示しなさい。$v(x) = j \/ abs(psi)^2$ は、確率が流れる速さです。
      $ chevron.l K chevron.r = underbrace(ℏ^2 / (2 m) integral (R')^2 dif x, #text(size: 1.2em)[形の分]) + underbrace(integral 1 / 2 m v^2 R^2 dif x, #text(size: 1.2em)[流れの分]) $],
    [(2)　ア、イ、ウの形の分と流れの分を、それぞれ求めなさい。粒子が電子で、$sigma = 0.10$~nm、$k = 10 space "nm"^(-1)$ のとき、アとイの $chevron.l K chevron.r$ は何 eV ですか（$ℏ^2 \/ (2 m) = 0.0381$~eV·nm² です）。ウの流れの分がイと同じになる $beta$ も求めなさい。],
    [(3)　運動量の期待値 $chevron.l p chevron.r = m integral j dif x$ を、3つの状態で求めなさい。ウでは、$chevron.l p chevron.r$ と流れの分の関係は、どうなっていますか。確率の流れ方から説明しなさい。],
    [(4)　ポテンシャル $V(x)$ の中では、エネルギーの期待値は $chevron.l H chevron.r = chevron.l K chevron.r + integral V R^2 dif x$ です。また、$chevron.l H chevron.r = sum_n abs(c_n)^2 E_n$ なので、どんな状態でも $chevron.l H chevron.r$ は基底状態のエネルギー $E_1$ より小さくなりません。このことから、基底状態の波動関数では、流れの分が0であることを説明しなさい。],
  )
]
