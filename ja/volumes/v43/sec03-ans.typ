#import "/template/physics.typ": *

#ans-chapter([第3節　縮退のある摂動論])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [縮退のある摂動論の行列要素の積分と、2~行2~列の行列の固有値を計算し、分かれた準位のエネルギーを求められること。])[
  #strong[(1)]　積を和に直すと$sin (pi x slash L) sin (2 pi x slash L) = (cos (pi x slash L) - cos (3 pi x slash L)) slash 2$なので
  $ integral_0^(L slash 2) phi_1 phi_2 dif x = 1 / L [L / pi sin (pi x) / L - L / (3 pi) sin (3 pi x) / L]_0^(L slash 2) = 1 / pi - 1 / (3 pi) sin (3 pi) / 2 = 1 / pi + 1 / (3 pi) = 4 / (3 pi) $
  です。

  #strong[(2)]　$det(W - lambda I) = (W_(11) - lambda)(W_(22) - lambda) - |W_(12)|^2 = 0$は
  $ lambda^2 - (W_(11) + W_(22)) lambda + W_(11) W_(22) - |W_(12)|^2 = 0 $
  で、解の公式から$lambda = (W_(11) + W_(22)) slash 2 plus.minus sqrt((W_(11) + W_(22))^2 slash 4 - W_(11) W_(22) + |W_(12)|^2)$です。根号の中は$(W_(11) - W_(22))^2 slash 4 + |W_(12)|^2$に等しくなります。

  #strong[(3)]　基底状態は縮退していないので、補正は左下にいる確率$(1 slash 2)(1 slash 2) = 1 slash 4$に$V_0$をかけた$V_0 slash 4$です。$V_0 = 0.5 E_1$では、基底状態が$2 E_1 + 0.125 E_1 = 2.125 E_1$、分かれた2~本が$5 E_1 + 0.5 (1 slash 4 plus.minus 16 slash (9 pi^2)) E_1 approx 5.215 E_1$、$5.035 E_1$です。
]
]

#answer("s3.2", [3.2], aim: [2~次元の振動子の縮退した準位で、#box[第1節]の状態の補正の式がそのままでは使えないことを確かめ、生成消滅演算子を使って$W$を作って対角化し、変数を変えて解いた厳密な値と比べられること。], back: [#study-ref("qin2")[入口テスト2]の位置の行列要素])[
  #strong[(1)]　$|n_x n_y chevron.r$と書くと、対角成分は$kappa chevron.l 1|hat(x)|1 chevron.r chevron.l 0|hat(y)|0 chevron.r = 0$などで0です。非対角成分は
  $ W_(12) = kappa chevron.l 1|hat(x)|0 chevron.r chevron.l 0|hat(y)|1 chevron.r = kappa ell / sqrt(2) ell / sqrt(2) = (kappa ell^2) / 2 $
  で、$W$は1~行目$(0, 1)$、2~行目$(1, 0)$に$kappa ell^2 slash 2$をかけた行列です（$ell = sqrt(ℏ slash (m omega))$）。

  #strong[(2)]　固有値は$plus.minus kappa ell^2 slash 2$で、出発点の状態はそれぞれ$(|10 chevron.r plus.minus |01 chevron.r) slash sqrt(2)$です。$|10 chevron.r$からだと、$|01 chevron.r$の係数の分子$kappa ell^2 slash 2$が0でないのに分母が0になります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x^2 + y^2 = u^2 + v^2$、$x y = (u^2 - v^2) slash 2$なので、ポテンシャルは
  $ 1 / 2 (m omega^2 + kappa) u^2 + 1 / 2 (m omega^2 - kappa) v^2 $
  で、角振動数は$omega_u = omega sqrt(1 + kappa slash (m omega^2))$、$omega_v = omega sqrt(1 - kappa slash (m omega^2))$です。$u$と$v$のどちらか一方が1~つ上がった2~つの準位の差は$ℏ (omega_u - omega_v) approx ℏ omega times kappa slash (m omega^2) = kappa ell^2$で、(2)の差$kappa ell^2 slash 2 - (-kappa ell^2 slash 2)$と一致します。
  ]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [摂動と交換する操作の固有値から$W$が対角になることを見抜き、1~次で準位が分かれるかどうかを判断できること。])[
  #strong[(1)]　対角成分は、どちらの状態も$x$の向きで左半分にいる確率が$1 slash 2$なので$V_0 slash 2$です。非対角成分は
  $ W_(12) = V_0 integral_0^(L slash 2) phi_1 phi_2 dif x integral_0^L phi_2 phi_1 dif y = V_0 times 4 / (3 pi) times 0 = 0 $
  で、$y$の積分が全体にわたるので直交性で0です。$W$は$V_0 slash 2$が対角に並ぶ行列です。

  #strong[(2)]　$y -> L - y$と折り返しても$hat(H)_0$も$hat(H)'$（$x$だけによる）も変わらないので、この操作は両方と交換します。$phi_1 (L - y) = phi_1 (y)$、$phi_2 (L - y) = -phi_2 (y)$なので、$phi_(1 2)$は$-1$~倍、$phi_(2 1)$はそのままで、固有値が違います。定理から$W$は対角です。

  #strong[(3)]　1~次では分かれません。2~つの対角成分が、どちらも$V_0 slash 2$で等しいからです。どちらの状態も、摂動のある左半分にいる確率がちょうど$1 slash 2$です。ただし、等しいのは1~次だけです。摂動は$x$だけによるので、エネルギーは$x$の向きの井戸の準位と$y$の向きの準位の和で、$x$の向きの井戸の$n = 1$と$n = 2$では2~次の補正が違います。そのため、2~次では分かれます（本文のよくある誤解）。
]
]
