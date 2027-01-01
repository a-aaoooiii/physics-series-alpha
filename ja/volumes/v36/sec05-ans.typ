#import "/template/physics.typ": *

#ans-chapter([第5節　等分配則])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [3~次元の振動子の分配関数を積で求め、平均のエネルギー$3 k_"B" T$と、熱によるゆれを見積もれること。])[
  #strong[(1)]　エネルギーは、3~つの向きの1~次元の調和振動子の和なので、分配関数は積で
  $ z = ((2 pi k_"B" T) / (h omega))^3 $
  です。$ln z = -3 ln beta + med "定数"$なので、$chevron.l E chevron.r = -partial ln z slash partial beta = 3 k_"B" T$、熱容量は$3 k_"B"$です。2~乗の項が6~つあることと合っています。

  #strong[(2)]　等分配則から$chevron.l m omega^2 x^2 slash 2 chevron.r = k_"B" T slash 2$なので
  $ chevron.l x^2 chevron.r = (k_"B" T) / (m omega^2) = (1.381 times 10^(-23) times 300) / (1.055 times 10^(-25) times (3.0 times 10^13)^2) space "m"^2 approx 4.4 times 10^(-23) space "m"^2 $
  で、平方根は約$6.6 times 10^(-12)$~m、原子の間隔の約2.5%です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [変数の取りかえで、2乗でない項の平均のエネルギーを求められること。])[
  #strong[(1)]　$x = beta^(-1 slash n) u$とおくと、$beta a abs(x)^n = a abs(u)^n$なので、$integral ee^(-beta a abs(x)^n) dif x = beta^(-1 slash n) integral ee^(-a abs(u)^n) dif u$で、右辺の積分は$beta$によらない数です。本文のステップ2と同じく
  $ chevron.l a abs(x)^n chevron.r = -(dif) / (dif beta) ln (beta^(-1 slash n) times med "定数") = 1 / (n beta) = (k_"B" T) / n $
  で、$n = 2$では$k_"B" T slash 2$にもどります。

  #strong[(2)]　運動エネルギーは$k_"B" T slash 2$、$a x^4$は$n = 4$で$k_"B" T slash 4$なので、合わせて$(3 slash 4) k_"B" T$です。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [等分配則で、熱によるゆれの大きさを見積もれること。])[
  #strong[(1)]　$chevron.l kappa theta^2 slash 2 chevron.r = k_"B" T slash 2$なので
  $ chevron.l theta^2 chevron.r = (k_"B" T) / kappa = (1.381 times 10^(-23) times 300) / (1.0 times 10^(-15)) approx 4.1 times 10^(-6) $
  で、平方根は約$2.0 times 10^(-3)$~radです。

  #strong[(2)]　反射光の向きは$2 theta$だけ変わるので、1.0~m先では$2 times 1.0 times 2.0 times 10^(-3)$~m $approx 4$~mmゆれ、目で見えます。1931年にカプラーは、このゆれを測ってアボガドロ定数を求めました。
]
]
