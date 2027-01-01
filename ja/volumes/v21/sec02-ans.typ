#import "/template/physics.typ": *

#ans-chapter([第2節　変位電流])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [極板のあいだの電場の変わる割合と変位電流を数値で求め、変位電流の合計が導線の電流に等しいことを確かめること。極板のあいだの磁場を、中と外で正しい式を選んで求めること。])[
  極板の面積は $A = pi a^2 = pi times (0.050)^2 approx 7.85 times 10^(-3)$~m² です。

  #strong[(1)]　$E = Q \/ (epsilon_0 A)$ で、$upright(d) Q \/ upright(d) t = I$ なので
  $ (upright(d) E) / (upright(d) t) = I / (epsilon_0 A) = 2.0 / (8.85 times 10^(-12) times 7.85 times 10^(-3)) approx 2.9 times 10^(13) "V/(m·s)" $
  です。

  #strong[(2)]　変位電流の密度は
  $ epsilon_0 (upright(d) E) / (upright(d) t) = I / A = 2.0 / (7.85 times 10^(-3)) approx 2.5 times 10^2 space "A/m"^2 $
  で、極板のあいだを通る合計は、これに面積 $A$ をかけて 2.0 A です。導線の電流と同じです。

  #strong[(3)]　3.0 cm は半径 5.0 cm より内側なので
  $ B = (mu_0 I s) / (2 pi a^2) = (2.0 times 10^(-7) times 2.0 times 0.030) / (0.050)^2 = 4.8 times 10^(-6) "T" $
  です（$mu_0 \/ (2 pi) = 2.0 times 10^(-7)$~T·m/A）。10 cm は外側なので
  $ B = (mu_0 I) / (2 pi s) = (2.0 times 10^(-7) times 2.0) / 0.10 = 4.0 times 10^(-6) "T" $
  です。第1節確認問題1.1で、導線から 10 cm の点について求めた値と同じです。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [弱い導体の中を流れる電流と、変位電流が、各点で打ち消し合うことを示し、磁場の循環が0になることを導くこと。])[
  #strong[(1)]　極板のあいだの電場は $E = Q \/ (epsilon_0 A)$ で、正の極板から負の極板へ向かいます。オームの法則の局所形から、電流密度はその向きに $J = sigma E = sigma Q \/ (epsilon_0 A)$ です。極板のあいだを通る電流の合計は $J A = sigma Q \/ epsilon_0$ で、正の極板の電荷はこの割合で減るので
  $ (upright(d) Q) / (upright(d) t) = -sigma / epsilon_0 Q $
  です。

  #strong[(2)]　電場の向きの成分で比べます。
  $ epsilon_0 (partial E) / (partial t) = epsilon_0 times 1 / (epsilon_0 A) (upright(d) Q) / (upright(d) t) = -(sigma Q) / (epsilon_0 A) = -J $
  なので、$bold(J) + epsilon_0 partial bold(E) \/ partial t = bold(0)$ です。

  #strong[(3)]　円を縁とする平らな円板をとると、アンペール-マクスウェルの法則の右辺は $mu_0 integral (bold(J) + epsilon_0 partial bold(E) \/ partial t) dot hat(bold(n)) dif S$ で、(2) から0です（極板の外にはみ出した部分では、電流も電場もほぼ0です）。したがって、磁場の循環は0です。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [変位電流と電流の比を、高い振動数の銅と弱い導体で求め、比が1になる角振動数の逆数が、電荷が減る時間の目安 $epsilon_0 \/ sigma$ に等しいことに気づくこと。ソレノイドで、変位電流を無視できなくなる振動数を見積もること。])[
  #strong[(1)]　$omega = 2 pi times 1.0 times 10^9 approx 6.28 times 10^9$~rad/s なので
  $ (epsilon_0 omega) / sigma = (8.85 times 10^(-12) times 6.28 times 10^9) / (6.0 times 10^7) approx 9.3 times 10^(-10) $
  です。1.0 GHz でも、銅の中の変位電流は無視できます。

  #strong[(2)]　$epsilon_0 omega \/ sigma = 1$ から
  $ omega = sigma / epsilon_0 = (1.0 times 10^(-4)) / (8.85 times 10^(-12)) approx 1.1 times 10^7 "rad/s" $
  です。その逆数 $epsilon_0 \/ sigma approx 8.9 times 10^(-8)$~s は、確認問題1.3で求めた、球の電荷が減る時間の目安 $tau$ と同じです。

  $tau$ より速く変わる電場では変位電流のほうが大きく、ゆっくり変わる電場では電流のほうが大きくなります。

  #strong[(3)]　#study-ref("read-4")[解説例「ソレノイドの中の変位電流」]の比 $mu_0 epsilon_0 omega^2 a^2 \/ 4$ が 0.010 になるので
  $ omega = 2 / a sqrt(0.010 / (mu_0 epsilon_0)) = (2 times 0.10) / (0.050 times sqrt(1.11 times 10^(-17))) approx 1.2 times 10^9 "rad/s" $
  で、振動数は $omega \/ (2 pi) approx 1.9 times 10^8$~Hz（190 MHz）です。これよりゆっくり変わる電流なら、このソレノイドの変位電流は巻き線の電流の 1% より小さく、準定常電流の扱いで十分です。
]
]
