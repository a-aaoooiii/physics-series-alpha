#import "/template/physics.typ": *

#ans-chapter([第3節　理想気体の分配関数])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [位置によるポテンシャルエネルギーがあるときも、分配関数が運動量の部分と位置の部分の積になることを使い、平均のエネルギーを求められること。])[
  #strong[(1)]　床からの高さを$y$と書くと（$z$は分配関数）、エネルギーは$H = abs(bold(p))^2 slash (2 m) + m g y$なので、ボルツマン因子は運動量と位置の部分の積です。運動量の積分は本文と同じで、位置の積分は、水平な向きで$A$、高さの向きで
  $ integral_0^L ee^(-beta m g y) dif y = (1 - ee^(-beta m g L)) / (beta m g) $
  です。$h^3$で割ると
  $ z = A ((2 pi m k_"B" T) / h^2)^(3 slash 2) (1 - ee^(-beta m g L)) / (beta m g) $
  です。

  #strong[(2)]　$beta m g L >> 1$では$ee^(-beta m g L)$が無視できて、$z = A (2 pi m slash (beta h^2))^(3 slash 2) slash (beta m g) prop beta^(-5 slash 2)$なので
  $ chevron.l E chevron.r_1 = -(partial ln z) / (partial beta) = 5 / (2 beta) = 5 / 2 k_"B" T $
  で、熱容量は粒子1~つあたり$(5 slash 2) k_"B"$です。運動の$(3 slash 2) k_"B" T$に、重力のポテンシャルエネルギーの平均$m g chevron.l y chevron.r = k_"B" T$が加わっています。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [$z slash N$の大きさで、古典的な扱いが使えるかを判断し、エントロピーと化学ポテンシャルを数で求められること。])[
  #strong[(1)]　$V slash N = k_"B" T slash P$を使います。300~Kでは
  $ V / N = (1.381 times 10^(-23) times 300) / (1.0 times 10^5) space "m"^3 approx 4.14 times 10^(-26) space "m"^3, quad (2 pi m k_"B" T) / h^2 approx 3.94 times 10^20 space "m"^(-2) $
  です。右の式を$3 slash 2$乗して左の体積を掛けると
  $ frac(z,N) = frac(V,N) (frac(2 pi m k_"B" T,h^2))^(3 slash 2) approx 4.14 times 10^(-26) times 7.82 times 10^30 approx 3.24 times 10^5 $
  です。体積の単位はm³、これに掛けた因子の単位は$"m"^(-3)$で、単位は消えます。

  圧力が一定なら$V slash N$は$T$に比例し、残りの因子は$T^(3 slash 2)$に比例します。したがって4.2~Kでは
  $ frac(z,N) approx 3.24 times 10^5 times (frac(4.2,300))^(5 slash 2) approx 7.5 $
  です。300~Kでは古典的に扱えますが、4.2~Kでは$z slash N$が1より少し大きいだけで、古典近似の精度は落ちます。実際、1~気圧でヘリウムを冷やすと約4.2~Kで液体になります。

  #strong[(2)]　エントロピーは、サッカー-テトロードの式と同じ$S slash (N k_"B") = ln (z slash N) + 5 slash 2 approx 15.2$です。化学ポテンシャルは$mu = -k_"B" T ln (z slash N) = -4.14 times 10^(-21) times ln (3.24 times 10^5)$~Jです。$ln (3.24 times 10^5) approx 12.7$なので、$mu approx -5.26 times 10^(-20)$~J、つまり約$-0.33$~eVです。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [内部の状態をもつ粒子では、分配関数が重心の運動と内部の状態の積になり、内部状態が状態方程式を変えず、エネルギーと熱容量を変えることを確かめること。])[
  #strong[(1)]　原子1~つの分配関数は、重心の運動の$z_"重心" = V (2 pi m k_"B" T slash h^2)^(3 slash 2)$と、内部の$1 + ee^(-beta epsilon)$の積で、$Z = (z_"重心" (1 + ee^(-beta epsilon)))^N slash N!$です。自由エネルギーは
  $ F = F_"単原子" - N k_"B" T ln (1 + ee^(-beta epsilon)) $
  で、足した項は$V$によらないので、$P = -partial F slash partial V = N k_"B" T slash V$は変わりません。

  #strong[(2)]　$ln Z$は2~つの部分の和なので、平均のエネルギーも和で
  $ chevron.l E chevron.r = 3 / 2 N k_"B" T + (N epsilon) / (ee^(beta epsilon) + 1) $
  です。熱容量は
  $ C = 3 / 2 N k_"B" + N k_"B" ((beta epsilon)^2 ee^(beta epsilon)) / (ee^(beta epsilon) + 1)^2 $
  です。第2項は、低温でも高温でも0に近づき、$k_"B" T approx 0.42 epsilon$で最大の約$0.44 N k_"B"$になります（第35巻第8節の熱容量の山）。

  熱容量は、$(3 slash 2) N k_"B"$から一度山の形に増え、また$(3 slash 2) N k_"B"$にもどります。
]
]
