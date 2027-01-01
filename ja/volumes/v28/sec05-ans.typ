#import "/template/physics.typ": *

#ans-chapter([第5節　ラーモアの公式])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [放射場のベクトルの形から、放射の向きと偏光を読みとれること。古典的な水素原子の半径の変わり方から、つぶれるまでの時間を見積もれること。])[
  #strong[(1)]　放射は加速度の向きには出ないので、$plus.minus x$の向き（$x$軸に沿う向き）です。

  #strong[(2)]　電場は$+x$向きです。$+z$軸上では$hat(bold(r)) = bold(e)_z$で、$bold(a) = -a bold(e)_x$と垂直なので$hat(bold(r)) dot bold(a) = 0$です。$dot.double(bold(p)) = q bold(a)$を放射場の式に入れると
  $ bold(E) = (mu_0 q) / (4 pi r) (hat(bold(r))(hat(bold(r)) dot bold(a)) - bold(a)) = (mu_0 q a) / (4 pi r) bold(e)_x $
  です。

  #strong[(3)]　光は円偏光です。加速度はいつも円の中心を向き、電荷と一緒に$x y$平面の中で一定の角速度で回ります。$z$軸上の電場はいつも$-q bold(a)$の向きなので、大きさを変えずに、同じ角速度で$x y$平面の中を回ります。

  #strong[(4)]　$7 \/ 8$倍です。設問の$r = a_0 (1 - t \/ t_0)^(1 \/ 3)$で$r = a_0 \/ 2$とおくと、$1 - t \/ t_0 = (1 \/ 2)^3 = 1 \/ 8$なので、$t = (7 \/ 8) t_0$です。つぶれるまでの時間のほとんどは半径が大きいうちにかかり、半径が半分になったあとは、残りの$1 \/ 8$の時間で一気につぶれます（図5.2）。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [ラーモアの公式を、エネルギーの減り方の式に組みこめること。])[
  #strong[(1)]　速さを$v$とすると、等速円運動の加速度は$a = v^2 \/ R = omega_"c" v$です（半径$R = v \/ omega_"c"$）。ラーモアの公式から
  $ P = (e^2 omega_"c"^2 v^2) / (6 pi epsilon_0 c^3) $
  です。$K = m v^2 \/ 2$から$v^2 = 2 K \/ m$なので、$P = e^2 omega_"c"^2 K \/ (3 pi epsilon_0 m c^3)$です。放射の分だけ運動エネルギーが減るので、$upright(d) K \/ upright(d) t = -P = -K \/ tau_"c"$、
  $ tau_"c" = (3 pi epsilon_0 m c^3) / (e^2 omega_"c"^2) = (3 pi epsilon_0 m c^3) / e^2 times m^2 / (e^2 B^2) = (3 pi epsilon_0 m^3 c^3) / (e^4 B^2) $
  です。運動エネルギーは$K = K_0 dot ee^(-t \/ tau_"c")$で減ります（$omega_"c"$は速さによらないので、$tau_"c"$は一定です）。

  #strong[(2)]
  $ tau_"c" = (3 pi times 8.85 times 10^(-12) times (9.11 times 10^(-31))^3 times (3.00 times 10^8)^3) / ((1.60 times 10^(-19))^4 times 1.0^2) "s" approx 2.6 "s" $
  です。

  #strong[(3)]　$tau_"c"$は質量の3乗に比例するので、$1836^3 approx 6.2 times 10^9$倍で、$tau_"c" approx 1.6 times 10^10$~s（およそ500年）です。同じ磁場の中では、陽子はほとんど放射でエネルギーを失いません。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [振動する電荷が1周期に失うエネルギーの割合を、古典電子半径と波長で表せること。])[
  #strong[(1)]　加速度は$a = -omega^2 x_0 cos omega t$です。$cos^2$の時間平均は$1 \/ 2$なので
  $ chevron.l P chevron.r = (e^2 omega^4 x_0^2) / (12 pi epsilon_0 c^3) $
  です。1周期$2 pi \/ omega$のあいだに放射するエネルギーは
  $ chevron.l P chevron.r (2 pi) / omega = (e^2 omega^3 x_0^2) / (6 epsilon_0 c^3) $
  です。

  #strong[(2)]　振動のエネルギーで割ると
  $ (e^2 omega^3 x_0^2 \/ (6 epsilon_0 c^3)) / (m omega^2 x_0^2 \/ 2) = (e^2 omega) / (3 epsilon_0 m c^3) = (4 pi) / 3 e^2 / (4 pi epsilon_0 m c^2) omega / c = (4 pi) / 3 r_e (2 pi) / lambda = (8 pi^2) / 3 r_e / lambda $
  です（$omega \/ c = 2 pi \/ lambda$）。

  #strong[(3)]　$(8 pi^2 \/ 3) times (2.82 times 10^(-15)) \/ (5.00 times 10^(-7)) approx 1.5 times 10^(-7)$です。1回振動するあいだに失うエネルギーは、ごくわずかです。エネルギーが大きく減るまでに、およそ$10^7$回振動することになります（第8節でくわしく扱います）。
]
]
