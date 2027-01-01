#import "/template/physics.typ": *

#ans-chapter([第9節　電磁場のラグランジアン])

#answer("s9.1", [9.1], aim: [電磁場のラグランジアン密度を4元の形のまま微分して共変形のマクスウェル方程式を導き、作用がゲージ変換で変わらないために電荷の保存が要ることを確かめられること。], back: [#sec-link(1,[第1節])ステップ3の連続の式、#sec-link(8,[第8節])ステップ2の変分])[
  #strong[(1)]　$F_(kappa lambda) F^(kappa lambda) = eta^(kappa alpha) eta^(lambda delta) F_(kappa lambda) F_(alpha delta)$です。積の微分で、2つの$F$から同じ形の項が1つずつ出るので
  $ (partial (F_(kappa lambda) F^(kappa lambda))) / (partial (partial_mu A_nu)) = 2 F^(kappa lambda) (partial F_(kappa lambda)) / (partial (partial_mu A_nu)) $
  です。$F_(kappa lambda) = partial_kappa A_lambda - partial_lambda A_kappa$のうち、$partial_mu A_nu$を含むのは$kappa lambda = mu nu$（係数$+1$）と$kappa lambda = nu mu$（係数$-1$）の成分なので
  $ 2 (F^(mu nu) - F^(nu mu)) = 4 F^(mu nu) $
  です（$F$は反対称）。

  #strong[(2)]　(1)から
  $ (partial cal(L)) / (partial (partial_mu A_nu)) = -1 / (4 mu_0) times 4 F^(mu nu) = -F^(mu nu) / mu_0, quad (partial cal(L)) / (partial A_nu) = J^nu $
  なので、場のオイラー-ラグランジュ方程式は
  $ partial_mu (-F^(mu nu) / mu_0) - J^nu = 0, quad "つまり" quad partial_mu F^(mu nu) = -mu_0 J^nu $
  です。$F^(mu nu) = -F^(nu mu)$から$partial_mu F^(nu mu) = mu_0 J^nu$で、和の文字を$nu$、自由な添字を$mu$と書きかえると、第4節の$partial_nu F^(mu nu) = mu_0 J^mu$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$F_(mu nu)$は変わらないので、変わるのは$J^mu A_mu$の項だけで、その変化は
  $ J^mu partial_mu chi = partial_mu (J^mu chi) - chi partial_mu J^mu $
  です。第1項は4元発散です。任意の$chi$について第2項が消える条件は連続の式$partial_mu J^mu=0$です。このとき作用の変化は境界項だけです。たとえば境界で$chi=0$なら作用は変わりません。
  ]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [電磁場のエネルギー運動量テンソルの空間成分が、マクスウェルの応力の符号を変えたものであることを示せること。], back: [第21巻第5節のマクスウェルの応力])[
  #strong[(1)]　$F^(1 1) = 0$、$F^(1 2) = B_z$、$F^(1 3) = -B_y$、$F^(2 1) = -B_z$、$F^(2 3) = B_x$です。
  $ sum_k F^(1 k) F^(1 k) = B_z^2 + B_y^2 = B^2 - B_x^2, quad sum_k F^(1 k) F^(2 k) = F^(1 3) F^(2 3) = -B_x B_y $
  となり、どちらも$delta_(i j) B^2-B_i B_j$と一致します。対角成分では同じ行の成分を2乗して足し、非対角成分では両方の行で0でない列だけを残しました。添字を$1,2,3$の順に巡回させれば、残りの組も求められます。

  #strong[(2)]　$eta^(i j) = delta_(i j)$です。$F^(i alpha) F^j""_alpha$のうち、$alpha = 0$の項は$F^(i 0) F^j""_0 = (-E_i \/ c)(E_j \/ c)$、$alpha = k$の項は$F^j""_k = F^(j k)$から(1)の和です。$F_(kappa lambda) F^(kappa lambda) = 2 (B^2 - E^2 \/ c^2)$と合わせて
  $ T^(i j) = 1 / mu_0 (-(E_i E_j) / c^2 + delta_(i j) B^2 - B_i B_j - 1 / 2 delta_(i j) (B^2 - E^2 / c^2)) $
  です。$1 \/ (mu_0 c^2) = epsilon_0$を使って整理すると
  $ T^(i j) = -epsilon_0 (E_i E_j - 1 / 2 delta_(i j) E^2) - 1 / mu_0 (B_i B_j - 1 / 2 delta_(i j) B^2) = -sigma_(i j) $
  です。
]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [一様な電場のエネルギー運動量テンソルを求め、運動量の流れとして、極板が引き合う力を読みとれること。], back: [第18巻第4節の導体にはたらく力])[
  #strong[(1)]　磁場はなく、電場は$E_z = E$だけです。$T^(0 0) = epsilon_0 E^2 \/ 2$、ポインティングベクトルは0なので$T^(0 i) = 0$です。空間成分は$-sigma_(i j)$で
  $ T^(1 1) = T^(2 2) = epsilon_0 / 2 E^2, quad T^(3 3) = -epsilon_0 / 2 E^2 $
  です。ほかの成分は0です。

  #strong[(2)]　$T^(3 3)$は、$z$に垂直な面を$+z$の向きに通る、$z$の向きの運動量の流れ（面積・時間あたり）です。上の極板には、極板のあいだの場から、その下面を通って$T^(3 3) = -epsilon_0 E^2 \/ 2$の運動量が流れこみます（極板の外では場が0です）。負なので、上の極板は面積あたり$epsilon_0 E^2 \/ 2$の力を$-z$の向き、つまり下の極板のほうへ受けます。下の極板では、上の面を通って$+z$の向きに$T^(3 3)$が出ていきます。負なので、$+z$の向きの運動量が流れこみ、面積あたり$epsilon_0 E^2 \/ 2$の力で上へ引かれます。2枚は引き合い、第18巻第4節の「導体の表面は、面積あたり$epsilon_0 E^2 \/ 2$の力で、電場のある側へ引かれる」と、大きさも向きも合います。電気力線の向きには、張力がはたらいていると読めます。
]
]
