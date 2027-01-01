#import "/template/physics.typ": *

#ans-chapter([第2節　指数関数と対数関数])

#answer("s2.1", [2.1], aim: [自然対数の性質を、定義の積分と置換積分から導くこと。指数関数・対数関数を、合成関数の微分と置換積分の中で使うこと。])[
  #strong[(1)]　$t = 1 \/ s$ とおくと $dif t = -(1 \/ s^2) dif s$ で、$t = 1$ のとき $s = 1$、$t = 1 \/ b$ のとき $s = b$ なので
  $ ln (1 / b) = integral_1^(1 \/ b) 1 / t dif t = integral_1^b s dot (-1 / s^2) dif s = - integral_1^b 1 / s dif s = - ln b $
  です。$a \/ b = a dot (1 \/ b)$ なので、積の性質とこの結果から
  $ ln (a / b) = ln a + ln (1 / b) = ln a - ln b $
  です。

  #strong[(2)]　合成関数の微分と積の微分を使います。
  $ (ln (1 + x^2))' &= 1 / (1 + x^2) dot 2 x = (2 x) / (1 + x^2) \
    (upright(e)^(-x^2 \/ 2))' &= upright(e)^(-x^2 \/ 2) dot (-x) = -x upright(e)^(-x^2 \/ 2) \
    (x upright(e)^(-x))' &= upright(e)^(-x) + x dot (- upright(e)^(-x)) = (1 - x) upright(e)^(-x) \
    (2^x)' &= (upright(e)^(x ln 2))' = upright(e)^(x ln 2) dot ln 2 = 2^x ln 2 $

  #strong[(3)]　1つ目は $integral_1^upright(e) (1 \/ x) dif x = ln upright(e) - ln 1 = 1 - 0 = 1$ です（$ln upright(e) = 1$ は $upright(e)$ の定義そのものです）。2つ目は $u = x^2$ とおくと $dif u = 2 x dif x$ で、$u$ は0から1までなので
  $ integral_0^1 x upright(e)^(x^2) dif x = 1 / 2 integral_0^1 upright(e)^u dif u = 1 / 2 [upright(e)^u]_0^1 = (upright(e) - 1) / 2 $
  です。3つ目は $u = 2 x + 1$ とおくと $dif u = 2 dif x$ で、$u$ は1から3までなので
  $ integral_0^1 1 / (2 x + 1) dif x = 1 / 2 integral_1^3 1 / u dif u = 1 / 2 ln 3 $
  です。
]

#answer("s2.2", [2.2], aim: [半減期と崩壊の定数の関係 $T_(1 \/ 2) = (ln 2) \/ lambda$ を使い、残っている割合や必要な時間を計算すること。])[
  #strong[(1)]　$lambda = (ln 2) \/ T_(1 \/ 2) = 0.693 \/ 8.0 approx 0.0866$ です（単位は 1/日）。

  #strong[(2)]　残っている割合は $(1 \/ 2)^(30 \/ 8.0) = 2^(-3.75)$ です。$2^(-3) = 0.125$、$2^(-0.75) approx 0.595$ なので、およそ $0.125 times 0.595 approx 0.074$、つまり約 7.4% です。$upright(e)^(-lambda t) = upright(e)^(-0.0866 times 30) = upright(e)^(-2.60)$ と計算しても同じ値になります。

  #strong[(3)]　$upright(e)^(-lambda t) = 0.01$ の両辺の自然対数をとると、$- lambda t = ln 0.01 = - ln 100$ なので
  $ t = (ln 100) / lambda = 4.605 / 0.0866 approx 53 med "日" $
  です。半減期のおよそ $6.6$ 倍で、$(1 \/ 2)^(6.6) approx 0.01$ とも合っています。
]

#answer("s2.3", [2.3], aim: [「変化の割合が量に比例する」関係から、ステップ3と同じ手順で、指数関数の形に限られることを示すこと。指数関数の式から、値や必要な高さを求めること。])[
  #strong[(1)]　積の微分と合成関数の微分から
  $ (dif) / (dif h) (p upright(e)^(h \/ H)) = (dif p) / (dif h) upright(e)^(h \/ H) + p dot 1 / H upright(e)^(h \/ H) = (- p / H + p / H) upright(e)^(h \/ H) = 0 $
  です。導関数がどこでも0なので、$p upright(e)^(h \/ H) = p(0) upright(e)^0 = p_0$、つまり
  $ p(h) = p_0 upright(e)^(-h \/ H) $
  です。$dif p \/ upright(d) h = k p$ で $k = -1 \/ H$ としたステップ3の結果と同じです。

  #strong[(2)]　$h \/ H = 3.776 \/ 8.0 = 0.472$ なので、$p \/ p_0 = upright(e)^(-0.472) approx 0.624$、つまり地上の約 0.62 倍です。

  #strong[(3)]　$upright(e)^(-h \/ H) = 1 \/ 2$ から $h \/ H = ln 2$、つまり $h = 8.0 times 0.693 approx 5.5$~km です。
]

#pagebreak(weak:true)
#answer("s2.4", [2.4], aim: [自然対数の導関数（$x = 1$ で1）を極限の計算に使うこと。$upright(e)^x$ が「少しずつの増加を限りなく細かくくり返した」極限であることを、具体的な場面で読むこと。])[
  #strong[(1)]　$x = 0$ なら、どの $n$ でも値は0で、成り立ちます。$x != 0$ のとき、$h = x \/ n$ とおくと、$n = x \/ h$ なので
  $ n ln (1 + x / n) = x dot (ln (1 + h) - ln 1) / h $
  です。$n -> infinity$ のとき $h -> 0$ で、右の分数は $ln x$ の $x = 1$ での導関数 $1$ に近づくので、全体は $x$ に近づきます。

  #strong[(2)]　自然対数が $x$ に近づくので、$(1 + x \/ n)^n$ は $upright(e)^x$ に近づきます。年利 100% を1年に1回組み入れると元金の2倍ですが、半年ごとに 50% ずつ組み入れると $(1 + 1 \/ 2)^2 = 2.25$ 倍、毎月なら $(1 + 1 \/ 12)^(12) approx 2.613$ 倍、毎日なら $(1 + 1 \/ 365)^(365) approx 2.7146$ 倍と増えていきます。細かく分けるほど増えますが、いくら細かくしても $upright(e) approx 2.718$ 倍を超えることはなく、その値に近づきます。
]
