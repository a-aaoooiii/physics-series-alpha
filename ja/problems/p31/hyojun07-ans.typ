#import "/template/companion.typ": *

#solution([7], level: "hyojun", title: [曲げにくい弦：部分積分を2回], aim: [2階の微分を含むラグランジアン密度で、停留の条件を自分で導くこと。端の項から境界条件を読み、振動数のずれまでつなげること。], fuda: "31-8, 11-5", back: [第8節のラグランジアン密度と停留の条件、第11巻第5節の定在波と境界条件])[
  #plan[
    ふつうの場のオイラー-ラグランジュ方程式は、$cal(L)$ が $u$、$u_t$、$u_x$ だけを含む場合の式です。$u_(x x)$ があるときは、導き方にもどります。$eta$ にかかった微分を、部分積分で1つずつ外していきます。

    部分積分で出る端の項は、(1) では0ですが、(3) では残ります。どんなずらし方でも0になるように、端の条件が決まります。
  ]
  #solve[
    #strong[(1)]　$u -> u + epsilon eta$ とすると、$u_t$、$u_x$、$u_(x x)$ は、$epsilon eta_t$、$epsilon eta_x$、$epsilon eta_(x x)$ だけ変わります。$epsilon$ の1次で
    $ delta integral.double cal(L) dif x dif t = epsilon integral.double ((partial cal(L)) / (partial u_t) eta_t + (partial cal(L)) / (partial u_x) eta_x + (partial cal(L)) / (partial u_(x x)) eta_(x x)) dif x dif t $
    です。1つ目の項は $t$ で、2つ目の項は $x$ で1回ずつ部分積分します。境界で $eta = 0$ なので、端の項は消えます。

    3つ目の項は、$x$ で2回部分積分します。$M = partial cal(L) \/ partial u_(x x)$ と略すと
    $ integral M eta_(x x) dif x &= [M eta_x] - integral (partial M) / (partial x) eta_x dif x \
      &= [M eta_x] - [(partial M) / (partial x) eta] + integral (partial^2 M) / (partial x^2) eta dif x $
    です（角かっこは、右の端の値から左の端の値を引いたものです）。境界では $eta_x = 0$、$eta = 0$ なので、端の項は2つとも消えます。部分積分のたびに符号が変わるので、2回した3つ目の項だけ、正の符号になります。
    $ delta integral.double cal(L) dif x dif t = -epsilon integral.double ((partial) / (partial t) (partial cal(L)) / (partial u_t) + (partial) / (partial x) (partial cal(L)) / (partial u_x) - (partial^2) / (partial x^2) (partial cal(L)) / (partial u_(x x))) eta dif x dif t $
    どんな $eta$ でも0になるには、かっこの中が0でなければなりません。これが、示す条件です。

    この弦では、$partial cal(L) \/ partial u_t = rho u_t$、$partial cal(L) \/ partial u_x = -S u_x$、$partial cal(L) \/ partial u_(x x) = -K u_(x x)$ です。条件に入れると $rho u_(t t) - S u_(x x) + K u_(x x x x) = 0$ で、移項すると運動方程式になります。
    $ rho u_(t t) = S u_(x x) - K u_(x x x x) $
    #kotae[部分積分を、$u_t$、$u_x$ の項で1回、$u_(x x)$ の項で2回して、$eta$ でくくる。\ 運動方程式は $rho u_(t t) = S u_(x x) - K u_(x x x x)$。]

    #strong[(2)]　$u = A cos(k x - omega t)$ を2回微分すると $u_(t t) = -omega^2 u$、$u_(x x) = -k^2 u$ で、4回微分すると $u_(x x x x) = k^4 u$ です。運動方程式に入れて、$-u$ で割ると
    $ rho omega^2 = S k^2 + K k^4 quad "より" quad omega = k sqrt((S + K k^2) / rho) $
    です。位相速度は $omega \/ k = sqrt((S + K k^2) \/ rho)$ で、$k$ が大きいほど、つまり波長が短いほど大きくなります。

    群速度は、$rho omega^2 = S k^2 + K k^4$ の両辺を $k$ で微分して求めます。左辺は $2 rho omega thin upright(d) omega \/ upright(d) k$ なので
    $ (dif omega) / (dif k) = (S k + 2 K k^3) / (rho omega) $
    です。位相速度との比をとり、分母に $rho omega^2 = k^2 (S + K k^2)$ を使います。
    $ (dif omega) / (dif k) div omega / k = (k (S k + 2 K k^3)) / (rho omega^2) = (S + 2 K k^2) / (S + K k^2) > 1 $
    分子のほうが $K k^2$ だけ大きいので、群速度は位相速度より大きくなります。
    #kotae[$omega^2 = (S k^2 + K k^4) \/ rho$。位相速度は $k$ とともに増える。\ 群速度は $(S k + 2 K k^3) \/ (rho omega)$ で、位相速度の $(S + 2 K k^2) \/ (S + K k^2)$ 倍。]

    #strong[(3)]　端で $eta = 0$ なので、$eta$ のかかった端の項は消えます。残るのは、(1) の $[M eta_x]$ で、$M = -K u_(x x)$ です。弦の内側では運動方程式が成り立つので、作用の変化は
    $ delta integral.double cal(L) dif x dif t = -epsilon K integral (u_(x x) eta_x |_(x = ell) - u_(x x) eta_x |_(x = 0)) dif t $
    です。$eta_x$ は、2つの端で、別々に自由に選べます。どう選んでも0になるには、両端で
    $ u_(x x) = 0 $
    でなければなりません。傾きが自由な端では、弦は曲がっていない、という条件です。

    $u = sin(k x) cos(omega t)$ を試します。$x = 0$ では $u = 0$ です。$x = ell$ で $u = 0$ になるのは、$k ell = n pi$ のときです。$u_(x x) = -k^2 u$ なので、$u = 0$ の端では $u_(x x) = 0$ も成り立ちます。運動方程式からは、(2) と同じ $rho omega^2 = S k^2 + K k^4$ が出ます。$k = n pi \/ ell$ を入れて
    $ f_n = omega / (2 pi) = k / (2 pi) sqrt(S / rho) sqrt(1 + (K k^2) / S) = n / (2 ell) sqrt(S / rho) sqrt(1 + (pi^2 K) / (S ell^2) n^2) $
    で、示す形になります。
    #kotae[端の条件は $u_(x x) = 0$。$u = sin(n pi x \/ ell) cos(2 pi f_n t)$ が2つの条件を満たし、$f_n$ は問題文の形。]

    #strong[(4)]　$n = 10$ と $n = 1$ では、$b n^2$ は $0.040$ と $0.0004$ です。比をとると、$f_*$ は消えます。
    $ f_10 / (10 f_1) = sqrt(1.04) / sqrt(1.0004) approx (1 + 0.020) / (1 + 0.0002) approx 1.020 $
    10番目の振動数は、$10 f_1$ より約 2.0% 高くなります。

    ふつうの弦（$K = 0$）では、運動方程式の空間の微分が2階だけなので、$omega$ は $k$ に比例します。端の条件から $k$ は $pi \/ ell$ の整数倍なので、$omega$ も整数倍になります。曲げのエネルギーがあると、4階の微分から $K k^4$ の項が出て、$omega$ が $k$ に比例しなくなります。$k$ は整数倍のままでも、振動数は整数倍からずれます。短い波ほど強く曲がるので、高い倍音ほど、ずれが大きくなります。
    #kotae[約 2.0%。曲げのエネルギー $K u_(x x)^2 \/ 2$ から出る $K k^4$ のために、$omega$ が $k$ に比例しなくなるから。]
  ]
  #verify(
    unit: [$K u_(x x)^2$ が J/m = N になるので、$u_(x x)$（1/m）の2乗で割って、$K$ の単位は N·m² です。$b = pi^2 K \/ (S ell^2)$ は (N·m²)÷(N·m²) で、単位のない数です。],
    limit: [$K -> 0$ では、(2) は $omega = k sqrt(S \/ rho)$、(3) は $f_n = n \/ (2 ell) sqrt(S \/ rho)$ で、ふつうの弦に戻ります。逆に $S -> 0$ では $omega = k^2 sqrt(K \/ rho)$ で、群速度は位相速度の2倍です。],
    number: [(4) の比を、近似を使わずに計算すると、$sqrt(1.04 \/ 1.0004) = 1.0196$ で、たしかに約 2.0% です。5番目では $b n^2 = 0.010$ なので約 0.5% です。ずれは、およそ $n^2$ に比例して大きくなります。],
  )
  #pitfall[
    #slip([(1) の3つ目の項の符号も、ほかと同じ正にする], [部分積分を2回するので、符号は2回変わって、もとにもどります。], [$omega^2 = (S k^2 - K k^4) \/ rho$ となり、短い波で負になって、振動しなくなります。(4) では、逆に 2.0% 低いと出ます。])
    #slip([(3) で、端の条件は $u = 0$ だけで足りると考える], [4階の微分を含む方程式なので、端ごとに条件が2つ要ります。], [$eta_x$ が自由なのに $[M eta_x]$ を捨てると、作用が停留していません。もし端で傾きも0に固定するなら、条件は $u_x = 0$ に変わり、$sin(n pi x \/ ell)$ は使えなくなります。])
    #slip([(4) で、$f_10$ を $10 f_*$ と比べる], [$f_*$ は、曲げにくさがないときの値で、実際に鳴る $f_1$ とは少し違います。], [この問題では $f_1$ と $f_*$ の差が 0.02% しかなく、答えはどちらも約 2.0% で、気づけません。$b$ が 0.1 くらいになると、違いが見えます。])
  ]
  #further[
    倍音が整数倍より高いので、低い音の倍音と、高い音の基本の振動数を合わせようとすると、高い音を少し高めに調律することになります。ピアノの調律では、実際にそうしています。
  ]
]
