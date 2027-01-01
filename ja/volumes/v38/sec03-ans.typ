#import "/template/physics.typ": *

#ans-chapter([第3節　ド・ブロイの関係])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [ド・ブロイの関係から、粒子の波の波数・角振動数と、2~つの速さを求められること。])[
  #strong[(1)]　運動量と速さは
  $ p = h / lambda = (6.63 times 10^(-34)) / (2.0 times 10^(-10)) "kg·m/s" approx 3.32 times 10^(-24) "kg·m/s", quad v = p / m approx 1.98 times 10^3 "m/s" $
  です。運動エネルギーは
  $ K = p^2 / (2 m) = (3.32 times 10^(-24))^2 / (2 times 1.675 times 10^(-27)) "J" approx 3.28 times 10^(-21) "J" $
  です。電子ボルトに換算すると$3.28 times 10^(-21) slash (1.60 times 10^(-19))$~eV $approx 0.0205$~eV、つまり約20.5~meVです。

  #strong[(2)]　波数と角振動数は
  $ k = (2 pi) / lambda approx 3.14 times 10^10 space "m"^(-1), quad omega = K / ℏ = (3.28 times 10^(-21)) / (1.055 times 10^(-34)) "rad/s" approx 3.11 times 10^13 "rad/s" $
  です。位相速度は$omega slash k approx 990$~m/s、群速度は
  $ v_"g" = (ℏ k) / m = (1.055 times 10^(-34) times 3.14 times 10^10) / (1.675 times 10^(-27)) "m/s" approx 1.98 times 10^3 "m/s" $
  で、群速度は(1)の速さに等しく、位相速度はその半分です。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [相対論の分散関係でも、群速度が粒子の速さになり、エネルギーの基準が測れる量を変えないことを確かめられること。], back: [第30巻第3節のエネルギーと運動量、第3節ステップ5])[
  #strong[(1)]　合成関数の微分で
  $ (dif E) / (dif p) = 1 / 2 (p^2 c^2 + m^2 c^4)^(-1 slash 2) dot 2 p c^2 = (p c^2) / E $
  です。$p = gamma m v$、$E = gamma m c^2$を入れると
  $ v_"g" = (gamma m v c^2) / (gamma m c^2) = v $
  で、粒子の速さに等しくなります。

  #strong[(2)]　$v_"p" v_"g" = (E slash p)(p c^2 slash E) = c^2$です。$v_"g" = v < c$なので、$v_"p" = c^2 slash v > c$です。位相速度は、どこまでも続く平面波の山が進む速さで、粒子の見つかりやすさ（$|psi|^2$）も、信号も運びません。粒子と一緒に動くのは包絡線で、それは$c$より遅い群速度で進むので、相対論と矛盾しません。

  #strong[(3)]　$omega = E slash ℏ approx m c^2 slash ℏ + ℏ k^2 slash (2 m)$です。定数$m c^2 slash ℏ$を$k$で微分すると0なので、$v_"g" = ℏ k slash m$のままです。また、平面波は
  $ A ee^(ii (k x - omega t)) = ee^(-ii m c^2 t slash ℏ) dot A ee^(ii (k x - ℏ k^2 t slash (2 m))) $
  と書け、どの平面波にも同じ$ee^(-ii m c^2 t slash ℏ)$がかかります。それらを重ね合わせた波束でも、これは全体にかかる位相なので、$|psi|^2$は変わりません（第2節ステップ5）。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [2~つの平面波の重ね合わせで、確率密度の山が群速度で進むことを近似なしに確かめ、粒子を波束で表す理由を説明できること。], back: [#study-ref("qin2")[入口テスト2]の群速度])[
  #strong[(1)]　$theta_j = k_j x - omega_j t$とおくと
  $ |psi|^2 = |A|^2 (ee^(ii theta_1) + ee^(ii theta_2))(ee^(-ii theta_1) + ee^(-ii theta_2)) = |A|^2 (2 + ee^(ii (theta_2 - theta_1)) + ee^(-ii (theta_2 - theta_1))) $
  です。$ee^(ii phi) + ee^(-ii phi) = 2 cos phi$なので
  $ |psi|^2 = 2 |A|^2 [1 + cos((k_2 - k_1) x - (omega_2 - omega_1) t)] $
  です。

  #strong[(2)]　確率密度は$(k_2 - k_1) x - (omega_2 - omega_1) t$だけで決まるので、山は速さ
  $ (omega_2 - omega_1) / (k_2 - k_1) = ℏ / (2 m) (k_2^2 - k_1^2) / (k_2 - k_1) = (ℏ (k_1 + k_2)) / (2 m) = (ℏ k_0) / m $
  で進みます。これは$k_0$での群速度で、近似を使わずに等しくなります。

  #strong[(3)]　それぞれの位相速度は$omega_j slash k_j = ℏ k_j slash (2 m)$で、どちらも$ℏ k_0 slash (2 m)$に近い値です。確率密度の山は、その約2~倍の速さで進み、ちょうど2~つの位相速度の和$ℏ (k_1 + k_2) slash (2 m)$に等しくなっています。

  #strong[(4)]　1~つの平面波$A ee^(ii (k x - omega t))$の確率密度は$|A|^2$で、場所にも時刻にもよりません（第3節ステップ3）。見つかりやすい場所がないので、粒子がどこにいて、どちらへ動くかを表せません。規格化もできません。(1)のように波数のちがう平面波を重ねると、確率密度に山ができ、その山が粒子の速さで進みます。$k_0$のまわりの波数をたくさん重ねた波束では、山が1~つになり、規格化もできます。
]
]
