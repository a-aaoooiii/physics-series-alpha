#import "/template/physics.typ": *

#ans-chapter([第5節　べき級数と初等関数])

#answer("s5.1", [5.1], aim: [比の判定で収束半径を求めること。収束円の外では項が0に近づかないこと。収束円の内側で項ごとに微分してよいことを使うこと。関数が無限大になる点を、収束円が越えられないこと。])[
  (1)〜(3) は、比 $|a_n \/ a_(n + 1)|$ の極限を求めます。

  #strong[(1)]　$a_n = 1 \/ 2^n$ なので $|a_n \/ a_(n + 1)| = 2^(n + 1) \/ 2^n = 2$ で、$R = 2$ です。$z = 3$ では、項の絶対値は $|3^n \/ 2^n| = (3 \/ 2)^n$ で、$n$ とともに大きくなっていき、0に近づきません。級数が収束するなら、項は0に近づくはずです。だから $z = 3$（収束円 $|z| = 2$ の外側の点）では収束しません。

  #strong[(2)]　$a_n = n$ なので
  $ |a_n / a_(n + 1)| = n / (n + 1) -> 1 $
  で、$R = 1$ です。$|z| < 1$ では $sum_(n = 0)^infinity z^n = 1 \/ (1 - z)$ で、収束円の内側では項ごとに微分してよいので、次のようになります。
  $ sum_(n = 1)^infinity n z^(n - 1) = (1/(1 - z))' = 1/(1 - z)^2 $
  右辺は、商の微分の規則で $(1 \/ (1 - z))' = -(-1) \/ (1 - z)^2$ としたものです。両辺に $z$ をかけると、次の和が得られます。
  $ sum_(n = 1)^infinity n z^n = z/(1 - z)^2 quad (|z| < 1) $
  項ごとに微分した級数の収束半径も1のままなので、この式は $|z| < 1$ のどこでも成り立ちます。

  #colbreak()
  #strong[確認問題 5.1　解答の続き]

  #strong[(3)]　$a_n = n!$ なので $|a_n \/ a_(n + 1)| = n! \/ (n + 1)! = 1 \/ (n + 1) -> 0$ で、$R = 0$ です。$z != 0$ なら、隣どうしの項の絶対値の比 $(n + 1) |z|$ はいくらでも大きくなるので、項は0に近づきません。この級数が収束するのは $z = 0$ だけです。本文の $upright(e)^z$ の級数（$R = infinity$）と、ちょうど反対の端です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$1 \/ (4 + z^2) = (1 \/ 4) dot 1 \/ (1 + z^2 \/ 4)$ なので、等比級数の式で $r = -z^2 \/ 4$ とおくと、次のようになります。
  $ 1/(4 + z^2) = 1/4 (1 - z^2/4 + z^4/16 - z^6/64 + dots) $
  $|z^2 \/ 4| < 1$、つまり $|z| < 2$ で収束し、$|z| > 2$ では収束しないので、$R = 2$ です。

  収束円が $plus.minus 2 upright(i)$ を越えられないのは、次の理由です。べき級数の和 $f$ は、収束円の内側で微分できるので、そこで連続です。

  もし収束円が $2 upright(i)$ を内側に含めば、$z$ を $2 upright(i)$ に近づけたとき、$f(z)$ は有限の値 $f(2 upright(i))$ に近づくはずです。

  ところが $|z| < 2$ では $f(z) = 1 \/ (4 + z^2)$ で、$z = 2 upright(i) t$（$0 < t < 1$）を $2 upright(i)$ に近づけると、$f(2 upright(i) t) = 1 \/ (4 - 4 t^2)$ は限りなく大きくなります。食い違うので、収束円は $2 upright(i)$ を越えられません。$-2 upright(i)$ も同じです。
  ]
]

