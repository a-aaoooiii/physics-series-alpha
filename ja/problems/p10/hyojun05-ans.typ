#import "/template/companion.typ": *

#solution([5], level: "hyojun", title: [ガンマ関数の積と、4乗のポテンシャルの周期], aim: [ガウス積分と同じ「積を平面の積分にする」手を、ガンマ関数に広げること。原始関数が書けない周期の積分を、置換でガンマ関数の値に直すこと。], fuda: "10-7, 5-6", back: [第7節のガウス積分とガンマ関数、第5巻第6節の極座標の重積分])[
  #plan[
    (1) は、ガウス積分の値を求めたときと同じ手です。2つの積分の積を平面の積分にして、極座標で、距離 $r$ の積分と角 $phi$ の積分に分けます。ガウス積分では平面全体でしたが、ここは $x > 0$、$y > 0$ の4分の1です。

    周期は、力学的エネルギー保存から速さを位置の式で表し、$dif t = upright(d) x \/ v$ を積分します。残る積分は、置換で (1) の右辺の角の積分の形にそろえます。
  ]
  #solve[
    #strong[(1)]　$t = x^2$ と置換すると、$dif t = 2 x dif x$ で、$t^(p - 1) = x^(2 p - 2)$ です。
    $ Gamma(p) = integral_0^infinity t^(p - 1) upright(e)^(-t) dif t = integral_0^infinity x^(2 p - 2) upright(e)^(-x^2) 2 x dif x = 2 integral_0^infinity x^(2 p - 1) upright(e)^(-x^2) dif x $
    $Gamma(q)$ も同じ形なので、積分の変数を $y$ と書いて、2つをかけ合わせます。
    $ Gamma(p) Gamma(q) = 4 integral_0^infinity integral_0^infinity x^(2 p - 1) y^(2 q - 1) upright(e)^(-(x^2 + y^2)) dif x dif y $
    これは、平面の第1象限（$x > 0$、$y > 0$）の上の重積分です。極座標 $x = r cos phi$、$y = r sin phi$ に直すと、第1象限は $0 < r < infinity$、$0 < phi < pi \/ 2$ で、面積の小片は $r dif r dif phi$ です。$x$ と $y$ から出る $r$ のべきは $(2 p - 1) + (2 q - 1)$ で、小片の $r$ と合わせると $2 (p + q) - 1$ なので
    $ Gamma(p) Gamma(q) = 4 integral_0^(pi \/ 2) cos^(2 p - 1) phi thin sin^(2 q - 1) phi dif phi integral_0^infinity r^(2 (p + q) - 1) upright(e)^(-r^2) dif r $
    です。はじめに示した式で $p$ を $p + q$ にすると、$r$ の積分は $Gamma(p + q) \/ 2$ です。これを入れると、示したい式になります。

    $p = q = 1 \/ 2$ では、$cos$ と $sin$ のべきがどちらも0なので、角の積分は $pi \/ 2$ です。$Gamma(1) = 1$ なので
    $ Gamma(1 / 2)^2 = 2 Gamma(1) times pi / 2 = pi $
    で、$Gamma(1 \/ 2) > 0$ から $Gamma(1 \/ 2) = sqrt(pi)$ です。
    #kotae[積を第1象限の重積分とみて、極座標で $r$ と $phi$ の積分に分ける。$Gamma(1 \/ 2) = sqrt(pi)$。]

    #strong[(2)]　端 $x = A$ では速さが0なので、力学的エネルギーは $c A^4$ です。ずれが $x$ のときの速さを $v$ とすると
    $ 1 / 2 m v^2 + c x^4 = c A^4 quad "より" quad v = sqrt((2 c) / m) sqrt(A^4 - x^4) $
    です。$x$ が0から $A$ まで進む時間は、$dif t = upright(d) x \/ v$ を足し合わせたものです。$U(x)$ は左右対称なので、1往復はこの4倍です。
    $ T = 4 sqrt(m / (2 c)) integral_0^A (dif x) / sqrt(A^4 - x^4) $
    $x = A u$ と置換すると、$dif x = A dif u$、$sqrt(A^4 - x^4) = A^2 sqrt(1 - u^4)$ で、$A$ が分母に1つ残ります。
    $ T = 4 / A sqrt(m / (2 c)) integral_0^1 (dif u) / sqrt(1 - u^4) $
    #kotae[力学的エネルギー保存から、速さは $v = sqrt(2 c \/ m) sqrt(A^4 - x^4)$。\ $dif x \/ v$ を0から $A$ まで積分して4倍すると、示す式になる。]

    #strong[(3)]　$sqrt(1 - u^4)$ が $cos$ になるように、$u^2 = sin phi$ と置換します。$u$ が0から1まで進むあいだに、$phi$ は0から $pi \/ 2$ まで進みます。$u = sin^(1 \/ 2) phi$ なので
    $ dif u = (cos phi) / (2 sin^(1 \/ 2) phi) dif phi, quad sqrt(1 - u^4) = sqrt(1 - sin^2 phi) = cos phi $
    です。$cos phi$ が約分されて
    $ integral_0^1 (dif u) / sqrt(1 - u^4) = 1 / 2 integral_0^(pi \/ 2) sin^(-1 \/ 2) phi dif phi $
    となります。もとの積分は $u = 1$ で、右辺は $phi = 0$ で、被積分関数が限りなく大きくなりますが、どちらも端をずらした極限として有限の値をもちます。

    右辺を (1) の角の積分と比べます。$cos$ のべきが0なので $2 p - 1 = 0$、$sin$ のべきが $-1 \/ 2$ なので $2 q - 1 = -1 \/ 2$ です。つまり $p = 1 \/ 2$、$q = 1 \/ 4$、$p + q = 3 \/ 4$ で、(1) の式から
    $ integral_0^(pi \/ 2) sin^(-1 \/ 2) phi dif phi = (Gamma(1 \/ 2) Gamma(1 \/ 4)) / (2 Gamma(3 \/ 4)) = (sqrt(pi) thin Gamma(1 \/ 4)) / (2 Gamma(3 \/ 4)) $
    です。これを半分にして、値を入れます。
    $ integral_0^1 (dif u) / sqrt(1 - u^4) = (sqrt(pi) thin Gamma(1 \/ 4)) / (4 Gamma(3 \/ 4)) approx (1.77 times 3.63) / (4 times 1.23) approx 1.31 $
    これを (2) の式に入れます。$4 \/ sqrt(2) = 2 sqrt(2) approx 2.83$ なので、周期は次のとおりです。
    $ T = (sqrt(2 pi) thin Gamma(1 \/ 4)) / (2 Gamma(3 \/ 4)) thin 1 / A sqrt(m / c) approx 3.71 / A sqrt(m / c) $

    数を入れます。$c = 80 \/ (4 times 0.50^2) = 80 space "N/m"^3$、$sqrt(m \/ c) = sqrt(0.20 \/ 80) = 0.050$（単位は m·s）なので
    $ T approx (2.83 times 1.31 times 0.050) / 0.10 approx 1.85 "s" $
    です。2桁に丸めると、途中の丸め方で 1.8 s にも 1.9 s にもなるので、3桁で答えました。
    #kotae[積分は $sqrt(pi) thin Gamma(1 \/ 4) \/ (4 Gamma(3 \/ 4)) approx 1.31$、$T approx (3.71 \/ A) sqrt(m \/ c)$。数値は約 1.85 s。]

    #strong[(4)]　$T$ は $1 \/ A$ に比例するので、振れ幅を2倍にすると、周期は半分になります。

    ばねの長さの向きの単振動では、力は $k x$ に比例します。振れ幅を2倍にすると、動く道のりは2倍になりますが、どの段階でも（たとえば、端から半分だけ戻ったところでも）力が2倍、加速度も2倍なので、同じ時間で2倍の道のりを進み、周期は変わりません。

    $U = c x^4$ では、力の大きさは $4 c x^3$ です。振れ幅を2倍にすると、対応する位置での力は $2^3 = 8$ 倍で、加速度も8倍です。道のりは2倍しかないので、短い時間で動き終わります。加速度は長さを時間の2乗で割った量なので、時間を $beta$ 倍とすると $2 \/ beta^2 = 8$、つまり $beta = 1 \/ 2$ で、式の結果と合います。
    #kotae[半分になる。力が $x^3$ に比例して強くなり、振れ幅を2倍にすると加速度が8倍になって、2倍の道のりを半分の時間で動くから。]
  ]
  #verify(
    unit: [$c$ は J/m⁴ = kg/(m²·s²) です。$m \/ c$ は m²·s²、その平方根は m·s で、$A$（m）で割ると s になります。],
    limit: [振れ幅を0に近づけると、周期は限りなく長くなります。まん中の近くでは、ばねがほとんどのびず、引き戻す力が $x$ より速く0に近づくからです。],
    number: [まん中での速さは $sqrt(2 c \/ m) A^2 approx 0.283$~m/s です。ずっとこの速さなら、1往復 $4 A = 0.40$~m に約 1.41 s かかります。実際はそれより遅いところがあるので、1.85 s のほうが長く、もっともらしい値です。比の $1.85 \/ 1.41 approx 1.31$ が、(3) の積分の値です。],
  )
  #pitfall[
    #slip([(1) で、極座標の角を0から $2 pi$ まで積分する。], [ガウス積分では平面全体でしたが、ここの $x$ と $y$ はどちらも0から $infinity$ までなので、第1象限だけです。], [$p = q = 1 \/ 2$ で $Gamma(1 \/ 2)^2 = 4 pi$ となり、$Gamma(1 \/ 2)$ が $sqrt(pi)$ の2倍になります。])
    #slip([(3) で、$dif u = cos phi dif phi$ として、$u^2 = sin phi$ の2乗を忘れる。], [左辺の $u^2$ を微分すると $2 u dif u$ なので、$dif u$ は $cos phi dif phi$ を $2 u = 2 sin^(1 \/ 2) phi$ で割ったものです。], [積分が $pi \/ 2 approx 1.57$ になります。これは、ばねの単振動のときに出てくる $integral_0^1 dif u \/ sqrt(1 - u^2)$ の値です。$0 < u < 1$ では $u^4 < u^2$ なので、$u^4$ のほうの積分は、これより小さいはずです。])
  ]
  #further[
    同じ方法で、$U = c |x|^n$（$n > 0$）の周期は $A^(1 - n \/ 2)$ に比例することが示せます。$n = 2$ のときだけ、周期が振れ幅によりません。$n < 2$ なら、振れ幅が大きいほど周期は長くなります。
  ]
]
