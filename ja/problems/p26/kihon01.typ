#import "/template/companion.typ": *
// 本編との違い：確認問題1.2(5)・到達テスト1(3) は、解を1つに決めるために何を与えるかを言葉で答える。ここは、足りないままだと答えが1つに決まらないことを、違う解を2つずつ実際に作って見せる。多すぎる条件が解をなくすことも、時刻のフーリエ級数で示す。
#problem([1], level: "kihon", title: [条件が足りないとき、2つめの解を作る], fuda: "26-1", time: [20分], types: ([説明],))[
  次の4つの場面では、解を1つに決めるための条件が、1つずつ足りません。

  #align(center, table(columns: (auto, auto, auto), align: left + horizon, inset: (x: 7pt, y: 6pt), stroke: 0.4pt + c.line,
    [場面], [方程式], [わかっている条件],
    [(ア) 両端を固定した、\ 長さ $L$ の弦の変位], [$partial^2 u \/ partial t^2 = v^2 partial^2 u \/ partial x^2$], [$u(0, t) = u(L, t) = 0$、\ $u(x, 0) = h sin(pi x \/ L)$],
    [(イ) 両端を氷水につけた、\ 長さ $L$ の棒の温度], [$partial u \/ partial t = D partial^2 u \/ partial x^2$], [$u(0, t) = u(L, t) = 0$],
    [(ウ) 半平面 $y >= 0$ の\ 静電ポテンシャル], [$partial^2 u \/ partial x^2 + partial^2 u \/ partial y^2 = 0$], [縁 $y = 0$ で $u = 0$],
    [(エ) 薄い円い板の、\ 時刻によらない温度], [$partial^2 u \/ partial x^2 + partial^2 u \/ partial y^2 = 0$], [縁のどこでも $partial u \/ partial n = 0$],
  ))

  $v$ は波の速さ、$D$ は熱拡散率、$h$ は0でない定数で、(ア) の $u(x, 0)$ は弦の初めの形です。(エ) の板は両面も縁も断熱してあり、$partial u \/ partial n$ は縁の外向きの法線の向きの微分です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　(ア)〜(エ) のそれぞれで、方程式と、わかっている条件をすべて満たす、違う解を2つずつ作りなさい。],
    [(2)　(ア)〜(エ) のそれぞれで、あと何を1つ決めれば、解がただ1つになりますか。],
    [(3)　今度は、条件が多すぎる例です。(ア) の弦に「左端の傾きも、いつも0」という条件 $(partial u \/ partial x)(0, t) = 0$ を足します。両端を固定した弦のどんな運動も、$omega_1 = pi v \/ L$ として
    $ u(x, t) = sum_(n = 1)^infinity (A_n cos n omega_1 t + B_n sin n omega_1 t) sin (n pi x) / L $
    と書けることを使って、足した条件を満たすのは $u = 0$ だけであることを示しなさい。(ア) の初めの形に、この条件を足すと、解はどうなりますか。和は、項ごとに微分してかまいません。],
  )
]