#pagebreak(weak:true)
#answer("s5.2", [5.2], aim: [指数関数と三角関数の定義を使って、複素数の値を計算すること。$cos z$ の絶対値が1を超えることがあり、それが実数の $|cos x| <= 1$ と矛盾しないこと。])[
  #strong[(1)]　オイラーの公式で $upright(e)^(upright(i) pi) = cos pi + upright(i) sin pi = -1$ です。指数法則で分けて
  $ upright(e)^(1 + upright(i) pi) = upright(e) dot upright(e)^(upright(i) pi) = upright(e) dot (-1) = -upright(e) $
  です。

  #strong[(2)]　定義で $z = upright(i)$ とすると、$upright(i) z = -1$ なので
  $ cos upright(i) = (upright(e)^(-1) + upright(e)^1)/2 = (upright(e) + upright(e)^(-1))/2 approx 1.543 $
  です。実数で、1より大きくなります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　定義に入れて、指数法則で分けます。$upright(i) (pi \/ 2 + upright(i)) = upright(i) pi \/ 2 - 1$ なので
  $ sin(pi/2 + upright(i)) = (upright(e)^(upright(i) pi \/ 2) upright(e)^(-1) - upright(e)^(-upright(i) pi \/ 2) upright(e)^1)/(2 upright(i)) = (upright(i) upright(e)^(-1) + upright(i) upright(e))/(2 upright(i)) = (upright(e) + upright(e)^(-1))/2 $
  です（$upright(e)^(-upright(i) pi \/ 2) = -upright(i)$ を使いました）。(2) と同じ値になります。加法定理 $sin(pi \/ 2 + w) = cos w$ で $w = upright(i)$ とおいても、同じ結果が出ます。

  #strong[矛盾しない理由]　$|cos x| <= 1$ は、$x$ が実数のとき、つまり実軸の上だけで成り立つ性質です。$z = upright(i)$ は実軸の上にないので、この不等式は当てはまりません。$cos z = (upright(e)^(upright(i) z) + upright(e)^(-upright(i) z)) \/ 2$ で、$z$ が実軸から虚軸の方向へ離れると、$upright(e)^(upright(i) z)$ と $upright(e)^(-upright(i) z)$ の片方が指数関数的に大きくなります。$z = upright(i)$ では $upright(e)^(-upright(i) z) = upright(e)$ がそれで、そのために $cos upright(i)$ は1を超えます。
  ]
]

#pagebreak(weak:true)
#answer("s5.3", [5.3], aim: [対数のすべての値と主値を区別すること。主値が切れ目の上下でとぶことを、具体的な点で確かめること。$z^a$ を対数で計算し、値がいくつあるかを数えること。])[
  #strong[(1)]　$-1 = upright(e)^(upright(i) pi)$ なので、$|-1| = 1$、偏角は $pi + 2 pi n$ です。
  $ log(-1) = ln 1 + upright(i)(pi + 2 pi n) = (2 n + 1) pi upright(i) quad (n = 0, plus.minus 1, plus.minus 2, dots) $
  主値は、偏角を $-pi < theta <= pi$ から選んで $theta = pi$ なので、$op("Log")(-1) = pi upright(i)$ です。

  #strong[(2)]　$|-1 + upright(i)| = sqrt(2)$ です。$-1 + upright(i)$ は第2象限の点で、実部と虚部の大きさが等しいので、偏角の主値は $3 pi \/ 4$ です。
  $ op("Log")(-1 + upright(i)) = ln sqrt(2) + (3 pi)/4 upright(i) = 1/2 ln 2 + (3 pi)/4 upright(i) $

  #strong[(3)]　$z = -1 + upright(i) epsilon$ は、負の実軸のすぐ上（第2象限）の点です。偏角の主値は $pi$ より少し小さく、$epsilon -> 0$ で $pi$ に近づきます。$z = -1 - upright(i) epsilon$ はすぐ下（第3象限）の点で、偏角の主値は $-pi$ より少し大きく、$-pi$ に近づきます。主値 $op("Log") z$ の虚部は偏角の主値なので、上の点では $pi$ に、下の点では $-pi$ に近く、$2 pi$ だけ違います。2つの点はいくらでも近いのに値がとぶので、主値は切れ目で不連続です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　(1) から $log(-1) = (2 n + 1) pi upright(i)$ なので、次のようになります。
  $ (-1)^(1 \/ 2) = upright(e)^((1 \/ 2) log(-1)) = upright(e)^((2 n + 1) pi upright(i) \/ 2) = upright(e)^(upright(i) pi \/ 2) upright(e)^(upright(i) pi n) = upright(i) dot (-1)^n $
  $n$ が偶数なら $upright(i)$、奇数なら $-upright(i)$ で、値は $plus.minus upright(i)$ の2つです（主値は $n = 0$ の $upright(i)$）。どちらも2乗すると $-1$ になります。

  第2節の $sqrt(z)$（$w^2 = z$ を満たす $w$）も、$z = -1$ では $plus.minus upright(i)$ の2つの値をもち、同じです。一般に $z^(1 \/ 2) = upright(e)^((1 \/ 2)(ln r + upright(i) theta + 2 pi upright(i) n)) = sqrt(r) thin upright(e)^(upright(i) theta \/ 2) dot (-1)^n$ で、第2節の $sqrt(z)$ の2つの値 $plus.minus sqrt(r) thin upright(e)^(upright(i) theta \/ 2)$ と一致します。
  ]
]
