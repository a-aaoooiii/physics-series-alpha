#import "/template/companion.typ": *
// 本編との違い：第5節の例題は、逆変換が x = 0 でもとの値に戻ることを、知っている積分で確かめる。確認問題5.3 は k の側の四角い山を戻す。ここは向きを逆にして、「変換して戻すと、もとに戻る」ことを出発点に、原始関数が書けない定積分の値を決める。値が飛ぶ点での平均も使う。
#problem([5], level: "kihon", title: [逆変換で、積分の値を知る], fuda: "10-5", time: [20分], types: ([作図], [説明]))[
  $a$ を正の定数とします。フーリエ変換 $tilde(f)(k) = integral_(-infinity)^infinity f(x) upright(e)^(-ii k x) dif x$ について、次の2つの結果は使ってかまいません。
  - $|x| < a$ で1、$|x| > a$ で0の四角い山の変換は $2 sin(k a) \/ k$
  - $upright(e)^(-a |x|)$ の変換は $2 a \/ (a^2 + k^2)$

  また、逆変換の式
  $ f(x) = integral_(-infinity)^infinity tilde(f)(k) upright(e)^(ii k x) (dif k) / (2 pi) $
  は、$f$ が連続な点では $f(x)$ に、値が飛ぶ点では左右の値の平均に等しくなります。$k$ の積分は、$integral_(-K)^K$ の $K -> infinity$ の極限の意味とします。

  これだけを使って、原始関数がこれまでに習った関数では書けない積分の値を求めます。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　四角い山の逆変換の式で $x = 0$ とおいて、$integral_(-infinity)^infinity (sin u) \/ u dif u$ の値を求めなさい。],
    [(2)　次の積分を $x$ の関数とみて、$|x| < a$、$x = plus.minus a$、$|x| > a$ の3つの場合に分けて求め、$I(x)$ のグラフを描きなさい。
      $ I(x) = integral_(-infinity)^infinity (sin k a cos k x) / k dif k $
      また、$x = a$ での値を、$sin k a cos k a = (1 \/ 2) sin 2 k a$ と (1) から、もう一度求めなさい。],
    [(3)　$J(x) = integral_0^infinity (cos k x) \/ (a^2 + k^2) dif k$ を求めなさい。$x$ を大きくすると $J(x)$ は0に近づきます。$1 \/ (a^2 + k^2)$ は $x$ によらないのに積分が小さくなる理由を、被積分関数のグラフの形から説明しなさい。],
  )
]
