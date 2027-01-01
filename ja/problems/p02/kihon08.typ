#import "/template/companion.typ": *
// 本編との違い：第7節の定理「複素指数関数の微分」・確認問題7.3・到達テスト7(3) は、複素指数関数の微分だけを使う。ここは同じ性質を積分に使い、部分積分を2回する道と、複素数の割り算1回の道で同じ積分を求めて比べる。
#problem([8], level: "kihon", title: [部分積分2回か、割り算1回か], fuda: "2-7, 1-6", time: [15分], types: ([説明],))[
  $a$、$b$ を正の定数として、だんだん小さくなる振動の、2つの積分
  $ I = integral_0^infinity ee^(-a t) cos b t dif t, quad J = integral_0^infinity ee^(-a t) sin b t dif t $
  を、2つの方法で求めます。無限大までの積分は、0 から $X$ まで積分してから、$X -> infinity$ の極限をとります。また、値が複素数の関数 $g(t) + ii h(t)$（$g$、$h$ は実数の値の関数）の積分は、実部と虚部を別々に積分して、$integral g dif t + ii integral h dif t$ と決めます。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$I$ と $J$ のそれぞれに部分積分を1回ずつ使って、$I = 1 \/ a - (b \/ a) J$ と $J = (b \/ a) I$ を示しなさい。この2つから $I$ を求めなさい。],
    [(2)　$lambda = -a + ii b$ とし、$(ee^(lambda t))' = lambda ee^(lambda t)$ を使って $integral_0^X ee^(lambda t) dif t$ を求め、$X -> infinity$ で $1 \/ (a - ii b)$ に近づくことを示しなさい。実部が (1) の $I$ と一致することを確かめ、$J$ も求めなさい。],
    [(3)　$a$ を決めたまま、$b$ を0に近づけたときと、限りなく大きくしたときの、$I$ の行き先を求めなさい。どちらもそうなる理由を、$ee^(-a t) cos b t$ のグラフと横軸のあいだの面積（横軸より下は負と数える）で説明しなさい。],
  )
]
