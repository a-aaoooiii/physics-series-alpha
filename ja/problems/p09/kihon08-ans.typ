#import "/template/companion.typ": *

#solution([8], level: "kihon", title: [うなりの記録から、ばねの強さを読む], aim: [振れ幅が0になるまでの時間から角振動数の差を読み、2乗の差の因数分解で、ばね定数まで戻ること。], fuda: "9-7", back: [第7節の、ばねでつないだ2つの振り子とうなり])[
  #plan[$theta_1$ の式は、ゆっくり変わる振れ幅 $theta_0 abs(cos(Delta omega t \/ 2))$ と、速い振動 $cos overline(omega) t$ の積です。周期から $overline(omega)$、止まる時刻から $Delta omega$ が、別々に読めます。ばね定数は $omega_2^2 - omega_1^2$ にだけ入っているので、これを和と差の積に直して、2つの記録とつなぎます。]
  #solve[
    #strong[(1)]　50 s のあいだに、周期 2.0 s の振動は $50 \/ 2.0 = 25$ 回くり返します。周期が 2.0 s なので
    $ overline(omega) = (2 pi) / 2.0 = pi "rad/s" $
    です。振れ幅は、$cos(Delta omega t \/ 2)$ の角が $pi \/ 2$ になるとき、はじめて0になります。これが $t = 50$~s なので、次のように求まります。
    $ (Delta omega) / 2 times 50 = pi / 2, quad "つまり" quad Delta omega = pi / 50 "rad/s" $
    #kotae[25回。$overline(omega) = pi$~rad/s、$Delta omega = pi \/ 50$~rad/s。]

    #strong[(2)]　2乗の差は、和と差の積です。和は $omega_1 + omega_2 = 2 overline(omega)$ なので
    $ omega_2^2 - omega_1^2 = (omega_2 + omega_1)(omega_2 - omega_1) = 2 overline(omega) Delta omega $
    です。一方、与えられた式から $omega_2^2 - omega_1^2 = 2 k \/ m$ で、$g \/ ell$ は消えます。2つを等しいとおいて2で割ると
    $ k / m = overline(omega) Delta omega = pi times pi / 50 = 9.87 / 50 approx 0.197 space "s"^(-2) $
    です。$m = 0.50$~kg をかけると、$k = 0.50 times 9.87 \/ 50 approx 0.099$~N/m です。
    #kotae[$omega_2^2 - omega_1^2 = 2 overline(omega) Delta omega$。$k \/ m approx 0.197 space "s"^(-2)$、$k approx 0.099$~N/m。]

    #strong[(3)]　近似の式から $k \/ m approx omega_1 Delta omega$ です。(2) の正しい式 $k \/ m = overline(omega) Delta omega$ と比べると、$overline(omega)$ を $omega_1$ に置きかえただけの違いです。$omega_1$ は、平均から差の半分を引いたものなので
    $ omega_1 = overline(omega) - (Delta omega) / 2 = pi - pi / 100 = 0.99 pi $
    です。だから、近似で出した $k \/ m$ は、(2) の値の0.99倍で、1%だけ小さくなります。

    近似の式では、$Delta omega$ は $k$ に比例します（$omega_1$ は、ばねによりません）。$k$ を半分にすると $Delta omega$ もおよそ半分です。振れ幅が0になる時刻は $t = pi \/ Delta omega$ なので、およそ2倍の 100 s になります。ばねが弱いほど、エネルギーを渡すのに時間がかかります。
    #kotae[ずれは約1%（近似のほうが小さい）。時間はおよそ2倍（約 100 s）。]
  ]
  #verify(
    unit: [$overline(omega) Delta omega$ の単位は $"s"^(-2)$ です。ばね定数の単位 N/m は kg/s² と同じなので、$k \/ m$ の単位も $"s"^(-2)$ で、そろっています。],
    number: [$omega_1 = 0.99 pi$ から $g \/ ell = omega_1^2 approx 9.67 space "s"^(-2)$ で、$g = 9.8 space "m/s"^2$ なら $ell approx 1.0$~m です。周期が約 2 s の振り子として、もっともらしい長さです。$2 k \/ m approx 0.39 space "s"^(-2)$ は、これの約4%なので、ばねはたしかに「弱い」と言えます。],
  )
  #pitfall[
    #slip([50 s を、振れ幅がくり返す周期 $2 pi \/ Delta omega$ とみる], [振れ幅は、0になってからまた大きくなり、はじめと同じになるまでが1周期です。はじめて0になるのは、その半分の時刻です。], [$Delta omega$ も $k$ も2倍になります。その $Delta omega$ を $theta_1$ の式に戻すと、50 s 後の1つ目の $cos$ は $cos pi = -1$ で、振れ幅は0ではなく最大になってしまいます。])
    #slip([速い振動の周期 2.0 s から、$omega_1 = pi$ とする], [記録に見える速い振動の角振動数は、$omega_1$ でも $omega_2$ でもなく、平均の $overline(omega)$ です。], [この問題では $k \/ m$ が1%大きくなるだけで、値からは気づけません。$theta_1$ の式のどの $cos$ を測っているかで判断します。])
  ]
  #further[(2) の式 $k \/ m = overline(omega) Delta omega$ には近似がありません。だから、強いばねでも使えます。弱いばねで役に立つのは、近似の式の「止まるまでの時間は、$k$ に反比例する」という見通しのほうです。]
]
