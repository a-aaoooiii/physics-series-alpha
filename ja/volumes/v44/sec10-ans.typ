#import "/template/physics.typ": *

#ans-chapter([第10節　光学定理と共鳴])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [光学定理を部分波の式で確かめ、ボルン近似との関係と、影の計算に使う積分を確かめること。], back: [#box[第8節]ステップ6のボルン近似、#box[第9節]ステップ5の散乱振幅])[
  #strong[(1)]　$l = 0$だけなら、$f = ee^(ii delta_0) sin delta_0 slash k$で向きによらず、$op("Im") f(0) = sin^2 delta_0 slash k$です。一方、$sigma = 4 pi sin^2 delta_0 slash k^2$なので、$sigma = (4 pi slash k) op("Im") f(0)$で、光学定理と合います。

  #strong[(2)]　ボルン近似の$f$は$V$の1~次です。$sigma = integral abs(f)^2 dif Omega$は$V$の2~次から始まるので、光学定理が成り立つには、$op("Im") f(0)$も$V$の2~次から始まればよいことになります。$f$の$V$の2~次の項（2~回散乱される項）が虚部をもち、それが1~次の項からつくった$sigma$と光学定理で結びつきます。1~次までしか見ないボルン近似では、虚部が見えないだけで、矛盾はありません。

  #strong[(3)]　$s = rho^2$とおくと$2 rho dif rho = upright(d) s$なので
  $ integral_0^infinity ee^(-(epsilon - ii b) s) pi dif s = pi / (epsilon - ii b) $
  です（$ee^(-(epsilon - ii b) s)$の大きさは$ee^(-epsilon s)$で、$s -> infinity$で0）。$epsilon -> 0$で$pi slash (-ii b) = pi ii slash b$です。ステップ2では$b = k slash (2 z)$で、$2 pi ii z slash k$になります。
]
]

#block(breakable:false)[
#answer("s10.2", [10.2], aim: [ブライト-ウィグナーの式を導き、山の幅と寿命を読めること。], back: [#box[第3巻]#box[第9・10節]の強制振動と共鳴の幅])[
  #strong[(1)]　$ee^(ii delta) sin delta = sin delta (cos delta + ii sin delta) = sin^2 delta (cot delta + ii)$です。$sin^2 delta = 1 slash (1 + cot^2 delta)$なので
  $ ee^(ii delta) sin delta = (cot delta + ii) / (1 + cot^2 delta) = (cot delta + ii) / ((cot delta + ii)(cot delta - ii)) = 1 / (cot delta - ii) $
  です。$cot delta = (E_"r" - E) slash (Gamma slash 2)$を入れて、分子と分母に$Gamma slash 2$をかけると、求める式です。

  #strong[(2)]　$E = E_"r" - Gamma slash 2$では$cot delta = 1$で$delta = pi slash 4$、$E_"r"$では$delta = pi slash 2$、$E_"r" + Gamma slash 2$では$cot delta = -1$で$delta = 3 pi slash 4$です。$sigma_l prop sin^2 delta$なので、山の高さの$1 slash 2$~倍、1~倍、$1 slash 2$~倍です。

  #strong[(3)]　$tau = ℏ slash Gamma = 6.58 times 10^(-16)$~eV·s $slash 0.025$~eV $approx 2.6 times 10^(-14)$~sです。$E_"r" slash Gamma approx 270$は、強制振動のQ値$omega_0 slash gamma$にあたり、共鳴の鋭さを表します。
]
]

#answer("s10.3", [10.3], aim: [デルタ関数の殻のつなぎの条件を導き、共鳴の位置・幅・寿命を数で求め、散乱振幅の極として読めること。], back: [#box[第9節]ステップ4の位相のずれ])[
  #strong[(1)]　積分すると$u'_0 (a + epsilon) - u'_0 (a - epsilon) + k^2 integral u_0 dif r = (g slash a) u_0 (a)$で、$epsilon -> 0$で積分の項は0なので、$u'_0$の飛びは$(g slash a) u_0 (a)$です。中の$B sin k r$と外の$A sin(k r + delta_0)$について、$B sin k a = A sin(k a + delta_0)$、$A k cos(k a + delta_0) - B k cos k a = (g slash a) B sin k a$です。2~つ目を、1~つ目の両辺に$k$をかけた式で割ると、$cot(k a + delta_0) - cot k a = g slash (k a)$です。

  #strong[(2)]　$x = 2.98$では$cot x approx -6.134$、$g slash x approx 6.711$で、和は約$+0.58$です。$x = 3.00$では$cot x approx -7.015$、$g slash x approx 6.667$で、和は約$-0.35$です。符号が変わるので、0になる$x_"r"$はその間にあります。共鳴の点での傾きは$-1 slash sin^2 x_"r" - g slash x_"r"^2 = -1-(g^2+g) slash x_"r"^2$です。$E=ℏ^2 x^2 slash (2m a^2)$なので、この傾きを$ℏ^2 x_"r" slash (m a^2)$で割ると、エネルギーに対する傾き$-2 slash Gamma$です。$x_"r"=2.993$では
  $ Gamma = 2 times 2.993^3 / (2.993^2 + 400 + 20) ℏ^2 / (m a^2) approx 0.125 ℏ^2 / (m a^2) $
  です。

  #colbreak()
  #strong[確認問題10.3　解答の続き]

  #strong[(3)]　エネルギーの単位は
  $ ℏ^2 / (m a^2) = (1.055 times 10^(-34))^2 / (9.11 times 10^(-31) times (1.0 times 10^(-9))^2) "J" approx 1.22 times 10^(-20) "J" approx 0.0762 "eV" $
  です。したがって
  $ E_"r" = ℏ^2 / (2 m a^2) x_"r"^2 approx 0.34 "eV", quad Gamma approx 0.125 times 0.0762 "eV" approx 9.5 times 10^(-3) "eV" $
  で、寿命は$tau = ℏ slash Gamma approx 6.9 times 10^(-14)$~sです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　極は$E = E_"r" - ii Gamma slash 2$で、(2)の値から
  $ E approx (x_"r"^2 / 2 - ii times 0.125 / 2) ℏ^2 / (m a^2) approx (4.48 - 0.063 ii) ℏ^2 / (m a^2) $
  です。正の実軸のすぐ下にあります。$f_0 < 0$の極は負の実軸の上の$E = -ℏ^2 slash (2 m f_0^2)$にあり、時間がたっても減らない束縛状態を表します。

  共鳴の極は実軸から$Gamma slash 2$だけ下にあるので、$ee^(-ii E t slash ℏ)$の大きさが$ee^(-Gamma t slash (2 ℏ))$で減っていく、ほとんど閉じこめられた状態を表します。
  ]
]
