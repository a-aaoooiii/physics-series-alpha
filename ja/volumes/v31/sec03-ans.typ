#import "/template/physics.typ": *

#ans-chapter([第3節　電磁場テンソル])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [電磁場テンソルの添字を下げ、下つきの形も4元勾配と4元ポテンシャルで書けることを確かめること。], back: [第30巻第1節の添字の上げ下げ])[
  #strong[(1)]　計量は対角で、$eta_(0 0) = -1$、$eta_(1 1) = eta_(2 2) = eta_(3 3) = 1$です。そのため、和の中で残るのは$rho = mu$、$sigma = nu$の項だけで
  $ F_(mu nu) = eta_(mu mu) eta_(nu nu) F^(mu nu) quad (mu, nu "について和はとらない") $
  です。添字の一方だけが0の成分には$(-1) times 1 = -1$がかかり、両方が空間の成分はそのままです。
  $ F_(mu nu) = mat(0, -E_x \/ c, -E_y \/ c, -E_z \/ c; E_x \/ c, 0, B_z, -B_y; E_y \/ c, -B_z, 0, B_x; E_z \/ c, B_y, -B_x, 0) $
  です。電場の成分の符号だけが変わります。

  #strong[(2)]　$partial_mu = eta_(mu rho) partial^rho$、$A_nu = eta_(nu sigma) A^sigma$なので
  $ partial_mu A_nu - partial_nu A_mu = eta_(mu rho) eta_(nu sigma) (partial^rho A^sigma - partial^sigma A^rho) = eta_(mu rho) eta_(nu sigma) F^(rho sigma) = F_(mu nu) $
  です。成分でも確かめます。$partial_0 = (1 \/ c) partial \/ partial t$、$A_0 = -phi \/ c$なので
  $ partial_0 A_i - partial_i A_0 = 1 / c (partial A_i) / (partial t) + 1 / c (partial phi) / (partial x^i) = -E_i / c $
  で、(1)の$F_(0 i)$と同じです。空間どうしの成分は、上つきのときと同じ計算です。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [同じ磁場を表す別のポテンシャルが、同じ電磁場テンソルを与え、ゲージ変換で結ばれていることを確かめること。], back: [#sec-link(2,[第2節])の確認問題2.1])[
  #strong[(1)]　どちらのポテンシャルも、時間によらず、時間成分が0です。そのため
  $ F^(0 i) = -1 / c (partial A^i) / (partial t) - (partial A^0) / (partial x^i) = 0 $
  です。空間どうしの成分は、$A^mu$では
  $ F^(1 2) = (partial A^2) / (partial x) - (partial A^1) / (partial y) = B / 2 - (-B / 2) = B $
  です。$A^3 = 0$で、$A^1$と$A^2$は$z$によらないので、残りの$F^(2 3)$と$F^(3 1)$は0になります。$A'^mu$では、$F^(1 2) = partial (B x) \/ partial x - 0 = B$で、ほかは0です。

  どちらも、0でない成分は$F^(1 2) = -F^(2 1) = B$（$B_z = B$、電場は0）だけです。

  #strong[(2)]　$A'^mu - A^mu = (0, B y \/ 2, B x \/ 2, 0)$です。$partial^mu chi$がこれに等しいためには
  $ (partial chi) / (partial x) = (B y) / 2, quad (partial chi) / (partial y) = (B x) / 2, quad (partial chi) / (partial z) = 0, quad (partial chi) / (partial t) = 0 $
  が必要です。最初の式を$x$で積分すると
  $ chi=frac(B x y,2)+f(y,z,t) $
  です。第2式から$partial_y f=0$、残る2式から$partial_z f=partial_t f=0$です。したがって$f$は定数で、0を選べば$chi=frac(B x y,2)$です。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [4元力の成分を電磁場テンソルから計算し、時間成分が仕事率を表すことを読みとれること。])[
  #strong[(1)]　#study-ref("read-4")[解説例「速度選別器」]の式から、力の$y$成分は$F_y = K^2 \/ gamma_u = q (E_y - u B_z)$です。
  $ F_y = 1.6 times 10^(-19) times (1.5 times 10^3 - 1.0 times 10^8 times 1.0 times 10^(-5)) "N" = 8.0 times 10^(-17) "N" $
  で、$+y$の向きです。この粒子は$1.5 times 10^8$~m/sより遅いので、電場の力のほうが磁場の力より大きくなります。

  #strong[(2)]　$U_nu = gamma_u (-c, u, 0, 0)$で、$F^(0 nu)$の0でない成分は$F^(0 2) = E_y \/ c$だけです。
  $ K^0 = q F^(0 nu) U_nu = q F^(0 2) U_2 = (q E_y) / c times 0 = 0 $
  です。$K^0 = gamma_u bold(F) dot bold(u) \/ c$なので、$bold(F) dot bold(u) = 0$、つまり、この瞬間には、場が粒子にする仕事率が0で、粒子のエネルギー（速さ）は変わりません。

  電場が速度と垂直で、磁場の力はいつも速度と垂直だからです。
]
]
