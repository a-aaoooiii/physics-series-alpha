#import "/template/companion.typ": *

#solution([5], level: "hyojun", title: [3乗と4乗で、ガウス分布への近さを測る], aim: [独立な和で「足し算になる量」を選び、和の分布がガウス分布に近づく速さを、3乗と4乗の期待値で言い表すこと。], fuda: "34-3, 34-6, 34-7", back: [第3節の独立な和の期待値と分散、第6節のガウス分布と、積分を $a$ で微分する方法、第7節の特性関数と中心極限定理])[
  #plan[
    分散が扱いやすかったのは、独立な和で足し算になるからでした。3乗や4乗でも足し算になる組み合わせを見つければ、$N$ 個の和は「1個ぶんの $N$ 倍」で済みます。あとは、標準偏差が $sqrt(N)$ 倍になることと合わせて、割合にします。

    特性関数では、独立な和は積なので、対数をとると足し算になります。(4) では、(2) の足し算の正体が、$ln phi(k)$ の展開の係数だと分かります。
  ]
  #solve[
    #strong[(1)]　ガウス分布の確率密度関数は、$X'$ について左右対称です。$X'^3$ は正と負が打ち消し合うので、$chevron.l X'^3 chevron.r = 0$、つまり $A = 0$ です。

    4乗の期待値は、与えられた積分を $a$ で微分して求めます。左辺を $a$ で1回微分するたびに、中身に $-x^2$ がかかります。
    $ integral_(-infinity)^infinity x^2 ee^(-a x^2) dif x = 1 / 2 sqrt(pi) a^(-3 \/ 2), quad integral_(-infinity)^infinity x^4 ee^(-a x^2) dif x = 3 / 4 sqrt(pi) a^(-5 \/ 2) $
    2つ目を、もとの積分 $sqrt(pi) a^(-1 \/ 2)$ で割ると、$x^4$ の期待値は $3 \/ (4 a^2)$ です。ガウス分布では $a = 1 \/ (2 sigma^2)$ なので
    $ chevron.l X'^4 chevron.r = 3 / 4 (2 sigma^2)^2 = 3 sigma^4 $
    で、$B = 3 - 3 = 0$ です。$B$ の定義で3を引いてあるのは、ガウス分布を基準の0にするためです。
    #kotae[左右対称なので $A = 0$。$chevron.l X'^4 chevron.r = 3 sigma^4$ なので $B = 0$。]

    #strong[(2)]　$X'$ と $Y'$ も独立なので、$X'$ の関数と $Y'$ の関数の積の期待値は、期待値の積です。また、$chevron.l X' chevron.r = chevron.l Y' chevron.r = 0$ です。3乗を展開すると
    $ chevron.l (X' + Y')^3 chevron.r = chevron.l X'^3 chevron.r + 3 chevron.l X'^2 chevron.r chevron.l Y' chevron.r + 3 chevron.l X' chevron.r chevron.l Y'^2 chevron.r + chevron.l Y'^3 chevron.r $
    で、真ん中の2つの項は、1乗の期待値0がかかって消えます。

    4乗では、1乗をふくむ $4 X'^3 Y'$ と $4 X' Y'^3$ の項は消えますが、$6 X'^2 Y'^2$ の項は消えません。
    $ chevron.l (X' + Y')^4 chevron.r = chevron.l X'^4 chevron.r + 6 sigma_X^2 sigma_Y^2 + chevron.l Y'^4 chevron.r $
    一方、独立な和の分散は足し算なので
    $ 3 sigma_(X + Y)^4 = 3 (sigma_X^2 + sigma_Y^2)^2 = 3 sigma_X^4 + 6 sigma_X^2 sigma_Y^2 + 3 sigma_Y^4 $
    です。引き算すると、$6 sigma_X^2 sigma_Y^2$ がちょうど消えて、示したい式になります。
    #kotae[1乗をふくむ項は消える。4乗で残る $6 sigma_X^2 sigma_Y^2$ は、$3 sigma_(X + Y)^4$ を引くと打ち消し合う。]

    #strong[(3)]　(2) をくり返し使うと、$N$ 個の和では、$chevron.l X'^3 chevron.r$ と $chevron.l X'^4 chevron.r - 3 sigma^4$ が、どちらも1個ぶんの $N$ 倍です。標準偏差は $sqrt(N)$ 倍なので、$sigma^3$ は $N^(3 \/ 2)$ 倍、$sigma^4$ は $N^2$ 倍です。割り算すると
    $ N / N^(3 \/ 2) = 1 / sqrt(N), quad N / N^2 = 1 / N $
    で、$A$ は $1 \/ sqrt(N)$ 倍、$B$ は $1 \/ N$ 倍になります。

    #strong[指数分布]：$T' = T - tau$ を展開し、$chevron.l T^n chevron.r = n! thin tau^n$ を入れます。
    $ chevron.l T'^3 chevron.r &= (6 - 3 times 2 + 3 times 1 - 1) tau^3 = 2 tau^3 \
      chevron.l T'^4 chevron.r &= (24 - 4 times 6 + 6 times 2 - 4 times 1 + 1) tau^4 = 9 tau^4 $
    標準偏差は $tau$ なので、1個では $A = 2$、$B = 9 - 3 = 6$ です。100個の和では、$A$ は $2 \/ 10 = 0.20$、$B$ は $6 \/ 100 = 0.06$ になります。

    #strong[ランダムウォーク]：1歩では $chevron.l s^4 chevron.r = a^4$、$sigma = a$ なので、$B = 1 - 3 = -2$ です。$N$ 歩の標準偏差は $sqrt(N) a$、$B$ は $-2 \/ N$ なので、4乗の期待値は次のとおりです。
    $ chevron.l X_N^4 chevron.r = (3 + B) (sqrt(N) a)^4 = (3 - 2 / N) N^2 a^4 = (3 N^2 - 2 N) a^4 $
    #kotae[$A$ は $1 \/ sqrt(N)$ 倍、$B$ は $1 \/ N$ 倍。指数分布100個の和は $A = 0.20$、$B = 0.06$。$chevron.l X_N^4 chevron.r = (3 N^2 - 2 N) a^4$。]

    #strong[(4)]　$phi(k) = chevron.l ee^(ii k X) chevron.r$ の指数関数を、4次まで展開して期待値をとります。$mu = 0$、$sigma = 1$ なので $chevron.l X chevron.r = 0$、$chevron.l X^2 chevron.r = 1$、$chevron.l X^3 chevron.r = A$、$chevron.l X^4 chevron.r = B + 3$ です。$ii^3 = -ii$、$ii^4 = 1$ に気をつけると
    $ phi(k) = 1 - k^2 / 2 - (ii A) / 6 k^3 + (B + 3) / 24 k^4 + dots.c $
    です。1からのずれを $u$ とおいて、$ln(1 + u) = u - u^2 \/ 2 + dots.c$ を使います。$u^2$ のうち4次までに入るのは $(k^2 \/ 2)^2 = k^4 \/ 4$ だけなので、$-u^2 \/ 2$ から $-k^4 \/ 8 = -3 k^4 \/ 24$ が出ます。$k^4$ の係数の3がちょうど消えて、次の形になります。
    $ ln phi(k) = -k^2 / 2 - (ii A) / 6 k^3 + B / 24 k^4 + dots.c $

    $N$ 個の和をそろえた $Z_N = (X_1 + dots.c + X_N) \/ sqrt(N)$ の特性関数は、$phi(k \/ sqrt(N))$ の $N$ 乗です。対数をとると $N$ 倍になるので
    $ ln phi_(Z_N) (k) = N ln phi(k / sqrt(N)) = -k^2 / 2 - (ii A) / (6 sqrt(N)) k^3 + B / (24 N) k^4 + dots.c $
    です。1つ目の項は $N$ によらず、ガウス分布の特性関数 $ee^(-k^2 \/ 2)$ の対数そのものです。もとの分布の特徴は、2つ目からの項にだけ入っています。左右の非対称さ $A$ は $1 \/ sqrt(N)$ に比例してゆっくり消え、4乗に表れる特徴 $B$ は $1 \/ N$ に比例して、もっと速く消えます。
    #kotae[$ln phi(k) = -k^2 \/ 2 - ii A k^3 \/ 6 + B k^4 \/ 24 + dots.c$。和では $A$ の項が $1 \/ sqrt(N)$、$B$ の項が $1 \/ N$ に比例して消え、平均と分散だけの $-k^2 \/ 2$ が残る。]
  ]
  #verify(
    unit: [$X$ が長さなら、$chevron.l X'^3 chevron.r$ も $sigma^3$ も長さの3乗です。$A$ と $B$ には単位がなく、指数分布の $A = 2$ が $tau$ によらないことと合います。],
    limit: [(3) で $N$ を大きくすると、$chevron.l X_N^4 chevron.r$ は $3 N^2 a^4 = 3 (N a^2)^2$ に近づきます。これは、分散 $N a^2$ のガウス分布の $3 sigma^4$ です。],
    number: [2歩の位置は、確率 $1 \/ 4$ ずつで $plus.minus 2 a$、確率 $1 \/ 2$ で0です。分布から直接計算すると、$chevron.l X_2^4 chevron.r = 16 a^4 times 1 \/ 2 = 8 a^4$ です。(3) の式でも、$N = 2$ で $(12 - 4) a^4 = 8 a^4$ です。],
  )
  #pitfall[
    #slip([4乗の期待値も、そのまま足し算になるとする], [$6 X'^2 Y'^2$ の項は、2乗どうしの積なので、独立でも消えません。], [ランダムウォークの2歩で $chevron.l X_2^4 chevron.r = 2 a^4$ となり、分布から直接計算した $8 a^4$ と合いません。])
    #slip([$chevron.l X'^3 chevron.r$ が $N$ 倍になるので、足すほどガウス分布から離れる、とする], [分布の形を比べるには、広がりをそろえる必要があります。$sigma^3$ のほうが $N^(3 \/ 2)$ 倍と、速く大きくなります。], [指数分布100個の和では、$chevron.l X'^3 chevron.r = 200 tau^3$ と大きくても、$sigma^3 = 1000 tau^3$ なので、$A$ は0.20です。])
    #slip([$A = 0$ なら、ガウス分布だとする], [$A$ は、左右の非対称さしか表しません。], [ランダムウォークの1歩は左右対称で $A = 0$ ですが、値は $plus.minus a$ の2つだけです。$B = -2$ で見分けられます。])
  ]
  #further[
    左右対称な分布ははじめから $A = 0$ なので、残るのは速く消える $B$ だけです。区間 $[-1 \/ 2, 1 \/ 2]$ の一様分布では $B = -1.2$ で、3個足すだけで $-0.4$ になります。ガウス分布に早く近づくのは、このためです。左右非対称な指数分布では、100個足しても $A = 0.20$ が残り、右のすそが少し長いままです。
  ]
]
