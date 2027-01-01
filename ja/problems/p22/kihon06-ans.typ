#import "/template/companion.typ": *

#solution([6], level: "kihon", title: [回る帯電した球面と、磁石の球は見分けられるか], aim: [磁場 $bold(B)$ は、すべての電流の分布だけで決まり、$bold(H)$ は、そのうち何を自由な電流と数えるかで変わることを、同じ電流をもつ2つの球で確かめること。], fuda: "22-6, 22-7, 19-8", back: [第6節の磁化電流、第7節の一様に磁化した球と $bold(H) = bold(B) \/ mu_0 - bold(M)$、第19巻第8節の面電流密度])[
  #plan[磁場 $bold(B)$ は、どんな電流でも、流れている場所と量が同じなら同じになります。そこで、2つの球の表面の電流を式で書いて、同じ形であることを確かめます。同じなら、磁石の球の磁場の結果を、$M$ を置きかえるだけで回る球面に使えます。$bold(H)$ は、$bold(B)$ が求まったあとで、それぞれの $bold(M)$ を引いて求めます。]
  #solve[
    #strong[(1)]　角 $theta$ の場所は、$z$ 軸から $R sin theta$ だけ離れているので、速さ $omega R sin theta$ で、$bold(e)_phi$ の向き（$z$ 軸のまわりに、$omega$ と右手の関係で回る向き）に動きます。面電流密度は、面電荷密度に速さをかけたものです。
    $ bold(K) = sigma omega R sin theta thin bold(e)_phi $

    磁石の球では、磁化が一様なので、内部の磁化電流 $op("rot") bold(M)$ は0です。表面の磁化電流は $bold(M) times hat(bold(n))$ で、外向きの法線 $hat(bold(n))$ は $z$ 軸と角 $theta$ をなすので
    $ bold(K)_upright(b) = M bold(e)_z times hat(bold(n)) = M sin theta thin bold(e)_phi $
    です。どちらも $sin theta$ に比例し、向きも同じです。係数が等しければ、まったく同じ分布になります。
    #kotae[回る球面は $sigma omega R sin theta thin bold(e)_phi$、磁石の球は $M sin theta thin bold(e)_phi$。$M = sigma omega R$ のとき同じ分布。]

    #strong[(2)]　電流の分布が同じなら、ビオ-サバールの法則でつくる磁場も同じです。磁石の球の結果で $M$ を $sigma omega R$ に置きかえると、中の磁場と磁気モーメントは
    $ bold(B) = 2 / 3 mu_0 sigma omega R thin bold(e)_z, quad bold(m) = (4 pi R^3) / 3 sigma omega R thin bold(e)_z $
    です。全電荷は $Q = 4 pi R^2 sigma$ なので、$4 pi R^4 sigma omega \/ 3$ の中の $4 pi R^2 sigma$ を $Q$ にまとめると、磁気モーメントの大きさは $Q R^2 omega \/ 3$ です。
    #kotae[中の磁場は一様で $(2 \/ 3) mu_0 sigma omega R thin bold(e)_z$。\ 磁気モーメントは $(4 pi R^3 \/ 3) sigma omega R thin bold(e)_z = (Q R^2 omega \/ 3) bold(e)_z$。]

    #strong[(3)]　中の磁場は、どちらも $bold(B) = (2 \/ 3) mu_0 bold(M)$ です。回る球面の中は真空と同じで、磁化がないので、$bold(H) = bold(B) \/ mu_0$ です。磁石の球の中には磁化 $bold(M)$ があるので、それを引きます。
    $ "回る球面" : bold(H) = 2 / 3 bold(M), quad "磁石の球" : bold(H) = 2 / 3 bold(M) - bold(M) = -1 / 3 bold(M) $

    $bold(B)$ は、すべての電流がつくる場です。2つの球で電流は同じなので、$bold(B)$ も同じになります。$bold(H)$ は、そこから磁化電流の分を $bold(M)$ として引いた量です。回る球面の電流は、すべて自由な電流なので、何も引きません。磁石の球の電流は、すべて磁化電流なので、$bold(M)$ を引くと、残りは逆を向きます。違うのは磁場そのものではなく、電流の分け方です。

    球の外では、どちらも磁化がなく $bold(H) = bold(B) \/ mu_0$ なので、$bold(B)$ も $bold(H)$ も同じです。外の磁場をどれだけ詳しく測っても、2つは見分けられません。見分ける手がかりは電場です。帯電した球面のまわりには電場がありますが、磁石の球のまわりにはありません。
    #kotae[回る球面は $+(2 \/ 3) bold(M)$、磁石の球は $-(1 \/ 3) bold(M)$。\ 同じ電流を、一方は自由な電流、もう一方は磁化電流と数えるから。外の磁場では見分けられない。]

    #strong[(4)]　一様に帯電した球面のすぐ外の電場は $sigma \/ epsilon_0$ なので、面電荷密度は、電場の $epsilon_0$ 倍です。
    $ sigma = epsilon_0 E = 8.85 times 10^(-12) times 3.0 times 10^6 = 2.655 times 10^(-5) space "C/m"^2 $
    毎秒50回転なので、角速度は $omega = 2 pi times 50 approx 314$~rad/s です。これを使うと、(1) の $M$ と中の磁場は
    $ sigma omega R approx 2.655 times 10^(-5) times 314 times 0.10 approx 8.3 times 10^(-4) "A/m" $
    $ B = 2 / 3 mu_0 sigma omega R approx 2 / 3 times 1.26 times 10^(-6) times 8.3 times 10^(-4) approx 7.0 times 10^(-10) "T" $
    となります。磁石の磁化との比は $1.0 times 10^6 \/ (8.3 times 10^(-4)) approx 1.2 times 10^9$ です。
    #kotae[$M = sigma omega R approx 8.3 times 10^(-4)$~A/m、中の磁場は約 $7.0 times 10^(-10)$~T。強い磁石の約12億分の1。]
  ]
  #verify(
    unit: [$sigma omega R$ の単位は、$"C/m"^2$ に $"1/s"$ と m をかけた $"C/(s·m)" = "A/m"$ で、面電流密度とも磁化ともそろいます。],
    number: [もし全電荷 $Q$ が赤道の輪に集まっていたら、電流は $Q omega \/ (2 pi)$、面積は $pi R^2$ なので、磁気モーメントは $Q R^2 omega \/ 2$ です。球面に広がると、軸に近い電荷は小さな輪しか回らないので、これより小さい $Q R^2 omega \/ 3$ になるのは、もっともらしい結果です。],
    other: [(3) を、赤道での $bold(H)$ の接線成分の差で確かめます。赤道で面をはさむ、$z$ 軸に平行な細い長方形で $bold(H)$ の循環をとると、中と外の接線成分の差は、そこを流れる自由な面電流の密度に等しくなるはずです。赤道のすぐ外の磁場は、双極子の真横の磁場 $-mu_0 bold(m) \/ (4 pi R^3)$ なので、$bold(H) = -(1 \/ 3) bold(M)$ です。回る球面では、中の $+2 \/ 3$ と外の $-1 \/ 3$ の差が $M$ で、赤道の自由な面電流 $sigma omega R$ に等しくなります。磁石の球では、中も外も $-1 \/ 3$ でつながり、自由な面電流がないことと合います。],
  )
  #pitfall[
    #slip([回る球面の中の $bold(H)$ も、磁石の球と同じ $-(1 \/ 3) bold(M)$ とする], [$M = sigma omega R$ とおいたのは、磁石の結果を写すための読みかえにすぎません。回る球面の中に、本当の磁化はありません。], [上の「別の確かめ」のように、赤道で $bold(H)$ がつながってしまいます。自由な面電流が流れているのに跳びがないので、気づけます。])
    #slip([面電流密度を、場所によらず $sigma omega R$ とする], [速さは $z$ 軸からの距離 $R sin theta$ で決まるので、極に近いほど遅くなります。], [極（$theta = 0$）は軸の上なので動きません。そこで電流が0にならない答えは、おかしいと気づけます。])
  ]
  #further[回る球面で、磁石と同じ $M = 1.0 times 10^6$~A/m をつくるには、表面の速さ $omega R$ が $M \/ sigma approx 3.8 times 10^(10)$~m/s でなければなりません。光の速さの100倍をこえるので、できません。磁石では、放電を起こすような電荷をためずに、原子の中の電流がそろうだけで、これだけの面電流になっています。]
]
