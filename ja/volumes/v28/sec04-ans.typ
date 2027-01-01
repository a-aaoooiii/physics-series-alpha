#import "/template/physics.typ": *

#ans-chapter([第4節　放射電力])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [向きの分布$sin^2 theta$を立体角で積分して、放射の集まり方を数で確かめること。])[
  求める割合は、$integral_(pi \/ 3)^(2 pi \/ 3) sin^3 theta dif theta$を、全体の$integral_0^pi sin^3 theta dif theta = 4 \/ 3$で割ったものです（$phi$の積分$2 pi$は分母と分子で打ち消し合います）。

  $u = cos theta$とおくと、$u$は$1 \/ 2$から$-1 \/ 2$まで動くので
  $ integral_(pi \/ 3)^(2 pi \/ 3) sin^3 theta dif theta = integral_(-1 \/ 2)^(1 \/ 2) (1 - u^2) dif u = 1 - 1 / 12 = 11 / 12 $
  です。割合は$(11 \/ 12) \/ (4 \/ 3) = 11 \/ 16 approx 0.69$で、およそ7割の電力が、軸に垂直な向きのまわりの$plus.minus 30 degree$の帯に出ます。
]
]

#pagebreak(weak:true)
#answer("s4.2", [4.2], aim: [放射電力から遠くの強さと電場を求め、振動数と距離による違いを言えること。])[
  #strong[(1)]　ステップ2とステップ3から
  $ (upright(d) P) / (upright(d) Omega) = (mu_0 dot.double(p)^2) / (16 pi^2 c) sin^2 theta, quad P = (mu_0 dot.double(p)^2) / (6 pi c) $
  なので、$sin^2 theta$の係数と$P$の比は$(6 pi) \/ (16 pi^2) = 3 \/ (8 pi)$です。時間平均をとっても同じ比なので、$upright(d) chevron.l P chevron.r \/ upright(d) Omega = (3 chevron.l P chevron.r \/ (8 pi)) sin^2 theta$です。

  #strong[(2)]　$theta = 90 degree$、$r = 1.0 times 10^4$~mでは
  $ chevron.l abs(bold(S)) chevron.r = 1 / r^2 (3 chevron.l P chevron.r) / (8 pi) = (3 times 1.0 times 10^3) / (8 pi times (1.0 times 10^4)^2) space "W/m"^2 approx 1.2 times 10^(-6) space "W/m"^2 $
  です。$I = c epsilon_0 E_0^2 \/ 2$から
  $ E_0 = sqrt((2 I) / (c epsilon_0)) = sqrt((2 times 1.2 times 10^(-6)) / (3.0 times 10^8 times 8.85 times 10^(-12))) "V/m" approx 3.0 times 10^(-2) "V/m" $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$p_0$が同じなら、放射電力は$omega^4$に比例するので$2^4 = 16$倍の16~kWです。$chevron.l abs(bold(S)) chevron.r$は16倍になり、距離が2倍で$1 \/ 4$になるので、(2)の4倍の$4.8 times 10^(-6)$~$"W/m"^2$です。半径20~kmの球面を通る電力も16~kWで、距離によりません。
  ]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [複素表示の時間平均の式を、放射場に使えること。])[
  #strong[(1)]　$dot.double(p)$の複素振幅は$-omega^2 tilde(p)$で、遅れた時刻の値なので$ee^(ii k r)$がかかります。
  $ tilde(bold(E)) = -(mu_0 omega^2 tilde(p) sin theta) / (4 pi r) dot ee^(ii k r) hat(bold(theta)), quad tilde(bold(B)) = -(mu_0 omega^2 tilde(p) sin theta) / (4 pi r c) dot ee^(ii k r) hat(bold(phi)) $
  です。

  #strong[(2)]　$hat(bold(theta)) times hat(bold(phi)) = hat(bold(r))$で、$ee^(ii k r) overline(ee^(ii k r)) = 1$、$tilde(p) overline(tilde(p)) = abs(tilde(p))^2$なので
  $ chevron.l bold(S) chevron.r = 1 / (2 mu_0) (mu_0^2 omega^4 abs(tilde(p))^2 sin^2 theta) / (16 pi^2 r^2 c) hat(bold(r)) = (mu_0 omega^4 abs(tilde(p))^2 sin^2 theta) / (32 pi^2 c r^2) hat(bold(r)) $
  です。ステップ1の式で$dot.double(p)^2$の時間平均$omega^4 abs(tilde(p))^2 \/ 2$を入れたものと同じです。
]
]
