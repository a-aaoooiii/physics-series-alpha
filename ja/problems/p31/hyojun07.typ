#import "/template/companion.typ": *
// 本編との違い：第8節の例題と確認問題8.2 は、L に κu²/2 を足して、本編の場のオイラー-ラグランジュ方程式をそのまま使う。ここは u_xx を含む項なので、部分積分を2回して停留の条件から導き直す。端の条件も作用から出す。
#problem([7], level: "hyojun", title: [曲げにくい弦：部分積分を2回], fuda: "31-8, 11-5", time: [35分], types: ([長い計算],))[
  張力 $S$、線密度 $rho$ の弦の横のずれを $u(x, t)$ とし、微分を $u_t = partial u \/ partial t$、$u_x = partial u \/ partial x$、$u_(x x) = partial^2 u \/ partial x^2$ のように書きます。ピアノの弦のように太くて曲げにくい弦では、曲げるのにもエネルギーが要ります。長さあたりの曲げのエネルギーを $K u_(x x)^2 \/ 2$（$K > 0$ は曲げにくさを表す定数）とすると、ラグランジアン密度は次のとおりです。
  $ cal(L) = 1 / 2 rho u_t^2 - 1 / 2 S u_x^2 - 1 / 2 K u_(x x)^2 $

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$u$ を $u + epsilon eta(x, t)$ にずらして作用の変化を調べ、停留の条件が次の式になることを示しなさい。考える範囲の境界では $eta = 0$、$eta_x = 0$ とします。
      $ (partial) / (partial t) (partial cal(L)) / (partial u_t) + (partial) / (partial x) (partial cal(L)) / (partial u_x) - (partial^2) / (partial x^2) (partial cal(L)) / (partial u_(x x)) = 0 $
      また、この弦の運動方程式を求めなさい。],
    [(2)　正弦波 $u = A cos(k x - omega t)$ の $omega$ と $k$（$k > 0$）の関係を求めなさい。波長の短い波ほど速く進むことと、群速度が位相速度より大きいことを示しなさい。],
    [(3)　弦の両端 $x = 0$、$ell$ を、$u = 0$ に固定します。端での傾きは自由に変われるので、端で $eta = 0$ ですが、$eta_x$ は0とはかぎりません。(1) の計算で出る端の項から、端で成り立つべき、もう1つの条件を導きなさい。また、振動数が
      $ f_n = n f_* sqrt(1 + b n^2), quad f_* = 1 / (2 ell) sqrt(S / rho), quad b = (pi^2 K) / (S ell^2) quad (n = 1, 2, 3, dots) $
      の基準振動があることを示しなさい。],
    [(4)　$b = 4.0 times 10^(-4)$ の弦を考えます。10番目の振動数 $f_10$ は、$10 f_1$ より何%高いですか。「弦の倍音の振動数は、いちばん低い振動数の整数倍」という規則がくずれる理由を、式のどこから来たかで説明しなさい。1よりずっと小さい $h$ では $sqrt(1 + h) approx 1 + h \/ 2$ とできることを使ってかまいません。],
  )
]
