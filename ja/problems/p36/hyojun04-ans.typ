#import "/template/companion.typ": *

#solution([4], level: "hyojun", title: [ピストンも、系に入れる], aim: [体積の決まっていない系を、ピストンまでふくめた1つの分配関数で扱うこと。状態方程式、体積のゆらぎ、定圧の熱容量を、そこからまとめて出すこと。], fuda: "36-2, 36-3, 36-4, 33-4", back: [第3節の理想気体の分配関数、第2節のエネルギーの平均、第4節のゆらぎと応答の関係、第33巻第4節の等温圧縮率])[
  #plan[
    体積が動く気体でも、ピストンまで系に入れれば、エネルギーは座標と運動量だけで書けます。すると、いつものカノニカル分布が使えます。

    まず高さ $y$ を止めて、ほかの変数をすべて積分し、$y$ だけの確率密度を作ります。(1) と (2) は、その山の位置と幅です。最後に $y$ についても積分すれば、分配関数が得られ、(3) のエネルギーが出ます。
  ]
  #solve[
    #strong[(1)]　系の確率は、エネルギーのボルツマン因子に比例します。ピストンの高さが $y$ のとき、それぞれの原子は体積 $A y$ の中のどこにでもいられます。エネルギーは原子の位置によらないので、原子の位置の積分は、1個につき $A y$、$N$ 個で $(A y)^N$ です。

    運動量の積分は、原子の分もピストンの分も $y$ によりません。残るのは、ピストンのポテンシャルエネルギーのボルツマン因子です。$y$ によるものだけを集めると、高さの確率密度は
    $ f(y) prop (A y)^N ee^(-M g y \/ (k_upright(B) T)) prop y^N ee^(-c y), quad c = (M g) / (k_upright(B) T) $
    です。$y^N$ は、高いほど原子の動ける場所が広いことを、$ee^(-c y)$ は、高いほどエネルギーが要ることを表します。

    いちばん起こりやすい高さでは、対数 $N ln y - c y$ の微分が0です。
    $ N / y - c = 0 quad "より" quad y^* = N / c = (N k_upright(B) T) / (M g) $
    平均は、与えられた積分で $n = N + 1$ と $n = N$ としたものの比です。
    $ chevron.l y chevron.r = (integral_0^infinity y^(N + 1) ee^(-c y) dif y) / (integral_0^infinity y^N ee^(-c y) dif y) = ((N + 1)! \/ c^(N + 2)) / (N! \/ c^(N + 1)) = (N + 1) / c = ((N + 1) k_upright(B) T) / (M g) $
    $N$ が大きいと、2つは同じ値とみてかまいません。両辺に $M g$ をかけ、$M g = P A$、$V = A y$ を入れると
    $ P V = N k_upright(B) T $
    で、理想気体の状態方程式です。
    #kotae[$f(y) prop y^N ee^(-M g y \/ (k_upright(B) T))$。いちばん起こりやすい高さは $N k_upright(B) T \/ (M g)$、\ 平均は $(N + 1) k_upright(B) T \/ (M g)$。$N$ が大きいと、$P V = N k_upright(B) T$ になる。]

    #strong[(2)]　2乗の平均は、$n = N + 2$ と $n = N$ の積分の比で、$chevron.l y^2 chevron.r = (N + 2)(N + 1) \/ c^2$ です。分散は
    $ sigma_y^2 = chevron.l y^2 chevron.r - chevron.l y chevron.r^2 = ((N + 2)(N + 1) - (N + 1)^2) / c^2 = (N + 1) / c^2 $
    です。平方根をとって平均で割ると、相対的なゆらぎになります。
    $ sigma_y / (chevron.l y chevron.r) = (sqrt(N + 1) \/ c) / ((N + 1) \/ c) = 1 / sqrt(N + 1) $

    体積は $V = A y$ なので、分散は $sigma_V^2 = A^2 sigma_y^2$ です。$A \/ c = A k_upright(B) T \/ (M g) = k_upright(B) T \/ P$ なので、$N$ が大きいとき
    $ sigma_V^2 approx N ((k_upright(B) T) / P)^2 = k_upright(B) T times (N k_upright(B) T) / P times 1 / P = k_upright(B) T V times 1 / P $
    と書けます。一方、$V = N k_upright(B) T \/ P$ を、温度を止めて $P$ で微分すると $-N k_upright(B) T \/ P^2 = -V \/ P$ です。これを $-V$ で割って、$kappa_T = 1 \/ P$ となります。したがって、$sigma_V^2 approx k_upright(B) T V kappa_T$ です。

    左辺は、何もしないときの体積のゆらぎです。右辺の $kappa_T$ は、圧力を変えたときの体積の応答です。エネルギーのゆらぎと熱容量の関係と、同じつながりになっています。
    #kotae[$sigma_y \/ chevron.l y chevron.r = 1 \/ sqrt(N + 1)$。理想気体では $kappa_T = 1 \/ P$ なので、$sigma_V^2 approx k_upright(B) T V kappa_T$。]

    #strong[(3)]　分配関数を、最後まで計算します。相空間の体積を割る数は、変数の組が $3 N + 1$ 個なので $h^(3 N + 1)$ です。同じ種類の原子なので、$N!$ でも割ります。
    $ Z = 1 / (N! thin h^(3 N + 1)) (2 pi m k_upright(B) T)^(3 N \/ 2) (2 pi M k_upright(B) T)^(1 \/ 2) A^N integral_0^infinity y^N ee^(-c y) dif y $
    最後の積分は
    $ integral_0^infinity y^N ee^(-c y) dif y = N! ((k_upright(B) T) / (M g))^(N + 1) $
    で、分母の $N!$ とちょうど打ち消し合います。$k_upright(B) T = 1 \/ beta$ を入れて、$beta$ のべきを集めると
    $ Z prop beta^(-3 N \/ 2) thin beta^(-1 \/ 2) thin beta^(-(N + 1)) = beta^(-(5 N + 3) \/ 2) $
    です。平均のエネルギーは
    $ chevron.l E chevron.r = -(partial ln Z) / (partial beta) = (5 N + 3) / (2 beta) = (5 N + 3) / 2 k_upright(B) T $
    で、熱容量は $(5 N + 3) k_upright(B) \/ 2$ です。

    $N$ が大きいと、3は無視できます。体積を止めた気体の熱容量 $C_V = (3 \/ 2) N k_upright(B)$ とくらべると
    $ 5 / 2 N k_upright(B) - 3 / 2 N k_upright(B) = N k_upright(B) $
    だけ大きくなっています。気体の圧力を $M g \/ A$ に保って温めたときの熱容量、つまり定圧熱容量になっているのです。

    差の $N k_upright(B)$ は、ピストンを持ち上げる分です。実際、ピストンのポテンシャルエネルギーの平均は $M g chevron.l y chevron.r = (N + 1) k_upright(B) T$ です。温度を 1 K 上げると、原子の運動が激しくなるだけでなく、ピストンが上がり、そのポテンシャルエネルギーが約 $N k_upright(B)$ だけ増えます。
    #kotae[$chevron.l E chevron.r = (5 N + 3) k_upright(B) T \/ 2$、熱容量は $(5 N + 3) k_upright(B) \/ 2 approx C_V + N k_upright(B)$。\ 増えた $N k_upright(B)$ は、ピストンを持ち上げる仕事に使われる。]

    #strong[(4)]　$N = 24$ では $1 \/ sqrt(25) = 0.20$ で、高さは平均の 20% もゆれます。$N = 2.4 times 10^19$ では
    $ 1 / sqrt(2.4 times 10^19) approx 2.0 times 10^(-10) $
    です。高さの平均 $1.0 times 10^(-2)$~m にこの値をかけると、ゆれは $2.0 times 10^(-12)$~m です。原子の大きさの100分の1もありません。ふつうの大きさの気体では、ピストンが止まって見えるわけです。
    #kotae[$N = 24$ で 0.20、$N = 2.4 times 10^19$ で $2.0 times 10^(-10)$。あとの場合のゆれは $2.0 times 10^(-12)$~m で、原子の大きさの100分の1より小さい。]
  ]
  #verify(
    unit: [$k_upright(B) T \/ (M g)$ は、J を N で割って m です。$k_upright(B) T V kappa_T$ は $"J" times "m"^3 times "Pa"^(-1)$ で、$1 "Pa" = 1 space "J/m"^3$ なので $"m"^6$、体積の2乗です。],
    limit: [気体がない $N = 0$ では、$chevron.l y chevron.r = k_upright(B) T \/ (M g)$、$chevron.l E chevron.r = (3 \/ 2) k_upright(B) T$ です。床の上ではねる粒子1つの、重力のエネルギー $k_upright(B) T$ と、1つの向きの運動エネルギー $k_upright(B) T \/ 2$ の和になっています。],
    number: [$M = 1.0$~kg、$A = 1.0$~cm² なら、$P = M g \/ A = 9.8 times 10^4$~Pa（$g = 9.8 space "m/s"^2$）です。300 K で高さ 1.0 cm なら $N = P V \/ (k_upright(B) T) approx 2.4 times 10^19$ で、(4) の数と合います。],
  )
  #pitfall[
    #slip([$y^N$ を落とし、ピストンだけのボルツマン因子 $ee^(-M g y \/ (k_upright(B) T))$ を高さの確率とする], [ピストンが高いほど、気体の原子のとれる場所が増えます。その分の状態の数が $(A y)^N$ です。], [高さの平均が $N$ によらず $k_upright(B) T \/ (M g)$ になります。300 K で 1 kg のピストンなら $4.2 times 10^(-22)$~m で、気体がピストンを支えられません。])
    #slip([(3) で、$M g y$ は1次の項だから、平均は $k_upright(B) T$ だけだとする], [それは、$y$ の確率が $ee^(-c y)$ だけで決まるときの値です。ここでは $y^N$ がかかるので、平均は $(N + 1) k_upright(B) T$ です。], [熱容量が約 $(3 \/ 2) N k_upright(B)$ となり、体積を止めたときと同じになってしまいます。])
  ]
  #further[
    高さの山を、頂上 $y^*$ のまわりでガウス分布とみると、ばね定数 $M g \/ y^*$ のばねが、等分配則でゆれているのと同じ形になります。このばね定数は $P A \/ y^*$ とも書け、温度を保ったまま気体を少しだけ押し縮めるときの、空気ばねの硬さです。
  ]
]
