#import "/template/companion.typ": *
// 本編との違い：確認問題3.1(3) は、与えられた状態から確率を計算する。ここは逆向きで、測って得た確率の表から状態を決める。2種類の測定では決まりきらないことに気づき、足りない測定を1つ足す。
#problem([3], level: "kihon", title: [確率から、状態を読みもどす], fuda: "40-3", time: [15分], types: ([説明],))[
  2つの状態 $|1 chevron.r$、$|2 chevron.r$（正規直交）の重ね合わせだけを考えます。同じやり方で用意した粒子がたくさんあり、どの粒子も同じ状態
  $ |psi chevron.r = cos theta |1 chevron.r + ee^(ii delta) sin theta |2 chevron.r quad (0 <= theta <= pi \/ 2, quad -pi < delta <= pi) $
  にあります。ただし、$theta$ と $delta$ の値はわかっていません。粒子1個につき1回だけ測ることを、たくさんの粒子でくり返し、それぞれの結果が出た割合を、その確率とみなします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　一部の粒子を、基底 $|1 chevron.r$、$|2 chevron.r$ で測ると、$|1 chevron.r$ が出る確率は $1 \/ 4$ でした。別の粒子を、基底 $lr(|plus.minus chevron.r) = (|1 chevron.r plus.minus |2 chevron.r) \/ sqrt(2)$ で測ると、$lr(|+ chevron.r)$ が出る確率は $7 \/ 8$ でした。この確率が $1 \/ 2 + sin theta cos theta cos delta$ と表されることを使って、$theta$ を求め、$delta$ を2つの候補までしぼりなさい。],
    [(2)　残りの粒子を、基底 $|chi_plus.minus chevron.r = (|1 chevron.r plus.minus ii |2 chevron.r) \/ sqrt(2)$ で測ります。$|chi_+ chevron.r$ が出る確率を $theta$ と $delta$ で表しなさい。その値は、(1) の2つの候補でそれぞれいくらになりますか。],
    [(3)　(1) と (2) で、測るたびに新しい粒子を使わなければならない理由を説明しなさい。また、どんな測り方をしても決められないものを1つ挙げ、$|1 chevron.r$ の係数 $cos theta$ を0以上の実数としてよい理由を説明しなさい。],
  )
]
