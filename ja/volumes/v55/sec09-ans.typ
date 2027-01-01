#import "/template/physics.typ": *

#ans-chapter([第9節　スペクトル線の幅])

#answer("s9.1", [9.1], aim: [ローレンツ型の面積・高さ・幅を確かめ、寿命から自然幅を振動数とエネルギーで求め、2~つの準位が崩れるときに幅が足される理由を説明できること。], back: [#box[第2巻第3節]の逆正接を使う積分])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x = omega - omega_0$、$a = Gamma slash 2$とおくと
  $ integral_(-infinity)^infinity (dif x) / (x^2 + a^2) = [1/a arctan(x/a)]_(-infinity)^infinity = pi / a $
  なので、面積は$(Gamma slash (2 pi)) times pi slash (Gamma slash 2) = 1$です。山の高さは$x = 0$で$(Gamma slash (2 pi)) slash (Gamma^2 slash 4) = 2 slash (pi Gamma)$です。高さが半分になるのは$x^2 + Gamma^2 slash 4 = Gamma^2 slash 2$、つまり$x = plus.minus Gamma slash 2$のときで、幅は$Gamma$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1sはいちばん下の状態なので、$Gamma = 1 slash tau$です。振動数では
  $ Gamma / (2 pi) = 1 / (2 pi times 1.6 times 10^(-9) "s") approx 1.0 times 10^8 "Hz" med = 100 "MHz" $
  で、エネルギーでは$ℏ Gamma = 6.58 times 10^(-16) "eV·s" slash (1.6 times 10^(-9) "s") approx 4.1 times 10^(-7)$~eVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$Gamma = 1 slash (10 "ns") + 1 slash (20 "ns") = 1.5 times 10^8$~s#super[−1]で、振動数では$Gamma slash (2 pi) approx 24$~MHzです。光の波は積$c_1^* c_2$に比例し、$ee^(-Gamma_1 t slash 2) ee^(-Gamma_2 t slash 2)$で弱まるので、幅は和になります。
  ]
]

#answer("s9.2", [9.2], aim: [マクスウェル分布から出るガウス型の幅を導き、温度と質量で幅がどう変わるかを数で確かめ、自然幅とくらべられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$g_"D"$は
  $ exp(-(omega - omega_0)^2 / (2 sigma_omega^2)) $
  に比例するので、半分の高さでは$(omega - omega_0)^2 slash (2 sigma_omega^2) = ln 2$、つまり$omega - omega_0 = plus.minus sqrt(2 ln 2) thin sigma_omega$です。幅は
  $ 2 sqrt(2 ln 2) thin sigma_omega = 2 sqrt(2 ln 2) thin omega_0 sqrt((k_"B" T) / (m c^2)) = omega_0 sqrt((8 ln 2 thin k_"B" T) / (m c^2)) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ドップラー幅は$sqrt(T)$に比例するので、#study-ref("read-13")[解説例「ナトリウムのD線のドップラー幅」]の500~Kの値から
  $ 1.70 "GHz" med times sqrt(300 / 500) approx 1.3 "GHz" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　振動数は$nu_0 = c slash lambda = 2.998 times 10^8 slash (121.6 times 10^(-9)) "Hz" med approx 2.47 times 10^(15)$~Hzです。
  $ (k_"B" T) / (m c^2) = (1.381 times 10^(-23) times 300) / (1.67 times 10^(-27) times (2.998 times 10^8)^2) approx 2.76 times 10^(-11) $
  なので、$(Delta nu)_"D" = 2.47 times 10^(15) "Hz" med times sqrt(8 ln 2 times 2.76 times 10^(-11)) approx 3.1 times 10^(10)$~Hz、つまり約30~GHzです。自然幅100~MHzの約300~倍です。水素は軽いので、ナトリウムより幅が広くなります。
  ]
]

#answer("s9.3", [9.3], aim: [ローレンツ型とガウス型のすその下がり方のちがいを数で確かめ、ガウス型の山の高さを求め、光が選ぶ原子の速さから不均一な広がりを説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　山の高さとの比は、ローレンツ型とガウス型で
  $ 1 / (1 + 4 (omega - omega_0)^2 slash W^2), quad exp(-4 ln 2 (omega - omega_0)^2 / W^2) $
  です。中心から$5 W$のところでは、それぞれ
  $ 1 / 101 approx 0.0099, quad 2^(-100) approx 8 times 10^(-31) $
  です。遠くのすそは、ローレンツ型がずっと大きく残ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ガウス型の山の高さは$1 slash (sqrt(2 pi) thin sigma_omega)$で、$Delta omega = 2 sqrt(2 ln 2) thin sigma_omega$を入れると
  $ g_"D" (omega_0) = (2 sqrt(2 ln 2)) / (sqrt(2 pi) Delta omega) = 2 sqrt(ln 2 slash pi) / (Delta omega) approx 0.94 / (Delta omega) $
  です。#box[第8節]の$1 slash Delta omega$は、6%ほど大きめでした。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ステップ3の式から
  $ v_z = c (omega - omega_0) / omega_0 = lambda (nu - nu_0) = 589.0 times 10^(-9) times 5.00 times 10^8 "m/s" med approx 290 "m/s" $
  で、光と同じ向きに動く原子です。500~Kでは
  $ sqrt((k_"B" T) / m) = sqrt((1.381 times 10^(-23) times 500) / (3.82 times 10^(-26))) "m/s" med approx 430 "m/s" $
  なので、その7#sym.wj;割ほどの速さの原子の集まりを選んでいます。速さごとに吸う振動数がちがうので、ドップラー幅は不均一な広がりです。
  ]
]
