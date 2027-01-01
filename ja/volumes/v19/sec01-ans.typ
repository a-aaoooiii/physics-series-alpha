#import "/template/physics.typ": *

#ans-chapter([第1節　電流])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [電流密度を電流と断面積から求め、$J = n e v$ から電子の速さを求めること。電流に対応する平均の速度と、電子の個々の運動とを区別すること。])[
  #strong[(1)]　電流密度の大きさは
  $ J = I / A = 3.0 / (2.0 times 10^(-6)) = 1.5 times 10^6 space "A/m"^2 $
  です。$J = n e v$ から、電子の速さは
  $ v = J / (n e) = (1.5 times 10^6) / (8.5 times 10^28 times 1.6 times 10^(-19)) approx 1.1 times 10^(-4) "m/s" $
  です。

  #strong[(2)]　$1.0 \/ (1.1 times 10^(-4)) approx 9.1 times 10^3$~s で、2時間半ほどかかります。これは電子が熱運動などをしながら、平均して進む分だけを考えた時間です。電流の変化が伝わる時間とは違います。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [定常電流の条件 $op("div") bold(J) = 0$ とガウスの定理から、つないだ導線を流れる電流が等しいことを説明すること。電流密度と電場を、断面積とオームの法則の局所形から求めること。])[
  #strong[(1)]　つなぎ目をはさむ2つの断面と、そのあいだの導線の側面で囲んだ閉じた面を考えます。定常電流では $op("div") bold(J) = 0$ なので、ガウスの定理から、閉じた面から出ていく $bold(J)$ の流束は0です。側面からは電流が出ないので、一方の断面から入る電流と、もう一方の断面から出る電流は等しくなります。

  #strong[(2)]　細い銅線では
  $ J_1 = 2.0 / (1.0 times 10^(-6)) = 2.0 times 10^6 space "A/m"^2, quad E_1 = J_1 / sigma = (2.0 times 10^6) / (6.0 times 10^7) approx 3.3 times 10^(-2) "V/m" $
  です。太い銅線では
  $ J_2 = 2.0 / (4.0 times 10^(-6)) = 5.0 times 10^5 space "A/m"^2, quad E_2 = J_2 / sigma approx 8.3 times 10^(-3) "V/m" $
  です。電流は同じでも、細い銅線のほうが電流密度も電場も4倍大きくなります。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [対称性から電流密度の向きを決め、円筒の面を通る電流から大きさを求めること。電場を積分してポテンシャルの差を求め、抵抗を出すこと。体積あたりの仕事率 $bold(J) dot bold(E)$ を積分すると $I^2 R$ になることを確かめること。])[
  #strong[(1)]　軸のまわりの対称性から、電流密度は軸から遠ざかる向きで、大きさは軸からの距離 $s$ だけで決まります。半径 $s$、長さ $ell$ の円筒の側面を通る電流は、定常電流なのでどの $s$ でも $I$ で
  $ I = J(s) times 2 pi s ell, quad J(s) = I / (2 pi s ell) $
  です。電場は $E(s) = J(s) \/ sigma = I \/ (2 pi sigma s ell)$ で、向きは電流と同じです。

  #strong[(2)]　円柱と円筒のポテンシャルの差は、電場を $a$ から $b$ まで積分して
  $ V = integral_a^b I / (2 pi sigma s ell) dif s = I / (2 pi sigma ell) ln b / a $
  です。したがって、抵抗は $R = V \/ I = ln (b \/ a) \/ (2 pi sigma ell)$ です。

  #strong[(3)]　$bold(J)$ と $bold(E)$ は同じ向きなので、体積あたりの仕事率は $J E = I^2 \/ (4 pi^2 sigma s^2 ell^2)$ です。半径 $s$、厚さ $dif s$、長さ $ell$ の薄い円筒の体積は $2 pi s ell dif s$ なので
  $ P = integral_a^b I^2 / (4 pi^2 sigma s^2 ell^2) 2 pi s ell dif s = I^2 / (2 pi sigma ell) ln b / a $
  です。(2) の $R$ を使うと $P = I^2 R$ で、一様な導線と同じ形になります。
]
]
