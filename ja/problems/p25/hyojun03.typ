#import "/template/companion.typ": *
// 本編との違い：本編の確認問題7.2(3)は、閉じた円から円への変形。到達テスト6や確認問題11.3は、大きな半円を足して閉じる。ここは無限に長い積分路を平行にずらし、値が変わらない場合と、極をまたいでとぶ場合を並べる。

#problem([3], level: "hyojun", title: [積分路を、平行にずらす], fuda: "25-6, 25-7, 25-10", time: [35分], types: ([作図], [説明]))[
  $a$ を正の実数、$b$ を実数とします。実軸に沿った積分は、積分路を実軸と平行に $b$ だけずらすと、変わるでしょうか。$z = x + ii b$ とおくと $dif z = upright(d) x$ なので、$x$ についての積分 $integral_(-infinity)^infinity f(x + ii b) dif x$ は、直線 $op("Im") z = b$ に沿った $f(z)$ の複素積分です。

  次の結果は、使ってかまいません。
  $ integral_(-infinity)^infinity ee^(-a x^2) dif x = sqrt(pi / a), quad integral_(-infinity)^infinity (dif x) / (x^2 + 1) = pi $

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$f(z) = ee^(-a z^2)$ とします。頂点が $-R$、$R$、$R + ii b$、$-R + ii b$ の長方形の積分路を描き、次の式が、どの $b$ でも成り立つことを示しなさい。縦の2つの辺に沿う積分が、$R -> infinity$ で0に近づくことも、見積もりで示しなさい。
      $ integral_(-infinity)^infinity ee^(-a (x + ii b)^2) dif x = sqrt(pi / a) $],
    [(2)　$k$ を実数とします。(1) の $b$ をうまく選んで、次の式を導きなさい。
      $ integral_(-infinity)^infinity ee^(-a x^2) ee^(-ii k x) dif x = sqrt(pi / a) thin ee^(-k^2 \/ (4 a)) $],
    [(3)　$b != plus.minus 1$ として、次の $I(b)$ を求め、横軸を $b$ としたグラフを描きなさい。
      $ I(b) = integral_(-infinity)^infinity (dif x) / ((x + ii b)^2 + 1) $],
    [(4)　(1) の積分は $b$ をどう変えても変わらず、(3) の $I(b)$ は途中でとびます。この違いはどこから来るのですか。また、とびの大きさは何で決まりますか。],
  )
]
